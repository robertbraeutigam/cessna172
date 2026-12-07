#!/usr/bin/env python3
"""Makes a slicer project (3MF) of a model's STLs, ready to slice.

    project.py <file>.scad <template.3mf> <out.3mf>

The project is in the format of Anycubic Slicer Next (a Bambu Studio fork;
Orca Slicer reads it too): the printer, process and filament settings come
from the template, a project saved in the slicer (slicer/template.3mf),
and every STL the model makes (target/<file>_<name>.stl, or
target/<file>.stl) is on a plate, ready to slice.

The "Make module" markers drive it:

    <statement> // Make module <name> [<colour>] [<key>=<value> ...]

- A module named <base>_<colour> (face_white, plane_brown) is a part of
  <base>'s object (the STLs are in the same place), printed in that
  filament; every other module is an object of its own, printed in
  <colour> (black if none is given). COLOURS lists the colours.
- <key>=<value> are the slicer's own settings for that object, as the
  template's Metadata/project_settings.config names them (enable_support=1,
  wall_loops=4, sparse_infill_density=40%); the slicer shows them in the
  object's list as changed settings.

Each colour used gets a filament slot, a copy of the template's first
filament (its type and profile) in that colour, in COLOURS' order; the
slicer (or the printer's ACE) maps them onto the loaded spools. The flush
volumes between them are estimates from their lightness (the slicer can
recompute them). Objects are grouped onto plates by the set of filaments
they print with (a plate is one print job with one set of spools), the
biggest first, each placed at the lowest free spot (rotated 90 degrees
only if it does not fit otherwise); a plate with more than one filament
keeps the corner of the wipe tower free; a part that fits the bed only
without the margin goes on a plate of its own, centred. Only the standard
library.
"""

import json
import math
import re
import struct
import sys
import uuid
import zipfile
from pathlib import Path

# The filament colours a marker or a module name can use
COLOURS = {
    'black': '#000000',
    'white': '#FFFFFF',
    'darkgrey': '#3C3C3C',
    'grey': '#808080',
    'lightgrey': '#C8C8C8',
    'silver': '#A8A9AD',
    'natural': '#F2EEDC',
    'red': '#D32F2F',
    'orange': '#F57C00',
    'yellow': '#FFD200',
    'green': '#00A651',
    'blue': '#4A90D9',
    'brown': '#7B4A2A',
}
DEFAULT_COLOUR = 'black'

BED_MARGIN = 8       # mm free around the bed's edge (the brim)
SPACING = 10         # mm between objects (two brims)
TOWER_FREE = (0, 170, 75, 255)  # x0, y0, x1, y1: the wipe tower's corner, plates with several filaments

NS_CORE = 'http://schemas.microsoft.com/3dmanufacturing/core/2015/02'
NS_BAMBU = 'http://schemas.bambulab.com/package/2021'
NS_PROD = 'http://schemas.microsoft.com/3dmanufacturing/production/2015/06'
MODEL_TYPE = 'http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel'
ZIP_DATE = (2000, 1, 1, 0, 0, 0)  # fixed, so the same input makes the same file


def fail(message):
    sys.exit(f'project.py: {message}')


def read_markers(scad):
    """[(name, colour or None, {key: value})] of the Make module markers"""
    modules = []
    for line in Path(scad).read_text().splitlines():
        m = re.search(r'Make module (.*)$', line)
        if not m:
            continue
        words = m.group(1).split()
        name, colour, settings = words[0], None, {}
        for word in words[1:]:
            if '=' in word:
                key, value = word.split('=', 1)
                settings[key] = value
            elif colour is None and word in COLOURS:
                colour = word
            else:
                fail(f'{scad}: module {name}: "{word}" is neither a colour ({", ".join(COLOURS)}) '
                     'nor a <key>=<value> setting')
        modules.append((name, colour, settings))
    return modules


