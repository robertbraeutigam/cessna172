[Cockpit](../README.md) › Pedestal

# Pedestal

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedestal/pedestal"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_hero_dark.png"><img alt="Pedestal: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=pedestal/pedestal)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#pedestal) · [Source](pedestal.scad)

The elevator trim wheel and the trim indicator in a box hanging under
the frame's bottom bar, under the throttle: the wheel on a rotary
encoder sending trim commands, the pointer on a rack moved by a servo.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, 0.15-0.3 A while the servo moves | none |

## How it works

The top of the 172's pedestal under the throttle: the elevator trim wheel
and the trim indicator, on a panel of their own.

Like in the 172 (and the X-Plane 172N), the rim of the trim wheel stands
12 mm out of a tall slot in the face, NOSE DOWN at its top and NOSE UP at
its bottom: rolling it up trims nose down. Left of it the trim indicator,
a white pointer, moves up and down in a narrow slot past the TAKE OFF
mark.

- **Wheel**: 120 mm, printed, with grooves across its rim, glued onto a
  6 mm rod. Two cheeks on the back of the front plate, one on each side
  of the wheel, frame the wheel's slot: the rod turns in the left one, a
  printed coupler glued onto the rod's right end in the right one.
- **Reading the wheel**: the coupler's other end takes the D shaft of an
  EC11 rotary encoder (the common one with 20 detents a turn), whose
  bushing is clamped with its nut in a plate right of the cheek. Every
  click sends X-Plane's pitch trim up or down command, so the wheel trims
  from wherever the trim is, set up in MobiFlight (the
  [yoke](../yoke/yoke.md) has no trim switch). On the 120 mm wheel a
  click is about 19 mm of rim, so the detents are barely felt.
- **Resistance**: the bearings and the encoder's plate have slots open to
  the back: the wheel, the rod, the coupler and the encoder go in from
  behind as one, and a printed keeper screwed onto each cheek's back
  closes the slot. Each keeper's tongue has a pocket for a small felt (or
  rubber) pad that presses on the rod or the coupler, so the wheel does
  not spin freely, like the real one. A thicker pad makes it stiffer.
- **Indicator**: a printed rack slides up and down in a channel on the
  back of the front plate, the pointer on its front through the slot. A
  9 g servo on a bracket behind it turns a 24 tooth pinion in the rack:
  160 degrees of the servo move the pointer 33.5 mm from full nose down
  (top) to full nose up (bottom). MobiFlight drives it from X-Plane's
  elevator trim.

