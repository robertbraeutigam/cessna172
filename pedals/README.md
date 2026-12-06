[Cockpit](../README.md) › Rudder pedals

# Rudder pedals

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedals/pedals"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedals/pedals_hero_dark.png"><img alt="Rudder pedals: click to explore them in 3D" src="https://robertbraeutigam.github.io/cessna172/pedals/pedals_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=pedals/pedals)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#pedals) · [Source](pedals.scad) · [Firmware](pedals.ino)

The 172's pilot rudder pedals on the floor under the desk. Two arms on
one axle are linked by a rocker, so one pedal forward pulls the other
back, and springs centre them. Each toe brake pad works its own spring
loaded master cylinder with a slide pot inside. A Pro Micro sends
rudder and both brakes to X-Plane as a USB game controller.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Pro Micro, own (USB game controller, not MobiFlight) | 1 port, about 30 mA | none |

## How it works

The pilot's pedals of the 172. As in the airplane, each pedal is an arm
standing up from a lateral axle near the floor, leaning forward. The toe
brake pad is hinged at its bottom on the arm's top, and a brake master
cylinder stands in front of the arm. Push a pedal forward and the other
comes back by the same amount (the rudder). Press the top of a pad and
only that side brakes (differential braking for steering on the
ground).

- **Base**: a ladder of 2020 extrusion on the floor, 500 x 640 mm: two
  rails along it, and between them the heel bar, the pivot bar (a 2040
  lying flat), the rocker bar and the spring bar, with rubber pads under
  the rails. A 6 mm plywood heel board on the rails behind the axle takes
  the heels.
- **Axle and arms**: an 8 mm steel rod, 450 mm, in three printed bearing
  blocks bolted onto the 2040, the pivot 50 mm over the floor. Each arm
  turns on it on two 608 bearings in its hub, and printed spacers on the
  rod keep the hubs in place. The arms are 300 mm apart (`pedal_dx`,
  MEASURE) and lean 38 degrees forward at the middle (`alpha0`). They
  travel 18 degrees forward to their stop and 14 degrees back.
- **Linking the pedals**: an M5 rod end on a bolt through each arm, 80 mm
  up it (`rod_h`, inboard), and an M5 threaded rod forward to a second
  rod end on the rocker. The rocker is a 300 mm 2020 turning flat on a
  vertical M8 bolt (two 608 in its printed hub) on a post in the middle.
  The left pedal forward pushes the rocker's left end forward, so its
  right end comes back and pulls the right pedal back. The threaded
  rods' rod ends, with their lock nuts, set both pedals level.
- **Stops**: a lug on each hub, forward and down, comes down onto the
  2040 at full travel forward, with a 3 mm rubber bumper on its tip.
  Full travel back is the other pedal on its stop. A stomp on a pedal
  goes through the lug into the bar, not through the rods and the rocker.
  The build checks the arm at the hub for a 300 N stomp on the pad
  (`design_load`, 14 MPa against 15 MPa allowed for printed PETG).
- **Centring (the rudder's feel)**: two extension springs pull the
  rocker's ends forward. They run from M5 eye bolts in the rocker's front
  slot (120 mm from the middle, `spring_r`) to eye bolts through two
  printed posts on the spring bar. Both springs pull, so the pedals have
  no play in the middle. The nuts on the posts' eye bolts set the
  preload, and sliding the rocker's eye bolts along the slot sets the
  stiffness: the force grows with the square of `spring_r`. With 5 N/mm
  springs at 120 mm, a pedal takes about 37 N at full travel (echoed as
  `rudder_force_N`). The build keeps it between 25 and 90 N.
- **Toe brakes**: each pad turns 20 degrees on a 4 mm pin at its bottom
  (`brake`). Its outboard lug reaches 55 mm forward of the hinge to the
  master cylinder's top eye, so pressing the pad's top pulls the eye
  down and pushes the cylinder's rod in 18.8 mm. The cylinder's bottom
  eye is on a horn of the hub, so the cylinder moves with the pedal and
  the rudder does not brake. The cylinder is a printed tube, 24 mm round.
  A compression spring under a piston in it is the brake's feel: about
  80 N on the pad's middle fully pressed (`brake_force_N`). With some
  preload, it also holds the pad back against the cylinder's cap. Fully
  pressed, the pad lies on the arm, on a strip of rubber, so the arm
  takes a stomp, not the cylinder.
- **Sensors**: in a box on the front of each cylinder (where the real
  one has its reservoir) a 30 mm slide pot. Its lever reaches through a
  slot in the tube into a notch in the piston, so the pot reads the
  brake: 63 % of its travel from released to fully pressed. The rudder is
  read on the rocker: a gear sector under its hub turns a 10k rotary pot
  on the post through a 15 tooth pinion, 11:1. The rocker's 7.7 degrees
  each way become 84 degrees of the pot's 270.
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
yoke column, the axle 330 mm behind the sheet's front (`pedals_y`,
MEASURE: where the feet reach with the chair lowered). The build checks
that the base stays under the desk and that the pads stay well under
the knees. The base stands free: brace its front against the wall or a
desk leg (a 2020 offcut or a wooden block), or it creeps away when the
brakes are pressed.

