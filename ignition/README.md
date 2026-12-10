[Cockpit](../README.md) › Ignition

# Ignition

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=ignition/ignition"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/ignition/ignition_hero_dark.png"><img alt="Ignition: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/ignition/ignition_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=ignition/ignition)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#ignition) · [Source](ignition.scad)

The OFF - R - L - BOTH - START key switch, built around a mailbox cam lock,
with a spring-return START, a hall sensor per position and its own Nano
held in the back cap.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/older-dark.svg"><img alt="Built (older version)" src="https://robertbraeutigam.github.io/cessna172/status/older.svg"></picture> | Arduino Nano, own | 1 port, under 50 mA | none |

## How it works

The left one of the two
[switch panel](../switchpanel/README.md) halves. `ignition.scad`: the OFF - R - L -
BOTH - START key switch. The key turns
clockwise; OFF, R, L and BOTH are detents, START is spring loaded and
returns to BOTH.

It is built around a cheap mailbox (cabinet) cam lock. These locks turn
only 90°, so the lock is made to turn freely and the assembly has its own
end stops for the whole OFF..START sweep. On the lock used here the stop is
a small tab (about 1 mm) on the plug just behind the face, which runs into
two of the four grooves in the housing: take the cam, its washer and the
cam screw off, pull the plug out with the key in (the small detent ball
falls out, it is not needed), file the tab flush with the plug and put it
back; the printed rotor on the spindle then holds the plug in. The key can
be pulled every 90°, with the key parallel or perpendicular to the body
flats (`lock_key_home`), so the flats of the cutouts in the panel
and housing are turned to put one of these positions at OFF. It also
comes out 90° further, at BOTH.

A printed rotor on the lock's spindle sits in a housing behind the panel,
closed by a cover:

- **Detents:** a steel ball, pushed by a spring in a radial channel of the
  housing, drops into notches in the rotor rim. START has no notch.
- **End stops:** a lug on the rotor rim moves in a pocket of the housing.
- **START return:** an M3 screw through the cover is a pin in an arc slot of
  the rotor. From OFF to BOTH it moves freely in the narrow part of the
  slot. Past BOTH it pushes a printed shoe that compresses a spring in the
  wide part, and the spring pushes the key back to BOTH. The shoe is a
  block that fills the slot, with a spigot inside the spring's end, so the
  spring is held centred and cannot slip past the shoe and catch the pin
  screw.
- **Sensing:** a magnet in the rotor lug and one digital hall sensor per
  position in the cover. The sensors (A3144, unipolar, not latching) are
  open collector and pull low over the magnet, so each one is wired like a
  switch to GND. They are glued into pockets on the inside of the cover,
  marked face towards the rotor, and their legs are bent 90° backwards
  through slots in the cover.
- **Sensor boards:** the wires are not soldered to the thin legs but to a
  small piece of prototype board on each sensor (3 x 4 holes, 2.54 mm
  pitch). It slips onto the legs about 5 mm behind the cover
  (`board_z`), where they have spread to 2.54 mm. A printed holder, an
  arc on the back of the cover, has a post under each board, and one M2
  screw through a hole drilled in the board's outer row holds it there.
  The hole is in the OUT leg's column (the A3144 legs are 5 V, GND, OUT
  seen on the marked face), which needs only one wire, so the 5 V and GND
  columns keep two free holes each: one for the wire in, one for the wire
  on to the next board.
  The holder's two ears go under the two cover screws on the switch panel
  side and are clamped by the cap. A 3 x 5 piece works too, with the legs
  in its second row (`board_rows = 5`, `board_leg_row = 1`).