def read_stl(path):
    """triangles [(v0, v1, v2)] of an ASCII or binary STL"""
    data = Path(path).read_bytes()
    if len(data) >= 84:
        count = struct.unpack_from('<I', data, 80)[0]
        if 84 + 50 * count == len(data):
            return [(struct.unpack_from('<3f', data, 84 + 50 * i + 12),
                     struct.unpack_from('<3f', data, 84 + 50 * i + 24),
                     struct.unpack_from('<3f', data, 84 + 50 * i + 36)) for i in range(count)]
    vertices = [tuple(float(c) for c in m.groups())
                for m in re.finditer(rb'vertex\s+(\S+)\s+(\S+)\s+(\S+)', data)]
    return [tuple(vertices[i:i + 3]) for i in range(0, len(vertices) - 2, 3)]


class Object:
    """An object on the plate: parts [(name, colour, triangles)] in place"""

    def __init__(self, name, colour, settings):
        self.name, self.settings, self.parts = name, settings, []
        self.colour = colour

    def add(self, name, colour, triangles):
        if not triangles:
            fail(f'{name}: the STL has no triangles')
        self.parts.append((name, colour, triangles))

    def colours(self):
        return frozenset(c for _, c, _ in self.parts)

    def bounds(self):
        points = [v for _, _, ts in self.parts for t in ts for v in t]
        return ([min(p[i] for p in points) for i in range(3)],
                [max(p[i] for p in points) for i in range(3)])

    def settle(self, rotate):
        """Moves the parts together onto z = 0, centred on x = y = 0,
        turned 90 degrees about z if rotate"""
        lo, hi = self.bounds()
        cx, cy = (lo[0] + hi[0]) / 2, (lo[1] + hi[1]) / 2

        def move(v):
            x, y = v[0] - cx, v[1] - cy
            if rotate:
                x, y = -y, x
            return (x, y, v[2] - lo[2])
        self.parts = [(n, c, [tuple(move(v) for v in t) for t in ts]) for n, c, ts in self.parts]
        lo, hi = self.bounds()
        self.size = (hi[0] - lo[0], hi[1] - lo[1], hi[2])


def make_objects(scad, target):
    stem = Path(scad).stem
    modules = read_markers(scad)
    if not modules:
        stl = target / f'{stem}.stl'
        if not stl.exists():
            fail(f'{stl} is missing (make the model first)')
        obj = Object(stem, DEFAULT_COLOUR, {})
        obj.add(stem, DEFAULT_COLOUR, read_stl(stl))
        return [obj]
    names = {name for name, _, _ in modules}
    objects = {}
    for name, colour, settings in modules:
        base, _, suffix = name.rpartition('_')
        if base in names and suffix in COLOURS:
            continue
        objects[name] = Object(f'{stem}_{name}', colour or DEFAULT_COLOUR, settings)
    for name, colour, settings in modules:
        stl = target / f'{stem}_{name}.stl'
        if not stl.exists():
            fail(f'{stl} is missing (make the model first)')
        base, _, suffix = name.rpartition('_')
        if name in objects:
            obj = objects[name]
            obj.add(f'{stem}_{name}', obj.colour, read_stl(stl))
        else:
            if colour or settings:
                fail(f'{scad}: module {name} is the {suffix} part of {base}: '
                     f'its colour is its name, its settings are {base}\'s')
            objects[base].add(f'{stem}_{name}', suffix, read_stl(stl))
    return list(objects.values())


def free(rect, placed, blocked):
    x0, y0, x1, y1 = rect
    for b in placed:
        if x0 < b[2] + SPACING and b[0] < x1 + SPACING and y0 < b[3] + SPACING and b[1] < y1 + SPACING:
            return False
    for b in blocked:
        if x0 < b[2] and b[0] < x1 and y0 < b[3] and b[1] < y1:
            return False
    return True


