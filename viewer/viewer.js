// The interactive 3D view of a component: viewer/?m=<component>/<file>
// loads ../<component>/<file>_parts.json and its parts (made by the "Make
// part" markers, see the Makefile: OpenSCAD's 3MF, made a gzipped glTF by
// glb.py), in OpenSCAD's coordinates (z up, millimetres) and colours.
// Turn, zoom, explode, click a part to select it.

import * as THREE from 'three';
import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';
import { RoomEnvironment } from 'three/addons/environments/RoomEnvironment.js';
import { toCreasedNormals } from 'three/addons/utils/BufferGeometryUtils.js';

const REPO = 'https://github.com/robertbraeutigam/cessna172';
const CREASE = THREE.MathUtils.degToRad(30); // smooth across, sharp edges over this
const ACCENT = new THREE.Color('#3d7bd9');

// The direction to the eye, in the model's coordinates, of OpenSCAD's
// camera rotated [rx, ry, rz] (a view marker's; ry is 0 in every view)
function openscadEye([rx, , rz]) {
  const a = THREE.MathUtils.degToRad(rx), c = THREE.MathUtils.degToRad(rz);
  return new THREE.Vector3(0, -Math.sin(a), Math.cos(a)).applyAxisAngle(new THREE.Vector3(0, 0, 1), c);
}
let eye = openscadEye([55, 0, -35]);   // the file's main view, from its parts list

const $ = (id) => document.getElementById(id);

const label = (name) => {
  const s = name.replace(/_/g, ' ');
  return s.charAt(0).toUpperCase() + s.slice(1);
};

function message(html) {
  $('message').innerHTML = html;
  $('message').hidden = false;
}

// ---- Scene -------------------------------------------------------------

const renderer = new THREE.WebGLRenderer({ antialias: true });
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
renderer.toneMapping = THREE.NeutralToneMapping;
$('stage').appendChild(renderer.domElement);

const scene = new THREE.Scene();
scene.background = new THREE.Color('#f8f8f8');
const pmrem = new THREE.PMREMGenerator(renderer);
scene.environment = pmrem.fromScene(new RoomEnvironment(), 0.04).texture;
scene.environmentIntensity = 0.7;
const sun = new THREE.DirectionalLight('#ffffff', 1.6);
scene.add(sun);
scene.add(new THREE.HemisphereLight('#ffffff', '#b0b4ba', 0.6));

const camera = new THREE.PerspectiveCamera(35, 1, 1, 10000);
const controls = new OrbitControls(camera, renderer.domElement);
controls.enableDamping = true;
controls.dampingFactor = 0.12;
controls.screenSpacePanning = true;

// OpenSCAD's z up: the model is turned so that it is three.js's y up
const root = new THREE.Group();
root.rotation.x = -Math.PI / 2;
scene.add(root);

let needsRender = true;
const requestRender = () => { needsRender = true; };
controls.addEventListener('change', requestRender);

function resize() {
  const w = window.innerWidth, h = window.innerHeight;
  renderer.setSize(w, h, false);
  camera.aspect = w / h;
  camera.updateProjectionMatrix();
  requestRender();
}
window.addEventListener('resize', resize);
resize();

// ---- Animation ---------------------------------------------------------

const tweens = new Set();

// Runs step(t) for t from 0 to 1 over ms, eased
function tween(ms, step) {
  const t0 = performance.now();
  const tw = { step, t0, ms };
  for (const other of tweens) if (other.step.kind && other.step.kind === step.kind) tweens.delete(other);
  tweens.add(tw);
}

const ease = (t) => t < 0.5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2;

function loop(now) {
  for (const tw of tweens) {
    const t = Math.min(1, (now - tw.t0) / tw.ms);
    tw.step(ease(t));
    if (t >= 1) tweens.delete(tw);
    needsRender = true;
  }
  if (controls.update()) needsRender = true;
  if (needsRender) {
    sun.position.copy(camera.position).add(new THREE.Vector3(0, camera.position.length(), 0));
    renderer.render(scene, camera);
    needsRender = false;
  }
  requestAnimationFrame(loop);
}

