// KX155 NAV/COM: the radio stack's NAV/COM radio
//
// A home cockpit copy of the Bendix/King KX155 of the 172's radio stack,
// two of them (COM1/NAV1, COM2/NAV2), stacked in the cockpit sheet's radio
// cut-out with the transponder (radio.inc.scad). It shows the four
// frequencies like the real one, COM USE and STBY on the left, NAV USE
// and STBY on the right, on red 7 segment LED digits behind red filters,
// and the real face (Face design: white bezels round the displays, the
// sunk band with the flip buttons, the real lettering), and has the real
// knobs:
// - COM and NAV frequency: a dual concentric knob each, the big outer
//   knob for the MHz, the small inner one for the kHz (push: free button)
// - COM and NAV volume: small knobs on pots with a switch (turned fully
//   left: OFF)
// - COM and NAV flip-flop buttons (USE <-> STBY)
// COM shows 6 digits with three decimals, so the European 8.33 kHz
// channels fit (118.005); NAV has 5 (108.00). The 0.28" digits are 7.5 mm
// apart (the real ones are smaller), so the unit is wider than the real
// 6.25": the height (2.00") and the layout are the real ones.
//
// Inside: each frequency is two 3 digit modules (NAV leaves the first
// digit off, behind the face) driven by its own MAX7219, 4 per unit, in a
// chain (one MobiFlight LED Module with 4 modules: DIN, CLK, CS). The
// digits are on a perfboard for each frequency (USE and STBY share no
// line) right behind the filters, on their 2.54 mm grid (a frequency's
// modules 9 holes apart, so 0.36 mm apart; radio.inc.scad, Perfboards),
// each screwed onto two bosses on the plate
// (drawn: views com_board, nav_board, flip_boards); the MAX7219s are the cheap 8x8 matrix
// kit boards without the matrix, lying on the floor in rails, wired to the
// digit boards with jumpers. The encoders and the pots are nutted onto the
// face, the flip buttons press tactile switches on small perfboard pieces.
// Everything goes to an Arduino Nano of its own running MobiFlight, in
// lib's holder on the floor right of the driver boards (behind the NAV
// flip button), its USB jack at the back panel's USB slot (radio.inc.scad,
// Back panel; its stop bars keep the driver boards in their rails):
// dropped in, its far end
// clamped by a printed keeper with one screw, so the USB cable to the
// powered USB hub plugs in and out without moving it. Each pin is a line of its own
// (nano_pins; kx155.md has the table), so each unit is tested alone.
//
// Coordinates: radio.inc.scad (installed: x right, y backwards, z up).
// Printed: the body front side down, the face front side up (its
// lettering and the bezels' rims white, standing out of its front and the
// band's floor, face_white), the knobs on their front (their rings,
// pointers and PULL 25K white inlays flush with it; the COM inner knob is
// knob_inner_com), the flip caps on their flange (white, the arrows black
// inlays flush with the front), the Nano's keeper flat. Two
// colours: each a *_white (the flip cap's *_black) STL in the same place
// as its part; load both into the slicer as one object with two parts and
// give each its filament.
//
// Parts to buy, per unit:
// - 2 dual concentric encoders with push switch (EC11EBB24C03 type, enc_*)
// - 2 pots with switch, 6 mm shaft (pot_*), 10 kOhm linear
// - 2 tactile switches 6 x 6 mm, 5 mm high (tact)
// - 8 7 segment modules, 0.28", 3 digits, common cathode, red (dig_*)
// - 4 MAX7219 8x8 matrix kit boards (drv_board), leave the matrix off
// - 1 Arduino Nano (ATmega328P, 5 V, nano_*), a mini USB cable
// - 4 red transparent acrylic pieces, filter_t thick (filter_size)
// - 2 perfboards, 2.54 mm, 70 x 90 mm (pb_sheet): two digit boards
//   (48 x 23.5 mm) from each, the 2 flip switch boards from what is left
// - 54 male Dupont jumper wires, 20 cm (digit boards to the MAX7219s'
//   matrix sockets), one plug cut off, that end soldered on
// - M3: 4x M3x10 pan head + nuts (flanges onto the sheet), 1x M3x8 button
//   head self tapping (the Nano's keeper), 4x M3x8 pan head self tapping
//   (the back panel); M2: 12x M2x6 pan head self
//   tapping (boards onto the bosses, through grid holes drilled out to
//   2.4 mm)
//
// Assembly: filters into their frames on the plate back, digit boards
// onto their bosses (digits against the filters; the outer two in a
// little low, under the back panel's top corner bosses), flip caps in from the
// back, their switch boards onto the bosses. The pots' pins bent 90
// degrees backwards at their shoulders. The encoders and pots
// through the plate from the back, the face onto the plate, nuts on the
// front (they clamp the face). Driver boards into their rails from the
// back, the Nano into its holder, its keeper screwed on, wiring, the USB
// cable's mini plug through the back panel's slot and into the Nano, the
// back panel screwed on. Knobs pressed on last. Into the
// sheet, the 4 screws through the end flanges.

$fn = 64;

include <radio.inc.scad>

explode = 30;

// --- Dual concentric encoder, MEASURE (EC11EBB24C03 type; the bushing is a guess) ---
enc_bush = [9, 7];           // threaded bushing: diameter, length from the mounting face
enc_nut = [12, 2];           // its nut: across flats, thickness
enc_body = [12, 9, 13];      // body behind the mounting face: x, depth (y), z
enc_pins = 4;                // pins behind the body
enc_outer = [6, 15];         // outer (hollow) shaft: diameter, length from the mounting face
enc_inner = [3.5, 3.0, 25];  // inner shaft: diameter, across the flat, length
enc_push = 0.5;              // inner shaft push travel

// --- Pot with switch, MEASURE ---
pot_bush = [7, 7];
pot_nut = [10, 2];
pot_body = [17, 16];         // diameter, depth behind the mounting face (with the switch)
pot_shaft = [6, 15];         // diameter, length from the mounting face
pin_recess = 1;              // the floor under the pots' bent pins (pot_pins in radio.inc.scad), thinner by this

// --- MAX7219 kit boards (radio.inc.scad) ---
drv_n = 4;

// --- Display layout ---
// [label, digits shown]; each frequency is dig_mods modules, digits not
// shown are the first ones, behind the face
groups = [["USE", 6], ["STBY", 6], ["USE", 5], ["STBY", 5]];
dig_mods = 2;
// The digit boards' parts are on their 2.54 mm grid (pb): a frequency's
// two modules 9 holes apart, a board's two frequencies 20
mod_pitch = 9 * pb;
grp_pitch = 20 * pb;
dsp_margin = 2;              // first and last module to the inner wall
dig_z = 39;                  // digit center height
win_h = 12;
win_margin = 1.5;            // window beyond the shown digits
filter_over = 1.5;           // filter beyond the window
lip_w = 1;                   // frame around the filters

