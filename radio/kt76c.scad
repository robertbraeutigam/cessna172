// KT 76C transponder: the radio stack's bottom unit
//
// A home cockpit copy of the Bendix/King KT 76C transponder, the bottom
// unit of the radio stack (radio.inc.scad), under the two KX155s and as
// wide as them; its height is the real 1.65". The face copies the real
// one: the IDT button at the top left, the display window, the 0..7 code
// buttons, CLR and VFR along the bottom and the function selector knob
// (OFF, SBY, TST, ON, ALT) at the right.
//
// The display shows like the real one the flight level (pressure altitude
// in hundreds of feet, X-Plane's sim/flightmodel2/position/pressure_altitude)
// on the left, marked FL, the squawk code on the right and the annunciators
// R (reply), ALT, ON, GND and SBY between them. The digits are red 0.28"
// 7 segment LEDs like the KX155's: the flight level is one 3 digit module,
// the code two (the second one's last two digits are behind the face),
// all driven by one MAX7219. The annunciators are words cut through a
// printed black mask behind the red filter (stencil letters: thin bridges
// hold the islands of A, O, D, B, R), each in its own cell with a 3 mm red
// LED behind it on its own Nano pin.
//
// Inside: one front board (L shaped, its lower strip runs under the
// selector switch) carries the digit modules, the annunciator LEDs and the
// 11 tactile switches under the button caps; the face is laid out on its
// 2.54 mm grid (radio.inc.scad, Perfboards). It is longer than a perfboard
// sheet: three pieces, cut through free hole columns between buttons 4
// and 5 and between the code's two modules (kt_cuts), screwed from the
// front onto a printed holder behind them (radio.inc.scad, Board pieces
// and holders): ribs between the buttons and pads around the bosses on
// the board's back, three beams standing off it (the wires across the ribs
// through notches: GND along the bottom row, the segments along the
// digits' rows). The holder goes onto three bosses on the plate back with
// the board and clamps the display mask against the filter; its bottom
// beam rests against the socket's front (its rails' front ends), so a
// press on a button goes into the socket and the back panel. The board's
// and the holder's top left corner is cut off (no pins in it): the back
// panel's top left boss is in its way in from the back.
// The driver and logic boards' rails are a socket printed of its own, not
// part of the body: the front board with its holder reaches lower than
// the rails' tops, so it goes in over the bare floor first; the socket
// then lies on the floor behind it, held by the back panel's screws.
// The selector is a 1 pole 12 way rotary switch with its stop washer set to
// 5 positions, nutted onto the face, its locating peg in a pocket in the
// plate's back. The MAX7219 is the 8x8 matrix kit
// board without the matrix, in rails on the floor like the KX155's.
// Everything goes to an Arduino Nano of its own running MobiFlight, on a
// logic board in rails on the floor like the KMA 26's: 16 buttons and
// selector positions through a CD74HC4067 mux (more inputs than the Nano
// has pins), the MAX7219 and the 6 annunciator LEDs on pins of their own
// (nano_pins, mux_inputs; kt76c.md has the tables). Its USB cable to the
// powered USB hub runs out of the back panel (radio.inc.scad, Back
// panel; its stop bars keep the boards in their rails).
//
// Coordinates: radio.inc.scad (installed: x right, y backwards, z up).
// Printed: the body front side down, the face front side up (its
// lettering white letters standing out of its front, face_white), the
// display mask front side down (black), the front board's holder on its
// back (black), the socket on its bottom (black), the button caps (cream or white,
// the labels black) and the knob (the pointer white) on their front. Two
// colours: each a *_white or *_black STL in the same place as its part
// (on the caps and the knob inlays flush with the front); load both into
// the slicer as one object with two parts and give each its filament.
//
// Parts to buy:
// - 1 rotary switch, 1 pole 12 way (RS26 type), 6 mm shaft, with stop washer (rot_*)
// - 11 tactile switches 6 x 6 mm, 5 mm high (tact)
// - 3 7 segment modules, 0.28", 3 digits, common cathode, red (dig_*)
// - 1 MAX7219 8x8 matrix kit board (drv_board), leave the matrix off
// - 1 Arduino Nano (ATmega328P, 5 V, nano_*) with 2 female headers 1 x 15,
//   a mini USB cable; 1 CD74HC4067 mux breakout (mux_board,
//   mux_*); perfboard for the logic board (lg_board)
// - 6 red LEDs, 3 mm; 1 resistor network 8 x 1 kOhm isolated, DIP 16
//   (Bourns 4116R-1-102), their resistors
// - 1 red transparent acrylic piece, filter_t thick (filter_size)
// - 3 perfboards, 2.54 mm, 70 x 90 mm (pb_sheet): the front board's
//   first piece; its second and third side by side (turned); the logic
//   board
// - 29 male header pins (the logic board's), 29 female Dupont jumper
//   wires and 14 male ones (front board to the MAX7219's matrix socket),
//   20 cm, one plug cut off, that end soldered on
// - M3: 4x M3x10 pan head + nuts (flanges onto the sheet), 4x M3x8 pan
//   head self tapping (the back panel); M2 pan head self tapping, through
//   grid holes drilled out to 2.4 mm: 5x M2x6 (the pieces onto the
//   holder), 3x M2x10 (the holder and the board onto the bosses)
//
// Assembly: filter into its frame on the plate back, button caps in from
// the back, display mask onto the filter. Build the boards as drawn (views
// front_board_left/right, logic_board; digit fronts and LED tips level
// with the mask's back, see the asserts), the front board in its three
// pieces, the wires across the ribs at the notches; screw the pieces onto
// the holder from the front, then the holder with the board onto the
// bosses from the back (the digits go into the mask's openings and the
// LEDs into its cells). Rotary
// switch through the plate from the back, the face onto the plate, nut on
// the front (it clamps the face). Driver board and logic board into their
// rails (the socket onto the floor first, against the holder's bottom
// beam), wiring, the USB cable's mini plug through the back panel's slot
// and into the Nano, the back panel screwed on. Knob on last, pointing at OFF with the switch turned fully left.
// Into the sheet under the KX155s, the 4 screws through the end flanges.

$fn = 64;

include <radio.inc.scad>

explode = 30;

// --- Unit ---
xp_h = 41.9;                 // KT 76C face height, 1.65" (the KT 76A's, which it replaces)

// --- Function selector ---
modes = ["OFF", "SBY", "TST", "ON", "ALT"];
mode_a0 = -135;              // OFF, degrees clockwise from up
knob_z = 26.25;              // its x is the VFR button's (knob_x)
mode_r = 12.5;               // labels' inner end from the knob axis

// --- Buttons ---
btn = [15, 7];               // cap at the face: x, z
btn_out = 2.5;               // in front of the face
btn_flange = [16.9, 9.9, 1.2];  // behind the plate: x, z, thickness
btn_play = 0.2;
btn_r = 1.2;                 // cap corners
btn_text = 3.4;
// The front board's parts are on its 2.54 mm grid (pb), so the face is:
// the buttons between two holes, the digits between two rows, the
// annunciator LEDs (leads up and down) on a column
btn_z = 8;                   // code button row
btn_x0 = 21;                 // button 0
btn_pitch = 7 * pb;          // 0..7, and CLR to VFR
btn_gap = 13 * pb;           // 7 to CLR, a board screw between them
idt_z = btn_z + 7 * pb;      // IDT, over button 0

