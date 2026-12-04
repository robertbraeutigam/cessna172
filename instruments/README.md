[Cockpit](../README.md) › Instruments

# Instruments

The analogue ("steam") instruments: the airspeed indicator (ASI), the
attitude indicator (AI), the altimeter (ALT), the turn coordinator (TC),
the heading indicator (HI), the vertical speed indicator (VSI), the RPM
indicator (tachometer) and the NAV indicators (CDI). They all follow one
standard (`instrument.inc.scad`): a 3 1/8" case behind a round hole in
the panel, a colour printed face, and a needle turned by a 28BYJ-48
geared stepper; the attitude indicator, the altimeter, the heading
indicator, the turn coordinator and the NAV indicators have the
standard's case front but mechanisms of their own. The instruments go
into the holes of the frame's yoke sheet (see
[Cockpit frame](../frame/README.md)).

<table><tr></tr><tr>
<td align="center" width="25%"><a href="asi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/asi_thumb_dark.png"><img alt="Airspeed indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/asi_thumb.png"></picture></a><br><b><a href="asi.md">Airspeed indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="ai.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/ai_thumb_dark.png"><img alt="Attitude indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/ai_thumb.png"></picture></a><br><b><a href="ai.md">Attitude indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="alt.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/alt_thumb_dark.png"><img alt="Altimeter" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/alt_thumb.png"></picture></a><br><b><a href="alt.md">Altimeter</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="tc.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/tc_thumb_dark.png"><img alt="Turn coordinator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/tc_thumb.png"></picture></a><br><b><a href="tc.md">Turn coordinator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr><tr></tr><tr>
<td align="center" width="25%"><a href="hi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/hi_thumb_dark.png"><img alt="Heading indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/hi_thumb.png"></picture></a><br><b><a href="hi.md">Heading indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="vsi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/vsi_thumb_dark.png"><img alt="Vertical speed indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/vsi_thumb.png"></picture></a><br><b><a href="vsi.md">Vertical speed indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="rpm.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/rpm_thumb_dark.png"><img alt="RPM indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/rpm_thumb.png"></picture></a><br><b><a href="rpm.md">RPM indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="cdi.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/cdi_thumb_dark.png"><img alt="NAV indicator" width="180" src="https://robertbraeutigam.github.io/cessna172/instruments/cdi_thumb.png"></picture></a><br><b><a href="cdi.md">NAV indicator</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr></table>

## How it works

- **Case**: like a real instrument, the case goes into the panel's 81 mm
  hole from behind, with its front flush with the panel's front. Four
  black M3 screws go through the sheet into its ears on the diagonals, so
  they show like the screws on the real panel. Behind the sheet it is
  84 mm round, so the instruments fit on the 172N's 89 mm (3.5") centres.
  The RPM indicator is the tightest: 86 mm from the instrument above it.
- **Front to back**: the lip (72 mm window), a 1 mm clear sheet (the
  glass), the needle, the face, the dial. The dial is a shallow cup:
  its rim holds the glass against the lip and the paper face is glued in
  it. Three posts on the back plate press the dial forward, and the back
  plate is screwed into the case from behind, so nothing is glued but the
  face.
- **Drive**: the needle is pressed onto a 3 mm steel axle, which turns in
  the dial and in the back plate. The axle carries the needle gear, and a
  motor gear of the same size (1:1) beside it turns it. The 28BYJ-48 sits
  on the back plate's back. A 1:1 drive keeps the motor's resolution
  (about 0.18 degrees a step), and the needle turns the other way from
  the motor.
