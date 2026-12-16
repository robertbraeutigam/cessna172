[Cockpit](../README.md) › Rudder pedals

# Rudder pedals

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedals/pedals"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedals/pedals_hero_dark.png"><img alt="Rudder pedals: click to explore them in 3D" src="https://robertbraeutigam.github.io/cessna172/pedals/pedals_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=pedals/pedals)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#pedals) · [Source](pedals.scad) · [Firmware](pedals.ino)

The 172's pilot rudder pedals on the floor under the desk. Each pedal
slides straight forward and back on two 10 mm rods, and a rocker links
them, so one pedal forward pulls the other back; a preloaded bungee
centres them, so they only move past a breakout force. The pads have the
airplane's shape and toe brakes: press the top with the toes and the pad
pitches forward onto its own spring loaded master cylinder with a slide
pot inside; the press stays under the breakout, so it does not move the
rudder. An ESP32 sends rudder and both
brakes to X-Plane as a Bluetooth game controller.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | ESP32 DevKit, own (Bluetooth game controller, not MobiFlight) | 1 port, power only, about 0.15 A | none |

## How it works

The pilot's pedals of the 172. As in the airplane, the pedals move fore
and aft and keep their angle: push one forward and the other comes back
by the same amount (the rudder). The pad is the airplane's, measured
off photos of a real one: 120 mm wide with straight sides, 4 x 3
pockets sunk in a raised lattice on its upper face, and at its bottom a
ledge bent 127 degrees out of the face toward the pilot, 51 mm deep and
nearly level, three grooves across its front. Side plates (the cheeks)
close it, as on the airplane: a rim along the face and standing 7 mm
over the ledge, reaching 11 mm on past its front edge (which they hide
from the side), a foot down from there, and a web standing
out of the rim behind and under it, round the hinge, with a notch at
the face's back edge. Their back runs straight from the notch down to
their bottom just behind the hinge, and the bottom on to the foot
(`pad_*`, `ledge_*`, `cheek_top`, `notch`, MEASURE). The airplane's lug
round the brake's eye is left off: here the horn alone carries the
brake, so the lug would be plastic for nothing. The pad turns on a
bolt near the side plates' bottom, 7 mm over it and well behind the
face, where the airplane's has its pin. Pushing on the ledge with
the ball of the foot only moves the rudder; pressing the top with the
toes pitches the pad forward and brakes that side only (differential
braking for steering on the ground).

- **Base**: a ladder of 2020 extrusion on the floor, 340 x 672 mm, as
  narrow as the pads and the rod supports allow: two rails along it, and
  between them the heel bar, the rear and front slide bars, the rocker
  bar and the bungee's bar, with rubber pads under the rails. A
  12 mm plywood heel board takes the heels. It stands on six printed
  risers on the rails, 36 mm high, and reaches forward over the rear rod
  supports and 20 mm over the carriages' back ends at their stop (their
  post's tower and rod end's boss slope down there): with a pedal fully
  forward the heel comes up to the rear bar, where the supports stand. The heel then sits about 78 mm under the ledge.
- **Slides**: each pedal's carriage runs on two 10 mm steel rods, 76 mm
  apart, on four LM10UU linear bearings pressed into its bores. The rods
  sit in bought SK10 supports bolted onto the two slide bars, 250 mm
  apart (`y_front`). The pedals are 150 mm apart, centre to centre, as
  close as the airplane's: 30 mm between the pads (`pedal_dx`), and travel
  60 mm forward and back (`travel`). At full travel the
  carriage's end comes against a 3 mm rubber washer on the rod at a
  support: the stop. A stomp goes into the base, not through the rods
  and the rocker. The build checks the bearings for a 300 N stomp on the
  pad (`design_load`: 336 N each, against the LM10UU's 549 N static
  rating).
- **Pedal**: a 2020 post, 64 mm, stands in a socket in the carriage's
  tower (an M5 up from below into its tapped end) and carries the
  printed hinge bracket (an M5 down into the other end). The bracket's
  two ears carry the pad's hinge: an M5 bolt through the pad's cheeks,
  the ears and the pad's horn, 130 mm over the floor. The ears reach out
  to the cheeks (0.5 mm each side, `ear_play`), so they hold the pad
  sideways; the cylinder's eyes take no side load. The pads lean
  30 degrees forward at rest (`lean0`), the ledge nearly level. The build
  checks the post's sockets (12 MPa each) and the pad's plate at its stop
  and at the notch (under 2 MPa,
  the side plates stiffen it) for
  the stomp, against 15 MPa allowed for printed PETG.