// --- Display ---
win_x0 = 34;                 // window's left end
win_x1_max = 168;            // its right end at most (it ends on the code, win_x1)
dig_z = btn_z + 7.5 * pb;    // digit center height
win_h = 14;
win_margin = 1.5;            // window beyond the code's last digit
filter_over = 1.5;           // filter beyond the window
lip_w = 1;
code_shown = 4;              // code digits shown; the others are behind the face
ann_size = 2.6;              // annunciator lettering
ann_cell_h = 2 * pb - 0.8;   // cell inside height (the width comes from the word), the walls ann_wall
ann_wall = 0.8;
mask_t = 0.8;                // the mask's front, the words cut through it
bridge_w = 0.5;              // stencil bridges
// Annunciator columns, [top, bottom] word; column 0 is left of the flight
// level, 1 and 2 between it and the code
ann_cols = [["R", "FL"], ["ALT", "GND"], ["ON", "SBY"]];

// --- Body ---
board_dz = 0.5;              // board edge beyond the tactile switches
board_gap = 0.5;             // board to the walls and the rotary switch
lg_board = [72, 50];         // logic board (perfboard) in its rails: x, y; the Nano in the middle, the mux right of it, the LEDs' network left
lg_high = 14;                // the parts on it, above the board
// --- Nano pins and mux inputs, in the order of kt76c.md's tables ---
nano_pins = [["D2", "mux SIG"], ["D3", "mux S3"], ["D4", "mux S2"], ["D5", "mux S1"], ["D6", "mux S0"],
             ["D7", "MAX7219 DIN"], ["D8", "MAX7219 CS"], ["D9", "MAX7219 CLK"],
             ["A0", "R"], ["A1", "FL"], ["A2", "ALT"], ["A3", "ON"], ["A4", "GND"], ["A5", "SBY"]];
mux_inputs = ["0", "1", "2", "3", "4", "5", "6", "7", "CLR", "VFR", "IDT", "OFF", "SBY", "TST", "ON", "ALT"];

// --- Calculated ---
x_in0 = flange_w + wall;
x_in1 = unit_w - flange_w - wall;
btn_xs = [for (i = [0 : 7]) btn_x0 + i * btn_pitch];
clr_x = btn_xs[7] + btn_gap;
vfr_x = clr_x + btn_pitch;
knob_x = vfr_x;
// Buttons: [label, x, z]
buttons = concat([for (i = [0 : 7]) [str(i), btn_xs[i], btn_z]],
                 [["CLR", clr_x, btn_z], ["VFR", vfr_x, btn_z], ["IDT", btn_x0, idt_z]]);

dig_y0 = plate_t + filter_t;                 // digit and mask fronts
board_y = dig_y0 + dig_mod.y;                // front board's front
btn_y1 = plate_t + btn_flange.z;             // flange back
btn_stem = board_y - tact.y - tact.z - btn_y1;   // post behind the flange onto the switch
btn_len = face_t + btn_out + plate_t;        // the part through the face

// Annunciator cells: column widths, the word box + 1.2
function word_w(s) = len(s) * ann_size;      // Liberation Sans Bold capitals, about
col_w = [for (c = ann_cols) max(word_w(c[0]), word_w(c[1])) + 1.2];
row_dz = (ann_cell_h + ann_wall) / 2;
// On the grid: a module's middle between two holes (like a button's), an
// LED's column on a hole
function on_half(x, f = function (v) round(v)) = btn_x0 + f((x - btn_x0) / pb) * pb;
function on_hole(x, f = function (v) round(v)) = btn_x0 - pb / 2 + f((x - btn_x0 + pb / 2) / pb) * pb;
mod_pitch = 9 * pb;          // the code's two modules, side by side on the grid
// Layout along the window: col 0, flight level module, gap, col 1, col 2,
// gap, code; the gaps take what is left
code_x = on_half(win_x1_max - win_margin - code_shown * dig_pitch + dig_mod.x / 2, function (v) floor(v)) - dig_mod.x / 2;   // code's first module
win_x1 = code_x + code_shown * dig_pitch + win_margin;     // the window's right end, on the code
c0_x = on_hole(win_x0 + win_margin + col_w[0] / 2);
fl_x = on_half(c0_x + col_w[0] / 2 + 2 + dig_mod.x / 2) - dig_mod.x / 2;   // flight level module
ann_w = col_w[1] + ann_wall + col_w[2];
gap_a = (code_x - (fl_x + dig_mod.x) - ann_w) / 2;
c1_x = on_hole(fl_x + dig_mod.x + gap_a + col_w[1] / 2);
c2_x = on_hole(c1_x + col_w[1] / 2 + ann_wall + col_w[2] / 2, function (v) ceil(v));
col_x = [c0_x, c1_x, c2_x];
code_mods = ceil(code_shown / dig_n);
mod_xs = concat([fl_x], [for (m = [0 : code_mods - 1]) code_x + m * mod_pitch]);
code_end = code_x + (code_mods - 1) * mod_pitch + dig_mod.x;
// Annunciator cells: [word, x, z, column width]
cells = [for (c = [0 : len(ann_cols) - 1], r = [0, 1])
            [ann_cols[c][r], col_x[c], dig_z + (r == 0 ? row_dz : -row_dz), col_w[c]]];
filter_size = [win_x1 - win_x0 + 2 * filter_over, win_h + 2 * filter_over];
frame_x = [win_x0 - filter_over - fit - lip_w, win_x1 + filter_over + fit + lip_w];
frame_z = [dig_z - win_h / 2 - filter_over - fit - lip_w, dig_z + win_h / 2 + filter_over + fit + lip_w];
mask_x = [win_x0 - filter_over, win_x1 + filter_over];
mask_z = [dig_z - filter_size.y / 2, dig_z + filter_size.y / 2];

// Front board: upper part left of the rotary switch, lower strip under it
rot_x0 = knob_x - rot_body[0] / 2;
rot_z0 = knob_z - rot_body[0] / 2;
board_x = [x_in0 + board_gap, rot_x0 - board_gap, x_in1 - board_gap];
board_z = [wall + board_gap, btn_z + tact.x / 2 + board_dz, xp_h - wall - board_gap];
board_size = [board_x[2] - board_x[0], board_z[2] - board_z[0]];

// Knob, distances in front of the plate (s = -y)
m_d = 21;
m_ribs = 30;
m_front = 1.5;
m_back = face_t + 0.5;
m_tip = rot_shaft[1] - plate_t;
m_bore = m_tip - m_back;
m_len = m_bore + m_front;
m_nut_recess = [corners(rot_nut[0]) + 0.9, face_t + rot_nut[1] + 0.5 - m_back];
m_bush_recess = [rot_bush[0] + 0.6, rot_bush[1] - plate_t + 0.5 - m_back];

drv_y0 = max(board_y + board_t, plate_t + rot_body[1]) + 3;   // the driver and logic boards from here back
lg_pitch = lg_board.x - 2 * drv_over + 2 * fit + rail.x;    // logic board: rail to rail
lg_x = x_in0 + fit + back_boss - rail.x;                   // its left rail, its back boss (on the socket) clear of the left wall
drv_pitch = drv_board.x - 2 * drv_over + 2 * fit + rail.x;
drv_x = lg_x + lg_pitch + rail.x + 2;                      // driver board's left rail, right of it
unit_d = drv_y0 + max(drv_board.y, lg_board.y) + 4;
// radio.inc.scad, Board rails
lg_rails = [lg_x, lg_pitch, 1, drv_y0, drv_y0 + lg_board.y];
drv_rails = [drv_x, drv_pitch, 1, drv_y0, drv_y0 + drv_board.y];
lg_board_x0 = rail_board_x0(lg_rails, 0);
lg_board_z = rail_board_z;

