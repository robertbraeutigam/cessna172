[Cockpit](../README.md) › [Instruments](README.md) › Altimeter

# Altimeter

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/alt"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/alt_hero_dark.png"><img alt="Altimeter: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/instruments/alt_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/alt)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#instruments) · [Source](alt.scad)

The six-pack's top right instrument: two needles (100 ft and 1000 ft) on concentric shafts, a 28BYJ-48 stepper each, and two Kollsman windows (inHg and hPa) set by one knob on a 10 turn pot.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, 0.55 A all the time | face and Kollsman ring (black and white) |

## How it works

The six-pack's top right instrument, like the 172N's, but with two
needles (100 ft and 1000 ft): the airplane stays under 10000 ft, so the
10000 ft needle is left out. Like the dual scale altimeters, it has two
Kollsman windows, inHg at 3 o'clock and hPa at 9 o'clock (for QNH in
Europe), set by one knob at the lower left. Its case front is the
standard's (the 81 mm hole, the lip, the glass), but the lower left
screw's place is the knob's, so it has three screws. Behind it are two
28BYJ-48 steppers, one behind the other, and it is 114 mm deep behind the
sheet (`alt_depth`): like the AI it is in the top row, over the force
feedback yoke's housing (the frame checks it).

- **Needles**: the 100 ft needle (long, in front) is pressed onto a 3 mm
  steel axle, the 1000 ft needle (short and wide) onto a 4 mm brass tube
  round the axle (0.45 mm wall: the axle turns in it). A real altimeter
  drives them through clockwork; here each has a motor of its own, so
  each one homes on its own and a lost step never shows as the wrong
  thousands. Above 10000 ft the 1000 ft needle simply goes round again.
- **100 ft**: the axle goes back through everything to motor C on the
  rear plate, its shaft on the axis; a printed coupler joins them (no
  gears: 2.04 steps a foot). A magnet in the coupler passes a sensor in
  the rear plate.
- **1000 ft**: a 14 tooth gear on the tube, in the gear layer next to
  the back plate, turned by a 28 tooth gear on motor B on the back
  plate. The needle turns twice per motor turn (0.10 steps a foot), so
  the motor's one home a turn is one place of the needle. The magnet in
  the motor gear passes a sensor in the back plate.
- **Kollsman windows**: a disc behind the dial carries a printed paper
  ring with two scales of the same setting: inHg inside (28.1 to 31.0,
  numbers every 0.1, ticks every 0.02) and hPa outside (952 to 1049,
  numbers every 5, ticks every 1; 1 inHg is 33.86 hPa). Two windows in
  the dial show them, each only over its own scale: inHg at 3 o'clock,
  hPa at 9 o'clock. A white index beside each window points at the
  setting (1013 hPa with 29.92 inHg).
  The knob turns it: the knob's pinion (14 teeth) turns an idler (23
  teeth, on a steel pin from the back plate; both in the gear layer in
  front of motor B's), whose pinion (13 teeth) turns an internal ring
  gear (90 teeth) on the disc's back, 3.2 knob turns per inHg. Clockwise
  raises the setting. The knob is on a 10 turn pot, read by MobiFlight:
  it gives the setting absolutely, so the windows and X-Plane never drift
  apart, and the pot's end stops end the scales. X-Plane gets inHg; the
  hPa window needs nothing of its own.
- **Keeper**: the disc turns on a hub on the dial's back, the keeper
  holds it there. The keeper's two legs go back to the back plate (pins
  into it) and press the dial forward against a spacer ring and the
  glass; pins on the dial's hub go into the keeper, so the windows stay
  at 3 and 9 o'clock.
- **Back**: motor B on the back plate's back (beside the axle), the pot
  down left. Four posts carry the rear plate with motor C; four more
  carry the board carrier with the two ULN2003 boards and the Nano facing
  back, its USB jack down. The carrier reaches below the case: the VSI
  under it is only 54 mm deep.
- **Print orientation**: every part has its features on one side: the
  dial, the disc, the keeper, the back and rear plates and the carrier
  are printed front down, the case back side down (the knob's train's
  pocket is open to the sheet), the idler on its big gear, the knob's
  shaft standing on its pinion's end. Black, but the needles: print them
  white.

