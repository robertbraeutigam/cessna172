#!/usr/bin/env python3
"""Converts a 3MF from OpenSCAD into a gzipped binary glTF for viewer/.

    glb.py <in.3mf> <out.glb.gz>

The browser parses a 3MF's XML slowly (seconds for the cockpit's million
triangles), a binary glTF at once. One primitive per colour (the 3MF's base
materials, sRGB, alpha below 1 blended), positions as floats in
millimetres (OpenSCAD's coordinates, z up), and the feature edges (between
faces more than EDGE_ANGLE apart, and open edges) as a line primitive of
each colour, so the viewer need not find them. No normals: the viewer
makes them. gzipped: GitHub Pages serves the file as it is, the browser
unpacks it (DecompressionStream). Only the standard library: the build
has no numpy.
"""

import gzip
import json
import math
import struct
import sys
import zipfile
from array import array
from xml.etree import ElementTree

EDGE_ANGLE = 30  # degrees, as the viewer's crease angle

NS = '{http://schemas.microsoft.com/3dmanufacturing/core/2015/02}'


def srgb_to_linear(c):
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4


def parse_color(text):
    """#RRGGBB or #RRGGBBAA -> linear RGBA"""
    h = text.lstrip('#')
    rgba = [int(h[i:i + 2], 16) / 255 for i in range(0, len(h), 2)]
    if len(rgba) == 3:
        rgba.append(1.0)
    return [srgb_to_linear(c) for c in rgba[:3]] + [rgba[3]]


def parse_transform(text):
    """3MF's 3x4 (column major, 12 numbers) -> function on a point"""
    if not text:
        return None
    m = [float(x) for x in text.split()]

    def apply(p):
        x, y, z = p
        return (m[0] * x + m[3] * y + m[6] * z + m[9],
                m[1] * x + m[4] * y + m[7] * z + m[10],
                m[2] * x + m[5] * y + m[8] * z + m[11])
    return apply


def read_3mf(path):
    """-> {colour (linear rgba tuple): ([(x, y, z), ...], [(a, b, c), ...])}"""
    with zipfile.ZipFile(path) as z:
        name = next(n for n in z.namelist() if n.lower().endswith('.model'))
        root = ElementTree.fromstring(z.read(name))
    resources = root.find(NS + 'resources')
    materials = {}
    for group in resources.findall(NS + 'basematerials'):
        materials[group.get('id')] = [
            tuple(parse_color(b.get('displaycolor', '#808080'))) for b in group.findall(NS + 'base')]
    objects = {o.get('id'): o for o in resources.findall(NS + 'object')}
    default = (0.5, 0.5, 0.5, 1.0)

    groups = {}

    def add_object(obj, transform):
        mesh = obj.find(NS + 'mesh')
        if mesh is None:
            for comp in obj.iter(NS + 'component'):
                add_object(objects[comp.get('objectid')], parse_transform(comp.get('transform')) or transform)
            return
        verts = [(float(v.get('x')), float(v.get('y')), float(v.get('z')))
                 for v in mesh.find(NS + 'vertices').findall(NS + 'vertex')]
        if transform:
            verts = [transform(v) for v in verts]
        opid, opindex = obj.get('pid'), obj.get('pindex', '0')
        # Per colour: the object's vertex index -> the group's
        remap = {}
        for t in mesh.find(NS + 'triangles').findall(NS + 'triangle'):
            pid, p1 = t.get('pid', opid), t.get('p1', opindex)
            colour = materials.get(pid, [default])[int(p1)] if pid in materials else default
            if colour not in groups:
                groups[colour] = ([], [])
            gv, gt = groups[colour]
            key = id(gv)
            m = remap.setdefault(key, {})
            tri = []
            for a in ('v1', 'v2', 'v3'):
                i = int(t.get(a))
                j = m.get(i)
                if j is None:
                    j = m[i] = len(gv)
                    gv.append(verts[i])
                tri.append(j)
            gt.append(tri)

    for item in root.find(NS + 'build').findall(NS + 'item'):
        add_object(objects[item.get('objectid')], parse_transform(item.get('transform')))
    return groups


