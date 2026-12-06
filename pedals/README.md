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
rudder. A Pro Micro sends rudder and both
brakes to X-Plane as a USB game controller.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Pro Micro, own (USB game controller, not MobiFlight) | 1 port, about 30 mA | none |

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
out of the rim behind and under it, round the hinge and back to a lug
round the brake's eye, with a notch between the face's back and the lug.
Their bottom runs straight from the lug to the foot (`pad_*`,
`ledge_*`, `cheek_top`, `notch`, `lug_p`, MEASURE). The pad turns on a
bolt near the side plates' bottom, 7 mm over it and well behind the
face, where the airplane's has its pin. Pushing on the ledge with
the ball of the foot only moves the rudder; pressing the top with the
toes pitches the pad forward and brakes that side only (differential
braking for steering on the ground).

- **Base**: a ladder of 2020 extrusion on the floor, 500 x 665 mm: two
  rails along it, and between them the heel bar, the rear and front
  slide bars and the rocker bar, with rubber pads under the rails. A
  18 mm plywood heel board on the rails behind the rear slide bar takes
  the heels.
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
  the ears and the pad's horn, 130 mm over the floor. The pads lean
  30 degrees forward at rest (`lean0`), the ledge nearly level. The build
  checks the post's sockets (12 MPa each) and the pad's plate at its stop
  and at the notch (under 2 MPa,
  the side plates stiffen it) for
  the stomp, against 15 MPa allowed for printed PETG.
- **Linking the pedals**: an M5 rod end on a boss on each carriage
  (outboard) and an M5 threaded rod forward to a second rod end on the
  rocker. The rocker is a 244 mm 2020 turning flat on a vertical M8 bolt
  (two 608 in its printed hub) on a post on the rocker bar, 60 mm ahead
  of the front slide bar: the pedals are too close for a rocker between
  them, and ahead of the cylinders it clears them at every travel. The
  left pedal forward pushes the rocker's left end forward, so its right
  end comes back and pulls the right pedal back. The threaded rods' rod
  ends, with their lock nuts, set both pedals level. With one pedal at
  its stop the other is 58 mm back, short of its own stop.
- **Centring (the rudder's feel)**: a bungee, as the airplane's nosewheel
  steering bungees. A printed lever reaches 60 mm forward from the
  rocker's middle (`bungee_r`, two M5 into its front slot) and down under
  it. A cartridge runs across from a rod end under its tip to a rod end on
  a post on the right rail: a printed tube with a compression spring in
  it between two washers. Each washer lies against its end of the tube
  (a lip at one end, the screwed in cap at the other). An M5 rod runs
  through both, two jammed nuts outside each: the lever pushing the rod
  in pushes one washer, pulling it out drags the other, so the spring is
  compressed either way and the pedals have no play in the middle. The
  spring's preload is the breakout: the pedals do not move until a foot
  pushes about 44 N (`breakout_N`), and take about 97 N at full travel
  (`rudder_force_N`). The build keeps the breakout between 30 and 70 N.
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
  one has its reservoir) a 30 mm slide pot. Its lever reaches through a
  slot in the tube into a notch in the piston, so the pot reads the
  brake: 48 % of its travel from released to fully pressed. The rudder
  is read on the rocker: a gear sector under its hub turns a 10k rotary
  pot on the post through a 20 tooth pinion, 2.4:1. The rocker's
  33 degrees each way become 78 degrees of the pot's 270.
- **Board**: an Arduino Pro Micro in a printed box on the right rail
  reads the three pots and is a USB game controller
  ([`pedals.ino`](pedals.ino)): rudder, left brake and right brake as
  three axes, 0..1023 each.

**Why not MobiFlight**: MobiFlight runs on the Pro Micro too, and its
analog inputs could write X-Plane's datarefs
(`sim/cockpit2/controls/left_brake_ratio` and `right_brake_ratio`
directly; the rudder only by taking it over from X-Plane's own axes with
`sim/operation/override/override_joystick_heading` and writing
`sim/joystick/yoke_heading_ratio`). But it sends a value only after it
changed by its *sensitivity* step, through the MobiFlight Connector,
which must be running. As a game controller the pedals are an X-Plane
axis like any other: X-Plane's own calibration, null zone and response
curve, its nosewheel steering and brakes, no override that stays on when
the Connector is closed, and they also work in another simulator. The
ATmega32U4 does USB itself, so the Pro Micro can do this and a Nano
cannot.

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
- The brake stroke suits the slide pot, the brake spring fits the bore,
  has preload and does not go solid, the cylinder's eyes clear its cap
  and bore, the pot's box ends inside the tube's length, and the pot's
  lever reaches the piston's notch.
