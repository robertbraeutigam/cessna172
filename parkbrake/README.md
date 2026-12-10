[Cockpit](../README.md) › Parking brake

# Parking brake

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=parkbrake/parkbrake"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_hero_dark.png"><img alt="Parking brake: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=parkbrake/parkbrake)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#parkbrake) · [Source](parkbrake.scad)

The handle hanging under the lower panel at the yoke column, like the
real one: pull it out against a spring, turn it down and it stays set in
a notch. A hall sensor sees it set, read by a Nano of its own under the
body's top plate.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, under 50 mA | none |

## How it works

The 172's parking brake handle. Like the real one it is not part of the
panel: it hangs under the lower panel, in line with the yoke column,
between the knees.

It works like the real one. Stowed, the handle lies horizontal, pointing
left, almost flush with the panel. To set the brake, pull it out 50 mm
against a spring (`pull`), turn it 90 degrees down to vertical and let
go: the spring pulls it back 8 mm (`notch`) into a notch, where it stays,
still 42 mm out (`set_out`). To release it, pull it out of the notch (the
8 mm), turn it back left, and the spring pulls it in.

- **Rod and handle**: a 6 mm steel rod with the printed handle on its
  front end and a printed collar on its back end. The handle is traced
  from a photo of a 172's (`handle_px`, scaled to `handle_len`, 100 mm
  from the axis to the tip). It has a short round hub on the rod and a
  horn on it: wide at the root, leaning towards the pilot and curving up
  to a rounded tip, its edges rounded. The rod goes through the hub into
  the horn's root. One M3 x 4 from behind the axis, where the root reaches
  furthest, presses on the rod, its head sunk in the root. The rod turns and
  slides in the body's front wall, the collar in the body's tube: those
  are the two bearings.
- **Gate**: the collar's lug is an M3 x 8 socket head screw through a
  slot in the tube wall, self tapping into the collar, its tip on the
  rod, so it also clamps the collar onto the rod. The slot is an h: along
  the tube at the bottom (stowed), a quarter turn round it at the front
  end, and from there a short notch back at the right (set). The spring, on the
  rod between the front wall and the collar, pushes the lug to the back
  end of the stowed slot or of the notch. The quarter turn is open only
  at the front, so the handle turns only when it is pulled out.
- **Sensor**: a 5 x 2 mm magnet in the collar's side comes over an A3144
  hall sensor in the tube wall only when the brake is set (the sensor at
  the left, behind the quarter turn by the notch). Set is a switch
  closed to GND.
- **Nano**: an Arduino Nano of its own, running MobiFlight, in the
  shared holder of [`lib/nano.inc.scad`](../lib/nano.inc.scad) under the
  top plate, left of the tube: component side down, its USB jack back. It
  drops into its pocket from below, and one screw holds a keeper over
  its far end. The sensor's legs run back along a groove in the tube
  wall, so its three wires to the Nano are a few centimetres long and
  stay under the plate; the USB cable leaves backwards under the bar to
  the powered USB hub. The holder starts behind the left bolt, so a hex
  key still reaches the bolt, and a 45 degree lead-in under its front
  end lets the body print on its front wall without supports.
