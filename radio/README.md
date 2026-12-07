[Cockpit](../README.md) › Radio stack

# Radio stack

The KMA 26 audio panel at the top, two KX155 NAV/COM
radios (COM1/NAV1, then COM2/NAV2) and the KT 76C transponder at the
bottom, stacked in one cut-out of the panel sheet like the real stack.
Every unit has an Arduino Nano of its own running MobiFlight, with a USB
cable out of its back panel to the powered USB hub (see
[Connections](../README.md#connections)), so each one is tested on
its own: four ports on the powered USB hub. Each unit takes about 50 mA
for its Nano and, with the MAX7219 digits at low brightness, some tens
to a hundred mA for its display and lamps. All units are 224 mm wide (`unit_w`, the KX155's
width), each has its real height: the stack is 33 + 2 x 50.8 + 41.9 =
176.5 mm high.

<table><tr></tr><tr>
<td align="center" width="25%"><a href="kma26.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_thumb_dark.png"><img alt="KMA 26 audio panel" width="180" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_thumb.png"></picture></a><br><b><a href="kma26.md">KMA 26 audio panel</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="kx155.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kx155_thumb_dark.png"><img alt="KX155 NAV/COM" width="180" src="https://robertbraeutigam.github.io/cessna172/radio/kx155_thumb.png"></picture></a><br><b><a href="kx155.md">KX155 NAV/COM</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
<td align="center" width="25%"><a href="kt76c.md"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_thumb_dark.png"><img alt="KT 76C transponder" width="180" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_thumb.png"></picture></a><br><b><a href="kt76c.md">KT 76C transponder</a></b><br><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture></td>
</tr></table>

## How it works

The boards behind the face (the KX155's and KT 76C's MAX7219s, the KMA
26's and KT 76C's logic boards) slide into rails on the floor from the
back: each rail is a block with the slot for the board's edge cut into
its side and closed on the outside (between two boards a slot on each
side of a 2 mm core), with a stop across their front ends. In the
KMA 26 and the KT 76C the rails are a socket of their own
(`<unit>_socket`), held by the back panel's screws: their front boards
reach lower than the rails, so they go in over the bare floor first. A back
panel, a print of its own (`<unit>_back`, black, its outside on the
bed), closes every unit: M3 x 8 self tapping screws into bosses in
the top corners and on the outer rails' ends (the KMA 26: and in the
bottom corners), a lip inside the top wall,
vent slots, a slot for the mini USB plug, and on its inside a stop bar
between each board's rails up to the board's back edge, so the boards
cannot slide out backwards. Thread the cable's mini plug through its
slot from behind before plugging it into the Nano; a pull on the cable
then unplugs it rather than moving the board.

The frame (`frame/`) cuts the stack's one cut-out in the middle of its
radio sheet, as high as the stack with the audio panel on top
(`stack_units_h`).

## Print

Every unit's body is one print, black, front side down. Its face is a
print of its own, 1 mm thick, black, front side up, the lettering white
letters standing 0.6 mm out of its front (`label_raise`), no paint: the
second colour is only in the top layers, on solid black, so even the
2 mm letters print (on the bed, as flush inlays, they did not). The face
and its lettering are two STLs in the same place (`<unit>_face` and
`<unit>_face_white`); load both into the slicer as one object with two
parts and give each its filament. The face goes onto the plate's front,
clamped by the four mount screws and the nuts of everything nutted
through it. The small parts with lettering (button caps, flip caps,
pointer knobs) are two colour prints too, their labels flush with their
front, printed front side down; their letters are at least 2.6 mm high
(`btn_text_min`, the KMA 26's, checked), the smallest that print there.
The font's strokes are made `label_bold` thicker on each side (and the
letters spaced out to keep their gaps), about 0.6 mm instead of 0.4, so a
0.4 mm nozzle can lay them. For the caps, set elephant foot compensation
to 0 in the slicer (it shrinks the first layers, where their labels
are), the first layer's line width to about 0.42 mm, and use the Arachne
wall generator.

| File | Parts |
|------|-------|
| `radio.inc.scad` | the stack's standard: unit width, KX155 height, face, end flanges and mount holes, the 7 segment digit sizes, lettering; the parts the units share (tactile switch, MAX7219 board, rotary switch, 3 mm LED, bosses, knob shapes), the perfboard machinery and the board holders |

## Wiring

### Boards

Every unit's perfboards are drawn as built, as views of its `.scad`
file, from the lists the model uses (see each unit's *Boards*: [KMA 26](kma26.md#boards),
[KX155](kx155.md#boards), [KT 76C](kt76c.md#boards)). The wiring of
the back is drawn through the board: a grey bar is a solder bridge (or a
bit of tinned wire) between holes in a line, a thin line an insulated
wire, run as you like (black GND, red 5 V, green signals). The build
checks that every part is on its holes, no hole is used twice, the parts
do not run into each other, every net is in one piece, and that every
jumper from a front board has its header pin on the logic board and the
other way round, and that each screw is in a grid hole with the four
holes beside it free (its head and its boss cover them).

No board is bigger than a 70 x 90 mm perfboard (`pb_sheet`, checked):
boards that need not be one are separate (the KX155's digit boards, one
per frequency), and a longer board with buttons (the
[KMA 26](kma26.md)'s button board, the [KT 76C](kt76c.md)'s front board)
is cut into pieces through free hole columns, snapped so the half holes
of both edges make one column again and the grid runs on. The pieces are
screwed from the front onto a printed holder behind them: ribs touching
the board's back where it has no pins (a notch where wires cross),
beams standing off the board for the solder (the jumper wires leave
between them), its mounts on bosses on the plate with the board, so a
press on a button bends the holder, not the thin board. In the drawings
the holder's ribs are red and the cuts dashed; the build checks that
the cuts are through free columns, the ribs and beams stand on no pin and
every screw is in a rib.

---

↑ [Cockpit](../README.md)