- The pad's horn clears the cylinder's top fully pressed, the bracket's
  plate clears the horn and the pad at rest and pressed, the ears clear
  the block under the ledge, and the pad does not lie on the ears at
  rest.
- The side plates' lug stands on their bottom, the ledge's front clears
  their feet, and the hinge bolt has wall enough under it.
- The ears, the ribs, the horn and the cheeks clear each other, the
  cheeks clear the carriage fully pressed, the pads clear the rails and
  each other.
- The rod end's boss stays on the carriage, clear of the tower. The
  rocker clears the front supports, the rails and both cylinders at every
  travel; the links and their rod ends clear the cylinders. The inner rod
  supports of the two pedals clear each other.
- A toe press stays under the bungee's breakout. The bungee's spring does
  not go solid, fits the tube with its washers, the washers stop on the
  lip and the nuts pass it; the cartridge fits between the lever and the
  rail and passes under the rocker's ends; its lever holds the full
  rudder force.
- The rudder uses between 25 and 45 % of the rotary pot's turn each way,
  and the pot clears the floor, the front bar and the rocker bar.
- The Pro Micro fits its box, and the pad and the carriage fit the
  printer.

## Print

| File | Parts |
|------|-------|
| `pedals.scad` | 2 pads, left and right carriage, 2 hinge brackets, 2 cylinders (tube with the pot's box), cylinder covers, caps, pistons and top eyes, rocker post (with the rotary pot's bracket), rocker hub (with the gear sector), pinion, bungee lever, tube, cap and post, the board's box and lid |

Print in PETG. The pads stand on their bottoms (the side plates, the
solid block under the ledge and the horn on the bed, the face leaning
37 degrees), with 5 walls and 30 % infill. The carriages stand on their back ends (as `carriage_left` and
`carriage_right` lie: the bearing bores upright and round, the clevis
up), the brackets on their skirts (45 degrees out to the plate). The
cylinders stand on their top end (the bore round), the posts on their
feet, the rocker hub on its sector, the bungee's tube on its lip end, its
cap on its end wall and its lever on its plate. Print the pads black, the carriages
and brackets grey, the cylinders light grey.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 2 | 2020 extrusion, 670 mm | rails |
| 4 | 2020 extrusion, 460 mm | heel bar, rear and front slide bars, rocker bar |
| 1 | 2020 extrusion, 244 mm | rocker |
| 2 | 2020 extrusion, 64 mm (`post_len`), both ends tapped M5 | pedal posts |
| 8 | 2020 corner bracket, M5 screws, T-nuts | the ladder's joints |
| 1 | 18 mm plywood, 500 x 259 mm | heel board (4 M5 x 25 countersunk, T-nuts in the rails) |
| 4 | rubber pad, 20 mm round, 4 mm | under the rails |
| 4 | 10 mm steel rod (linear shaft), 264 mm (`rod_len`) | slides |
| 8 | SK10 rod support (`sk`, MEASURE) | the rods' ends on the slide bars |
| 8 | LM10UU linear bearing (10 x 19 x 29) | 4 in each carriage |
| 8 | rubber washer, 10 mm bore, 20 mm OD, 3 mm | stops, on the rods at the supports |
| 2 | M5 x 140 bolt, nyloc nut, 4 washers (`hinge_bolt`) | pad hinges |
| 2 | 608 bearing (8 x 22 x 7) | the rocker's hub |
| 1 | M8 x 60 hex head bolt, M8 nylon lock nut, 2 M8 washers | the rocker's pivot |
| 6 | M5 rod end (female, 5 mm ball bore, `re_body` 27 mm eye to body end, MEASURE) with lock nuts | carriages to rocker (4), the bungee (2) |
| 2 | M5 threaded rod, 157 mm (`link_rod`) | between the rod ends |
| 2 | M5 x 25 bolt, nut, washer | rod ends on the carriages (the nut pushed into the boss) |
| 2 | M5 x 20 bolt, washer, T-nut | rod ends on the rocker |
| 1 | M5 x 40 bolt, washer, nyloc nut | the bungee's rod end under the lever's tip |
| 1 | M5 x 40 bolt, washer, T-nut | the bungee's rod end on its post (into the rail's top slot) |
| 1 | M5 threaded rod, 139 mm (`bungee_plunger`), 5 M5 nuts | the bungee's rod: its rod end's lock nut, two jammed nuts each side of the washers |
| 1 | M5 threaded rod, 35 mm (`bungee_stud`), 2 M5 nuts | the bungee's stud: the nut in its cap, the rod end's lock nut |
| 2 | M5 fender washer, 20 mm OD, 1.6 mm (`washer`) | the bungee's spring seats |
| 1 | compression spring, 19 mm OD, 2.2 mm wire, 102 mm free, about 40 mm solid, about 3 N/mm (`bungee_*`, MEASURE) | centring (the breakout is its preload) |
| 4 | M5 x 20 button head | posts: up into them from the carriages, down from the brackets |
| 2 | compression spring, 14 mm OD, 1.4 mm wire, 49 mm free, about 14 mm solid, about 2.5 N/mm (`bspring_*`, MEASURE) | brake feel |
| 2 | M6 threaded rod, 50 mm (`rod_m6_len`), 2x M6 nut each | cylinder rod: piston to top eye |
| 2 | slide potentiometer, 10k linear, 30 mm travel, 45 x 9 x 7 mm body (`spot_*`, MEASURE) | brake sensors |
| 1 | rotary potentiometer, 16 mm, 10k linear, 6 mm D shaft, 7 mm bushing (`pot_*`, MEASURE) | rudder sensor |
| 1 | Arduino Pro Micro, ATmega32U4, 5 V / 16 MHz, micro USB | the board |
| 4 | M4 x 30 bolt, nyloc nut | cylinder eyes: in the carriages' clevis, in the pads' horns |
| 8 | M3 x 8 self tapping | the cylinders' caps and the bungee's cap (two each, radial), the board's box's lid |
| 22 | M5 x 12 button head + T-nut | rod supports (16), rocker post (2), bungee post (2), the board's box (2) |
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
slide pot's lever is cut to 9 mm over its body (`spot_lever_cut`).

