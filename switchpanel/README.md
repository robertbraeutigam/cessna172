[Cockpit](../README.md) › Switch panel

# Switch panel

The lower left switch panel of the 172N.
Similar in function to the Saitek Switch Panel, but it should look as close
to the real panel as possible. Every switch position is a raw input for
MobiFlight, active low, like a switch to GND. Its members are the switch
row and the primer. They share the panel standard (`panel.inc.scad`)
with the [ignition](../ignition/README.md); each has an Arduino Nano of
its own.

<table><tr></tr><tr>
<td align="center" width="25%"><a href="switches.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_thumb_dark.png"><img alt="Switches" width="180" src="https://robertbraeutigam.github.io/cessna172/switchpanel/switches_thumb.png"></picture></a><br><b><a href="switches.md">Switches</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="primer.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_thumb_dark.png"><img alt="Primer" width="180" src="https://robertbraeutigam.github.io/cessna172/switchpanel/primer_thumb.png"></picture></a><br><b><a href="primer.md">Primer</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr></table>

## How it works

It is two panels, printed separately and mounted side by side: the
[ignition](../ignition/README.md) on the left, a component of its own
([`ignition/`](../ignition/README.md)), and the switch row. Their basics are in `panel.inc.scad`, which is
in both directories (keep the copies identical): both are 3 mm thick,
with the same rim, flange, mount holes and lettering. The back of each
panel is 80 mm high (`panel_h`), closed by an 8 mm rim, and goes through a
hole in the cockpit sheet ([frame](../frame/README.md)); a 10 mm face flange
(`flange_w`) all round sits on the sheet and is screwed to it with M3
screws, nuts behind the sheet; the face is 3 mm in front of the sheet.

The whole switch panel hangs below the desk top, in the frame's lower
panel (see [Cockpit frame](../frame/README.md)). The ignition is level
with the switch row (the frame's `switch_ign_rise`, as high as its back
clears the desk's underside, which sets the switch row too), with the [primer](primer.md) left of
it at its key's height: a third, small panel of its own (`primer.scad`)
with its own hole in the sheet. The X-Plane 172N has the primer under
the key, but there it was the lowest hole and set the lower panel's
bottom over the pilot's knees. So the two panels are
separate, each with its own hole and its flange all round, their faces
2 mm apart (20 mm of sheet between the holes). `panel.inc.scad`
takes the height of the back as a parameter for it.

## Hardware

### Nano

The ten switches go to one Arduino Nano running MobiFlight on the back of
the switch panel, each on a pin of its own. One USB cable runs from it
to the powered USB hub (see [Connections](../README.md#connections)), so
the switch row can be tested on its own with nothing but that cable. The
[ignition](../ignition/README.md), the [primer](primer.md) and the
[parking brake](../parkbrake/README.md) have Nanos of their own.

**USB**: one port on the powered USB hub, the Nano about 20 mA (the
switches take nothing: they pull pins with internal pull-ups to GND),
under 50 mA.

The Nano sits in the shared holder of
[`lib/nano.inc.scad`](../lib/nano.inc.scad) on a small printed carrier
plate (`switches_carrier.stl`, printed plate down), component side out,
its USB jack to the right, without screws through the board (M2 screws do
not go through its 1.8 mm holes). It drops straight down into a pocket,
wires and all: walls with ledges along its long edges (2.2 mm higher than
the board, outside the pin rows' solder), two stops beside the plug at
the jack end and one at the far end. A printed keeper
(`switches_nano_keeper.stl`, printed flat) lies across the far end (over
the ICSP pads, which stay unsoldered) between the walls and is screwed
down past it with one M3 x 8 button head self tapping screw; it stands
0.3 mm over its seat, so tightening the screw bends it onto the board and
sets how hard it holds. A cable pulled out pulls the board against the
stops beside the plug, one pushed in against the far stop, and the clamp
keeps either end from lifting, so the cable plugs in and out without
moving the Nano. The walls are tight on purpose (`nano_rail_clear`,
0.15 mm a side): measure your Nano's width (`nano_board`), clones differ.
The carrier is a part of its own, screwed with two M3 x 8 self tapping
screws onto two bosses on the panel back (one beyond the holder's far
end, one beyond the plug), in the strip behind the breaker labels, on
the left (pilot side) half. `assert`s check that the carrier clears the switches and fits
inside the rim, that its right screw is beyond the plug and its left one
clear of the keeper's, and that the plug clears the plate.

**MEASURE**: the USB plug (`usb_plug`: width, height and length with its
strain relief, the carrier's right screw sits beyond it) and the cable
(`cable_d`, 4 mm), the shared ones of
[`lib/usb.inc.scad`](../lib/usb.inc.scad). The Nano's values, pinout and holder
are in [`lib/nano.inc.scad`](../lib/nano.inc.scad) (`nano_*`), shared by
every component; its mounting holes (`nano_holes`, `nano_hole_d`)
are the official Nano's (1.8 mm, 40.64 x 15.24 mm, in line with the pin
rows), only drawn in the views.

## Wiring

Every input is wired like a switch to GND (active low, as MobiFlight expects):

- **Toggle, 2 pin:** one lug to GND, the other to its Nano pin. Mount it so
  it is ON with the lever up.
- **Toggle, 6 pin:** use one pole. Its middle lug (common) goes to GND, the
  bottom lug to the Nano pin: lever up (ON) connects the common to the
  bottom lug. Check with a multimeter.
- **Rocker:** the two pins of each rocker that close when it is ON; one to
  GND, the other to the Nano pin.
So on the switch panel: one GND wire daisy chained over all 10 switches to
a GND pin of the Nano (it has two), and one signal wire from each switch
to its pin, soldered straight into the board.

### Inputs

| Pin | Input | Pin | Input |
|-----|-------|-----|-------|
| D2 | MASTER ALT | D7 | TAXI |
| D3 | MASTER BAT | D8 | NAV |
| D4 | PITOT HEAT | D9 | STRB |
| D5 | BCN | D10 | AVIONICS BUS 1 |
| D6 | LAND | D11 | AVIONICS BUS 2 |

The switches are in label order (the `groups` order, `switch_pins`); D13
is not used (its LED pulls an input down), D12 and the analog pins are
free.

## MobiFlight

Flash the Nano with the MobiFlight firmware in the Connector and give it a
name (*Switch panel*). Every switch is a *Button* with the Nano's internal
pull-up (the wires stay on the panel, they are short): a toggle or rocker
sets its dataref to 1 on press and to 0 on release. Test it on the bench
with one switch on the Nano before soldering all of them.

---

↑ [Cockpit](../README.md)