// ---- Parts -------------------------------------------------------------

const parts = [];      // { name, group, meshes, explode: Vector3, item, color }
let selected = null;
let hovered = null;
let explodeT = 0;

function setEmissive(part, color, k) {
  for (const m of part.meshes) m.material.emissive.copy(color).multiplyScalar(k);
}

function updateHighlights() {
  for (const p of parts) {
    if (p === selected) setEmissive(p, ACCENT, 0.45);
    else if (p === hovered) setEmissive(p, ACCENT, 0.2);
    else setEmissive(p, ACCENT, 0);
    p.item.classList.toggle('selected', p === selected);
    p.item.classList.toggle('hover', p === hovered);
    p.item.classList.toggle('hidden', !p.group.visible);
  }
  requestRender();
}

function setExplode(t) {
  explodeT = t;
  for (const p of parts) p.group.position.copy(p.explode).multiplyScalar(t);
  $('explode').value = t;
  $('explode-btn').classList.toggle('on', t > 0.5);
  requestRender();
}

function animateExplode(to) {
  const from = explodeT;
  const step = (t) => setExplode(from + (to - from) * t);
  step.kind = 'explode';
  tween(500 + 400 * Math.abs(to - from), step);
}

function setVisible(part, visible) {
  part.group.visible = visible;
  if (!visible && part === selected) select(null);
  updateHighlights();
}

function select(part) {
  selected = part;
  const card = $('card');
  if (part) {
    $('card-title').textContent = label(part.name);
    $('card-file').textContent = part.source ? `${part.source}.scad` : part.file;
    $('card-hide').textContent = part.group.visible ? 'Hide' : 'Show';
    const isolated = parts.every((p) => p.group.visible === (p === part));
    $('card-isolate').textContent = isolated ? 'Show all' : 'Isolate';
    showLinks(part);
    card.hidden = false;
    part.item.scrollIntoView({ block: 'nearest' });
  } else {
    card.hidden = true;
  }
  updateHighlights();
}

// A part made from another component's file (the frame's cockpit): links
// to that component's README and, if it has one, its own 3D view
const views = new Map();   // "<component>/<file>" -> Promise<has a 3D view>

function hasView(source) {
  if (!views.has(source)) {
    const [component, file] = source.split('/');
    views.set(source, fetch(`../${component}/${file}_parts.json`, { method: 'HEAD' })
      .then((r) => r.ok, () => false));
  }
  return views.get(source);
}

function showLinks(part) {
  const box = $('card-links');
  box.replaceChildren();
  box.hidden = !part.source;
  if (!part.source) return;
  const [component] = part.source.split('/');
  const link = (text, href, primary) => {
    const a = document.createElement('a');
    a.textContent = text;
    a.href = href;
    if (primary) a.className = 'primary';
    box.append(a);
    return a;
  };
  link(`README (${component}/)`, `${REPO}/blob/master/${component}/README.md`).target = '_blank';
  hasView(part.source).then((ok) => {
    if (ok && selected === part)
      box.prepend(link('Open in 3D', `?m=${part.source}`, true));
  });
}