bed = [255, 255];

// --- The boards (radio.inc.scad, Perfboards) ---
// Front board, from the front: the grid on the buttons (between two
// holes) and their row; the strip under the rotary switch
kt_g = pb_grid(board_x[0], board_x[2], board_z[0], board_z[2], [btn_x0 - pb / 2, btn_z]);
kt_cut = [[board_x[1], board_z[1], board_x[2] + 1, board_z[2] + 1]];
kt_rect = [board_x[0], board_z[0], board_x[2], board_z[2]];
// Its bosses (the holder's mounts), each through a grid hole drilled out:
// left between IDT and 0, between 7 and CLR a row over the buttons' (the
// GND wire passes under the holder there), right over the hidden code digits
kt_screws = [pb_h(kt_g, [btn_x0 - pb / 2, btn_z + 3 * pb]), pb_h(kt_g, [(btn_xs[7] + clr_x) / 2, btn_z + pb]),
             pb_h(kt_g, [frame_x[1] + pb_boss_d / 2 + 1.5, dig_z + dig_mod.z / 2 + pb_boss_d / 2 + 0.5])];
bosses = [for (h = kt_screws) pb_pos(kt_g, h)];
// The MAX7219's lines, from the front board to its matrix socket:
// segments A..G (the flight level and code have no decimal points),
// digits d0..d2 the flight level, d3..d6 the code (the last module's other
// two hidden, unwired)
drv_nets = concat(["A", "B", "C", "D", "E", "F", "G"], [for (k = [0 : 6]) str("d", k)]);
kt_front = concat(
   [for (b = buttons) tact_on(kt_g, b[0], [b[1], b[2]])],
   [for (c = cells) led_on(kt_g, "led3", c[0], [c[1], c[2]], vertical = true)],
   [dig_on(kt_g, "flight level", [fl_x + dig_mod.x / 2, dig_z], "", ["d0", "d1", "d2"]),
    dig_on(kt_g, "code 1-3", [code_x + dig_mod.x / 2, dig_z], "", ["d3", "d4", "d5"]),
    dig_on(kt_g, "code 4", [code_x + mod_pitch + dig_mod.x / 2, dig_z], "", ["d6", "", ""])]);

// Pieces and holder (radio.inc.scad, Board pieces and holders): cut
// between buttons 4 and 5 (between the flight level and the code's
// annunciators) and between the code's two modules; the pieces [x0, x1]
// (the last one L shaped, with the strip)
kt_cuts = [(btn_xs[4] + btn_xs[5]) / 2, code_x + (dig_mod.x + mod_pitch) / 2];
kt_pieces = [[board_x[0], kt_cuts[0]], [kt_cuts[0], kt_cuts[1]], [kt_cuts[1], board_x[2]]];
function kx(c) = pb_pos(kt_g, [c, 0]).x;
function kz(r) = pb_pos(kt_g, [0, r]).y;
kt_pins = [for (h = pb_holes(kt_front)) pb_pos(kt_g, h)];
hd_beam = 4;                 // the beams' height
hd_half = 2 * pb - hd_clear;
// A rib in the free columns between two buttons, up to under the first pin
// over it (or the strip's top right of the upper part), notched
function kt_rib(x) = let (top = x + hd_half <= board_x[1] ? board_z[2] : board_z[1],
                          over = [for (p = kt_pins) if (abs(p.x - x) < hd_half + hd_clear - 0.01) p.y - hd_clear])
   [x - hd_half, x + hd_half, board_z[0], min(concat([top], over)), true];
kt_gaps = concat([for (i = [0 : 6]) (btn_xs[i] + btn_xs[i + 1]) / 2], [kt_cuts[1], (clr_x + vfr_x) / 2]);
// The y range: from the board's back to the socket's front (its rails'
// front ends, drv_y0 - 2), which the bottom beam rests against when a
// button is pressed
kt_hd_y = [board_y + board_t, drv_y0 - 2 - 0.2];
// The back panel's top left screw boss (back_corners) is in the way of the
// board and the holder going in from the back: their corner there is cut
// off (no pins in it)
kt_corner = let (b = back_corners(xp_h)[0], c = back_boss / 2 + 0.5) [board_x[0], b.x + c, b.y - c, board_z[2]];
function corner_cut(r, b = kt_corner) = r[1] <= b[0] || r[0] >= b[1] || r[3] <= b[2] || r[2] >= b[3] ? [r] : concat(
   r[2] < b[2] ? [[r[0], r[1], r[2], b[2], r[4]]] : [],
   r[3] > b[3] ? [[r[0], r[1], b[3], r[3], r[4]]] : [],
   r[0] < b[0] ? [[r[0], b[0], max(r[2], b[2]), min(r[3], b[3]), r[4]]] : [],
   r[1] > b[1] ? [[b[1], r[1], max(r[2], b[2]), min(r[3], b[3]), r[4]]] : []);
function corner_cuts(rs) = [for (r = rs, c = corner_cut(r)) c];
kt_hd_ribs = corner_cuts(concat(
   [for (x = kt_gaps) kt_rib(x)],
   // the ends, the mounts' pads around the bosses
   [[board_x[0], kx(1) - hd_clear, board_z[0], board_z[2], false],
    [board_x[0], kx(4) - hd_clear, kz(2) + hd_clear, kz(7) - hd_clear, false],
    [kx(53) + hd_clear, kx(63) - hd_clear, kz(0) + hd_clear, kz(7) - hd_clear, false],
    [kt_cuts[1] - hd_half, board_x[1], kz(10) + hd_clear, board_z[2], false],
    [kx(73) + hd_clear, board_x[2], board_z[0], board_z[1], false]]));
kt_hd_beams = corner_cuts([[board_x[0], board_x[2], board_z[0], board_z[0] + hd_beam, hd_standoff],
               [board_x[0], board_x[1], kz(4) - hd_beam / 2, kz(4) + hd_beam / 2, hd_standoff],
               [board_x[0], board_x[1], board_z[2] - hd_beam, board_z[2], hd_standoff]]);
// The wires across the ribs: GND along the bottom row, the segments' along the digits' rows
kt_notches = [kz(0), kz(7), kz(10)];
// The pieces' front screws: in the ribs between 1 and 2, 3 and 4, 5 and 6,
// 6 and 7 (row 4, the middle beam's), at the right end in the strip
kt_pilots = concat([for (i = [1, 3, 5, 6]) pb_pos(kt_g, pb_h(kt_g, [kt_gaps[i], kz(4)]))],
                   [pb_pos(kt_g, pb_h(kt_g, [board_x[2] - pb_drill / 2 - 1.5 - 1.27, btn_z]))]);
function kt_piece_screws(k) = [for (s = concat(bosses, kt_pilots)) if (s.x > kt_pieces[k][0] && s.x < kt_pieces[k][1]) s];

// Logic board, from above, the front edge at row 0
lg_g = [[(lg_board.x - (floor((lg_board.x - 3) / pb)) * pb) / 2, (lg_board.y - (floor((lg_board.y - 3) / pb)) * pb) / 2],
        floor((lg_board.x - 3) / pb) + 1, floor((lg_board.y - 3) / pb) + 1];