The `assert`s check the face (numerals, ticks and the windows clear of
each other, each scale only in its window), the gears (shafts reaching through them, the magnets in
them, the keeper's legs, the idler and the pot clear of them), the
Kollsman scale against the pot's 10 turns, the motors, posts, pot and
boards clear of each other, and the neighbours: the AI's case on the
left, the VSI's case and ears under it, the AI's bezel against the knob.

## Print

`make` writes `target/alt_face.pdf` (on the project page as
[face](https://robertbraeutigam.github.io/cessna172/instruments/alt_face.pdf)):
two faces, two Kollsman rings and the glass's template, black and white,
like the [other faces](README.md#the-faces). Print at 100 % on matte photo paper. Cut the face
on its edge, cut out the two windows and the hole on the white lines'
inside, and glue it onto the dial, the windows over the dial's. Cut the
ring on its edges and glue it onto the disc's front.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 2 | 28BYJ-48 stepper, 5 V, with its ULN2003 driver board | the two needles |
| 1 | Arduino Nano (ATmega328P, 5 V), mini USB cable | MobiFlight board of the instrument |
| 2 | A3144 hall sensor | homes |
| 4 | disc magnet 5 x 1 mm | homes (two stacked each) |
| 1 | 10 turn pot 10k, 6.35 mm shaft, 3590S type (e.g. Bourns 3590S-2-103L or a clone) | the Kollsman knob |
| 1 | 3 mm silver steel rod, 44 + 16 mm | the axle, the idler's pin |
| 1 | brass tube 4 x 0.45 mm, 21 mm | the 1000 ft needle's shaft |
| 1 | clear sheet 1 mm (PET or acrylic), 78 x 78 mm | glass |
| 1 | the face and the Kollsman ring, printed on photo paper | |
| 3 | M3 x 8 button head, black | case through the sheet |
| 3 | M3 x 8 countersunk self tapping screw | back plate into the case |
| 4 | M3 x 8 countersunk self tapping screw | rear plate onto the back plate's posts |
| 4 | M3 x 8 countersunk self tapping screw | carrier onto the rear plate's posts |
| 4 | M3 x 8 countersunk screw + nut | motor ears |
| 8 | M3 x 6 self tapping screw | ULN2003 boards |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper |

The lengths come from the build's echo (`axle_len`, `pin_len`,
`tube_len`). The pot's sizes (`pot_*`) and the tube's (`tube`) are
MEASURE values: check them before printing.

## Assembly

1. Magnets into motor gear B (back face) and into the coupler (back
   face); check which face pulls the sensor low.
2. Back plate: motor B (ears countersunk from the front, nuts behind),
   sensor B into its pocket (flat face forward, legs bent back through
   the slot), the pot through its hole (nut on the front), the idler's
   pin pressed into its hole. Motor gear B onto B's shaft.
3. Rear plate: motor C and sensor C the same way, the coupler on C's
   shaft. Screw the rear plate onto the back plate's posts (from its back).
4. Glue the needle gear onto the tube 2.5 mm from its back end (that end
   goes into the back plate). The axle through the back plate into the
   coupler, the tube over it into its bearing. Idler onto its pin.
5. Face onto the dial, the Kollsman ring onto the disc. Glass into the
   case from behind, the spacer ring, the dial (the inHg window at 3
   o'clock). Turn the knob's pot to its low stop and put the disc on
   the dial's hub with 28.1 a little below the index (it must reach 28.1
   before the stop), the keeper on it (its pins on the dial's hub's).
   Put the back plate's stack on, the gears meshing, and screw it into
   the case.
6. The knob's shaft onto the pot's shaft through the case's pocket
   (glue), the carrier onto the rear plate's posts, the boards onto it
   (the Nano dropped into its holder, its keeper screwed on), wire it
   (below). Flash and set up MobiFlight, let it home, press the needles
   on at 0.
7. Into the panel like the [standard instrument](README.md#assembly): drill the three screw
   holes and the knob's 7 mm hole using the case as the template, the
   case into the hole from behind, the knob's shaft through its hole,
   the three screws, the knob onto the shaft (its flat).

## Wiring

| Signal | Nano pin | MobiFlight device |
|--------|----------|-------------------|
| motor C (100 ft) ULN2003 IN1..IN4 | D2, D3, D4, D5 | *Stepper* 100 ft |
| sensor C OUT | D6 | its home input |
| motor B (1000 ft) ULN2003 IN1..IN4 | D7, D8, D9, D10 | *Stepper* 1000 ft |
| sensor B OUT | D11 | its home input |
| pot wiper (ends to 5 V and GND) | A7 | *Analog input* Kollsman |
| both ULN2003 boards' + and - | USB 5 V before the Nano's diode, GND | |
| sensors' VCC and GND | 5 V, GND | |

**USB**: one port on the powered USB hub, about 0.55 A all the time
(two steppers, coils on, see [USB](README.md#wiring)).

## MobiFlight

Two *Steppers* (pins above, 2038 steps a turn, home inputs, coils on
at rest), both following `sim/cockpit2/gauges/indicators/altitude_ft_pilot`
(it already has the Kollsman setting in it):

- **100 ft**: tick *Compass mode*, so it turns the short way round past
  0; steps = (feet mod 1000) x 2.038, `((($%1000)+1000)%1000)*2.038`.
  The needle turns with the motor (no gears).
- **1000 ft**: `$*0.1019` (the needle turns twice per motor turn: 20000 ft
  a motor turn). The needle turns the other way from the motor.
- **Direction and offsets**: if a needle turns the wrong way, give its
  motor its pins the other way round. After homing, press the needles
  on at 0; fine tune with an offset in the transform.
- **Kollsman**: an *Analog input* on A7 that sets
  `sim/cockpit2/gauges/actuators/barometer_setting_in_hg_pilot` to
  `Round(28.1+(@-L)*2.9/(H-L),2)` (`@` is the reading), where L and H are the input's values
  (the Connector shows them) with 28.1 and 31.0 at the inHg index. About
  3 counts per 0.01 inHg; raise the input's sensitivity if the value
  flickers.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/alt&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/alt_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/alt_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/alt&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/alt_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/alt_exploded.png"></picture></a><br><sub>exploded</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/alt&v=inside"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/alt_inside_dark.png"><img alt="inside" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/alt_inside.png"></picture></a><br><sub>inside</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/alt&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/alt_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/alt_back.png"></picture></a><br><sub>back</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/alt&v=face"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/alt_face_dark.png"><img alt="face" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/alt_face.png"></picture></a><br><sub>face</sub></td>
</tr></table>

---

← [Attitude indicator](ai.md) · ↑ [Instruments](README.md) · [Turn coordinator](tc.md) →
