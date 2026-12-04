[Cockpit](../README.md) › [Instruments](README.md) › Turn coordinator

# Turn coordinator

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/tc"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/tc_hero_dark.png"><img alt="Turn coordinator: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/instruments/tc_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/tc)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#instruments) · [Source](tc.scad)

The six-pack's bottom left instrument: the white airplane on the axle banks with the turn rate and the inclinometer's ball rides on a disc behind the face's tube, a 28BYJ-48 stepper each (the heading indicator's two motor drive).

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, 0.55 A all the time | face and ball ring (black and white) |

## How it works

The six-pack's bottom left instrument, the 172N's turn coordinator: a
white airplane (seen from behind) that banks with the turn rate, wings
level at the marks at 9 and 3 o'clock and a standard rate turn
(2 minutes) at the L and R marks under them, and the inclinometer's
black ball in a curved tube under the axis, between two black wires.
TURN COORDINATOR, D.C. ELEC., 2 MIN. and NO PITCH INFORMATION are
printed on the face. Its case front is the standard's, with the four
screws on the diagonals; there is no knob. Behind it are two 28BYJ-48
steppers side by side, the heading indicator's drive.

It is under the airspeed indicator, left of the heading indicator, in
the bottom row: like the heading indicator, only its upper part is over
the force feedback yoke's housing. Its board carrier is 80 mm deep
behind the sheet (`tc_depth`), but nothing deeper than the back plate
reaches below 24 mm under its axis (`tc_deep_z`); below that it is
22 mm deep (`tc_low_depth`: the case and the back plate). The frame
checks both against the housing.

- **Front to back**: the glass, the airplane (on the axle), the face
  plate (a cup: its rim presses the glass against the lip, the face's
  paper on its front), the ball disc behind it, the dial (a plate with a
  rim forward to the face plate, a lug on the rim keying the face
  plate), the airplane's gears, the back plate.
- **Airplane**: printed white, pressed onto the front end of a 3 mm
  steel axle, which turns in the dial's hub and in the back plate. The
  axle's gear is turned 1:1 by motor A's (26 teeth, module 1), like the
  standard's needle; the magnet in motor A's gear homes it on a sensor
  in the back plate.
- **Ball**: the tube is a curved slot through the face plate, an arc
  round the axis (21 mm from it, ±32 degrees from 6 o'clock), with two
  thin bridges across its middle: the wires. Behind it the ball disc
  turns on the dial's hub; a white paper ring on its front carries the
  black ball (with a highlight), so the ball runs along the tube's curve
  as the disc turns, and the rest of the ring fills the tube white. Its
  drive is the heading indicator's bug's: an internal ring gear on its
  back (80 teeth, module 0.8) turned by motor B's pinion (16 teeth),
  5 motor turns a disc turn; the magnet in a boss on the disc's back,
  the sensor in a pocket in the dial's front (its legs along a groove,
  its wires back through the gear layer and the back plate). To home,
  the disc turns until the magnet passes the sensor, the ball out of
  sight behind the face meanwhile.
- **Back**: the two motors lie on the back plate's back, their bodies
  slanted (A to the upper left, B to the lower right) so that their wire
  covers pass each other. Four posts carry the board carrier behind them:
  the two ULN2003 boards upright either side, the Nano between them, all
  facing back, the Nano's USB jack up. The carrier is shifted 2.5 mm left
  of the axis, clear of the heading indicator's carrier (as deep, 89 mm
  to the right; their places are in `carrier_slots`). The drive is the
  heading indicator's (`twin_drive.inc.scad`).
  An angled mini USB plug, bent back, fits under the airspeed indicator's case.
- **Print orientation**: the case, the face plate and the dial back side
  down, the ball disc, back plate and carrier front down, the gears
  flat, the pinion on its teeth, the airplane front down (white).
  Everything else black.

