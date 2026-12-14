# Cessna 172 Home Cockpit

Hardware project: a Cessna 172N cockpit for X-Plane, parts designed in
OpenSCAD and 3D printed. Each component is a top-level directory with the
same layout. Every `.scad` has a detailed header comment and every model a
page: read those for a component's design; this file lists only what
spans files.

## Components

Cross-file copies (keep in sync):
- `frame/frame.inc.scad` repeats the sizes of every component the frame
  carries; every component has a `cockpit_*` module (the instruments
  `*_parts`) that `frame.scad` places. Keep them when views change; a new
  component gets one.
- `switchpanel/panel.inc.scad` and `ignition/panel.inc.scad` are identical.
- `gear_2d` in `flaps/flaps.scad`, `pedestal/pedestal.scad` and
  `pedals/pedals.scad` copies `instruments/instrument.inc.scad`'s.
- `throttle/throttle_box.scad`'s view-only knob, clamp and pin copy
  `carb_heat_knob.scad`, `clamp.scad`, `pin.scad`.
- `yoke/psu.scad`'s `dc_d` equals `yoke/ffb.scad`'s `psu_d`.
- `fuelselector/fuelselector.scad`'s `bolts` are
  `pedestal/pedestal.scad`'s `fuel_bolts`.

Directories:
- `throttle/` — throttle quadrant (throttle, mixture, carb heat on linear
  pots), `throttle_box.scad` plus small parts.
- `flaps/` — flaps lever and servo-driven indicator panel.
- `pedestal/` — elevator trim wheel (EC11 encoder) and servo trim
  indicator, under the frame's bottom bar.
- `switchpanel/` — 172N lower-left switch panel: `switches.scad` (rockers,
  toggles, dummy breakers), `primer.scad`. The switches and the primer
  have a Nano each.
- `ignition/` — `ignition.scad` key switch (cam lock, hall sensors),
  `ignition.lua` (FlyWithLua starter hold), a Nano of its own in its
  back cap.
- `parkbrake/` — parking brake handle, a Nano of its own.
- `fuelselector/` — fuel selector (LEFT, BOTH, RIGHT, OFF; detents, hall
  sensors), hanging under the pedestal, a Nano of its own.
- `pedals/` — rudder pedals on the floor under the desk: each slides
  fore and aft on two 10 mm rods, linked by a rocker with centring
  springs; toe brakes pitch the pad onto a printed master cylinder with a
  slide pot. Its ESP32 is a Bluetooth (BLE) game controller
  (`pedals.ino`: rudder, left and right brake; USB only powers it), not
  MobiFlight.
- `yoke/` — `yoke.scad` control wheel, `ffb.scad` force feedback base
  (VPforce), `psu.scad` its 24 V supply box.
- `radio/` — KMA 26, two KX155, KT 76C in one cut-out, a Nano each.
  `radio.inc.scad` is the stack's standard and the perfboard machinery
  (`pb_*`).
- `compass/` — magnetic compass, drum card on a 28BYJ-48.
- `instruments/` — analogue instruments (`rpm`, `asi`, `vsi`, `ai`, `alt`,
  `hi`, `tc`, `cdi`). `instrument.inc.scad` is the standard instrument
  and holds the shared mechanism helpers (do not copy them into a file)
  and `carrier_slots` (a new instrument gets a place there);
  `twin_drive.inc.scad` is `hi`/`tc`'s two-motor drive. The frame checks
  each instrument's depth.
- `lib/` — not a component (no Makefile, no README): bought parts as
  includes the Makefiles copy into each `target/`: `nano.inc.scad` (the
  Arduino Nano and `nano_holder`, the one way every component holds its
  Nano), `stepper.inc.scad` (28BYJ-48, ULN2003, A3144, magnet),
  `usb.inc.scad`. Their names are global: a component must not reuse them
  or name an include like them.
- `viewer/` — not a component: the three.js 3D viewer page and `glb.py`.
- `mobiflight/` — not a component: `mobiflight.py` makes each Nano's
  board config (`.mfmc`) and the cockpit's MobiFlight project
  (`cessna172.mfproj`) from the `<dir>/<file>.mobiflight.toml` next to
  each page (`make mobiflight`, into `mobiflight/target/`). A spec is
  the page's wiring table and MobiFlight setup: keep them in sync; a new
  Nano gets one (`enabled = false` until built). Per-unit calibration is
  a spec's `[settings]`, overridden in the gitignored `local.toml`;
  `mobiflight.py --example` rewrites `local.example.toml` (the build fails
  while it is stale). `test_mobiflight.py` checks the output against the
  hand-made `reference.mfproj`.
- `slicer/` — not a component: `project.py` makes the slicer projects,
  `template.3mf` (a project saved in Anycubic Slicer Next) gives their
  printer, process and filament settings (a filament of each material).
- `frame/` — aluminium 2020 extrusion frame and panel sheets, no printed
  parts; `frame.scad` makes the complete cockpit views and the cut list.

## Documentation

Pages, renders and the 3D viewer follow the design system "Cessna 172
home cockpit" (https://claude.ai/artifact/7FBo2gwqgWy6nVszukZM5a); check
every change to them against it. Status badges are
`docs/status/<status>.svg` and `<status>-dark.svg`.