// Laid out for solder bridges (over a free column), not wires:
lg_nano = [11, 9];           // the Nano's middle (on female headers), the jack at the back
lg_an = lg_nano + [-3, -6];  // its analog row's GND pin (5V 2 above it, A5..A0 5..10)
// the mux turned (along_y), C0 at the front: its control column two right
// of the Nano's digital row (SIG, S3..S0 to D2..D6), its inputs' header
// pins two right of its channels
lg_mux = lg_nano + [11, -7];
// the LEDs' 1 kOhm network turned (along_y), pin 1 at the front: pins 1..6
// two left of A5..A0, pins 16..11 three further left, the LEDs' header
// pins two left of them
lg_net = lg_an + [-2, 5];
dupont_h = 21;               // a female Dupont plug on a header pin and its bent wire, over the board
ann_order = ["R", "FL", "ALT", "ON", "GND", "SBY"];   // the annunciators on A0..A5 (nano_pins)
function ann_at(j) = ann_order[len(ann_order) - 1 - j];   // network pin j + 1's (A5 - j's)
lg_nano_nets = [["D2", "SIG"], ["D3", "S3"], ["D4", "S2"], ["D5", "S1"], ["D6", "S0"],
                ["D7", "DIN"], ["D8", "CS"], ["D9", "CLK"],
                each [for (i = [0 : len(ann_order) - 1]) [str("A", i), str(ann_order[i], " in")]],
                ["5V", "5V"], ["GND", "GND"]];
// Header pins: [hole, net, where its jumper goes]
lg_headers = concat(
   [for (k = [0 : 15]) [lg_mux + [2, k], mux_inputs[k], k < 11 ? "front board" : "MODE switch"]],
   [[lg_mux + [2, 16], "GND", "MODE switch"]],
   // the MAX7219's two left of the analog row, GND and 5V bridged to it
   [for (k = [0 : 4]) [lg_an + [-2, k - 2], ["DIN", "CS", "GND", "CLK", "5V"][k], "MAX7219"]],
   [for (j = [0 : len(ann_order) - 1]) [lg_net + [-5, j], str(ann_at(j), " LED"), "front board"]],
   [[lg_net + [-5, len(ann_order)], "GND", "front board"]]);
lg_header_nets = [for (h = lg_headers) h[1]];
kt_logic = concat(
   [nano_on(lg_nano, lg_nano_nets), mux_on(lg_mux, mux_inputs, [], along_y = true)],
   [dip_on("1k x 8", lg_net, concat([for (j = [0 : 7]) j < len(ann_order) ? str(ann_at(j), " in") : ""],
                                    [for (k = [8 : 15]) let (j = 15 - k) j < len(ann_order) ? str(ann_at(j), " LED") : ""]), false, along_y = true)],
   [for (h = lg_headers) pin_on(h[0], h[1], h[2])]);

// --- Back panel (radio.inc.scad) ---
// The back panel: screwed into the body's top corners and into the
// socket's two outer rails (rail_screw)
body_screws = back_corners(xp_h);
sk_screws = [rail_screw(lg_rails, 0), rail_screw(drv_rails, 1)];
back_screws = concat(body_screws, sk_screws);
// The driver and logic boards' socket: their rails (the gap between the
// groups filled), their front bars and the back panel's bosses on the
// outer rails' back ends, a print of its own (its bottom on the bed) on
// the floor, between the holder's bottom beam and the back panel, which
// holds it. Not part of the body: the front board with its holder goes
// in from the back first, over the bare floor
module socket() {
   difference() {
      union() {
         for (g = [drv_rails, lg_rails])
            board_rails(g, unit_d);
         translate([rail_x(lg_rails, 1), drv_y0 - 2, wall - 0.01])
            cube([rail_x(drv_rails, 0) + rail.x - rail_x(lg_rails, 1), unit_d - drv_y0 + 2, rail.y + 0.01]);
         for (p = sk_screws)
            back_boss_body(p, xp_h, unit_d);
      }
      for (g = [drv_rails, lg_rails])
         board_slots(g, unit_d);
      for (p = sk_screws)
         back_boss_hole(p, unit_d);
   }
}
back_usb = [lg_board_x0 + pb_pos(lg_g, lg_nano).x, lg_board_z + board_t + 8.5 + nano_t + nano_usb.y / 2];   // the plug's middle
back_checks("KT 76C", xp_h, back_screws, back_usb);
module back_part() {
   back_panel(xp_h, unit_d, back_screws, back_usb, concat(rail_stops(lg_rails), rail_stops(drv_rails)));
}

// --- Board checks ---
pb_checks("Front board", kt_front, kt_g);
pb_on_grid("Front board", kt_g, kt_front);
pb_cut_checks("Front board", kt_g, kt_front, kt_cut);
for (k = [0 : 2]) {
   name = str("Front board, piece ", k + 1);
   ss = kt_piece_screws(k);
   assert(len(ss) >= 2, str(name, ": fewer than 2 screws"));
   pb_screw_checks(name, kt_g, kt_front, [for (s = ss) if (s.x <= board_x[1]) pb_h(kt_g, s)], [kt_pieces[k][0], board_z[0], min(kt_pieces[k][1], board_x[1]), board_z[2]]);
   pb_screw_checks(name, kt_g, kt_front, [for (s = ss) if (s.x > board_x[1]) pb_h(kt_g, s)], [kt_pieces[k][0], board_z[0], kt_pieces[k][1], board_z[1]]);
   pb_sheet_check(name, kt_pieces[k][1] - kt_pieces[k][0], board_z[2] - board_z[0]);
}
for (x = kt_cuts) pb_cut_check("Front board", kt_g, kt_front, pb_c(kt_g, [x, 0]).x);
pb_holder_checks("Front board", kt_g, kt_front, kt_hd_y[0], kt_hd_y[1], kt_hd_ribs, kt_hd_beams, kt_notches, kt_pilots, bosses, board_y);
assert(kt_hd_y[1] <= drv_y0 - 2 - 0.2, "Holder hits the socket");
assert(sk_screws[0].x - back_boss / 2 >= x_in0 + fit - 0.01 && sk_screws[1].x + back_boss / 2 <= x_in1 - fit, "The socket's back bosses hit the walls");
assert(lg_rails[3] == drv_y0 && drv_rails[3] == drv_y0 && rail_x(lg_rails, 1) + rail.x <= rail_x(drv_rails, 0), "The socket's rail groups");
// Nothing of the front board but its cut corner under the top left boss
for (p = pb_holes(kt_front)) let (q = pb_pos(kt_g, p))
   assert(q.x >= kt_corner[1] + 1.5 || q.y <= kt_corner[2] - 1.5, str("Front board: the pin at ", p, " is in the corner cut for the back panel's boss"));
for (b = concat(bosses, kt_pilots))
   assert(b.x >= kt_corner[1] + 3 || b.y <= kt_corner[2] - 3, "Front board: a screw in the corner cut for the back panel's boss");
for (r = kt_hd_ribs) assert(r[0] >= board_x[0] - 0.01 && r[1] <= (r[3] > board_z[1] ? board_x[1] : board_x[2]) + 0.01, "A holder rib runs off the board (into the rotary switch)");
for (p = kt_pilots)
   assert(p.x + hd_head[0] / 2 <= mask_x[0] || p.x - hd_head[0] / 2 >= mask_x[1] || p.y + hd_head[0] / 2 <= mask_z[0] - 0.3, "A front screw's head is behind the display mask");