// Moves the camera to look at the points from the current direction, or
// dir, filling the free part of the picture (or fill of it)
function frame(points, dir, ms = 600, fill = 1) {
  const d = (dir ?? camera.position.clone().sub(controls.target)).clone().normalize();
  // The distance at which every point is in the picture, clear of the
  // title bar and the explode bar: a trial camera, moved until the
  // outermost point is at the edge
  const box = new THREE.Box3().setFromPoints(points);
  const center = box.getCenter(new THREE.Vector3());
  const sx = 0.9 * fill, sy = (1 - 220 / window.innerHeight) * fill;
  const trial = camera.clone();
  let dist = box.getSize(new THREE.Vector3()).length() * 2;
  for (let k = 0; k < 24; k++) {
    trial.position.copy(center).addScaledVector(d, dist);
    trial.lookAt(center);
    trial.updateMatrixWorld();
    const xs = [], ys = [];
    const v = new THREE.Vector3();
    for (const c of points) {
      v.copy(c).project(trial);
      xs.push(v.x);
      ys.push(v.y);
    }
    const [xlo, xhi] = range(xs), [ylo, yhi] = range(ys);
    // Centred on its projection, a little above the middle
    const tan = Math.tan(THREE.MathUtils.degToRad(camera.fov) / 2) * dist;
    center.addScaledVector(new THREE.Vector3(1, 0, 0).applyQuaternion(trial.quaternion),
      (xhi + xlo) / 2 * tan * camera.aspect);
    center.addScaledVector(new THREE.Vector3(0, 1, 0).applyQuaternion(trial.quaternion),
      ((yhi + ylo) / 2 - 0.04) * tan);
    // Damped: close points grow faster than the distance shrinks
    dist *= Math.sqrt(Math.max((xhi - xlo) / 2 / sx, (yhi - ylo) / 2 / sy));
  }
  const fromPos = camera.position.clone(), fromTarget = controls.target.clone();
  const toTarget = center, toPos = center.clone().addScaledVector(d, dist);
  const step = (t) => {
    camera.position.lerpVectors(fromPos, toPos, t);
    controls.target.lerpVectors(fromTarget, toTarget, t);
  };
  step.kind = 'camera';
  if (ms) tween(ms, step); else step(1);
}

const range = (a) => a.reduce(([lo, hi], x) => [Math.min(lo, x), Math.max(hi, x)], [Infinity, -Infinity]);

// The model's points as shown (visible parts, or only one, at the current
// explode), in world coordinates, at most about 20000
function visiblePoints(only) {
  const meshes = (only ? [only] : parts.filter((p) => p.group.visible)).flatMap((p) => p.meshes);
  const total = meshes.reduce((n, m) => n + m.geometry.attributes.position.count, 0);
  const stride = Math.max(1, Math.floor(total / 20000));
  const points = [];
  root.updateMatrixWorld(true);
  for (const mesh of meshes) {
    const pos = mesh.geometry.attributes.position;
    for (let i = 0; i < pos.count; i += stride)
      points.push(new THREE.Vector3().fromBufferAttribute(pos, i).applyMatrix4(mesh.matrixWorld));
  }
  return points.length ? points : [new THREE.Vector3()];
}

// The model turned into three.js's y up, as a view direction
const viewDir = () => eye.clone().applyEuler(root.rotation);

// One part, two thirds of the picture
const focus = (part) => frame(visiblePoints(part), null, 600, 0.65);

function resetView(ms = 600) {
  frame(visiblePoints(), viewDir(), ms);
}

// The edges' colour: a darker shade of the face's
function edgeColour(color) {
  const hsl = color.getHSL({});
  return new THREE.Color().setHSL(hsl.h, hsl.s * 0.8, hsl.l * (hsl.l > 0.3 ? 0.45 : 0.4) + 0.02);
}

// Prepares a loaded part (viewer/glb.py's glTF: a mesh and the feature
// edges' lines per colour): creased normals, standard materials with
// OpenSCAD's colours, dark edges
function prepare(object, part) {
  const meshes = [], lines = [];
  object.traverse((o) => {
    if (o.isMesh) meshes.push(o);
    else if (o.isLineSegments) lines.push(o);
  });
  let colour = null, most = -1;
  for (const mesh of meshes) {
    const src = mesh.material;
    const color = src.color.clone();
    const opacity = src.opacity ?? 1;
    mesh.geometry = toCreasedNormals(mesh.geometry, CREASE);
    mesh.material = new THREE.MeshStandardMaterial({
      color,
      roughness: 0.62,
      metalness: 0.0,
      transparent: opacity < 1,
      opacity,
      polygonOffset: true,
      polygonOffsetFactor: 1,
      polygonOffsetUnits: 1,
    });
    mesh.userData.part = part;
    const n = mesh.geometry.attributes.position.count;
    if (n > most) { most = n; colour = color; }
  }
  for (const line of lines) {
    line.material = new THREE.LineBasicMaterial({
      color: edgeColour(line.material.color),
      transparent: true,
      opacity: 0.55 * (line.material.opacity ?? 1),
    });
    line.raycast = () => {};
  }
  part.meshes = meshes;
  part.color = colour ?? new THREE.Color('#888');
}