def place(size, placed, blocked, bed):
    """the lowest, then leftmost free (x0, y0) for a footprint, or None"""
    w, d = size
    xs = {BED_MARGIN} | {r[2] + SPACING for r in placed} | {b[2] for b in blocked}
    ys = {BED_MARGIN} | {r[3] + SPACING for r in placed} | {b[3] for b in blocked}
    for y in sorted(ys):
        for x in sorted(xs):
            rect = (x, y, x + w, y + d)
            if rect[2] <= bed[0] - BED_MARGIN and rect[3] <= bed[1] - BED_MARGIN \
                    and free(rect, placed, blocked):
                return x, y
    return None


def arrange(objects, bed, height):
    """plates [(colours, [(object, x, y)])], x and y the footprint's centre"""
    usable = bed  # a part that only fits without the margin goes alone, centred
    for obj in objects:
        obj.settle(False)
        w, d, h = obj.size
        if h > height:
            fail(f'{obj.name} is {h:.1f} mm high, the printer prints {height:.0f} mm')
        if w > usable[0] or d > usable[1]:
            if d <= usable[0] and w <= usable[1]:
                obj.settle(True)
            else:
                fail(f'{obj.name} is {w:.1f} x {d:.1f} mm, it does not fit the bed')
    groups = {}
    for obj in objects:
        groups.setdefault(obj.colours(), []).append(obj)

    def group_key(colours):
        return (len(colours), sorted(list(COLOURS).index(c) for c in colours))
    plates = []
    for colours in sorted(groups, key=group_key):
        blocked = [TOWER_FREE] if len(colours) > 1 else []
        todo = sorted(groups[colours], key=lambda o: -o.size[0] * o.size[1])
        current = []
        for obj in todo:
            for attempt in (current, []):
                spot = place(obj.size[:2], [r for _, r in attempt], blocked, bed)
                if spot is None and not attempt:
                    spot = place(obj.size[:2], [], [], bed)  # too big beside the tower
                if spot is None and not attempt:  # too big for the margin
                    spot = ((bed[0] - obj.size[0]) / 2, (bed[1] - obj.size[1]) / 2)
                if spot is not None:
                    if attempt is not current:
                        if current:
                            plates.append((colours, current))
                        current = []
                    x, y = spot
                    current.append((obj, (x, y, x + obj.size[0], y + obj.size[1])))
                    break
        if current:
            plates.append((colours, current))
    return [(colours, [(obj, (r[0] + r[2]) / 2, (r[1] + r[3]) / 2) for obj, r in items])
            for colours, items in plates]


def plate_origin(index, count, bed):
    """Bambu Studio's plate grid: columns by the square root of the count,
    1/5 of the bed between plates, rows down"""
    root = math.sqrt(count)
    cols = round(root) + (1 if root > round(root) else 0)
    col, row = index % cols, index // cols
    return col * bed[0] * 1.2, -row * bed[1] * 1.2


def luminance(hex_colour):
    r, g, b = (int(hex_colour[i:i + 2], 16) / 255 for i in (1, 3, 5))
    return 0.2126 * r + 0.7152 * g + 0.0722 * b


def project_settings(template, colours, plate_count):
    """the template's settings with one filament slot per colour, each a
    copy of the template's first filament"""
    settings = json.loads(template)
    n = len(settings['filament_colour'])
    if n < 2:
        fail('the template must have at least two filaments (its per-filament settings are '
             'the lists as long as its filament list)')
    for key, value in settings.items():
        if isinstance(value, list) and len(value) == n and not key.startswith('machine_'):
            settings[key] = [value[0]] * len(colours)
    hexes = [COLOURS[c] for c in colours]
    settings['filament_colour'] = hexes
    settings['flush_volumes_matrix'] = [
        '0' if a == b else str(round(150 + 550 * max(0.0, luminance(b) - luminance(a))))
        for a in hexes for b in hexes]
    vector = settings.get('flush_volumes_vector', ['140', '140'])
    settings['flush_volumes_vector'] = vector[:2] * len(colours)
    for key in ('wipe_tower_x', 'wipe_tower_y'):
        if isinstance(settings.get(key), list) and settings[key]:
            settings[key] = settings[key][:1] * plate_count
    return json.dumps(settings, indent=4, ensure_ascii=False)