// --- Bottom row ---
row_z = 15.5;                // knobs
flip_z = 19.5;               // flip buttons

// --- Face design: the real KX155's ---
// A white bezel rim round each half's display (COM, NAV), raised like the
// lettering, its USE and STBY labels inside it under the digits; under the
// displays a band sunk into the face across the whole width, holding the
// flip buttons, "KX 155 TSO" left of the COM one and "COMM", "NAV" right
// of the frequency knobs; below it "OFF" under the COM volume knob, the
// BENDIX/KING logo over "PULL TEST" right of it, "PULL IDENT" right of
// the NAV volume knob and the photocell's dot. Across each half (COM,
// NAV) the volume knob, flip button and frequency knob stand where the
// real one's do, scaled to unit_w (row)
bezel_rim = 1.2;             // rim width
bezel_clear = 1;             // window to the rim
bezel_z = [28.5, 49.6];      // outer bottom, top
band_z = [16, 23.5];
band_depth = 0.4;            // sunk into the face's front
band_end = 1.5;              // band to the face's left and right ends
label_line = 3.4;            // two line labels: baseline to baseline
cell_d = 2;                  // photocell dot, through the face
cell_z = 7;

// --- Knobs ---
knob_gap = 0.5;             // knob back to the face
knob_gap_in = 1;             // inner knob back to the outer knob's front, more than enc_push
nut_clear = 0.5;
o_d = 22;                    // outer frequency knob
o_skirt = [25, 1.5];         // smooth flange at its back: diameter, height
o_front = 1.5;               // in front of the outer shaft's tip
o_ribs = 40;
i_d = 14;                    // inner frequency knob
i_front = 2.5;
i_ribs = 24;
v_d = 12.5;                  // volume knob, smooth like the real one
v_skirt = [14.5, 1.5];
v_front = 1.5;
v_ribs = 0;
// Their fronts, the real ones': white rings (inner, outer diameter), on
// the COM inner knob PULL 25K (condensed to v_squeeze of its width, at
// btn_text_min, reading upwards), a pointer on the volume knobs (from the
// middle out to the ring); white inlays flush with the front
o_ring = [16, 17.6];
i_ring = [10.2, 11.8];
v_ring = [8.6, 10.2];
v_pointer = [2, 0.8];        // from this far out of the middle, wide
pull_font = "Liberation Sans";   // regular: bold squeezed fills its letters in
pull_squeeze = 0.6;
pull_bold = 0.15;            // strokes wider each side, after the squeeze
v_turn = [30, 140];          // COM, NAV pointer in the views, degrees left of up

// --- Flip buttons ---
flip_btn = [8, 4.5];         // x, z, at the face
flip_out = 2.5;              // in front of the face
flip_flange = [11, 7.5, 1.2];
flip_play = 0.2;
flip_board = [24, 9.5];      // switch perfboard: x, z
flip_boss_dx = 3.5 * pb;     // its screws, on its grid

// --- Body ---
drv_y0 = 22;                 // driver boards from here back
// --- Nano pins, in the order of kx155.md's table ---
nano_pins = [["D2", "MAX7219 DIN"], ["D3", "MAX7219 CS"], ["D4", "MAX7219 CLK"],
             ["D5", "COM outer A"], ["D6", "COM outer B"], ["D7", "COM inner A"], ["D8", "COM inner B"],
             ["D9", "NAV outer A"], ["D10", "NAV outer B"], ["D11", "NAV inner A"], ["D12", "NAV inner B"],
             ["A0", "COM push"], ["A1", "NAV push"], ["A2", "COM flip"], ["A3", "NAV flip"],
             ["A4", "COM on/off"], ["A5", "NAV on/off"], ["A6", "COM volume"], ["A7", "NAV volume"]];

// --- Calculated ---
gw = (dig_mods - 1) * mod_pitch + dig_mod.x;   // a frequency's modules
gap_use = grp_pitch - gw;    // between USE and STBY
x_in0 = flange_w + wall;
gx0 = x_in0 + dsp_margin;
// between COM and NAV: what is left of the stack's width (unit_w)
gap_half = unit_w - flange_w - wall - dsp_margin - gx0 - 4 * gw - 2 * gap_use;
gx = [gx0, gx0 + gw + gap_use, gx0 + 2 * gw + gap_use + gap_half, gx0 + 3 * gw + 2 * gap_use + gap_half];
x_in1 = gx[3] + gw + dsp_margin;
function hidden(i) = dig_mods * dig_n - groups[i][1];
// The middle of digit d (0: the first, hidden or not) of frequency i
function dig_x(i, d) = gx[i] + floor(d / dig_n) * mod_pitch + (d % dig_n + 0.5) * dig_pitch;
function vx(i) = dig_x(i, hidden(i)) - dig_pitch / 2;
function vw(i) = dig_x(i, dig_mods * dig_n - 1) + dig_pitch / 2 - vx(i);
function win(i) = [vx(i) - win_margin, dig_z - win_h / 2, vw(i) + 2 * win_margin, win_h];
function filter_size(i) = [vw(i) + 2 * (win_margin + filter_over), win_h + 2 * filter_over];

dig_y0 = plate_t + filter_t;                 // digit fronts
board_y = dig_y0 + dig_mod.y;                // digit boards' front
board_z0 = 24.8;
board_z1 = unit_h - wall - 0.5;
// A digit board for each frequency (i: 0 COM USE, 1 COM STBY, 2 NAV USE,
// 3 NAV STBY), USE and STBY sharing no line: [x0, x1]
board_x = [for (i = [0 : 3]) [gx[i] - 1.5, gx[i] + gw + 1.5]];


// Bottom row: [kind, x, half], the real one's places scaled to unit_w
// (Face design), x from the half's left end (COM at 0, NAV at unit_w /
// 2); the COM flip button a little right of its place, for KX 155 TSO
k_vol = 0; k_flip = 1; k_freq = 2;
row_rel = [[k_vol, 22, 0], [k_flip, 58, 0], [k_freq, 82, 0],
           [k_vol, 23, 1], [k_flip, 48, 1], [k_freq, 80, 1]];
row = [for (r = row_rel) [r[0], r[1] + r[2] * unit_w / 2, r[2]]];
function row_x(k, h) = [for (r = row) if (r[0] == k && r[2] == h) r[1]][0];

// Knob positions, as distances in front of the plate (s = -y)
s_face = face_t;
o_tip = enc_outer[1] - plate_t;
o_back = s_face + knob_gap;
o_bore = o_tip - o_back;
o_len = o_bore + o_front;
i_tip = enc_inner[2] - plate_t;
i_back = o_back + o_len + knob_gap_in;
i_bore = i_tip - i_back;
i_len = i_bore + i_front;
v_tip = pot_shaft[1] - plate_t;
v_back = s_face + knob_gap;
v_bore = v_tip - v_back;
v_len = v_bore + v_front;
o_nut_recess = [corners(enc_nut[0]) + 1, s_face + enc_nut[1] + nut_clear - o_back];
o_bush_recess = [enc_bush[0] + 0.6, enc_bush[1] - plate_t + nut_clear - o_back];
v_nut_recess = [corners(pot_nut[0]) + 0.9, s_face + pot_nut[1] + nut_clear - v_back];
v_bush_recess = [pot_bush[0] + 0.6, pot_bush[1] - plate_t + nut_clear - v_back];

