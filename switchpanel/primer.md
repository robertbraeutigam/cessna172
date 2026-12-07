[Cockpit](../README.md) › [Switch panel](README.md) › Primer

# Primer

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/primer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_hero_dark.png"><img alt="Primer: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/primer)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#switchpanel) · [Source](primer.scad)

The push-pull primer with its twist lock, read by a linear
pot. It is a separate 47 x 47 mm panel left of the ignition, centered
on its key's height, in its own cut-out in the sheet.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | on the switch panel's Nano | on the switch panel's port | none |

## How it works

The cut-out has 20 mm of sheet beside the ignition's, so the ignition
panel stays as it is. Its
bracket with the pot reaches behind the ignition's back. The knob pulls out 45 mm (`stroke`,
about the 1¾" of a panel plunger primer) and pushes back in; fully in, it
turns a quarter turn clockwise to lock, and only then. Turned back
(counterclockwise), a spring pops it 5 mm out (`pop`), like the real one.

The same idea as the [throttle quadrant](../throttle/README.md): a 6 mm rod
moves the slider of a linear pot, through a clamp-like carrier with a slot
over the pot's slider ear. The pot is the 75 mm one used for the carb heat.

- **Knob and twist lock:** the knob's 10 mm stem slides in a square tube on
  the back of the panel, the front bearing. A lug on the end of the stem
  runs in a keyway along the tube, so the knob cannot turn while it is out
  and always comes back lined up. At the back of the tube the keyway opens
  into a quarter turn pocket: fully in, the lug turns into it and the end of
  the keyway holds it (locked). Pulled out, the lug stops on the back of
  the panel plate.
- **Knob:** two parts, since the stem's lug does not go through the face:
  the stem goes into the tube from behind, the knob head is pushed onto
  its front end from the front. A flat on the stem's end lines the two up.
- **Rod:** a short M3 screw from the side of the knob head, through the
  stem, its head sunk in a counterbore, holds the rod and the head on the
  stem. The rod runs
  back through the bracket, whose front wall (screwed onto the end of the
  tube) and rear wall are two more bearings.
- **Pot:** in the bracket the pot sits on two stands, held down by two
  printed straps, with its slider ear pointing at the rod. The carrier on
  the rod is held between two rod collars (the throttle's plain clamp). The
  rod turns in it for the twist lock; the carrier itself slides between the
  bracket's two ribs, so it cannot turn.
- **Pop out:** a compression spring on the rod, between the rear collar and
  the rear wall. The collar only reaches it in the last 5 mm before the knob
  is in, so the locked lug holds it compressed, and unlocking pops the knob
  out that far; the rest of the stroke is free.

The bracket is beside the rod towards the pilot's right, about 49 x 26 mm
across (it reaches about 38 mm to the side of the rod, its walls 11 mm to
the other side over the tube), and with the knob in, the rod ends about 193 mm behind the panel,
under the ignition and clear of the frame's upright and brace. The
bracket is wider than the cut-out, so it goes on from behind the sheet.

## Print

Printed: `primer_panel.stl` (front side down), `primer_face.stl` (front
side up, two colours: its label, white letters standing out of its
front, is `primer_face_white.stl` in the same place, load both as one
object with two parts), `primer_knob.stl` (the head, front down), `primer_stem.stl`
(on its lug end), `primer_bracket.stl`
(on its spine), `primer_strap.stl` (2x), `primer_carrier.stl`.

The stem prints solid (5 walls, 100 % infill): it is pulled along its
axis, across the layers, at its stop. The knob prints with 4 walls and
40 % (its screw). The slicer project has these settings.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | linear potentiometer, 75 mm (like the carb heat one) | primer position |
| 1 | 6 mm rod, 208 mm (`rod_len`) | knob to the pot carrier |
| 1 | compression spring, about 9 mm OD, 6.8 mm ID, 15 mm long (`pop_spring_*`) | pops the knob out when unlocked |
| 2 | `throttle/clamp.scad` plain clamp (`clamp_plain.stl`), with an M3 screw + nut | rod collars on both sides of the carrier |
| 4 | M3 x 12 socket head screw | bracket onto the tube |
| 4 | M3 x 10 screw | pot straps onto the stands |
| 1 | M3 x 4 socket head screw (`knob_screw`; an M3 x 5 needs a head under 2.5 mm) | knob onto the rod |
| 4 | M3 x 10 pan head screw + nut | face flange onto the sheet |
| - | 3 wires | pot to the switch panel's Nano |

The pot's travel (`pot_travel`) is measured: 60 mm, so the 45 mm stroke
uses the middle three quarters of it (the build fails if the stroke comes
within 4 mm of the travel). **MEASURE:** the pot's slider ear (`pot_ear`)
and the spring you pick (`pop_spring_od`, `_id`, `_len`, `_solid`): it
has to fit over the rod and on the collar, and it must not go solid
before the knob is in; the bracket gets longer for a longer spring. A
stiffer spring pops harder, the pot slider's friction works against it.

## Assembly

1. Push the panel through its
   cut-out, the face in front of it, and screw the flange onto the sheet.
2. From behind: put the knob's stem into the tube, the lug in the keyway,
   and push it in until its front end comes out of the face. Push the
   knob head onto it from the front, the flats lined up (the screw holes
   then line up too).
3. Screw the bracket onto the end of the tube (hex key through the holes
   in its rear wall).
4. Solder three wires to the pot, put it onto its stands and screw the
   straps on.
5. Push the rod in from the back: through the rear wall, the spring, a collar, the
   carrier (its slot over the pot's ear), the other collar, the front wall
   and into the stem up to the head's front wall, and screw the knob screw
   through the head and the stem onto the rod.
6. With the knob out, slide the carrier to where the ear is 22.5 mm
   (`stroke / 2`) in front of the pot's middle, and tighten the collars
   against it so the rod still turns.

## Wiring

The pot connects to the switch panel's [Nano](README.md#nano): its ends to 5 V
and GND there, the wiper to A7 (an analog input). Which end goes to 5 V
decides the direction; swap them, or invert the range in the MobiFlight
Connector.

## MobiFlight

In the MobiFlight Connector it is an analog input on A7 that writes the
primer's dataref.

## In X-Plane

**VERIFY** which dataref the X-Plane 172 uses for the
primer with DataRefTool while working the primer in the virtual cockpit.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/primer&v=out"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_out_dark.png"><img alt="out" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_out.png"></picture></a><br><sub>out</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/primer&v=in"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_in_dark.png"><img alt="in" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_in.png"></picture></a><br><sub>in</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/primer&v=section"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_section_dark.png"><img alt="section" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_section.png"></picture></a><br><sub>section</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/primer&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_front.png"></picture></a><br><sub>front</sub></td>
</tr></table>

---

← [Switches](switches.md) · ↑ [Switch panel](README.md) · [Parking brake](../parkbrake/README.md) →