The build also checks the following:

- The hub clears the 2040, and the stop lug lands on it.
- The other pedal does not lean back past vertical.
- The rudder uses between 30 and 45 % of the rotary pot's turn each way.
- The brake stroke suits the slide pot, the brake spring fits the bore,
  has preload and does not go solid, the cylinder's eyes clear its cap
  and bore, the pot's box ends inside the tube's length, and the pot's
  lever reaches the piston's notch.
- The pad's horn clears the cylinder's top fully pressed, and the
  cylinder's bottom eye clears the 2040 and the floor at the stop.
- The arms, the cylinders and the blocks stay clear of each other on
  the axle, and the pads clear the rails.
- The rod ends clear the arms. The springs' eye bolts stay on the rocker.
  The springs keep their preload at full travel and reach it with the
  eye bolts' travel.
- The rudder pot clears the pivot bar.
- The Pro Micro fits its box, and the arm fits the printer.

## Print

| File | Parts |
|------|-------|
| `pedals.scad` | left and right arm, left and right pad, 2 cylinders (tube with the pot's box), cylinder covers, caps, pistons and top eyes, 3 bearing blocks, rocker post (with the rotary pot's bracket), rocker hub (with the gear sector), pinion, 2 long and 2 short axle spacers, 2 spring posts, the board's box and lid |