// The display bezels (h: 0 COM, 1 NAV) [x0, z0, x1, z1], outside the rim
function bezel_box(h) = [win(2 * h)[0] - bezel_clear - bezel_rim, bezel_z[0],
                         win(2 * h + 1)[0] + win(2 * h + 1)[2] + bezel_clear + bezel_rim, bezel_z[1]];
use_z = bezel_z[0] + bezel_rim + 0.8;        // USE and STBY baseline
band_mid = (band_z[0] + band_z[1]) / 2;
// The band's labels: KX 155 TSO between the COM volume knob and flip
// button, COMM and NAV (h) right of the frequency knob, from radio_x
kx_gap = [row_x(k_vol, 0) + v_skirt[0] / 2, row_x(k_flip, 0) - flip_btn.x / 2];
function radio_x(h) = row_x(k_freq, h) + o_skirt[0] / 2 + 1.5;
radio_w = 9;                 // COMM's width at label_size, measured
// Under the band right of the volume knobs, from pull_x: the BENDIX/KING
// logo (COM) at logo_z, under it PULL TEST and PULL IDENT (upper line's
// baseline pull_z), as the real one's
function pull_x(h) = row_x(k_vol, h) + v_skirt[0] / 2 + 1.5;
logo_font = "Liberation Sans:style=Bold Italic";
logo_w = 25.6;               // its width at label_size, measured
logo_z = band_z[0] - 1 - label_size;
pull_z = logo_z - 2 - label_size;
// The photocell's dot, between the COM frequency knob and the NAV volume knob
cell_x = (row_x(k_freq, 0) + o_skirt[0] / 2 + row_x(k_vol, 1) - v_skirt[0] / 2) / 2;

flip_y1 = plate_t + flip_flange.z;           // flange back = switch button top
flip_board_y = flip_y1 + tact.z + tact.y;    // switch board front
flip_cap_len = face_t + flip_out + plate_t;  // the part through the face

drv_pitch = drv_board.x - 2 * drv_over + 2 * fit + rail.x;
drv_span = drv_n * drv_pitch + rail.x;
drv_x0 = x_in0 + 1;                          // driver boards at the left wall
unit_d = drv_y0 + drv_board.y + 4;
drv_rails = [drv_x0, drv_pitch, drv_n, drv_y0, drv_y0 + drv_board.y];   // radio.inc.scad, Board rails
nano_x = rail_x(drv_rails, drv_n) + back_boss + 1 + nano_rail_hw;   // right of them (and of the last rail's back panel boss)
nano_y1 = unit_d;                            // its holder's jack stops at the back panel
nano_box = unit_nano_box(nano_x, nano_y1);

bed = [255, 255];

// --- The boards (radio.inc.scad, Perfboards) ---
// Digit boards (i, as board_x), from the front: the grid on the modules
// (their middles between two holes, their pin rows on holes)
function dg_g(i) = pb_grid(board_x[i][0], board_x[i][1], board_z0, board_z1,
                           [gx[i] + dig_mod.x / 2 - pb / 2, dig_z - dig_rows / 2 * pb]);
function dg_rect(i) = [board_x[i][0], board_z0, board_x[i][1], board_z1];
// Its two screws, each through a grid hole drilled out, 4.5 rows under
// the digits, the outermost holes far enough from the board's ends
board_boss_z = dig_z - 4.5 * pb;
function dg_screws(i) = let (g = dg_g(i), r = pb_h(g, [gx[i], board_boss_z]).y, e = pb_drill / 2 + 1.5)
   [[ceil(pb_c(g, [board_x[i][0] + e, 0]).x), r], [floor(pb_c(g, [board_x[i][1] - e, 0]).x), r]];
board_bosses = [for (i = [0 : 3], h = dg_screws(i)) pb_pos(dg_g(i), h)];
// Frequency i's MAX7219 lines: segments "<p>A".., the decimal point
// "<p>DP", digits "<p>d0".. from its first shown digit (a hidden one
// unwired), p its prefix: U. (USE) or S. (STBY)
function grp_pre(i) = i % 2 == 0 ? "U." : "S.";
function dg_name(i) = str(i < 2 ? "COM " : "NAV ", groups[i][0]);
function grp_digit(i, d) = d < hidden(i) ? "" : str(grp_pre(i), "d", d - hidden(i));
function dg_parts(i) = [for (m = [0 : dig_mods - 1])
   dig_on(dg_g(i), str(groups[i][0], " ", m + 1), [gx[i] + m * mod_pitch + dig_mod.x / 2, dig_z], grp_pre(i),
          [for (k = [0 : dig_n - 1]) grp_digit(i, m * dig_n + k)], dp = true)];
// Flip switch boards (h: 0 COM, 1 NAV): the grid on the switch (between
// two holes), the screws 3.5 holes beside it
function fl_g(h) = pb_grid(row_x(k_flip, h) - flip_board.x / 2, row_x(k_flip, h) + flip_board.x / 2,
                           flip_z - flip_board.y / 2, flip_z + flip_board.y / 2, [row_x(k_flip, h) - pb / 2, flip_z]);
function fl_rect(h) = [row_x(k_flip, h) - flip_board.x / 2, flip_z - flip_board.y / 2, row_x(k_flip, h) + flip_board.x / 2, flip_z + flip_board.y / 2];
function fl_screws(h) = [for (dx = [-flip_boss_dx, flip_boss_dx]) pb_h(fl_g(h), [row_x(k_flip, h) + dx, flip_z])];
function fl_parts(h) = [tact_on(fl_g(h), h == 0 ? "COM flip" : "NAV flip", [row_x(k_flip, h), flip_z])];

// --- Back panel (radio.inc.scad) ---
back_screws = concat(back_corners(unit_h), [rail_screw(drv_rails, 0), rail_screw(drv_rails, 1)]);
back_usb = [nano_x, unit_nano_z + nano_top_h + nano_usb.y / 2];   // the plug's middle
back_checks("KX155", unit_h, back_screws, back_usb);
module back_part() {
   back_panel(unit_h, unit_d, back_screws, back_usb, rail_stops(drv_rails));
}