- **Linking the pedals**: an M5 rod end on a boss on each carriage
  (outboard; a spare boss inboard makes the carriage symmetric, so both
  pedals use the same print) and an M5 threaded rod forward to a second rod end on the
  rocker. The rocker is a 244 mm 2020 turning flat on a vertical M8 bolt
  (two 608 in its printed hub) on a post on the rocker bar, 60 mm ahead
  of the front slide bar: the pedals are too close for a rocker between
  them, and ahead of the cylinders it clears them at every travel. The
  left pedal forward pushes the rocker's left end forward, so its right
  end comes back and pulls the right pedal back. The threaded rods' rod
  ends, with their lock nuts, set both pedals level. With one pedal at
  its stop the other is 58 mm back, short of its own stop.
- **Centring (the rudder's feel)**: a bungee, as the airplane's nosewheel
  steering bungees. A printed tube, 197 mm, lies across the base's front
  on the bungee's bar, centred (two M5 through its foot). In each half a
  compression spring, between an end cap and a washer, presses the
  washer inward onto two M3 stop screws either side of the middle. Between
  the two washers rides the head of an M8 bolt, its shank up through a
  slot in the tube's top into a fork on a printed lever that reaches
  60 mm forward from the rocker's middle (`bungee_r`, two M5 into its
  front slot). Turning the rocker moves the bolt across: it pushes one
  washer out, the other stays on its stops, so one spring is compressed
  either way and the pedals have no play in the middle (the shank slides
  along the fork's slot as the lever turns). The springs' preload is the
  breakout: the pedals do not move until a foot pushes about 44 N
  (`breakout_N`), and take about 107 N at full travel (`rudder_force_N`).
  The build keeps the breakout between 30 and 70 N.
- **Toe press against the rudder**: the slides take whatever the foot
  pushes forward, a toe press too: square onto the face, the pad leaning
  30 to 46 degrees, most of it is forward. In the airplane the rudder is
  heavy and the brake short, so it does not move the rudder much. Here the
  brake is light (about 40 N fully pressed), so its forward part stays
  under the breakout: 28 N at most (`toe_push_N`). The build checks that
  it stays under 80 % of the breakout over the whole brake travel.
- **Toe brakes**: each pad turns 16 degrees on its hinge (`brake`). Its
  horn, two plates under the pad, reaches 51 mm forward of the hinge to
  the master cylinder's top eye, so pitching the pad forward pushes the
  eye down and the cylinder's rod in 14.4 mm. The cylinder stands in
  front of the carriage, its bottom eye in a clevis there, so it moves
  with the pedal and the rudder does not brake. It is a printed tube,
  24 mm round. A light compression spring under a piston in it is the
  brake's feel: from about 18 N at the toes to about 40 N fully pressed
  (`brake_force_N`). Its preload also holds the pad back, the piston
  against the cylinder's cap. Fully pressed, the pad's back lies on the ears' tops, on a strip
  of rubber, so the bracket takes a stomp, not the cylinder.
- **Ledge**: the hinge is low and behind the plate, so the ledge reaches
  far toward the pilot of it, nearly level. A push square onto the ledge's top
  turns the pad back, against the cylinder's cap, and so does one
  tilted up the ledge by the sole's friction (0.5) when pushing forward
  (`ledge_force_N` is negative: no such push brakes).
- **Sensors**: in a box on the front of each cylinder (where the real
  one has its reservoir) a slide pot, the 75 mm one with 60 mm travel
  that the throttle quadrant's carb heat and the primer use. Its lever
  reaches through a slot in the tube into a notch in the piston, so the
  pot reads the brake: 24 % of its travel from released to fully pressed
  (about 245 of its 1023 steps), at the top of its travel. The box ends
  flush with the tube's top and hangs past the bottom eye, in front of
  the clevis. The rudder
  is read on the rocker: a gear sector under its hub turns a 10k rotary
  pot on the post through a 20 tooth pinion, 2.4:1. The rocker's
  33 degrees each way become 78 degrees of the pot's 270.
- **Board**: an ESP32 DevKit (the one the throttle quadrant had) in a
  printed box on the right rail reads the three pots and is a Bluetooth
  (BLE) game controller ([`pedals.ino`](pedals.ino)): rudder, left brake
  and right brake as three axes, 0..32767 each. Its USB cable only
  powers it, so no data cable runs from the floor to the PC.

**Why not MobiFlight**: MobiFlight's analog inputs could write X-Plane's datarefs
(`sim/cockpit2/controls/left_brake_ratio` and `right_brake_ratio`
directly; the rudder only by taking it over from X-Plane's own axes with
`sim/operation/override/override_joystick_heading` and writing
`sim/joystick/yoke_heading_ratio`). But it sends a value only after it
changed by its *sensitivity* step, through the MobiFlight Connector,
which must be running. As a game controller the pedals are an X-Plane
axis like any other: X-Plane's own calibration, null zone and response
curve, its nosewheel steering and brakes, no override that stays on when
the Connector is closed, and they also work in another simulator. A
Nano cannot be a game controller; the ESP32 is one over Bluetooth
(the classic ESP32 has no USB of its own, only a serial chip).

The [frame](../frame/README.md) places them (`pedals_*` in
`frame/frame.inc.scad` repeats their size): on the floor, centred on the
yoke column, the pads' hinges 430 mm behind the sheet's front (`pedals_y`,
MEASURE: where the feet reach with the chair lowered). The build checks
that the base stays under the desk and that the pads stay well under
the knees. The base stands free: brace its front against the wall or a
desk leg (a 2020 offcut or a wooden block), or it creeps away when the
brakes are pressed.

The build also checks the following:

- The carriage holds its bearings and the post's socket clears them; the
  hinge bracket clears the carriage's tower.
- The cylinder, its pot's box and its clevis pass between the front
  supports and over the front bar at the stop.
- A push on the ledge does not brake: square onto it, or tilted by the
  sole's friction (or only above 150 N).
- The brake stays in the slide pot's travel with at least 200 steps,
  the pot's box clears the clevis and the front bar, the brake spring fits the bore,
  has preload and does not go solid, the cylinder's eyes clear its cap
  and bore, the pot's box ends inside the tube's length, and the pot's
  lever reaches the piston's notch.
- The pad's horn clears the cylinder's top fully pressed, the bracket's
  plate clears the horn and the pad at rest and pressed, the ears clear
  the block under the ledge, and the pad does not lie on the ears at
  rest.
- The horn stands on the pad's bottom, the ledge's front clears the side
  plates' feet, and the hinge bolt has wall enough under and behind it.
- The ears, the ribs, the horn and the cheeks clear each other, the
  ears guide the cheeks with little play, the
  cheeks clear the carriage fully pressed, the pads clear the rails and
  each other.
- The rod end's boss stays on the carriage, clear of the tower, and the
  two carriages' spare inboard bosses clear each other. The
  rocker clears the front supports, the rails and both cylinders at every
  travel; the links and their rod ends clear the cylinders. The inner rod
  supports of the two pedals clear each other.
- A toe press stays under the bungee's breakout. The bungee's springs do
  not go solid and fit the tube with their washers, the stop screws hold
  the washers and let the bolt's head pass; the tube fits between the
  rails, passes under the rocker's ends, and its foot's screws clear it;
  its lever and the M8 hold the full rudder force.
- The rudder uses between 25 and 45 % of the rotary pot's turn each way,
  and the pot clears the floor, the front bar and the rocker bar.
- The heel board clears the rear rod supports and the carriages at their
  stop, the carriages' sloped backs leave the post's socket its wall, its risers clear the bars' joints, and a small foot (185 mm heel
  to ball, `heel_ball`) keeps its heel on the board with its pedal fully
  forward.