- **Body**: it hangs under the frame's bottom bar at the yoke column, a
  top plate under the bar with two M5 bolts up into the bar's bottom slot
  (their heads under the plate, a hex key from below beside the tube).
  Under the plate are the tube, a web joining them, and a front wall in
  the sheet's front plane (the sheet ends at the bar's bottom, just over
  it). The plate is 68 mm wide (the Nano's holder left of the tube) and
  reaches 105 mm back, over the USB plug. The face is glued onto the
  front wall: 72 x 29 mm, 1 mm, its
  lower corners rounded, the PARK BRAKE label white letters standing out
  of it. The body is open at
  the bottom (the lug's head turns under the tube, the Nano goes in
  there) and at the tube's back (spring and collar go in there).

The [frame](../frame/README.md) places it (`park_*` in
`frame/frame.inc.scad` repeats its sizes) and checks it against the
knees: the body reaches to their height, and set, the handle hangs 100 mm
down from the axis, about 65 mm under `knee_z`; stowed, it reaches 100
mm left of the column. So all of it must stay in the gap between the
knees (`knee_gap`, MEASURE). Like in the airplane, it is only set while
parked.

The build checks that the spring fits over the rod and in the tube, goes
solid only past the full pull, and holds the handle in with some preload.
It also checks the following:

- The tube wall around the gate is thick enough.
- The lug screw holds in the collar, and the magnet clears the rod.
- The notch is long enough that the sensor does not see the magnet while
  the handle turns.
- The gate stays clear of the front wall, and the lug's head clears the
  plate's bolts.
- The bolts are on the plate, clear of the tube (a hex key reaches them
  from below) and of the front wall.
- The Nano's holder is on the plate, clear of the tube and behind the
  left bolt, the plate is thick enough for its keeper's screw, and the
  USB plug clears the tube.
- The label stays on the face, clear of the bar and the handle's hub.
- The handle's screw head stays inside the horn's root, and the screw
  is over the rod, clear of the hub.

## Print

| File | Parts |
|------|-------|
| `parkbrake.scad` | body (top plate, the front wall that is its face, tube with the gate and the sensor's pocket, the Nano's holder) and its lettering, handle, collar, the Nano's keeper (`nano_keeper`) |

Print the body on its front wall (the tube stands up, so the bore is
round), the face front side up, the handle on its side, the collar on
its end, the Nano's keeper flat. The body and the face are dark grey, the face's lettering
white, standing out of its front, so the second colour is only in the
top layers (small letters print there, not as inlays on the bed): load
`parkbrake_face.stl` and `parkbrake_face_white.stl` into the slicer as
one object with two parts and give each its filament. Print the handle
black.

The spring presses the collar on the gate all the time, so the body and
the collar print in PETG (PLA creeps under a constant load): the body
with 4 walls and 40 % infill (the tube's walls round the gate, the
plate's bolts), the collar solid (4 walls, 100 %). The handle prints
with 4 walls and 40 % (its screw on the rod, the pull). The slicer
project has these settings.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | 6 mm steel rod, 111 mm (`rod_len`; the throttle's rod) | handle to collar |
| 1 | compression spring, 10 mm OD, 0.8 mm wire, 80 mm free length, about 14 mm solid (`spring_*`, MEASURE) | pulls the handle in |
| 1 | A3144 hall sensor (the instruments' homing sensor) | set or not |
| 2 | disc magnet 5 x 1 mm, stacked (`magnet`) | in the collar |
| 1 | M3 x 8 socket head screw (`lug_screw`) | the lug, clamps the collar |
| 1 | M3 x 4 socket head screw (`hub_screw`) | the handle onto the rod |
| 1 | Arduino Nano (ATmega328P, 5 V, mini USB) | MobiFlight board of the parking brake |
| 1 | mini USB cable, long enough to the powered USB hub | the Nano to the PC |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper |
| - | 3 wires, about 10 cm; CA glue | sensor to the Nano; the magnets, the sensor and the face |
| 2 | M5 x 10 button head screw + T-nut | top plate up into the bottom bar (counted in the frame) |

The spring is a guess at a common one: any spring that slides over the
rod in the 14.4 mm tube works if its solid length plus the 50 mm pull
plus 1 mm is shorter than its free length by a few mm. The build checks
`spring_free` and `spring_solid`. A softer spring makes the handle
lighter (the 0.8 mm one is about 20 N pulled out; a 1.0 mm wire one about 50 N). The sensor and magnet
sizes are [`lib/stepper.inc.scad`](../lib/stepper.inc.scad)'s
(`sensor`, `magnet`, MEASURE).

## Assembly

1. Glue the two magnets into the collar's pocket (test the pole with the
   sensor first). Glue the sensor into its pocket and solder its three
   wires.
   Glue the face onto the front wall (CA or double sided tape), its rod
   hole on the wall's.
2. Put the spring into the tube from the back, the collar after it with
   its lug hole up, and push the rod in from the front through the front
   wall and the spring into the collar, up to the end of its hole.
   Optionally file a small flat on the rod under each screw so neither
   slips.
3. Push the collar in until its hole shows in the stowed slot (at the
   bottom) and screw the M3 x 8 lug through the slot into the collar, tight
   on the rod. Pull the rod and turn it: it must go through the gate
   freely.
4. Slide two T-nuts into the bottom bar's bottom slot at the yoke
   column, hold the body under the bar, its face in line with the
   sheet's front, and bolt the plate up into them (two M5, a hex key
   from below beside the tube).
5. Push the handle onto the rod, pointing left with the lug in the
   stowed slot. Tighten its M3 x 4 from behind the axis (the right side,
   under the horn's root).
6. Drop the Nano into its holder from below, component side down, its
   jack back, and screw its keeper on (one screw, until the Nano sits
   still). Solder the sensor's wires to it and plug the USB cable in.

## Wiring

The A3144 goes into its pocket at the left of the tube, its flat face
in, the legs back along the groove. Glue it in and solder three wires
to it; they go across under the plate to the Nano beside the tube:

| A3144 leg (flat face towards you) | Nano pin |
|-----------------------------------|----------|
| 1 (left) | 5V |
| 2 (middle) | GND |
| 3 (right) | D2 (`nano_sensor_pin`) |

**USB**: one port on the powered USB hub. The Nano and the sensor take
under 50 mA. The cable leaves the body backwards under the bottom bar.

The output is open collector: it pulls D2 to GND while the magnet is
over it (the brake set), and the Nano's internal pull-up keeps it high
otherwise. If it does not switch, the magnet is the wrong way round:
turn it over.

## MobiFlight

Flash the Nano with the MobiFlight firmware in the Connector and give it
the name *Parking brake*. Add a *Button* on D2 (with the Nano's internal
pull-up). On press, set the X-Plane dataref
`sim/cockpit2/controls/parking_brake_ratio` to 1. On release, set it to
0. **VERIFY** with DataRefTool that the X-Plane 172 moves its parking
brake handle with it.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=parkbrake/parkbrake&v=states"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_states_dark.png"><img alt="states" width="200" src="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_states.png"></picture></a><br><sub>states</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=parkbrake/parkbrake&v=set"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_set_dark.png"><img alt="set" width="200" src="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_set.png"></picture></a><br><sub>set</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=parkbrake/parkbrake&v=section"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_section_dark.png"><img alt="section" width="200" src="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_section.png"></picture></a><br><sub>section</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=parkbrake/parkbrake&v=gate"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_gate_dark.png"><img alt="gate" width="200" src="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_gate.png"></picture></a><br><sub>gate</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=parkbrake/parkbrake&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_exploded.png"></picture></a><br><sub>exploded</sub></td>
</tr></table>

---

← [Primer](../switchpanel/primer.md) · ↑ [Cockpit](../README.md) · [Throttle quadrant](../throttle/README.md) →