// --- Board checks ---
for (i = [0 : 3]) {
   name = str(dg_name(i), " digit board");
   pb_checks(name, dg_parts(i), dg_g(i));
   pb_on_grid(name, dg_g(i), dg_parts(i));
   pb_screw_checks(name, dg_g(i), dg_parts(i), dg_screws(i), dg_rect(i));
   pb_sheet_check(name, board_x[i][1] - board_x[i][0], board_z1 - board_z0);
   for (m = [0 : dig_mods - 1])
      let (c = pb_c(dg_g(i), [gx[i] + m * mod_pitch + dig_mod.x / 2, dig_z]))
         assert(abs(c.x - floor(c.x) - 0.5) < 0.01 && abs(c.y - floor(c.y) - 0.5) < 0.01, str(name, ": a module is off the grid"));
   for (f = ["A", "B", "C", "D", "E", "F", "G", "DP"])
      assert(pb_in(str(grp_pre(i), f), pb_nets(dg_parts(i))), str(name, ": no segment ", f));
   if (i % 2 == 0) assert(board_x[i][1] + 0.5 <= board_x[i + 1][0], str(name, " runs into the next"));
   for (s = dg_screws(i))
      assert(abs(pb_pos(dg_g(i), s).y - board_boss_z) < 0.01, str(name, ": a screw is off the grid"));
}
for (h = [0, 1]) {
   fname = h == 0 ? "COM flip board" : "NAV flip board";
   pb_checks(fname, fl_parts(h), fl_g(h));
   pb_on_grid(fname, fl_g(h), fl_parts(h));
   pb_screw_checks(fname, fl_g(h), fl_parts(h), fl_screws(h), fl_rect(h));
   for (k = [0, 1])
      assert(norm(pb_pos(fl_g(h), fl_screws(h)[k]) - [row_x(k_flip, h) + [-1, 1][k] * flip_boss_dx, flip_z]) < 0.01, str(fname, ": a screw is off the grid"));
}
pb_sheet_check("Flip board", flip_board.x, flip_board.y);

// --- Checks ---
assert(abs(x_in1 + wall + flange_w - unit_w) < 0.01, "The KX155's layout is not unit_w wide, change unit_w in radio.inc.scad");
assert(unit_w <= bed.x && unit_d <= bed.y, "Body does not fit the bed");
assert(row_z + o_skirt[0] / 2 + 1 <= dig_z - win_h / 2, "Frequency knobs run into the windows");
assert(row_z - o_skirt[0] / 2 >= 1.5, "Frequency knobs run off the face's bottom");
assert(row_z + enc_body.z / 2 <= board_z0 - 0.5, "Encoders hit the digit boards");
assert(row_z + pot_body[0] / 2 <= board_z0 - 0.5, "Pots hit the digit boards");
assert(flip_z + flip_board.y / 2 <= board_z0 - 0.5, "Flip switch boards hit the digit boards");
assert(row_z - pot_body[0] / 2 >= wall + 0.5, "Pots hit the floor");
assert(row_z - pot_low >= wall - pin_recess + 0.5, "The pots' bent pins hit the floor");
assert(wall - pin_recess >= 0.8, "Floor too thin under the pots' pins");
// the recess under a pot's pins [x0, y0, x1, y1]
function pin_recess_box(x) = [x - pot_block / 2 - 0.5, plate_t, x + pot_block / 2 + 0.5, plate_t + pot_pins[2] + pot_pins[3] + 1];
assert(row_x(k_vol, 0) - pot_body[0] / 2 >= x_in0 + 0.5, "COM volume pot hits the left wall");
assert(row_x(k_freq, 1) + enc_body.x / 2 <= x_in1 - 0.5, "NAV encoder hits the right wall");
assert(row_x(k_freq, 1) + o_skirt[0] / 2 <= unit_w - flange_w, "NAV knob runs onto the flange");
for (h = [0, 1]) {
   assert(row_x(k_vol, h) + v_skirt[0] / 2 + 1 <= row_x(k_flip, h) - flip_flange.x / 2, "Volume knob too close to the flip button");
   assert(row_x(k_vol, h) + pot_body[0] / 2 + 0.5 <= row_x(k_flip, h) - flip_board.x / 2, "Pot hits the flip switch board");
   assert(row_x(k_flip, h) + flip_board.x / 2 + 0.5 <= row_x(k_freq, h) - enc_body.x / 2, "Flip switch board hits the encoder");
   assert(row_x(k_flip, h) + flip_btn.x / 2 + 1 <= row_x(k_freq, h) - o_skirt[0] / 2, "Flip button too close to the frequency knob");
}
assert(row_x(k_freq, 0) + o_skirt[0] / 2 + 1 <= row_x(k_vol, 1) - v_skirt[0] / 2, "COM frequency knob too close to the NAV volume knob");
assert(row_x(k_freq, 0) + enc_body.x / 2 + 0.5 <= row_x(k_vol, 1) - pot_body[0] / 2, "COM encoder hits the NAV pot");
assert(board_boss_z + pb_boss_d / 2 <= dig_z - win_h / 2 - filter_over - fit, "Digit board bosses hit the filters");
assert(gap_half >= 4, "No room between COM and NAV, widen unit_w in radio.inc.scad");
assert(dig_z + dig_mod.z / 2 <= board_z1 && dig_z + win_h / 2 + filter_over + fit + lip_w <= unit_h - wall, "Digits do not fit under the top wall");
assert(dig_char_h <= win_h - 2, "Window lower than the digits");
assert(enc_bush[1] - plate_t - face_t >= enc_nut[1] + 1, "Encoder bushing too short for the face and its nut");
assert(pot_bush[1] - plate_t - face_t >= pot_nut[1] + 1, "Pot bushing too short for the face and its nut");
assert(o_bore - o_bush_recess[1] >= 5, "Outer knob holds too little of its shaft");
assert(i_bore >= 5, "Inner knob holds too little of its shaft");
assert(v_bore - v_bush_recess[1] >= 5, "Volume knob holds too little of its shaft");
assert(knob_gap_in >= enc_push + 0.3, "Inner knob touches the outer one when pushed");
assert(o_skirt[0] / 2 - o_nut_recess[0] / 2 >= 1, "Outer knob skirt too thin around the nut");
assert(v_skirt[0] / 2 - v_nut_recess[0] / 2 >= 0.8, "Volume knob skirt too thin around the nut");
assert(i_d / 2 + 1 <= o_d / 2 - 2, "Inner knob not smaller than the outer one");
assert(flip_boss_dx - pb_boss_d / 2 >= flip_flange.x / 2 + 0.5, "Flip bosses hit the cap flange");
assert(drv_span <= x_in1 - x_in0 - 1, "Driver boards do not fit side by side");
assert(drv_y0 >= plate_t + max(pot_body[1], enc_body.y + enc_pins, flip_board_y + board_t) + 3, "Driver boards too close to the parts on the face");
assert(wall + rail.y + drv_high <= board_z0 || drv_y0 >= board_y + board_t + 3, "Driver boards hit the digit boards");
assert(dig_mods * dig_n >= groups[0][1] && dig_mods * dig_n >= groups[2][1], "Not enough digits for a frequency");
assert(nano_box[2] <= x_in1 - 0.5, "Nano's holder does not fit right of the driver boards");
assert(nano_box[1] >= flip_board_y + board_t + 0.5
       || nano_box[0] >= row_x(k_flip, 1) + flip_board.x / 2 + 0.5 || unit_nano_top <= flip_z - flip_board.y / 2 - 0.5,
       "Nano's holder runs into the NAV flip switch board");