- The ESP32's box clears the right pedal's rod supports, and the pad
  and the carriage fit the printer.

## Print

| File | Parts |
|------|-------|
| `pedals.scad` | 2 pads, 2 carriages (`carriage`, one STL: it is symmetric), 2 hinge brackets, 2 cylinders (tube with the pot's box), cylinder covers, caps, pistons and top eyes, rocker post (with the rotary pot's bracket), rocker hub (with the gear sector), pinion, bungee lever, tube and 2 caps, the board's box and lid, 6 heel board risers |

Print in PETG. The pads stand on their bottoms (the side plates, the
solid block under the ledge and the horn on the bed, the face leaning
37 degrees), with 5 walls and 30 % infill. The carriages stand on their back ends (as `carriage` lies: the bearing bores upright and round, the clevis
up), the brackets on their skirts (45 degrees out to the plate). The
cylinders stand on their top end (the bore round), the posts on their
feet, the rocker hub on its sector, the bungee's tube standing on an end
(its foot a fin along it), its caps on their end walls and its lever on
its plate, the heel board's risers on their bottoms. Print the pads black, the carriages
and brackets grey, the cylinders light grey.

The parts the stomp and the springs load print stronger than the
slicer's 2 walls and 15 %: the carriages with 5 walls and 40 % infill
(the post's socket, the bearing bores), the brackets with 5 walls and
50 % (their ears and skirt are loaded across the layers), the bungee's
lever with 5 walls and 60 % (its arm is checked as solid and bends
across the layers), the rocker's post and hub with 4 walls and 40 %,
the bungee's tube with 4 walls and 30 %, and the cylinders, their caps,
the top eyes and the bungee's caps with 4 walls (solid round their self
tapping screws). The slicer project has these settings.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 2 | 2020 extrusion, 672 mm | rails |
| 5 | 2020 extrusion, 300 mm | heel bar, rear and front slide bars, rocker bar, bungee's bar |
| 1 | 2020 extrusion, 244 mm | rocker |
| 2 | 2020 extrusion, 64 mm (`post_len`), both ends tapped M5 | pedal posts |
| 10 | 2020 corner bracket, M5 screws, T-nuts | the ladder's joints |
| 1 | 12 mm plywood, 340 x 300 mm | heel board |
| 6 | M3 x 20 countersunk self tapping | heel board onto its risers |
| 4 | rubber pad, 20 mm round, 4 mm | under the rails |
| 4 | 10 mm steel rod (linear shaft), 264 mm (`rod_len`) | slides |
| 8 | SK10 rod support (`sk`, MEASURE) | the rods' ends on the slide bars |
| 8 | LM10UU linear bearing (10 x 19 x 29) | 4 in each carriage |
| 8 | rubber washer, 10 mm bore, 20 mm OD, 3 mm | stops, on the rods at the supports |
| 2 | M5 x 140 bolt, nyloc nut, 4 washers (`hinge_bolt`) | pad hinges |
| 2 | 608 bearing (8 x 22 x 7) | the rocker's hub |
| 1 | M8 x 60 hex head bolt, M8 nylon lock nut, 2 M8 washers | the rocker's pivot |
| 4 | M5 rod end (female, 5 mm ball bore) with lock nuts | carriages to rocker |
| 2 | M5 threaded rod, 157 mm (`link_rod`) | between the rod ends |
| 2 | M5 x 25 bolt, nut, washer | rod ends on the carriages (the nut pushed into the boss) |
| 2 | M5 x 20 bolt, washer, T-nut | rod ends on the rocker |
| 1 | M8 x 30 hex bolt (`bungee_pin`), washer, nyloc nut | the bungee's pin: its head in the tube, the shank in the lever's fork |
| 4 | M3 x 5 self tapping | the bungee's stop screws (2 mm into the bore) |
| 2 | M5 fender washer, 20 mm OD, 1.6 mm (`washer`) | the bungee's spring seats |
| 2 | compression spring, 19 mm OD, 2.2 mm wire, 107 mm free, about 40 mm solid, about 3 N/mm (`bungee_*`, MEASURE) | centring (the breakout is their preload) |
| 4 | M5 x 20 button head | posts: up into them from the carriages, down from the brackets |
| 2 | compression spring, 14 mm OD, 1.4 mm wire, 61 mm free, about 14 mm solid, about 2.5 N/mm (`bspring_*`, MEASURE) | brake feel |
| 2 | M6 threaded rod, 38 mm (`rod_m6_len`), 2x M6 nut each | cylinder rod: piston to top eye |
| 2 | slide potentiometer, linear, 60 mm travel, 75 x 10 x 6 mm body, solder tabs at one end (`spot_*`, MEASURE; the carb heat's, `throttle/`) | brake sensors |
| 1 | rotary potentiometer, 16 mm, 10k linear, 6 mm D shaft, 7 mm bushing (`pot_*`, MEASURE) | rudder sensor |
| 1 | ESP32 DevKit, ESP32-WROOM-32, 30 pins, micro USB, header pins down (`esp_*`, MEASURE; the throttle quadrant's old one) | the board |
| 4 | M4 x 30 bolt, nyloc nut | cylinder eyes: in the carriages' clevis, in the pads' horns |
| 10 | M3 x 8 self tapping | the cylinders' and the bungee's caps (two each, radial), the board's box's lid |
| 26 | M5 x 12 button head + T-nut | rod supports (16), rocker post (2), the board's box (2), heel board risers (6) |
| 2 | M5 x 16 button head + T-nut | the bungee's tube onto its bar |
| 4 | M5 x 12 button head + T-nut | the rocker hub onto the rocker (2), the bungee's lever onto its front slot (2) |
| - | rubber strip 1.5 mm, 4 wire and 3 wire cable, USB cable (micro USB) | brake stops, wiring |

The springs are a guess at common ones: the build checks the forces and
lengths from `bungee_*` and `bspring_*`, so put in the springs you
bought. The breakout is the bungee spring's preload (its free length
less `bungee_rest`, times its rate); the force at full travel adds its
rate over the 32 mm stroke. A heavier brake is a stiffer brake spring,
but its forward push must stay under the breakout, or a toe press moves
the rudder: the build checks it (the forces are echoed: `breakout_N`,
`rudder_force_N`, `brake_force_N`, `toe_push_N`). The
slide pot's lever is cut to 9 mm over its body (`spot_lever_cut`); its
solder tabs go at the box's bottom, the wires bent along the pot.

## Assembly

1. Build the base: the rails and the four bars with corner brackets,
   square. Slide the T-nuts in first: 8 on each slide bar for the
   supports, 2 for the rocker post on the rocker bar, 2 for the bungee's
   tube on its bar, 2 for the board's box on the right rail.
2. Carriages: press two LM10UU into each bore from its ends (a vice, a
   drop of glue if loose). Push the rods through, a rubber washer and a
   support on each end. Bolt the supports onto the slide bars (two M5
   each) loosely, slide each carriage end to end, then tighten them
   where it runs freely.
3. Tap both ends of the posts M5. Put each into its carriage's socket
   and bolt it from below, then the hinge bracket onto its top (the M5
   from above), the ears square to the rods. Glue the rubber strip onto
   the ears' tops.
4. Brake cylinders: put the slide pot into its box, its lever through
   the slot, its wires out at the bottom, and glue the cover on (a drop
   of CA at each corner, so it comes off again). Screw
   an M6 nut onto the rod, push the piston's captured nut on from the
   side and screw the rod through it. Drop the spring into the tube, the
   piston after it with the notch on the lever, the cap over the rod into
   the bore. Screw the cap's two M3 in through the tube's sides. Screw
   the top eye onto the rod.
5. Bolt the cylinder's bottom eye into the carriage's clevis (M4), then
   put the pad over the bracket, its cheeks outside the ears, and push
   the M5 hinge bolt through (cheek, ear, horn, ear, cheek), nyloc nut
   snug but free; the pad must not slide on it (a thin nylon washer
   either side if the ears rub). Bolt the top eye between the horn's plates (the M4 in
   from the side, behind the side plates). The
   pad must stand at its lean (30 degrees) with the piston on the cap:
   set the rod's length so it does.
