[Cockpit](../README.md) › [Yoke](README.md) › Force feedback base

# Force feedback base

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_hero_dark.png"><img alt="Force feedback base: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#yoke) · [Source](ffb.scad)

The base the control tube goes into. It turns the tube for
roll (+-90 degrees) and slides it for pitch (160 mm), each with a
[VPforce](https://docs.vpforce.eu/products/diy-kits/) 57BLF03 brushless
motor on the VPforce controller, through HTD 5M timing belts, 15 mm wide.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | VPforce controller (DIY kit) | 1 port, little current (own 24 V supply) | none |

## How it works

It stands on the desk behind the frame's front rail, 254.5 x 491 mm and
130 mm high (it stays under the instruments, which the frame checks), on
two 2040 bars of the frame's desk part (see
[Cockpit frame](../frame/README.md)).

- **Roll:** the roll motor rides on the carriage, right of the tube. A
  bought 14T pulley on its shaft drives a printed 60T pulley on the tube
  (4.3:1) over a closed 350 mm belt (70 teeth). The 60T pulley is held on
  the tube by two M5 x 10 screws from opposite sides, each in a thread
  tapped in the tube's near wall, its end just short of the bore, so
  nothing crosses the bore (the wheel's USB cable runs through it).
  Printed spacers sit on the tube between its hub and the bearings' inner
  rings. So the screws also hold the tube along its axis: pitch forces go
  from the tube through the bearings into the carriage.
- **Pitch:** the pitch motor is fixed at the back of the left bar. Its
  15T pulley drives an open belt over a 15T idler at the front (on an
  8 mm steel rod in two 608 bearings). The two belt ends are clamped onto
  the carriage's arm by two printed clamps, their grooves on the belt's
  teeth. This is direct drive: one motor turn is 75 mm of travel.
- **Coupled motors:** a belt pulls on its motor pulley with at least
  the force it passes on (about 180 N at the motors' peak), and the
  pretension alone pulls 160-180 N all the time: more than a motor's
  own bearings are meant for (a 57 mm motor of this kind allows about
  75 N, 20 mm from its flange). So no motor carries its belt. Each motor
  pulley sits on its own 8 mm steel shaft (h6, 56 mm) in two 608
  bearings fixed in its mount, one either side of the pulley, and a
  jaw coupling (8 to 8 mm, clamp hubs, a hard spider) joins that shaft
  to the motor's. The
  belt's whole pull goes into the 608s; the coupling passes the torque
  and nothing else. The motor is screwed to its mount, like any motor:
  four M4 through the housing round the coupling into its flange holes,
  their heads in pockets, so nothing floats and nothing needs setting.
  The coupling takes an angle (0.9 degrees) but only 0.09 mm across,
  so the motor is aligned onto the shaft through it before its screws
  are tightened (its centring boss has 0.5 mm of play). Each shaft
  reaches only into its own hub, not into the spider. The spider must
  sit in the jaws without play: a loose one would show in a force
  feedback yoke as a knock on reversals. A jaw coupling is softer in
  torsion than a bellows one (49 N·m/rad: 2.3 degrees at the motor's
  peak, 0.5 degrees at the wheel, 0.5 mm at the carriage), which is not
  felt, but it is a spring between the motor and what it moves: if a
  drive buzzes at strong spring or damper settings, a harder spider
  (64D) or lower gains cure it. A bellows coupling of the strength
  needed costs many times more. The
  pulley's stack (a printed ring either side) lies between the two
  608s' inner rings, each 608 against a lip on its far side, so the
  shaft cannot walk. A window in the housing's top reaches the
  coupling's clamp screws. See [Calculations](#calculations).
- **Platform:** a printed carriage on four MGN12C blocks on two 300 mm
  MGN12 rails. The rails are screwed onto the 2040 bars (M3 T-nuts). The
  carriage holds the tube in two 6805-2RS bearings (25 x 37 x 7, the
  tube's own size) in its two bridges, 109 mm apart. Under the beams the
  bridges go down to 25 mm over the desk (`z_web`), and two side walls
  (keels) inside the blocks join them, so the bearings' load reaches the
  blocks through a deep section (see [Strength](#strength)). It also carries
  the roll motor's mount on its right beam.
- **Belt tension:** the whole mount moves, motor and all. The roll
  motor's mount (a front arm on the front bridge's back with the outer
  608, the housing with the inner one and the motor on its back, a block
  on the right beam joining them right of the pulley and the belt, which
  also carries the roll fan) slides along the beam: two M4 through the
  front bridge hold the arm and one M4 the foot beside the pulley's hub,
  all slotted, and an M5 in a post on
  the front bridge pushes a lug on the arm away from the tube. The pitch
  motor's mount slides along the left bar (its four M5 in slots), pushed
  back by an M5 in a printed block on the bar in front of it. Each
  screw turns in a nut sitting in a pocket on the post's or block's
  mount side, so the belt's pull presses the nut, on a washer in a seat
  under it, on the pocket's floor, and a jam nut against the other side
  locks it. So the belt's pull rests on the screw, not on the clamping
  screws' grip on PETG, which loosens as it creeps.
- **Stops:** the rails are exactly as long as the travel plus the
  carriage. The idler block and the pitch motor mount on the left bar,
  and two stop blocks on the right bar, are the end stops in front of
  and behind them, with 3 mm rubber pads. The pitch motor mount's front
  stays 0-6 mm behind the right rear stop (it slides with the belt's
  tension and never over the rail), so the right one stops the
  carriage. Roll stops at +-95 degrees: an
  M5 screw in the 60T's front flange runs against two lugs on the front
  bridge. VPforce's software limits roll to +-90 degrees, so the
  mechanical stops are only for a crash or power off.
- **Case:** two printed hoods, front and back, open at the bottom. They
  are screwed together at the seam (M3) and onto the bars' top slots
  with tabs (M5). The tube comes out of a hole in the front. Everything
  electric is inside, and three cables go in at the back (see
  [Electronics and cables](#electronics-and-cables)).
- **Cooling:** two 60 mm 12 V fans on the controller's FAN1 and FAN2
  outputs (JST XH, 2 pin). The pitch fan hangs under the back hood's top
  over the pitch motor and blows down onto it. The roll fan is screwed
  onto a plate of the roll motor's mount, beside the motor's right side,
  rides with it and blows onto it; its lead goes through the drag chain
  with the motor's cables. The air comes in through the grille in the
  top and slots in the back hood's right side and leaves through slots
  in the bay's panel and in the front hood's sides. VPforce's Rhino base
  switches its two fans on at 50 °C motor temperature by itself (the
  Configurator's Debug tab has a *Fan Test*). VPforce does not say
  whether the DIY board does the same, or how much current its fan
  outputs give: take fans of about 0.1 A (`fan_i`).
- **Homing:** both motors turn more than once over the travel (roll 2.1
  turns, pitch 2.1 turns). The controller only knows the position from
  where it starts. Centre the wheel (roll level, pitch in the middle)
  before powering on, or set the centre in the VPforce configurator.

### Electronics and cables

The VPforce board and every cable are inside the case. Three cables go
in at the back, through a printed panel that is the back wall between
the left bar and the middle: a USB cable into the kit's USB-B socket
(the board's USB), the PSU's DC cable and the wheel's USB cable. Nothing
that moves touches a cable, and every cable is tied down where it could
reach something that moves:

- **Board:** on a printed shelf (`shelf`) at the back left, over the
  pitch belt (3 mm over it), in front of the pitch motor mount. Nothing
  moves above the belt there: the carriage's left side stays under it,
  the roll pulley and the bridges stay right of it. The board sits on
  four 4 mm standoffs (M2.5), its screw terminal block (MOT1, MOT2, PWR)
  towards the middle with 13 mm for the wires, the fan headers at the
  back. With the back hood off, everything on it is reached from above.
  The shelf hangs on the riser (two M3) and on a tab over an M3 x 20
  grub screw in the pitch motor plate's front, a pin the mount can slide
  on.
- **Bay:** a printed part (`bay`) between the bars at the back, screwed
  onto the left bar's inner side (two M5 into T-nuts in its lower slot).
  Its panel is the case's back wall there (the back hood has a cut-out
  open at the bottom over it, so the hood lifts off without touching it);
  in it the kit's USB-B socket (in a cradle, a cable tie round it) and
  two slots open at the bottom for the PSU's and the wheel's cables, each
  tied to an anchor on the floor inside (strain relief). Behind the rear
  stops, by the left bar, a riser (a channel open at the back) takes the
  cables from the floor up to the shelf.
- **Moving cables:** the roll motor's power and data cables (two 2 wire
  cables), the roll fan's lead and the wheel's USB cable move with the
  carriage. They run in a
  drag chain (7 x 7 mm inside, R28) lying on its side on the desk under
  the carriage and bending in a U in the desk's plane: the moving run
  under the tube's axis, the fixed run 56 mm right of it, the bend in
  front, moving half as far as the carriage. It stays under the roll belt
  (2.7 mm), the only part of the carriage that comes that low. It is
  248 mm long between its end links (travel + half a bend: 19 links of
  13.5 mm), its end links side by side when the tube is all in. Its bend
  is 7 times the USB cable (4 mm), what a high-flex cable takes in a
  chain (an ordinary one wants 10 times), and the cables fill about half
  of it (checked).
- **Wheel's USB cable:** the 60T and the wheel's collar hold the tube
  with screws in its wall, so nothing crosses the bore and the tube turns
  round the cable. A printed bushing (`cable_bush`), pressed into the
  tube's back end (slotted, to lay the cable in), holds it on the axis
  there, in a round hole with rounded edges; so it does not rub on the
  tube's cut end. The carrier's saddle then bends it down (16 mm radius)
  and into the chain (12 mm radius). The twist of +-90 degrees is spread
  over the cable's length through the tube (415 mm).
- **Carrier:** a printed plate (`carrier`) screwed (three M3) onto the
  rear bridge's back holds the chain's moving end and the USB cable's
  saddle (two ties round it, their heads on the sides). The roll motor's
  cables come out of its back, run forward along its left side, bend
  down and are tied to the plate (three ties), the roll fan's lead with
  them. Its underside
  is 2 mm over the desk under the chain's moving end and slopes up at 45
  degrees to the right, over the chain's fixed run and the fixed cables.
  With the tube all in, the carrier stays within 16 mm behind the rear
  stops (`cable_gap`), in front of the cables that cross there.
- **Chain end:** a printed mount (`chain_end`) on the right bar's inner
  side (two M5 into T-nuts in its lower slot), in front of the rear stop
  block, holds the chain's fixed end; a tongue back under the carrier
  has a tie anchor for the fixed cables.
- **Fixed cables:** from the chain's fixed end the roll motor's cables,
  the roll fan's lead and the wheel's USB cable run back under the
  carrier, then across behind the rear stops: the roll motor's and the
  fan's to the riser and up it with the PSU's and the USB-B socket's
  (from the panel, along the bay's floor), the wheel's USB cable back
  under the pitch motor to its slot in the panel. The ties up the riser's
  front lie in grooves (the carriage comes within 3 mm of it): their
  heads inside the riser. The pitch motor's cables go over its top, held
  by a long tie round the motor near its back end (so no loop hangs off
  its end), to the shelf.
- **Fans' leads:** the roll fan's rides with the roll motor's cables
  (above). The pitch fan's hangs on two tie anchors under the back
  hood's top (`fan_ties`), forward to the board. The checks keep the
  anchors clear of the roll motor, the fan and the board.
- **Outside:** the three cables leave the back wall at the floor; the
  frame's rear rail is 41 mm behind it, so they go up over the rail.
- **Cable lengths** (echoed, `cable_lengths`): the kit's motor cables
  (power 25 cm, data 20 cm) reach neither motor now. Make them longer:
  the pitch motor's about 30 cm (25 cm along their way), the roll
  motor's about 85 cm (81 cm, through the chain): JST VH 2 pin for
  power, PH 2 pin for data, crimped onto new wire (power 0.75 mm² or
  thicker and fine stranded, silicone insulated, the data pair twisted:
  the roll motor's bend in the chain). The kit's USB-B cable (30 cm)
  reaches the board. The fans' leads must reach about 90 cm (roll fan,
  88 cm through the chain: a new lead and JST XH plug) and 17 cm (pitch
  fan); **unplug the pitch fan from the board before lifting the back
  hood**.

VPforce publishes no drawing of the board. Its holes here (four M2.5 on
34 x 54 mm) are those of the PCB holder in the DIY Rhino base (Printables,
"VPforce Rhino DIY", `Electrics/pcb-holder.stl`); its outline (42 x 62 mm)
is a guess, the holes 4 mm in. Its parts are on the top only; the highest
are the screw terminal block and the JST plugs (12 mm with the plugs in),
whose wires leave upwards, so the case keeps 15 mm over them for the wires
to bend away (27 mm over the board). Measure it; the checks say whether it
fits (the shelf has room for a bigger one).

### Platform: why rails on 2040

Three ways to carry the moving platform were compared:

| Mechanism | For | Against |
|-----------|-----|---------|
| **MGN12 rails on 2040 bars** (chosen) | Preloaded, no play in any direction; one block's static rating 3.9 kN, four take the leaning pilot many times over; rails stiff on the bars; cheap (about 15-25 EUR a rail with blocks) | Rails need T-nuts and care to set parallel (a straight edge) |
| 3D printer gantry: V-slot wheels on 2040 | Very cheap, simple | Eccentric nuts lose their preload, the POM wheels flat-spot under a constant load and creep; play shows in a force feedback yoke as a dead band and a knock on reversals |
| Round rails: SBR16 / 16 mm rods with LM16 bushings | Self-supporting rods, forgiving alignment | Ball bushings have play across their axis unless preloaded; SBR rails are bulkier (the case gets taller), and the rods bend more between their ends |

MGN12 rails: no play under the reversing forces of force feedback, and
the load ratings are far beyond what the pilot can put on them. The 2040
bars stand on edge, so 40 mm takes the bending. They are bars of the
frame, so the base needs no plate of its own, and the forces go straight
into the frame's front and rear rails.

### Calculations

The targets: the peaks of the good market yokes (Brunner CLS-E Mk II
class: about 6 N·m roll and 110 N pitch). The 172's real forces are much
smaller (a few kg on the wheel), so the motors mostly run far below their
peak. The motor: 57BLF03, `kt` 0.066 N·m/A, the controller's 30 A limit,
1.98 N·m peak. Each belt stage is taken at 90 % efficiency. The build
echoes all of these (`ffb.scad`), and `assert`s fail it if one no longer
holds.

**Roll**, 14T to 60T, 4.3:1:

| | |
|-|-|
| peak at the wheel | 0.9 x 4.29 x 1.98 = **7.6 N·m**, 51 N on each grip (150 mm from the axis) |
| holding 2 N·m (out of trim) | 7.9 A |
| motor turns over +-90 degrees | 2.1 |
| belt centres (350 mm belt) | 73.4 mm |
| wrap on the 14T | 120 degrees, 4.7 teeth in mesh |
| belt peak | 1.98 N·m / 11.14 mm + 90 N pretension = 268 N (an HTD 5M 15 mm belt: about 400 N working, MEASURE) |

The small pulley's teeth in mesh are the weak point of one belt stage
(belt makers rate a pulley fully from 6 teeth in mesh; the build checks at
least 4.5, `tim_min`). A 12T would give 5:1 and 8.9 N·m, but only 3.9
teeth in mesh. 5:1 with more teeth (14T to 70T) does not fit: the 70T
would come within 7 mm of the desk. If the belt still skips, a 16T (3.75:1,
6.7 N·m, 5.4 teeth, the same belt; it passes the checks) still beats the
6 N·m target.

**Pitch**, direct from a 15T (pitch radius 11.94 mm):

| | |
|-|-|
| peak at the wheel | 0.9 x 1.98 / 0.01194 = **149 N** |
| holding 50 N | 10.0 A |
| motor turns over 160 mm | 2.1 |
| belt peak | 149 N + 90 N pretension = 239 N |
| open belt | 920 mm (1 m roll) |

Pretension, 90 N, at least half the belt's peak pull at the motor (178 N
roll, 166 N pitch; checked), so the slack strand never goes slack.


**Motor drives** (`motor_drives` in the echo): the two strands pull a
motor's pulley with a force that does not change with the torque while
the slack strand stays taut (156 N for roll, its strands 60 degrees
apart; 180 N for pitch, parallel strands); roll's strands also pull
across with the torque, up to 89 N at the peak. All of it goes into the
608s: the outer one 15 mm in front of the pulley's middle, the inner one
23 mm behind it; the build adds the loads up the worst way. The motor
hangs on its housing, so its weight is not on the shaft, and the
coupling carries no load across.

| | outer 608 | inner 608 |
|-|-|-|
| at rest (pretension) | 94 N | 62 N |
| the peak, roll / pitch | 108 N / 108 N | 71 N / 72 N |

The 608's static rating is 1370 N (`b608_c0`), checked at half of it:
far from it. The shaft bends at the pulley at 33 MPa (steel; checked at
most 150 MPa). The coupling is rated 5 N·m (`cpl_t`; 10 N·m at most),
2.5 times the motor's peak (checked at least twice); it twists 2.3
degrees at the peak (`cpl_k`, echoed). The motor's face is 67.5 mm
behind the pulley's middle; its shaft and the pulley's shaft each reach
into their own hub, past its clamp screw and short of the spider
(checked). Less pretension would lower the
608s' load, but under 89 N the roll belt's slack strand goes slack at
the peak.

The currents above are motor (phase) currents, not what the PSU
delivers: VPforce states that its 30 A phase limit "is not the current you
need from your power supply". Holding a force with the wheel standing
still, the PSU only delivers the motor's copper losses (a few amps at
24 V), so the supply is not the limit. The motor's heat is. VPforce
publishes no continuous current for the 57BLF03 (MEASURE: rated current,
winding resistance). Motors of its size are typically rated around
6-7 A, so holding 50 N of pitch (10 A) for long may make it hot. Large
forces in a Cessna are short (trim takes them away), and VPforce
throttles the current when the motors get warm. If the pitch motor still
gets hot, lower the configured holding forces.

### Strength

The case for the design: the pilot leaning on the wheel with **300 N**
(30 kg), the tube all out, and **20 N·m** by hand against the roll stops,
**300 N** against the pitch stops. The tube, bearings, blocks, rails
and bars are metal. The printed carriage is in the load path between them:
each bridge carries its bearing's load out to the blocks, 85 mm either
side, in bending. A bridge only as high as the beams (13 mm) would be
loaded to about 60 MPa there, more than printed PETG takes. So the
bridges go down under the beams (`z_web`) and two keels join them, and
the build checks the bridge's stress where its web ends (`bridge_sigma`,
at most `print_allow`, 15 MPa).

The idler takes both strands' tension, the pretension all the time and
the pilot's pull on top. Its rod is a lever on the two 608s: the
pulley hangs 16 mm outside the outer one, so the outer one takes more
than the belt pulls. The idler block reaches in over the free space
between the bars to put the inner 608 36.5 mm from it, and it prints
upside down, so the bearings push along its layers. The build checks the
wall behind the outer seat in shear (`idl_tear`, at most a third of
`print_allow`).

The roll motor's mount is pulled towards the tube by the belt all the
time; the tensioning screw takes it along the slide. The housing carries
the inner 608's share forward to the front arm through the right block
on the beam, which bends about the vertical (`rm_block_sigma`, at most a
third of `print_allow`: the pretension is always there; the foot bolt's
grip not counted). The front arm lies flat on the front bridge's back and is
bolted to it, so the belt's pull does not tip it.

| | load | rating | |
|-|------|--------|-|
| tube, 25 x 5 aluminium, 300 N at 323 mm from the front bearing | 73 MPa | 6060 T5: 120 MPa | safety factor 1.65, 2.9 mm deflection at the wheel |
| front bearing (6805) | 1189 N | static 3250 N | |
| front blocks pressed / rear blocks lifted (each) | 669 N / 519 N | static 3920 N | |
| 2040 bar on edge, 550 mm | 0.6 mm deflection | | |
| carriage bridge where its web ends (669 N, 15 mm out, 41 mm deep) | 2.2 MPa | printed: 15 MPa allowed | keels and beams not counted |
| roll stop lug | 526 N | | M5 screw against a 10 mm lug |
| the 60T's two M5 screws (20 N·m on the tube) | 800 N each | in shear, in a thread in the tube's 5 mm wall | |
| pitch stops (300 N) | rubber pads | M5 into the bars' slots | |
| idler, the pilot pulling (2 x 90 N pretension + 149 N) | 329 N | | the outer 608 474 N, the inner 144 N (static 1370 N) |
| idler block, the wall behind the outer 608 (4 mm) | 3.3 MPa in shear | printed: 5 MPa allowed | along the layers |
| roll motor mount's right block, the inner 608's share at rest (62 N) | 0.3 MPa | printed: 5 MPa allowed | all the time |
| tensioning nuts' washers on their pockets' floors (pitch 180 N, roll 179 N) | 3.2 / 3.2 MPa | printed: 15 MPa allowed | in compression |
| roll tensioning post on the front bridge (179 N) | 1.0 MPa in shear | printed: 5 MPa allowed | |
| the motor pulleys' 608s, at the peak (outer / inner) | 108 N / 72 N | static 1370 N | |
| the motor pulleys' shafts, 8 mm, bending at the pulley (108 N) | 33 MPa | steel | |
| the couplings, the motor's peak (1.98 N·m) | 2.5 x | rated 5 N·m | |

The tube is aluminium of whatever alloy the shop has: the strength is
figured with 6060 T5 (120 MPa), the weakest likely, so any 6060 or 6063
does. Its 5 mm wall makes up for aluminium's strength and stiffness: a
25 x 2 tube would be overloaded (safety factor under 1.2 even as 6060
T66), 25 x 4 just under 1.5. It leaves a 15 mm bore, which the mini USB
plug (about 10 x 8 mm) goes through.
Printed parts: PETG, 4 walls, 40 % infill (the carriage, the 60T and
the motor mounts). Not ASA or ABS: they give off styrene and many fine
particles while printing (not for a room without ventilation, unless the
printer is enclosed and filtered or vented outside) and warp on an open
printer.

PETG softens from about 75-80 °C (the fans start at 50 °C, see
*Cooling*). The motors are screwed onto their printed housings, and the
mounts take the belts' pretension all the time; the tensioning screws
hold it, but a hot motor warms its housing, and warm PETG creeps, so the
belts could go slack. Hold 50 N of pitch for 5-10 minutes and feel the
motors: up to about 50-60 °C on the case, PETG is fine. Hotter, lower
the configured holding forces.

## Print

### Parts

| File | Parts |
|------|-------|
| `ffb.scad` | `carriage`, `roll_pulley` (60T), `spacer_front`, `spacer_back`, `roll_motor_mount`, `pitch_motor_mount`, `pitch_tension_block`, `bearing_ring` (4x), `idler_block`, `stop` (2x), `clamp` (2x), `case_front`, `case_back`, `carrier`, `bay`, `shelf` |

All print without supports in the orientations of their STLs. The
carriage is 226 x 134 mm, the case hoods 254.5 x 246 mm (the bed's
width). The carriage
prints standing on its front bridge, 134 mm high; the keels and beams
carry the rear bridge, which spans between them (a 128 mm bridge,
under the bearing housing). The idler block prints upside down, its top
on the bed; the roll motor mount on its right side (the fan's plate); the pitch motor
mount on its front.

## Hardware

The control tube, which the base shares with the wheel, is on the
[Yoke](README.md#hardware) page.

| Qty | Part | Use |
|-----|------|-----|
| 2 | VPforce 57BLF03 motor, with the VPforce controller (DIY kit) | roll and pitch, [docs.vpforce.eu](https://docs.vpforce.eu/products/diy-kits/) |
| 1 | 24 V PSU, 15 A (360 W), in its printed box: [Power supply](psu.md) | the controller |
| 1 | emergency stop switch, rated for the motor current | motor power |
| 2 | 60 mm fan, 12 V, about 0.1 A, 15 mm thick, JST XH 2 pin plug | cooling, on the controller's FAN1 and FAN2 |
| 4 | M3 x 25 screw, nut | the pitch fan into the back hood |
| 4 | M3 x 20 button head screw, self tapping | the roll fan onto its plate on the roll motor mount |
| 2 | MGN12 rail, 300 mm, with 2 MGN12C blocks each | the carriage's rails |
| 2 | 2040 extrusion, 550 mm (frame's cut list) | the yoke bars |
| 2 | 6805-2RS bearing, 25 x 37 x 7 | the tube in the carriage |
| 6 | 608-2RS bearing, 8 x 22 x 7 | idler (2), the motor pulleys' shafts (2 each) |
| 1 | 8 mm steel rod, 85 mm, and an 8 mm shaft collar | idler axle |
| 2 | 8 mm steel rod, h6, ends chamfered, 55.7 mm, a flat ground where the pulley's grub screws bear | the motor pulleys' shafts |
| 2 | jaw (plum) coupling RC20-25-8-8, 8 to 8 mm bore, clamp hubs, 20 mm across, 25 mm long, rated 5 N·m (10 N·m at most), no play between spider and jaws | motor to pulley shaft |
| 8 | M4 x 10 socket head screw | the motors onto their housings |
| 1 | M3 x 20 grub screw | the shelf's pin in the pitch motor plate |
| 1 | HTD 5M pulley, 14T, 15 mm belt, 8 mm bore | roll motor |
| 2 | HTD 5M pulley, 15T, 15 mm belt, 8 mm bore | pitch motor, idler |
| 1 | HTD 5M closed belt, 350 mm (70 T), 15 mm | roll |
| 1 | HTD 5M open belt, 15 mm, 1 m | pitch (920 mm) |
| 2 | M5 x 10 socket head screw | the 60T onto the tube (threads tapped in its wall) |
| 1 | M5 x 16 screw | roll stop pin |
| 24 | M3 x 8 socket head screw | blocks onto the carriage (16), spares |
| 24 | M3 x 10 screw, M3 T-nut (6 mm slot) | rails onto the bars |
| 8 | M4 x 25 screw, nut | clamps |
| 2 | M4 x 20 screw, nut | the roll motor mount's front arm through the front bridge |
| 1 | M4 x 20 screw, nut | the roll motor mount's foot into the right beam |
| 2 | M5 fully threaded screw, 30 mm (roll), 35 mm (pitch), 2 M5 nuts, M5 washer (DIN 125, 10 x 1) each | belt tensioning screws (washer and nut in the pocket, a jam nut) |
| 2 | M5 x 12 button head screw, M5 T-nut | the pitch tensioning block onto the left bar |
| ~20 | M5 x 10 button head screw, M5 T-nut | idler block, pitch motor mount, stops, case tabs |
| 4 | 2020 corner bracket | the yoke bars onto the rails (frame) |
| 1 | plastic drag chain, 7 x 7 mm inside, R28, openable links, 19 links and two end links (M3 holes) | the moving cables |
| 4 | M5 x 12 screw, M5 T-nut | the bay onto the left bar, the chain end onto the right bar |
| 8 | M3 x 10 screw | carrier (3, self tapping into the bridge), shelf (2), spare |
| 4 | M2.5 x 8 screw | the board onto the shelf (self tapping into the standoffs) |
| 4 | M3 x 8 screw, nut | the chain's end links |
| ~16 | cable tie, 3.6 mm | strain relief, carrier, riser, chain end, fans' leads |
| 1 | cable tie, 4.8 x 300 mm | the pitch motor's cables round the motor |
| 8 | JST VH 2 pin and PH 2 pin housings and crimps, fine stranded silicone wire (power 0.75 mm² or more): 85 cm each for the roll motor, 30 cm for the pitch motor | the motors' longer power and data cables |
| 1 | JST XH 2 pin housing and crimps, 90 cm of thin 2 wire lead (2 mm across, `fan_lead_d`) | the roll fan's longer lead, through the chain |
| - | 3 mm rubber pad | stop faces |

**MEASURE:** the motor (`mot_*`: flange holes, centring boss, shaft,
length; its continuous current and winding resistance, for the holding
currents; how deep its flange holes are threaded, for the M4 x 10,
`mot_thread`), the coupling (`cpl`: diameter and length, `cpl_bore`:
how deep a shaft goes into a hub before the spider, `cpl_hub`: where
its clamp screws are), the pulleys (`pul_*`: flange-to-flange width, flange diameter,
hub), the belt's allowable tension (`belt_ta`, the supplier's table), the
rails and blocks (`rail`, `blk`, `blk_holes`, the load rating `blk_c0`),
the bearings (`brg`, `brg_c0`), the tube (`tube_od`, `tube_wall`,
`tube_yield`), the fans (`fan`, `fan_holes`, `fan_i`; a 25 mm thick fan
needs longer screws, `fan_screw`, and must pass the fan checks), the
board (`board`, `board_hole_pitch`, `board_plug_h`, `board_plug_wire`: no published drawing), the
drag chain (`chain_in`, `chain_out`, `chain_r`, `chain_pitch`,
`chain_end_l`, `chain_end_holes`; with R18 instead of R28 the build
fails: the USB cable would bend too tightly), the roll motor's wires
(`mot_wire_d`) and the roll fan's lead (`fan_lead_d`), the kit's USB-B socket (`usbb`), the PSU's cable
(`psu_d`), the room for a motor's plugs behind it (`mot_plug`).

## Assembly

1. Bolt the two 2040 bars into the frame's desk part, between the front
   and the rear rail (two corner brackets on each end, 85 mm either side
   of the column: `ffb_bar_dx` in the frame).
2. Screw the rails onto the bars' top slots (M3 T-nuts), from the stop
   position (`rails` in the echo) back; set them parallel with a straight
   edge between the blocks, and tighten them with the carriage pushed
   from end to end.
3. Press the bearings into the carriage's bridges and screw the carriage
   onto the four blocks (M3).
4. The roll drive, on the bench: once the mount is on the carriage, the
   front bridge covers the holes the motor's screws go in through.
   Press the 608s into the roll motor mount's seats (the outer one into
   the front arm, the inner one into the housing, both from the
   pulley's side, onto their lips). Put the 14T (its hub towards the
   housing) into the closed belt and both in between the arm and the
   housing, a printed ring either side of the pulley. Push the shaft
   from behind through the housing, the inner 608, the ring, the 14T and
   the ring into the outer 608, its end 0.5 mm inside the 608's far face
   (it should slide through the bore by hand and not rattle: if it does,
   the bore is oversize, try another pulley). Press the stack together
   (no play along the shaft, the pulley still turning freely), turn the
   shaft's flat under the 14T's grub screw and tighten it
   (threadlocker); a grub screw on the round would work loose under the
   force's reversals. Check the coupling first: with the spider in, twist
   the hubs against each other by hand; if they click, the spider is
   loose: fit a new or harder one. Slide the coupling onto
   the shaft's end from behind, its clamp screws up, the shaft's end
   just short of the spider (`cpl_bore`), and tighten the
   near one through the window in the housing's top. Push the motor's
   shaft into the coupling, its face onto the housing's back, and screw
   it on with four M4 x 10 from the front, each through its hole in the
   arm, past the pulley into its pocket (a long 3 mm ball-end key), only
   snug: the motor must still slide on the housing's back. Tighten the
   coupling's other clamp screw through the window, turn the pulley a few
   times (the coupling pulls the motor onto the shaft's line: its
   centring boss has 0.5 mm of play in its recess, the coupling takes
   0.09 mm across), then tighten the four M4. Screw
   the roll fan onto the plate (four M3 x 20, its air towards the
   motor).
5. Set the mount on the right beam, the front arm on the front bridge's
   back, the belt hanging towards the tube: two M4 x 20 through the
   bridge from its front into the nuts in the arm's back, an M4 x 20
   through the foot into the nut under the beam (its head reached
   through the hole in the mount's top), all loose. Put the 60T pulley
   (stop pin in its flange) into the belt's other end and lay it in
   between the bridges.
6. Push the tube through the front bearing, the front spacer, the 60T,
   the back spacer and the back bearing.
   Push it in until its end is flush with the back bearing's back (`tube_end`), drill
   it through the 60T's screw holes (4.2 mm, straight through both
   walls), tap both holes M5 through the hub's holes and screw the two
   M5 x 10 in (their ends stay just short of the bore). Blow the chips out
   of the tube and deburr its back end inside. Set the wheel on the
   tube level first, so the stop pin hangs at the bottom.
   Tension the roll belt: a washer and a nut into the post's pocket
   (from the arm's side), the tensioning screw with its jam nut through
   the post into it; turn it until the belt is tight, tighten the three
   M4, then the jam nut against the post.
7. Bolt the idler block (with the rod, the 608s and the 15T) onto the left
   bar's front and the pitch motor mount onto its back; the stop blocks
   onto the right bar. Rubber pads on the stop faces. The pitch drive
   goes together like the roll drive, here in place (with the case off,
   nothing covers the outer wall): the 608s into the outer wall and the
   housing, the 15T and the rings in between, the shaft from behind, the
   coupling, the motor (its four M4 x 10 through the outer wall's holes),
   in the same order: the 15T's grub screw on the shaft's flat, the motor's
   screws snug, both clamp screws, a few turns, then the motor's screws.
   The belt goes on in step 8: slip it over the 15T
   between the wall and the housing. The mount's four M5 stay loose; the tensioning block
   (two M5, T-nuts in the bar's outer slots) goes in front of it, with
   its nut, washer, screw and jam nut like the roll's post.
8. Lay the pitch belt over both pulleys, its ends under the carriage's
   arm, and clamp each end with a clamp (teeth in the grooves). Tension it
   with the pitch tensioning screw, which pushes the whole mount back,
   then tighten the mount's four M5 and the jam nut.
   Turn each motor by hand through its pulley: it should turn freely and
   evenly, with no tight spot once a turn. If it does not, loosen the motor's four M4, turn
   the pulley a few times and tighten them again. After re-tensioning a belt,
   nothing else needs setting.
9. Screw the bay onto the left bar (two M5, T-nuts in the bar's lower
   inner slot), the kit's USB-B socket into its cradle (a cable tie), and
   the board onto the shelf (four M2.5); screw the M3 x 20 grub screw 8 mm
   into the pitch motor plate's front, set the shelf's tab over it and
   screw the shelf onto the riser (two M3). Screw the chain end onto the right
   bar (two M5, T-nuts in its lower inner slot) in front of the rear stop
   block.
10. Push the wheel's USB cable through the tube (the hub's end first),
   lay it into the cable bushing through its slot and press the bushing
   into the tube's back end, lay the cable over the carrier's saddle and
   tie it (tie heads on the sides), and screw the carrier onto the rear
   bridge (three M3). Plug the roll motor's longer cables in, lead them
   forward along the motor's left side with the roll fan's lead and tie
   them to the carrier. Lay the cables into the drag chain (open its links),
   lay it on its side on the desk (the fixed run right) and screw its end
   links onto the carrier's and the chain end's tabs. Push the carriage
   from end to end and roll the wheel from stop to stop: nothing may pull
   or rub.
11. From the chain's fixed end lead the cables back under the carrier
    (tie them to the chain end's anchor) and across behind the rear
    stops: the wheel's cable back under the pitch motor into its slot in
    the panel (tied); the roll motor's and the roll fan's, the PSU's (tied at its slot) and the USB-B socket's along
    the floor and up the riser to the board (the riser's ties in their
    grooves, heads inside); the pitch motor's over its top, a long tie
    round the motor near its back end. Outside, lead the three cables up
    over the frame's rear rail. Wire them to
    the board (MOT1, MOT2, PWR, the RS485 plugs, USB). Centre the wheel,
    power on, set it up in the VPforce configurator (axis directions,
    the roll range +-90 degrees, forces).
12. Screw the pitch fan into the back hood (M3 x 25 from outside, nuts
    inside, its air down) and tie its lead to the anchors under the top.
    Plug it into FAN1 and the roll fan's lead into FAN2, and press
    *Fan Test* in the Configurator's Debug tab.
13. Screw the case hoods on. To lift the back hood off again, unplug the
    pitch fan first.

## Wiring

### USB and power

- **USB:** the VPforce controller is one more port on the powered USB hub
  (see [Connections](../README.md#connections)), a USB-B cable into the
  socket in the case's back. It is a USB HID device
  that powers its logic from its own 24 V supply, so it takes little
  current from the hub. The wheel's Nano is the yoke's second port.
- **Power:** a 24 V PSU of its own for the controller, in a printed box
  ([Power supply](psu.md); VPforce: 15 A for two axes; the controller
  also feeds the two 12 V fans, about 0.2 A together), with a cut-off
  switch (an emergency stop) on the motor power within the pilot's
  reach, on the desk or the panel, not on the case: in the PSU's cable,
  which goes into the case's back to the board's PWR terminals.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb&v=case"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_case_dark.png"><img alt="case" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_case.png"></picture></a><br><sub>case</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb&v=out"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_out_dark.png"><img alt="out" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_out.png"></picture></a><br><sub>out</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb&v=top"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_top_dark.png"><img alt="top" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_top.png"></picture></a><br><sub>top</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb&v=side"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_side_dark.png"><img alt="side" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_side.png"></picture></a><br><sub>side</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb&v=carriage"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_carriage_dark.png"><img alt="carriage" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_carriage.png"></picture></a><br><sub>carriage</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb&v=cables"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_cables_dark.png"><img alt="cables" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_cables.png"></picture></a><br><sub>cables</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/ffb_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/ffb_exploded.png"></picture></a><br><sub>exploded</sub></td>
</tr></table>

---

← [Control wheel](yoke.md) · ↑ [Yoke](README.md) · [Power supply](psu.md) →
