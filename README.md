# Cessna 172 home cockpit

A home cockpit of the Cessna 172N for the X-Plane flight simulator: 3D printed parts designed in [OpenSCAD](https://openscad.org/), around cheap off-the-shelf switches, potentiometers, steppers and servos. Every component has an Arduino Nano of its own running [MobiFlight](https://www.mobiflight.com/), on one USB cable to a powered hub. The yoke's force feedback base runs on a [VPforce](https://docs.vpforce.eu/products/diy-kits/) controller beside the wheel's Nano, and the rudder pedals are a Bluetooth game controller on an ESP32 instead.

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_hero_dark.png"><img alt="The complete cockpit: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/frame/frame_hero.png"></picture></a>

**[Explore the cockpit in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame)**

## Components

### Structure

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="frame/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_thumb_dark.png"><img alt="Cockpit frame" width="180" src="https://robertbraeutigam.github.io/cessna172/frame/frame_thumb.png"></picture></a><br><b><a href="frame/README.md">Cockpit frame</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Flight controls

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="yoke/yoke.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/yoke_thumb_dark.png"><img alt="Control wheel" width="180" src="https://robertbraeutigam.github.io/cessna172/yoke/yoke_thumb.png"></picture></a><br><b><a href="yoke/yoke.md">Control wheel</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="yoke/ffb.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_thumb_dark.png"><img alt="Force feedback base" width="180" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_thumb.png"></picture></a><br><b><a href="yoke/ffb.md">Force feedback base</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="yoke/psu.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/psu_thumb_dark.png"><img alt="Power supply" width="180" src="https://robertbraeutigam.github.io/cessna172/yoke/psu_thumb.png"></picture></a><br><b><a href="yoke/psu.md">Power supply</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="yoke/lock.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/lock_thumb_dark.png"><img alt="Control lock" width="180" src="https://robertbraeutigam.github.io/cessna172/yoke/lock_thumb.png"></picture></a><br><b><a href="yoke/lock.md">Control lock</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
<tr></tr><tr>
<td align="center" width="25%"><a href="pedals/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedals/pedals_thumb_dark.png"><img alt="Rudder pedals" width="180" src="https://robertbraeutigam.github.io/cessna172/pedals/pedals_thumb.png"></picture></a><br><b><a href="pedals/README.md">Rudder pedals</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Instruments

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="compass/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/compass/compass_thumb_dark.png"><img alt="Compass" width="180" src="https://robertbraeutigam.github.io/cessna172/compass/compass_thumb.png"></picture></a><br><b><a href="compass/README.md">Compass</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/built-dark.svg"><img alt="Built" src="https://robertbraeutigam.github.io/cessna172/status/built.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/asi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/asi_thumb_dark.png"><img alt="Airspeed indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/asi_thumb.png"></picture></a><br><b><a href="instruments/asi.md">Airspeed indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/ai.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/ai_thumb_dark.png"><img alt="Attitude indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/ai_thumb.png"></picture></a><br><b><a href="instruments/ai.md">Attitude indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/alt.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/alt_thumb_dark.png"><img alt="Altimeter" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/alt_thumb.png"></picture></a><br><b><a href="instruments/alt.md">Altimeter</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
<tr></tr><tr>
<td align="center" width="25%"><a href="instruments/tc.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/tc_thumb_dark.png"><img alt="Turn coordinator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/tc_thumb.png"></picture></a><br><b><a href="instruments/tc.md">Turn coordinator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/hi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/hi_thumb_dark.png"><img alt="Heading indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/hi_thumb.png"></picture></a><br><b><a href="instruments/hi.md">Heading indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/vsi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/vsi_thumb_dark.png"><img alt="Vertical speed indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/vsi_thumb.png"></picture></a><br><b><a href="instruments/vsi.md">Vertical speed indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="instruments/rpm.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/rpm_thumb_dark.png"><img alt="RPM indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/rpm_thumb.png"></picture></a><br><b><a href="instruments/rpm.md">RPM indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
<tr></tr><tr>
<td align="center" width="25%"><a href="instruments/cdi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/cdi_thumb_dark.png"><img alt="NAV indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/cdi_thumb.png"></picture></a><br><b><a href="instruments/cdi.md">NAV indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Radios

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="radio/kma26.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_thumb_dark.png"><img alt="KMA 26 audio panel" width="180" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_thumb.png"></picture></a><br><b><a href="radio/kma26.md">KMA 26 audio panel</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="radio/kx155.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kx155_thumb_dark.png"><img alt="KX155 NAV/COM" width="180" src="https://robertbraeutigam.github.io/cessna172/radio/kx155_thumb.png"></picture></a><br><b><a href="radio/kx155.md">KX155 NAV/COM</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="radio/kt76c.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_thumb_dark.png"><img alt="KT 76C transponder" width="180" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_thumb.png"></picture></a><br><b><a href="radio/kt76c.md">KT 76C transponder</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Lower panel

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="ignition/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/ignition/ignition_thumb_dark.png"><img alt="Ignition" width="180" src="https://robertbraeutigam.github.io/cessna172/ignition/ignition_thumb.png"></picture></a><br><b><a href="ignition/README.md">Ignition</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/older-dark.svg"><img alt="Built (older version)" src="https://robertbraeutigam.github.io/cessna172/status/older.svg"></picture></td>
<td align="center" width="25%"><a href="switchpanel/switches.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_thumb_dark.png"><img alt="Switches" width="180" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_thumb.png"></picture></a><br><b><a href="switchpanel/switches.md">Switches</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="switchpanel/primer.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_thumb_dark.png"><img alt="Primer" width="180" src="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_thumb.png"></picture></a><br><b><a href="switchpanel/primer.md">Primer</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="parkbrake/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_thumb_dark.png"><img alt="Parking brake" width="180" src="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_thumb.png"></picture></a><br><b><a href="parkbrake/README.md">Parking brake</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

### Engine and trim

<table>
<tr></tr><tr>
<td align="center" width="25%"><a href="throttle/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/throttle/throttle_box_thumb_dark.png"><img alt="Throttle quadrant" width="180" src="https://robertbraeutigam.github.io/cessna172/throttle/throttle_box_thumb.png"></picture></a><br><b><a href="throttle/README.md">Throttle quadrant</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/older-dark.svg"><img alt="Built (older version)" src="https://robertbraeutigam.github.io/cessna172/status/older.svg"></picture></td>
<td align="center" width="25%"><a href="flaps/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/flaps/flaps_thumb_dark.png"><img alt="Flaps panel" width="180" src="https://robertbraeutigam.github.io/cessna172/flaps/flaps_thumb.png"></picture></a><br><b><a href="flaps/README.md">Flaps panel</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="pedestal/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_thumb_dark.png"><img alt="Pedestal" width="180" src="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_thumb.png"></picture></a><br><b><a href="pedestal/README.md">Pedestal</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="fuelselector/README.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_thumb_dark.png"><img alt="Fuel selector" width="180" src="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_thumb.png"></picture></a><br><b><a href="fuelselector/README.md">Fuel selector</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr>
</table>

## Building

Every component's page has its parts list, wiring, MobiFlight setup and
assembly. The STLs, the slicer projects, the paper prints (PDF) and the pictures are rendered
from `master` and published on the
[project page](https://robertbraeutigam.github.io/cessna172/); every
component's page links its own and its 3D view.

To render them yourself, run `make -j` at the top (every component, or
`make <component>` for one) or `make` in a component directory (`make
models`, `make views`, `make parts`, `make projects`, `make target/<file>`, `make clean`).
OpenSCAD comes from the `OPENSCAD` environment variable: a development
snapshot (the AppImage pinned in the [Build](.github/workflows/build.yml)
workflow) for its fast Manifold backend; views need a display
(`OPENSCAD="xvfb-run -a openscad"` on a headless machine), the colour
prints [qpdf](https://qpdf.sourceforge.io/). Output goes to `target/`.

- **Printer**: an Anycubic Kobra 3 V2 (255 x 255 mm bed); the large
  parts are checked against it.
- **Measure first**: values that depend on bought parts are marked
  MEASURE in the source, and `assert()`s check the geometry still fits,
  so a wrong measurement fails the build instead of printing a bad part.
  The Nano's pocket is snug (0.15 mm a side): measure your Nano
  (`nano_board` in [`lib/nano.inc.scad`](lib/nano.inc.scad)), clones
  differ. The stepper parts are in
  [`lib/stepper.inc.scad`](lib/stepper.inc.scad), the USB plug in
  [`lib/usb.inc.scad`](lib/usb.inc.scad).
- **Lettering** is a second print in white filament, standing out of the
  face.
- **Slicer projects**: `<file>.project.3mf` opens in Anycubic Slicer
  Next (or Orca Slicer) with every part of the file on a plate of its
  own, named by it, each a filament in its colour (the
  lettering's white part already in its face), and the printer, process
  and filament settings of [`slicer/template.3mf`](slicer/template.3mf)
  (the 0.20 mm standard profile for the Kobra 3 V2, Anycubic PLA and
  PETG: the parts their pages print in PETG are marked so). To change
  them, save a project with the settings you want over that file, a
  filament of each material in it. A
  part that needs more (supports, walls, infill) carries the slicer's
  settings on its STL's marker, see
  [`slicer/project.py`](slicer/project.py). Parts printed more than once
  are on their plate once: copy them in the slicer.

## Connections

Every component has its own Arduino Nano running
[MobiFlight](https://www.mobiflight.com/) (each radio unit too), with one USB
cable to a powered USB hub on the desk and one cable from there to the
PC, so each component is tested on the bench with nothing but its
cable. Switches go to GND on the Nano's internal pull-ups. The Nano sits
in a printed holder that takes the cable's pull and push. The
[rudder pedals](pedals/README.md) are the exception: their ESP32 is
a Bluetooth game controller (rudder and the two toe brakes as axes), which
X-Plane takes directly, not through MobiFlight; their USB cable only
powers it.

The MobiFlight Connector (Windows only) flashes the boards (give each
the component's name: it tells identical Nanos apart whatever their COM
port) and talks to X-Plane 11/12 directly through datarefs and commands.
One configuration file holds the whole cockpit. MobiFlight cannot hold a
command while a button is pressed
([MobiFlight-Connector#2405](https://github.com/MobiFlight/MobiFlight-Connector/issues/2405)),
so the ignition's START is held by a FlyWithLua script (see
[In X-Plane](ignition/README.md#in-x-plane)).

The Connector's files are made from a spec next to each page,
`<component>/<file>.mobiflight.toml` (the board's devices on their pins
and its datarefs and commands): `make mobiflight` (Python 3.11 or newer)
writes each Nano's board configuration, `mobiflight/target/<name>.mfmc`
(in the Connector's controller settings: load it onto the named Nano
and upload it), and the cockpit's project, `cessna172.mfproj`, with a
config file per Nano, bound to the Nanos by their names. Values marked
GUESS or VERIFY in a spec are to be checked in DataRefTool and on the
bench. A board not built yet is `enabled = false` in its spec and left
out.

Your own cockpit's values go in `mobiflight/local.toml`, which git
ignores: copy `mobiflight/local.example.toml` (every board and setting
with its default, commented out) and set what differs, a table per
board: `enabled` (the boards you have built), `serial` (the Nano's, so
the project binds to it at once; `python3 mobiflight/mobiflight.py
--serials <a project the Connector saved>` prints them), `name` (the
Nano's, if not the board's) and the spec's calibration settings, such as
the [compass](compass/README.md#mobiflight)'s N `offset`. After a `git
pull`, run `make mobiflight` and import the project again: changes and
your values both come through. `make mobiflight` first checks the
generator against `mobiflight/reference.mfproj`, a project with the
compass and the ignition set up by hand in the Connector.

## Powered USB hub

It stands on the desk right of the yoke. The six-pack, the NAV
indicators, the RPM, the compass, the four radio units, the lower panel
(switch panel, ignition, primer, throttle, flaps), the parking brake,
the pedestal, the fuel selector, the yoke (wheel and VPforce controller),
the rudder pedals and the Saitek devices make about 28 ports: two
16 port hubs, one into the other.

The current is the limit, and it flows all the time: MobiFlight cannot
switch a stepper's coils off at rest, so every 28BYJ-48 holds its
position at about 0.25 A, warm. Each component's page has its own
figure in its *USB* paragraph:

| | Each | Total |
|---|---|---|
| Compass (1 stepper) | 0.25 A | 0.25 A |
| ASI, VSI, RPM, NAV 1, NAV 2 (1 stepper) | 0.3 A | 1.5 A |
| AI, altimeter, HI, TC (2 steppers) | 0.55 A | 2.2 A |
| Radio units | 0.1-0.15 A | 0.5 A |
| Switch panel, ignition, primer, parking brake, throttle, flaps, pedestal, fuel selector, yoke | under 0.05 A | 0.45 A |
| Rudder pedals (ESP32, Bluetooth) | 0.15 A | 0.15 A |
| **All the time** | | **about 5 A** |
| Servos moving (NAV flags, trim and flaps indicators) | 0.15-0.3 A, 0.7 A stalled | up to 1 A more |

So about 25 W at 5 V, steadily, and up to 6 A. That is more than most
"powered" hubs give (often 2-3 A shared by all ports; too little shows
as boards resetting and needles losing their home):

- Supply: 5 V / 8 A (40 W) or more, or split it: the instruments and the
  compass (4 A) on one hub with its own 5 V / 5 A supply, the rest on
  the other.
- Ports: at least 1 A each (BC 1.2 charging ports, or "x A per port"):
  a two stepper instrument takes 0.55 A continuously, more than a
  plain 500 mA port.
- The Nano's 5V pin is behind a 0.5 A diode: in the two stepper
  instruments, and where a servo resets the Nano, feed the ULN2003
  boards or the servo from the USB 5 V before the diode. Put a 470 uF
  capacitor across a servo's supply at the servo.
- Short cables of a decent gauge (thin ones drop voltage).
- Multi-TT (a transaction translator for each port): the Nanos and the
  VPforce controller are full speed (12 Mbit/s) devices, and behind a
  single-TT hub they all share one 12 Mbit/s link. VPforce advises
  against other hubs; its controller can also go straight into the PC.

## Power (later)

USB only for now. The force feedback yoke's VPforce controller has a
24 V 15 A supply of its own in a printed box
([Power supply](yoke/psu.md)), with an emergency stop on the motor power
within the pilot's reach (see [Force feedback base](yoke/ffb.md)). With
lighting comes one more 24 V PSU with fused branches, a DC-DC converter
to a 5 V bus and one star ground at the PSU. Bigger loads (backlighting, the
steppers) can then move to the 5 V bus with a 2 pin plug per component
(e.g. JST-VH), their GND joined to the Nano's there, not over USB.