6. Put the M8 up through the rocker post's foot (its head in the pocket
   underneath) and bolt the post onto the rocker bar. Bolt the rotary
   pot into the bracket (its nut on top), the pinion on its shaft, and
   lower the rocker hub over the M8 with the sector in mesh, the pot at
   the middle of its turn and the sector's middle tooth at the pinion.
   Washer and nyloc nut on the M8 in the hub's top, snug but free. Bolt
   the rocker onto the hub (two M5 up from below into its bottom slot,
   level and square). Bolt the bungee's lever onto the rocker's front
   face (two M5 into T-nuts in its front slot), square to it.
7. Rod ends: one on each carriage's boss (the nut pushed into the boss
   from outboard, the M5 down through the rod end into it), one on each
   end of the rocker (M5 down into a T-nut in its top slot, 110 mm from
   the middle), the threaded rods between them. Set the rods' lengths so
   that, with the rocker square, both carriages are in the middle of
   their rods (both pads level), and lock the nuts.
8. Bungee: push the M8's head into the tube from an end and its shank
   up through the slot, then a washer in from each end to the middle.
   Screw in the four stop screws outside the washers' middle sides (two
   each side of the middle, from the tube's sides). A spring in from each
   end, then press the caps in over them (the springs' preload) and
   screw in each cap's two M3. Bolt the tube onto its bar (two M5
   through the foot), the slot up and under the lever's fork, the shank
   in the fork, a washer and the nyloc nut on it, snug but free.
