[Cockpit](../README.md) › [Yoke](README.md) › Control lock

# Control lock

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/lock"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/lock_hero_dark.png"><img alt="Control lock: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/yoke/lock_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/lock)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#yoke) · [Source](lock.scad)

The 172's control lock: a steel pin with a red flag, through a collar on
the panel into a hole in the control tube. It holds the wheel level and
in the middle of its travel while the rig is off, so the
[force feedback base](ffb.md) always wakes up centred.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | none | none | none |

## How it works

The VPforce motors' encoders are absolute within one motor turn only,
and each axis takes 2.1 turns over its travel, so the controller must
wake up at the centre its encoders were aligned to (both near 2048) to
count the turns right (see *Homing* in
[Force feedback base](ffb.md#how-it-works)). So the lock holds the
wheel exactly there: roll level and pitch exactly in the middle of its
travel, not wherever the wheel happens to be. The lock makes that a
habit, as in the airplane: it goes in before the rig is switched off and
comes out after it is switched on, before the first flight.

- **Collar:** in front of the yoke sheet round the column hole. A flange
  (62 mm) lies on the sheet, a spigot in the hole centres it, a ring goes
  round the tube and a boss on its top holds the pin's bore, vertical,
  down to the tube's top. The bore is also the drill's guide.
- **Bracket:** behind the sheet, from the sheet down to the desk part's
  front rail: a plate round the tube and a foot over the rail's top, two
  M5 into T-nuts in its top slot. Four M3 through the flange and the
  sheet, self tapping into the plate, clamp the sheet between them. So
  the pin's force goes collar, screws, bracket, rail, and not into the
  sheet, which is loose at its bottom edge.
- **Pin:** a 6 x 36 mm steel rod pressed and glued into a printed handle.
  The flag is glued into a slot in the handle's left side and points
  left, under the six-pack's lower row and under the HI's knobs (the
  frame checks both).
- **The hole in the tube:** blind, 2.5 mm into the tube's 5 mm wall at
  its full diameter, the drill's point 0.7 mm short of the bore, so the
  wheel's USB cable inside stays safe.

What it holds (checked by the build, the numbers in its echo): the
base's peaks, which the motors could push against it with if it is
forgotten (7.6 N·m roll, 149 N pitch). Roll puts 608 N across the pin
(41 MPa on the tube's hole, 7 MPa on the boss, 50 MPa bending in the
pin); pitch tips the bracket over the rail's front edge, which the
foot's M5 take (6 MPa under the washers). The foot's clamp holds 9 N·m
against the roll by friction. Forcing the locked wheel by hand is abuse,
as in the airplane.

**USB:** none; the lock has no electronics.

## Print

### Parts

| File | Parts |
|------|-------|
| `lock.scad` | `collar`, `bracket`, `handle`, `face` (the flag) and `face_white` (its lettering) |

All print without supports in the orientations of their STLs, in PETG:
the collar on its front face, the bracket on its face to the sheet, the
handle upright. The collar, bracket and handle are dark grey; the flag is
red, front up, with its lettering in white raised 0.6 mm on it. The
collar and the bracket print with 4 walls and 40 % infill, as the
checks assume (`print_allow`, the force feedback base's).

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | steel rod 6 mm, 36 mm (the parking brake's rod) | the pin |
| 4 | M3 x 16 self tapping screw | the collar through the sheet into the bracket |
| 2 | M5 x 10 button head screw, DIN 125 washer, T-nut | the bracket's foot onto the front rail |
| | CA glue | the pin and the flag into the handle |
| | 6 mm drill with a depth stop | the hole in the tube |

## Assembly

1. Print. Chamfer the pin's lower end lightly, press it into the
   handle's bore and glue it; glue the flag into the handle's slot,
   lettering to the front.
2. Drill the collar's four flange holes through the yoke sheet, the
   collar's spigot in the column hole and its boss straight up (or mark
   them from the collar).
3. Slide two T-nuts into the front rail's top slot. Hold the bracket
   behind the sheet, the tube through both, and screw the collar on
   through the sheet into the bracket (M3 x 16). Bolt the foot down
   (M5 x 10 with washers).
4. Align the base's encoders with the centre first (step 12 of the
   [force feedback base](ffb.md#assembly)). Power it on with the wheel
   level and the carriage exactly in the middle of its travel, check
   both axes read 0 in the VPforce Configurator, then switch it off and
   hold the wheel there: the hole must be drilled exactly at this
   centre, in pitch as in roll.
5. Drill through the boss's bore into the tube's top, 6 mm, to the
   depth in the build's echo (16.5 mm from the boss's top), with the
   bore as the guide. Deburr the hole and blow the chips out of the
   collar.
6. Put the pin in: the wheel must not move in roll or pitch. From now
   on, the lock goes in before the rig is switched off.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/lock&v=main"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/lock_main_dark.png"><img alt="main" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/lock_main.png"></picture></a><br><sub>main</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/lock&v=side"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/lock_side_dark.png"><img alt="side" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/lock_side.png"></picture></a><br><sub>side</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/lock&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/lock_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/lock_back.png"></picture></a><br><sub>back</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=yoke/lock&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/yoke/lock_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/yoke/lock_exploded.png"></picture></a><br><sub>exploded</sub></td>
</tr></table>

---

← [Power supply](psu.md) · ↑ [Yoke](README.md) · [Rudder pedals](../pedals/README.md) →