def uid(*names):
    return str(uuid.uuid5(uuid.NAMESPACE_URL, '/'.join(str(n) for n in names)))


def esc(text):
    return text.replace('&', '&amp;').replace('"', '&quot;').replace('<', '&lt;')


def mesh_xml(triangles):
    index, vertices, faces = {}, [], []
    for t in triangles:
        face = []
        for v in t:
            key = tuple(round(c, 5) for c in v)
            if key not in index:
                index[key] = len(index)
                vertices.append(f'     <vertex x="{key[0]:g}" y="{key[1]:g}" z="{key[2]:g}"/>\n')
            face.append(index[key])
        if len(set(face)) == 3:
            faces.append(f'     <triangle v1="{face[0]}" v2="{face[1]}" v3="{face[2]}"/>\n')
    return ('    <mesh>\n     <vertices>\n' + ''.join(vertices) + '     </vertices>\n'
            '     <triangles>\n' + ''.join(faces) + '     </triangles>\n    </mesh>\n')


def write(out, plates, template_zip, application, settings):
    files = {}
    objects = [(obj, p, x, y) for p, (_, items) in enumerate(plates) for obj, x, y in items]
    filaments = sorted({c for colours, _ in plates for c in colours}, key=list(COLOURS).index)
    slot = {c: i + 1 for i, c in enumerate(filaments)}
    bed = settings['bed']
    header = (f'<?xml version="1.0" encoding="UTF-8"?>\n'
              f'<model unit="millimeter" xml:lang="en-US" xmlns="{NS_CORE}" '
              f'xmlns:BambuStudio="{NS_BAMBU}" xmlns:p="{NS_PROD}" requiredextensions="p">\n')
    resources, build, rels, config, assemble = [], [], [], [], []
    next_id = 1
    for n, (obj, p, x, y) in enumerate(objects):
        path = f'/3D/Objects/object_{n + 1}.model'
        sub, components, parts = [], [], []
        for part, colour, triangles in obj.parts:
            pid = next_id
            next_id += 1
            sub.append(f'  <object id="{pid}" p:UUID="{uid(obj.name, part)}" type="model">\n'
                       + mesh_xml(triangles) + '  </object>\n')
            components.append(f'    <component p:path="{path}" objectid="{pid}" '
                              f'p:UUID="{uid(obj.name, part, "c")}" '
                              'transform="1 0 0 0 1 0 0 0 1 0 0 0"/>\n')
            parts.append(f'    <part id="{pid}" subtype="normal_part">\n'
                         f'      <metadata key="name" value="{esc(part)}"/>\n'
                         '      <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>\n'
                         f'      <metadata key="extruder" value="{slot[colour]}"/>\n'
                         '    </part>\n')
        files[path.lstrip('/')] = (header + ' <metadata name="BambuStudio:3mfVersion">1</metadata>\n'
                                   ' <resources>\n' + ''.join(sub) + ' </resources>\n <build/>\n</model>\n')
        rels.append(f' <Relationship Target="{path}" Id="rel-{n + 1}" Type="{MODEL_TYPE}"/>\n')
        oid = next_id
        next_id += 1
        resources.append(f'  <object id="{oid}" p:UUID="{uid(obj.name)}" type="model">\n'
                         '   <components>\n' + ''.join(components) + '   </components>\n  </object>\n')
        ox, oy = plate_origin(p, len(plates), bed)
        transform = f'1 0 0 0 1 0 0 0 1 {ox + x:.4f} {oy + y:.4f} 0'
        build.append(f'  <item objectid="{oid}" p:UUID="{uid(obj.name, "item")}" '
                     f'transform="{transform}" printable="1"/>\n')
        extra = ''.join(f'    <metadata key="{esc(k)}" value="{esc(v)}"/>\n' for k, v in obj.settings.items())
        config.append(f'  <object id="{oid}">\n'
                      f'    <metadata key="name" value="{esc(obj.name)}"/>\n'
                      f'    <metadata key="extruder" value="{slot[obj.colour]}"/>\n'
                      + extra + ''.join(parts) + '  </object>\n')
        assemble.append(f'   <assemble_item object_id="{oid}" instance_id="0" '
                        f'transform="{transform}" offset="0 0 0" />\n')
        obj.oid = oid

    files['3D/3dmodel.model'] = (
        header
        + f' <metadata name="Application">{esc(application)}</metadata>\n'
        + ' <metadata name="BambuStudio:3mfVersion">1</metadata>\n'
        + ' <resources>\n' + ''.join(resources) + ' </resources>\n'
        + f' <build p:UUID="{uid("build", out)}">\n' + ''.join(build) + ' </build>\n</model>\n')
    files['3D/_rels/3dmodel.model.rels'] = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
        + ''.join(rels) + '</Relationships>\n')
    files['_rels/.rels'] = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">\n'
        f' <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="{MODEL_TYPE}"/>\n'
        '</Relationships>\n')
    plate_xml = []
    for p, (colours, items) in enumerate(plates):
        name = ' + '.join(c for c in filaments if c in colours)
        instances = ''.join(
            '    <model_instance>\n'
            f'      <metadata key="object_id" value="{obj.oid}"/>\n'
            '      <metadata key="instance_id" value="0"/>\n'
            f'      <metadata key="identify_id" value="{obj.oid * 10}"/>\n'
            '    </model_instance>\n' for obj, _, _ in items)
        plate_xml.append('  <plate>\n'
                         f'    <metadata key="plater_id" value="{p + 1}"/>\n'
                         f'    <metadata key="plater_name" value="{esc(name)}"/>\n'
                         '    <metadata key="locked" value="false"/>\n'
                         + instances + '  </plate>\n')
    files['Metadata/model_settings.config'] = (
        '<?xml version="1.0" encoding="UTF-8"?>\n<config>\n' + ''.join(config) + ''.join(plate_xml)
        + '  <assemble>\n' + ''.join(assemble) + '  </assemble>\n</config>\n')
    files['Metadata/project_settings.config'] = settings['project']
    for name in ('[Content_Types].xml', 'Metadata/slice_info.config'):
        files[name] = template_zip.read(name)

    with zipfile.ZipFile(out, 'w', zipfile.ZIP_DEFLATED) as z:
        for name in ['[Content_Types].xml', '_rels/.rels', '3D/3dmodel.model', '3D/_rels/3dmodel.model.rels'] \
                + sorted(n for n in files if n.startswith('3D/Objects/')) \
                + sorted(n for n in files if n.startswith('Metadata/')):
            info = zipfile.ZipInfo(name, ZIP_DATE)
            info.compress_type = zipfile.ZIP_DEFLATED
            data = files[name]
            z.writestr(info, data.encode() if isinstance(data, str) else data)


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__.split('\n\n')[1])
    scad, template, out = sys.argv[1:]
    with zipfile.ZipFile(template) as t:
        template_settings = t.read('Metadata/project_settings.config').decode()
        model = t.read('3D/3dmodel.model').decode()
        m = re.search(r'<metadata name="Application">([^<]*)</metadata>', model)
        application = m.group(1) if m else 'BambuStudio'
        base = json.loads(template_settings)
        corners = [tuple(float(c) for c in p.split('x')) for p in base['printable_area']]
        bed = (max(c[0] for c in corners), max(c[1] for c in corners))
        height = float(base['printable_height'])
        objects = make_objects(scad, Path(out).parent)
        plates = arrange(objects, bed, height)
        colours = sorted({c for o in objects for c in o.colours()}, key=list(COLOURS).index)
        project = project_settings(template_settings, colours, len(plates))
        write(out, plates, t, application, {'bed': bed, 'project': project})
    print(f'Made {out}: {len(objects)} objects on {len(plates)} plates, '
          f'filaments {", ".join(colours)}')


if __name__ == '__main__':
    main()