## Assembly

1. Build the base: the rails and the four bars with corner brackets,
   square. Slide the T-nuts in first: 8 on each slide bar for the
   supports, 2 for the rocker post on the rocker bar, 3 for the bungee's
   post and 2 for the board's box on the right rail.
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
   snug but free. Bolt the top eye between the horn's plates (the M4 in
   through the hole in a side plate's lug). The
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
8. Bungee: screw a rod end and its lock nut onto the rod, then two nuts
   jammed together. Push the rod through the tube's lip, put on a
   washer, the spring, the other washer, and screw two nuts after it,
   compressing the spring until the washers lie on the lip and in the
   cap's place; jam them. Push the cap in over them (the stud's nut in
   its end, the stud screwed in, a lock nut and the other rod end on it)
   and screw its two M3 in through the tube. Bolt the post onto the
   right rail, a rod end on it and one under the lever's tip, and set
   the stud's rod end so the cartridge fits with the rocker square.
9. Wire the pots to the board (*Wiring*), screw the board's box onto the
   right rail, flash `pedals.ino` and check the axes (*In X-Plane*).
10. Put the heel board on the rails, stand the pedals under the desk
    and brace their front.

## Wiring

**USB**: one port on the powered USB hub (see
[Connections](../README.md#connections)), about 30 mA: the Pro Micro and
three 10k pots (0.5 mA each).

All three pots get 5 V and GND from the Pro Micro on their end tabs and
give their wiper to an analog pin. The brake pots' cables leave their
box at the cylinder's bottom, are tied to the carriage and run to the
board's box in a slack loop: the carriage travels 120 mm under it. The
left one runs along the front bar, under the right pedal's cylinder.

| Pot | Pro Micro |
|-----|-----------|
| Rudder (rotary, on the rocker post), wiper | A0 |
| Left brake (slide pot, left cylinder), wiper | A1 |
| Right brake (slide pot, right cylinder), wiper | A2 |
| All three, one end tab | VCC (5 V) |
| All three, the other end tab | GND |

Wire the brake pots so that the value rises as the pad is pressed (the
end tab at the cylinder's bottom to 5 V), and the rudder pot so that it
rises with the right pedal forward. A wrong way round one is turned in
`pedals.ino` (`REVERSE_*`) or in X-Plane.

## In X-Plane

Install the Arduino Joystick library (Matthew Heironimus's, version 2)
and flash [`pedals.ino`](pedals.ino) onto the Pro Micro (board: Arduino
Leonardo, or SparkFun Pro Micro 5V/16MHz). It shows up as a USB game
controller with X, Y and Z axes. In X-Plane's Settings, Joystick:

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
