[Cockpit](../README.md) › [Instruments](README.md) › Airspeed indicator

# Airspeed indicator

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/asi"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/asi_hero_dark.png"><img alt="Airspeed indicator: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/instruments/asi_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/asi)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#instruments) · [Source](asi.scad)

The six-pack's top left instrument: KNOTS 40 to 170 on the X-Plane 172N's scale with MPH inside, a colour printed face and the [standard instrument](README.md)'s needle turned by a 28BYJ-48 stepper through two printed gears.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, 0.3 A all the time | face (colour) |

## How it works

The [standard instrument](README.md#how-it-works) with its own face.

The ASI face: KNOTS on the outside, 40 to 170 kts, a tick every 5 and a
number every 20 (to 160); MPH on the inside, 40 to 190 mph, a number
every 20. The scale is the X-Plane 172N's, measured on its dial: nearly
linear, a little wider at the low end. `asi_cal` in `asi.scad` gives the
needle's angle for each 20 kts (0 kts at 12 o'clock, 40 at 38 degrees,
100 at the bottom, 140 at 9 o'clock, 160 at 310, 170 at 329), and the
MPH ring uses the same curve. The 172N's markings (KIAS): the white flap
arc 41 to 85, on the inside of the others, green 47 to 128, yellow 128 to
160 and the red line at 160 (`white_arc`, `green_arc`, `yellow_arc`, `red_line`).
AIRSPEED and KNOTS are over and under the hub.

## Print

`make` writes `target/asi_face.pdf` (on the project page as
[ASI](https://robertbraeutigam.github.io/cessna172/instruments/asi_face.pdf)):
black dial, green, yellow and white arcs, white markings, red line.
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
`sim/cockpit2/gauges/indicators/airspeed_kts_pilot`. Set
the steps per revolution to 2038 as for the
[RPM indicator](rpm.md#mobiflight). The scale is not linear, so
the output uses the Connector's *Interpolation* (on the output's
*Modify* tab) with the points of `asi_cal`: steps = degrees x 2038 / 360.

| kts | 0 | 40 | 60 | 80 | 100 | 120 | 140 | 160 | 170 |
|-----|---|---|---|---|---|---|---|---|---|
| degrees | 0 | 38 | 92 | 140 | 186 | 229 | 270 | 310 | 329 |
| steps | 0 | 215 | 521 | 793 | 1053 | 1296 | 1528 | 1755 | 1863 |

Above 170 kts it stays at 1863 (the needle must not run round past 0).
Direction, pin order and fine tuning as for the
[RPM indicator](rpm.md#mobiflight). If
`asi_cal` changes, change this table too.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/asi&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/asi_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/asi_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/asi&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/asi_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/asi_exploded.png"></picture></a><br><sub>exploded</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/asi&v=inside"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/asi_inside_dark.png"><img alt="inside" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/asi_inside.png"></picture></a><br><sub>inside</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/asi&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/asi_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/asi_back.png"></picture></a><br><sub>back</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=instruments/asi&v=face"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/instruments/asi_face_dark.png"><img alt="face" width="200" src="https://robertbraeutigam.github.io/cessna172/instruments/asi_face.png"></picture></a><br><sub>face</sub></td>
</tr></table>

---

← [Compass](../compass/README.md) · ↑ [Instruments](README.md) · [Attitude indicator](ai.md) →