assert(board_y - hd_head[1] >= btn_y1 + 1, "Front screw heads hit the button flanges");
assert(kt_hd_beams[1][2] - kt_hd_beams[0][3] >= 6 && kt_hd_beams[2][2] - kt_hd_beams[1][3] >= 6, "No room between the holder's beams for the jumpers");
assert(kt_hd_y[1] - kt_hd_y[0] <= bed.y && board_x[2] - board_x[0] <= bed.x, "Holder does not fit the bed");
pb_checks("Logic board", kt_logic, lg_g, 1);   // its edge columns are in the rails
pb_bridge_checks("Logic board", kt_logic, concat(
   [for (j = [0 : 4]) [lg_mux + [-mux_rows, mux_ctl_dx + j], lg_nano + [3, -3 + j]]],   // SIG, S3..S0
   [for (k = [0 : 15]) [lg_mux + [0, k], lg_mux + [2, k]]],
   [for (j = [0 : len(ann_order) - 1]) each [[lg_net + [0, j], lg_an + [0, 5 + j]], [lg_net + [-3, j], lg_net + [-5, j]]]],
   [[lg_an + [-2, 0], lg_an], [lg_an + [-2, 2], lg_an + [0, 2]]]));
// nano_pins (kt76c.md's) and the board's Nano say the same
for (n = nano_pins)
   assert(len([for (m = lg_nano_nets) if (m[0] == n[0]) 1]) == 1, str("Nano pin ", n[0], " is not on the logic board"));
for (b = buttons)
   let (c = pb_c(kt_g, [b[1], b[2]]))
      assert(abs(c.x - floor(c.x) - 0.5) < 0.01 && abs(c.y - round(c.y)) < 0.01, str(b[0], ": its switch is off the grid"));
for (c = cells)
   let (h = pb_c(kt_g, [c[1], c[2]]))
      assert(abs(h.x - round(h.x)) < 0.01 && abs(h.y - floor(h.y) - 0.5) < 0.01, str(c[0], ": its LED is off the grid"));
for (x = mod_xs)
   let (h = pb_c(kt_g, [x + dig_mod.x / 2, dig_z]))
      assert(abs(h.x - floor(h.x) - 0.5) < 0.01 && abs(h.y - floor(h.y) - 0.5) < 0.01, "A digit module is off the grid");
// Behind the display mask only the digits and the LEDs
for (p = kt_front) if (p[0] != "dig" && p[0] != "led3")
   let (b = pb_body(p), lo = pb_pos(kt_g, [b[0], b[1]]), hi = pb_pos(kt_g, [b[2], b[3]]))
      assert(hi.x <= mask_x[0] || lo.x >= mask_x[1] || hi.y <= mask_z[0] || lo.y >= mask_z[1], str(p[1], " is behind the display mask"));
for (s = bosses)
   assert(s.x + pb_boss_d / 2 <= mask_x[0] || s.x - pb_boss_d / 2 >= mask_x[1] || s.y + pb_boss_d / 2 <= mask_z[0] || s.y - pb_boss_d / 2 >= mask_z[1], "A board screw is behind the display mask");
// Every front board net leaves on a jumper (to the logic board or the
// MAX7219) or stays on the board; every jumper to it has its net there
for (n = pb_nets(kt_front))
   assert(n == "GND" ? len([for (h = lg_headers) if (h[1] == "GND" && h[2] == "front board") 1]) == 1
          : pb_in(n, drv_nets) || (pb_in(n, lg_header_nets) && len(pb_net_holes(kt_front, n)) == 1), str("Front board: net ", n, " goes nowhere"));
for (n = drv_nets) assert(pb_in(n, pb_nets(kt_front)), str("Front board: no ", n));
for (h = lg_headers) if (h[2] == "front board")
   assert(pb_in(h[1], pb_nets(kt_front)), str("Logic board: header ", h[1], " has no pin on the front board"));
for (n = pb_nets(kt_logic))
   assert(len(pb_net_holes(kt_logic, n)) >= 2, str("Logic board: net ", n, " has one pin"));
assert(lg_board_z + board_t + dupont_h <= xp_h - wall - 0.5, "No room over the logic board for the jumpers' plugs");

// Label boxes on the face: [x0, z0, x1, z1]
function mode_pos(i) = [knob_x + mode_r * sin(mode_a0 + i * rot_step), knob_z + mode_r * cos(mode_a0 + i * rot_step)];
function mode_box(i) =
   let (p = mode_pos(i), w = word_w(modes[i]), h = label_size, a = mode_a0 + i * rot_step)
      a < -20 ? [p.x - w, p.y - h / 2, p.x, p.y + h / 2] : [p.x - w / 2, p.y - h / 2, p.x + w / 2, p.y + h / 2];
xpdr_pos = [knob_x - 22, mode_pos(4).y];
model_pos = [btn_x0, idt_z + btn.y / 2 + 4];

// --- Checks ---
assert(unit_w <= bed.x && unit_d <= bed.y, "Body does not fit the bed");
assert(btn_text >= btn_text_min, "Button labels too small to print flush");
assert(btn_x0 - btn_flange.x / 2 >= x_in0 + 0.5, "Button 0 hits the left wall");
assert(vfr_x + btn_flange.x / 2 <= x_in1 - 0.5, "VFR button hits the right wall");
assert(btn_pitch >= btn_flange.x + 0.8, "Button flanges touch");
assert(btn_gap >= btn_flange.x + boss_d + 1, "No room for the board screw between 7 and CLR");
assert(abs(vfr_x - knob_x) < 0.01, "VFR is not under the knob");
assert(btn_z - btn_flange.y / 2 >= wall + 0.5, "Buttons hit the floor");
assert(bosses[0][1] - pb_boss_d / 2 >= btn_z + btn_flange.y / 2 + 0.4 && bosses[0][1] + pb_boss_d / 2 <= idt_z - btn_flange.y / 2 - 0.4, "Left board screw hits IDT or 0");
assert(idt_z + btn_flange.y / 2 <= xp_h - wall - 0.5, "IDT hits the top wall");
assert(btn_x0 + btn_flange.x / 2 + 0.5 <= frame_x[0], "IDT hits the filter frame");
assert(frame_z[0] >= btn_z + btn_flange.y / 2 + 0.5, "Filter frame hits the button flanges");
assert(frame_z[1] <= xp_h - wall, "Filter frame does not fit under the top wall");
assert(dig_char_h <= win_h - 4 && 2 * ann_cell_h + 3 * ann_wall <= win_h + 2 * filter_over, "Window too low");
assert(ann_cell_h >= led[1] + 0.4, "LED does not fit its cell");
assert(led[2] <= dig_mod.y - mask_t, "LED too high for its cell");
assert(gap_a >= 3, "Display too crowded, widen the window");
assert(c0_x - col_w[0] / 2 >= mask_x[0] + ann_wall, "Column 0 runs off the mask");
assert(code_end <= rot_x0 - board_gap, "Hidden code digits hit the rotary switch");
assert(bosses[2][0] - pb_boss_d / 2 >= frame_x[1] + 0.5, "Right board screw hits the filter frame");
assert(bosses[1][0] + pb_boss_d / 2 <= rot_x0 - 0.5 || bosses[1][1] + pb_boss_d / 2 <= rot_z0 - 0.5, "Bottom board screw hits the rotary switch");
assert(board_z[1] <= rot_z0 - board_gap, "Board strip hits the rotary switch");
assert(rot_wall_left(knob_z, xp_h) >= 1, "Rotary switch leaves the top wall too thin");
assert(knob_x + rot_body[0] / 2 <= x_in1 - 0.5, "Rotary switch hits the right wall");
assert(knob_x + m_d / 2 <= unit_w - flange_w, "Knob runs onto the flange");
assert(knob_z - m_d / 2 >= btn_z + btn.y / 2 + 1.5, "Knob too close to VFR");
assert(m_bore - m_bush_recess[1] >= 5, "Knob holds too little of its shaft");
assert(m_d / 2 - m_nut_recess[0] / 2 >= 1, "Knob too thin around the nut");
assert(rot_bush[1] - plate_t - face_t >= rot_nut[1] + 1, "Rotary switch bushing too short for the face and its nut");
assert(mode_r >= m_d / 2 + 1.5, "Selector labels under the knob");
for (i = [0 : len(modes) - 1]) {
   assert(mode_box(i)[0] >= win_x1 + 2, str(modes[i], " runs into the window"));
   assert(mode_box(i)[3] <= xp_h - 1.5, str(modes[i], " runs off the face"));
   assert(mode_box(i)[1] >= btn_z + btn.y / 2 + 1 || mode_box(i)[2] <= clr_x - btn.x / 2 - 1, str(modes[i], " runs into CLR"));
}
for (i = [0 : len(modes) - 2])
   assert(mode_box(i)[3] + 0.5 <= mode_box(i + 1)[1] || mode_box(i)[2] + 0.5 <= mode_box(i + 1)[0], str(modes[i], " and ", modes[i + 1], " overlap"));
