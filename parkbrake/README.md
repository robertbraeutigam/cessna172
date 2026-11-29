# Parking brake

[Cessna 172 home cockpit](../README.md) / `parkbrake/`

The 172's parking brake handle, under the switch row below the yoke
column.

[![Parking brake](https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_montage.png)](https://robertbraeutigam.github.io/cessna172/parkbrake/parkbrake_montage.png)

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
  the tube at the top (stowed), a quarter turn round it at the front end,
  and from there a short notch back at the left (set). The spring, on the
  rod between the front wall and the collar, pushes the lug to the back
  end of the stowed slot or of the notch. The quarter turn is open only
  at the front, so the handle turns only when it is pulled out.
- **Sensor**: a 5 x 2 mm magnet in the collar's side comes over an A3144
  hall sensor in the tube wall only when the brake is set (the sensor at
  the right, behind the quarter turn by the notch). It is the only
  electrical part. It goes to the [switch panel's](../switchpanel/README.md)
  Nano rather than to a Nano of its own: set is a switch closed to GND,
  like the other switches.
- **Body**: a floor on the frame's bottom bar, under the yoke column,
  with two M5 bolts into the bar's top slot. On it are a front wall
  against the sheet's back with the tube, and a web under the tube. It is
  open at the top (the lug's head turns over the tube) and at the tube's
  back (spring and collar go in there). A bezel in front of the sheet
  covers the 10 mm hole for the rod and carries the PARK BRAKE label
  (white, flush). Two countersunk M3 go through the bezel and the sheet
  into the front wall.

The [frame](../frame/README.md) places it (`park_*` in
`frame/frame.inc.scad` repeats its sizes) and checks it against the
switch panel above it: the body against the switch panel's back, the
bezel and the stowed handle against its face. Set, the handle hangs 100 mm
down from the axis, about 55 mm under `knee_z`. Like in the airplane,
it is only set while parked.

| File | Parts |
|------|-------|
| `parkbrake.scad` | body (floor, front wall, tube with the gate and the sensor's pocket), bezel and its lettering, handle, collar |

The build checks that the spring fits over the rod and in the tube, goes
solid only past the full pull, and holds the handle in with some preload.
It also checks the following:

- The tube wall around the gate is thick enough.
- The lug screw holds in the collar, and the magnet clears the rod.
- The notch is long enough that the sensor does not see the magnet while
  the handle turns.
- The gate stays clear of the front wall, and the lug's head clears the
  floor bolts and the floor.
- The bolts are on the floor, clear of the tube.
- The bezel screws fit the front wall, and the bezel covers the sheet's
  hole.
- The handle's screw head stays inside the horn's root, and the screw
  is over the rod, clear of the hub.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | 6 mm steel rod, 117 mm (`rod_len`; the throttle's rod) | handle to collar |
| 1 | compression spring, 10 mm OD, 0.8 mm wire, 80 mm free length, about 14 mm solid (`spring_*`, MEASURE) | pulls the handle in |
| 1 | A3144 hall sensor (the instruments' homing sensor) | set or not |
| 2 | disc magnet 5 x 1 mm, stacked (`magnet`) | in the collar |
| 1 | M3 x 8 socket head screw (`lug_screw`) | the lug, clamps the collar |
| 1 | M3 x 4 socket head screw (`hub_screw`) | the handle onto the rod |
| 2 | M3 x 10 countersunk screw | bezel through the sheet into the body |
| - | 3 wire hookup cable, about 30 cm; CA glue | sensor to the switch panel's Nano |
| 2 | M5 x 10 button head screw + T-nut | floor into the bottom bar (counted in the frame) |

The spring is a guess at a common one: any spring that slides over the
rod in the 14.4 mm tube works if its solid length plus the 50 mm pull
plus 1 mm is shorter than its free length by a few mm. The build checks
`spring_free` and `spring_solid`. A softer spring makes the handle
lighter (the 0.8 mm one is about 20 N pulled out; a 1.0 mm wire one about 50 N). The sensor and magnet
sizes are [`lib/stepper.inc.scad`](../lib/stepper.inc.scad)'s
(`sensor`, `magnet`, MEASURE).

## Print

Print the body on its front wall (the tube stands up, so the bore is
round), the bezel front down, the handle on its side, the collar on its
end. The bezel is dark grey with white lettering in the first layers:
load `parkbrake_bezel.stl` and `parkbrake_bezel_white.stl` into the
slicer as one object with two parts and give each its filament. Print
the handle black.

## Wiring

**USB**: none of its own. The sensor runs from the switch panel's Nano
and adds a few mA to it (see its *USB* paragraph).

The A3144 goes into its pocket at the right of the tube, its flat face
in, the legs back along the groove. Glue it in and solder a 3 wire
cable to it. The cable goes up behind the sheet to the switch panel's
Nano (it is just above):

| A3144 leg (flat face towards you) | Switch panel Nano |
|-----------------------------------|-------------------|
| 1 (left) | 5V |
| 2 (middle) | GND |
| 3 (right) | D12 |

The output is open collector: it pulls D12 to GND while the magnet is
over it (the brake set), and the Nano's internal pull-up keeps it high
otherwise. If it does not switch, the magnet is the wrong way round:
turn it over.

## Assembly

1. Glue the two magnets into the collar's pocket (test the pole with the
   sensor first). Glue the sensor into its pocket and solder its cable.
2. Put the spring into the tube from the back, the collar after it with
   its lug hole up, and push the rod in from the front through the front
   wall and the spring into the collar, up to the end of its hole.
   Optionally file a small flat on the rod under each screw so neither
   slips.
3. Push the collar in until its hole shows in the stowed slot (at the
   top) and screw the M3 x 8 lug through the slot into the collar, tight
   on the rod. Pull the rod and turn it: it must go through the gate
   freely.
4. Push the rod through the sheet's hole from behind and stand the body
   on the bottom bar, its front wall against the sheet. Bolt the floor
   into the bar's top slot (two M5).
5. Hold the bezel on the sheet over the rod, drill the sheet through its
   two holes and screw it on into the front wall.
6. Push the handle onto the rod, pointing left with the lug in the
   stowed slot. Tighten its M3 x 4 from behind the axis (the right side,
   under the horn's root).
7. Wire the sensor to the switch panel's Nano.

## MobiFlight

In the switch panel's MobiFlight configuration, add a *Button* on D12
(with the Nano's internal pull-up). On press, set the X-Plane dataref
`sim/cockpit2/controls/parking_brake_ratio` to 1. On release, set it to
0. **VERIFY** with DataRefTool that the X-Plane 172 moves its parking
brake handle with it.
