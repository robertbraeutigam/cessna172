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

It stands on the desk behind the frame's front rail, 254.5 x 441 mm and
130 mm high (it stays under the instruments, which the frame checks), on
two 2040 bars of the frame's desk part (see
[Cockpit frame](../frame/README.md)).

- **Roll:** the roll motor rides on the carriage, right of the tube. A
  bought 14T pulley on its shaft drives a printed 60T pulley on the tube
  (4.3:1) over a closed 350 mm belt (70 teeth). The 60T pulley is held on
  the tube by four M5 x 16 screws 90° apart, each in a thread
  tapped in the tube's near wall, its end just short of the bore, so
  nothing crosses the bore (the wheel's USB cable runs through it).
  A printed spacer sits on the tube between the front bearing's inner
  ring and the 60T's hub, and the 60T's sleeve reaches back to the back
  bearing's inner ring. So the screws also hold the tube along its axis:
  pitch forces go from the tube through the bearings into the carriage.
- **Pitch:** the pitch motor is fixed at the back of the left bar. Its
  15T pulley drives an open belt over a 15T idler at the front (on an
  8 mm steel rod in two 608 bearings). The two belt ends are clamped onto
  the carriage's arm by two printed clamps, their grooves on the belt's
  teeth; the front one slides and tensions the belt. This is direct
  drive: one motor turn is 75 mm of travel.
- **Direct drive:** each motor pulley sits on its motor's shaft, so
  the belt pulls on the motor's bearings, as in the market's force
  feedback bases. A belt pulls on its motor pulley with about 160-180 N
  all the time (the pretension, `belt_t0`). That is more than a stepper
  catalogue's 75 N radial load, but that figure is a bearing life at
  continuous speed. A force feedback motor mostly stands still or turns
  slowly, so the motor's front bearing (most likely a 608) sees a fifth
  of its static rating, and what limits the load is the shaft's bending
  at that bearing. So the pulley sits as close to the motor as its
  21 mm shaft allows: its hub towards the motor, in a bore through
  the housing, 1 mm in front of the motor's centring boss, its middle
  21.1 mm from the motor's face (see [Calculations](#calculations)).
  The bore is wider than the pulley's flanges, so the motor goes in from
  behind with its pulley already on its shaft. The motor is screwed to
  its mount: four M4 through the housing into its flange holes, from the
  front (roll: through holes in the front arm, past the pulley), their
  heads in pockets. A window in the housing's top reaches the pulley's
  grub screw.
- **Platform:** a printed carriage on four MGN12C blocks on two 300 mm
  MGN12 rails. The rails are screwed onto the 2040 bars (M3 T-nuts). The
  carriage holds the tube in two 6805-2RS bearings (25 x 37 x 7, the
  tube's own size) in its two bridges, 109 mm apart. Under the beams the
  bridges go down to 25 mm over the desk (`z_web`), and two side walls
  (keels) inside the blocks join them, so the bearings' load reaches the
  blocks through a deep section (see [Strength](#strength)). It also carries
  the roll motor's mount on its right beam.
- **Belt tension:** for roll the whole mount moves, motor and all. The
  roll motor's mount (a front arm on the front bridge's back, the
  housing with the motor on its back, a block on the right beam joining
  them right of the pulley and the belt, which also carries the roll
  fan) slides along the beam: two M4 through the front bridge hold the
  arm, in slots, the block rests on the beam, and an M5 in a post on the
  front bridge pushes a lug on the arm away from the tube. The screw
  turns in a nut sitting in a pocket on the post's mount side, so the
  belt's pull presses the nut, on a washer in a seat under it, on the
  pocket's floor, and a jam nut against the other side locks it. So the
  belt's pull rests on the screw, not on the clamping screws' grip on
  PETG, which loosens as it creeps. The pitch belt is open, so it is
  tensioned at its clamps and the pitch motor's mount is fixed: the rear
  clamp is fixed, the front one slides back up to 7 mm (`ct`, a tooth
  and the belt's stretch; its two M4 in slots in the arm). An M4 x 35
  over the belt, between the clamps, pulls it from a block on its back
  end into a nut in a block on the rear clamp's front end; the screw
  takes the front strand's pull, the clamps' M4 only clamp the belt.
- **Stops:** the rails are exactly as long as the travel plus the
  carriage. The idler block and the pitch motor mount on the left bar
  are the end stops in front of and behind them, with 3 mm rubber pads:
  the idler block's back and the mount's front, its plate and a lug
  reaching in over the bar behind the rail's end. There are none on
  the right: each takes the stop alone, and the carriage's four blocks
  take the twist of stopping on one side (see [Strength](#strength)).
  Roll stops at +-95 degrees: the head of an M6 x 20 through
  the 60T (from the front, a thin nut sunk in its back) runs against two
  lugs on the front bridge's back, blocks 20 mm wide across the force.
  VPforce's software limits roll to +-90 degrees, so the
  mechanical stops are only for a crash or power off.
- **Case:** two printed hoods, front and back, open at the bottom. They
  are screwed together at the seam (M3) and onto the bars' top slots
  with tabs (M5). The tube comes out of a hole in the front. Everything
  electric is inside, and three cables go in at the back (see
  [Electronics and cables](#electronics-and-cables)).
- **Cooling:** two 60 mm 12 V fans on the controller's FAN1 and FAN2
  outputs (JST XH, 2 pin), each on its motor's mount. The pitch fan
  hangs under a plate that reaches from the pitch motor mount's top over
  the motor, and blows down onto it. The roll fan is screwed onto a plate
  of the roll motor's mount, beside the motor's right side, rides with it
  and blows onto it; its lead goes through the drag chain with the
  motor's cables. The case's hoods carry nothing, so they lift off with
  nothing to unplug. The air comes in through the grille in the
  top and slots in the back hood's right side and leaves through slots
  in the bay's panel and in the front hood's sides. VPforce's Rhino base
  switches its two fans on at 50 °C motor temperature by itself (the
  Configurator's Debug tab has a *Fan Test*). VPforce does not say
  whether the DIY board does the same, or how much current its fan
  outputs give: take fans of about 0.1 A (`fan_i`).
- **Homing:** each motor's encoder is absolute within one motor turn
  only (0 to 4095); the controller counts the turns while it is on and
  forgets them when it is off, and both motors turn more than once over
  the travel (roll 2.1 turns, pitch 2.1 turns). At power-on it takes the
  encoder's reading as the turn round 2048, so the wheel must be at the
  centre then: roll level and pitch exactly in the middle of its
  travel, with the encoders reading near 2048 there (assembly step 12),
  far from the wrap at 0 / 4095. Setting the centre in the Configurator
  does not replace this: it does not tell the controller which turn it
  is in. The [control lock](lock.md) holds the wheel at that centre
  while the rig is off: power on with the pin in, take it out after.
  VPforce plans a soft homing, not released yet
  ([The Multi-Turn Problem](https://docs.vpforce.eu/community-projects/tips-and-tricks/#the-multi-turn-problem)).

### Electronics and cables

The VPforce board and every cable are inside the case, all at the back
right, so no cable crosses the base. Three cables go in at the back,
through a printed panel that is the back wall between the middle and
the right bar: a USB cable into the USB isolator's USB-B socket (the
board's USB), the PSU's DC cable and the wheel's USB cable. Nothing that moves
touches a cable, and every cable is tied down where it could reach
something that moves:

- **Board:** on a printed shelf (`shelf`) on the right bar's top, behind
  the rail's end (two M5 into T-nuts in the bar's top slot, their
  heads under the board). It is behind the roll motor's reach (with the
  tube all in, its plugs end 4 mm in front of the board) and right of
  the pitch motor's plugs, so nothing moves near it. The board sits on
  four 9 mm standoffs (M2.5), turned round: its screw terminal block
  (MOT1, MOT2, PWR) towards the pitch motor's back with 13 mm for the
  wires, its USB plug towards the case's side, the fan headers at the
  front. With the back hood off, everything on it is reached from above.
- **Bay:** a printed part (`bay`) on the right bar's inner side, a
  flange along the bar (four M5 into T-nuts in the bar's lower inner
  slot). In front it holds the drag chain's fixed end; behind the
  carrier's reach it has a floor with a tie anchor and the panel, which
  is the case's back wall
  there (the back hood has a cut-out open at the bottom over it, so the
  hood lifts off without touching it). In the panel are the USB
  isolator's USB-B socket and two slots open at the bottom for the
  PSU's and the wheel's cables, each tied to an anchor on the floor
  inside (strain relief).
- **USB isolator:** the board's USB goes through a USB isolator
  (ADuM3160 or ADuM4160 type, full speed, with an isolated 5 V for the
  board's side). VPforce "strongly recommends" one: the board's ground
  is also the 24 V supply's, so without it the motors' current pulses
  can flow back to the PC through the USB cable's thin ground wire and
  shift the ground of every port on the same hub (USB dropouts), and if
  the DC ground were missing, all of it would go that way and destroy
  the board or the port. The isolator lies in a cradle on the bay's
  floor, under the shelf, its USB-B socket in the panel in place of the
  kit's socket (the panel is thinned to 1 mm round it from outside, so
  the plug reaches far enough in). The panel takes the plug's pull, two
  posts at its front corners its push, and a cable tie goes round it and
  under it through the cradle. A short lead runs from its USB-A socket to
  the board's USB: a USB-A plug angled sideways (its cable towards the
  PSU's slot), cut short, and a JST PH 4 pin housing crimped on. The
  kit's own USB-B socket and its cable are not used.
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
  over the cable's length through the tube (453 mm).
- **Carrier:** a printed plate (`carrier`) screwed (three M3) onto the
  rear bridge's back holds the chain's moving end and the USB cable's
  saddle (two ties round it, their heads on the sides). The roll motor's
  cables come out of its back, run forward along its left side, bend
  down and are tied to the plate (three ties), the roll fan's lead with
  them. Its underside
  is 2 mm over the desk under the chain's moving end and slopes up at 45
  degrees to the right, over the chain's fixed run and the fixed cables.
  With the tube all in, the carrier stays within 16 mm behind the rear
  stops (`cable_gap`).
- **Fixed cables:** from the chain's fixed end the cables run back under
  the carrier, tied to the anchor on the bay's floor. The wheel's USB
  cable goes on along the bay's floor to its slot in the panel. The roll
  motor's cables and the roll fan's lead go up through the shelf's
  front left corner (`cable_up`, between the carrier and the shelf)
  to the terminals and FAN2, with the PSU's
  cable (from its slot) to PWR and the isolator's lead (from its plug
  under the shelf), which runs on along the shelf's front and right
  edges to the board's USB (ties through the shelf). The pitch motor's cables go from its back straight
  to the terminals, the pitch fan's lead from its corner to FAN1:
  nothing moves behind the roll motor's reach.
- **Outside:** the three cables leave the back wall at the floor; the
  frame's rear rail is 41 mm behind it, so they go up over the rail.
- **Cable lengths** (echoed, `cable_lengths`): the kit's motor cables
  (power 25 cm, data 20 cm) reach the pitch motor (3 cm along their
  way) but not the roll motor. Make the roll motor's longer, about 65 cm
  (61 cm, through the chain): JST VH 2 pin for
  power, PH 2 pin for data, crimped onto new wire (power 0.75 mm² or
  thicker and fine stranded, silicone insulated, the data pair twisted:
  the roll motor's bend in the chain). The isolator's lead is about
  18 cm from its plug to the board's USB (make it 22 cm). The fans' leads must reach about 70 cm
  (roll fan, 68 cm through the chain: a new lead and JST XH plug) and
  10 cm (pitch fan).

VPforce publishes no drawing of the board. Its holes here (four M2.5 on
34 x 54 mm) are those of the PCB holder in the DIY Rhino base (Printables,
"VPforce Rhino DIY", `Electrics/pcb-holder.stl`); its outline (42 x 62 mm)
is a guess, the holes 4 mm in. Its parts are on the top only; the highest
are the screw terminal block and the JST plugs (12 mm with the plugs in),
whose wires leave upwards, so the case keeps 15 mm over them for the wires
to bend away (27 mm over the board). Measure it; the checks say whether it
fits.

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
| open belt | 831 mm, the front clamp in the middle of its travel (1 m roll) |

Pretension, 90 N, at least half the belt's peak pull at the motor (178 N
roll, 166 N pitch; checked), so the slack strand never goes slack.


**Motor drives** (`motor_drives` in the echo): the two strands pull a
motor's pulley with a force that does not change with the torque while
the slack strand stays taut (156 N for roll, its strands 60 degrees
apart; 180 N for pitch, parallel strands); roll's strands also pull
across with the torque, 179 N in all at the peak. The pulley's middle is
21.1 mm in front of the motor's face (`mot_a`), the motor's front bearing
taken 6 mm behind it and its rear one 80 mm further (`mot_brg`, MEASURE),
so the pull has a lever of 27.1 mm on the front bearing:

| | front bearing | rear bearing |
|-|-|-|
| at rest (pretension, pitch) | 241 N | 61 N |
| the peak, roll / pitch | 240 N / 241 N | 61 N / 61 N |

Checked at half of a 608's static rating (1370 N, `mot_brg_c0`,
MEASURE). The shaft (8 mm, a flat for the grub screws) bends at the front
bearing at **97 MPa** (`dv_sigma`, checked at most 150 MPa,
`shaft_allow`), the same at rest and at the peak, once a turn as the
shaft turns. Its bending is what sets the pulley's place: with the
pulley's hub away from the motor, its grub screws would be past the
shaft's end; an 8 mm plate between the motor and the hub (the earlier
direct drive) gave 120 MPa. Less pretension would lower it, but under
89 N the roll belt's slack strand goes slack at the peak.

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

The tube is checked as if it were held by the base's bearings alone, to a
safety factor of 1.4 rather than 1.5: it passes through the control
lock's collar on the panel (`lock.scad`) with 0.4 mm of play all round,
so under a lean of about 240 N it sags onto the collar, which then
shares the rest of the load and carries it into the frame.

The roll stops take 20 N·m as 526 N at the stop screw (38 mm from the
axis). The lugs stand 9.5 mm out of the front bridge's back, and the
carriage prints standing on that bridge, so they bend across their
layers: they are blocks 20 mm wide across the force and 12 mm deep
(`lug_sigma`, at most a third of `print_allow`). The stop screw goes
through the whole 60T (20 mm), so the PETG round it carries the force
over 16.5 mm (`stop_bear`, at most `print_allow`, with the force 3.5 mm
in front of the face). The same torque goes from the tube into the 60T
through its four M5, 400 N each; they are M5 x 16, so each bears on the
hub's PETG over 11 mm from the tube to its head's seat (`seat_bear`, at
most `print_allow`; the hub is 58 mm across round their heads).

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
the belt's pull forward to the front arm through the right block on the
beam, which bends about the vertical (`rm_block_sigma`, at most a third
of `print_allow`: the pretension is always there). The front arm lies
flat on the front bridge's back and is bolted to it, so the belt's pull
does not tip it, and the block only rests on the beam. The motor's
torque, one way, would lift the block off the beam: the front arm's two
M4 hold it by their grip alone (`fa_hold`, the clamp crept down to
`petg_hold` under their nuts, a friction of 0.25 PETG on PETG,
`mu_petg`; the tensioning screw and the motor's weight, which help, not
counted), 2.6 N·m against the motor's 1.98 N·m.

The printed parts on the bars (the idler block, the pitch motor mount,
the bay) hold by friction: M5 into T-nuts, a
DIN 125 washer under each head. PETG creeps under a screw's head, so an
M5 keeps only the clamp the PETG under its washer carries for good,
taken as 10 MPa (`petg_hold`, MEASURE: tighten them again after a
week), 565 N, and with a friction of 0.25 on the aluminium (`mu_bar`,
MEASURE) it holds 141 N (`m5_slip`). The build checks
(`bar_holds`): the pitch motor mount (four M5) the belt's pull for good
(180 N), or 300 N against the rear stop (which pushes against the
belt's pull); the idler block (four M5) the belt's pull with the
pilot's, or 300 N against the front stop.

The stops are on the left bar only, 85 mm beside the tube. Stopped
there, the carriage twists; its front and rear blocks (95 mm apart)
take that sideways, 134 N each (`blk_yaw`, at most half a block's
rating). The pitch motor mount's stop lug stands 12 mm out of its plate
over the bar (`pm_lug_sigma`).

The pitch clamps' M4 carries the front strand: the pretension all the
time, the belt's peak (239 N) at most. Its head (on a washer) and nut
press on their blocks (`cs_bear`, the pretension at most a third of
`print_allow`, the peak at most `print_allow`), and its pull bends the
blocks off their clamps across the layers (`cs_sigma`, at most a third
of `print_allow`): the blocks are 18 mm wide and 10 mm long, the screw
5.2 mm over the clamp.

The 60T's sleeve and the front spacer carry the tube's thrust into the
bearings' inner rings (300 N against the stops, `sleeve_sigma`). The
shelf reaches 44 mm left of the bar; a plug pressed onto the board at
its edge (30 N, `f_plug`) bends it there (`shelf_sigma`).

| | load | rating | |
|-|------|--------|-|
| tube, 25 x 5 aluminium, 300 N at 361 mm from the front bearing | 81 MPa | 6060 T5: 120 MPa | safety factor 1.48, 4.0 mm deflection at the wheel (the lock's collar shares the load past about 240 N) |
| front bearing (6805) | 1292 N | static 3250 N | |
| front blocks pressed / rear blocks lifted (each) | 728 N / 578 N | static 3920 N | |
| 2040 bar on edge, 500 mm | 0.5 mm deflection | | |
| carriage bridge where its web ends (728 N, 15 mm out, 41 mm deep) | 2.4 MPa | printed: 15 MPa allowed | keels and beams not counted |
| roll stop lugs, 20 x 12 mm, the head 7 mm out of the bridge (526 N) | 4.6 MPa | printed: 5 MPa allowed | across the layers |
| the stop screw, M6 through the 60T (526 N) | 12.1 MPa on the PETG, 170 MPa bending | printed: 15 MPa allowed; steel | |
| the 60T's four M5 x 16 (20 N·m on the tube) | 400 N each; 7.2 MPa on the hub's PETG | printed: 15 MPa allowed | in shear, in a thread in the tube's 5 mm wall |
| pitch stops (300 N) | rubber pads | M5 into the bars' slots | |
| idler, the pilot pulling (2 x 90 N pretension + 149 N) | 329 N | | the outer 608 487 N, the inner 157 N (static 1370 N) |
| idler block, the wall behind the outer 608 (4 mm) | 3.4 MPa in shear | printed: 5 MPa allowed | along the layers |
| roll motor mount's right block, the belt's pull at rest (156 N) | 0.6 MPa | printed: 5 MPa allowed | all the time |
| roll tensioning nut's washer on its pocket's floor (179 N) | 3.2 MPa | printed: 5 MPa allowed | in compression, all the time |
| pitch clamps' M4, its nut on its block (90 N, the peak 239 N) | 3.3 / 8.8 MPa | printed: 5 / 15 MPa allowed | in compression |
| pitch clamps' blocks, bent off their clamps (239 N) | 4.1 MPa | printed: 5 MPa allowed | across the layers |
| roll tensioning post on the front bridge (179 N) | 1.0 MPa in shear | printed: 5 MPa allowed | all the time |
| roll mount's front arm, the motor's torque (1.98 N·m) | 2 M4 | they hold 2.6 N·m | by friction |
| pitch motor mount on the left bar (180 N all the time, 300 N the rear stop) | 4 M5 | they hold 565 N | by friction |
| idler block on the left bar (329 N) | 4 M5 | they hold 565 N | by friction |
| the stops on one side (300 N, 85 mm beside the tube) | 134 N sideways on each block | static 3920 N | |
| the pitch motor mount's stop lug (300 N) | 2.9 MPa | printed: 15 MPa allowed | |
| the 60T's sleeve, the front spacer (300 N) | 2.0 MPa | printed: 15 MPa allowed | in compression |
| shelf, a plug pressed on at its edge (30 N) | 6.0 MPa | printed: 15 MPa allowed | |
| the motors' front bearings (180 N on the pulley, 27.1 mm lever) | 241 N | static 1370 N (a 608, MEASURE) | all the time |
| the motors' shafts, 8 mm, bending at the front bearing | 97 MPa | steel: 150 MPa allowed | turning |

The tube is aluminium of whatever alloy the shop has: the strength is
figured with 6060 T5 (120 MPa), the weakest likely, so any 6060 or 6063
does. Its 5 mm wall makes up for aluminium's strength and stiffness: a
25 x 2 tube would be overloaded (safety factor under 1.2 even as 6060
T66), 25 x 4 about 1.3. It leaves a 15 mm bore, which the mini USB
plug (about 10 x 8 mm) goes through.
Printed parts: PETG, 4 walls, 40 % infill (every part the checks here
load: the carriage, the 60T, the spacer, the motor mounts, the idler
block, the clamps and the shelf). Not ASA or ABS: they give off styrene and many fine
particles while printing (not for a room without ventilation, unless the
printer is enclosed and filtered or vented outside) and warp on an open
printer.

PETG softens from about 75-80 °C (the fans start at 50 °C, see
*Cooling*). The motors are screwed onto their printed housings, and the
mounts take the belts' pretension all the time; the roll tensioning
screw and the pitch mount's M5 hold it, but a hot motor warms its housing, and warm PETG creeps, so the
belts could go slack. Hold 50 N of pitch for 5-10 minutes and feel the
motors: up to about 50-60 °C on the case, PETG is fine. Hotter, lower
the configured holding forces.

## Print

### Parts

| File | Parts |
|------|-------|
| `ffb.scad` | `carriage`, `roll_pulley` (60T, with the sleeve to the back bearing), `spacer`, `roll_motor_mount`, `pitch_motor_mount` (with the pitch fan's plate), `idler_block`, `clamp_front`, `clamp_rear`, `case_front`, `case_back`, `carrier`, `cable_bush`, `bay` (with the chain's fixed end), `shelf` |

All print without supports in the orientations of their STLs. The
carriage is 226 x 134 mm, the case hoods 254.5 x 246 mm (the bed's
width). The carriage
prints standing on its front bridge, 134 mm high; the keels and beams
carry the rear bridge, which spans between them (a 128 mm bridge,
under the bearing housing). The idler block prints upside down, its top
on the bed; the roll motor mount on its right side (the fan's plate); the pitch motor
mount on its front, the fan's plate standing up; the 60T on its front
face, its sleeve up (94 mm high); the clamps on their underside, the
grooves down.

The carriage, the 60T, the spacer, the motor mounts, the idler block,
the clamps and the shelf print with 4 walls and 40 % infill, as the
[strength](#strength) checks assume (`print_allow`); the hoods, the
carrier, the bay and the cable bushing carry nothing and print with the
slicer's defaults. The slicer project has these settings.

## Hardware

The control tube, which the base shares with the wheel, is on the
[Yoke](README.md#hardware) page.

| Qty | Part | Use |
|-----|------|-----|
| 2 | VPforce 57BLF03 motor, with the VPforce controller (DIY kit) | roll and pitch, [docs.vpforce.eu](https://docs.vpforce.eu/products/diy-kits/) |
| 1 | 24 V PSU, 15 A (360 W), in its printed box: [Power supply](psu.md) | the controller |
| 1 | emergency stop switch, rated for the motor current | motor power |
| 2 | 60 mm fan, 12 V, about 0.1 A, 15 mm thick, JST XH 2 pin plug | cooling, on the controller's FAN1 and FAN2 |
| 1 | USB isolator, ADuM3160 or ADuM4160 type, full speed (12 Mbit/s), isolated 5 V on its device side, USB-B socket in, USB-A socket out, about 30 x 50 x 16 mm | the board's USB, in the back panel |
| 1 | short USB-A cable with a plug angled 90° sideways, JST PH 4 pin housing and crimps | the isolator's lead to the board's USB (22 cm) |
| 8 | M3 x 20 button head screw, self tapping | the fans onto their plates on the motor mounts |
| 2 | MGN12 rail, 300 mm, with 2 MGN12C blocks each | the carriage's rails |
| 2 | 2040 extrusion, 500 mm (frame's cut list) | the yoke bars |
| 2 | 6805-2RS bearing, 25 x 37 x 7 | the tube in the carriage |
| 2 | 608-2RS bearing, 8 x 22 x 7 | idler |
| 1 | 8 mm steel rod, 85 mm, and an 8 mm shaft collar | idler axle |
| 8 | M4 x 10 socket head screw | the motors onto their housings |
| 1 | HTD 5M pulley, 14T, 15 mm belt, 8 mm bore | roll motor |
| 2 | HTD 5M pulley, 15T, 15 mm belt, 8 mm bore | pitch motor, idler |
| 1 | HTD 5M closed belt, 350 mm (70 T), 15 mm | roll |
| 1 | HTD 5M open belt, 15 mm, 1 m | pitch (831 mm) |
| 4 | M5 x 16 socket head screw | the 60T onto the tube (threads tapped in its wall) |
| 1 | M6 x 20 socket head screw, thin M6 nut (DIN 439) | roll stop, through the 60T |
| 24 | M3 x 8 socket head screw | blocks onto the carriage (16), spares |
| 24 | M3 x 10 screw, M3 T-nut (6 mm slot) | rails onto the bars |
| 8 | M4 x 25 screw, nut | clamps |
| 1 | M4 x 35 screw, nut, M4 washer | pitch belt tension, between the clamps |
| 2 | M4 x 20 screw, nut, M4 washer (DIN 125) | the roll motor mount's front arm through the front bridge |
| 1 | M5 fully threaded screw, 30 mm, 2 M5 nuts, M5 washer (DIN 125, 10 x 1) | roll belt tensioning screw (washer and nut in the pocket, a jam nut) |
| ~16 | M5 x 10 button head screw, M5 T-nut | idler block, pitch motor mount, case tabs |
| 12 | M5 washer, DIN 125 (10 x 1) | under each M5 that holds a printed part on a bar (idler block, pitch motor mount, bay) |
| 4 | 2020 corner bracket | the yoke bars onto the rails (frame) |
| 1 | plastic drag chain, 7 x 7 mm inside, R28, openable links, 19 links and two end links (M3 holes) | the moving cables |
| 4 | M5 x 12 screw, M5 T-nut | the bay onto the right bar's inner side |
| 2 | M5 x 10 screw, M5 T-nut, no washer | the shelf onto the right bar's top |
| 4 | M3 x 10 screw | carrier (3, self tapping into the bridge), spare |
| 4 | M2.5 x 8 screw | the board onto the shelf (self tapping into the standoffs) |
| 4 | M3 x 8 screw, nut | the chain's end links |
| ~16 | cable tie, 3.6 mm | strain relief, carrier, bay, shelf |
| 4 | JST VH 2 pin and PH 2 pin housings and crimps, fine stranded silicone wire (power 0.75 mm² or more): 65 cm each | the roll motor's longer power and data cables |
| 1 | JST XH 2 pin housing and crimps, 70 cm of thin 2 wire lead (2 mm across, `fan_lead_d`) | the roll fan's longer lead, through the chain |
| - | 3 mm rubber pad | the two stop faces |

**MEASURE:** the motor (`mot_*`: flange holes, centring boss, shaft,
length; its continuous current and winding resistance, for the holding
currents; how deep its flange holes are threaded, for the M4 x 10,
`mot_thread`; where its bearings are and which, `mot_brg`,
`mot_brg_c0`), the pulleys (`pul_*`: flange-to-flange width, flange diameter,
hub, where its grub screws are, `pul_grub`), the belt's allowable tension (`belt_ta`, the supplier's table), the
rails and blocks (`rail`, `blk`, `blk_holes`, the load rating `blk_c0`),
the bearings (`brg`, `brg_c0`), the tube (`tube_od`, `tube_wall`,
`tube_yield`), the fans (`fan`, `fan_holes`, `fan_i`; a 25 mm thick fan
needs longer screws, `fan_screw`, and must pass the fan checks), the
board (`board`, `board_hole_pitch`, `board_plug_h`, `board_plug_wire`: no published drawing), the
drag chain (`chain_in`, `chain_out`, `chain_r`, `chain_pitch`,
`chain_end_l`, `chain_end_holes`; with R18 instead of R28 the build
fails: the USB cable would bend too tightly), the roll motor's wires
(`mot_wire_d`) and the roll fan's lead (`fan_lead_d`), the USB isolator
(`iso`, `iso_sz`, `iso_a_z`: its outline, where its sockets are; its
USB-B socket `usbb`), the plugs (`usbb_plug`, `usba_plug`: which way the
angled plug's cable leaves depends on how the isolator's USB-A socket
is turned, left and right angled ones are sold), the PSU's cable
(`psu_d`), the room for a motor's plugs behind it (`mot_plug`), what
the PETG under an M5's washer holds for good and its friction on the
bars (`petg_hold`, `mu_bar`), and PETG on PETG (`mu_petg`).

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
   Put the 14T on the motor's shaft, its hub towards the motor, 1 mm
   from the centring boss (a 1 mm shim between them), the grub screw on
   the shaft's flat, with threadlocker: a grub screw on the round would
   work loose under the force's reversals. Lay the closed belt in
   between the arm and the housing, push the motor from behind through
   the housing's bore into the belt, its face onto the housing's back,
   and screw it on with four M4 x 10 from the front, each through its
   hole in the arm, past the pulley into its pocket (a long 3 mm
   ball-end key). Screw
   the roll fan onto the plate (four M3 x 20, its air towards the
   motor).
5. Set the mount on the right beam, the front arm on the front bridge's
   back, the belt hanging towards the tube, the block on the right
   beam: two M4 x 20 with washers through the bridge from its front into
   the nuts in the arm's back, loose. Put the 60T pulley
   (the stop screw through it from the front, its nut in the back) into the belt's other end and lay it in
   between the bridges.
6. Push the tube through the front bearing, the spacer, the 60T (its
   sleeve towards the back) and the back bearing.
   Push it in until its end is flush with the back bearing's back (`tube_end`), drill
   it through the 60T's two pairs of screw holes (4.2 mm, straight
   through both walls), tap the four holes M5 through the hub's holes
   and screw the four M5 x 16 in (their ends stay just short of the bore). Blow the chips out
   of the tube and deburr its back end inside. Set the wheel on the
   tube level first, so the stop screw hangs at the bottom.
   Tension the roll belt: a washer and a nut into the post's pocket
   (from the arm's side), the tensioning screw with its jam nut through
   the post into it; turn it until the belt is tight, tighten the two
   M4, then the jam nut against the post.
7. Bolt the idler block (with the rod, the 608s and the 15T) onto the left
   bar's front and the pitch motor mount onto its back, its front flush
   with the rail's end. Every M5 that holds a printed part on a bar gets a
   washer under its head. Rubber pads on the stop faces. Screw the pitch
   fan under its plate on the mount first (four M3 x 20 from below, their
   heads beside the fan's motor side, its air down). The pitch drive
   goes together like the roll drive, here in place (with the case off):
   the 15T on the motor's shaft, the motor through the housing's bore
   under the fan, its four M4 x 10 from outside.
8. Lay the pitch belt over both pulleys, its ends under the carriage's
   arm, and clamp each end with its clamp (teeth in the grooves): the
   rear end tight, the front clamp's two M4 loose, the clamp all forward
   in its slots. The M4 x 35 with a washer through the front clamp's
   block into the nut in the rear clamp's block: turn it until the belt
   is tight, then tighten the front clamp's M4. If the slots run out,
   move the belt's front end one tooth in its clamp.
   Turn each motor by hand through its pulley: it should turn freely and
   evenly. After re-tensioning a belt, nothing else needs setting.
9. Screw the bay onto the right bar's inner side (four M5, T-nuts in the
   bar's lower inner slot), its panel's back face 107 mm behind the
   rail's end (in the case's back wall). Lay the USB isolator into its
   cradle, its USB-B socket in the panel's opening, plug its lead in and
   tie it down (the tie under it through the cradle). Screw
   the shelf onto the right bar's top behind the rail's end (two M5,
   T-nuts in its top slot), then the board onto it (four
   M2.5), its terminals towards the pitch motor.
10. Push the wheel's USB cable through the tube (the hub's end first),
   lay it into the cable bushing through its slot and press the bushing
   into the tube's back end, lay the cable over the carrier's saddle and
   tie it (tie heads on the sides), and screw the carrier onto the rear
   bridge (three M3). Plug the roll motor's longer cables in, lead them
   forward along the motor's left side with the roll fan's lead and tie
   them to the carrier. Lay the cables into the drag chain (open its links),
   lay it on its side on the desk (the fixed run right) and screw its end
   links onto the carrier's and the bay's tabs. Push the carriage
   from end to end and roll the wheel from stop to stop: nothing may pull
   or rub.
11. From the chain's fixed end lead the cables back under the carrier
    (tie them to the anchor on the bay's floor): the wheel's cable along
    the bay's floor into its slot in the panel (tied); the roll motor's
    and the roll fan's, the PSU's (tied at its slot) and the isolator's
    lead up through the shelf's front left corner, the isolator's lead on
    along the shelf's front and right edges to the board's USB (ties
    through the shelf); the pitch motor's from its back straight to the
    terminals. Outside, lead the three cables up over the frame's rear
    rail. Wire them to the board (MOT1, MOT2, PWR, the RS485 plugs, USB).
    Plug the pitch fan into FAN1 and the roll fan's lead into FAN2, and
    press *Fan Test* in the Configurator's Debug tab.
12. Align the encoders with the centre. Mark the carriage's middle: push
    it to each stop, the middle is halfway between. In the
    Configurator's FFB Axes Setup set both axes' range to 0 to 4096,
    the spring to 100 %, and apply (do not store): each motor turns to
    2048 and holds there. The wheel should now be level and the
    carriage on its mark. If one is off by more than half a belt tooth
    (roll about 3 degrees, pitch 2.5 mm), slacken that belt, move it one
    tooth on its motor's pulley and tension it again (steps 6 and 8):
    the pulleys sit on the shafts' flats, so the belt is the only
    adjustment. Then switch off, hold the wheel level and the carriage
    on its mark, power on, and set it up in the VPforce configurator:
    axis directions, auto calibration from stop to stop, the roll range
    +-90 degrees, forces; the center (`C:`) must read near 2048 (black,
    not red). Store the settings. Fit the [control lock](lock.md) now,
    its hole drilled at this centre.
13. Screw the case hoods on. After a week, tighten the M5 that hold the
    printed blocks on the bars again (`petg_hold`).

## Wiring

### USB and power

- **USB:** the VPforce controller is one more port on the powered USB hub
  (see [Connections](../README.md#connections)), a USB-B cable into the
  isolator's socket in the case's back. It is a USB HID device
  that powers its logic from its own 24 V supply, so it takes little
  current from the hub (the isolator about 0.05 A). VPforce advises
  against cheap hubs: take a multi-TT hub (one transaction translator a
  port), or plug the controller into the PC. The wheel's Nano is the
  yoke's second port. With the isolator the order of plugging in does
  not matter: no current from the 24 V side can reach the USB cable.
- **Power:** a 24 V PSU of its own for the controller, in a printed box
  ([Power supply](psu.md); VPforce: 15 A for two axes; the controller
  also feeds the two 12 V fans, about 0.2 A together), with a cut-off
  switch (an emergency stop) on the motor power within the pilot's
  reach, on the desk or the panel, not on the case: in the PSU's cable,
  which goes into the case's back to the board's PWR terminals. The
  switch breaks the +24 V only; the ground stays connected.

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