assert(xpdr_pos.x + word_w("XPDR") / 2 + 1 <= mode_box(4)[0] && xpdr_pos.x - word_w("XPDR") / 2 >= win_x1 + 1 || xpdr_pos.y - label_size / 2 >= dig_z + win_h / 2 + 1, "XPDR label does not fit");
assert(xpdr_pos.y - label_size / 2 >= mode_box(3)[3] + 0.5 || xpdr_pos.x + word_w("XPDR") / 2 <= mode_box(3)[0] - 0.5, "XPDR runs into ON");
assert(model_pos.y + label_size <= xp_h - 1.5, "Model label runs off the face");
// The rotary switch's peg pocket goes a little into the face: no lettering over it
peg_box = rot_peg_box(knob_x, knob_z);
for (b = concat([for (i = [0 : len(modes) - 1]) mode_box(i)],
                [[xpdr_pos.x - word_w("XPDR") / 2, xpdr_pos.y - label_size / 2, xpdr_pos.x + word_w("XPDR") / 2, xpdr_pos.y + label_size / 2]]))
   assert(b[2] + 0.5 <= peg_box[0] || peg_box[2] + 0.5 <= b[0] || b[3] + 0.5 <= peg_box[1] || peg_box[3] + 0.5 <= b[1], "Selector lettering over the rotary switch's peg pocket");
assert(btn_stem >= 0.5, "Front board too close to the plate for the tactile switches");
assert(drv_x >= x_in0 + 0.5 && drv_x + 2 * rail.x + drv_board.x <= x_in1 - 0.5, "Driver board does not fit");
assert(len(mod_xs) * dig_n - (dig_n * code_mods - code_shown) <= 8, "More than 8 digits for one MAX7219");
assert(lg_board_z + board_t + max(lg_high, nano_high) <= xp_h - wall - 0.5, "Parts on the logic board hit the top");
assert(mux_board.x + 4 <= lg_board.y && nano_board.y + 4 <= lg_board.y, "Nano or mux too long for the logic board");
assert(len(mux_inputs) == 16 && len(nano_pins) <= 18, "16 mux inputs, at most 18 Nano pins");

// --- 2D shapes in x/z ---

module window_2d(grow = 0) {
   translate([win_x0 - grow, dig_z - win_h / 2 - grow])
      square([win_x1 - win_x0 + 2 * grow, win_h + 2 * grow]);
}

module button_slots_2d(grow) {
   for (b = buttons)
      translate([b[1], b[2]])
         offset(r = btn_r + grow) offset(delta = -btn_r)
            square([btn.x, btn.y], center = true);
}

module labels_2d() {
   for (i = [0 : len(modes) - 1])
      let (p = mode_pos(i), a = mode_a0 + i * rot_step)
         translate(p)
            label_text(modes[i], size = label_size, halign = a < -20 ? "right" : "center", valign = "center");
   translate(xpdr_pos)
      label_text("XPDR", size = label_size, halign = "center", valign = "center");
   translate(model_pos)
      label_text("KT 76C", size = label_size, halign = "center");
}

// A word as stencil letters, centered on the origin: each letter on its
// own, with a bridge through the middle of those with islands
module stencil_2d(s) {
   n = len(s);
   for (i = [0 : n - 1])
      translate([(i - (n - 1) / 2) * ann_size, 0])
         difference() {
            label_text(s[i], size = ann_size, halign = "center", valign = "center");
            if (search(s[i], "ABDOPQR") != [])
               square([bridge_w, 2 * ann_size], center = true);
         }
}


// --- Printed parts ---

// The body behind the face: plate, walls and what is on them, one print,
// front side down
module unit_body() {
   difference() {
      union() {
         ext_y(0, plate_t)
            unit_face_2d(unit_w, xp_h);
         // Walls
         ext_y(0, unit_d)
            difference() {
               translate([flange_w, 0]) square([unit_w - 2 * flange_w, xp_h]);
               translate([x_in0, wall]) square([x_in1 - x_in0, xp_h - 2 * wall]);
            }
         // Filter frame
         ext_y(plate_t - 0.01, filter_t + 0.01)
            difference() {
               translate([frame_x[0], frame_z[0]]) square([frame_x[1] - frame_x[0], frame_z[1] - frame_z[0]]);
               translate([frame_x[0] + lip_w, frame_z[0] + lip_w]) square([frame_x[1] - frame_x[0] - 2 * lip_w, frame_z[1] - frame_z[0] - 2 * lip_w]);
            }
         // Board bosses
         for (b = bosses)
            boss(b[0], b[1], board_y, pb_boss_d, pb_pilot);
         // The back panel's bosses (the boards' rails are the socket)
         for (p = body_screws)
            back_boss_body(p, xp_h, unit_d);
      }
      // Window, a bit bigger than the face's
      ext_y(-1, plate_t + 1.01)
         window_2d(0.5);
      ext_y(-1, plate_t + 2)
         union() {
            button_slots_2d(btn_play);
            translate([knob_x, knob_z]) circle(d = rot_bush[0] + 0.4);
            mount_holes_2d(unit_w, xp_h);
         }
      rot_peg_pocket(knob_x, knob_z);
      rot_clearance(knob_x, knob_z);
      for (p = body_screws)
         back_boss_hole(p, unit_d);
      gitrev_cut(unit_w - flange_w / 2, xp_h / 2);
   }
}

// The face, in front of the plate (y from -face_t to 0), a print of its
// own, front side up; face_labels stand out of its front
module face() {
   difference() {
      ext_y(-face_t, face_t)
         difference() {
            unit_face_2d(unit_w, xp_h);
            window_2d();
            button_slots_2d(btn_play);
            translate([knob_x, knob_z]) circle(d = rot_bush[0] + 0.4);
            mount_holes_2d(unit_w, xp_h);
         }
      rot_peg_pocket(knob_x, knob_z);
   }
}

// The lettering, white, standing out of the face's front
module face_labels() {
   face_raised() labels_2d();
}