The `assert`s check the face (the airplane's wings inside the marks, L,
R and the words in the window and clear of the tube, the ball in the
tube and the ball ring filling it), the front stack (the axle ending in
the back plate, the ball disc inside the dial's rim), the gears, the
ball sensor's wires, the motors, their ears and covers, the screws,
posts and sensors (as in the heading indicator), and the carrier clear
of the heading indicator's and under the airspeed indicator.

## Print

`make` writes `target/tc_face.pdf` (on the project page as
[face](https://robertbraeutigam.github.io/cessna172/instruments/tc_face.pdf)):
two faces, the glass's template and two ball rings, black and white.
Print at 100 % on matte photo paper. Cut the face out on its edge and
the tube's slot on the black line inside its white rim (a sharp craft
knife), punch the axle's hole; cut the ball ring on its edges. Glue the
face onto the face plate's front (the slot over the plate's slot), the
ball ring onto the ball disc, its mark at the top on the notch in the
disc's edge (over the magnet), the ball at the bottom.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 2 | 28BYJ-48 stepper, 5 V, with its ULN2003 driver board | airplane and ball |
| 1 | Arduino Nano (ATmega328P, 5 V), mini USB cable with an angled plug (bent back) | MobiFlight board of the instrument |
| 2 | A3144 hall sensor | homes |
| 4 | disc magnet 5 x 1 mm | homes (two stacked each) |
| 1 | 3 mm steel dowel pin, 20 mm | the airplane's axle |
| 1 | clear sheet 1 mm (PET or acrylic), 78 x 78 mm | glass |
| 1 | the face and the ball ring, printed on photo paper | |
| 4 | M3 x 8 button head, black | case through the sheet |
| 3 | M3 x 8 countersunk self tapping screw | back plate into the case |
| 4 | M3 x 8 countersunk self tapping screw | carrier onto the back plate's posts |
| 4 | M3 x 8 countersunk screw + nut | motor ears |
| 8 | M3 x 6 self tapping screw | ULN2003 boards |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper |

The axle's length is a MEASURE value: check it before printing.

## Assembly

1. Magnets into motor gear A (back face) and into the ball disc's boss
   (back face); check which face pulls each sensor low.
2. Back plate: motors A and B (ears countersunk from the front, nuts
   behind), sensor A into its pocket (flat face forward, legs bent back
   through the slot). Motor gear A onto A's shaft, the pinion onto B's.
3. Dial: the ball sensor into its pocket in the front (flat face
   forward), its legs out along the groove, bent back through the hole;
   wires through the back plate's hole. Face onto the face plate, the
   ball ring onto the ball disc.
4. The airplane onto the axle's front end (pressed, glue, about wings
   level), the axle from the front through the face plate.
5. Glass into the case from behind, the face plate with the axle (its
   notch at the top), the ball disc over the axle, the dial (its lug
   into the face plate's notch, its hub into the ball disc's sleeve).
   The airplane's gear onto the axle's back end, its back face 3.2 mm
   from the end (`gear_from_end` in the build's echo). Then the back
   plate's stack, the axle into its bearing and the gears meshing, the
   posts into the dial's holes: screwed into the case (three screws).
6. The carrier onto the back plate's posts (from its back; before the
   boards: the screws are under them), the boards onto it
   (the Nano dropped into its holder, its keeper screwed on), wire it
   (below). Flash and set up MobiFlight, let it home, and set the
   steppers' offsets (the airplane wings level, the ball between the
   wires): the homes are one a turn, so neither the airplane's angle on
   the axle nor the ring's on the disc has to be exact.
7. Into the panel: drill the four screw holes using the case as the
   template, the case into the hole from behind, the four screws.

## Wiring

| Signal | Nano pin | MobiFlight device |
|--------|----------|-------------------|
| motor A (airplane) ULN2003 IN1..IN4 | D2, D3, D4, D5 | *Stepper* airplane |
| sensor A OUT | D6 | its home input |
| motor B (ball) ULN2003 IN1..IN4 | D7, D8, D9, D10 | *Stepper* ball |
| ball sensor OUT | D11 | its home input |
| ULN2003 boards' -, sensors' GND | GND | |
| ULN2003 boards' + | USB 5 V before the Nano's diode | |
| sensors' VCC | 5 V | |

**USB**: one port on the powered USB hub, about 0.55 A all the time
(two steppers, coils on, see [USB](README.md#wiring)).

## MobiFlight

Two *Steppers* (pins above, coils on at rest):

- **Airplane**: 2038 steps a turn, following
  `sim/cockpit2/gauges/indicators/turn_rate_roll_deg_pilot` (the
  airplane symbol's bank in degrees, right turn positive), steps
  `$*2038/360`. The airplane turns the other way from the motor; if it
  banks the wrong way, give the motor its pins the other way round. The
  L and R marks are 20 degrees under wings level (`rate_a`): check in a
  2 minute turn that the dataref's value lands on them, and move
  `rate_a` (or scale the steps) if it does not.
- **Ball**: 10190 steps a turn (5 motor turns), following
  `sim/cockpit2/gauges/indicators/slip_deg` (the ball's deflection in
  degrees), steps `Max(-32, Min(32, $))*10190/360` (limited to the tube's ends,
  ±32 degrees: `slot_a`). The ball to the right
  turns the disc counter clockwise; the pinion and the ring turn the same
  way. One degree of slip moves the ball one degree along the tube; if
  it looks too lively or too dull next to X-Plane's own panel, scale the
  steps.
- **Offsets**: after homing, set each stepper's offset so the airplane
  is wings level and the ball sits between the wires.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/tc&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/tc_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/tc_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/tc&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/tc_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/tc_exploded.png"></picture></a><br><sub>exploded</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/tc&v=inside"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/tc_inside_dark.png"><img alt="inside" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/tc_inside.png"></picture></a><br><sub>inside</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/tc&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/tc_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/tc_back.png"></picture></a><br><sub>back</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/tc&v=face"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/tc_face_dark.png"><img alt="face" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/tc_face.png"></picture></a><br><sub>face</sub></td>
</tr></table>

---

← [Altimeter](alt.md) · ↑ [Instruments](README.md) · [Heading indicator](hi.md) →