- **Motor and boards behind the case**: small gears (26 teeth, module 1)
  keep the motor gear inside the case (in a pocket in its wall); the
  motor's body lies over the needle's axis on the back plate's back, and
  the board carrier stands on four posts behind the motor, its boards
  facing forward: the ULN2003 board beside the motor's wire cover, the
  Nano behind the motor. Nothing is outside the case's outline, so the
  instruments can sit on the 89 / 88 mm centres, but it is 54 mm deep
  behind the sheet (`inst_depth` in the frame, which checks it against
  the force feedback yoke's housing, set back for it: `ffb_back`). The
  motor's shaft end sits in a pocket in the dial's back.
- **Home**: a 5 x 2 mm magnet (two 5 x 1 mm discs stacked) in the motor gear's back face passes
  0.5 mm over an A3144 hall sensor in a pocket in the back plate (its
  legs' slot is narrower than its body, so it stays centred under the
  magnet; it switches reliably up to about a 3 mm gap). The
  gears are 1:1, so there is one home per needle turn. At start
  MobiFlight turns the needle until the sensor pulls low and calls that
  0. The needle is pressed on pointing at 0 after it has homed, so the
  magnet's place does not matter.
- **Electronics**: the ULN2003 driver board and an Arduino Nano running
  MobiFlight are on a printed carrier, screwed onto the back plate (on
  posts behind the motor), so it can be wired on
  the bench. The Nano sits in the shared holder of
  [`lib/nano.inc.scad`](../lib/nano.inc.scad), its USB jack down: it
  drops into a pocket (walls along its long edges, stops beside the
  plug and at its far end) and a printed keeper, screwed down with one
  screw past its far end, clamps that end (the screw sets how hard). So
  the Nano stays put when the cable is plugged in or pulled out. Every
  instrument's Nano is held like this. In the
  six-pack the next instrument is right under it: use a mini USB cable
  with an angled plug (bent back). It is a board of its own, like every
  component's (see [Connections](../docs/electrics.md#connections)). The stepper takes about
  0.25 A from USB while it moves, nothing at rest (see
  [MobiFlight](#mobiflight)).

The motor, board, sensor and magnet values (MEASURE) are the shared ones
of [`lib/stepper.inc.scad`](../lib/stepper.inc.scad), the compass's too. The `assert`s check that the face covers the window, that the
posts, columns and sensor clear the gears, that the screws from the front
and the back do not meet in the columns, that the magnet fits the gear,
and that the motor, the carrier's
posts, its screws and the boards clear each other, the gears and the
dial's posts, and that the carrier stays between the neighbours and off
the case screws. Behind the cases, neighbours' carriers share the width
between their axes: `carrier_slots` in `instrument.inc.scad` gives each
instrument's carrier its place, each instrument checks that its carrier
stays in it, and the include checks the places against each other.

### Files

| File | Parts |
|------|-------|
| `instrument.inc.scad` | the standard: case, dial, needle, gears, back plate, board carrier; the face's colour layers and print page; the helpers the instruments with their own mechanisms share (motor placement and clearances, ring gear, sensor pocket); every carrier's place between its neighbours (`carrier_slots`) |
| `twin_drive.inc.scad` | the two motor drive of the heading indicator and the turn coordinator: the axle's gears, a disc turned through an internal ring gear by a second motor, the dial with the disc's sensor, the back plate with both motors, the board carrier |
| `rpm.scad` | the [RPM indicator](rpm.md): its face and the parts above; the face print |
| `asi.scad` | the [airspeed indicator](asi.md): its face and the parts above; the face print |
| `vsi.scad` | the [vertical speed indicator](vsi.md): its face and the parts above; the face print |
| `ai.scad` | the [attitude indicator](ai.md): the standard's case front, a roll frame with the horizon bowl and the pitch motor on it, a slip ring, the roll motor; the roll dial's print |
| `alt.scad` | the [altimeter](alt.md): the standard's case front, three needles on concentric shafts with a motor each, the Kollsman window's disc, knob and pot; the face and Kollsman ring print |
| `hi.scad` | the [heading indicator](hi.md): the standard's case front, a card on the axle and a bug disc behind it with a motor each, two knobs on rotary encoders; the card, bug ring and fixed ring print |
| `cdi.scad` | the [NAV indicators](cdi.md) (VOR course deviation indicator): the standard's case front, the azimuth card turned by the OBS knob through gears and read by an AS5600 magnetic angle sensor, the needle on a gear sector and a motor, the TO/FROM flag on a servo; the card, face and flag print |
| `tc.scad` | the [turn coordinator](tc.md): the standard's case front, the airplane on the axle, a face plate with the inclinometer's tube, the ball on a disc behind it, a motor each; the face and ball ring print |

## Print

Print orientation: the case, the dial and the back plate are printed
back side down, the gears and the needle front side down, the carrier
flat (its board side up, with the posts), the Nano's keeper flat
(every instrument has one, `<file>_nano_keeper.stl`). The motor gear's
pocket in the case is open towards the sheet, so there is no bridge
over it. All of it is black but the needle: print
that white.

### The faces

`make` writes a `target/<file>_face.pdf` for every instrument (each
instrument's page links its PDF on the project page), each two faces and
a cut template for the glass on an A4 page (landscape), in
colour, 1:1, with OpenSCAD's scale bar along the edges. It is made the
same way as any print (see [Building](../docs/building.md)), but in
colour: every shape of the face is drawn with `ink(colour)`, and the
`Make print face black,#1f9e3a,white,#e02020` marker (the RPM
indicator's) tells the Makefile to
render it once per colour and lay the layers over each other in that
order with `qpdf` (black dial, green arc, white markings, red line; the
ASI has a yellow arc too).

- Print it on a colour printer, or at a print shop, at 100 % ("actual
  size", no "fit to page"), and check the scale bar with a ruler. Matte
  photo paper looks best (`paper_t` is 0.2 mm).
- Cut out a face on its black edge and punch the white hole in the middle
  (3.2 mm) for the axle. Glue it into the dial (spray adhesive or a glue
  stick, so it stays flat).
- Lay the clear sheet over the glass template and cut it on the line's
  inside. Keep the protective film on (trace the line onto it) until
  assembly. Sharp scissors are enough: the lip covers 2.7 mm of the glass
  all round (77.4 mm glass, 72 mm window), so the edge may be rough or a
  little wavy, but it must be under 77.4 mm everywhere (the bore is
  77.7 mm, never press it in) and over about 74 mm, so the dial's rim
  still holds it. Cut a square first (score it with a knife on a steel
  ruler and snap it), then the circle in short cuts, turning the sheet,
  and take the burr off with fine sandpaper. Acrylic cracks under
  scissors: use a circle cutter on it.

## Hardware

Per standard instrument (the RPM, airspeed and vertical speed
indicators; the others list their own parts on their pages):

| Qty | Part | Use |
|-----|------|-----|
| 1 | 28BYJ-48 stepper, 5 V, with its ULN2003 driver board | needle |
| 1 | Arduino Nano (ATmega328P, 5 V), USB cable | MobiFlight board of the instrument |
| 1 | A3144 hall sensor (unipolar, not latching) | home |
| 2 | disc magnet 5 x 1 mm | home (two stacked) |
| 1 | steel dowel pin 3 x 12 mm | needle axle |
| 1 | clear sheet 1 mm (PET or acrylic), 78 x 78 mm | glass |
| 1 | the face, printed on photo paper | face |
| 4 | M3 x 8 button head, black | case through the sheet |
| 4 | M3 x 8 countersunk self tapping screw | back plate into the case |
| 2 | M3 x 8 countersunk screw + nut | motor ears (heads in the back plate's front, nuts behind the ears) |
| 4 | M3 x 6 self tapping screw | ULN2003 board |
| 4 | M3 x 8 countersunk self tapping screw | carrier's posts, from the back plate's front |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper |
| 1 | mini USB cable with an angled plug | the Nano, room under it is short in the six-pack |

## Assembly

1. Magnet into the motor gear's pocket. Hold the sensor over it first to
   check which face pulls the output low (normally the flat, printed one).
   Sensor flat face forward into its pocket on the back plate, legs bent
   back through the slot.
2. Motor onto the back plate's back (wires to the right), two countersunk
   screws from the front, nuts behind the ears. Motor gear onto its shaft.
3. ULN2003 board onto the carrier's standoffs, the Nano dropped into its
   holder (USB down), its keeper screwed on over its far end,
   the carrier onto the
   back plate (over the motor, screws from the back plate's front into
   its posts). Wire it (see
   [Wiring](#wiring)).
4. Needle gear onto the axle (glue it), the axle into the back plate's
   bearing hole.
5. Glass into the case from behind, against the lip, then the dial with
   the face glued in. Put the back plate on, turning the needle gear so
   the gears mesh, and screw it into the case.
6. Flash and set up MobiFlight (see [MobiFlight](#mobiflight)), let the
   stepper home, and press the needle onto the axle at 0.
7. Drill the four 3.3 mm screw holes round the instrument's hole in the
   sheet, using the case as the template. Case into the hole from behind,
   the four black screws from the front.

## Wiring

| Signal | Nano pin | MobiFlight device |
|--------|----------|-------------------|
| ULN2003 IN1, IN2, IN3, IN4 | D2, D3, D4, D5 | *Stepper* |
| hall sensor OUT (VCC to 5 V, GND to GND) | D6 | the stepper's home (zero) input |
| ULN2003 + and - | 5 V, GND | |

The same as the compass. The motor plugs into the ULN2003 board, the
wires from the Nano onto its pins with female Dupont plugs (the depths
leave room for them and their wires' bend: `uln_plug_room` in
[`lib/stepper.inc.scad`](../lib/stepper.inc.scad)). The
sensor's output is open collector and pulls low over the magnet; the
Nano's internal pull-up is enough on its short wire. The USB cable goes
down to the powered USB hub on the desk.

**USB**: one port on the powered USB hub per instrument (the six-pack,
the NAV indicators and the RPM are 9). A stepper draws about 0.25 A while
its coils are on, so an instrument with one stepper takes about 0.3 A
with its Nano, one with two about 0.55 A: the port must give at least
500 mA (see [Powered USB hub](../docs/electrics.md#powered-usb-hub)). With the
coils off at rest (see [MobiFlight](#mobiflight)) that is only while the
needle moves, and at start, when every needle homes at once for a few
seconds. X27.168 gauge steppers would cut even that (about 20 mA, no
driver board), but they have an end stop inside: only for needles that
do not turn round, like the ASI, VSI and RPM.

## MobiFlight

Flash the Nano with the MobiFlight firmware in the Connector. Add a
*Stepper* on D2..D5 with D6 as its home (auto zero) input, and an output
that follows the instrument's dataref (on its page). Check the names against
the Connector's dialog, as they change between versions.

- **Coils off at rest**: tick *Disable stepper when at target position*
  in the stepper's settings. The firmware then switches the coils off as
  soon as the needle is where it should be, and on again for the next
  move; the 28BYJ-48's gearbox holds the needle without power. The motor
  draws current only while it steps (about 2.5 ms a step at the
  firmware's 400 steps a second), so a needle that twitches all the time
  in flight still takes only some 10-20 mA on average, and the motor and
  the ULN2003 board stay cool (see
  [USB](#wiring)).
- **Twitching**: the Connector moves the needle on every whole step of
  change (0.18 degrees of the needle: about 0.12 kt on the ASI), there is
  no deadband. If a needle looks too nervous, round the value in the
  output's transform before it becomes steps (e.g. to 0.5 kt); a value
  right on a rounding boundary can still flip.

---

↑ [Cockpit](../README.md)
