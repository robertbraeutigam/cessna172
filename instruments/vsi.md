[Cockpit](../README.md) › [Instruments](README.md) › Vertical speed indicator

# Vertical speed indicator

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/vsi"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/vsi_hero_dark.png"><img alt="Vertical speed indicator: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/instruments/vsi_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/vsi)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#instruments) · [Source](vsi.scad)

The six-pack's bottom right instrument: 0 at 9 o'clock, UP over the top and DOWN under it to 2000 ft/min, white on black, the [standard instrument](README.md)'s needle turned by a 28BYJ-48 stepper through two printed gears.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, 0.3 A while moving | face (black and white) |

## How it works

The [standard instrument](README.md#how-it-works) with its own face.

The VSI face, like the 172N's: 0 at 9 o'clock, UP clockwise over the
top and DOWN counterclockwise under it, to 2000 ft/min each way, so the
two 20s stand either side of 3 o'clock. The scale is wider up to 1000
(a tick every 100) and narrower above it (a tick every 250), with the
numbers 0, 5, 10, 15, 20 (hundreds of ft/min); `vsi_cal` in `vsi.scad`
gives the needle's angle from 0 (500 at 50 degrees, 1000 at 96, 1500 at
136, 2000 at 170). UP and DOWN with their arrows are inside the scale on
the left, VERTICAL SPEED and 100 FEET PER MINUTE right of the hub. It is
white on black only (`Make print face black,white`). It sits in the
six-pack's bottom right hole, under the altimeter, in front of the force
feedback yoke's housing: it is the standard, 54 mm deep.

## Print

`make` writes `target/vsi_face.pdf` (on the project page as
[VSI](https://robertbraeutigam.github.io/cessna172/instruments/vsi_face.pdf)).
Print, cut and glue it like every face (see
[The faces](README.md#the-faces)); the parts are printed as the
[standard's](README.md#print).

## Hardware

The [standard instrument's parts](README.md#hardware).

## Assembly

As the [standard instrument](README.md#assembly).

## Wiring

As the [standard instrument](README.md#wiring).

## MobiFlight

The [standard's setup](README.md#mobiflight). The dataref is
`sim/cockpit2/gauges/indicators/vvi_fpm_pilot`. Set the
steps per revolution to 2038. The needle's home is 0 ft/min (9 o'clock):
climbs are positive steps (clockwise), descents negative. The scale is
not linear, so the output uses the *Interpolation* with the points of
`vsi_cal`, both ways (steps = degrees x 2038 / 360):

| ft/min | -2000 | -1500 | -1000 | -500 | 0 | 500 | 1000 | 1500 | 2000 |
|--------|---|---|---|---|---|---|---|---|---|
| degrees | -170 | -136 | -96 | -50 | 0 | 50 | 96 | 136 | 170 |
| steps | -962 | -770 | -543 | -283 | 0 | 283 | 543 | 770 | 962 |

Beyond 2000 either way it stays at the end (the needle must not run
round past the 20s into the other side). After homing press the needle
on pointing at 0. If the Connector does not move the stepper to negative
positions, add 962 to every step value and press the needle on at
DOWN 20 instead. Direction, pin order and fine tuning as for the
[RPM indicator](rpm.md#mobiflight). If `vsi_cal` changes, change this
table too.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/vsi&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/vsi_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/vsi_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/vsi&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/vsi_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/vsi_exploded.png"></picture></a><br><sub>exploded</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/vsi&v=inside"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/vsi_inside_dark.png"><img alt="inside" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/vsi_inside.png"></picture></a><br><sub>inside</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/vsi&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/vsi_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/vsi_back.png"></picture></a><br><sub>back</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/vsi&v=face"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/vsi_face_dark.png"><img alt="face" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/vsi_face.png"></picture></a><br><sub>face</sub></td>
</tr></table>

---

← [Heading indicator](hi.md) · ↑ [Instruments](README.md) · [RPM indicator](rpm.md) →