- **Nano:** the ignition's own Arduino Nano (MobiFlight) is held in the
  back cap, under its back, over the half of the cover without sensors
  (beside the START pin's head): component side towards the cover, its
  USB jack down at the cap wall. It is in the shared holder of
  [`lib/nano.inc.scad`](../lib/nano.inc.scad), printed on the inside of
  the cap's back: with the cap back down, the Nano drops straight down
  into a pocket (walls with ledges along its long edges, two stops beside
  the plug, one at the far end), and a printed keeper
  (`ignition_nano_keeper.stl`)
  over its far end is screwed down with one M3 x 8 button head self
  tapping screw, so the plug goes in and out without moving it. The walls
  are tight on purpose (0.15 mm a side): measure your Nano's width
  (`nano_board`), clones differ. The sensor boards' wires run to its
  pins on the component side, which faces the cover with 7.9 mm of room
  for them (see [Wiring](#wiring)). The cover is the one built before
  the Nano came (sensors glued in, legs soldered): nothing of the Nano is
  on it, so a built ignition only needs the new cap and the keeper.
- **Back cap:** a cap over the cover protects the boards, the Nano, their
  solder joints and the wires: no wire leaves the housing. The USB plug
  goes in through a slot in its bottom wall (open towards the cover), and
  the cable hangs down behind the sheet and on to the powered USB hub; the
  Nano's holder takes the plug's pull and push. The cover screws go
  through the cap as well. The cap goes on only one way (the pockets for
  the holder's ears). Its back is 3 mm thick for the keeper screw's pilot
  hole. `assert`s check that the Nano's holder is beside the sensor
  boards, their holder and the START pin's head and clear of the cap's
  corners, and that the Nano, its plug and its wires fit under the cap.

## Print

Printed parts: panel, housing, rotor, shoe, cover, holder, cap (with
the Nano's holder on the inside of its back; print it back down), the
Nano's keeper. To add the Nano to an ignition built without it, print
only the cap and the keeper.

The panel is 97 x 100 mm (the back 77 x 80 mm), with the flange all
round; it used to have none on its right end, where it met the switch
row. It is 3 mm thick like the switch panel: a 2 mm panel, printed front
side down, and a separate 1 mm face in front of it, printed front side
up, the position labels, tick marks and MAGNETOS around the key white
letters standing 0.6 mm out of its front (a second colour only in the
top layers: small letters print there, not as inlays on the bed): load
`ignition_face.stl` and `ignition_face_white.stl` into the slicer as one
object with two parts and give each its filament. The heads of the four
panel screws sit in holes in the face. The mount screws and the lock's
flange clamp the face (glue or double sided tape it on as well if it
bows).
The lock body goes through
a cutout with flats, so it cannot turn, and the housing sits on the back,
between the rims. The cutout is turned so the key points at OFF
(`key_off_angle`) where it comes out of the lock.

The rotor prints with 4 walls and 60 % infill (the spindle's socket,
the stop lug and the detent notches take the key's torque), the housing
and the panel with 4 walls (the stop's pocket, the flats' edges and the
screw bosses solid). The slicer project has these settings.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | mailbox / cabinet cam lock | key and spindle (`lock_*`: 18 mm thread, 17 mm body, 25 x 4 mm nut, 8 mm square spindle, its M4 x 5 cam screw with a 12 mm head holds the rotor) |
| 1 | 6 mm steel ball + spring | detent (`detent_spring_*`, spring OD below 6 mm) |
| 1 | spring, 5 mm OD, about 3.8 mm ID, 30 mm (it must not go solid above 11 mm) | START return (`start_spring_*`, measure the ID: the shoe spigot goes inside) |
| 1 | cube magnet, 5 x 5 x 5 mm | position sensing (`magnet_*`) |
| 5 | A3144 hall sensor | one per position (OFF included: it is needed, see [In X-Plane](#in-x-plane)) |
| 1 | prototype board, 2.54 mm pitch | 5 pieces of 3 x 4 holes, one on each sensor's legs |
| 5 | M2 x 6 screw | sensor boards onto the holder |
| 1 | Arduino Nano (ATmega328P, 5 V, mini USB), mini USB cable | MobiFlight board of the ignition, the cable to the powered USB hub |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper |
| 4 | M3 x 30 screw | cap and cover (M3 x 10 to test without the cap) |
| 4 | M3 x 10 screw | panel to housing |
| 1 | M3 x 8 screw | START pin |
| 4 | M3 x 10 pan head screw + nut | panel onto the cockpit sheet |

## Assembly

1. Put the lock through the panel and the housing, screw the panel to the
   housing, tighten the lock nut. The face goes on in front of the panel
   (over the panel screws' heads) when the panel is mounted.
2. Mount the rotor with the lock's cam screw.
3. Insert the ball and its spring, and the START spring with the shoe on
   its end (spigot in the spring, flat face out).
4. Check which magnet face triggers the sensors, then glue in the magnet and
   the sensors.
5. Screw on the cover (M3 x 10 screws to test), then put in the START pin.
6. Drill the outer row hole in the OUT leg's column of each board piece
   to 2.2 mm.
   Put the holder on the cover (ears over the two cover screw holes on the
   switch panel side), slip the boards onto the sensor legs and screw them
   onto the posts with the M2 screws.
7. Solder the legs to the boards and trim them. Solder the wires into the
   next row, each next to its leg, and bridge them to it: 5 V and GND
   chained from board to board, one signal wire each.
8. Lay the cap on its back, drop the Nano into its holder, component side
   up, and screw the keeper on. Solder the wires' other ends to it (see
   [Wiring](#wiring)), on its component side, bent flat.
9. Turn the cap over onto the cover, screw it on with the M3 x 30 screws
   (it clamps the holder's ears) and plug the USB cable in through the
   slot in its bottom wall.

OFF, R, L and BOTH are 30° apart, OFF at 10 o'clock and L straight up;
START is 60° past BOTH, straight to the right (3 o'clock), as on the real
switch, its label's letters stacked
downwards beside it.

## Wiring

Each sensor's OUT pulls low over the magnet, like a switch to GND; 5 V and
GND are chained from board to board and go to the Nano from the first
board (OFF). One signal wire from each board's OUT column, soldered
straight into the Nano (`sensor_pins`):

| Pin | Input | Pin | Input |
|-----|-------|-----|-------|
| D2 | OFF | D5 | BOTH |
| D3 | R | D6 | START |
| D4 | L | 5V, GND | the sensors' supply |

The other pins are free; D13 is not used (its LED pulls an input down).

**USB**: one port on the powered USB hub (see
[Connections](../README.md#connections)), the Nano about 20 mA and the
five sensors a few mA each, under 50 mA.

## MobiFlight

Flash the Nano with the MobiFlight firmware in the Connector and give it a
name (*Ignition*). Each position is a *Button* with the Nano's internal
pull-up on its pin (D2..D6): a position sets the key position on press,
START holds the starter through the FlyWithLua script (see
[In X-Plane](#in-x-plane)). The OFF sensor is needed: a position is only
set on press, so without it turning the key back to OFF would leave the
key at R.

## In X-Plane

X-Plane's key is spring loaded: writing START (4) to
`sim/cockpit2/engine/actuators/ignition_key` jumps back to BOTH in the next
frame, and MobiFlight cannot hold the starter command. So START goes
through `ignition/ignition.lua`, a FlyWithLua script: it creates the
dataref `cessna172/ignition/start` and holds `sim/starters/engage_starter_1`
while it is 1. Copy it to `X-Plane/Resources/plugins/FlyWithLua/Scripts/`.

In the MobiFlight Connector (the ignition's Nano, D2..D6, see
[Wiring](#wiring)):

| Input | On press | On release |
|-------|----------|------------|
| OFF, R, L, BOTH | `sim/cockpit2/engine/actuators/ignition_key[0]` = the position | nothing |
| START | `cessna172/ignition/start` = 1 | `cessna172/ignition/start` = 0 |

Releasing START springs the key back to BOTH, whose sensor sets the key
position again. **VERIFY** the key values (0 is OFF, 3 is BOTH; check
which of 1 and 2 is L) with DataRefTool while turning the key in the
virtual cockpit. Start X-Plane (or reload the Lua scripts) before
connecting MobiFlight, the START dataref only exists once the script has
run. If MobiFlight disconnects in START, the starter keeps cranking until
the key is turned in the cockpit or the scripts are reloaded.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=ignition/ignition&v=assembled"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/ignition/ignition_assembled_dark.png"><img alt="assembled" width="200" src="https://robertbraeutigam.github.io/cessna172/ignition/ignition_assembled.png"></picture></a><br><sub>assembled</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=ignition/ignition&v=inside_off"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/ignition/ignition_inside_off_dark.png"><img alt="inside off" width="200" src="https://robertbraeutigam.github.io/cessna172/ignition/ignition_inside_off.png"></picture></a><br><sub>inside off</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=ignition/ignition&v=inside_start"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/ignition/ignition_inside_start_dark.png"><img alt="inside start" width="200" src="https://robertbraeutigam.github.io/cessna172/ignition/ignition_inside_start.png"></picture></a><br><sub>inside start</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=ignition/ignition&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/ignition/ignition_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/ignition/ignition_front.png"></picture></a><br><sub>front</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=ignition/ignition&v=boards"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/ignition/ignition_boards_dark.png"><img alt="boards" width="200" src="https://robertbraeutigam.github.io/cessna172/ignition/ignition_boards.png"></picture></a><br><sub>boards</sub></td>
</tr></table>

---

← [KT 76C transponder](../radio/kt76c.md) · ↑ [Cockpit](../README.md) · [Switches](../switchpanel/switches.md) →