def feature_edges(verts, tris, angle):
    """Edges between faces more than angle apart, and open edges"""
    def normal(t):
        a, b, c = verts[t[0]], verts[t[1]], verts[t[2]]
        u = (b[0] - a[0], b[1] - a[1], b[2] - a[2])
        v = (c[0] - a[0], c[1] - a[1], c[2] - a[2])
        n = (u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0])
        length = math.sqrt(n[0] ** 2 + n[1] ** 2 + n[2] ** 2)
        return (n[0] / length, n[1] / length, n[2] / length) if length > 0 else None

    # Vertices at the same place are one (the 3MF's are already, but a
    # colour group may split them): key by position
    pos_id = {}
    canon = [pos_id.setdefault(v, i) for i, v in enumerate(verts)]
    normals = [normal(t) for t in tris]
    first = {}
    edges = []
    cos_limit = math.cos(math.radians(angle))
    for f, t in enumerate(tris):
        n = normals[f]
        if n is None:
            continue
        for a, b in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
            ca, cb = canon[a], canon[b]
            key = (ca, cb) if ca < cb else (cb, ca)
            other = first.pop(key, None)
            if other is None:
                first[key] = (n, a, b)
            elif n[0] * other[0][0] + n[1] * other[0][1] + n[2] * other[0][2] < cos_limit:
                edges.append((a, b))
    # Unpaired: open edges (and the edges where two colours meet)
    edges.extend((a, b) for _, a, b in first.values())
    return edges


def write_glb(groups, path):
    buf = bytearray()
    views, accessors, meshes_prims, materials = [], [], [], []

    def add_view(data, target):
        while len(buf) % 4:
            buf.append(0)
        views.append({'buffer': 0, 'byteOffset': len(buf), 'byteLength': len(data), 'target': target})
        buf.extend(data)
        return len(views) - 1

    def add_indices(flat, count_verts):
        if count_verts < 65536:
            data, ctype = array('H', flat), 5123
        else:
            data, ctype = array('I', flat), 5125
        if sys.byteorder != 'little':
            data.byteswap()
        v = add_view(data.tobytes(), 34963)
        accessors.append({'bufferView': v, 'componentType': ctype, 'count': len(flat), 'type': 'SCALAR'})
        return len(accessors) - 1

    for colour, (verts, tris) in groups.items():
        if not tris:
            continue
        flat = array('f', [c for v in verts for c in v])
        if sys.byteorder != 'little':
            flat.byteswap()
        v = add_view(flat.tobytes(), 34962)
        lo = [min(p[i] for p in verts) for i in range(3)]
        hi = [max(p[i] for p in verts) for i in range(3)]
        accessors.append({'bufferView': v, 'componentType': 5126, 'count': len(verts),
                          'type': 'VEC3', 'min': lo, 'max': hi})
        pos = len(accessors) - 1
        material = {'pbrMetallicRoughness': {'baseColorFactor': list(colour),
                                             'metallicFactor': 0, 'roughnessFactor': 0.62},
                    'doubleSided': False}
        if colour[3] < 1:
            material['alphaMode'] = 'BLEND'
        materials.append(material)
        mat = len(materials) - 1
        tri_idx = add_indices([i for t in tris for i in t], len(verts))
        meshes_prims.append({'attributes': {'POSITION': pos}, 'indices': tri_idx, 'material': mat, 'mode': 4})
        edges = feature_edges(verts, tris, EDGE_ANGLE)
        if edges:
            edge_idx = add_indices([i for e in edges for i in e], len(verts))
            meshes_prims.append({'attributes': {'POSITION': pos}, 'indices': edge_idx, 'material': mat,
                                 'mode': 1, 'extras': {'edges': True}})

    while len(buf) % 4:
        buf.append(0)
    gltf = {
        'asset': {'version': '2.0', 'generator': 'cessna172 viewer/glb.py'},
        'scene': 0,
        'scenes': [{'nodes': [0]}],
        'nodes': [{'mesh': 0}],
        'meshes': [{'primitives': meshes_prims}],
        'materials': materials,
        'accessors': accessors,
        'bufferViews': views,
        'buffers': [{'byteLength': len(buf)}],
    }
    if not meshes_prims:  # an empty part: a node without a mesh
        del gltf['meshes'], gltf['nodes'][0]['mesh']
        for k in ('materials', 'accessors', 'bufferViews', 'buffers'):
            del gltf[k]
        buf = bytearray()
    js = json.dumps(gltf, separators=(',', ':')).encode()
    js += b' ' * (-len(js) % 4)
    out = bytearray()
    out += struct.pack('<III', 0x46546C67, 2, 12 + 8 + len(js) + (8 + len(buf) if buf else 0))
    out += struct.pack('<II', len(js), 0x4E4F534A) + js
    if buf:
        out += struct.pack('<II', len(buf), 0x004E4942) + buf
    with gzip.open(path, 'wb', compresslevel=9) as f:
        f.write(out)


if __name__ == '__main__':
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    write_glb(read_3mf(sys.argv[1]), sys.argv[2])
