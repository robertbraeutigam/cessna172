[Cockpit](../README.md) › [Yoke](README.md) › Power supply

# Power supply

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/psu"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/psu_hero_dark.png"><img alt="Power supply: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/yoke/psu_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/psu)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#yoke) · [Source](psu.scad)

The [force feedback base](ffb.md)'s 24 V supply: a cheap open frame
24 V 360 W (15 A) PSU in a closed printed box, with a fused IEC
inlet and switch for the mains and three clamped DC outputs, one to
the base. VPforce asks for 24 V and 15 A for two axes.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | none | none (mains) | none |

## How it works

An open frame PSU (the S-360-24 type, 215 x 115 x 50 mm, a fan in its
top cover) is cheap and strong enough, but its mains are on bare screw
terminals, so it must not lie loose under the desk. The box is 251 x
177 x 69 mm, a base and a lid.

It sits in the frame's desk part, in the right bay under the radio
stack and behind the powered USB hub (see
[Cockpit frame](../frame/README.md)), on two bars: the right end
crossbar and a PSU bar left of it. Its fan end points to the pilot. Its
back is over the rear rail, flush with the frame's back, 20 mm over the
desk: the inlet, its switch and the cord's plug are behind the frame,
free of the rail (checked), and the DC cables leave there too. The base's
cable runs along behind the rear rail to the force feedback base's back
panel (see [Electronics and cables](ffb.md#electronics-and-cables)),
about 1 m.

- **Mounting:** the floor runs on as a flange (17 mm, 5 mm thick) along
  both long sides, each lying on a bar's top. Each flange has a row of
  M5 holes, 20 mm apart, so the box can be bolted elsewhere too; on the
  frame two in each go into T-nuts in the bar's top slot (four M5 with
  washers). Carried on both sides, it stays on the frame when the frame
  is lifted off the desk, and the plug's push and pull go into the bars.
  Everything is reached from above.

- **PSU:** on four pads (3 mm, so air passes under it) at the threaded
  holes in its bottom, held by four M4 screws from below, their heads
  sunk in the floor. Its terminal end faces the inlet's end wall, L and
  N towards the mains bay.
- **Mains inlet:** an IEC C14 inlet with a 5 x 20 mm fuse holder and a
  lit rocker switch (the 27.4 x 47.3 mm cut-out type, two M3 screws
  through its flange). It is in the end wall in a bay of its own beside
  the PSU, so its body and wires stay away from the DC side. Plugging
  the cord in pushes the inlet into the wall, and pulling it out pulls
  the inlet out by its screws. So it is held by a **backing block**
  behind the wall: 10 mm deep, as high as the box, from the bay's edge to
  the side wall. It has the opening for the inlet's body, and the two M3
  nuts sit in pockets in it, 5 mm behind the wall's face. The block is
  one piece with the floor, the end wall and the side wall. The lid's
  corner screw goes into its top, and a gusset at its free edge
  ties it to the floor. The end wall cannot bend there.
- **Cooling:** the PSU's fan draws air in through a grille in the lid
  right over it (10 mm between the fan and the lid). The air leaves
  through the PSU's perforated sides and out through the slots in both
  long walls and the fan end's wall beside them. The slots are 2.5 mm
  wide (no finger gets in). There are no openings over the terminals or
  in the mains bay. Keep 5 cm free round the box and do not cover the
  lid's grille.
- **DC out:** three outputs, one for each of the PSU's -V, +V pairs.
  Each cable goes out of the end wall on the PSU's side, low, away from
  the inlet, through a hole of its own with rounded edges. A printed
  clamp of its own (`dc_clamp`) presses it into a saddle in the floor
  with two M3 screws, so a pull on a cable does not reach the
  terminals. The first feeds the force feedback base; the others are
  spares. An output not used gets a printed blank (`dc_blank`) in its
  hole, held by its clamp, so the box stays closed.
- **Lid:** four M3 screws into the corner posts, a lip inside the walls.
  Nothing live can be reached without a screwdriver.

### Safety

This box carries mains voltage. If you are not sure how to wire it,
let someone who is wire it and check it, or buy a closed 24 V desktop
supply instead (then no box is needed).

- The PSU's metal case is earthed: PE from the inlet to its FG terminal
  (green-yellow, as short as L and N, never left out).
- Insulated 6.3 mm receptacles on the inlet's tabs, crimped ring or
  fork terminals on the PSU's screws, no bare strands.
- The fuse: T4 A slow-blow at 230 V (T6.3 A at 115 V). The PSU's inrush
  blows a fast fuse.
- Print in PETG. The box gets warm with the PSU working hard, and PLA
  softens at about 55 °C.
- The emergency stop is not in this box: it goes in the DC cable within
  the pilot's reach (see [Wiring](ffb.md#usb-and-power)). The inlet's
  switch is the mains switch.

## Print

### Parts

| File | Parts |
|------|-------|
| `psu.scad` | `base`, `lid`, `dc_clamp` (3x), `dc_blank` (one per output not used) |

All print without supports in the orientations of their STLs, in PETG:
the base on its floor (251 x 211 mm with the flanges, 66 mm high), the
lid and the clamps on their tops, the blanks on their heads.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | open frame PSU, 24 V, 15 A (360 W), 215 x 115 x 50 mm with a fan (S-360-24 type, or a Mean Well LRS-350-24 with `psu` changed) | the base's controller |
| 1 | IEC C14 inlet with 5 x 20 mm fuse holder and lit switch, 27.4 x 47.3 mm cut-out, screw flange | mains in |
| 1 | fuse 5 x 20 mm, T4 A slow-blow (230 V) | the inlet |
| 1 | IEC C13 mains cord | mains |
| 3 | insulated 6.3 mm receptacles; 0.75 mm2 wire, brown, blue, green-yellow, about 15 cm each | inlet to PSU |
| 5 | ring or fork crimp terminals for M3.5 to M4 screws | the PSU's terminals |
| 1-3 | DC cable 2 x 1.5 mm2, about 6.5 mm (`dc_d`, the base's `psu_d`), as long as the way to the base | 24 V out (one per output used) |
| 4 | M4 x 6 screw (no more than 4 mm into the PSU: check its data sheet) | the PSU |
| 2 | M3 x 12 screw, nut | the inlet |
| 4 | M3 x 10 screw | the lid |
| 6 | M3 x 16 screw | the DC clamps |
| 4 | M5 x 12 button head screw, washer, T-nut | the flanges onto the bars' top slots |

The PSU's sizes, its bottom holes (`psu_holes`), its fan (`psu_fan`)
and the inlet's sizes are MEASURE in `psu.scad`. The build checks that
the PSU, its pads, the inlet and its nuts, the clamps and the flange
bolts fit.

## Assembly

1. Measure the PSU and the inlet and set `psu_*` and `inlet_*`. Print.
2. Press the two M3 nuts into their pockets in the block (from inside).
   Put the inlet into the end wall from outside and screw it on (M3 x
   12).
3. Crimp the receptacles onto the three wires and push them onto the
   inlet's L (through the fuse and switch), N and PE tabs. Check the
   tabs against the inlet's drawing: the switch is in the L line (or
   both).
4. Screw the PSU onto its pads (four M4 x 6 from below), terminals
   towards the inlet's end. Crimp the terminals onto the wires and
   screw L, N and PE onto L, N and FG.
5. Put the base's DC cable through the first hole, strip it inside the
   clamp, lay it in the saddle and screw the clamp down (M3 x 16) until
   it holds the cable firmly. Its wires onto the first -V and +V. The
   same for each further output used; put a blank into each hole not
   used and screw its clamp down on it.
6. Check with a meter before power: PE to the PSU's case continuous, no
   short between L, N and PE. Set the output to 24.0 V with its trimmer
   (V ADJ), no load.
7. Screw the lid on (M3 x 10).
8. Slide two T-nuts into the top slot of the right end crossbar and of
   the PSU bar. Set the box on the bars, a flange on each, its back flush
   with the frame's, and bolt the flanges down (M5 x 12 with washers,
   `psu_bolts` in the frame's echo).

## Wiring

- **Mains:** cord into the inlet; inlet L (after the fuse and switch)
  to the PSU's L, N to N, PE to FG (the PSU's case).