assert(unit_nano_top <= row_z - enc_body.z / 2 - 0.5 || nano_box[2] <= row_x(k_freq, 1) - enc_body.x / 2 - 0.5
       || nano_box[1] >= plate_t + enc_body.y + enc_pins + 0.5, "Nano's holder runs into the NAV encoder");
assert(nano_box[0] >= row_x(k_vol, 1) + pot_body[0] / 2 + 0.5
       || nano_box[1] >= plate_t + pot_body[1] + 0.5 || unit_nano_top <= row_z - pot_body[0] / 2 - 0.5, "Nano's holder runs into the NAV pot");
assert(unit_nano_top <= unit_h - wall - 0.5, "Nano's holder hits the top");
for (h = [0, 1]) let (b = pin_recess_box(row_x(k_vol, h)))
   assert(b[0] >= x_in0 && (b[2] + 0.5 <= nano_box[0] || nano_box[1] >= b[3] + 0.5), "The pins' floor recess runs into the wall or the Nano's holder");
assert(len(nano_pins) == 19, "A pin per line: 17 digital, 2 analog");
// Face design
assert(bezel_z[0] >= row_z + o_skirt[0] / 2 + knob_gap, "Frequency knobs run into the display bezels");
assert(use_z + label_size <= dig_z - win_h / 2, "USE and STBY labels run into the windows");
assert(dig_z + win_h / 2 + bezel_clear <= bezel_z[1] - bezel_rim && bezel_z[1] <= unit_h - 0.5, "Display bezels do not fit under the top");
assert(bezel_box(0)[0] >= mount_inset + 5.6 / 2 + 0.5 && bezel_box(1)[2] <= unit_w - mount_inset - 5.6 / 2 - 0.5,
       "Display bezels run under the mount screws' heads");
assert(bezel_box(0)[2] + 2 <= bezel_box(1)[0], "COM and NAV display bezels run together");
assert(band_z[1] + 1 <= bezel_z[0], "The band runs into the display bezels");
assert(band_z[0] + 0.5 <= flip_z - flip_btn.y / 2 && flip_z + flip_btn.y / 2 + 0.5 <= band_z[1], "Flip buttons are not in the band");
assert(face_t - band_depth >= 0.6, "The band leaves the face too thin");
// the labels' widths at label_size, with a millimetre each side
assert(kx_gap[1] - kx_gap[0] >= 23, "No room for KX 155 TSO in the band");
assert(radio_x(0) + radio_w + 1 <= row_x(k_vol, 1) - v_skirt[0] / 2, "No room for COMM in the band");
assert(radio_x(1) + radio_w + 1 <= unit_w - band_end, "No room for NAV in the band");
assert(pull_z - label_line >= 1.5, "PULL TEST and PULL IDENT do not fit under the logo");
assert(row_z - v_skirt[0] / 2 - 1 - label_size >= 1.5, "OFF does not fit under the COM volume knob");
assert(pull_x(0) + logo_w + 1 <= row_x(k_freq, 0) - o_skirt[0] / 2, "No room for the BENDIX/KING logo");
for (r = [[o_ring, o_d, i_d], [i_ring, i_d, 0], [v_ring, v_d, 0]])
   assert(r[0][1] <= r[1] - 2 && r[0][0] >= r[2] + 1 && r[0][1] - r[0][0] >= 1.2, "A knob's ring is off its front or too thin");
assert(2 * btn_text_min + 0.8 <= i_ring[0] - 2 && pull_squeeze * 10.6 <= i_ring[0] - 2, "PULL 25K does not fit inside the inner knob's ring");
assert(cell_x - cell_d / 2 >= row_x(k_freq, 0) + o_skirt[0] / 2 + 1 && cell_x + cell_d / 2 <= row_x(k_vol, 1) - v_skirt[0] / 2 - 1,
       "No room for the photocell's dot");

// --- 2D shapes in x/z ---

module windows_2d(grow = 0) {
   for (i = [0 : 3])
      translate([win(i)[0] - grow, win(i)[1] - grow])
         square([win(i)[2] + 2 * grow, win(i)[3] + 2 * grow]);
}

module flip_slots_2d(grow) {
   for (h = [0, 1])
      translate([row_x(k_flip, h), flip_z])
         square([flip_btn.x + 2 * grow, flip_btn.y + 2 * grow], center = true);
}

// Bushing holes, d grown by grow
module bush_holes_2d(grow) {
   for (r = row)
      if (r[0] != k_flip)
         translate([r[1], row_z])
            circle(d = (r[0] == k_freq ? enc_bush[0] : pot_bush[0]) + grow);
}

// The lettering on the face's front
module labels_2d() {
   // USE and STBY inside the bezels, under their digits
   for (i = [0 : 3])
      translate([vx(i) + vw(i) / 2, use_z])
         label_text(groups[i][0], size = label_size, halign = "center");
   translate([row_x(k_vol, 0), row_z - v_skirt[0] / 2 - 1 - label_size])
      label_text("OFF", size = label_size, halign = "center");
   translate([pull_x(0), logo_z])
      offset(delta = label_bold)
         text("BENDIX/KING", size = label_size, font = logo_font,
              spacing = 1 + 2 * label_bold / (0.45 * label_size));
   for (h = [0, 1])
      translate([pull_x(h), pull_z]) {
         label_text("PULL", size = label_size);
         translate([0, -label_line]) label_text(h == 0 ? "TEST" : "IDENT", size = label_size);
      }
}

// The lettering in the band: KX 155 TSO between the COM volume knob and
// flip button, COMM and NAV right of the frequency knobs
module band_labels_2d() {
   translate([(kx_gap[0] + kx_gap[1]) / 2, band_mid])
      label_text("KX 155 TSO", size = label_size, halign = "center", valign = "center");
   for (h = [0, 1])
      translate([radio_x(h), band_mid])
         label_text(h == 0 ? "COMM" : "NAV", size = label_size, valign = "center");
}

// The display bezels' rims, white
module bezels_2d() {
   for (h = [0, 1])
      let (b = bezel_box(h))
         difference() {
            translate([b[0], b[1]]) square([b[2] - b[0], b[3] - b[1]]);
            translate([b[0] + bezel_rim, b[1] + bezel_rim]) square([b[2] - b[0] - 2 * bezel_rim, b[3] - b[1] - 2 * bezel_rim]);
         }
}

// The band, sunk into the face's front, not over the pots' tab pockets
// behind it
module band_2d() {
   difference() {
      translate([band_end, band_z[0]]) square([unit_w - 2 * band_end, band_z[1] - band_z[0]]);
      for (h = [0, 1])
         let (b = pot_tab_box(row_x(k_vol, h), row_z))
            translate([b[0] - 1, b[1] - 1]) square([b[2] - b[0] + 2, b[3] - b[1] + 2]);
   }
}

