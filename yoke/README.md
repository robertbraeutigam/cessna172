# Yoke

[Cessna 172 home cockpit](../README.md) / `yoke/`

The Cessna control wheel, hollow, with a PTT button on
each horn, an electric trim rocker on the left one, an Arduino Nano inside
and its USB cable out through the control tube, and the force feedback
base the tube goes into: two VPforce brushless motors on timing belts,
roll +-90 degrees and 160 mm of pitch.

[![Yoke](https://robertbraeutigam.github.io/cessna172/yoke/yoke_montage.png)](https://robertbraeutigam.github.io/cessna172/yoke/yoke_montage.png)

**[Explore it in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/yoke)**:
turn and zoom it, explode it, click a part to pick it out.

The shape is the Cessna wheel's (proportions from photos, not measured): a
trapezoid hub in the middle that the control tube goes into, a bar under
it with a flat top and a bottom that sags in one curve from end to end,
and an arm ("horn") at each end, flared at its root, 34 mm wide and
leaning 25 degrees inwards (`arm_tilt`). Each arm goes on into a head at
about its width, square on its end (so its top slopes down towards the
middle) and standing out towards the pilot: a flat top pad, a 45 degree
pad between it and the pilot face for the thumb, and a thumb rest on the
head's inner side: a shelf square to the side, tilted 30 degrees so its
top faces the pilot, its top curving smoothly out of the side into the
shelf, its underside angled back into the side, so the thumb lies on it. It is 378 mm wide,
212 mm high (with the heads) and
40 mm deep, 54 mm at the heads,
with flat front and back faces and 8 mm rounded edges. The tube goes
into the [force feedback base](#force-feedback-base) (`ffb.scad`), which
turns and slides it with two VPforce motors.

`yoke.scad` holds everything. The outline is a list of points at the top
(`bar_*`, `hub_top`, `arm_end`, `arm_outer`, `arm_inner`), rounded with
`fillet` and `round`; `assert`s check that the pieces fit the bed and that the
buttons, the Nano and the cable fit inside.

## How it is built

The wheel is a 2.5 mm shell, hollow from one head to the other:

- **Pieces:** it is cut in its middle plane into a front half (towards the
  panel) and a back half (towards the pilot), and each half across the bar
  into a center piece and two horn pieces. The front half is cut further
  out (`xs_fwd`, 115 mm from the middle) than the back half (`xs_aft`,
  70 mm), so the pieces overlap like bricks: the front center piece (230 x
  157 mm) reaches over both joints of the back half and holds the back
  horn pieces, the front horn pieces sit on the back horn pieces. All six
  print outer face down, without supports (the rounded edges are printed
  in 4 steps, `edge_steps`); a back horn piece is 119 x 172 mm. The
  Nano's keeper (`yoke_nano_keeper.stl`) prints flat.
- **Screws:** 22 M3 x 12 socket head screws from the front, the side the
  pilot does not see, through bosses in the front pieces into bosses in
  the back pieces (self tapping). The bosses in the bar are above and below
  its middle, so the wires pass between them; in the arms they are on the
  outer side. A lip around the rim of the back pieces goes into the front
  pieces and lines them up.
- **Heads:** separate prints, top face down (the 45 degree pad prints
  without supports), 36 mm wide and 44 mm high (`head`, `head_chamfer`). They stand out 14 mm
  towards the pilot (`head_bulge`), which the flat shells could not. A spigot under each goes into the arm's
  open end, one M3 x 10 through the front of the arm holds it.
- **Thumb rests:** separate prints, back face down (no supports), only on
  the head's flat inner side, nothing below it. Profile: a concave 9 mm
  round from the side into a shelf at 90 degrees, 16 mm out of the side,
  a rounded tip and the underside straight back into the side (`thumb`,
  `thumb_round`); it runs 26 mm along a line tilted 30 degrees, pilot end
  lower (`thumb_angle`, `thumb_pos`). Two M3 x 8 socket head screws in
  counterbores in the underside go into pads inside the head wall (glue as
  well if you like).
- **Control tube:** a 25 x 2 mm round tube (about the real 1",
  `tube_od`; steel, E235: aluminium would bend when the pilot leans on
  the wheel, see [Strength](#strength)), 110 mm above the bar's bottom (`z_shaft`). Its end stands on
  the hub's front; a printed collar holds it, bolted onto the hub's front
  with 4 M4 (nuts inside, on a thickened wall), and holds the tube with
  four M4 x 6 screws, two pairs at right angles, each in a thread tapped
  in the tube's near wall, its end just short of the bore (heads sunk in
  the collar). Nothing crosses the bore, so the plug passes through the
  tube and the cable never rubs on a bolt. The hub front has a 21 mm hole
  inside the tube for the cable.

## Inside

- **Buttons:** a 12 mm momentary push button with a red cap on the top
  pad of each head; on the left head's 45 degree pad, under the thumb, a
  momentary (ON)-OFF-(ON) mini rocker for the electric trim, as on the
  real wheel (the right pad is blank, room for one more button). Their nuts are inside the heads; the wires run down the inner
  side of the arms and along the bar into the hub.
- **Nano:** an Arduino Nano running MobiFlight stands in its holder on
  the back center piece's inside, under the tube's hole, its USB jack up
  (the shared holder of [`lib/nano.inc.scad`](../lib/nano.inc.scad), on a
  0.3 mm pad so the wall is thick enough for its screw): it drops in from
  the front between walls with a ledge under each long edge, two stops
  beside the plug at the top and one at the bottom; a printed keeper
  across the bottom end, one screw, clamps it. So plugging the cable in or
  pulling it out does not move it. Inputs, all to
  GND (active low, the Nano's internal pull-ups): D2 left PTT, D3 trim
  nose down, D4 trim nose up, D5 right PTT. The other pins are free (an
  analog one, e.g. A0, could take a map light dimmer pot). So the yoke is
  tested on its own with nothing but its USB cable.
- **Cable:** the USB cable comes out of the tube and bends down into the
  plug, whose end is just under the tube's hole. It runs through the
  tube to the powered USB hub (see
  [Connections](../README.md#connections)); the plug fits through the
  tube (21 mm inside). In the force feedback base it leaves the tube's
  end on the axis through a bushing and moves in a drag chain (see
  [Electronics and cables](#electronics-and-cables)).
- **USB:** one port on the powered USB hub; the Nano and the buttons take
  about 50 mA.

| File | Parts |
|------|-------|
| `yoke.scad` | `center_fwd`, `center_aft`, `horn_fwd_left/right`, `horn_aft_left/right` (shells), `head_left/right`, `thumb_left/right`, `collar` |

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | steel round tube, 25 x 2 mm (E235), 415 mm | control tube (`ffb.scad`'s `tube_len`) |
| 2 | 12 mm momentary push button | PTT, left and right |
| 1 | momentary (ON)-OFF-(ON) mini rocker, 13 x 19 mm cut-out | electric trim |
| 1 | Arduino Nano (ATmega328P, 5 V, mini USB) | MobiFlight board of the yoke |
| 1 | mini USB cable, high-flex (fine stranded, soft TPE or silicone jacket, at most 4 mm), long enough through the tube and the base's drag chain to the powered USB hub | to the PC; it bends in the drag chain |
| 22 | M3 x 12 socket head screw | shell pieces |
| 2 | M3 x 10 screw | heads |
| 4 | M3 x 8 socket head screw | thumb rests |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper |
| 4 | M4 x 20 socket head screw, nut, washer | collar onto the hub |
| 4 | M4 x 6 socket head screw | the collar onto the tube (threads tapped in its wall) |

**MEASURE:** the tube (`tube_od`, `tube_wall`), the buttons (`ptt_*`:
hole, body length, nut size; the head's 2.5 mm top must be within their
panel range), the rocker (`trim_*`: cut-out and body depth), the USB
plug and cable (`usb_plug`, `cable_d`, in
[`lib/usb.inc.scad`](../lib/usb.inc.scad); the plug must fit the holder's
plug zone); the Nano's and its holder's values are in
[`lib/nano.inc.scad`](../lib/nano.inc.scad) (`nano_*`).

## Assembly

1. Put the buttons and the rocker into the heads (nuts inside) and solder
   a long wire to each contact; GND is one wire chained over the left
   head's contacts and one from the right head.
2. Flash the Nano with MobiFlight (step 7), so it can be tested on the bench.
3. Bolt the collar onto the front center piece (nuts inside), push the
   tube into the collar up to the hub, drill it through the collar's side
   holes (3.3 mm, straight through both walls), tap the holes M4 and
   screw the four M4 x 6 in (their ends stay just short of the bore).
   Deburr the tube's back end inside. Push the USB cable through the
   tube.
4. Lay the back pieces face down side by side. Push the head wires down
   the arms and along the bar, solder them to D2..D5 and GND of the Nano,
   drop it into its holder, screw the keeper on over its bottom end (one
   screw, snug), plug the cable in.
5. Put the front pieces on, the lips into them, and screw them on from the
   front: the center piece first, then the horn pieces.
6. Screw the thumb rests onto the heads. Put the
   heads on (spigots into the arms, wires pulled through) and screw them
   on.
7. In the MobiFlight Connector (the Nano flashed and named *Yoke*), D2
   and D5 are buttons for the PTT, D3 and D4 for the trim.

## Force feedback base

[![Force feedback base](https://robertbraeutigam.github.io/cessna172/yoke/ffb_montage.png)](https://robertbraeutigam.github.io/cessna172/yoke/ffb_montage.png)

**[Explore it in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/ffb)**:
turn and zoom it, explode it, click a part to pick it out.

`ffb.scad`: the base the control tube goes into. It turns the tube for
roll (+-90 degrees) and slides it for pitch (160 mm), each with a
[VPforce](https://docs.vpforce.eu/products/diy-kits/) 57BLF03 brushless
motor on the VPforce controller, through HTD 5M timing belts, 15 mm wide.
It stands on the desk behind the frame's front rail, 243 x 412 mm and
130 mm high (it stays under the instruments, which the frame checks), on
two 2040 bars of the frame's desk part (see
[Cockpit frame](../frame/README.md)).

### How it works

- **Roll:** the roll motor rides on the carriage, right of the tube. A
  bought 14T pulley on its shaft drives a printed 60T pulley on the tube
  (4.3:1) over a closed 345 mm belt (69 teeth). The 60T pulley is held on
  the tube by two M5 x 8 screws from opposite sides, each in a thread
  tapped in the tube's near wall, its end just short of the bore, so
  nothing crosses the bore (the wheel's USB cable runs through it).
  Printed spacers sit on the tube between its hub and the bearings' inner
  rings. So the screws also hold the tube along its axis: pitch forces go
  from the tube through the bearings into the carriage.
- **Pitch:** the pitch motor is fixed at the back of the left bar. Its
  15T pulley drives an open belt over a 15T idler at the front (on two
  608 bearings, an 8 mm steel rod). The two belt ends are clamped onto
  the carriage's arm by two printed clamps, their grooves on the belt's
  teeth. This is direct drive: one motor turn is 75 mm of travel.
- **Platform:** a printed carriage on four MGN12C blocks on two 300 mm
  MGN12 rails. The rails are screwed onto the 2040 bars (M3 T-nuts). The
  carriage holds the tube in two 6805-2RS bearings (25 x 37 x 7, the
  tube's own size) in its two bridges, 109 mm apart. Under the beams the
  bridges go down to 25 mm over the desk (`z_web`), and two side walls
  (keels) inside the blocks join them, so the bearings' load reaches the
  blocks through a deep section (see [Strength](#strength)). It also holds the
  roll motor on a printed mount, its holes slotted to tension the belt.
- **Stops:** the rails are exactly as long as the travel plus the
  carriage. The idler block and the pitch motor mount on the left bar,
  and two stop blocks on the right bar, are the end stops in front of
  and behind them, with 3 mm rubber pads. Roll stops at +-95 degrees: an
  M5 screw in the 60T's front flange runs against two lugs on the front
  bridge. VPforce's software limits roll to +-90 degrees, so the
  mechanical stops are only for a crash or power off.
- **Case:** two printed hoods, front and back, open at the bottom. They
  are screwed together at the seam (M3) and onto the bars' top slots
  with tabs (M5). The tube comes out of a hole in the front. Everything
  electric is inside, and three cables go in at the back (see
  [Electronics and cables](#electronics-and-cables)).
- **Cooling:** two 60 mm 12 V fans on the controller's FAN1 and FAN2
  outputs (JST XH, 2 pin), both in the back hood. One hangs under its
  top over the pitch motor and blows down onto it. The other is on the
  back wall's inside behind the roll motor and blows forward along it
  (the motor's back end stays 37 mm from it with the tube all in, room
  for its plugs). The
  air comes in through grilles in the top and the back wall and leaves
  through slots in the bay's panel and in the front hood's sides. VPforce's Rhino base switches its two fans on at 50 °C
  motor temperature by itself (the Configurator's Debug tab has a *Fan
  Test*). VPforce does not say whether the DIY board does the same, or
  how much current its fan outputs give: take fans of about 0.1 A
  (`fan_i`).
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
  The shelf hangs on the riser (two M3) and on a tab screwed (M3) into
  the pitch motor plate's front.
- **Bay:** a printed part (`bay`) between the bars at the back, screwed
  onto the left bar's inner side (two M5 into T-nuts in its lower slot).
  Its panel is the case's back wall there (the back hood has a cut-out
  open at the bottom over it, so the hood lifts off without touching it);
  in it the kit's USB-B socket (in a cradle, a cable tie round it) and
  two slots open at the bottom for the PSU's and the wheel's cables, each
  tied to an anchor on the floor inside (strain relief). In front of the
  pitch motor a riser (a channel open at the back, which the motor
  closes) takes the cables from the floor up to the shelf.
- **Moving cables:** the roll motor's power and data cables (two 2 wire
  cables) and the wheel's USB cable move with the carriage. They run in a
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
  saddle (two ties round it, the upper one under the pitch motor's
  bottom: put their heads on the sides, the saddle is 3.5 mm in front of
  the motor with the tube all in). The roll motor's cables come out of its
  back, bend down and are tied to the plate (three ties). Its underside
  is 2 mm over the desk under the chain's moving end and slopes up at 45
  degrees to the right, over the chain's fixed run and the fixed cables.
  The carrier stays within the 19 mm between the carriage (all in) and
  the pitch motor (`cable_gap` from the rear stops).
- **Chain end:** a printed mount (`chain_end`) on the right bar's inner
  side (two M5 into T-nuts in its lower slot), in front of the rear stop
  block, holds the chain's fixed end; a tongue back under the carrier
  has a tie anchor for the fixed cables.
- **Fixed cables:** from the chain's fixed end the roll motor's cables and
  the wheel's USB cable run back under the carrier, then across under the
  pitch motor: the roll motor's to the riser and up it with the PSU's
  and the USB-B socket's (from the panel, along the bay's floor), the
  wheel's USB cable to its slot in the panel. The ties up the riser's
  front lie in grooves (the carriage comes within 3 mm of it): their
  heads inside the riser. The pitch motor's cables go over its top, held
  by a long tie round the motor near its back end (so no loop hangs off
  its end into the roll motor's way), to the shelf.
- **Fans' leads:** they hang on four tie anchors under the back hood's
  top (`fan_ties`): the roll fan's lead up its back wall, behind the
  roll motor (clear of it and its plugs with the tube all in), right of
  the pitch motor's back end and in front of the pitch fan to the board;
  the pitch fan's joins it in front of its fan. The checks keep the
  anchors clear of the roll motor, the fans and the board.
- **Outside:** the three cables leave the back wall at the floor; the
  frame's rear rail is 20 mm behind it, so they go up over the rail.
- **Cable lengths** (echoed, `cable_lengths`): the kit's motor cables
  (power 25 cm, data 20 cm) reach the pitch motor; the roll motor's must
  be made longer, about 75 cm each (71 cm along their way: JST VH 2 pin
  for power, PH 2 pin for data, crimped onto new wire; power 0.75 mm² or
  thicker and fine stranded, silicone insulated, the data pair twisted:
  they bend in the chain). The kit's USB-B cable (30 cm) reaches the
  board. The fans' leads must reach about 20 cm (roll fan) and 7 cm
  (pitch fan, along their ways); **unplug the fans from the board before
  lifting the back hood**.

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
| belt centres (345 mm belt) | 70.5 mm |
| wrap on the 14T | 117 degrees, 4.6 teeth in mesh |
| belt peak | 1.98 N·m / 11.14 mm + 100 N pretension = 278 N (an HTD 5M 15 mm belt: about 400 N working, MEASURE) |

The small pulley's teeth in mesh are the weak point of one belt stage
(belt makers rate a pulley fully from 6 teeth in mesh; the build checks at
least 4.5, `tim_min`). A 12T would give 5:1 and 8.9 N·m, but only 3.9
teeth in mesh. 5:1 with more teeth (14T to 70T) does not fit: the 70T
would come within 7 mm of the desk. If the belt still skips, a 16T (3.75:1,
6.7 N·m, 5.3 teeth, the same belt; it passes the checks) still beats the
6 N·m target.

**Pitch**, direct from a 15T (pitch radius 11.94 mm):

| | |
|-|-|
| peak at the wheel | 0.9 x 1.98 / 0.01194 = **149 N** |
| holding 50 N | 10.0 A |
| motor turns over 160 mm | 2.1 |
| belt peak | 149 N + 100 N pretension = 249 N |
| open belt | 756 mm (1 m roll) |

Pretension at least half the peak pull (checked), so the slack strand
never goes slack.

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

| | load | rating | |
|-|------|--------|-|
| tube, 25 x 2 steel, 300 N at 323 mm from the front bearing | 126 MPa | E235: 235 MPa | safety factor 1.9, 1.7 mm deflection at the wheel |
| front bearing (6805) | 1189 N | static 3250 N | |
| front blocks pressed / rear blocks lifted (each) | 669 N / 519 N | static 3920 N | |
| 2040 bar on edge, 450 mm | 0.3 mm deflection | | |
| carriage bridge where its web ends (669 N, 15 mm out, 41 mm deep) | 2.2 MPa | printed: 15 MPa allowed | keels and beams not counted |
| roll stop lug | 526 N | | M5 screw against a 10 mm lug |
| the 60T's two M5 screws (20 N·m on the tube) | 800 N each | in shear, in a thread in the tube's 2 mm wall | |
| pitch stops (300 N) | rubber pads | M5 into the bars' slots | |

A 25 x 2 aluminium tube (6060 T66, about 150 MPa) would have a safety
factor under 1.2 and bend three times as far, so the tube is steel.
Printed parts: PETG, 4 walls, 40 % infill (the carriage, the 60T and
the motor mounts). Not ASA or ABS: they give off styrene and many fine
particles while printing (not for a room without ventilation, unless the
printer is enclosed and filtered or vented outside) and warp on an open
printer.

PETG softens from about 75-80 °C (the fans start at 50 °C, see
*Cooling*). The motor mounts touch the motors'
flanges, and the roll motor's mount takes the belt's pretension all the
time, so a hot motor could let it creep and the belt go slack. Hold
50 N of pitch for 5-10 minutes and feel the motors: up to about
50-60 °C on the case, PETG is fine. Hotter, put a cork or rubber pad
between motor and mount, or make the two mount plates of aluminium.

### USB and power

- **USB:** the VPforce controller is one more port on the powered USB hub
  (see [Connections](../README.md#connections)), a USB-B cable into the
  socket in the case's back. It is a USB HID device
  that powers its logic from its own 24 V supply, so it takes little
  current from the hub. The wheel's Nano is the yoke's second port.
- **Power:** a 24 V PSU for the controller (VPforce: 15 A for two axes;
  the controller also feeds the two 12 V fans, about 0.2 A together),
  on its own fused branch of the
  [cockpit's 24 V supply](../README.md#power-later), with a cut-off switch
  (an emergency stop) on the motor power within the pilot's reach, on the
  desk or the panel, not on the case: in the PSU's cable, which goes into
  the case's back to the board's PWR terminals.

### Parts

| File | Parts |
|------|-------|
| `ffb.scad` | `carriage`, `roll_pulley` (60T), `spacer_front`, `spacer_back`, `roll_motor_mount`, `pitch_motor_mount`, `idler_block`, `stop` (2x), `clamp` (2x), `case_front`, `case_back`, `carrier`, `bay`, `shelf` |

All print without supports in the orientations of their STLs. The
carriage is 226 x 134 mm, the case hoods 243 x 206 mm. The carriage
prints standing on its front bridge, 134 mm high; the keels and beams
carry the rear bridge, which spans between them (a 128 mm bridge,
under the bearing housing).

### Hardware

| Qty | Part | Use |
|-----|------|-----|
| 2 | VPforce 57BLF03 motor, with the VPforce controller (DIY kit) | roll and pitch, [docs.vpforce.eu](https://docs.vpforce.eu/products/diy-kits/) |
| 1 | 24 V PSU, 15 A (360 W) | the controller |
| 1 | emergency stop switch, rated for the motor current | motor power |
| 2 | 60 mm fan, 12 V, about 0.1 A, 15 mm thick, JST XH 2 pin plug | cooling, on the controller's FAN1 and FAN2 |
| 8 | M3 x 25 screw, nut | fans into the back hood |
| 2 | MGN12 rail, 300 mm, with 2 MGN12C blocks each | the carriage's rails |
| 2 | 2040 extrusion, 450 mm (frame's cut list) | the yoke bars |
| 1 | steel round tube 25 x 2 mm, E235, 415 mm | control tube |
| 2 | 6805-2RS bearing, 25 x 37 x 7 | the tube in the carriage |
| 2 | 608-2RS bearing, 8 x 22 x 7 | idler |
| 1 | 8 mm steel rod, 65 mm, and an 8 mm shaft collar | idler axle |
| 1 | HTD 5M pulley, 14T, 15 mm belt, 8 mm bore | roll motor |
| 2 | HTD 5M pulley, 15T, 15 mm belt, 8 mm bore | pitch motor, idler |
| 1 | HTD 5M closed belt, 345 mm (69 T), 15 mm | roll |
| 1 | HTD 5M open belt, 15 mm, 1 m | pitch (782 mm) |
| 2 | M5 x 8 socket head screw | the 60T onto the tube (threads tapped in its wall) |
| 1 | M5 x 16 screw | roll stop pin |
| 24 | M3 x 8 socket head screw | blocks onto the carriage (16), spares |
| 24 | M3 x 10 screw, M3 T-nut (6 mm slot) | rails onto the bars |
| 10 | M4 x 25 screw, nut | motor mounts, clamps |
| 8 | M4 x 10 screw | motor flanges |
| ~20 | M5 x 10 button head screw, M5 T-nut | idler block, pitch motor mount, stops, case tabs |
| 4 | 2020 corner bracket | the yoke bars onto the rails (frame) |
| 1 | plastic drag chain, 7 x 7 mm inside, R28, openable links, 19 links and two end links (M3 holes) | the moving cables |
| 4 | M5 x 12 screw, M5 T-nut | the bay onto the left bar, the chain end onto the right bar |
| 8 | M3 x 10 screw | carrier (3, self tapping into the bridge), shelf (3), spare |
| 4 | M2.5 x 8 screw | the board onto the shelf (self tapping into the standoffs) |
| 4 | M3 x 8 screw, nut | the chain's end links |
| ~16 | cable tie, 3.6 mm | strain relief, carrier, riser, chain end, fans' leads |
| 1 | cable tie, 4.8 x 300 mm | the pitch motor's cables round the motor |
| 4 | JST VH 2 pin and PH 2 pin housings and crimps, 75 cm fine stranded silicone wire each (power 0.75 mm² or more) | the roll motor's longer power and data cables |
| - | 3 mm rubber pad | stop faces |

**MEASURE:** the motor (`mot_*`: flange holes, centring boss, shaft,
length; its continuous current and winding resistance, for the holding
currents), the pulleys (`pul_*`: flange-to-flange width, flange diameter,
hub), the belt's allowable tension (`belt_ta`, the supplier's table), the
rails and blocks (`rail`, `blk`, `blk_holes`, the load rating `blk_c0`),
the bearings (`brg`, `brg_c0`), the tube (`tube_od`, `tube_wall`,
`tube_yield`), the fans (`fan`, `fan_holes`, `fan_i`; a 25 mm thick fan
needs longer screws, `fan_screw`, and must pass the fan checks), the
board (`board`, `board_hole_pitch`, `board_plug_h`, `board_plug_wire`: no published drawing), the
drag chain (`chain_in`, `chain_out`, `chain_r`, `chain_pitch`,
`chain_end_l`, `chain_end_holes`; with R18 instead of R28 the build
fails: the USB cable would bend too tightly), the roll motor's wires
(`mot_wire_d`), the kit's USB-B socket (`usbb`), the PSU's cable
(`psu_d`), the room for a motor's plugs behind it (`mot_plug`).

### Assembly

1. Bolt the two 2040 bars into the frame's desk part, between the front
   and the rear rail (two corner brackets on each end, 85 mm either side
   of the column: `ffb_bar_dx` in the frame).
2. Screw the rails onto the bars' top slots (M3 T-nuts), from the stop
   position (`rails` in the echo) back; set them parallel with a straight
   edge between the blocks, and tighten them with the carriage pushed
   from end to end.
3. Press the bearings into the carriage's bridges and screw the carriage
   onto the four blocks (M3).
4. Push the tube through the front bearing, the front spacer, the 60T
   pulley (stop pin in its flange), the back spacer and the back bearing.
   Push it in until its end is flush with the back bearing's back (`tube_end`), drill
   it through the 60T's screw holes (4.2 mm, straight through both
   walls), tap both holes M5 through the hub's holes and screw the two
   M5 x 8 in (their ends stay just short of the bore). Blow the chips out
   of the tube and deburr its back end inside. Set the wheel on the
   tube level first, so the stop pin hangs at the bottom.
5. Screw the roll motor onto its mount with the 14T, put the belt on,
   tension it in the slots and bolt the mount onto the right beam.
6. Bolt the idler block (with the rod, the 608s and the 15T) onto the left
   bar's front and the pitch motor mount (with the motor and its 15T) onto
   its back; the stop blocks onto the right bar. Rubber pads on the stop
   faces.
7. Lay the pitch belt over both pulleys, its ends under the carriage's
   arm, and clamp each end with a clamp (teeth in the grooves). Tension it
   with the motor's slots.
8. Screw the bay onto the left bar (two M5, T-nuts in the bar's lower
   inner slot), the kit's USB-B socket into its cradle (a cable tie), and
   the board onto the shelf (four M2.5); screw the shelf onto the riser and
   the pitch motor plate (three M3). Screw the chain end onto the right
   bar (two M5, T-nuts in its lower inner slot) in front of the rear stop
   block.
9. Push the wheel's USB cable through the tube (the hub's end first),
   lay it into the cable bushing through its slot and press the bushing
   into the tube's back end, lay the cable over the carrier's saddle and
   tie it (tie heads on the sides), and screw the carrier onto the rear
   bridge (three M3). Plug the roll motor's longer cables in and tie them
   to the carrier. Lay the cables into the drag chain (open its links),
   lay it on its side on the desk (the fixed run right) and screw its end
   links onto the carrier's and the chain end's tabs. Push the carriage
   from end to end and roll the wheel from stop to stop: nothing may pull
   or rub.
10. From the chain's fixed end lead the cables back under the carrier
    (tie them to the chain end's anchor) and across under the pitch
    motor: the wheel's cable into its slot in the panel (tied); the roll
    motor's, the PSU's (tied at its slot) and the USB-B socket's along
    the floor and up the riser to the board (the riser's ties in their
    grooves, heads inside); the pitch motor's over its top, a long tie
    round the motor near its back end. Outside, lead the three cables up
    over the frame's rear rail. Wire them to
    the board (MOT1, MOT2, PWR, the RS485 plugs, USB). Centre the wheel,
    power on, set it up in the VPforce configurator (axis directions,
    the roll range +-90 degrees, forces).
11. Screw the fans into the back hood (M3 x 25 from outside, nuts inside;
    the pitch fan's air down, the roll fan's forward) and tie their leads
    to the anchors under its top, plug them into FAN1 and FAN2, and press
    *Fan Test* in the Configurator's Debug tab.
12. Screw the case hoods on. To lift the back hood off again, unplug the
    fans first.