Print in PETG, the arms on their inboard side (as `arm_left` and
`arm_right` lie: the hub and the arm flat on the bed, layers along the
bending) with 5 walls and 40 % infill. The pads go face down, on their
ribs' tops, the horn and the hinge lugs up. The cylinders stand on their
top end (the bore round), the bearing blocks and the posts on their
feet, the rocker hub on its sector. The axle's spacers stand on
their ends. Print the arms grey, the pads black, the cylinders light
grey.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 2 | 2020 extrusion, 640 mm | rails |
| 3 | 2020 extrusion, 460 mm | heel bar, rocker bar, spring bar |
| 1 | 2040 extrusion, 460 mm | pivot bar (flat) |
| 1 | 2020 extrusion, 300 mm | rocker |
| 8 | 2020 corner bracket, M5 screws, T-nuts | the ladder's joints |
| 1 | 6 mm plywood, 500 x 249 mm | heel board (4 M5 countersunk into the rails) |
| 4 | rubber pad, 20 mm round, 4 mm | under the rails |
| 1 | 8 mm steel rod, 450 mm (`axle_len`) | axle |
| 2 | 8 mm shaft collar | the axle's ends, outside the outer blocks |
| 6 | 608 bearing (8 x 22 x 7) | 2 in each arm's hub, 2 in the rocker's hub |
| 1 | M8 x 60 hex head bolt, M8 nylon lock nut, 2 M8 washers | the rocker's pivot |
| 4 | M5 rod end (female, 5 mm ball bore) with lock nuts | pedals to rocker |
| 2 | M5 threaded rod, 153 mm (`rod_len`) | between the rod ends |
| 4 | M5 x 30 bolt, nyloc nut, washers | rod ends: on the arms (the nut sunk in the arm) and on the rocker (T-nut) |
| 4 | M5 eye bolt, 50 mm thread, with nuts | spring ends (2 in the rocker's front slot on T-nuts, 2 through the posts) |
| 2 | extension spring, 14 mm OD, about 5 N/mm, 45 mm free hook to hook, stretches 45 mm (`rspring_*`, MEASURE) | centring |
| 2 | compression spring, 14 mm OD, 1.5 mm wire, 45 mm free, about 16 mm solid, about 3.2 N/mm (`bspring_*`, MEASURE) | brake feel |
| 2 | M6 threaded rod, 44 mm (`rod_m6_len`), 2x M6 nut each | cylinder rod: piston to top eye |
| 2 | slide potentiometer, 10k linear, 30 mm travel, 45 x 9 x 7 mm body (`spot_*`, MEASURE) | brake sensors |
| 1 | rotary potentiometer, 16 mm, 10k linear, 6 mm D shaft, 7 mm bushing (`pot_*`, MEASURE) | rudder sensor |
| 1 | Arduino Pro Micro, ATmega32U4, 5 V / 16 MHz, micro USB | the board |
| 4 | M4 x 25 bolt, nyloc nut | cylinder eyes onto the horns |
| 2 | 4 mm steel rod, 60 mm | pad hinges |
| 6 | M3 x 8 self tapping | the cylinders' caps (two each, radial), the board's box's lid |
| 16 | M5 x 12 button head + T-nut | bearing blocks (6), rocker post (2), spring posts (4), the rocker hub onto the rocker (2), the board's box (2) |
| - | rubber strip 1.5 mm, rubber 3 mm, 4 wire and 3 wire cable, USB cable (micro USB) | brake stops, stop bumpers, wiring |

The springs are a guess at common ones: the build checks the forces and
lengths from `rspring_*` and `bspring_*`, so put in the springs you
bought. A stiffer rudder feel is a stiffer spring or the eye bolts
further out on the rocker. A heavier brake is a stiffer compression
spring (the forces are echoed: `rudder_force_N`, `brake_force_N`). The
slide pot's lever is cut to 9 mm over its body (`spot_lever_cut`).

## Assembly

1. Build the base: the rails and the four bars with corner brackets,
   square, the 2040 flat. Slide the T-nuts in first: 4 for the blocks on
   the 2040, 2 for the rocker post, 4 for the spring posts, 2 for the
   board's box on the right rail.
2. Press two 608 into each arm's hub and two into the rocker hub.
3. Brake cylinders: put the slide pot into its box, its lever through
   the slot, its wires out at the bottom, and glue the cover on (a drop
   of CA at each corner, so it comes off again). Screw
   an M6 nut onto the rod, push the piston's captured nut on from the
   side and screw the rod through it. Drop the spring into the tube, the
   piston after it with the notch on the lever, the cap over the rod into
   the bore. Screw the cap's two M3 in through the tube's sides. Screw
   the top eye onto the rod. The pad must rest on the cap with the eye on
   its horn: set the rod's length so it does.
4. Bolt the cylinder's bottom eye onto the hub's horn and its top eye
   onto the pad's horn (M4), then pin the pad onto the arm (the 4 mm rod
   through the inboard lug, the arm's boss and the horn). Glue the rubber
   strip onto the arm's face behind the pad and the 3 mm bumper onto the
   stop lug.
5. Put the middle block on the axle, then on each side a long spacer,
   an arm (the cylinder outboard), a short spacer, an outer block and a
   collar. Bolt the three blocks onto the 2040 (two M5 each) and tighten
   the collars.
6. Put the M8 up through the rocker post's foot (its head in the pocket
   underneath) and bolt the post onto the rocker bar. Bolt the rotary
   pot into the bracket (its nut on top), the pinion on its shaft, and
   lower the rocker hub over the M8 with the sector in mesh, the pot at
   the middle of its turn and the sector's middle tooth at the pinion.
   Washer and nyloc nut on the M8 in the hub's top, snug but free. Bolt
   the rocker onto the hub (two M5 up from below into its bottom slot,
   level and square).
7. Rod ends: one on each arm (the M5 through the arm, its nut sunk in
   the outboard side), one on each end of the rocker (M5 down into a
   T-nut in its top slot, 128 mm from the middle), the threaded rods
   between them. Set the rods' lengths so that, with the rocker square,
   both arms stand at the same lean (38 degrees, both pads level), and
   lock the nuts.
8. Springs: the eye bolts into the rocker's front slot (T-nuts, 120 mm
   from the middle), the others through the spring posts, the springs
   between. Tighten the posts' nuts evenly until there is no play in the
   middle, then more for a firmer feel.
9. Wire the pots to the board (*Wiring*), screw the board's box onto the
   right rail, flash `pedals.ino` and check the axes (*In X-Plane*).
10. Put the heel board on the rails, stand the pedals under the desk
    and brace their front.

## Wiring

**USB**: one port on the powered USB hub (see
[Connections](../README.md#connections)), about 30 mA: the Pro Micro and
three 10k pots (0.5 mA each).

All three pots get 5 V and GND from the Pro Micro on their end tabs and
give their wiper to an analog pin. The brake pots' cables run down the
arm's front groove, round the hub with a slack loop (the pedal turns
under it), and along the 2040's front slot to the box. The left one
crosses under the rocker.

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