// --- Printed parts ---

// The body behind the face: plate, walls and what is on them, one print,
// front side down
module unit_body() {
   difference() {
      union() {
         ext_y(0, plate_t)
            unit_face_2d(unit_w);
         // Walls
         ext_y(0, unit_d)
            difference() {
               translate([flange_w, 0]) square([unit_w - 2 * flange_w, unit_h]);
               translate([x_in0, wall]) square([x_in1 - x_in0, unit_h - 2 * wall]);
            }
         // Filter frames
         ext_y(plate_t - 0.01, filter_t + 0.01)
            for (i = [0 : 3])
               let (f = filter_size(i), c = [vx(i) + vw(i) / 2, dig_z])
                  difference() {
                     translate(c) square([f.x + 2 * (fit + lip_w), f.y + 2 * (fit + lip_w)], center = true);
                     translate(c) square([f.x + 2 * fit, f.y + 2 * fit], center = true);
                  }
         // Digit board bosses
         for (b = board_bosses)
            boss(b.x, b.y, board_y, pb_boss_d, pb_pilot);
         // Flip switch board bosses
         for (h = [0, 1], dx = [-flip_boss_dx, flip_boss_dx])
            boss(row_x(k_flip, h) + dx, flip_z, flip_board_y, pb_boss_d, pb_pilot);
         // Driver board rails, the back panel's bosses
         board_rails(drv_rails, unit_d);
         for (p = back_screws)
            back_boss_body(p, unit_h, unit_d);
         // The Nano's holder
         unit_nano_holder(nano_x, nano_y1);
      }
      // Windows, a bit bigger than the face's
      ext_y(-1, plate_t + 1.01)
         windows_2d(0.5);
      ext_y(-1, plate_t + 2)
         union() {
            bush_holes_2d(0.4);
            flip_slots_2d(flip_play);
            mount_holes_2d(unit_w);
         }
      unit_nano_holes(nano_x, nano_y1);
      board_slots(drv_rails, unit_d);
      for (p = back_screws)
         back_boss_hole(p, unit_d);
      for (h = [0, 1]) {
         pot_tab_pocket(row_x(k_vol, h), row_z);
         // room for the bent pins in the floor
         let (b = pin_recess_box(row_x(k_vol, h)))
            translate([b[0], b[1] - 0.01, wall - pin_recess]) cube([b[2] - b[0], b[3] - b[1] + 0.01, pin_recess + 0.01]);
      }
      // Version on the back of the right flange
      gitrev_cut(unit_w - flange_w / 2, unit_h / 2);
   }
}

// The face, in front of the plate (y from -face_t to 0), a print of its
// own, front side up, the band sunk into it; face_labels (and the
// bezels' rims) stand out of its front and the band
module face() {
   difference() {
      ext_y(-face_t, face_t)
         unit_face_2d(unit_w);
      ext_y(-face_t - 1, band_depth + 1)
         band_2d();
      ext_y(-face_t - 1, face_t + 2)
         union() {
            windows_2d();
            bush_holes_2d(0.4);
            flip_slots_2d(flip_play);
            mount_holes_2d(unit_w);
            translate([cell_x, cell_z]) circle(d = cell_d, $fn = 24);
         }
      for (h = [0, 1]) pot_tab_pocket(row_x(k_vol, h), row_z);
   }
}

// The lettering, white, standing out of the face's front and the band's
// floor
module face_labels() {
   face_raised() {
      labels_2d();
      bezels_2d();
   }
   ext_y(-face_t + band_depth - label_raise, label_raise)
      band_labels_2d();
}

module knob_outer() {
   difference() {
      knob_body(o_d, o_len, o_ribs, o_skirt);
      recesses(o_nut_recess, o_bush_recess);
      crush_bore(enc_outer[0], 0, o_bore);
      // Inner shaft through the front
      translate([0, 0, -1]) cylinder(d = enc_inner[0] + 1.2, h = o_len + 2, $fn = 32);
      knob_inlay(o_len, 0.01) ring_2d(o_ring);
   }
}

// A knob's white inlay (its children, 2D), flush with its front at z=len
module knob_inlay(len, over = 0) {
   translate([0, 0, len - label_depth])
      linear_extrude(label_depth + over)
         children();
}

module ring_2d(r) {
   difference() {
      circle(d = r[1], $fn = 96);
      circle(d = r[0], $fn = 96);
   }
}

// The COM inner knob's PULL 25K, two lines reading upwards
module pull_2d() {
   rotate(90)
      offset(delta = pull_bold)
         scale([pull_squeeze, 1])
            for (l = [0, 1])
               translate([0, (0.5 - l) * (btn_text_min + 0.9) - btn_text_min / 2])
                  text(["PULL", "25K"][l], size = btn_text_min, font = pull_font, halign = "center", spacing = 1.12);
}

module knob_inner_inlay_2d(com) {
   ring_2d(i_ring);
   if (com) pull_2d();
}

module knob_vol_inlay_2d() {
   ring_2d(v_ring);
   translate([-v_pointer[1] / 2, v_pointer[0]]) square([v_pointer[1], (v_ring[0] + v_ring[1]) / 4 - v_pointer[0]]);
}

// com: the COM knob, PULL 25K on its front
module knob_inner(com = false) {
   difference() {
      knob_body(i_d, i_len, i_ribs);
      knob_inlay(i_len, 0.01) knob_inner_inlay_2d(com);
      translate([0, 0, -1])
         intersection() {
            cylinder(d = enc_inner[0] + 2 * bore_play, h = i_bore + 1, $fn = 32);
            translate([-enc_inner[0], -enc_inner[0] + enc_inner[1] - enc_inner[0] / 2 + bore_play, 0])
               cube([2 * enc_inner[0], enc_inner[0], i_bore + 1]);
         }
   }
}

module knob_vol() {
   difference() {
      knob_body(v_d, v_len, v_ribs, v_skirt);
      recesses(v_nut_recess, v_bush_recess);
      crush_bore(pot_shaft[0], 0, v_bore);
      knob_inlay(v_len, 0.01) knob_vol_inlay_2d();
   }
}

// Flip-flop button, flange back at z=0, front to +z, the arrows' pocket
// in its front (flip_arrows fills it)
module flip_cap() {
   translate([-flip_flange.x / 2, -flip_flange.y / 2, 0])
      cube([flip_flange.x, flip_flange.y, flip_flange.z + 0.01]);
   difference() {
      translate([-flip_btn.x / 2, -flip_btn.y / 2, 0])
         cube([flip_btn.x, flip_btn.y, flip_flange.z + flip_cap_len]);
      flip_arrows(over = 0.01);
   }
}