The pedestal hangs under the [cockpit frame's](../frame/README.md)
bottom bar, under the throttle box, like the
[parking brake](../parkbrake/README.md): it is on no sheet. The body is a
box, 115 x 150 mm in front and 120 mm deep, open at the back, its front
plate the face, in the sheet's front plane. Two M5 bolts go up through
its 5 mm top plate into T-nuts in the bar's bottom slot, and a lip on the
top plate's back edge goes up behind the bar, so pushing the wheel does
not tip the box. Everything else is on the front plate's back and the
bottom (the cheeks are braced down to it) and goes in from behind. The
face is a 2 mm print of its own glued onto the front plate, its
lettering white letters standing 0.6 mm out of it.

The [fuel selector](../fuelselector/README.md) hangs under the box's
bottom: two M3 screws from inside go down through two holes in the
bottom into it, its wires come up through a third, and its four hall
sensors go to this Nano (D4 to D7).

The build checks that the wheel clears the bottom, the top plate and the
slot, that everything stays within the walls (the encoder's wires, the
pinion, the servo), the encoder's nut the coupler, the bracket's posts
the pinion, the rack and the servo, the Nano's holder and its plug the
encoder and its plate, the cable has room to bend back under the top
plate, the front plate is thick enough for the holder's screw and the
screw is reached from behind over the bottom, the top plate's bolt heads
clear the wheel, the cheeks, the bracket and the Nano, the fuel
selector's screw heads the walls, the cheeks and the Nano's holder, and
that the body fits the printer.

## Print

| File | Parts |
|------|-------|
| `pedestal.scad` | body (box with the front plate, top plate with the lip, cheeks, the encoder's plate, the rack's channel, the Nano's holder), face and its lettering, wheel, coupler, left and right keeper, rack, servo bracket, pinion, the Nano's keeper (`nano_keeper`) |

Print the body on its face (the front plate on the bed: the walls, the
top plate with its lip, the bottom, the cheeks, the channel, the posts
and the Nano's rails all stand on it),
the wheel on its web, the rack on its side, the
bracket on its front, the pinion and the keepers flat, the coupler on
its collar, the Nano's keeper flat, the face front side up. The body and
the face are dark grey, the face's lettering white, standing out of its
front, so the second colour is only in the top layers (small letters
print there, not as inlays on the bed): load `pedestal_face.stl` and
`pedestal_face_white.stl` into the slicer as one object with two parts
and give each its filament. Print the rack white (its pointer shows).
The wheel prints with 40 % infill (a stiff web, a solid hub on the rod).
The slicer project has these settings.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | EC11 rotary encoder with detents, 20 mm D shaft, with its nut (a bare one, not on a board) | the wheel |
| 2 | felt or rubber pad, 4 x 4 x 1.5 mm (`pad`) | the wheel's resistance |
| 1 | SG90 9 g servo, with its screws | the indicator |
| 1 | Arduino Nano (ATmega328P, 5 V, mini USB) | MobiFlight board of the pedestal |
| 1 | mini USB cable, long enough to the powered USB hub | the Nano to the PC |
| 1 | 470 uF / 10 V electrolytic capacitor | across the servo's supply |
| 1 | 6 mm steel rod, 24.5 mm (`rod_len`; the throttle's rod) | the wheel's axle |
| 4 | M3 x 10 self tapping screw | keepers onto the cheeks |
| 4 | M3 x 12 self tapping screw | servo bracket onto its posts |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper |
| - | hookup wire, stranded; CA glue | |
| 2 | M5 x 10 button head screw + washer + T-nut | top plate into the bottom bar (counted in the frame) |

The encoder's sizes (`enc_*`, the
[heading indicator's](../instruments/hi.md)) and the servo's
(`sv_*`, the NAV indicator's) are MEASURE values; check them before
printing. The encoder's shaft length (`enc_shaft`) sets the coupler and
the plate: a 15 or 25 mm shaft needs it changed. An encoder on a small
board (KY-040) fits too if the board clears the right wall: the build
checks the bare body's pins (`enc_body`, `enc_wires`).

## Assembly

1. Glue the wheel onto the rod (`rod_len`, 24.5 mm), its web on the
   left, 6.5 mm from the rod's left end (through the left cheek), and
   the coupler onto the rod's right end, against the hub. Solder the
   wires to the encoder, push its shaft into the coupler and put its nut
   on the bushing, loose. Put a pad into each keeper's pocket (a dab of
   glue). Glue the face onto the body's front plate (CA or double sided
   tape), its slots on the plate's.
2. Hang the body under the frame's bottom bar first (the bracket covers
   the left bolt): the lip behind the bar, the face under the sheet, two
   T-nuts in the bar's bottom slot, the M5 bolts up through the top plate
   (a ball end hex key from behind).
3. Wheel, rod, coupler and encoder in from the back as one: the rod into
   the left cheek's slot, the coupler into the right one's, the
   encoder's bushing into its plate's slot (the nut in front of the
   plate). Tighten the nut, the encoder's pins pointing back, and screw
   the keepers on.
4. The rack into its channel from the back, its pointer through the slot.
   Screw the servo onto the bracket's back (its boss through it), set it
   to its middle (MobiFlight's servo test, or 90 degrees), press the
   pinion onto its spline with the rack at its middle (the pointer half
   way) and screw it on with the servo's horn screw; screw the bracket
   onto its posts.
5. The Nano into its holder, the keeper on (one screw, until the Nano
   sits still), the wires to it, the USB cable plugged in.

## Wiring

The Nano stands in its holder (the shared one of
[`lib/nano.inc.scad`](../lib/nano.inc.scad)) on the front plate's back,
right of the encoder, component side back, its USB jack up: it drops
into the pocket between the walls and the stops, and a printed keeper
clamps its far end (at the bottom) down with one screw from behind, so
the cable plugs in and out without moving it. The cable goes up, bends
back under the top plate and leaves through the open back.

| Nano pin | To |
|----------|----|
| D2 | encoder A |
| D3 | encoder B |
| GND | encoder C (the middle pin), servo brown |
| 5V | servo red |
| D9 | servo signal (orange) |
| D4, D5, D6, D7 | the [fuel selector's](../fuelselector/README.md#wiring) RIGHT, BOTH, LEFT, OFF sensors (their 5 V and GND to 5V and GND) |

The encoder's push switch pins (if it has them) stay free. Solder the
470 uF capacitor across the servo's red and brown wires near the servo.

**USB**: one port on the powered USB hub. The Nano takes about 20 mA,
the fuel selector's sensors about 20 mA more;
the servo 0.15-0.3 A while it moves, up to 0.7 A stalled (see [Powered USB hub](../README.md#powered-usb-hub) for servos on a Nano).

## MobiFlight

Flash the Nano with the MobiFlight firmware in the Connector and give it a
name (*Pedestal*). Add:

- an *Encoder* on D2/D3 (the wheel) that sends the X-Plane command
  `sim/flight_controls/pitch_trim_down` on one direction and
  `sim/flight_controls/pitch_trim_up` on the other: rolling the wheel up
  is nose down. Choose the encoder type that gives one step a click
  (most EC11s: one detent per cycle); if it trims backwards, swap the
  commands;
- a *Servo* on D9 (the indicator) fed from
  `sim/cockpit2/controls/elevator_trim` (-1 nose down .. 1 nose up),
  mapped so -1 puts the pointer at the top of its slot and 1 at the
  bottom: 160 degrees of travel round the servo's middle (`sv_sweep`).
  If it moves backwards, swap the two ends. The TAKE OFF mark is at a
  trim of 0.12 (`to_trim`, from the X-Plane 172N's indicator); move it
  in the scad if X-Plane's takeoff trim differs.

The fuel selector's four *Buttons* (D4 to D7) are on [its
page](../fuelselector/README.md#mobiflight).

How far one click trims is X-Plane's step for the command. Check the
command and dataref names against the Connector's dialog and X-Plane's
dataref list, as they change between versions.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedestal/pedestal&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedestal/pedestal&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_exploded.png"></picture></a><br><sub>exploded</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedestal/pedestal&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_back.png"></picture></a><br><sub>back</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedestal/pedestal&v=indicator"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_indicator_dark.png"><img alt="indicator" width="200" src="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_indicator.png"></picture></a><br><sub>indicator</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=pedestal/pedestal&v=section"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_section_dark.png"><img alt="section" width="200" src="https://robertbraeutigam.github.io/cessna172/pedestal/pedestal_section.png"></picture></a><br><sub>section</sub></td>
</tr></table>

---

← [Flaps panel](../flaps/README.md) · ↑ [Cockpit](../README.md) · [Fuel selector](../fuelselector/README.md) →
