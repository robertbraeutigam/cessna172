[Cockpit](../README.md) › [Switch panel](README.md) › Switches

# Switches

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/switches"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_hero_dark.png"><img alt="Switches: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/switches)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#switchpanel) · [Source](switches.scad)

The switch row of the 172N's lower left switch panel: master, avionics,
lights and dummy circuit breakers, every switch position a raw input on
the switch panel's Nano, which sits on a carrier on its back.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own (shared with the ignition, primer and parking brake) | 1 port, under 100 mA (the whole switch panel) | none |

## How it works

The switch row is laid out like the panel of the X-Plane
172N (which differs from a real one, e.g. in the split AVIONICS). The
red split MASTER (ALT, BAT) on the left, toggle switches in the middle
(PITOT HEAT, then the LIGHTS group: BCN, LAND, TAXI, NAV, STRB) and the
black split AVIONICS (BUS 1, BUS 2, with white caps) on the right; the panel ends there.
Up is ON, like in the airplane: every toggle has OFF under it, the rockers
ON beside their top half, towards the toggles. The rockers have their name
above and the two switch names below them, and sit higher than the
toggles, about half way up to the breakers (`rk_raise`). Above the toggles
is a row of circuit breakers, as in the X-Plane panel; they are for show
only.

The switch list (`groups` in the source) drives the layout. The
panel is 216.6 x 100 mm (the back 196.6 x 80 mm), 3 mm thick: a 2 mm
panel printed front side down and a separate 1 mm face in front of it,
printed front side up, its labels white letters standing 0.6 mm out of
its front (a second colour only in the top layers: small letters print
there, not as inlays on the bed): load `switches_face.stl` and
`switches_face_white.stl` into the slicer as one object with two parts
and give each its filament, like the ignition's. The toggle nuts, the
rockers' lips and the mount screws clamp the face. The switches and labels need about 61 mm of the back's height, the
rest is split between above and below them. The rim on the back stiffens
it.

### Rocker caps

The bought switches have lit, curved paddles with O and I on them and
come only in red and black. Printed caps glued onto the paddles give
them the look of the real Carling split switches: each cap's top is a V
(two faces rising 12° from a crease across the middle, `rk_cap_v`), so
the pressed half lies almost flat and the other sticks out with a sharp
end, with ribs across it. The two caps of a switch reach over the bar
between the paddles to a 0.6 mm split (`rk_cap_gap`), so it looks like
one switch cut in two. MASTER gets red caps, AVIONICS white ones on the
black switch, whose black lip then matches the real frame. The caps
cover the paddles' lamps.

The caps' underside is the paddle's concave top, so they seat in one
place; glue them on with CA glue or epoxy. They
are printed on their side, the profile on the bed (`switches_cap.stl`, all four the same,
no supports).

**MEASURE when the switches arrive (`rk_*` paddle values, now guesses
from photos):** the paddle's width and length (`rk_paddle_clear` to the
lip's window), how far its top stands in front of the lip at its middle
(`rk_paddle_h`), the curve of its top (`rk_top_r`), the throw
(`rk_rocker_tilt`) and the pivot depth (`rk_pivot_d`; from the height of
the two ends when ON and OFF). An assert checks that a cap clears the lip
when its end is pressed in.

### Circuit breakers

The real 172N has a row of push-to-reset circuit breakers above the
switches, each with its name on the panel above it and its rating (A) on
the button. Here they are non-functional dummies: a hex nut with a button
on top and the rating on the button, printed nut side down in three
colours: `switches_breakers.stl` (the nuts, silver),
`switches_breakers_button.stl` (the buttons, black) and
`switches_breakers_white.stl` (the ratings, flush with the buttons'
tops); load all three into the slicer as one object and give each part
its filament. The rating is 2.6 mm high, as big as the KMA 26's button
labels, the smallest that print flush. They are glued into hex holes in
the 1 mm face (the panel behind them), which locate them and keep them
straight; nothing goes through the panel.

They are the ones of the X-Plane 172N's row over the toggles: FLAP 10,
INST 5, AVN BUS 1 15, AVN BUS 2 15, TURN COORD 5, INST LTS 5 (its ALT
FLD and WARN breakers right of AVIONICS are left out, the panel ends at
the AVIONICS switch). The list (`breakers` in the source, name lines and
rating) is placed over the toggles, one above each, from the left; the build checks that the row
still fits the panel height, and the top middle mount screw moves between
two breakers. Real breakers
(e.g. Klixon push-to-reset) would need a bigger hole and room behind the
panel, so making them functional later means a hole through the panel
as well.

### Notes

- ALT and BAT are two independent switches. The real split master has an
  interlock (ALT pushes BAT on, BAT pushes ALT off); X-Plane does not need
  it.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | double rocker switch, 6 pin, red | MASTER: ALT, BAT |
