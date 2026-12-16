[Cockpit](../README.md) › [Yoke](README.md) › Control wheel

# Control wheel

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/yoke"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/yoke_hero_dark.png"><img alt="Control wheel: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/yoke/yoke_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/yoke)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#yoke) · [Source](yoke.scad)

The hollow Cessna control wheel, a 2.5 mm printed shell with a PTT button
and an A/P disconnect button on the left horn, two 4-way hats on the right
one and an Arduino Nano inside, its USB cable out through the control
tube.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, about 50 mA | none |

## How it works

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
into the [force feedback base](ffb.md) (`ffb.scad`), which
turns and slides it with two VPforce motors.

`yoke.scad` holds everything. The outline is a list of points at the top
(`bar_*`, `hub_top`, `arm_end`, `arm_outer`, `arm_inner`), rounded with
`fillet` and `round`; `assert`s check that the pieces fit the bed and that the
buttons, the Nano and the cable fit inside.

### How it is built

The wheel is a 2.5 mm shell, hollow from one head to the other:

- **Pieces:** it is cut in its middle plane into a front half (towards the
  panel) and a back half (towards the pilot), and each half across the bar
  into a center piece and two horn pieces. The front half is cut further
  out (`xs_fwd`, 115 mm from the middle) than the back half (`xs_aft`,
  70 mm; the arm's top leans in over 115 mm, so above 100 mm the front
  cut steps in to 75 mm, `cut_z`, `cut_x`, and the arm's top stays on the
  horn piece), so the pieces overlap like bricks: the front center piece (230 x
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
  towards the pilot (`head_bulge`), which the flat shells could not. Each
  is a cup open underneath, so the buttons and the hat boards go in
  from below on the bench, straight onto their posts. A base closes it
  (`head_base`): a plate in the head's bottom opening, held by two M3 x 8
  from below where the head stands out beyond the arm (heads sunk in pads
  on the plate, into bosses in the head's back corners) and one M3 x 8
  from the front through the head's front wall into a boss on the plate
  (`base_*`). A spigot under the plate goes into the arm's open end, one
  M3 x 10 through the front of the arm holds it.
- **Thumb rests:** separate prints, back face down (no supports), only on
  the head's flat inner side, nothing below it. Profile: a concave 9 mm
  round from the side into a shelf at 90 degrees, 16 mm out of the side,
  a rounded tip and the underside straight back into the side (`thumb`,
  `thumb_round`); it runs 26 mm along a line tilted 30 degrees, pilot end
  lower (`thumb_angle`, `thumb_pos`). Two M3 x 8 socket head screws in
  counterbores in the underside go into pads inside the head wall (glue as
  well if you like).
- **Control tube:** a 25 x 5 mm aluminium round tube (about the real 1",
  `tube_od`; any 6060/6063, the thick wall makes up for the alloy, see
  [Strength](ffb.md#strength)), 110 mm above the bar's bottom (`z_shaft`). Its end stands on
  the hub's front; a printed collar holds it, bolted onto the hub's front
  with 4 M4 (nuts inside, on a thickened wall), and holds the tube with
  four M5 x 12 screws, two pairs at right angles, each in a thread tapped
  in the tube's near wall, its end just short of the bore (heads sunk in
  the collar). Like the base's 60T, the collar takes the wheel's torque
  through them: 20 N·m by hand against the roll stops is 400 N on each
  screw, about 11 MPa on the collar's PETG under it from the tube to
  its head (15 MPa allowed, `collar_bear`). Nothing crosses the bore, so the plug passes through the
  tube and the cable never rubs on a bolt. The hub front has a 15 mm hole
  inside the tube for the cable.

### Inside

- **Buttons:** two 12 mm momentary push buttons on the left head: a
  red one on its top pad, the autopilot disconnect, and a black one on
  its 45 degree pad under the thumb, the PTT (`apd`, `ptt`). Trim is the
  [pedestal's](../pedestal/README.md) wheel. Their nuts are inside the head; the wires run down the inner
  side of the arms and along the bar into the hub.
- **Hats:** the right head has a 4-way hat on its top pad and one on its
  45 degree pad (`hats`, `hat_top_y`, `hat_pad_v`). Each is four of the
  radios' 6 x 6 mm tactile switches in a cross, 2.5 holes (6.35 mm) from
  the middle of a 23 mm square of perfboard, screwed with four M2 x 6
  self tapping screws from its back onto posts under the pad. A printed
  cap goes through an 11.4 mm hole in the pad, its 10 mm knob 5 mm
  out (a cross on its top to feel the directions); its flange under the
  wall keeps it in, a nub on the board's middle is its pivot and a ring
  under the flange presses the switch on the side it is pushed to (a
  diagonal presses two). That close, two neighbouring switches would
  need the same hole, so each switch has the leg nearest its neighbour
  cut off: the other leg of that pair, joined to it inside the switch,
  is the contact (`hat_legs`). The four GND legs nearest the middle make
  a ring of solder bridges on the back; one signal wire from each switch
  and one GND wire from each board run down the right arm. The checks
  keep the two hats 1.4 mm apart, inside the head and clear of the thumb
  rest's screws.
- **Nano:** an Arduino Nano running MobiFlight stands in its holder on
  the back center piece's inside, under the tube's hole, its USB jack up
  (the shared holder of [`lib/nano.inc.scad`](../lib/nano.inc.scad), on a
  0.3 mm pad so the wall is thick enough for its screw): it drops in from
  the front between walls with a ledge under each long edge, two stops
  beside the plug at the top and one at the bottom; a printed keeper
  across the bottom end, one screw, clamps it. So plugging the cable in or
  pulling it out does not move it. Inputs, all to
  GND (active low, the Nano's internal pull-ups): D2 PTT, D3 A/P
  disconnect, D5..D8 the top hat and D9..D12 the pad
  hat (up, down, left, right; up is forward on the top pad and up the
  45 degree pad). D4 and the analog pins are free (one, e.g. A0, could take a
  map light dimmer pot). So the yoke is
  tested on its own with nothing but its USB cable.
- **Cable:** the USB cable comes out of the tube and bends down into the
  plug, whose end is just under the tube's hole. It runs through the
  tube to the powered USB hub (see
  [Connections](../README.md#connections)); the plug fits through the
  tube (15 mm inside). In the force feedback base it leaves the tube's
  end on the axis through a bushing and moves in a drag chain (see
  [Electronics and cables](ffb.md#electronics-and-cables)).
- **USB:** one port on the powered USB hub; the Nano and the buttons take
  about 50 mA.

## Print

| File | Parts |
|------|-------|
| `yoke.scad` | `center_fwd`, `center_aft`, `horn_fwd_left/right`, `horn_aft_left/right` (shells), `head_left/right`, `head_base` (print two), `thumb_rest` (print two, the left one is the right one turned over), `hat_cap` (print two), `collar` |

PLA, except the collar: PETG, 4 walls, 40 % infill, like the base's
loaded parts, as it carries the wheel's whole load into the tube. The
shells print with 3 walls and 6 top and bottom layers (their 2.5 mm
walls and faces solid round the self tapping screws), the heads and
their bases with 4 walls and 40 % (the bases on their front face, plate,
spigot and front boss flush there; the spigot into the arm is loaded),
the hat caps knob down (the flange's top is a 45 degree cone).
The slicer project has these settings.

## Hardware

The control tube, which the wheel shares with the force feedback base, is
on the [Yoke](README.md#hardware) page.

| Qty | Part | Use |
|-----|------|-----|
| 2 | 12 mm momentary push button, one red and one black cap | A/P disconnect (red), PTT (black) |
| 8 | tactile switch 6 x 6 mm, 5 mm high (the radios') | the two hats |
| 1 | perfboard, 2.54 mm, two 23 x 23 mm pieces | the hat boards |
| 8 | M2 x 6 self tapping screw | hat boards |
| 1 | Arduino Nano (ATmega328P, 5 V, mini USB) | MobiFlight board of the yoke |
| 1 | mini USB cable, high-flex (fine stranded, soft TPE or silicone jacket, at most 4 mm), long enough through the tube and the base's drag chain to the powered USB hub | to the PC; it bends in the drag chain |
| 22 | M3 x 12 socket head screw | shell pieces |
| 2 | M3 x 10 screw | heads |
| 10 | M3 x 8 socket head screw | thumb rests (4), head bases (6) |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper |
| 4 | M4 x 20 socket head screw, nut, washer | collar onto the hub |
| 4 | M5 x 12 socket head screw | the collar onto the tube (threads tapped in its wall) |

**MEASURE:** the tube (`tube_od`, `tube_wall`), the buttons (`btn_*`:
hole, body length, nut size; the head's 2.5 mm wall must be within their
panel range), the tactile
switches (`tact`, `tact_travel`; the cap's ring must touch the buttons:
`hat_ring`), the USB
plug and cable (`usb_plug`, `cable_d`, in
[`lib/usb.inc.scad`](../lib/usb.inc.scad); the plug must fit the holder's
plug zone); the Nano's and its holder's values are in
[`lib/nano.inc.scad`](../lib/nano.inc.scad) (`nano_*`).

## Assembly

1. Put the two buttons into the left head (nuts inside) and
   solder a long wire to each contact, GND one wire chained over them.
   Hats: cut off each switch's leg nearest its neighbour (`hat_legs`),
   solder the four switches onto each board, bridge the four inner GND
   legs, and solder a long wire to each signal leg and one to GND. Drill
   the four screw holes to 2.4 mm. Lay the right head upside down, drop
   the caps into their holes and screw the boards over them, straight in
   through its open bottom: the 45 degree pad's first, then the top one.
   Thread each head's wires through its base's spigot and screw the base
   in: two screws from below, one from the front.
2. Flash the Nano with MobiFlight (step 7), so it can be tested on the bench.
3. Bolt the collar onto the front center piece (nuts inside), push the
   tube into the collar up to the hub, drill it through the collar's side
   holes (4.2 mm, straight through both walls), tap the holes M5 and
   screw the four M5 x 12 in (their ends stay just short of the bore).
   Deburr the tube's back end inside. Push the USB cable through the
   tube.
4. Lay the back pieces face down side by side. Push the head wires down
   the arms and along the bar, solder them to D2..D12 and GND of the Nano,
   drop it into its holder, screw the keeper on over its bottom end (one
   screw, snug), plug the cable in.
5. Put the front pieces on, the lips into them, and screw them on from the
   front: the center piece first, then the horn pieces.
6. Screw the thumb rests onto the heads. Put the
   heads on (the bases' spigots into the arms, wires pulled through) and
   screw them on.
7. In the MobiFlight Connector (the Nano flashed and named *Yoke*), D2
   is a button for the PTT, D3 for the autopilot disconnect, D5..D12 the hats'
   directions (a diagonal is two of them at once).

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/yoke&v=pilot"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/yoke_pilot_dark.png"><img alt="pilot" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/yoke_pilot.png"></picture></a><br><sub>pilot</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/yoke&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/yoke_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/yoke_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/yoke&v=inside"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/yoke_inside_dark.png"><img alt="inside" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/yoke_inside.png"></picture></a><br><sub>inside</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/yoke&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/yoke_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/yoke_exploded.png"></picture></a><br><sub>exploded</sub></td>
</tr></table>

---

← [Cockpit frame](../frame/README.md) · ↑ [Yoke](README.md) · [Force feedback base](ffb.md) →
