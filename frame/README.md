[Cockpit](../README.md) › Cockpit frame

# Cockpit frame

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_hero_dark.png"><img alt="Cockpit frame: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/frame/frame_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#frame) · [Source](frame.scad)

The aluminium extrusion frame on the desk that carries all components, and
the panel sheets over it, laid out like the X-Plane 172N's panel.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | – | – | none |

## How it works

The `main`, `front`, `back` and `behind` views show the complete cockpit,
every component's own model in its place: the
instruments, the DIY radio stack, the compass, the DIY yoke's wheel on the force
feedback base ([`yoke/ffb.scad`](../yoke/ffb.md)), the lower panel,
the pedestal with the fuel selector under it and the rudder pedals on the floor. `frame.scad` takes them with `use` from the components'
files (each has a `cockpit_*` module, the instruments their `*_parts`),
so they are rendered again when one of them changes. The `blocks` view
and the others show the components as blocks.

The frame is planned for the finished cockpit only: the physical
instruments, the DIY radio stack and the force feedback yoke. Until they
are built, the Saitek yoke and radio panel are bridged outside the model
(for example the yoke raised onto the front rail). Nothing in the model
keeps room for the Saitek yoke's clamps under the desk edge: the lower
panel's backs are there.

The panel is laid out like the X-Plane 172N's (the `n172_*` values,
measured off its panel and scaled by its 3 1/8" instruments), with the
yoke on the desk and its column as the reference: the six-pack above the
column with the two NAV indicators right of it and the RPM indicator
beside the column, the radio stack right of those, and the lower panel
(primer, ignition, switch row, throttle, flaps) below the desk top, as
far below the column as in the 172N or lower where the desk is in the
way, with the parking brake and the pedestal (the fuel selector under
it) hanging under it.
Lower the chair for it: the knees go under the lower panel. The monitor
behind the panel shows the view over it (the panel is 330 mm high above
the desk, checked against `sheet_h_max`).