| 1 | double rocker switch, 6 pin, black (there is no white one; printed white caps) | AVIONICS: BUS 1, BUS 2 |
| 6 | toggle switch, M12 neck, 18 mm lever | PITOT HEAT, BCN, LAND, TAXI, NAV, STRB |
| 6 | M3 x 10 pan head screw + nut | panel onto the cockpit sheet (`mount_count`) |
| 1 | Arduino Nano (ATmega328P, 5 V, mini USB) | all inputs, see [Nano](README.md#nano) |
| 2 | M3 x 8 self tapping screw | carrier (`switches_carrier.stl`) onto the panel |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper (`switches_nano_keeper.stl`) |
| 4 | printed rocker cap (`switches_cap.stl`, 2 in red, 2 in white) + CA glue or epoxy | the Cessna look, see [Rocker caps](#rocker-caps) |
| 6 | printed dummy breaker (`switches_breakers.stl`) + glue | circuit breakers, see [Circuit breakers](#circuit-breakers) |
| 1 | mini USB cable, long enough to the powered USB hub | the Nano to the PC |
| 1 | 7 pin Dupont or JST connector (optional) | ignition cable, so the panels can be separated, see [Wiring](README.md#wiring) |
| - | wire, heat shrink | see [Wiring](README.md#wiring) |

### Double rocker switches

[Double Rocker Switch 6-Pin 250V 16A/AC Red Rocker Illuminated On/Off](https://www.amazon.de/-/en/Double-Rocker-Switch-6-Pin-Illuminated/dp/B0DLTMGKSS),
in red for MASTER and black for AVIONICS. Two independent rockers side by
side in one housing, tall and narrow like the real split switches.

They snap into a cutout from the front: ramps on their top and bottom end
catch behind the panel, which is thinned there by a pocket in the back,
to 1.5 mm (`rk_grip`).
Dimensions from the listing (`rk_*`):

- panel cutout 22 x 28.5 mm (width x height)
- front lip 24.3 x 31.3 mm, 2 mm thick
- body 21.7 x 25.3 mm, no mounting holes
- 31.5 mm from the front to the end of the pins

**MEASURE when they arrive:** the gap between the lip and the ramps, i.e.
the panel thickness they snap onto (`rk_grip`, now 1.5 mm). Also check the
pin positions.

The lamps are neon (250 V) and will not light on 5 V; leave the lamp pin
unconnected. Each rocker has 3 pins: find the two that close when the
rocker is ON with a multimeter.

### Toggle switches

Standard M12 toggle switches, about the size of the real ones. From the
listing: body 30 x 15.5 x 15 mm, 12 mm neck (M12 thread), 18 mm lever.
Either a 2 pin ON-OFF or a 6 pin ON-ON (DPDT) switch works. Do not take an
ON-OFF-ON one (e.g. "-203"): the real switch has no center position.

The toggles go in from the back, and a nut and washer on the front clamp
them. The body sits in a 1 mm deep square pocket in the back of the panel,
so it cannot turn.

**MEASURE when they arrive** (`tg_*`, `toggle = "M12"`):

- The 30 mm is assumed to be from the top of the body to the end of the
  lugs, and 15.5 x 15 mm the body.
- The thread length (now 9.5 mm; the panel is 2 mm thick there, the washer
  and nut need about 4 mm of it).
- The nut across flats (now 14 mm). The switches are 19 mm apart, so a nut
  up to about 15 mm fits; the build checks this.
- The lever and the lug positions.

The mini MTS-202 (M6, 10 mm lever) works too: set `toggle = "MTS-202"`.
amazon.de listings:
[ETOPARS, 10 pieces](https://www.amazon.de/ETOPARS-Kippschalter-Armaturenbrett-Wippschalter-L%C3%B6tanschluss/dp/B08Z7R4RB9),
[Taiss, 10 pieces](https://www.amazon.de/MTS-202-Terminals-Positionen-Kippschalter-wasserdichte/dp/B07JNV6SCJ).

## Assembly

1. Drop the Nano into its holder on the carrier, USB jack to the right,
   and screw its keeper down over the far end until the board is snug;
   plug the cable in. The ignition cable (or
   its connector) and the primer can be soldered on now; the carrier does
   not need the panel yet, and it can be tested on the bench over USB.
2. Solder the wires to the switches; the rockers are hard to get out
   again once snapped in. Glue the caps onto the rocker paddles.
3. Put the face on the panel's front, the toggles in from the back and
   tighten their nuts.
4. Snap the rockers in from the front, through the face.
5. Screw the carrier onto its bosses on the panel back and solder the
   switch wires to the Nano. Plug the USB cable in.
6. Glue the dummy breakers into their holes in the face.
7. Mount the panel.

## Wiring

The switches, the ignition, the primer and the parking brake are all on
the one Nano on the carrier: its pins, its holder and the wiring of every
input are on the [Switch panel](README.md#wiring) page.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/switches&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/switches&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_back.png"></picture></a><br><sub>back</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/switches&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_exploded.png"></picture></a><br><sub>exploded</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/switches&v=section_rocker"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_section_rocker_dark.png"><img alt="section rocker" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_section_rocker.png"></picture></a><br><sub>section rocker</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/switches&v=section_toggle"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_section_toggle_dark.png"><img alt="section toggle" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_section_toggle.png"></picture></a><br><sub>section toggle</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/switches&v=carrier"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_carrier_dark.png"><img alt="carrier" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_carrier.png"></picture></a><br><sub>carrier</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/switches&v=rockers"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_rockers_dark.png"><img alt="rockers" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_rockers.png"></picture></a><br><sub>rockers</sub></td>
</tr></table>

---

← [Ignition](../ignition/README.md) · ↑ [Switch panel](README.md) · [Primer](primer.md) →