// The display mask behind the filter, y from dig_y0 to board_y: openings
// for the digit modules, a cell for each annunciator LED, the words cut
// through its front
module display_mask() {
   difference() {
      translate([mask_x[0], dig_y0, mask_z[0]])
         cube([mask_x[1] - mask_x[0], dig_mod.y, mask_z[1] - mask_z[0]]);
      for (x = mod_xs)
         translate([x - fit, dig_y0 - 1, dig_z - dig_mod.z / 2 - fit])
            cube([dig_mod.x + 2 * fit, dig_mod.y + 2, dig_mod.z + 2 * fit]);
      for (c = cells) {
         translate([c[1] - c[3] / 2, dig_y0 + mask_t, c[2] - ann_cell_h / 2])
            cube([c[3], dig_mod.y, ann_cell_h]);
         ext_y(dig_y0 - 1, mask_t + 2)
            translate([c[1], c[2]])
               stencil_2d(c[0]);
      }
   }
}

// Button cap, flange back at z=0, front to +z, the label's pocket in its
// front (button_label fills it); the post behind the flange (to -z)
// presses the switch
module button_cap(label) {
   translate([0, 0, -btn_stem])
      cylinder(d = 3.5, h = btn_stem + 0.01, $fn = 24);
   translate([-btn_flange.x / 2, -btn_flange.y / 2, 0])
      cube([btn_flange.x, btn_flange.y, btn_flange.z + 0.01]);
   difference() {
      linear_extrude(btn_flange.z + btn_len)
         offset(r = btn_r) offset(delta = -btn_r)
            square([btn.x, btn.y], center = true);
      button_label(label, over = 0.01);
   }
}

// The cap's label, black, flush with its front (the cap's coordinates)
module button_label(label, over = 0) {
   translate([0, 0, btn_flange.z + btn_len - label_depth])
      linear_extrude(label_depth + over)
         label_text(label, size = btn_text, halign = "center", valign = "center");
}

// All 11 caps for one print, on their front; black: their labels
module button_caps(black = false) {
   for (i = [0 : len(buttons) - 1])
      translate([(i % 4) * (btn_flange.x + 3), floor(i / 4) * (btn_flange.y + 3), btn_flange.z + btn_len])
         rotate([180, 0, 0])
            if (black) button_label(buttons[i][0]);
            else button_cap(buttons[i][0]);
}

// Function selector knob, the pointer line's pocket in its front at +y
module knob_mode() {
   difference() {
      knob_body(m_d, m_len, m_ribs);
      recesses(m_nut_recess, m_bush_recess);
      crush_bore(rot_shaft[0], 0, m_bore);
      knob_pointer(over = 1);
   }
}

// The knob's pointer line, white, flush with its front
module knob_pointer(over = 0) {
   translate([-0.6, m_d / 2 - 1.5 - 5, m_len - label_depth])
      cube([1.2, 5, label_depth + over]);
}

// --- View-only parts ---

module digits_part(fl, code) {
   for (x = mod_xs)
      translate([x, dig_y0, dig_z])
         digit_module_part();
   color(c_lit)
      ext_y(dig_y0 - 0.05, 0.06) {
         for (j = [0 : 2])
            translate([fl_x + (j + 0.5) * dig_pitch, dig_z]) digit_2d(fl[j]);
         for (j = [0 : code_shown - 1])
            translate([code_x + (j + 0.5) * dig_pitch, dig_z]) digit_2d(code[j]);
      }
}

// The annunciator words, as seen in the mask's front; lit: the words that are on
module annunciators_part(lit) {
   for (c = cells)
      color(len([for (w = lit) if (w == c[0]) 1]) > 0 ? c_lit : "#3a0a0a")
         ext_y(dig_y0 - 0.05, 0.06)
            translate([c[1], c[2]])
               stencil_2d(c[0]);
}

module filter_part() {
   color(c_filter, 0.45)
      translate([win_x0 - filter_over, plate_t, dig_z - filter_size.y / 2])
         cube([filter_size.x, filter_t, filter_size.y]);
}

module board_part() {
   color(c_board)
      translate([0, board_y + board_t, 0])
         rotate([90, 0, 0])
            linear_extrude(board_t)
               difference() {
                  union() {
                     translate([board_x[0], board_z[0]]) square([board_x[1] - board_x[0], board_z[2] - board_z[0]]);
                     translate([board_x[0], board_z[0]]) square([board_x[2] - board_x[0], board_z[1] - board_z[0]]);
                  }
                  for (b = concat(bosses, kt_pilots)) translate(b) circle(d = pb_drill, $fn = 16);
                  translate([kt_corner[0] - 1, kt_corner[2]]) square([kt_corner[1] - kt_corner[0] + 1, kt_corner[3] - kt_corner[2] + 1]);
                  for (x = kt_cuts) translate([x - 0.03, 0]) square([0.06, xp_h]);
               }
   for (b = buttons)
      translate([b[1], board_y - tact.y - tact.z, b[2]])
         tact_part();
   for (c = cells)
      translate([c[1], board_y, c[2]])
         rotate([90, 0, 0])
            color("#c01010", 0.8) {
               cylinder(d = led[1], h = 1, $fn = 24);
               cylinder(d = led[0], h = led[2] - led[0] / 2, $fn = 24);
               translate([0, 0, led[2] - led[0] / 2]) sphere(d = led[0], $fn = 24);
            }
}

// The front board's holder, installed; printed on its back
module holder() {
   pb_holder(kt_hd_y[0], kt_hd_y[1], kt_hd_ribs, kt_hd_beams, kt_notches, kt_pilots, bosses);
}

module holder_part() {
   color(c_face) holder();
}

module driver_part() {
   translate([rail_board_x0(drv_rails, 0), drv_y0, rail_board_z])
      driver_board_part();
}

// Logic board in its rails, from the same lists
module logic_part() {
   translate([lg_board_x0, drv_y0, lg_board_z]) {
      color("#3a6b3a") cube([lg_board.x, lg_board.y, board_t]);
      translate([0, 0, board_t]) pb_parts_3d(lg_g, kt_logic);
   }
}

// --- Board drawings ---
// The front board in two drawings, left and right of kt_split
kt_split = (fl_x + dig_mod.x + code_x) / 2 + 6;
module front_board_view(half) {
   pb_drawing(kt_rect, kt_g, kt_front, concat(bosses, kt_pilots), cut = kt_cut,
              keep = concat([[[mask_x[0], mask_z[0], mask_x[1], mask_z[1]], "display mask: only the digits and the LEDs"],
                             [[kt_corner[0], kt_corner[2], kt_corner[1], kt_corner[3]], "cut off"]],
                            hd_keep(kt_hd_ribs, kt_hd_beams, kt_cuts)),
              jumpers = [for (n = pb_nets(kt_front)) if (pb_in(n, lg_header_nets) || pb_in(n, drv_nets)) n],
              title = str("Front board, ", half == 0 ? "left" : "right", " half, seen from the front (the parts' side)"),
              clip = half == 0 ? [kt_rect[0] - 1, kt_rect[1] - 1, kt_split, kt_rect[3] + 1] : [kt_split, kt_rect[1] - 1, kt_rect[2] + 1, kt_rect[3] + 1]);
   pb_cut_lines([for (x = kt_cuts) if (half == 0 ? x < kt_split : x > kt_split) x], board_z[0], board_z[2]);
   pb_legend([(half == 0 ? kt_rect[0] : kt_split) + 2, kt_rect[1] - 3], true,
             "jumper wire soldered on here: A..G (segments) and d0..d6 (digits) to the MAX7219's matrix socket, the others to the logic board's header pin of that name");
}