The frame is 2020 extrusion (one profile, M5 T-nuts everywhere; only the
force feedback base's two bars are 2040) in two
parts, each built on its own and then bolted together:

- **Front part**, vertical, in front of the desk edge, from below the
  lower panel up to the top bar: a bottom bar under the lower panel;
  three uprights standing on it: the left
  end one, the post (between the switch panel and the throttle box below
  the desk top, between the NAV indicators and the radios above it) and
  the right end one; the top bar on them, over the instruments and the
  radios. The bottom and the top bar are continuous over the whole width
  (900 mm), the uprights between them. The throttle box and the flaps panel stand on the bottom bar, the
  parking brake and the pedestal hang under it (there is no bar of their
  own). The uprights' backs touch the desk edge (felt pads), so pushing
  the frame away hits a stop. Its bars are cut to length (`round_cut`), as
  its heights come from the parts on the sheet. The panel is four
  rectangular sheets of 3 mm plywood or HDF (see *Sheets* below), one per
  group of components, screwed onto its front slots.
- **Desk part**, flat on the desk behind it: a ladder of a front rail, a
  rear rail and three crossbars (under the three uprights), stock lengths,
  both rails continuous, a fourth crossbar for the power supply (the PSU
  bar, as long), and two 2040 yoke bars on edge between the rails
  for the force feedback base (behind the front rail). The front part is bolted to the front rail with corner
  brackets, and a 45 degree brace from each upright down to a crossbar stops it from rocking. The braces are 200 mm
  stock bars cut square, held by a bought 45 degree connector for 2020 at
  each end, in the obtuse angle (at the top the upright needs 30 mm above
  the brace for it).

**Yoke**: the [force feedback base](../yoke/ffb.md)
(`yoke/ffb.scad`; its case `yoke_housing`, 254.5 x 441 mm, 130 mm high,
`ffb_h`) stands on the desk 36 mm behind the desk edge (`ffb_back`),
behind the front rail (checked), so the instruments' cases fit in front
of it. It is built on two 2040 bars of the desk part standing on edge
(`ffb_bar`, 85 mm either side of the column, `ffb_bar_dx`), from the
front rail to the rear rail and as long as the crossbars (500 mm,
checked), two corner brackets on each end: the pilot's pull and push
and leaning on the wheel go through them into both rails. Its control
tube (25 mm, `yoke_shaft_d`) comes through a round hole in the yoke sheet
(`yoke_hole_d`, 32 mm), 65 mm above the desk (`yoke_shaft_z`) and 315 mm
from the left edge. With the shaft in, the wheel is about 70 mm in front of the sheet, its collar clear of the control lock
(`yoke_reach`, checked). The column's height and the wheel are the
Saitek yoke's. The Saitek itself stands at the desk edge with its clamps
on the edge (their spines go down behind the sheet), where the front rail
now lies, so until the force feedback yoke exists it has to be bridged,
for example raised onto the rail.

**Lower panel**, below the desk top. The panels' backs reach behind the
sheet under the desk, so they stay under its underside (30 mm, `desk`):
the switch row's face starts 123 mm below the desk top (in the
172N it is 159 mm under the column, here 188 mm, because of the desk),
the ignition level with it (`switch_ign_rise`, as high as the desk
allows, 0 mm),
the primer left of it at the key's height, 20 mm of sheet between their
holes (the 172N has it under the key, but there it was the lowest hole
and set the panel's bottom over the knees; its bracket reaches behind
the ignition's back), the
throttle box, its body under the desk standing on the bottom bar, so
its rods are 41 mm over the switch row's bottom (82 mm below the desk
top; in the 172N 56 mm, `n172_throttle_dz`, which the build checks they
stay under), and 116 mm further right than in the 172N
(`throttle_shift`), so it is over the pedestal's trim wheel and 25 mm of
sheet right of the post; and the [flaps panel](../flaps/README.md) (86 x 88 mm face, no
housing) 40 mm (`flaps_gap`; 70 mm in the 172N, less so that the frame
stays 900 mm wide) right of the throttle box face, its foot
on the bottom bar too, two M5 into its top slot (`flaps_bolts`). The
bottom bar is just under the switches sheet's lowest hole (the switch row's), so the lower
panel ends 140 mm below the desk top (570 mm over the floor), which the
build checks against `knee_z` (the top of the knees with the chair
lowered: 190 mm below the desk top, 520 mm over the floor; with the
chair up, 590 mm, they do not fit). The [**parking
brake**](../parkbrake/README.md) is not in the panel: like the real one
it hangs under it, under the bottom bar at the yoke column (two M5 up
into the bar's bottom slot), its face in the sheet's front plane. Stowed,
the handle is almost flush and lies sideways (left). Set, it is pulled
out 42 mm and points down. It reaches below the knees' height, so the
build checks it stays in the gap between them (`knee_gap`, MEASURE).

The [**rudder pedals**](../pedals/README.md) are not on the frame: they
stand on the floor under the desk (`desk_h`, 710 mm), centred on the
yoke column, the pads' hinges 430 mm behind the sheet's front (`pedals_y`,
MEASURE: where the feet reach with the chair lowered; `pedals_*` repeats
their size). The build checks that their base stays under the desk
(500 x 670 mm), within the leg room, and that their pads (308 mm over
the floor) stay well under the knees. The `legs` view shows them from
the side under the desk and the lower panel; the complete cockpit's
views and the 3D view have them too.

The [**pedestal**](../pedestal/README.md) with the trim wheel and the
trim indicator hangs under the bottom bar like the parking brake, under
the throttle box, right of the leg room (`knee_w`, 460 mm around the
yoke column, checked): a box open at the back (115 x 150 mm face,
`pedestal_size`), its face in the sheet's front plane, two M5 up through
its top plate into the bar's bottom slot (`pedestal_bolts`) and a lip on
the top plate behind the bar, so pushing the wheel does not tip it. There
is no sheet or bar of its own.

The [**fuel selector**](../fuelselector/README.md) hangs under the
pedestal, like the 172's at the pedestal's foot: a box 150 mm wide
(`fuel_size`) screwed up into the pedestal's bottom, reaching 126 mm out
in front of it towards the pilot, the placard and the handle on its flat
top, 290 mm below the desk top. That is below the knees, so the build
checks that it stays right of the leg room (`legs`), clear of the
parking brake and under the frame.

**Right part**: the DIY [radio stack](../radio/README.md), right of the
NAV indicators and the post, in the middle of the radio sheet (`stack_x`).
It hangs from where the 172N's starts (`n172_stack_dz`, its top 289 mm
above the desk): the KMA 26 audio panel (33 mm, 1.30"), the two KX155s and
the KT 76C, 176.5 mm in all (`stack_units_h`), in one cut-out
(`stack_cut`). The frame is as wide as the flaps panel needs (25 mm of
sheet right of it; `frame_w` is computed, 900 mm).

**Instruments.** The top bar is over the instruments' top row and at the
172N's glareshield. The instruments' holes (`inst_c`) are 81 mm (3 1/8"
instruments) on 89 mm (3.5") centres, the six-pack in two rows 92 and
180 mm over the yoke column, its middle column 9 mm left of it; NAV 1 and
NAV 2 in a column 100 mm right of the six-pack's, in the same rows; the
RPM indicator beside the column, under the VSI. The
build checks that the instruments stay on the yoke sheet, clear of each
other, the yoke column hole and the post (25 mm of sheet to the seam,
their cases clear of the post's brackets behind it), and that their cases
fit in front of the force feedback yoke's housing (`inst_body_d`,
`inst_depth`: the [standard instrument](../instruments/README.md)'s case
with the motor and boards behind it, 84 mm round and 54 mm deep behind the sheet; the VSI and the RPM are in
front of the housing). The
[attitude indicator](../instruments/ai.md) is
deeper, 131 mm (`ai_depth`), and has a square 86 mm front bezel
(`ai_bezel`, checked against its neighbours' holes), so it must stay in the top row, over the
housing; so must the [altimeter](../instruments/alt.md),
114 mm deep (`alt_depth`: two motors behind each other). The
[heading indicator](../instruments/hi.md) is in
the bottom row over the housing's top: its boards make it 77 mm deep
(`hi_depth`), but only above 24 mm under its axis (`hi_deep_z`), which
is over the housing; under that it is 19 mm deep (`hi_low_depth`). The
[turn coordinator](../instruments/tc.md) left of it
is built the same way: 80 mm deep (`tc_depth`) above 24 mm under its
axis (`tc_deep_z`), 22 mm under that (`tc_low_depth`). The
[NAV indicators](../instruments/cdi.md) are 81 mm deep
(`nav_depth`), but only right of 37 mm left of their axis
(`nav_deep_x`): the housing ends 38.5 mm left of NAV 1's axis, and left
of that it is 20 mm deep (`nav_low_depth`, the case and the back plate). The ADF's place in the 172N, under NAV 2 at the column's height,
is free as well.

The frame overhangs the desk edge by 22 mm (`frame_overhang`: a 2020 and
a 2 mm felt pad), so the sheet is 22 mm in front of the desk edge; the
front rail lies 18 mm on the desk.

**Desk clamps**: the front rail runs 50 mm past the sheet at each
end (`ear_len`; it is 1000 mm). There a
bought screw clamp with rubber jaws clamps each
rail end onto the desk (the `clamp` view): the fixed jaw on the rail, the
spine in front of it beside the sheet, the screw jaw on the desk
underside, both jaws where the rail lies on the desk (`clamp_y`, 31 mm
from the frame front). The rail is 20 mm and the desk 30 mm, so a clamp
with a 60 mm opening and at least 33 mm reach fits; the build checks
`clamp_open`, `clamp_reach` and the jaw size. No printed part is in the
load path (printed parts creep under constant load), and two clamps about
1 m apart give well over 2 kN of grip, against 50-100 N of pulling on the
controls.

**Sheets**: the panel is four rectangles of 3 mm plywood or HDF, one
per group of components, each cut, fitted with its components, wired,
mounted and taken off on its own (drop-in T-nuts in the slots, so no
bar has to come off). Each is held on three sides, the fourth is loose:
they meet at the desk top (the seam, `z_seam`) with no bar behind them
(the yoke column is there), and at the post's left side (`x_seam`),
1 mm apart (`seam_gap`). The throttle and radio sheets cover the post
and are screwed into its front slot. The switches and yoke sheets'
edges there are screwed onto 2020 corner brackets (the cast ones with a
triangular web) on the post's left side slot (`post_brackets` in the
echo, `post_bracket`, MEASURE): one leg on the post's side, the free leg
in the front plane, flush with the post's front, its hole 10 mm from the
corner (`post_bracket_hole`), so the screw is 9.5 mm from the sheet's
edge. Glue an M5 nut onto the back of each free leg, so the screw comes
out from the front. The brackets keep clear of the corner brackets of
the post's own joints (on its left side too), of each other, of the
switch panel's back and of the NAV
indicators' cases (4 mm), all checked. The M5 screws are at least 8 mm
from a sheet's edge (`sheet_screw_edge`, wood). The build checks every
sheet is held on three sides: at least two screws on each, spread over
half the edge and not only in its corners (the components that are
pulled stand on bars of their own).

| Sheet (`sheet_*`) | Carries | Size (mm) | Screwed onto | Loose edge |
|---|---|---|---|---|
| switches | primer, ignition, switch row | 560.5 x 140 | left end upright, bottom bar, the post's brackets | top |
| throttle | throttle box, flaps | 338.5 x 140 | post, bottom bar, right end upright | top |
| radio | radio stack | 338.5 x 330 | post, top bar, right end upright | bottom |
| yoke | yoke column hole, the instruments | 560.5 x 330 | left end upright, top bar, the post's brackets | bottom |

The parking brake and the pedestal hang under the bottom bar, not on a
sheet, the fuel selector under the pedestal.

The rule for every component: it brings its own front face, a hole is cut
into the sheet for it and its face is screwed onto the sheet. Heavy or
pulled components also stand on the frame: the throttle box sits on the
bottom bar, its face flange is screwed onto the sheet like the switch
panel's and two M5 bolts through its floor go into the bar.
Every component has
its own Arduino Nano and USB cable; the
[powered USB hub](../README.md#powered-usb-hub) they plug into stands
on the desk right of the yoke, between the post's and the right
end crossbar (not bolted down), in front of the force feedback base's
[power supply](../yoke/psu.md). That box sits behind it in the same
bay, under the radio stack, on two bars: the right end crossbar and the
PSU bar left of it (`psu_bar_x`), its fan end towards the pilot and its
back over the rear rail, flush with the frame's back, so the mains
inlet, its switch and the DC cables are behind the frame and the cord's
plug is free. Its floor runs on as a flange on each long side, lying on
a bar's top, each with a row of M5 holes; two in each are bolted into
the bar's top slot (four M5, washers, T-nuts, `psu_bolts`), so the box
stays on the frame when it is lifted off the desk. The crossbars are as long as the force feedback base's case
needs.
The [compass](../compass/README.md) stands over the panel on the top
bar, about over the radio stack's left edge (`n172_compass_dx`, a
guess for the windshield's middle): its printed stand's foot is bolted
into the bar's top slot (two M5, T-nuts, `compass_bolts`).
The extrusion carries the
loads, the sheet only covers the front, so cut-outs do not weaken it.
Keep at least 25 mm of sheet to the edge and 20 mm between cut-outs
(between the instruments it is 8 mm, as in the 172N), and
drill the corners of a cut-out before sawing it. Holes for future
components are cut when they arrive.

All values are in `frame.inc.scad`; the layout (cut-outs, screw holes) is
computed from the component sizes and the 172N positions, and the build
prints the cut list (`echo`). With the current guesses the frame is 900 x
610 mm, the panel 330 mm high above the desk, the lower panel 140 mm
below it (the sheets' sizes are in the table above). With the ears the
frame takes 1000 mm of the desk width.

| Part | 2020 bars |
|------|-----------|
| front part (cut) | bottom bar 900, 3 uprights 430 (left end, post, right end), top bar 900 |
| desk part | front rail 1000, rear rail 900, 3 crossbars 500, PSU bar 500, 3 braces 200 (cut square); 2040: 2 yoke bars 500 |

| File | Parts |
|------|-------|
| `frame.inc.scad` | extrusion and sheet standard, component sizes, 172N layout, layout, checks |
| `frame.scad` | views (the complete cockpit with the components' own models, and with blocks), cut list |

**MEASURE:** where the pilot's feet reach (`pedals_y`), `desk_skirt` if the desk has a frame or drawer under the
top at the front edge (the desk and the knee height with the chair
lowered, `desk` and `knee_z`, are measured), the pilot's leg room
(`knee_w`) and the gap between the knees (`knee_gap`, for the parking
brake), the desk clamps
(`clamp_open`, `clamp_reach`, `clamp_w`, `clamp_pad_d`), the yoke
(the wheel's reach `yoke_reach`, `yoke_wheel_t`; the force feedback
base's sizes `yoke_housing`, `ffb_x0`, `ffb_bar*`, `yoke_shaft_*` are
copies of `yoke/ffb.scad`'s), the force feedback base's set back
(`ffb_back`), how deep the switch panel reaches
behind the sheet (`switch_depth`) and the panel height the monitor allows
(`sheet_h_max`).

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 14 | 2020 extrusion, 6 mm slot | front part: bottom bar, 3 uprights (left end, post, right end), top bar; desk part: front rail, rear rail, 3 crossbars, the PSU bar, 3 braces (cut square) |
| 2 | 2040 extrusion, 6 mm slot, 500 mm | desk part: the yoke bars, under the [force feedback base](../yoke/ffb.md) |
| 6 | 45 degree connector for 2020 | brace ends |
| - | corner brackets, M5 screws, M5 T-nuts | frame joints (the PSU bar's too), and the front part onto the front rail |
| 4 | 3 mm plywood or HDF sheet | panel: switches, throttle, yoke and radio sheet (`sheets` in the echo) |
| 57 | M5 button head screw + T-nut (+ washer at the throttle box floor and the power supply's flanges) | sheets, throttle box, flaps, pedestal, parking brake, compass stand and the power supply's flanges; the 6 in the post's brackets with a nut instead of a T-nut |
| 6 | 2020 corner bracket, cast | on the post's left side, the switches and yoke sheets' edges (`post_brackets` in the echo) |
| 2 | screw clamp with rubber jaws, 60 mm opening | rail ends onto the desk |
| 3 | felt pad | on the uprights' backs, against the desk edge |

## Assembly

The ignition and the switch row each have their own hole, 1 mm larger
than their back all round, with 20 mm of sheet between them. Drill the M3
mount holes through the panels' own holes, with the panels in place. The
primer has its own, smaller hole left of the ignition, at the key's
height, 20 mm of sheet beside the ignition's, 1 mm larger than its square back, and its four
flange holes are drilled the same way. The same goes for the throttle
box: its cut-out is 1 mm larger than the box at the sides and the top,
and starts at the bottom bar's top, and its flange holes are drilled
with the box in place.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_back.png"></picture></a><br><sub>back</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=behind"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_behind_dark.png"><img alt="behind" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_behind.png"></picture></a><br><sub>behind</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=blocks"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_blocks_dark.png"><img alt="blocks" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_blocks.png"></picture></a><br><sub>blocks</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=frame"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_frame_dark.png"><img alt="frame" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_frame.png"></picture></a><br><sub>frame</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=sheet"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_sheet_dark.png"><img alt="sheet" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_sheet.png"></picture></a><br><sub>sheet</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=throttle"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_throttle_dark.png"><img alt="throttle" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_throttle.png"></picture></a><br><sub>throttle</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=yoke"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_yoke_dark.png"><img alt="yoke" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_yoke.png"></picture></a><br><sub>yoke</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=under"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_under_dark.png"><img alt="under" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_under.png"></picture></a><br><sub>under</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=legs"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_legs_dark.png"><img alt="legs" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_legs.png"></picture></a><br><sub>legs</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame&v=clamp"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/frame/frame_clamp_dark.png"><img alt="clamp" width="200" src="https://robertbraeutigam.github.io/cessna172/frame/frame_clamp.png"></picture></a><br><sub>clamp</sub></td>
</tr></table>

---

↑ [Cockpit](../README.md) · [Control wheel](../yoke/yoke.md) →