// The flip cap's arrows, black, flush with its front (the cap is white)
module flip_arrows(over = 0) {
   translate([0, 0, flip_flange.z + flip_cap_len - label_depth])
      linear_extrude(label_depth + over)
         arrows_2d();
}

// Two arrows, the upper to the right, the lower to the left
module arrows_2d() {
   for (s = [1, -1])
      translate([0, s * 0.9])
         scale([s, 1]) {
            translate([-2.6, -0.3]) square([4, 0.6]);
            polygon([[1.2, -0.9], [2.8, 0], [1.2, 0.9]]);
         }
}

// --- View-only parts ---

// A frequency's digits, s without the point, the point after digit p
module frequency_2d(i, s, p) {
   n = groups[i][1];
   for (j = [0 : n - 1])
      translate([dig_x(i, hidden(i) + j), dig_z])
         digit_2d(s[j], j == p);
}

// Frequency i's digits (its modules and lit segments), s its digits
module frequency_part(i, s) {
   for (m = [0 : dig_mods - 1])
      translate([gx[i] + m * mod_pitch, dig_y0, dig_z])
         digit_module_part();
   color(c_lit)
      ext_y(dig_y0 - 0.05, 0.06)
         frequency_2d(i, s, 2);
}

module digits_part(freqs) {
   for (i = [0 : 3])
      frequency_part(i, freqs[i]);
}

module filters_part() {
   color(c_filter, 0.45)
      for (i = [0 : 3])
         let (f = filter_size(i))
            translate([vx(i) + vw(i) / 2 - f.x / 2, plate_t, dig_z - f.y / 2])
               cube([f.x, filter_t, f.y]);
}

// --- Board drawings ---
// The USE and STBY boards of COM (h 0) or NAV (1), side by side as built
module digit_board_view(h) {
   for (i = [2 * h, 2 * h + 1])
      pb_drawing(dg_rect(i), dg_g(i), dg_parts(i), [for (s = dg_screws(i)) pb_pos(dg_g(i), s)], jumpers = pb_nets(dg_parts(i)),
                 title = str(groups[i][0], " digit board"));
   translate([(board_x[2 * h][0] + board_x[2 * h + 1][1]) / 2, board_z1 + 6, 0.6]) color("#222222") linear_extrude(0.05)
      text(str(h == 0 ? "COM" : "NAV", " digit boards, seen from the front (the parts' side)"), size = 1.6, font = font, halign = "center", valign = "bottom");
   pb_legend([board_x[2 * h][0] + 2, board_z0 - 3], true,
             "jumper wire soldered on here, to the MAX7219's matrix socket: U. the USE frequency's, S. the STBY's (A..G, DP the segments, d0.. the digits from the left)");
}

module flip_board_view() {
   for (h = [0, 1]) translate([(h - row_x(k_flip, h)) + h * (flip_board.x + 12), 0])
      pb_drawing(fl_rect(h), fl_g(h), fl_parts(h), [for (dx = [-flip_boss_dx, flip_boss_dx]) [row_x(k_flip, h) + dx, flip_z]],
                 jumpers = [fl_parts(h)[0][1], "GND"], title = str(h == 0 ? "COM" : "NAV", " flip board, from the front"));
   translate([-flip_board.x / 2, flip_z - flip_board.y / 2 - 3]) pb_legend([0, 0], true, "wire soldered on here, to the Nano's pin of that name (nano_pins) and its GND");
}

// The digit boards of COM (h 0) or NAV (1)
module digit_board_part(h) {
   color(c_board)
      for (i = [2 * h, 2 * h + 1])
         translate([board_x[i][0], board_y, board_z0])
            cube([board_x[i][1] - board_x[i][0], board_t, board_z1 - board_z0]);
}

// Digit board h with its two frequencies' digits
module display_part(h, freqs) {
   digit_board_part(h);
   for (i = [2 * h, 2 * h + 1])
      frequency_part(i, freqs[i]);
}

module flip_boards_part() {
   color(c_board)
      for (h = [0, 1])
         translate([row_x(k_flip, h) - flip_board.x / 2, flip_board_y, flip_z - flip_board.y / 2])
            cube([flip_board.x, board_t, flip_board.y]);
   for (h = [0, 1])
      translate([row_x(k_flip, h), flip_y1, flip_z])
         tact_part();
}

module boards_part() {
   for (h = [0, 1])
      digit_board_part(h);
   flip_boards_part();
}

module drivers_part() {
   for (i = [0 : drv_n - 1])
      translate([rail_board_x0(drv_rails, i), drv_y0, rail_board_z])
         driver_board_part();
}

// Encoder and its nut, mounting face at y=plate_t
module encoder_part(x) {
   translate([x, 0, row_z]) {
      color(c_steel) {
         translate([-enc_body.x / 2, plate_t, -enc_body.z / 2]) cube(enc_body);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = enc_bush[0], h = enc_bush[1], $fn = 32);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = enc_outer[0], h = enc_outer[1], $fn = 32);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = enc_inner[0], h = enc_inner[1], $fn = 24);
         for (dx = [-2.5, 0, 2.5])
            translate([dx - 0.4, plate_t + enc_body.y, -enc_body.z / 2 + 1]) cube([0.8, enc_pins, 0.8]);
      }
      color("#d0d0d0") translate([0, -face_t, 0]) rotate([90, 0, 0]) cylinder(d = corners(enc_nut[0]), h = enc_nut[1], $fn = 6);
   }
}

module pot_part(x) {
   translate([x, 0, row_z]) {
      color(c_steel) {
         rotate([-90, 0, 0]) translate([0, 0, plate_t]) cylinder(d = pot_body[0], h = pot_body[1], $fn = 48);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = pot_bush[0], h = pot_bush[1], $fn = 32);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = pot_shaft[0], h = pot_shaft[1], $fn = 32);
      }
      color("#d0d0d0") translate([0, -face_t, 0]) rotate([90, 0, 0]) cylinder(d = corners(pot_nut[0]), h = pot_nut[1], $fn = 6);
   }
   color(c_steel) pot_tab_part(x, row_z);
}

// A knob in place: along -y, its back s in front of the plate
module place_knob(x, s) {
   translate([x, -s, row_z]) rotate([90, 0, 0]) children();
}

module outer_knobs_part(e = 0) {
   for (h = [0, 1])
      place_knob(row_x(k_freq, h), o_back + e) {
         color(c_knob) knob_outer();
         color(c_label) knob_inlay(o_len) ring_2d(o_ring);
      }
}

module inner_knobs_part(e = 0) {
   for (h = [0, 1])
      place_knob(row_x(k_freq, h), i_back + 2 * e) {
         color(c_knob) knob_inner(h == 0);
         color(c_label) knob_inlay(i_len) knob_inner_inlay_2d(h == 0);
      }
}

module volume_knobs_part(e = 0) {
   for (h = [0, 1])
      place_knob(row_x(k_vol, h), v_back + e) rotate(v_turn[h]) {
         color(c_knob) knob_vol();
         color(c_label) knob_inlay(v_len) knob_vol_inlay_2d();
      }
}

