[Cockpit](../README.md) › [Radio stack](README.md) › KMA 26 audio panel

# KMA 26 audio panel

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_hero_dark.png"><img alt="KMA 26 audio panel: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#radio) · [Source](kma26.scad)

The audio panel at the top of the radio stack: marker lamps, two toggles, the INTERCOM knob, 10 lit audio select buttons and the MIC selector. A Nano on a logic board in a rail socket reads them through a mux and lights the lamps and bars through two shift registers.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, 50 mA plus the lamps | none |

## How it works

The face copies the KMA 26, spread out to the stack's width: at the left
the marker beacon lamps O (blue), M (amber) and I (white), the photocell
(a dummy hole) and the MKR MUTE button; the marker sensitivity toggle
(HI SENS, LO SENS, TEST) and the intercom toggle (PILOT, CREW, ALL); the
INTERCOM knob; the 10 audio select buttons COM1 COM2 COM3 NAV1 NAV2 / MKR
DME ADF AUX MONI, each with its annunciator bar; at the right the MIC
selector (EMG, C1, C2, C3, PA). The model name is lettered, not the
maker's logo.

- **Buttons**: printed gray caps (the labels white, printed in as a
  second colour flush with the front) through the face, held behind the plate by their flange; a post
  presses a 6 x 6 mm tactile switch. The annunciator bar is a slot through
  the cap, its front 1 mm filled with natural (translucent) filament like
  the marker lenses, flush with the cap's front: a 2 x 5 mm rectangular
  LED on the board reaches into a channel in the cap's back and lights it
  evenly, so the bar shows which audio is on (unlit it is a pale bar, not
  an open slit).
- **Marker lamps**: the lenses are printed in their windows with the
  face, in natural (translucent) filament through the whole face, flush
  with its front, the letter a black inlay in its top layers
  (`kma26_face_natural`; the letters are in `kma26_face`, the face's
  black). Behind each, through a window in the plate, is a 3 mm LED of
  its color in its own cell.
- **Knobs**: the real ones are dual concentric (VOL and CREW/PASS; the mic
  selector and PUSH SPKR). X-Plane has no use for the second knob, so
  each is one printed stepped knob shaped like the pair: the INTERCOM knob
  on a 10 kOhm pot (the radio volume), the MIC knob on the KT 76C's 1 pole
  12 way rotary switch, set to 5 positions, every position on its own pin
  (its locating peg in a pocket in the plate's back; its 28.5 mm body
  nearly fills the height, the floor gives way to it).
- **Toggles**: mini toggle switches with a 6 mm bushing, nutted onto the
  face: ON-OFF-(ON) for HI/LO/TEST (TEST springs back), ON-OFF-ON for
  PILOT/CREW/ALL. The middle position is the one with no contact.