- Every model with views and parts has one page: `<dir>/README.md`, or
  `<dir>/<file>.md` in a directory with several models (its `README.md` is
  then the family page). Fixed order: breadcrumb, H1, hero, links line,
  summary, fact table (Status, Board, USB, Prints), sections (working
  principle, hardware with shop links, wiring, assembly, a *USB*
  paragraph), Views, previous/next footer (the reading order).
- A model's Name is only the first line of its `.scad`:
  `// <Name>: <description>`.
- The top-level `README.md` is the overview (hero, component grids,
  Building, Connections, Powered USB hub with the current table, Power);
  pages link there instead of repeating it.
- Keep pages in sync with design, parts and wiring changes (fact table and
  the hub table when board or current changes; badge when built). A new
  model gets a page, a place in the reading order and a grid cell; no
  other docs files. Links are relative.
- Images are not committed: `.github/workflows/build.yml` runs `make` in
  every component and on `master` deploys renders, parts and `viewer/` to
  `https://robertbraeutigam.github.io/cessna172/<component>/<file>`. It
  caches `target/` by source hashes; a changed `component.mk`, include or
  colour scheme re-renders the whole component.

## Building

Run `make` at the top (every component under one job server; `make
<component>` builds one) or in a component directory. OpenSCAD comes from
`$OPENSCAD` (the snapshot AppImage pinned in `build.yml` as
`OPENSCAD_APPIMAGE`, Manifold backend). Targets: `make`, `models`, `views`,
`parts`, `projects`, `clean`, and in a component `target/<file>`. The rules
are in `component.mk`; every component's `Makefile` is only `include
../component.mk` (a new component gets that line).

- `*.inc.scad` are included, not rendered; the Makefile copies them (and
  `lib/`'s) into `target/`, which models are rendered from, so paths
  resolve from `target/`. Only the frame `use`s other components
  (`use <../../<dir>/<file>.scad>`). Never reassign a variable an include
  defines: OpenSCAD silently takes the last value.
- Output goes to `target/` (not committed) with empty marker files; old
  STLs stay after a rename, so `make clean` if in doubt.
- `{{gitrev}}` in a source becomes the short git hash.

Marker comments, on the single line holding the whole statement; the name
is one word and the marker is the last thing on the line:
- `// Make module <name> [<colour>] [<material>] [<key>=<value> ...]` — STL
  `target/<file>_<name>.stl` of that line alone. A leading `//` does not
  disable it (it only hides it from the GUI); remove the marker to stop
  building it. Files without modules render whole, unless they only have
  views. Every file's STLs also go on plates in a slicer project,
  `target/<file>.project.3mf`: `<name>` prints in `<colour>` (black if
  none; `slicer/project.py`'s `COLOURS`), `<name>_<colour>` is a part of
  `<name>`'s object in that filament (so a coloured part's name ends in
  its colour), `<material>` is a filament type of the template (`pla`,
  the default, or `petg`) and `<key>=<value>` are the slicer's settings
  for the object (as its `project_settings.config` names them). Keep
  colours, materials and settings in step with the page's print notes.
- `// Ignore module` — never rendered (reference geometry).
- `// Make print <name> [<colour>,...]` — 2D, A4 PDF 1:1; with colours
  each layer is drawn with `print_color` set (`ink()`) and overlaid in
  order, so every layer draws the same registration marks.
- `// Make view <name> <rx>,<ry>,<rz>` — PNG in light and dark themes
  (one render on `viewer/colorschemes/`'s light ground, its ground
  swapped for the dark one); `main` (or the first) also makes hero and
  thumb. `hero`, `thumb`, `*_dark` are reserved.
- `// Make part <name> <x>,<y>,<z> [<component>/<file>]` — 3MF to
  `.glb.gz` for the 3D viewer, offset = exploded position. Every
  component has parts covering the whole assembly.
- Keep view-only geometry in `*_view` / `*_part` modules so it never
  reaches an STL.

## Design conventions

- Millimetres; `$fn` at the top; dimensions in named variables at the top,
  derived values computed, the same names reused across files.
- Bought-part values are grouped and marked MEASURE; `assert()`s check
  derived geometry so a wrong measurement fails the build.
- Holes: M3 3.2–3.3 mm, M3 self-tapping pilot 2.8, M2 pilot 2.1 (only
  ignition and perfboards; use M3 elsewhere), M4 / USB cable 4.2, M5 5.3
  (frame), 6 mm rods 6.2, rod nuts 11.2.
- Printer: Anycubic Kobra 3 V2, 255 x 255 mm bed (`bed = [255, 255]`
  checks). Its room has little ventilation: no ABS/ASA (PETG is fine).
- Lettering is a white second colour, never on the bed: a face is its
  own print, front up, letters raised 0.6 mm (`label_raise`, `face` and
  `face_white` STLs). Flush inlays face down only on small parts, letters
  at least 2.6 mm high.
- Perfboards (machinery in `radio/radio.inc.scad`): the face is laid out
  on the board's 2.54 mm grid; a board is a list of parts on holes with
  named nets that drives the model, the checks and its drawing view.
  Screws are M2 self-tapping through drilled-out grid holes (neighbouring
  holes free, 1.5 mm plus hole radius from the edge); uncut standard
  boards use their own M3 corner holes; boards in rails need no screws
  and keep their edge columns free.

## Verifying changes

After editing a `.scad` file, run `make` (or its single-file target) and
check it finishes without OpenSCAD errors or warnings.

## Git

Commit messages are short imperative summaries, e.g. `Add reverse pin`.