module flip_caps_part(e = 0) {
   color(c_label)
      for (h = [0, 1])
         translate([row_x(k_flip, h), flip_y1 - 2 * e, flip_z]) rotate([90, 0, 0]) flip_cap();
   color(c_knob)
      for (h = [0, 1])
         translate([row_x(k_flip, h), flip_y1 - 2 * e, flip_z]) rotate([90, 0, 0]) flip_arrows();
}

module knobs_part(e = 0) {
   outer_knobs_part(e);
   inner_knobs_part(e);
   volume_knobs_part(e);
   flip_caps_part(e);
}

// The face with its lettering, e in front of its place
module face_plate_part(e = 0) {
   translate([0, -e, 0]) {
      color(c_face) face();
      color(c_label) face_labels();
   }
}

module mount_screws_part() {
   for (p = unit_holes(unit_w))
      translate([p.x, -face_t, p.y]) mount_screw(plate_t + face_t + 8);
}

module face_part(e = 0) {
   face_plate_part(e);
   mount_screws_part();
}

// Frequencies on the four windows: COM USE, COM STBY, NAV USE, NAV STBY
freqs1 = ["118005", "132855", "10850", "11330"];
freqs2 = ["121500", "119180", "11010", "10990"];

module encoders_part() {
   for (h = [0, 1])
      encoder_part(row_x(k_freq, h));
}

module pots_part() {
   for (h = [0, 1])
      pot_part(row_x(k_vol, h));
}

module parts_inside(freqs) {
   digits_part(freqs);
   filters_part();
   boards_part();
   drivers_part();
   unit_nano_part(nano_x, nano_y1);
   encoders_part();
   pots_part();
}

// back: with the back panel on
module assembled_view(freqs = freqs1, back = true) {
   color(c_face) unit_body();
   if (back) color(c_face) back_part();
   face_part();
   knobs_part();
   parts_inside(freqs);
}

module exploded_view(e = explode) {
   color(c_face) unit_body();
   color(c_face) translate([0, e, 0]) back_part();
   face_part(e);
   translate([0, -e, 0]) knobs_part(e);
   parts_inside(freqs1);
}

// Cut through the COM frequency knob's axis, seen from the left
module cut() {
   render()
      intersection() {
         children();
         translate([row_x(k_freq, 0), -60, -1]) cube([200, 200, unit_h + 2]);
      }
}

module section_view() {
   color(c_plate) cut() unit_body();
   color(c_face) cut() face();
   color(c_knob) cut() knobs_part();
   color(c_steel) cut() encoder_part(row_x(k_freq, 0));
   color(c_board) cut() boards_part();
   color(c_filter) cut() filters_part();
   color(c_part) cut() digits_part(freqs1);
}

// The frame's cockpit view (frame/frame.scad) takes the units from here
module cockpit_kx155(second = false) {
   assembled_view(second ? freqs2 : freqs1);
}

module knobs_view() {
   color(c_knob) knob_outer();
   color(c_label) knob_inlay(o_len) ring_2d(o_ring);
   translate([0, 0, o_len + knob_gap_in]) {
      color(c_knob) knob_inner(true);
      color(c_label) knob_inlay(i_len) knob_inner_inlay_2d(true);
   }
   translate([30, 0, 0]) {
      color(c_knob) knob_vol();
      color(c_label) knob_inlay(v_len) knob_vol_inlay_2d();
   }
   color(c_label) translate([50, 0, 0]) flip_cap();
   color(c_knob) translate([50, 0, 0]) flip_arrows();
}

rotate([90, 0, 0]) unit_body(); // Make module body
rotate([-90, 0, 0]) face(); // Make module face
rotate([-90, 0, 0]) face_labels(); // Make module face_white
translate([0, 0, o_len]) rotate([180, 0, 0]) knob_outer(); // Make module knob_outer
translate([0, 0, o_len]) rotate([180, 0, 0]) knob_inlay(o_len) ring_2d(o_ring); // Make module knob_outer_white
translate([0, 0, i_len]) rotate([180, 0, 0]) knob_inner(); // Make module knob_inner
translate([0, 0, i_len]) rotate([180, 0, 0]) knob_inlay(i_len) knob_inner_inlay_2d(false); // Make module knob_inner_white
translate([0, 0, i_len]) rotate([180, 0, 0]) knob_inner(true); // Make module knob_inner_com
translate([0, 0, i_len]) rotate([180, 0, 0]) knob_inlay(i_len) knob_inner_inlay_2d(true); // Make module knob_inner_com_white
translate([0, 0, v_len]) rotate([180, 0, 0]) knob_vol(); // Make module knob_vol
translate([0, 0, v_len]) rotate([180, 0, 0]) knob_inlay(v_len) knob_vol_inlay_2d(); // Make module knob_vol_white
flip_cap(); // Make module flip_cap white
flip_arrows(); // Make module flip_cap_black
nano_holder_keeper(print = true); // Make module nano_keeper
rotate([-90, 0, 0]) translate([0, -unit_d - back_t, 0]) back_part(); // Make module back

// The interactive 3D view's parts (viewer/), the first unit
// (cockpit_kx155()), each moved by its offset when exploded, like
// exploded_view()
//color(c_face) unit_body(); // Make part body 0,0,0
//color(c_face) back_part(); // Make part back_panel 0,30,0
//face_plate_part(); // Make part face 0,-30,0
//mount_screws_part(); // Make part mount_screws 0,0,0
//outer_knobs_part(); // Make part mhz_knobs 0,-60,0
//inner_knobs_part(); // Make part khz_knobs 0,-90,0
//volume_knobs_part(); // Make part volume_knobs 0,-60,0
//flip_caps_part(); // Make part flip_buttons 0,-90,0
//filters_part(); // Make part filters 0,0,0
//display_part(0, freqs1); // Make part com_digit_board 0,0,0
//display_part(1, freqs1); // Make part nav_digit_board 0,0,0
//flip_boards_part(); // Make part flip_boards 0,0,0
//drivers_part(); // Make part driver_boards 0,0,0
//unit_nano_part(nano_x, nano_y1); // Make part nano 0,0,0
//encoders_part(); // Make part encoders 0,0,0
//pots_part(); // Make part volume_pots 0,0,0

//assembled_view(); // Ignore module

//assembled_view(); // Make view main 80,0,-25
//assembled_view(); // Make view front 90,0,0
//exploded_view(); // Make view exploded 70,0,-35
//assembled_view(); // Make view back 60,0,150
//assembled_view(back = false); // Make view inside 60,0,150
//section_view(); // Make view section 90,0,-90
//knobs_view(); // Make view knobs 55,0,25
//digit_board_view(0); // Make view com_board 0,0,0
//digit_board_view(1); // Make view nav_board 0,0,0
//flip_board_view(); // Make view flip_boards 0,0,0
