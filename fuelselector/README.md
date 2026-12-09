[Cockpit](../README.md) › Fuel selector

# Fuel selector

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=fuelselector/fuelselector"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_hero_dark.png"><img alt="Fuel selector: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=fuelselector/fuelselector)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#fuelselector) · [Source](fuelselector.scad)

The 172N's fuel selector at the foot of the pedestal: a handle on a
placard, pointing at LEFT, BOTH, RIGHT or OFF, with a detent at each. A
hall sensor per position goes to the pedestal's Nano (it needs no Nano of
its own).

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | on the pedestal's Nano | none of its own, about 20 mA | none |

## How it works

In the 172N the fuel selector valve's handle lies on the floor at the
foot of the pedestal, over a placard. It points at the tank the engine
feeds from: BOTH forward (towards the panel), LEFT and RIGHT to the
sides, OFF back (towards the pilot). It turns all the way round and
clicks into each position.

Here it is a box hanging under the [pedestal](../pedestal/README.md),
150 x 201 mm and 30 mm high (`body_w`, `body_y`, `body_h`). Its top is
flat. Under the pedestal it is screwed up into the pedestal's bottom. In
front of the pedestal it reaches 126 mm out towards the pilot, and that
part of the top is the deck: the placard and the handle lie on it. The
box is open at the bottom, and everything goes in from there.

- **Placard**: the face, a black 1.2 mm print glued onto the deck, laid
  out like the X-Plane 172N's: BOTH 40 GAL at the top between TAKEOFF
  LANDING and ALL FLIGHT ATTITUDES, FUEL SELECTOR at the top right, LEFT
  and RIGHT 20 GAL with LEVEL FLIGHT ONLY under them, and behind the
  handle a white cross, its four arms pointed, OFF in its back arm. The
  labels are white letters standing out of the face, at least 48 mm from
  the axis (`label_r`), beyond the handle's tip. The cross and OFF are
  under the handle's sweep, so they are flush: white in the face's top
  0.6 mm (`inlay_d`). Four raised dots near the corners are the real
  placard's screws.
- **Handle**: a silver blade standing on the face, 22 mm high
  (`handle_h`), its top edges rounded. It is 45 mm from the axis to the
  pointer's tip (`tip`) and has a short, wide tail.
- **Rotor and bearing**: under the deck a printed rotor (40 mm, `rotor_d`)
  turns on its sleeve. The sleeve goes up through the deck and a boss
  under it (a 15 mm long bearing) and ends 6 mm above the face in a
  D-shaped key. The handle goes onto the key; the D lets it go on only
  one way. An M3 x 35 from the rotor's bottom, up through the sleeve,
  screws into the handle. The handle on the face and the rotor under the
  boss hold each other in.
- **Detents**: like the [ignition](../ignition/README.md)'s, a 6 mm steel
  ball pushed by a spring in a radial channel. The channel is in a block
  beside the rotor, towards the pilot, and the ball clicks into one of
  four grooves in the rotor's rim, one for each position. The rotor's
  top edge is chamfered, so it pushes the ball back as it goes in.