- **24 V:** the PSU's first -V and +V to the base's DC cable, through the emergency
  stop to the controller's PWR terminals in the
  [force feedback base](ffb.md#usb-and-power). With 1.5 mm2 the cable
  may be a few metres long. The other pairs are spare outputs (the PSU
shares its 15 A between them).
- **USB:** none. The supply does not touch the powered USB hub
  (see [Connections](../README.md#connections)).

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/psu&v=open"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/psu_open_dark.png"><img alt="open" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/psu_open.png"></picture></a><br><sub>open</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/psu&v=top"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/psu_top_dark.png"><img alt="top" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/psu_top.png"></picture></a><br><sub>top</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/psu&v=fan_end"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/psu_fan_end_dark.png"><img alt="fan_end" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/psu_fan_end.png"></picture></a><br><sub>fan_end</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/psu&v=inlet"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/psu_inlet_dark.png"><img alt="inlet" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/psu_inlet.png"></picture></a><br><sub>inlet</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/psu&v=mounted"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/psu_mounted_dark.png"><img alt="mounted" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/psu_mounted.png"></picture></a><br><sub>mounted</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/psu&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/psu_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/psu_exploded.png"></picture></a><br><sub>exploded</sub></td>
</tr></table>

---

← [Force feedback base](ffb.md) · ↑ [Yoke](README.md) · [Compass](../compass/README.md) →
