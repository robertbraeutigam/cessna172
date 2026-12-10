[Cockpit](../README.md) › [Switch panel](README.md) › Primer

# Primer

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/primer"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_hero_dark.png"><img alt="Primer: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=switchpanel/primer)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#switchpanel) · [Source](primer.scad)

The push-pull primer with its twist lock, read by a linear
pot. It is a separate 47 x 47 mm panel left of the ignition, centered
on its key's height, in its own cut-out in the sheet.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, under 50 mA | none |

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
- **Nano:** the primer's own Arduino Nano reads the pot. It sits in the
  shared holder on a tail of the bracket's spine behind the rear wall,
  beside the rod's end, its USB jack backwards (see [Wiring](#wiring)).

The bracket is beside the rod towards the pilot's right, about 49 x 26 mm
across (it reaches about 38 mm to the side of the rod, its walls 11 mm to
the other side over the tube) and 149 mm long with the Nano's tail. With
the knob in, the rod ends about 193 mm behind the panel and the USB plug
about 227 mm, under the ignition and clear of the frame's upright and
brace. The bracket is wider than the cut-out, so it goes on from behind
the sheet.

## Print

Printed: `primer_panel.stl` (front side down), `primer_face.stl` (front
side up, two colours: its label, white letters standing out of its
front, is `primer_face_white.stl` in the same place, load both as one
object with two parts), `primer_knob.stl` (the head, front down), `primer_stem.stl`
(on its lug end), `primer_bracket.stl`
(on its spine, the Nano's holder up), `primer_strap.stl` (2x),
`primer_carrier.stl`, `primer_nano_keeper.stl` (flat).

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
| 1 | Arduino Nano (ATmega328P, 5 V, mini USB) | MobiFlight board of the primer |
| 1 | mini USB cable, long enough to the powered USB hub | the Nano to the PC |
| 1 | M3 x 8 button head self tapping screw | the Nano's keeper |
| - | 3 wires | pot to the Nano |

The pot's travel (`pot_travel`) is measured: 60 mm, so the 45 mm stroke
uses the middle three quarters of it (the build fails if the stroke comes
within 4 mm of the travel). **MEASURE:** the pot's slider ear (`pot_ear`)
and the spring you pick (`pop_spring_od`, `_id`, `_len`, `_solid`): it
has to fit over the rod and on the collar, and it must not go solid
before the knob is in; the bracket gets longer for a longer spring. A
stiffer spring pops harder, the pot slider's friction works against it.

## Assembly

1. On the bench: drop the Nano into its holder on the bracket's tail and
   screw its keeper on. Solder three wires to the pot and, through the
   hole in the rear wall, to the Nano (see [Wiring](#wiring)); it can be
   tested in the MobiFlight Connector now.
2. Push the panel through its
   cut-out, the face in front of it, and screw the flange onto the sheet.
3. From behind: put the knob's stem into the tube, the lug in the keyway,
   and push it in until its front end comes out of the face. Push the
   knob head onto it from the front, the flats lined up (the screw holes
   then line up too).
4. Screw the bracket onto the end of the tube (hex key through the holes
   in its rear wall).
5. Put the pot onto its stands and screw the straps on.
6. Push the rod in from the back: through the rear wall, the spring, a collar, the
   carrier (its slot over the pot's ear), the other collar, the front wall
   and into the stem up to the head's front wall, and screw the knob screw
   through the head and the stem onto the rod.
7. With the knob out, slide the carrier to where the ear is 22.5 mm
   (`stroke / 2`) in front of the pot's middle, and tighten the collars
   against it so the rod still turns.

## Wiring

The Nano lies in its holder (the shared one of
[`lib/nano.inc.scad`](../lib/nano.inc.scad)) on the inside of the spine's
tail, behind the rear wall, component side towards the rod, its USB jack
backwards. It drops in between the holder's walls; the stops beside the
jack take the plug's pull, the stop at its far end the plug's push, and
the keeper screwed down over its far end (one screw, tightened until the
board sits firmly) holds it down, so plugging the cable in and out does
not move it. The USB cable (`usb_plug` in
[`lib/usb.inc.scad`](../lib/usb.inc.scad), measure it) leads back and off
to the hub; the primer has no other cable.

The pot's three wires go from its solder tabs through the hole in the
rear wall to the Nano:

| Nano pin | To |
|----------|----|
| 5V | pot, end tab |
| GND | pot, other end tab |
| A0 | pot wiper |

Which end goes to 5 V decides the direction; swap them, or invert the
range in the MobiFlight Connector.

**USB**: one port on the powered USB hub. The Nano and the pot take
under 50 mA.

## MobiFlight

It is a board of its own in the MobiFlight Connector (name it
"Primer"): an analog input on A0 that writes the primer's dataref.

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