- **Sensing**: a 5 x 2 mm magnet in the rotor's top face, 45 degrees from
  the pointer (`mag_a`), comes under one of four A3144 hall sensors in
  pockets in the boss's bottom face, 0.9 mm away. The 45 degrees keep
  the sensors' legs clear of the detent block. Each position is a switch
  to GND on the [pedestal's](../pedestal/README.md) Nano, closed while
  the handle is in it; between positions none is.
- **Mounting**: two M3 x 12 socket head screws go from inside the
  pedestal down through its bottom into two bosses on the selector's top
  plate (`bolts`, 80 mm apart, 55 mm behind the pedestal's face). Drive
  them with an L hex key reaching in through the pedestal's open back.
  The wires go up through a hole in both (`wire_hole`). The pedestal
  hangs from the frame's bottom bar, so the selector does as well.

The [frame](../frame/README.md) places it under the pedestal
(`fuel_*` in `frame/frame.inc.scad` repeats its sizes). Its deck is
290 mm below the desk top, about 420 mm over the floor: below the knees,
so the build checks that it stays right of the leg room. Reach down
beside the right knee for it, as in the airplane.

The build checks the following:

- The body fits the printer and stays under the pedestal, its back
  short of the pedestal's open back.
- The handle at BOTH clears the pedestal's face.
- The labels stay on the face, out of the handle's sweep and clear of
  each other and of the cross, OFF inside the cross's arm.
- The magnet is close enough to the sensors, and never near two at
  once.
- The sensors' legs clear the detent block, and the sensor pockets
  clear the bearing.
- The handle's screw holds in enough of the handle and does not come
  out of its top.
- The mounting screws suit their bosses, and the screw heads inside the
  pedestal clear its walls, cheeks and Nano holder
  ([`pedestal.scad`](../pedestal/pedestal.scad) checks those).

## Print

| File | Parts |
|------|-------|
| `fuelselector.scad` | body (top plate with the deck, walls, the bearing boss with the sensor pockets, the detent block, the mounting bosses), face and its lettering, handle, rotor |

Print the body on its top (the deck on the bed: the walls, the bosses
and the detent block stand on it, the sensor pockets open upwards). Print
the face front side up, the handle standing on its bottom, and the rotor
on its bottom with the sleeve up. The body is dark grey, the face black.
Its white is only in the top layers (the labels standing out of its
front, the cross and OFF flush in it): load `fuelselector_face.stl` and
`fuelselector_face_white.stl` into the slicer as one object with two
parts and give each its filament. Print the handle silver and the rotor
light grey, both with 4 walls and 40 % infill (the screw in the handle,
the grooves in the rotor). The slicer project has these settings.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 4 | A3144 hall sensor (the instruments' homing sensor) | one per position |
| 2 | disc magnet 5 x 1 mm, stacked (`magnet`) | in the rotor |
| 1 | 6 mm steel ball + spring, OD under 6 mm, about 10 mm long (`detent_spring_*`, the ignition's) | detents |
| 1 | M3 x 35 socket head screw (`ax_screw`) | the rotor to the handle |
| 2 | M3 x 12 socket head screw (`bolt_screw`) | from inside the pedestal into the selector |
| - | 6 wire cable, about 40 cm (4 signals, 5 V, GND); heat shrink; CA glue | sensors to the pedestal's Nano; the magnets, the sensors and the face |

The sensor and magnet sizes are
[`lib/stepper.inc.scad`](../lib/stepper.inc.scad)'s (`sensor`, `magnet`,
MEASURE). The detent spring is a MEASURE value: any spring that slides
into the 6.3 mm channel behind the ball and is a little longer than its
room works. A stiffer one makes the clicks firmer.

## Assembly

1. Glue the two magnets into the rotor's pocket (test the pole with a
   sensor first). Glue the four sensors into their pockets in the boss's
   bottom face, flat face down, the legs out along the grooves and bent
   down past the boss. Solder the wires to the legs, heat shrink on each
   (see *Wiring*). Glue the face onto the deck (CA or double sided tape),
   its hole on the bearing.
2. Hang the pedestal under the frame first. Thread the cable up through
   the wire holes and screw the selector up under the pedestal: the two
   M3 x 12 from inside the pedestal, down through its bottom into the
   bosses (an L hex key from the pedestal's open back).
3. Push the spring and the ball into the detent channel. Hold the ball
   in and push the rotor up from below, its sleeve through the bearing,
   until it clicks into a groove.
4. Put the handle onto the key (the D fits one way), hold it down and
   screw the M3 x 35 up through the rotor into it, tight. Turn it: it
   must click into each position.
5. Wire the sensors to the pedestal's Nano.

## Wiring

**USB**: none of its own. The four sensors run from the pedestal's Nano
and add about 20 mA to it (see its *USB* paragraph).

The cable runs from the sensors along the inside of the body to the
wire hole, up through the pedestal's bottom to its Nano, right above
it. Join the four sensors' 5 V legs and their GND legs to one wire each.

| A3144 leg (flat face towards you) | Pedestal Nano |
|-----------------------------------|---------------|
| 1 (left), each sensor | 5V |
| 2 (middle), each sensor | GND |
| 3 (right), the RIGHT sensor | D4 |
| 3 (right), the BOTH sensor | D5 |
| 3 (right), the LEFT sensor | D6 |
| 3 (right), the OFF sensor | D7 |

Each sensor sits 45 degrees counterclockwise (seen from above) from its
position: the RIGHT sensor forward right of the axis, the BOTH sensor
forward left, the LEFT sensor back left, the OFF sensor back right. The
output is open collector: it pulls its pin to GND while the magnet is
under it, and the Nano's internal pull-up keeps it high otherwise. If
none switches, the magnet is the wrong way round: turn it over.

## MobiFlight

In the pedestal's MobiFlight configuration, add four *Buttons* (with the
Nano's internal pull-ups). On press, each sets the X-Plane dataref
`sim/cockpit2/fuel/fuel_tank_selector` to its position:

| Button | Position | Value |
|--------|----------|-------|
| D4 | RIGHT | 3 |
| D5 | BOTH | 4 |
| D6 | LEFT | 1 |
| D7 | OFF | 0 |

Release does nothing: between positions the sim keeps the last one.
**VERIFY** with DataRefTool that the X-Plane 172 moves its selector with
it (0 none, 1 left, 2 center, 3 right, 4 all), as dataref names and
values change between versions. The commands `sim/fuel/fuel_selector_lft`,
`_rgt`, `_all` and `_none` do the same.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=fuelselector/fuelselector&v=top"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_top_dark.png"><img alt="top" width="200" src="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_top.png"></picture></a><br><sub>top</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=fuelselector/fuelselector&v=positions"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_positions_dark.png"><img alt="positions" width="200" src="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_positions.png"></picture></a><br><sub>positions</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=fuelselector/fuelselector&v=section"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_section_dark.png"><img alt="section" width="200" src="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_section.png"></picture></a><br><sub>section</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=fuelselector/fuelselector&v=below"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_below_dark.png"><img alt="below" width="200" src="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_below.png"></picture></a><br><sub>below</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=fuelselector/fuelselector&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/fuelselector/fuelselector_exploded.png"></picture></a><br><sub>exploded</sub></td>
</tr></table>

---

← [Pedestal](../pedestal/README.md) · ↑ [Cockpit](../README.md)