module logic_board_view() {
   pb_drawing([0, 0, lg_board.x, lg_board.y], lg_g, kt_logic,
              keep = [[[-0.01, -0.01, drv_over + fit, lg_board.y], ""], [[lg_board.x - drv_over - fit, -0.01, lg_board.x + 0.01, lg_board.y], ""]],
              title = "Logic board, from above", title_dy = 14);
   translate([lg_board.x / 2, -18]) color("#555555") linear_extrude(0.05) text("front edge, towards the face", size = 1.2, font = font, halign = "center");
   pb_legend([2, -22], false);
}

module rotary_part() {
   translate([knob_x, 0, knob_z]) {
      color(c_steel) {
         rotate([-90, 0, 0]) translate([0, 0, plate_t]) cylinder(d = rot_body[0], h = rot_body[1], $fn = 48);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = rot_bush[0], h = rot_bush[1], $fn = 32);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = rot_shaft[0], h = rot_shaft[1], $fn = 32);
      }
      color("#d0d0d0") translate([0, -face_t, 0]) rotate([90, 0, 0]) cylinder(d = corners(rot_nut[0]), h = rot_nut[1], $fn = 6);
   }
}

// The knob in place, turned to mode i
module knob_part(i, e = 0) {
   color(c_knob)
      translate([knob_x, -m_back - e, knob_z])
         rotate([90, 0, 0])
            rotate([0, 0, -(mode_a0 + i * rot_step)])
               knob_mode();
   color(c_label)
      translate([knob_x, -m_back - e, knob_z])
         rotate([90, 0, 0])
            rotate([0, 0, -(mode_a0 + i * rot_step)])
               knob_pointer();
}

module caps_part(e = 0) {
   color("#efe6c8")
      for (b = buttons)
         translate([b[1], btn_y1 - 2 * e, b[2]])
            rotate([90, 0, 0])
               button_cap(b[0]);
   color("#1a1a1a")
      for (b = buttons)
         translate([b[1], btn_y1 - 2 * e, b[2]])
            rotate([90, 0, 0])
               button_label(b[0]);
}

// The face with its lettering, e in front of its place
module face_plate_part(e = 0) {
   translate([0, -e, 0]) {
      color(c_face) face();
      color(c_label) face_labels();
   }
}

module mount_screws_part() {
   for (p = unit_holes(unit_w, xp_h))
      translate([p.x, -face_t, p.y]) mount_screw(plate_t + face_t + 8);
}

module face_part(e = 0) {
   face_plate_part(e);
   mount_screws_part();
}

// The front board with its parts and the digit modules on it
module front_board_part() {
   digits_part(shown_fl, shown_code);
   board_part();
}

// The display mask with its annunciator words
module mask_part() {
   annunciators_part(shown_lit);
   color("#151515") display_mask();
}

// What the views show: flight level, code, the annunciators that are on
shown_fl = "045";
shown_code = "7000";
shown_lit = ["R", "FL", "ALT"];

module parts_inside() {
   digits_part(shown_fl, shown_code);
   mask_part();
   filter_part();
   board_part();
   holder_part();
   color(c_face) socket();
   driver_part();
   logic_part();
   rotary_part();
}

// back: with the back panel on
module assembled_view(back = true) {
   color(c_face) unit_body();
   if (back) color(c_face) back_part();
   face_part();
   caps_part();
   knob_part(4);
   parts_inside();
}

// The frame's cockpit view (frame/frame.scad) takes the unit from here
module cockpit_kt76c() {
   assembled_view();
}

module exploded_view(e = explode) {
   color(c_face) unit_body();
   color(c_face) translate([0, e, 0]) back_part();
   face_part(e);
   caps_part(e);
   knob_part(4, e);
   parts_inside();
}

// Cut through button 2 and the flight level digits, seen from the left
module cut() {
   render()
      intersection() {
         children();
         translate([btn_xs[2], -60, -1]) cube([200, 200, xp_h + 2]);
      }
}

module section_view() {
   color(c_plate) cut() unit_body();
   color(c_face) cut() face();
   color("#efe6c8") cut() caps_part();
   color("#151515") cut() display_mask();
   color(c_filter) cut() filter_part();
   color(c_board) cut() board_part();
   color(c_face) cut() holder();
   color(c_face) cut() socket();
   color(c_part) cut() digits_part("045", "7000");
}

module parts_view() {
   for (i = [0 : len(buttons) - 1])
      translate([(i % 4) * (btn_flange.x + 3), floor(i / 4) * (btn_flange.y + 3), btn_stem]) {
         color("#efe6c8") button_cap(buttons[i][0]);
         color("#1a1a1a") button_label(buttons[i][0]);
      }
   color(c_knob) translate([-30, 10, 0]) knob_mode();
   color(c_label) translate([-30, 10, 0]) knob_pointer();
   color("#151515") translate([0, 70, 0]) rotate([90, 0, 0]) translate([-mask_x[0], -dig_y0, -mask_z[0]]) display_mask();
}

rotate([90, 0, 0]) unit_body(); // Make module body
rotate([-90, 0, 0]) face(); // Make module face
rotate([-90, 0, 0]) face_labels(); // Make module face_white
rotate([90, 0, 0]) translate([0, -dig_y0, 0]) display_mask(); // Make module mask
// Two colours: <part> and its inlays <part>_black / <part>_white in the
// same place; load both into the slicer as one object with two parts
button_caps(); // Make module buttons white
button_caps(black = true); // Make module buttons_black
translate([0, 0, m_len]) rotate([180, 0, 0]) knob_mode(); // Make module knob
translate([0, 0, kt_hd_y[1]]) rotate([-90, 0, 0]) holder(); // Make module holder
translate([0, 0, -wall]) socket(); // Make module socket
translate([0, 0, m_len]) rotate([180, 0, 0]) knob_pointer(); // Make module knob_white
rotate([-90, 0, 0]) translate([0, -unit_d - back_t, 0]) back_part(); // Make module back

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view()
//color(c_face) unit_body(); // Make part body 0,0,0
//color(c_face) back_part(); // Make part back_panel 0,30,0
//face_plate_part(); // Make part face 0,-30,0
//mount_screws_part(); // Make part mount_screws 0,0,0
//caps_part(); // Make part buttons 0,-60,0
//knob_part(4); // Make part mode_knob 0,-30,0
//mask_part(); // Make part display_mask 0,0,0
//filter_part(); // Make part filter 0,0,0
//front_board_part(); // Make part front_board 0,0,0
//holder_part(); // Make part board_holder 0,0,0
//color(c_face) socket(); // Make part socket 0,0,0
//driver_part(); // Make part driver_board 0,0,0
//logic_part(); // Make part logic_board 0,0,0
//rotary_part(); // Make part mode_switch 0,0,0

//assembled_view(); // Ignore module

//assembled_view(); // Make view main 80,0,-25
//assembled_view(); // Make view front 90,0,0
//exploded_view(); // Make view exploded 70,0,-35
//assembled_view(); // Make view back 60,0,150
//assembled_view(back = false); // Make view inside 60,0,150
//section_view(); // Make view section 90,0,-90
//parts_view(); // Make view parts 40,0,20
//front_board_view(0); // Make view front_board_left 0,0,0
//front_board_view(1); // Make view front_board_right 0,0,0
//logic_board_view(); // Make view logic_board 0,0,0