- **Inside**: two front perfboards on bosses on the plate back: the
  marker board (the lamp LEDs, the MUTE switch) and the button board (10
  switches, 10 LEDs). The face is laid out on their 2.54 mm grid (buttons
  7 holes apart, rows 5, lamps 3), so every switch and LED sits in its
  holes. The button board (102 x 28 mm) is longer than a 70 x 90 mm
  perfboard, so it is two pieces, snapped through a free hole column
  between COM3 and NAV1: the half holes of both edges make one column
  again, so the grid, and every switch under its cap, runs on. The
  pieces are screwed from the front onto a printed holder behind them,
  ribs in the free columns between the buttons and at the ends, a
  spine along the bottom edge, all clear of the pins (as wide as the
  logic board's socket they start above its rails, so the socket slides
  in under the holder), and two beams
  joining the ribs at the back (at the top and in the middle, 4 mm off
  the board for the solder; the jumper wires leave between them); its end ribs go
  onto the two end bosses with the board. A press in the middle then
  bends the holder, not the thin board, and nothing of the split shows
  on the face. Behind them, in rails like the KX155's driver boards, the
  logic board. Its rails are a socket printed of its own, held by the
  back panel's screws, not part of the body: the button board with its
  LEDs and holder reaches lower than the rails' tops, so it goes in over
  the bare floor first. On the logic board: the Nano, the mux, the two shift registers and
  a 1 kOhm network for each. Jumper wires, soldered on at the front boards
  and the switches, plug onto header pins on the logic board (see
  [Boards](#boards)).
- **Its own board**: the audio panel needs 20 inputs, 13 lamps and a pot,
  more than a Nano has pins. So it runs MobiFlight on an Arduino Nano on
  the logic board, with a
  CD74HC4067 mux for 15 of the inputs and two chained 74HC595 shift
  registers for the lamps; its USB cable leaves through the back panel
  to the powered USB hub. The Connector shows it
  as a board of its own.
- **Size**: 224 x 33 mm (the real 1.30"), 77 mm deep; mounted like the
  KX155s with two M3 screws in each end flange, on top of the stack.

The toggle, pot, rectangular LED and Nano sizes (`tg_*`, `vol_*`,
`bar_led`, `nano_*`) are MEASURE values (guesses until bought), the rotary
switch is the KT 76C's (`rot_*` in `radio.inc.scad`). The pot is the
16 mm WH148 type (`pot_*` in `radio.inc.scad`, from its drawing): its
anti-rotation tab (9 o'clock from the front, pins down, 2 mm out of
its front) sits in a pocket through the plate and a little into the face's
back, its pins are bent 90 degrees backwards at their shoulders. The `assert`s check
that the lettering stays off the buttons, knobs, nuts and screws, and that
the buttons, lamp cells, boards, switches and knobs do not collide.

The stack's standard (one cut-out, faces, flanges, rails and back panels, board drawings) is on the [Radio stack](README.md) page.

## Print

| File | Parts |
|------|-------|
| `kma26.scad` | the KMA 26: body (printed in one piece), face with the marker lamp lenses (three colours), the 10 button caps (one print), MKR MUTE cap, volume and mic knobs, the button board's holder, the logic board's socket |

Print the body front side down in black (`kma26_body`), the back panel
on its outside in black (`kma26_back`), the face front
side up in three colours (`kma26_face` black with the lens letters,
`kma26_face_white` the lettering, `kma26_face_natural` the lenses), the
caps in gray, the MUTE cap in white, the knobs on their
front, the button board's holder (`kma26_holder`) on its back and the
logic board's socket (`kma26_socket`) on its bottom in black.
The button caps are a three colour print: `kma26_buttons` gray,
`kma26_buttons_white` the labels and `kma26_buttons_natural` the bars
(the lenses' natural filament); the mic knob is a two colour print with
`kma26_knob_mic_white` (the pointer line). The STLs of a part are in the
same place; load them into the slicer as one object and give each part
its filament.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | Arduino Nano (ATmega328P, 5 V), female headers, USB cable | MobiFlight board of the audio panel |
| 1 | CD74HC4067 16 channel mux breakout | inputs |
| 2 | 74HC595 + DIP 16 socket | lamp outputs |
| 1 | rotary switch, 1 pole 12 way, 6 mm shaft, with stop washer (RS26 type, 28.5 mm body) | MIC selector |
| 1 | pot 10 kOhm linear, 6 mm shaft | INTERCOM volume |
| 1 | mini toggle switch ON-OFF-(ON), 6 mm bushing | HI SENS / LO SENS / TEST |
| 1 | mini toggle switch ON-OFF-ON, 6 mm bushing | PILOT / CREW / ALL |
| 11 | tactile switch, 6 x 6 mm, 5 mm high | 10 buttons, MKR MUTE |
| 10 | rectangular LED 2 x 5 mm, white | annunciator bars |
| 3 | LED 3 mm: blue, amber, white | marker lamps O, M, I |
| 2 | resistor network, 8 x 1 kOhm isolated, DIP 16 (Bourns 4116R-1-102) | the LEDs' resistors, beside the 595s |
| 2 | perfboard, 2.54 mm grid, 70 x 90 mm | one: marker board (20 x 28 mm) and the button board's two pieces (60 x 28 and 42 x 28 mm); the other: logic board (75 x 50 mm); cut to size |
| 2 | female header 1 x 15 | the Nano onto the logic board |
| 41 | male header pin (cut from strips) | the logic board's jumper pins |
| 41 | female Dupont jumper wire, 20 cm | one plug cut off, that end soldered onto a front board, toggle, pot or switch lug |
| 4 | M3 x 10 pan head screw + nut | face flanges onto the sheet |
| 6 | M3 x 8 pan head self tapping screw | back panel (body corners, socket) |
| 5 | M2 x 6 pan head self tapping screw | marker board onto its bosses, button board onto the holder's ribs, each through a grid hole drilled out to 2.4 mm |
| 2 | M2 x 10 pan head self tapping screw | the holder's end ribs and the button board onto the end bosses, from the back |

## Assembly

Button caps and the MUTE cap in from the back. Build the boards
as drawn (see [Boards](#boards)), the LEDs standing on the board, the
button board in its two pieces, its GND wires crossing the ribs (and the
cut) at the height of the ribs' notches; drill out the front boards'
screw holes (the grid holes marked M2) to 2.4 mm. Screw the two pieces
onto the holder from the front (M2 x 6), butted at the cut, then the
marker board onto its bosses and the holder with the button board onto
the end bosses from the back, over the bare floor (M2 x 10 in the end ribs' counterbores); bring the marker board in a little right of its place, past the back panel's left corner bosses. Bend the pot's pins 90 degrees
backwards at their shoulders. Toggles, pot and rotary switch
through the plate from the back (the rotary switch a little left of its
place past the right corner bosses: it just fits the height), the face onto the plate's front, nuts
on the front (they clamp the face). The socket onto the floor, its
front bar under the holder's back, the logic board into its rails,
wiring, the USB cable's mini plug through the back panel's slot and
into the Nano, the back panel screwed on (into the body's corners and
the socket's two bosses, which hold the socket). Turn the rotary
switch fully left (EMG) and press the MIC knob on pointing at EMG, then
the INTERCOM knob. Into the sheet over the KX155s.

## Wiring

Everything goes to the Nano on the logic board; switches to GND
when active, like everywhere in the cockpit:

| Signal | Nano pin | MobiFlight device |
|--------|---------------|-------------------|
| mux SIG | D2 | (its data pin) |
| mux S3..S0 | D3, D4, D5, D6 | *Multiplexer* (S0 on D6, S3 on D3) |
| MIC EMG, C1, C2, C3, PA (the rotary switch's common to GND) | A1, A2, A3, A4, A5 | 5 *Buttons* |
| 74HC595 DATA, CLOCK, LATCH | D12, D13, A0 | *Shift Register*, 2 chained |
| INTERCOM pot wiper (pot between 5 V and GND) | A7 (analog only) | *Analog input* |

Mux channels: C0..C9 the buttons COM1, COM2, COM3, NAV1, NAV2, MKR, DME,
ADF, AUX, MONI; C10 MKR MUTE; C11 HI SENS, C12 TEST; C13 PILOT, C14 ALL
(LO SENS and CREW are the middle positions, no contact); C15 free. Shift
register outputs: the first chip's Q0..Q7 are the bars of COM1..ADF, the
second's Q0..Q4 the bars of AUX and MONI and the lamps O, M, I; Q5..Q7
are free. Each LED's anode goes through its 1 kOhm resistor to its 595
output, the cathode to GND. White and blue LEDs are dim on 1 kOhm: take
the 470 Ohm network (4116R-1-471), not lower (a 595 gives about 70 mA in
all).

D0 and D1 are the Nano's USB serial, D7..D11 and A6 are free (A6 and A7
are analog only; the Connector numbers A0..A7 as 14..21). The MIC switch
is on A1..A5 so its header pins sit beside them. D13 also drives the
Nano's own LED, which flickers with the shift register clock. In the
Connector, flash the Nano with the MobiFlight firmware like the others (it
tries both bootloader speeds, so old bootloader clones work too). The
Nano firmware takes up to 18 buttons, 6 multiplexers, 6 shift registers
and 8 analog inputs, but has little memory for the configuration: keep
the device names short (EMG, C1, VOL, LAMPS, MUX); the panel then uses
about a third of it.

### Boards

The three perfboards as built (views of `kma26.scad`, drawn from the
lists the model uses: `bt_parts`, `mk_parts`, `lg_parts`; the drawings
read as described in [Boards](README.md#boards)).

The front boards, seen from the front (the parts' side): each switch's
diagonal legs are the switch (the signal top left, GND bottom right; the
other two are joined to them inside), each LED's anode left. A blue ring
is where a jumper wire is soldered on (on the back, to the lead), its
other end's plug onto the logic board's header pin of that name; one GND
jumper a board. Behind the lamp cells (red) nothing but the LEDs may be
on the front: the cell walls come within 0.3 mm of the board. On the
button board the red areas are the holder's ribs and spine on the back:
keep wires off them, except across a rib through its notch at the upper
switches' GND row (the drawing draws wires straight). The dashed line
is the cut: snap the board through that hole column.

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=button_board"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_button_board_dark.png"><img alt="button board" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_button_board.png"></picture></a>

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=marker_board"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_marker_board_dark.png"><img alt="marker board" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_marker_board.png"></picture></a>

The logic board, from above, the front edge at the bottom: the Nano on
female headers in the middle (its jack at the back), the mux breakout
on its pins right of it, turned so its control pins run along the Nano's
digital row (its pin rows, `mux_*` in `radio.inc.scad`, are guesses:
check them against yours first), the two 74HC595s on the left, each in
a socket with its network beside it (Q1 to Q7 bridged across, Q0 a
wire), the first turned round. Every pin that can be is bridged over a
free column instead of wired: the mux's SIG, S3..S0 to D2..D6, the mux
inputs' header pins (along the right edge, with the toggles' GND) to
their channels, and the pot's and the MIC switch's (left of the Nano) to
its analog row. The LEDs' header pins are along the front and back
edges (each bridged to its resistor), with the front boards' GND. The rails cover the
outer columns (red).

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=logic_board"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_logic_board_dark.png"><img alt="logic board" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_logic_board.png"></picture></a>

The toggles, the pot and the MIC switch get their jumpers soldered onto
their lugs: each toggle's middle lug to its GND pin, the outer ones to
HI SENS and TEST (PILOT and ALL), which lug is which by the lever (check
with a meter); the pot's ends to 5V and GND (VOL turns up clockwise), its
wiper to VOL; the MIC switch's common to its GND pin, positions 1..5 to
EMG..PA.

## In X-Plane

Check the names in DataRefTool; the audio panel datarefs are among
`sim/cockpit2/radios/actuators/`:

| Control | Dataref / command |
|---------|-------------------|
| COM1, COM2, NAV1, NAV2, ADF, DME, MKR buttons | `sim/audio_panel/monitor_audio_com1`, `_com2`, `_nav1`, `_nav2`, `_adf1`, `_dme`, `_mkr` (toggle) |
| Their bars | `audio_selection_com1`, `_com2`, `_nav1`, `_nav2`, `_adf1`, `audio_dme_enabled`, `audio_marker_enabled` |
| MIC EMG, C1 / C2 | `audio_com_selection` = 6 (COM1) / 7 (COM2); EMG is COM1 like in the real one |
| Lamps O, M, I | `sim/cockpit2/radios/indicators/outer_marker_lit`, `middle_marker_lit`, `inner_marker_lit`, or the TEST input pressed |
| HI / LO SENS | X-Plane's marker sensitivity, if your version has it |
| INTERCOM VOL | `sim/operation/sound/radio_volume_ratio`, transform `$/1023` |
| COM3, AUX, MONI, MKR MUTE, PILOT/CREW/ALL, C3, PA | nothing in the 172; COM3, AUX and MONI can toggle a MobiFlight variable that lights their bar |

For TEST, the button sets a MobiFlight variable while it is held, and
each lamp's output shows the lit dataref or that variable (a config
reference). Blank the bars and lamps while the avionics are off
(`sim/cockpit2/switches/avionics_power_on`, a precondition).

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_exploded.png"></picture></a><br><sub>exploded</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_back.png"></picture></a><br><sub>back</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=inside"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_inside_dark.png"><img alt="inside" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_inside.png"></picture></a><br><sub>inside</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=section"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_section_dark.png"><img alt="section" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_section.png"></picture></a><br><sub>section</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=parts"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_parts_dark.png"><img alt="parts" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_parts.png"></picture></a><br><sub>parts</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=button_board"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_button_board_dark.png"><img alt="button board" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_button_board.png"></picture></a><br><sub>button board</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=marker_board"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_marker_board_dark.png"><img alt="marker board" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_marker_board.png"></picture></a><br><sub>marker board</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kma26&v=logic_board"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kma26_logic_board_dark.png"><img alt="logic board" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kma26_logic_board.png"></picture></a><br><sub>logic board</sub></td>
</tr></table>

---

← [NAV indicator](../instruments/cdi.md) · ↑ [Radio stack](README.md) · [KX155 NAV/COM](kx155.md) →
