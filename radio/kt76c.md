[Cockpit](../README.md) › [Radio stack](README.md) › KT 76C transponder

# KT 76C transponder

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_hero_dark.png"><img alt="KT 76C transponder: click to explore it in 3D" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_hero.png"></picture></a>

**[Explore in 3D](https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c)** · [STLs and prints](https://robertbraeutigam.github.io/cessna172/#radio) · [Source](kt76c.scad)

The transponder at the bottom of the radio stack: flight level and squawk code in red 7 segment digits, stencil annunciators lit by LEDs, code buttons and the function selector. Its Nano on a logic board in floor rails reads the 16 inputs through a mux.

| Status | Board | USB | Prints |
|---|---|---|---|
| <picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/status/designed-dark.svg"><img alt="Designed" src="https://robertbraeutigam.github.io/cessna172/status/designed.svg"></picture> | Arduino Nano, own | 1 port, 50 mA plus the lamps | none |

## How it works

The face copies the KT 76C: the IDT button at the top left, the display
window, along the bottom the code buttons 0..7, CLR and VFR, and at the
right the function selector knob: OFF, SBY, TST, ON, ALT.

- **Display**: like the real one, the flight level on the left, marked
  FL (pressure altitude in hundreds of feet: FL 045 is 4500 ft at 1013
  hPa), the squawk code on the right and the annunciators between them:
  R (reply) over FL at the left end, ALT, ON, GND and SBY in the middle.
  X-Plane has the pressure altitude as a dataref
  (`sim/flightmodel2/position/pressure_altitude`, feet, read only), so
  MobiFlight can show it (see In X-Plane below).
- **Digits**: the KX155's red 0.28" 7 segment modules: the flight level
  is one 3 digit module, the code two (the second module's last two
  digits are behind the face), 7 digits on one MAX7219.
- **Annunciators**: the words are cut through a printed black display
  mask behind the red filter, as stencil letters (thin bridges hold the
  middles of A, O, D, B and R). Each word has its own cell in the mask
  with a 3 mm red LED behind it, on its own Nano pin. The mask also has
  the openings the digit modules sit in, and it is clamped between the
  filter and the front board.
- **Buttons**: printed caps (cream or white, the labels black, printed in
  as a second colour flush with the front) through the face, held behind the plate by their
  flange, a post on their back presses a 6 x 6 mm tactile switch.
- **Function selector**: a 1 pole 12 way rotary switch with its stop
  washer set to 5 positions (30 degrees apart), nutted onto the face,
  the locating peg on its body's front in a pocket in the plate's back
  (a radial slot right of the shaft, so it need not be measured exactly),
  every position on its own mux input, so the sim always follows the
  knob. The printed knob has a white pointer line, a second colour flush
  with its front.
- **Inside**: one front board, L shaped (its lower strip runs under the
  rotary switch to CLR and VFR), carries the digit modules, the LEDs and
  all 11 tactile switches. At 201 mm it is longer than a 70 x 90 mm
  perfboard, so it is three pieces (90, 56 and 56 mm), cut through free
  hole columns between buttons 4 and 5 and between the code's two
  modules: the half holes of both edges make one column again, so the
  grid runs on and nothing of it shows on the face. The pieces are
  screwed from the front onto a printed holder behind them, like the
  [KMA 26](kma26.md)'s: ribs between the buttons and pads around the
  bosses touching the board's back where it has no pins, three beams
  standing 4 mm off it for the solder (the jumper wires leave between
  them), the wires across the ribs through notches (GND along the bottom
  row, the segments along the digits' rows). The holder goes onto three
  bosses on the plate back with the board, which clamps the display mask
  against the filter, and its bottom beam rests against the socket's
  front, so a press on a button goes into the socket and the back panel,
  not into the thin board. The board's and the holder's top left corner
  is cut off (no pins there): the back panel's top left screw boss is in
  its way in from the back. The face is laid out on its 2.54 mm grid: buttons 7
  holes apart, CLR 13 holes from 7, the selector over VFR, the digits
  between two rows, the code's two modules 9 holes apart (a 0.36 mm gap
  between its third and fourth digit), each annunciator LED on a column
  (see [Boards](#boards)). The MAX7219 is the matrix kit board without the matrix
  in rails on the floor, like the KX155's; left of it the logic board with
  the unit's Nano and a mux (see [Wiring](#wiring)). Their rails are a
  socket printed of its own, held by the back panel's screws, not part
  of the body: the front board with its holder reaches lower than the
  rails' tops, so it goes in over the bare floor first. Its USB cable
  leaves through the back panel.
- **Size**: 224 x 41.9 mm (the real height, 1.65"), 77 mm deep; mounted
  like the KX155s with two M3 screws in each end flange.

The rotary switch (`rot_*`) and LED sizes are MEASURE values (the rotary
switch's body and shaft are the bought one's, its peg's place fitted to
it, its bushing and nut guesses). Its 28.5 mm body is nearly as high as the inside, so the top
wall gives way to it (`rot_clearance`, at least 1 mm left). The `assert`s check that the
buttons, the display, the board screws, the rotary switch and the knob
labels do not collide.

The stack's standard (one cut-out, faces, flanges, rails and back panels, board drawings) is on the [Radio stack](README.md) page.

## Print

| File | Parts |
|------|-------|
| `kt76c.scad` | the KT 76C: body (printed in one piece), face (two colours), display mask, the 11 button caps (one print), function selector knob, the front board's holder, the boards' socket |

Print the display mask in black (light must not shine through it), front
side down, so the stencil bridges are in the first layers. The front
board's holder (`kt76c_holder`) prints on its back in black, the socket
(`kt76c_socket`) on its bottom in black. The button
caps and the knob are two colour prints, on their front: each comes with
a second STL in the same place, `kt76c_buttons_black` (the labels) and
`kt76c_knob_white` (the pointer line); load both into the slicer as one
object with two parts and give each its filament.

## Hardware

| Qty | Part | Use |
|-----|------|-----|
| 1 | rotary switch, 1 pole 12 way, 6 mm shaft, with stop washer (RS26 type, 28.5 mm body) | function selector |
| 11 | tactile switch, 6 x 6 mm, 5 mm high | IDT, 0..7, CLR, VFR |
| 3 | 7 segment module, 0.28", 3 digits, common cathode, red (e.g. Lumex LDT-N2804RI) | flight level, code |
| 1 | MAX7219 8x8 dot matrix kit board (without the matrix) | digit driver |
| 1 | Arduino Nano (ATmega328P, 5 V), 2 female headers 1 x 15, mini USB cable | MobiFlight board of the unit |
| 1 | CD74HC4067 16 channel mux breakout | the 16 buttons and selector positions |
| 6 | red LED, 3 mm | annunciators |
| 1 | resistor network, 8 x 1 kOhm isolated, DIP 16 (Bourns 4116R-1-102) | the LEDs' resistors |
| 29 | male header pin (cut from strips) | the logic board's jumper pins |
| 29 | female Dupont jumper wire, 20 cm | to the logic board's pins, one plug cut off, that end soldered on |
| 14 | male Dupont jumper wire, 20 cm | front board to the MAX7219's matrix socket, the same |
| 1 | red transparent acrylic, 2 mm, 137 x 17 mm | display filter |
| 3 | perfboard, 2.54 mm grid, 70 x 90 mm | the front board's first piece (90 x 37 mm); its second and third (56 x 37 mm, turned side by side); the logic board (72 x 50 mm, `lg_board`: the Nano, the mux, the LEDs' resistors) |
| 4 | M3 x 10 pan head screw + nut | face flanges onto the sheet |
| 4 | M3 x 8 pan head self tapping screw | back panel (body's top corners, socket) |
| 5 | M2 x 6 pan head self tapping screw | the front board's pieces onto the holder, each through a grid hole drilled out to 2.4 mm |
| 3 | M2 x 10 pan head self tapping screw | the holder and the front board onto the bosses, from the back |

## Assembly

Filter into its frame on the plate back, button caps in from the back,
display mask onto the filter. Build the boards as drawn (see
[Boards](#boards)), the LEDs sitting on the board, the front board in
its three pieces, the wires across the ribs at the height of the ribs'
notches; drill out its screw holes (the grid holes marked M2) to 2.4 mm.
Screw the pieces onto the holder from the front (M2 x 6), butted at the
cuts, then the holder with the board onto the bosses from the back
(M2 x 10 in the counterbores): the digits go into the mask's openings and
the LEDs into its cells. Rotary switch through the plate from the back, the face
onto the plate's front, nut on the front (it clamps the face). The socket onto the floor,
against the holder's bottom beam, driver board and logic board into its rails,
wiring, the USB cable's mini plug through the back panel's slot and into
the Nano, the back panel screwed on. Turn the switch fully left (OFF) and press the knob
on pointing at OFF. Into the sheet under the KX155s.

## Wiring

The KT 76C has 16 buttons and selector positions, more inputs than its
Nano has pins besides the display and the annunciators, so they go
through a CD74HC4067 mux on the logic board, like the KMA 26's. The
logic board (a perfboard, `lg_board`) lies in rails on the floor left of
the driver board, the Nano on female headers in its middle (USB jack
at the back edge), the mux right of it, the LEDs' resistor network left
of it (see [Boards](#boards)). All inputs go to GND when
active (the mux's SIG has the Nano's internal pull-up). `nano_pins` and
`mux_inputs` in `kt76c.scad`:

| Nano pin | Signal | MobiFlight device |
|----------|--------|-------------------|
| D2 | mux SIG | (its data pin) |
| D3, D4, D5, D6 | mux S3..S0 | *Multiplexer* (S0 on D6, S3 on D3) |
| D7, D8, D9 | MAX7219 DIN, CS, CLK | *LED Module*, 1 module (7 of its 8 digits) |
| A0, A1, A2, A3, A4, A5 | R, FL, ALT, ON, GND, SBY annunciators | 6 *Outputs* (LED anode through its resistor, cathode to GND) |
| 5V, GND | the mux, the MAX7219, the switches' and the rotary switch's common | |

| Mux | Input | Mux | Input |
|-----|-------|-----|-------|
| C0..C7 | code buttons 0..7 | C11 | OFF |
| C8 | CLR | C12 | SBY |
| C9 | VFR | C13 | TST |
| C10 | IDT | C14 | ON |
| | | C15 | ALT |

The mux's EN goes to GND. D10..D13, A6 and A7 are free. On the MAX7219, digits 0..2 are the
flight level (left to right) and 3..6 the code; leave the two hidden
digits of the last module unwired.

### Boards

The front board and the logic board as built (views of `kt76c.scad`,
drawn from the lists the model uses, `kt_front`, `kt_logic`; they read as described in [Boards](README.md#boards)). The front board, seen from the front (the
parts' side), in two halves: each switch's diagonal legs are the switch,
each LED's anode up. The modules share their segment lines (a wire on the
back from pin to pin). A blue ring is where a jumper wire is soldered on
(on the back, to the lead): `A`..`G` (the segments) and `d0`..`d6` (the
digits: the flight level, then the code) with a male plug into the
MAX7219's matrix socket (which hole is which MAX7219 line depends on the
kit board: follow its traces or check with a meter), the others with a
female plug onto the logic board's header pin of that name. The module's
pinout (`dig_pinout` in `radio.inc.scad`) is a guess: check yours. Behind
the display mask (red) only the digits and the LEDs. The other red areas
are the holder's ribs and pads on the back: keep wires off them, except
across a rib through its notches (the bottom row, the digits' rows; the
drawing draws wires straight). The dashed lines are the cuts: snap the
board through those hole columns.

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=front_board_left"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front_board_left_dark.png"><img alt="front board left" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front_board_left.png"></picture></a>

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=front_board_right"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front_board_right_dark.png"><img alt="front board right" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front_board_right.png"></picture></a>

The logic board, from above, the front edge at the bottom, laid out
like the KMA 26's for solder bridges instead of wires: the Nano in the
middle, the mux turned right of it (its pin rows, `mux_*`, are guesses),
its SIG, S3..S0 bridged to D2..D6, the mux inputs' pins (and the
selector's GND) along the right edge bridged to its channels. Left of
the Nano the LEDs' network turned on end, its inputs bridged to A0..A5,
its outputs to the LEDs' header pins (and the front board's GND) along
the left edge; under it the MAX7219's (DIN, CS, GND, CLK, 5V: its input
header), GND and 5V bridged to the Nano, DIN, CS and CLK wired to
D7..D9.

<a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=logic_board"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_logic_board_dark.png"><img alt="logic board" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_logic_board.png"></picture></a>

The selector switch gets its jumpers soldered onto its lugs: the common
to its GND pin, positions 1..5 to OFF, SBY, TST, ON, ALT.

## In X-Plane

| Control | Dataref / command |
|---------|-------------------|
| Code (4 digits, leading zeros) | `sim/cockpit2/radios/actuators/transponder_code` |
| Flight level (3 digits, leading zeros) | `sim/flightmodel2/position/pressure_altitude`, transform `Round($/100,0)`; only while the mode is ALT, blank below 0 |
| Mode, for the annunciators | `sim/cockpit2/radios/actuators/transponder_mode`: 0 OFF, 1 SBY (SBY lit), 2 ON (ON), 3 ALT (ALT and FL), 4 TST (everything lit, 888 / 8888) |
| GND annunciator | ON or ALT and `sim/flightmodel/failures/onground_any` = 1 |
| R annunciator | `sim/cockpit/radios/transponder_light` (reply, and on for the ident) |
| 0..7 | `sim/transponder/transponder_digit_0` .. `_7` (enter the code from the left, like the KT 76C) |
| CLR | `sim/transponder/transponder_CLR` |
| IDT | `sim/transponder/transponder_ident` |
| VFR | set `sim/cockpit2/radios/actuators/transponder_code` to 7000 (1200 in the US) |
| OFF, SBY, TST, ON, ALT | `sim/transponder/transponder_off`, `_standby`, `_test`, `_on`, `_alt` |

The display and annunciators are blank while the mode is OFF (use
preconditions on the mode). Check the names in DataRefTool; the real KT
76C shows dashes or nothing when the encoder's altitude is invalid,
X-Plane's pressure altitude is always valid.

## Views

<table><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=front"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front_dark.png"><img alt="front" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front.png"></picture></a><br><sub>front</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=exploded"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_exploded_dark.png"><img alt="exploded" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_exploded.png"></picture></a><br><sub>exploded</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=back"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_back_dark.png"><img alt="back" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_back.png"></picture></a><br><sub>back</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=inside"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_inside_dark.png"><img alt="inside" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_inside.png"></picture></a><br><sub>inside</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=section"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_section_dark.png"><img alt="section" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_section.png"></picture></a><br><sub>section</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=parts"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_parts_dark.png"><img alt="parts" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_parts.png"></picture></a><br><sub>parts</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=front_board_left"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front_board_left_dark.png"><img alt="front board left" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front_board_left.png"></picture></a><br><sub>front board left</sub></td>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=front_board_right"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front_board_right_dark.png"><img alt="front board right" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_front_board_right.png"></picture></a><br><sub>front board right</sub></td>
</tr><tr></tr><tr>
<td align="center"><a href="https://robertbraeutigam.github.io/cessna172/viewer/?m=radio/kt76c&v=logic_board"><picture><source media="(prefers-color-scheme: dark)" srcset="https://robertbraeutigam.github.io/cessna172/radio/kt76c_logic_board_dark.png"><img alt="logic board" width="200" src="https://robertbraeutigam.github.io/cessna172/radio/kt76c_logic_board.png"></picture></a><br><sub>logic board</sub></td>
</tr></table>

---

← [KX155 NAV/COM](kx155.md) · ↑ [Radio stack](README.md) · [Ignition](../ignition/README.md) →