function addListItem(part) {
  const li = document.createElement('li');
  const swatch = document.createElement('span');
  swatch.className = 'swatch';
  swatch.style.background = '#' + part.color.getHexString(THREE.SRGBColorSpace);
  const name = document.createElement('span');
  name.className = 'name';
  name.textContent = label(part.name);
  const eye = document.createElement('button');
  eye.className = 'eye';
  eye.title = 'Show / hide';
  eye.textContent = '◉';
  eye.addEventListener('click', (e) => {
    e.stopPropagation();
    setVisible(part, !part.group.visible);
    eye.textContent = part.group.visible ? '◉' : '○';
    if (selected === part) select(part);
  });
  li.append(swatch, name, eye);
  li.addEventListener('click', () => select(selected === part ? null : part));
  li.addEventListener('dblclick', () => { select(part); focus(part); });
  li.addEventListener('mouseenter', () => { hovered = part; updateHighlights(); });
  li.addEventListener('mouseleave', () => { hovered = null; updateHighlights(); });
  part.item = li;
  part.eye = eye;
  $('parts').append(li);
}

function syncEyes() {
  for (const p of parts) p.eye.textContent = p.group.visible ? '◉' : '○';
}

// ---- Picking -----------------------------------------------------------

const raycaster = new THREE.Raycaster();
const pointer = new THREE.Vector2();

function pick(event) {
  const r = renderer.domElement.getBoundingClientRect();
  pointer.set(((event.clientX - r.left) / r.width) * 2 - 1, -((event.clientY - r.top) / r.height) * 2 + 1);
  raycaster.setFromCamera(pointer, camera);
  const meshes = parts.filter((p) => p.group.visible).flatMap((p) => p.meshes);
  const hit = raycaster.intersectObjects(meshes, false)[0];
  return hit ? hit.object.userData.part : null;
}

let down = null;
const canvas = renderer.domElement;
canvas.addEventListener('pointerdown', (e) => { down = { x: e.clientX, y: e.clientY }; });
canvas.addEventListener('pointerup', (e) => {
  if (down && Math.hypot(e.clientX - down.x, e.clientY - down.y) < 5) {
    const part = pick(e);
    select(part && part === selected ? null : part);
  }
  down = null;
});
canvas.addEventListener('dblclick', (e) => {
  const part = pick(e);
  if (part) { select(part); focus(part); } else resetView();
});
canvas.addEventListener('pointermove', (e) => {
  if (e.buttons || e.pointerType !== 'mouse') return;
  const part = pick(e);
  const tip = $('tip');
  if (part) {
    tip.textContent = label(part.name);
    tip.style.left = e.clientX + 'px';
    tip.style.top = e.clientY + 'px';
    tip.hidden = false;
  } else {
    tip.hidden = true;
  }
  canvas.style.cursor = part ? 'pointer' : '';
  if (part !== hovered) { hovered = part; updateHighlights(); }
});
canvas.addEventListener('pointerleave', () => {
  $('tip').hidden = true;
  if (hovered) { hovered = null; updateHighlights(); }
});

// ---- Controls ----------------------------------------------------------