9. Wire the pots to the board (*Wiring*), screw the board's box onto the
   right rail, flash `pedals.ino` and check the axes (*In X-Plane*).
10. Bolt the six risers onto the rails (an M5 down through each into a
    T-nut), put the heel board on them, flush with the rails' back ends,
    and screw it down (an M3 into each riser). Stand the pedals under
    the desk and brace their front.

## Wiring

**USB**: one port on the powered USB hub (see
[Connections](../README.md#connections)), or any 5 V phone charger: it
only powers the ESP32, about 0.15 A with Bluetooth on (the pots take
1 mA). The data goes over Bluetooth.

All three pots get 3.3 V and GND from the ESP32 on their end tabs, never
5 V (its pins take 3.3 V at most), and give their wiper to an analog
pin on ADC1 (ADC2 does not work while the radio is on). Solder the wires
onto the header pins under the board. The brake pots' cables leave their
box at the cylinder's bottom, are tied to the carriage and run to the
board's box in a slack loop: the carriage travels 120 mm under it. The
left one runs along the front bar, under the right pedal's cylinder.

| Pot | ESP32 |
|-----|-------|
| Rudder (rotary, on the rocker post), wiper | GPIO34 (D34) |
| Left brake (slide pot, left cylinder), wiper | GPIO35 (D35) |
| Right brake (slide pot, right cylinder), wiper | GPIO32 (D32) |
| All three, one end tab | 3V3 |
| All three, the other end tab | GND |

Wire the brake pots so that the value rises as the pad is pressed (the
end tab at the cylinder's bottom to 3V3), and the rudder pot so that it
rises with the right pedal forward. A wrong way round one is turned in
`pedals.ino` (`REVERSE_*`) or in X-Plane.

## In X-Plane

Add Espressif's ESP32 boards in the Arduino IDE's Boards Manager and
the ESP32-BLE-Gamepad library (lemmingDev's, version 0.7 or later, with
NimBLE-Arduino) in its Library Manager, and flash
[`pedals.ino`](pedals.ino) onto the ESP32 over its USB cable (board:
*ESP32 Dev Module*). Then, with it powered, pair *C172 Rudder Pedals*
once in Windows' Bluetooth settings; it reconnects by itself after that.
It shows up as a game controller with X, Y and Z axes. In X-Plane's
Settings, Joystick:

- X: *Yaw* (rudder). Y: *Left toe brake*. Z: *Right toe brake*.
- Calibrate: move the pedals to both stops and press both pads fully.
- Centre the yaw axis with the pedals at rest. A small null zone keeps
  the rudder still with the feet off.

**VERIFY** that the 172's nosewheel steering follows the pedals on the
ground and that each pad brakes its own wheel (the rudder in the
airplane, `sim/cockpit2/controls/left_brake_ratio` and
`right_brake_ratio` in DataRefTool).

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedals/pedals&v=rudder"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedals/pedals_rudder_dark.png"><img alt="rudder" width="200" src="https://robertbraeutigam.github.io/cessna172/pedals/pedals_rudder.png"></picture></a><br><sub>rudder</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedals/pedals&v=linkage"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedals/pedals_linkage_dark.png"><img alt="linkage" width="200" src="https://robertbraeutigam.github.io/cessna172/pedals/pedals_linkage.png"></picture></a><br><sub>linkage</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedals/pedals&v=brake"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedals/pedals_brake_dark.png"><img alt="brake" width="200" src="https://robertbraeutigam.github.io/cessna172/pedals/pedals_brake.png"></picture></a><br><sub>brake</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedals/pedals&v=left_brake"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedals/pedals_left_brake_dark.png"><img alt="left_brake" width="200" src="https://robertbraeutigam.github.io/cessna172/pedals/pedals_left_brake.png"></picture></a><br><sub>left_brake</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedals/pedals&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedals/pedals_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/pedals/pedals_exploded.png"></picture></a><br><sub>exploded</sub></td>
</tr></table>

---

← [Control lock](../yoke/lock.md) · ↑ [Cockpit](../README.md) · [Compass](../compass/README.md) →