$('explode').addEventListener('input', (e) => {
  for (const tw of tweens) if (tw.step.kind === 'explode') tweens.delete(tw);
  setExplode(parseFloat(e.target.value));
});
$('explode-btn').addEventListener('click', () => animateExplode(explodeT > 0.5 ? 0 : 1));
$('reset').addEventListener('click', () => resetView());
$('show-all').addEventListener('click', () => {
  for (const p of parts) p.group.visible = true;
  syncEyes();
  if (selected) select(selected);
  updateHighlights();
});
$('card-close').addEventListener('click', () => select(null));
$('card-focus').addEventListener('click', () => selected && focus(selected));
$('card-hide').addEventListener('click', () => {
  if (!selected) return;
  const p = selected;
  setVisible(p, !p.group.visible);
  syncEyes();
});
$('card-isolate').addEventListener('click', () => {
  if (!selected) return;
  const isolated = parts.every((p) => p.group.visible === (p === selected));
  for (const p of parts) p.group.visible = isolated || p === selected;
  syncEyes();
  select(selected);
});
$('panel-toggle').addEventListener('click', () => $('panel').classList.toggle('open'));
window.addEventListener('keydown', (e) => {
  if (e.target.tagName === 'INPUT' && e.target.type !== 'range') return;
  if (e.key === 'e' || e.key === 'E') animateExplode(explodeT > 0.5 ? 0 : 1);
  else if (e.key === 'r' || e.key === 'R') resetView();
  else if (e.key === 'Escape') select(null);
});

// ---- Loading -----------------------------------------------------------

async function main() {
  const params = new URLSearchParams(location.search);
  const m = params.get('m') ?? 'throttle/throttle_box';
  if (!/^[a-z0-9_]+\/[a-z0-9_]+$/.test(m)) {
    message('Give the model as <code>?m=&lt;component&gt;/&lt;file&gt;</code>.');
    return;
  }
  const [component, file] = m.split('/');
  const base = `../${component}/`;

  const res = await fetch(`${base}${file}_parts.json`);
  if (!res.ok) {
    message(`There is no 3D view of <code>${m}</code> (no <code>${file}_parts.json</code>).`);
    return;
  }
  const manifest = await res.json();
  document.title = `${manifest.title} · 3D`;
  $('title').textContent = manifest.title;
  $('sub').textContent = `${manifest.component}/${manifest.file} · ${manifest.gitrev}`;
  $('readme').href = `${REPO}/blob/master/${manifest.component}/README.md`;
  if (Array.isArray(manifest.view)) eye = openscadEye(manifest.view);
  $('cockpit').hidden = m === 'frame/frame';

  const loader = new GLTFLoader();
  // A part: gzipped binary glTF, unpacked by the browser (unless the
  // server sent it gzip encoded and it is unpacked already)
  const load = async (file) => {
    const res = await fetch(base + file);
    if (!res.ok) throw new Error(`${file}: ${res.status}`);
    let glb = await res.arrayBuffer();
    const head = new Uint8Array(glb, 0, 2);
    if (head[0] === 0x1f && head[1] === 0x8b)
      glb = await new Response(new Blob([glb]).stream().pipeThrough(new DecompressionStream('gzip'))).arrayBuffer();
    return (await loader.parseAsync(glb, base)).scene;
  };
  let loaded = 0;
  $('progress').hidden = false;
  const objects = await Promise.all(manifest.parts.map(async (p) => {
    const object = await load(p.file);
    $('progress-bar').style.width = `${100 * ++loaded / manifest.parts.length}%`;
    return object;
  }));
  $('progress').hidden = true;

  manifest.parts.forEach((p, i) => {
    const part = {
      name: p.name,
      file: p.file,
      source: /^[a-z0-9_]+\/[a-z0-9_]+$/.test(p.source ?? '') ? p.source : null,
      explode: new THREE.Vector3(...p.explode),
      group: new THREE.Group(),
    };
    part.group.add(objects[i]);
    root.add(part.group);
    prepare(objects[i], part);
    addListItem(part);
    parts.push(part);
  });

  // ?exploded opens it exploded, ?part=<name> selects that part
  if (params.has('exploded')) setExplode(1);
  resetView(0);
  controls.update();
  updateHighlights();
  requestAnimationFrame(loop);

  const want = params.get('part');
  const part = parts.find((p) => p.name === want);
  if (part) { select(part); focus(part); }
}

main().catch((e) => {
  console.error(e);
  message(`Could not load the model: ${e.message}`);
});
