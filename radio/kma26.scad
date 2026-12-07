// KMA 26 audio panel: the radio stack's top unit
//
// A home cockpit copy of the Bendix/King KMA 26 audio panel, the top unit
// of the radio stack (radio.inc.scad), over the two KX155s and as wide as
// them; its height is the real 1.30". The face copies the real one, spread
// out to the stack's width:
// - at the left the marker beacon lamps O (blue), M (amber), I (white),
//   a dummy photocell and the MKR MUTE button
// - two small toggle switches: HI SENS / LO SENS / TEST (marker
//   sensitivity, TEST momentary) and PILOT / CREW / ALL (intercom)
// - the INTERCOM knob (VOL)
// - the 10 audio select buttons in two rows, COM1 COM2 COM3 NAV1 NAV2 and
//   MKR DME ADF AUX MONI, each with its annunciator bar
// - at the right the MIC selector knob: EMG, C1, C2, C3, PA
// The real knobs are dual concentric (intercom: VOL and CREW/PASS; mic:
// the selector and PUSH SPKR). X-Plane has nothing for the second knob, so
// each is one printed knob shaped like the pair, on one shaft.
//
// - Buttons: printed caps through the face, held by their flange behind
//   the plate, a post on their back presses a tactile switch. The
//   annunciator bar is a slot through the cap, its front bar_t filled
//   with natural (translucent) filament like the lamp lenses, flush with
//   the front; a 2 x 5 mm rectangular LED on the board reaches into a
//   channel in the cap's back and lights it.
// - Marker lamps: lenses printed in their windows with the face
//   (natural, translucent filament, flush with its front, the letter a
//   black inlay in its top layers, part of the face's black); a 3 mm LED
//   in its own cell behind each, through a window in the plate.
// - Toggles: mini toggle switches (MTS type, 6 mm bushing), the volume a
//   10 kOhm pot, the mic selector the KT 76C's 1 pole 12 way rotary switch
//   set to 5 positions (its locating peg in a pocket in the plate's
//   back); all nutted onto the face.
// - Inside: two front perfboards on bosses on the plate back: the marker
//   board (lamp LEDs, MKR MUTE switch) and the button board (10 switches,
//   10 LEDs); the face is laid out on their 2.54 mm grid. The button
//   board is longer than a 70 x 90 mm perfboard (pb_sheet): two pieces,
//   snapped through a free hole column between COM3 and NAV1 (the half
//   holes of the cut make one column again, so the grid runs on), screwed
//   from the front onto a printed holder behind them: ribs in the free
//   columns between the buttons and at the ends, a spine along the bottom
//   edge (as wide as the logic board's socket, ribs and spine start
//   above its rails: the socket goes in under the holder), all clear of the pins (the GND wire through a notch in the
//   ribs), beams joining the ribs at the back, at the top and in the
//   middle, standing off the board for the solder (the jumpers leave
//   between them). The holder's end ribs go onto the end bosses with the board,
//   so a press in the middle bends the holder, not the board. Like every unit,
//   the audio panel has its own MobiFlight board:
//   an Arduino Nano on the logic board, a perfboard in rails on the
//   floor (like the KX155's driver boards; here the rails are a socket
//   printed of its own, so the button board with its holder can go in
//   over the bare floor first) with a CD74HC4067 mux for the
//   inputs and two 74HC595 shift registers for the 13 lamps, each with a
//   1 kOhm network for its LEDs. Laid out for bridges, not wires: the mux
//   turned beside the Nano's digital row, the pot's and MIC switch's
//   header pins beside its analog row. Jumper wires, soldered on at the front
//   boards and the switches, plug onto header pins on the logic board.
//   Its USB cable runs out of the back panel (radio.inc.scad, Back panel;
//   its stop bar keeps the logic board in its rails) to the powered USB hub.
// - Board drawings (views button_board, marker_board, logic_board): every
//   board as built, from the lists the model uses (bt_parts, mk_parts,
//   lg_parts); the checks keep each part on its grid and holes, nets in
//   one piece and the jumpers' ends matched.
//
// Coordinates: radio.inc.scad (installed: x right, y backwards, z up).
// Printed: the body front side down (black), the face front side up
// (black, its lettering white letters standing out of its front:
// face_white, the lenses natural with black letters: face_natural), the
// button caps (gray, the labels white, the bars
// natural: buttons_white, buttons_natural), the MKR MUTE cap
// (white) and the knobs (the mic knob's pointer white) on their front,
// the button board's holder on its back, the logic board's socket on its
// bottom (black).
// Colours: each a *_white, *_natural or *_black STL in the same place as
// its part (on the caps, knobs and lenses inlays flush with the front);
// load them into the slicer as one object with several parts and give
// each its filament.
//
// Parts to buy:
// - 1 Arduino Nano (ATmega328P, 5 V) and its USB cable (nano_*)
// - 1 CD74HC4067 mux breakout (mux_board, mux_*), 2 74HC595 + DIP 16 sockets,
//   2 resistor networks 8 x 1 kOhm isolated, DIP 16 (Bourns 4116R-1-102)
// - 1 rotary switch, 1 pole 12 way (RS26 type), 6 mm shaft, with stop washer (rot_*)
// - 1 pot 10 kOhm linear, 6 mm shaft (vol_*)
// - 1 mini toggle ON-OFF-(ON) (TEST momentary), 1 mini toggle ON-OFF-ON,
//   6 mm bushing (tg_*)
// - 11 tactile switches 6 x 6 mm, 5 mm high (tact)
// - 10 rectangular LEDs 2 x 5 mm, white (bar_led), 3 mm LEDs: 1 blue,
//   1 amber, 1 white (led)
// - 2 perfboards, 2.54 mm, 70 x 90 mm (pb_sheet): the marker board and the
//   button board's two pieces from one, the logic board (lg_board) from
//   the other
// - 2 female headers 1 x 15 (the Nano), 41 male header pins (cut from
//   strips), 41 female Dupont jumper wires, 20 cm (one plug cut off, that
//   end soldered on)
// - M3: 4x M3x10 pan head + nuts (flanges onto the sheet), 6x M3x8 pan
//   head self tapping (the back panel into the body's corners and the
//   socket); M2 pan head self tapping, through
//   grid holes drilled out to 2.4 mm: 5x M2x6 (the marker board onto its
//   bosses, the button board onto the holder's ribs), 2x M2x10 (the
//   holder's end ribs and the button board onto the end bosses)
//
// Assembly: button caps and the MUTE cap in from the back. Build the
// boards as drawn (the LEDs standing on the board, their leads bent to
// the drawn holes), the button board in its two pieces, its GND wires
// across the ribs (and the cut) at the notches' height; screw the pieces
// onto the holder from the front, then the marker board onto its bosses
// and the holder with the button board onto the end bosses from the back
// (over the bare floor; the marker board in a little right of its place,
// past the back panel's left corner bosses). The pot's
// pins bent 90 degrees backwards at their shoulders. Toggles, pot and rotary
// switch through the plate from the back (the rotary switch a little left
// of its place past the right corner bosses: it just fits the height),
// the face onto the plate, nuts
// on the front (they clamp the face). The socket onto the floor, its
// front bar under the holder's back, the logic board into its rails,
// wiring, the USB cable's mini plug through the back panel's slot and
// into the Nano, the back panel screwed on (into the socket too, which
// holds it). Knobs
// on last, the mic knob pointing at EMG with the switch turned fully left.
// Into the sheet over the KX155s, the 4 screws through the end flanges.

$fn = 64;

include <radio.inc.scad>

explode = 30;

// --- Unit ---
ap_h = 33;                   // KMA 26 face height, 1.30"

// --- Mini toggle switch, MEASURE (MTS type, 6 mm bushing; guesses) ---
tg_bush = [6, 9];            // threaded bushing: diameter, length from the mounting face
tg_nut = [9, 2];             // its nut: across flats, thickness
tg_body = [8, 13, 10];       // body: x, z (along the throw), depth behind the mounting face
tg_lugs = 5;                 // solder lugs behind the body
tg_bat = [2.5, 9];           // lever: diameter, length from the bushing's end
tg_throw = 25;               // degrees each way (views)

// --- Volume pot, MEASURE (16 mm, 6 mm shaft; guesses) ---
vol_bush = [7, 7];
vol_nut = [10, 2];
vol_body = [17, 10];         // diameter, depth behind the mounting face (with the lugs)
vol_shaft = [6, 15];         // diameter, length from the mounting face

// --- Rectangular LED for the annunciator bars, MEASURE ---
bar_led = [5, 2, 7];         // x, z, height over the board

// --- Logic board ---
lg_board = [75, 50];         // perfboard in the rails: x, y
lg_high = 14;                // the parts on it, above the board
lg_cx = 131;                 // its middle

// --- Marker lamps, top to bottom ---
lamps = [["O", "#2448c8"], ["M", "#e8901c"], ["I", "#f2f2ee"]];
lamp_x = 16;
lamp_z0 = 24;                // top lamp
lamp_pitch = 3 * pb;
lamp = [6, 5.5];             // window: x, z
lamp_text = 4;
lamp_inlay = 0.6;            // letter depth (black: opaque against the LED)
cell_wall = 0.8;

// --- MKR MUTE, photocell (a dummy: a hole in the face) ---
mute_x = lamp_x + 4 * pb;    // on the lamps' grid
mute_z = lamp_z0 - 4 * pb;
mute_d = 4.5;                // cap at the face
mute_out = 1.5;              // in front of the face
mute_flange = [7.5, 1.2];    // diameter, thickness
cell_pos = [mute_x, 19.5];
cell_d = 3.2;

// --- Toggles ---
tg_x = 37;
tg_zs = [23.5, 9.5];
tg_labels = [["HI SENS", "LO SENS", "TEST"], ["PILOT", "CREW", "ALL"]];
tg_line = 3.4;               // label line pitch, the middle line at the switch

// --- Buttons ---
btn = [15, 10.5];            // cap at the face: x, z
btn_out = 2;                 // in front of the face
btn_flange = [16.9, 11.8, 1.2];
btn_play = 0.2;
btn_r = 1;
btn_text = 2.6;
btn_text_dz = 1.8;           // label over the cap's middle
bar = [9, 1.2];              // annunciator slot: x, z
bar_dz = -3.08;              // its middle under the cap's (2 holes under the switch)
bar_in = 1;                  // LED tip into the cap's channel
bar_t = 1;                   // translucent fill at the slot's front (the channel's end)
tact_dz = 2;                 // tactile switch over the cap's middle
btn_x0 = 93;
btn_pitch = 7 * pb;
btn_zs = [16.3 + 2.5 * pb, 16.3 - 2.5 * pb];   // rows, top to bottom, 5 holes apart
btn_names = [["COM1", "COM2", "COM3", "NAV1", "NAV2"], ["MKR", "DME", "ADF", "AUX", "MONI"]];
groove = [0.6, 0.4];         // divider lines left and right of the buttons: width, depth
groove_dx = 3.5;             // from the outer caps
hole_d = 2;                  // the small dummy hole between COM2 and COM3

// --- Knobs ---
vol_x = 68;
vol_z = 16.5;
mic_x = 198.4;
mic_z = 16;
mics = ["EMG", "C1", "C2", "C3", "PA"];
mic_a0 = -60;                // EMG, degrees clockwise from up
mic_r = 12;                  // labels' inner end from the knob axis
knob_gap = 0.5;              // knob back to the face
// stepped knobs: back part (diameter, length, ribs), front part (diameter, ribs)
v_back_part = [14.5, 4.5, 30];
v_front_part = [10, 20];
v_front = 1.5;               // in front of the shaft's tip
m_back_part = [20, 5.5, 36];
m_front_part = [13, 24];
m_front = 1.5;

// --- Lettering ---
lbl_big = 2.8;
lbl_small = 2.0;

// --- Body ---
board_gap = 0.5;
board_edge = 0.5;            // front boards to the walls
lg_gap = 3;                  // logic board behind the parts on the face

// --- Button board holder (radio.inc.scad, Board pieces and holders) ---
// The button board is longer than a perfboard sheet: two pieces, snapped
// through a free hole column between COM3 and NAV1, screwed onto a
// printed holder behind them (ribs between the buttons, a spine along the
// bottom edge, beams at the back), the holder's ends on the two end bosses;
// over the logic board's socket it starts above the rails
bt_cut_gap = 2;              // the pieces meet in the gap after this button (COM3)
hd_beam = 4;                 // the top and middle beams' height
hd_sock_clear = 0.5;         // the holder over the logic board's rails (its socket)

// --- Calculated ---
x_in0 = flange_w + wall;
x_in1 = unit_w - flange_w - wall;
lamp_zs = [for (i = [0 : len(lamps) - 1]) lamp_z0 - i * lamp_pitch];
btn_xs = [for (i = [0 : 4]) btn_x0 + i * btn_pitch];
// Buttons: [label, x, z]
buttons = [for (r = [0, 1], c = [0 : 4]) [btn_names[r][c], btn_xs[c], btn_zs[r]]];
groove_xs = [btn_xs[0] - btn.x / 2 - groove_dx, btn_xs[4] + btn.x / 2 + groove_dx];
hole_pos = [(btn_xs[1] + btn_xs[2]) / 2, (btn_zs[0] + btn_zs[1]) / 2];

btn_y1 = plate_t + btn_flange.z;             // flange back
board_y = btn_y1 + bar_led.z - bar_in;       // front boards' front
btn_stem = board_y - tact.y - tact.z - btn_y1;   // post behind the flange onto the switch
btn_len = face_t + btn_out + plate_t;        // the part through the face
mute_len = face_t + mute_out + plate_t;
chan = [max(bar_led.x + 0.6, bar.x), bar_led.y + 0.6];   // LED channel in the cap

// Front boards: [x0, x1], z from board_z[0] to board_z[1]
board_z = [wall + board_gap, ap_h - wall - board_gap];
mk_board_x = [x_in0 + board_edge, mute_x + 5.5];
bt_margin = 6.5;                             // button board beyond the outer flanges' pitch
bt_board_x = [btn_xs[0] - btn_pitch / 2 - bt_margin, btn_xs[4] + btn_pitch / 2 + bt_margin];
cell_box = [lamp_x - lamp.x / 2 - fit - cell_wall, lamp_zs[len(lamps) - 1] - lamp.y / 2 - fit - cell_wall,
            lamp_x + lamp.x / 2 + fit + cell_wall, lamp_zs[0] + lamp.y / 2 + fit + cell_wall];

// Knobs, distances in front of the plate (s = -y)
k_back = face_t + knob_gap;
v_tip = vol_shaft[1] - plate_t;
v_bore = v_tip - k_back;
v_len = v_bore + v_front;
v_nut_recess = [corners(vol_nut[0]) + 0.9, face_t + vol_nut[1] + 0.5 - k_back];
v_bush_recess = [vol_bush[0] + 0.6, vol_bush[1] - plate_t + 0.5 - k_back];
m_tip = rot_shaft[1] - plate_t;
m_bore = m_tip - k_back;
m_len = m_bore + m_front;
m_nut_recess = [corners(rot_nut[0]) + 0.9, face_t + rot_nut[1] + 0.5 - k_back];
m_bush_recess = [rot_bush[0] + 0.6, rot_bush[1] - plate_t + 0.5 - k_back];

// Logic board in its rails, behind everything on the face
lg_y0 = max(board_y + board_t, plate_t + rot_body[1], plate_t + tg_body.z + tg_lugs, plate_t + vol_body[1]) + lg_gap;
lg_pitch = lg_board.x - 2 * drv_over + 2 * fit + rail.x;    // rail to rail
lg_x = lg_cx - lg_pitch / 2 - rail.x / 2;                  // left rail
unit_d = lg_y0 + lg_board.y + 4;
lg_rails = [lg_x, lg_pitch, 1, lg_y0, lg_y0 + lg_board.y];   // radio.inc.scad, Board rails
lg_board_x0 = rail_board_x0(lg_rails, 0);
lg_board_z = rail_board_z;

bed = [255, 255];

// Label positions, sizes and boxes [x0, z0, x1, z1]
// Liberation Sans Bold advances (em; capitals, digits, space), text()
// makes an em about 1.39 size, label_text() spaces them out for
// label_bold: a little over the drawing
tw_caps = [0.722, 0.722, 0.722, 0.722, 0.667, 0.611, 0.778, 0.722, 0.278, 0.556, 0.722, 0.611, 0.833,
           0.722, 0.778, 0.667, 0.778, 0.722, 0.667, 0.611, 0.722, 0.667, 0.944, 0.667, 0.667, 0.611];
function tw_adv(c) = c == " " ? 0.278 : ord(c) >= 48 && ord(c) <= 57 ? 0.556 : tw_caps[ord(c) - 65];
function tw_sum(s, i = 0) = i < len(s) ? tw_adv(s[i]) + tw_sum(s, i + 1) : 0;
function tw(s, size) = tw_sum(s) * size * 1.39 * (1 + 2 * label_bold / (0.45 * size));
function box(p, s, size, h = "center") =
   let (w = tw(s, size), x0 = h == "left" ? p.x : h == "right" ? p.x - w : p.x - w / 2)
      [x0, p.y - size * 0.55, x0 + w, p.y + size * 0.55];
function apart(a, b) = a[2] + 0.5 <= b[0] || b[2] + 0.5 <= a[0] || a[3] + 0.5 <= b[1] || b[3] + 0.5 <= a[1];
// box a off the round thing [x, z, d]
function apart_c(a, c) = norm([max(a[0] - c[0], 0, c[0] - a[2]), max(a[1] - c[1], 0, c[1] - a[3])]) >= c[2] / 2 + 0.5;
function mic_a(i) = mic_a0 + i * rot_step;
function mic_pos(i) = [mic_x + mic_r * sin(mic_a(i)), mic_z + mic_r * cos(mic_a(i))];
function mic_h(i) = mic_a(i) < -20 ? "right" : mic_a(i) > 20 ? "left" : "center";
tg_lx = tg_x + corners(tg_nut[0]) / 2 + 1;     // toggle labels' left end
// [text, position, size, halign]
labels = concat(
   [["MKR", [lamp_x + lamp.x / 2 + 2, lamp_zs[0]], lbl_big, "left"],
    ["MKR", [mute_x, 7.6], lbl_small, "center"],
    ["MUTE", [mute_x, 4.6], lbl_small, "center"],
    ["INTERCOM", [vol_x, 30], 2.6, "center"],
    ["PUSH VOX", [vol_x, 26.9], lbl_small, "center"],
    ["VOL", [vol_x, 6.9], lbl_small, "center"],
    ["CREW", [vol_x - 2, 3.3], lbl_small, "right"],
    ["PASS", [vol_x + 2, 3.3], lbl_small, "left"],
    ["MIC", [mic_x - 13.5, 29.8], 2.6, "center"],
    ["PUSH SPKR", [mic_x, 3], lbl_small, "center"],
    ["KMA 26", [unit_w - flange_w - 1, 29.8], lbl_small, "right"]],
   [for (t = [0, 1], l = [0 : 2]) [tg_labels[t][l], [tg_lx, tg_zs[t] + (1 - l) * tg_line], lbl_small, "left"]],
   [for (i = [0 : len(mics) - 1]) [mics[i], mic_pos(i), label_size, mic_h(i)]]);
label_boxes = [for (l = labels) box(l[1], l[0], l[2], l[3])];

// Things on the face the labels must stay off: boxes [x0, z0, x1, z1] and
// round things [x, z, d]
face_boxes = concat(
   [for (z = lamp_zs) [lamp_x - lamp.x / 2, z - lamp.y / 2, lamp_x + lamp.x / 2, z + lamp.y / 2]],
   [for (b = buttons) [b[1] - btn.x / 2, b[2] - btn.y / 2, b[1] + btn.x / 2, b[2] + btn.y / 2]],
   [for (x = groove_xs) [x - groove.x / 2, 0, x + groove.x / 2, ap_h]]);
face_rounds = concat(
   [[mute_x, mute_z, mute_d], [cell_pos.x, cell_pos.y, cell_d], [hole_pos.x, hole_pos.y, hole_d],
    [vol_x, vol_z, v_back_part[0]], [mic_x, mic_z, m_back_part[0]],
    [tg_x, tg_zs[0], corners(tg_nut[0])], [tg_x, tg_zs[1], corners(tg_nut[0])]],
   [for (p = unit_holes(unit_w, ap_h)) [p.x, p.y, 5.6]]);

// --- Checks ---
assert(unit_w <= bed.x && unit_d <= bed.y, "Body does not fit the bed");
for (i = [0 : len(labels) - 1]) {
   assert(label_boxes[i][1] >= 1.5 && label_boxes[i][3] <= ap_h - 1.5, str(labels[i][0], " runs off the face"));
   for (t = face_boxes)
      assert(apart(label_boxes[i], t), str(labels[i][0], " runs into something on the face"));
   for (c = face_rounds)
      assert(apart_c(label_boxes[i], c), str(labels[i][0], " runs into a knob, nut, hole or screw"));
   assert(apart(label_boxes[i], rot_peg_box(mic_x, mic_z)), str(labels[i][0], " is over the rotary switch's peg pocket"));
   assert(apart(label_boxes[i], pot_tab_box(vol_x, vol_z)), str(labels[i][0], " is over the pot's tab pocket"));
   for (j = [0 : len(labels) - 1])
      if (j > i)
         assert(apart(label_boxes[i], label_boxes[j]), str(labels[i][0], " and ", labels[j][0], " overlap"));
}
// Lamps
assert(lamp_pitch - lamp.y - 2 * fit >= 1.2, "Lamp cells' walls too thin");
assert(lamp.y + 2 * fit >= led[1] + 0.4 && lamp.x + 2 * fit >= led[1] + 0.4, "Lamp LED does not fit its cell");
assert(board_y - led[2] >= plate_t + 0.3, "Lamp LEDs touch the lenses");
assert(cell_box[0] >= x_in0 + 0.3 && cell_box[1] >= wall && cell_box[3] <= ap_h - wall, "Lamp cells do not fit");
assert(lamp_inlay <= face_t - 0.3, "Lamp letters too deep for the lenses");
// Marker board
assert(mute_x - tact.x / 2 >= cell_box[2] + 0.5, "MUTE switch hits the lamp cells");
assert(mk_board_x[1] + 1 <= tg_x - tg_body.x / 2, "Marker board hits the toggles");
// Toggles
assert(tg_zs[0] - tg_body.y / 2 >= tg_zs[1] + tg_body.y / 2 + 0.5, "Toggle bodies touch");
assert(tg_zs[1] - tg_body.y / 2 >= wall + 0.3 && tg_zs[0] + tg_body.y / 2 <= ap_h - wall - 0.3, "Toggles hit the floor or the top");
assert(tg_bush[1] - plate_t - face_t >= tg_nut[1] + 1, "Toggle bushing too short for the face and its nut");
assert(tg_x + tg_body.x / 2 + 1 <= vol_x - vol_body[0] / 2, "Toggles hit the pot");
// Pot and its knob
assert(vol_z - vol_body[0] / 2 >= wall + 0.5 && vol_z + vol_body[0] / 2 <= ap_h - wall - 0.5, "Pot does not fit in the height");
assert(vol_x + vol_body[0] / 2 + 0.5 <= bt_board_x[0], "Pot hits the button board");
assert(vol_z - pot_low >= wall + 0.2, "The pot's bent pins hit the floor");
assert(vol_x - pot_block / 2 >= tg_x + tg_body.x / 2 + 1, "The pot's pin block hits the toggles");
assert(vol_bush[1] - plate_t - face_t >= vol_nut[1] + 1, "Pot bushing too short for the face and its nut");
assert(v_back_part[0] / 2 - v_nut_recess[0] / 2 >= 0.8, "Volume knob too thin around the nut");
assert(v_bush_recess[1] <= v_back_part[1] || v_front_part[0] / 2 - v_bush_recess[0] / 2 >= 1, "Volume knob front too thin around the bushing");
assert(v_bore - v_bush_recess[1] >= 5, "Volume knob holds too little of its shaft");
assert(v_len - v_back_part[1] >= 4, "Volume knob front part too short");
// Buttons
assert(btn_pitch >= btn_flange.x + 0.8 && btn_zs[0] - btn_zs[1] >= btn_flange.y + 0.8, "Button flanges touch");
assert(btn_zs[0] - btn_zs[1] >= btn_flange.y + 0.8, "Button rows' flanges touch");
assert(btn_zs[1] - btn_flange.y / 2 >= wall + 0.5 && btn_zs[0] + btn_flange.y / 2 <= ap_h - wall - 0.5, "Button flanges hit the floor or the top");
assert(btn_stem >= 0.5, "Front boards too close to the plate for the tactile switches");
assert(bar_dz + bar_led.y / 2 + 0.5 <= tact_dz - tact.x / 2, "Bar LED hits the tactile switch");
assert(bar_dz - chan.y / 2 >= -btn.y / 2 + 0.8, "Cap too thin under the LED channel");
assert(bar.y <= chan.y, "Bar slot higher than the LED channel");
assert(tact_dz + 1.75 <= btn.y / 2 - 0.8, "Switch post runs out of the cap");
assert(btn_text >= btn_text_min, "Button labels too small to print flush");
assert(btn_text_dz - btn_text * 0.4 >= bar_dz + bar.y / 2 + 0.6, "Button label runs into the bar");
assert(bosses[2][0] + pb_boss_d / 2 + 0.5 <= btn_xs[0] - btn_flange.x / 2 && bosses[3][0] - pb_boss_d / 2 - 0.5 >= btn_xs[4] + btn_flange.x / 2, "Button board screws hit the caps");
// Mic selector
assert(bt_board_x[1] + 0.5 <= mic_x - rot_body[0] / 2, "Button board hits the rotary switch");
assert(rot_wall_left(mic_z, ap_h) >= 1, "Rotary switch leaves the floor or the top wall too thin");
assert(mic_x + rot_body[0] / 2 <= x_in1 - 0.3, "Rotary switch hits the right wall");
assert(mic_x + m_back_part[0] / 2 <= unit_w - flange_w, "Mic knob runs onto the flange");
assert(mic_r >= m_back_part[0] / 2 + 1.5, "Mic labels under the knob");
assert(m_back_part[0] / 2 - m_nut_recess[0] / 2 >= 1, "Mic knob too thin around the nut");
assert(m_bush_recess[1] <= m_back_part[1] || m_front_part[0] / 2 - m_bush_recess[0] / 2 >= 1.2, "Mic knob front too thin around the bushing");
assert(m_bore - m_bush_recess[1] >= 5, "Mic knob holds too little of its shaft");
assert(rot_bush[1] - plate_t - face_t >= rot_nut[1] + 1, "Rotary switch bushing too short for the face and its nut");
assert(len(mics) * rot_step <= 360 && len(mics) <= 12, "Too many mic positions for the rotary switch");
// Logic board
assert(lg_x >= x_in0 + 0.5 && lg_x + lg_pitch + rail.x <= x_in1 - 0.5, "Logic board does not fit");
assert(lg_board_z + board_t + max(lg_high, nano_high) <= ap_h - wall - 0.5, "Parts on the logic board hit the top");
assert(mux_board.x + 4 <= lg_board.y && nano_board.y + 4 <= lg_board.y, "Nano or mux too long for the logic board");
// Inputs: 10 buttons, MUTE, 2 per toggle on the mux
assert(len(buttons) + 1 + 4 <= 16, "More inputs than the mux has");
assert(len(buttons) + len(lamps) <= 16, "More lamps than the two shift registers have");

// --- 2D shapes in x/z ---

module lamp_windows_2d(grow = 0) {
   for (z = lamp_zs)
      translate([lamp_x, z])
         square([lamp.x + 2 * grow, lamp.y + 2 * grow], center = true);
}

module button_slots_2d(grow) {
   for (b = buttons)
      translate([b[1], b[2]])
         offset(r = btn_r + grow) offset(delta = -btn_r)
            square([btn.x, btn.y], center = true);
   translate([mute_x, mute_z]) circle(d = mute_d + 2 * grow, $fn = 32);
}

// Holes for everything nutted onto the face
module bush_holes_2d() {
   for (z = tg_zs) translate([tg_x, z]) circle(d = tg_bush[0] + 0.4, $fn = 32);
   translate([vol_x, vol_z]) circle(d = vol_bush[0] + 0.4, $fn = 32);
   translate([mic_x, mic_z]) circle(d = rot_bush[0] + 0.4, $fn = 32);
}

module labels_2d() {
   for (l = labels)
      translate(l[1])
         label_text(l[0], size = l[2], halign = l[3], valign = "center");
   // CREW -o- PASS: the balance mark between the words
   translate([vol_x, 3.3]) {
      difference() {
         circle(d = 1.6, $fn = 24);
         circle(d = 0.7, $fn = 16);
      }
      translate([-1.8, -0.2]) square([1.05, 0.4]);
      translate([0.75, -0.2]) square([1.05, 0.4]);
   }
}

// --- Printed parts ---

// The body behind the face: plate, walls and what is on them, one print,
// front side down
module unit_body() {
   difference() {
      union() {
         ext_y(0, plate_t)
            unit_face_2d(unit_w, ap_h);
         // Walls
         ext_y(0, unit_d)
            difference() {
               translate([flange_w, 0]) square([unit_w - 2 * flange_w, ap_h]);
               translate([x_in0, wall]) square([x_in1 - x_in0, ap_h - 2 * wall]);
            }
         // Lamp cells
         ext_y(plate_t - 0.01, board_y - 0.3 - plate_t + 0.01)
            difference() {
               translate([cell_box[0], cell_box[1]]) square([cell_box[2] - cell_box[0], cell_box[3] - cell_box[1]]);
               lamp_windows_2d(fit);
            }
         // Front board bosses
         for (b = bosses)
            boss(b[0], b[1], board_y, pb_boss_d, pb_pilot);
         // The back panel's bosses (the logic board's rails are the socket)
         for (p = body_screws)
            back_boss_body(p, ap_h, unit_d);
      }
      // Lamp windows, the LEDs shine through them onto the lenses
      ext_y(-1, plate_t + 2)
         lamp_windows_2d();
      ext_y(-1, plate_t + 2)
         union() {
            button_slots_2d(btn_play);
            bush_holes_2d();
            mount_holes_2d(unit_w, ap_h);
         }
      rot_peg_pocket(mic_x, mic_z);
      rot_clearance(mic_x, mic_z);
      for (p = body_screws)
         back_boss_hole(p, unit_d);
      pot_tab_pocket(vol_x, vol_z);
      gitrev_cut(unit_w - flange_w / 2, ap_h / 2);
   }
}

// The face, in front of the plate (y from -face_t to 0), a print of its
// own, front side up, with the lens letters (the same black); face_labels
// stand out of its front, the lenses fill its lamp windows
module face() {
   lenses(black = true);
   difference() {
      ext_y(-face_t, face_t)
         difference() {
            unit_face_2d(unit_w, ap_h);
            lamp_windows_2d();
            button_slots_2d(btn_play);
            bush_holes_2d();
            mount_holes_2d(unit_w, ap_h);
            translate(cell_pos) circle(d = cell_d, $fn = 32);
            translate(hole_pos) circle(d = hole_d, $fn = 24);
         }
      rot_peg_pocket(mic_x, mic_z);
      pot_tab_pocket(vol_x, vol_z);
      // Divider lines
      ext_y(-face_t - 1, groove[1] + 1)
         for (x = groove_xs)
            translate([x - groove.x / 2, -1]) square([groove.x, ap_h + 2]);
   }
}

// The lettering, white, standing out of the face's front
module face_labels() {
   face_raised() labels_2d();
}

// Marker lamp lens, installed: printed in its window in the face
// (translucent filament), flush with its front; the letter's pocket in
// its front (lens_letter fills it)
module lens(letter) {
   difference() {
      ext_y(-face_t, face_t) square([lamp.x, lamp.y], center = true);
      ext_y(-face_t - 1, 1 + lamp_inlay) lens_letter_2d(letter);
   }
}

module lens_letter_2d(letter) {
   label_text(letter, size = lamp_text, halign = "center", valign = "center");
}

// The lens's letter, black, flush with its front (the lens's coordinates)
module lens_letter(letter) {
   ext_y(-face_t, lamp_inlay) lens_letter_2d(letter);
}

// Button cap, flange back at z=0, front to +z, the label's pocket in its
// front (button_label fills it), the annunciator slot through it;
// the post behind the flange presses the switch, the LED reaches into the
// channel from the back
module button_cap(label) {
   difference() {
      union() {
         translate([0, tact_dz, -btn_stem])
            cylinder(d = 3.5, h = btn_stem + 0.01, $fn = 24);
         translate([-btn_flange.x / 2, -btn_flange.y / 2, 0])
            cube([btn_flange.x, btn_flange.y, btn_flange.z + 0.01]);
         linear_extrude(btn_flange.z + btn_len)
            offset(r = btn_r) offset(delta = -btn_r)
               square([btn.x, btn.y], center = true);
      }
      button_label(label, over = 0.01);
      translate([-bar.x / 2, bar_dz - bar.y / 2, -1])
         cube([bar.x, bar.y, btn_flange.z + btn_len + 2]);
      translate([-chan.x / 2, bar_dz - chan.y / 2, -1])
         cube([chan.x, chan.y, btn_flange.z + btn_len - bar_t + 1]);
   }
}

// The cap's annunciator bar, natural (translucent), filling the slot's
// front up to the channel, flush with the front (the cap's coordinates)
module button_bar() {
   translate([-bar.x / 2, bar_dz - bar.y / 2, btn_flange.z + btn_len - bar_t])
      cube([bar.x, bar.y, bar_t]);
}

// The cap's label, white, flush with its front (the cap's coordinates)
module button_label(label, over = 0) {
   translate([0, btn_text_dz, btn_flange.z + btn_len - label_depth])
      linear_extrude(label_depth + over)
         label_text(label, size = btn_text, halign = "center", valign = "center");
}

// All 10 caps for one print, on their front; white: their labels,
// natural: their bars
module button_caps(white = false, natural = false) {
   for (i = [0 : len(buttons) - 1])
      translate([(i % 5) * (btn_flange.x + 3), floor(i / 5) * (btn_flange.y + 3), btn_flange.z + btn_len])
         rotate([180, 0, 0])
            if (white) button_label(buttons[i][0]);
            else if (natural) button_bar();
            else button_cap(buttons[i][0]);
}

// MKR MUTE cap, like a button cap
module mute_cap() {
   translate([0, 0, -btn_stem]) cylinder(d = 3.5, h = btn_stem + 0.01, $fn = 24);
   cylinder(d = mute_flange[0], h = mute_flange[1] + 0.01, $fn = 32);
   cylinder(d = mute_d, h = mute_flange[1] + mute_len, $fn = 32);
}

// The three lenses in place (printed with the face); black: their letters
module lenses(black = false) {
   for (i = [0 : len(lamps) - 1])
      translate([lamp_x, 0, lamp_zs[i]])
         if (black) lens_letter(lamps[i][0]);
         else lens(lamps[i][0]);
}

// Stepped knob, like a concentric pair: back part (d, len, ribs), front part (d, ribs), total length len
module knob_stepped(bp, fp, len) {
   knob_body(bp[0], bp[1], bp[2], ch = 0.8);
   translate([0, 0, bp[1] - 0.01])
      knob_body(fp[0], len - bp[1] + 0.01, fp[1]);
}

module knob_vol() {
   difference() {
      knob_stepped(v_back_part, v_front_part, v_len);
      recesses(v_nut_recess, v_bush_recess);
      crush_bore(vol_shaft[0], 0, v_bore);
   }
}

// Mic selector knob, the pointer line's pocket in its front at +y
module knob_mic() {
   difference() {
      knob_stepped(m_back_part, m_front_part, m_len);
      recesses(m_nut_recess, m_bush_recess);
      crush_bore(rot_shaft[0], 0, m_bore);
      mic_pointer(over = 1);
   }
}

// The mic knob's pointer line, white, flush with its front
module mic_pointer(over = 0) {
   translate([-0.6, m_front_part[0] / 2 - 1.2 - 4, m_len - label_depth])
      cube([1.2, 4, label_depth + over]);
}

// The button board's holder, installed: ribs and spine from the board's
// back to before the logic board's rails, the beams hd_standoff behind
// the board; pilots for the front screws in
// the inner ribs, the end ribs' screws through to the bosses (their heads
// in counterbores from the back); a notch in the inner ribs at the board
// for the GND wire. Printed on its back
module holder() {
   pb_holder(hd_y0, hd_y1, bt_hd_ribs, bt_hd_beams, [hd_notch_z], [for (h = hd_screws) pb_pos(bt_g, h)], [bosses[2], bosses[3]]);
}

// --- View-only parts ---

c_cap = "#55585e";
c_bar = "#d8d4c8";           // unlit translucent bar

// The audio select buttons' caps; lit: their bars that are on
module audio_buttons_part(lit = [], e = 0) {
   color(c_cap)
      for (b = buttons)
         translate([b[1], btn_y1 - 2 * e, b[2]])
            rotate([90, 0, 0])
               button_cap(b[0]);
   color(c_label)
      for (b = buttons)
         translate([b[1], btn_y1 - 2 * e, b[2]])
            rotate([90, 0, 0])
               button_label(b[0]);
   color(c_bar)
      for (b = buttons)
         translate([b[1], btn_y1 - 2 * e, b[2]])
            rotate([90, 0, 0])
               button_bar();
   bars_part(lit, e);
}

module mute_cap_part(e = 0) {
   color("#efe6c8")
      translate([mute_x, btn_y1 - 2 * e, mute_z])
         rotate([90, 0, 0])
            mute_cap();
}

module caps_part(e = 0) {
   audio_buttons_part([], e);
   mute_cap_part(e);
}

// Lit: the annunciator bars that are on, by label
module bars_part(lit, e = 0) {
   for (b = buttons)
      if (len([for (w = lit) if (w == b[0]) 1]) > 0)
         color("#fff6d8")
            translate([b[1] - bar.x / 2, -face_t - btn_out - 0.05 - 2 * e, b[2] + bar_dz - bar.y / 2])
               cube([bar.x, 0.1, bar.y]);
}

// Lenses in place; lit: the letters of the lamps that are on
module lenses_part(lit, e = 0) {
   for (i = [0 : len(lamps) - 1])
      let (on = len([for (w = lit) if (w == lamps[i][0]) 1]) > 0)
         translate([lamp_x, -e, lamp_zs[i]]) {
            color(lamps[i][1], on ? 1 : 0.55) lens(lamps[i][0]);
            color("#1a1a1a") lens_letter(lamps[i][0]);
         }
}

// The button board's two pieces, butted at the cut
module button_board_part() {
   color(c_board)
      for (k = [0, 1])
         translate([bt_pieces[k][0] + k * 0.05, board_y, board_z[0]])
            cube([bt_pieces[k][1] - bt_pieces[k][0] - 0.05, board_t, board_z[1] - board_z[0]]);
   for (b = buttons) {
      translate([b[1], board_y - tact.y - tact.z, b[2] + tact_dz])
         tact_part();
      color("#f4f4f0", 0.9)
         translate([b[1] - bar_led.x / 2, board_y - bar_led.z, b[2] + bar_dz - bar_led.y / 2])
            cube([bar_led.x, bar_led.z, bar_led.y]);
   }
}

module marker_board_part() {
   color(c_board)
      translate([mk_board_x[0], board_y, board_z[0]])
         cube([mk_board_x[1] - mk_board_x[0], board_t, board_z[1] - board_z[0]]);
   translate([mute_x, board_y - tact.y - tact.z, mute_z])
      tact_part();
   for (i = [0 : len(lamps) - 1])
      translate([lamp_x, board_y, lamp_zs[i]])
         rotate([90, 0, 0])
            color(lamps[i][1], 0.8) {
               cylinder(d = led[1], h = 1, $fn = 24);
               cylinder(d = led[0], h = led[2] - led[0] / 2, $fn = 24);
               translate([0, 0, led[2] - led[0] / 2]) sphere(d = led[0], $fn = 24);
            }
}

module holder_part() {
   color(c_face) holder();
}

module boards_part() {
   marker_board_part();
   button_board_part();
}

// --- The boards (radio.inc.scad, Perfboards) ---
// Front boards: grids on the parts (the buttons and the lamps between
// two holes, the switches' and LEDs' rows on holes)
bt_g = pb_grid(bt_board_x[0], bt_board_x[1], board_z[0], board_z[1], [btn_xs[0] - pb / 2, btn_zs[1] + tact_dz]);
mk_g = pb_grid(mk_board_x[0], mk_board_x[1], board_z[0], board_z[1], [lamp_x - pb / 2, lamp_z0]);
// Their screws, each through a grid hole drilled out: the button board's
// at its ends in the row between the buttons, the marker board's right of
// the lamp cells, over and under MUTE
bt_screws = [[0, 5], [bt_g[1] - 1, 5]];
mk_screws = [[mk_g[1] - 2, 0], [mk_g[1] - 2, mk_g[2] - 1]];
bosses = concat([for (h = mk_screws) pb_pos(mk_g, h)], [for (h = bt_screws) pb_pos(bt_g, h)]);
// The holder: from the board's back to just before the logic board's
// rails, beams joining the ribs at the back; its ribs [x0, x1] behind the free columns between the buttons
// (the middle column's x gap_xs) and at the board's ends (on the end
// bosses), clear of the pins' holes; its spine along the bottom edge, up
// to under the lowest pins. Screws from the front into the ribs, in the
// boss screws' row, except at the cut
gap_xs = [for (i = [0 : 3]) (btn_xs[i] + btn_xs[i + 1]) / 2];
cut_x = gap_xs[bt_cut_gap];
hd_half = 2 * pb - hd_clear;
hd_ribs = concat([[bt_board_x[0], btn_xs[0] - 1.5 * pb - hd_clear]],
                 [for (x = gap_xs) [x - hd_half, x + hd_half]],
                 [[btn_xs[4] + 1.5 * pb + hd_clear, bt_board_x[1]]]);
// (radio.inc.scad, Board pieces and holders) the inner ribs notched
// Over the logic board's socket (its rails and their front bar, as wide as
// them) the holder starts above the rails: the socket goes in under it
hd_sock = [lg_x - hd_sock_clear, lg_x + lg_pitch + rail.x + hd_sock_clear];
hd_sock_z = wall + rail.y + hd_sock_clear;
function sock_cut(r) = r[2] >= hd_sock_z || r[1] <= hd_sock[0] || r[0] >= hd_sock[1] ? [r] : concat(
   [[r[0], r[1], hd_sock_z, r[3], r[4]]],
   r[0] < hd_sock[0] ? [[r[0], hd_sock[0], r[2], min(r[3], hd_sock_z), r[4]]] : [],
   r[1] > hd_sock[1] ? [[hd_sock[1], r[1], r[2], min(r[3], hd_sock_z), r[4]]] : []);
function sock_cuts(rs) = [for (r = rs, c = sock_cut(r)) if (c[3] > c[2]) c];
bt_hd_ribs = sock_cuts([for (i = [0 : len(hd_ribs) - 1]) [hd_ribs[i][0], hd_ribs[i][1], board_z[0], board_z[1], i > 0 && i < len(hd_ribs) - 1]]);
hd_y0 = board_y + board_t;
hd_y1 = lg_y0 - 1;
hd_spine_z1 = btn_zs[1] + bar_dz - hd_clear;   // under the lower bar LEDs' row
hd_notch_z = btn_zs[0] + tact_dz - pb;      // the upper switches' GND pins' row
// Beams along the back, joining the ribs: [z0, z1], at the top edge and
// in the screws' row; the jumpers leave between them and the spine
hd_beams = [[board_z[1] - hd_beam, board_z[1]],
            let (z = pb_pos(bt_g, bt_screws[0]).y) [z - hd_beam / 2, z + hd_beam / 2]];
bt_hd_beams = sock_cuts(concat([[bt_board_x[0], bt_board_x[1], board_z[0], hd_spine_z1, 0]],
                     [for (b = hd_beams) [bt_board_x[0], bt_board_x[1], b[0], b[1], hd_standoff]]));
hd_screws = [for (i = [0 : 3]) if (i != bt_cut_gap) pb_h(bt_g, [gap_xs[i], pb_pos(bt_g, bt_screws[0]).y])];
// The two pieces [x0, x1] and their screws (holes): the end boss's and the ribs'
bt_pieces = [[bt_board_x[0], cut_x], [cut_x, bt_board_x[1]]];
function piece_screws(k) = [for (s = concat(bt_screws, hd_screws))
   let (x = pb_pos(bt_g, s).x) if (x > bt_pieces[k][0] && x < bt_pieces[k][1]) s];
bt_parts = concat(
   [for (b = buttons) tact_on(bt_g, b[0], [b[1], b[2] + tact_dz])],
   [for (b = buttons) led_on(bt_g, "bar", b[0], [b[1], b[2] + bar_dz], [bar_led.x, bar_led.y], "#f4f4f0")]);
mk_parts = concat(
   [for (i = [0 : len(lamps) - 1]) led_on(mk_g, "led3", lamps[i][0], [lamp_x, lamp_zs[i]], colour = lamps[i][1])],
   [tact_on(mk_g, "MUTE", [mute_x, mute_z])]);

// Logic board, from above, the front edge (towards the face) at row 0
lg_g = [[(lg_board.x - (floor((lg_board.x - 3) / pb)) * pb) / 2, (lg_board.y - (floor((lg_board.y - 3) / pb)) * pb) / 2],
        floor((lg_board.x - 3) / pb) + 1, floor((lg_board.y - 3) / pb) + 1];
lg_nano = [14, 9];           // the Nano's middle (on female headers), the jack at the back
lg_an = lg_nano + [-3, -6];  // the Nano's analog row's GND pin (A7 3 above it, A1 9)
// The mux turned (along_y), C0 at the front: its control column two
// right of the Nano's digital row, SIG, S3..S0 bridged to D2..D6
lg_mux = lg_nano + [11, -7];
// The 74HC595 blocks (the chip, its 1 kOhm network behind it, its LEDs'
// header pins behind that; 9 rows), their front left hole: the first
// turned 180 degrees (its headers along the front edge), the second not
// (its headers along the back edge)
lg_dips = [[1, 0], [1, 10]];
lg_flip = [true, false];
// A hole v of a block (v as in the unturned one) on the board
function lg_blk(i, v) = lg_flip[i] ? lg_dips[i] + [7 - v.x, 8 - v.y] : lg_dips[i] + v;
dupont_h = 21;               // a female Dupont plug on a header pin and its bent wire, over the board
nano_nets = [["D2", "SIG"], ["D3", "S3"], ["D4", "S2"], ["D5", "S1"], ["D6", "S0"],
             ["A1", "EMG"], ["A2", "C1"], ["A3", "C2"], ["A4", "C3"], ["A5", "PA"],
             ["D12", "DATA"], ["D13", "CLOCK"], ["A0", "LATCH"], ["A7", "VOL"], ["5V", "5V"], ["GND", "GND"]];
// The mux inputs, C0.. (kma26.md: Wiring), and where each comes from
mux_in = [["COM1", "button board"], ["COM2", "button board"], ["COM3", "button board"], ["NAV1", "button board"],
          ["NAV2", "button board"], ["MKR", "button board"], ["DME", "button board"], ["ADF", "button board"],
          ["AUX", "button board"], ["MONI", "button board"], ["MUTE", "marker board"],
          ["HI SENS", "HI/LO/TEST toggle"], ["TEST", "HI/LO/TEST toggle"], ["PILOT", "PILOT/CREW/ALL toggle"],
          ["ALL", "PILOT/CREW/ALL toggle"]];
// The lamps on the shift registers' Q0..Q7 (kma26.md: Wiring)
lamps_sr = [["COM1", "COM2", "COM3", "NAV1", "NAV2", "MKR", "DME", "ADF"], ["AUX", "MONI", "O", "M", "I", "", "", ""]];
function lamp_board(l) = len([for (x = lamps) if (x[0] == l) 1]) ? "marker board" : "button board";
// 74HC595 i (pins 1..8 at the back, facing its network): nets of pins 1..16
function sr_nets(i) = let (s = str(i))
   [for (k = [1 : 7]) str("Q", k, "-", s), "GND", i == 0 ? "QH" : "", "5V", "CLOCK", "LATCH", "GND",
    i == 0 ? "DATA" : "QH", str("Q0-", s), "5V"];
// Column j of a 595 and its network: Q0 (wired over) at j = 0, else Q(8 - j)
function sr_q(j) = j == 0 ? 0 : 8 - j;
// Its 1 kOhm network in front of it: pin j + 1 from the Q of column j,
// its resistor to pin 16 - j, the LED's
function net_nets(i) = concat([for (j = [0 : 7]) str("Q", sr_q(j), "-", i)],
   [for (k = [9 : 16]) let (l = lamps_sr[i][sr_q(16 - k)]) l == "" ? "" : str(l, " LED")]);
// Header pins: [hole, net, where its jumper goes]
lg_headers = concat(
   // the mux inputs two right of their channels, bridged over the free column
   [for (k = [0 : len(mux_in) - 1]) [lg_mux + [2, k], mux_in[k][0], mux_in[k][1]]],
   [[lg_mux + [2, 15], "GND", "PILOT/CREW/ALL toggle"], [lg_mux + [2, 16], "GND", "HI/LO/TEST toggle"]],
   // the pot's and the MIC switch's two holes left of their Nano pins
   // (bridged over the free column between), the GNDs bridged to its GND
   [[lg_an + [-2, 0], "GND", "volume pot"], [lg_an + [-2, 1], "GND", "MIC switch"],
    [lg_an + [-2, 2], "5V", "volume pot"], [lg_an + [-2, 3], "VOL", "volume pot"]],
   [for (k = [0 : len(mics) - 1]) [lg_an + [-2, 9 - k], mics[k], "MIC switch"]],
   [for (i = [0, 1], j = [0 : 7]) let (l = lamps_sr[i][sr_q(j)]) if (l != "")
      [lg_blk(i, [j, 8]), str(l, " LED"), lamp_board(l)]],
   // GND to the front boards, where the second network's unused Q5..Q7 would be
   [[lg_blk(1, [1, 8]), "GND", "marker board"], [lg_blk(1, [2, 8]), "GND", "button board"]]);
lg_parts = concat(
   [nano_on(lg_nano, nano_nets), mux_on(lg_mux, [for (m = mux_in) m[0]], [], along_y = true)],
   // a turned block's parts: their pins' corner opposite to the unturned's
   [for (i = [0, 1]) dip_on("74HC595", lg_blk(i, lg_flip[i] ? [7, 3] : [0, 0]), sr_nets(i), !lg_flip[i], socket = true)],
   [for (i = [0, 1]) dip_on("1k x 8", lg_blk(i, lg_flip[i] ? [7, 7] : [0, 4]), net_nets(i), lg_flip[i])],
   [for (h = lg_headers) pin_on(h[0], h[1], h[2])]);
lg_header_nets = [for (h = lg_headers) h[1]];

// --- Board checks ---
pb_checks("Button board", bt_parts, bt_g);
pb_checks("Marker board", mk_parts, mk_g);
pb_checks("Logic board", lg_parts, lg_g, 1);   // its edge columns are in the rails
pb_on_grid("Button board", bt_g, bt_parts);
pb_on_grid("Marker board", mk_g, mk_parts);
for (b = buttons, d = [tact_dz, bar_dz])
   let (c = pb_c(bt_g, [b[1], b[2] + d]))
      assert(abs(c.x - floor(c.x) - 0.5) < 0.01 && abs(c.y - round(c.y)) < 0.01, str(b[0], ": its switch or LED is off the grid"));
for (p = concat([for (i = [0 : len(lamps) - 1]) [lamp_x, lamp_zs[i]]], [[mute_x, mute_z]]))
   let (c = pb_c(mk_g, p))
      assert(abs(c.x - floor(c.x) - 0.5) < 0.01 && abs(c.y - round(c.y)) < 0.01, "A lamp or MUTE is off the marker board's grid");
for (k = [0, 1])
   pb_screw_checks(str("Button board, piece ", k + 1), bt_g, bt_parts, piece_screws(k), [bt_pieces[k][0], board_z[0], bt_pieces[k][1], board_z[1]]);
assert(len(piece_screws(0)) >= 2 && len(piece_screws(1)) >= 2, "A button board piece has fewer than 2 screws");
// The cut: through a hole column (the halves of its holes make one again),
// the columns beside it free
pb_cut_check("Button board", bt_g, bt_parts, pb_c(bt_g, [cut_x, 0]).x);
// Every board from a perfboard sheet
for (k = [0, 1])
   pb_sheet_check(str("Button board, piece ", k + 1), bt_pieces[k][1] - bt_pieces[k][0], board_z[1] - board_z[0]);
pb_sheet_check("Marker board", mk_board_x[1] - mk_board_x[0], board_z[1] - board_z[0]);
pb_sheet_check("Logic board", lg_board.x, lg_board.y);
// Holder: clear of the pins, the screws in its ribs, behind the board,
// before the rails, room for the jumpers between its beams
pb_holder_checks("Button board", bt_g, bt_parts, hd_y0, hd_y1, bt_hd_ribs, bt_hd_beams, [hd_notch_z],
                 [for (h = hd_screws) pb_pos(bt_g, h)], [bosses[2], bosses[3]], board_y);
assert(hd_spine_z1 - board_z[0] >= 2.5, "Holder spine too low");
assert(hd_ribs[0][0] >= vol_x + vol_body[0] / 2 + 0.5 && hd_ribs[len(hd_ribs) - 1][1] <= mic_x - rot_body[0] / 2 - 0.5, "Holder hits the pot or the rotary switch");
assert(hd_y1 <= lg_y0 - 0.5, "Holder hits the logic board's rails");
assert(hd_sock_z >= wall + rail.y + 0.5 && hd_sock_z >= lg_board_z + board_t + 0.5, "Holder hits the socket or the logic board");
assert(len([for (r = concat(bt_hd_ribs, bt_hd_beams)) if (r[0] < hd_sock[1] && r[1] > hd_sock[0] && r[2] < hd_sock_z) 1]) == 0, "Holder hits the logic board's socket");
assert(hd_sock[0] > bosses[2][0] + pb_boss_d / 2 && hd_sock[1] < bosses[3][0] - pb_boss_d / 2, "Holder mounts over the socket");
assert(hd_ribs[0][1] - hd_ribs[0][0] >= 6 && hd_half >= 2.5, "Holder ribs too thin");
assert(board_y - hd_head[1] >= btn_y1 + 1, "Front screw heads hit the button flanges");
assert(hd_beams[1][0] - hd_spine_z1 >= 6 && hd_beams[0][0] - hd_beams[1][1] >= 6, "No room between the holder's beams for the jumpers");
assert(hd_notch_z + hd_notch.x / 2 <= board_z[1] - 1, "Holder notches do not fit");
assert(hd_y1 - hd_y0 <= bed.y && bt_board_x[1] - bt_board_x[0] <= bed.x, "Holder does not fit the bed");
pb_screw_checks("Marker board", mk_g, mk_parts, mk_screws, [mk_board_x[0], board_z[0], mk_board_x[1], board_z[1]]);
assert(bosses[0][1] + pb_boss_d / 2 + 0.5 <= mute_z - tact.x / 2 && bosses[1][1] - pb_boss_d / 2 - 0.5 >= mute_z + tact.x / 2, "A marker board screw hits the MUTE switch");
// Every front board net leaves on a jumper or stays on its board, and
// every jumper to a front board has its net there
for (b = [["button board", bt_parts], ["marker board", mk_parts]], n = pb_nets(b[1]))
   assert(n == "GND" ? len([for (h = lg_headers) if (h[1] == "GND" && h[2] == b[0]) 1]) == 1
          : pb_in(n, lg_header_nets) && len(pb_net_holes(b[1], n)) == 1, str(b[0], ": net ", n, " goes nowhere"));
for (h = lg_headers)
   let (parts = h[2] == "button board" ? bt_parts : h[2] == "marker board" ? mk_parts : [])
      assert(len(parts) == 0 || pb_in(h[1], pb_nets(parts)), str("Logic board: header ", h[1], " has no pin on the ", h[2]));
// The pot's and the MIC switch's headers are bridged to their Nano pins
// (the MIC switch's GND to the pot's under it)
for (h = lg_headers) if (h[2] == "volume pot" || h[2] == "MIC switch")
   assert(pb_in(h[0] + [2, 0], pb_net_holes(lg_parts, h[1])) && !pb_in(h[0] + [1, 0], pb_holes(lg_parts))
          || pb_in(h[0] + [0, -1], pb_net_holes(lg_parts, h[1])),
          str("Logic board: header ", h[1], " for the ", h[2], " is not beside its Nano pin"));
// The mux's SIG, S3..S0 are bridged to the Nano's pins two left of them,
// its inputs' headers to its channels two right of them
for (n = ["SIG", "S3", "S2", "S1", "S0"], h = pb_net_holes(lg_parts, n))
   assert(len(pb_net_holes(lg_parts, n)) == 2 && (pb_in(h - [2, 0], pb_net_holes(lg_parts, n)) || pb_in(h + [2, 0], pb_net_holes(lg_parts, n)))
          && !pb_in(h + [h.x < lg_mux.x - mux_rows ? 1 : -1, 0], pb_holes(lg_parts)), str("Logic board: mux ", n, " is not beside its Nano pin"));
for (k = [0 : len(mux_in) - 1])
   assert(pb_in(lg_mux + [0, k], pb_net_holes(lg_parts, mux_in[k][0])) && !pb_in(lg_mux + [1, k], pb_holes(lg_parts)),
          str("Logic board: header ", mux_in[k][0], " is not beside its mux channel"));
// Every logic board net joins at least two pins
for (n = pb_nets(lg_parts))
   assert(len(pb_net_holes(lg_parts, n)) >= 2, str("Logic board: net ", n, " has one pin"));
assert(lg_board_z + board_t + dupont_h <= ap_h - wall - 0.5, "No room over the logic board for the jumpers' plugs");
assert(lg_board_z + board_t + 8.5 + nano_t + nano_usb.y <= ap_h - wall - 0.5, "The Nano on its female headers hits the top");

// --- Back panel (radio.inc.scad) ---
// The back panel: screwed into the body's four corners and into the
// socket's two rails (rail_screw)
body_screws = concat(back_corners(ap_h), [[back_in[0] + back_boss / 2, wall + back_boss / 2], [back_in[1] - back_boss / 2, wall + back_boss / 2]]);
sk_screws = [rail_screw(lg_rails, 0), rail_screw(lg_rails, 1)];
back_screws = concat(body_screws, sk_screws);
assert(body_screws[2].x + back_boss / 2 + 1 <= bt_board_x[0] && body_screws[3].x - back_boss / 2 - 1 >= bt_board_x[1], "The body's bottom back bosses are in the button board's way");

// The logic board's socket: its rails, their front bar and the back
// panel's bosses on their back ends, a print of its own (its bottom on
// the bed) on the floor, held by the back panel's screws. Not part of the
// body: the button board with its holder goes in from the back first,
// over the floor, then the socket under the holder's back (its cut)
module socket() {
   difference() {
      union() {
         board_rails(lg_rails, unit_d);
         for (p = sk_screws)
            back_boss_body(p, ap_h, unit_d);
      }
      board_slots(lg_rails, unit_d);
      for (p = sk_screws)
         back_boss_hole(p, unit_d);
   }
}
back_usb = [lg_board_x0 + pb_pos(lg_g, lg_nano).x, lg_board_z + board_t + 8.5 + nano_t + nano_usb.y / 2];   // the plug's middle
back_checks("KMA 26", ap_h, back_screws, back_usb);
module back_part() {
   back_panel(ap_h, unit_d, back_screws, back_usb, rail_stops(lg_rails));
}

// --- Board drawings ---
// The holder's ribs and spine behind it (red), the cut (dashed)
module button_board_view() {
   pb_drawing([bt_board_x[0], board_z[0], bt_board_x[1], board_z[1]], bt_g, bt_parts,
              concat([bosses[2], bosses[3]], [for (s = hd_screws) pb_pos(bt_g, s)]),
              keep = hd_keep(bt_hd_ribs, bt_hd_beams, [cut_x]),
              jumpers = [for (n = pb_nets(bt_parts)) if (pb_in(n, lg_header_nets)) n], title = "Button board, seen from the front (the parts' side)",
              title_dy = 2.2);
   pb_cut_lines([cut_x], board_z[0], board_z[1]);
   pb_legend([bt_board_x[0] + 2, board_z[0] - 3], true);
}

module marker_board_view() {
   pb_drawing([mk_board_x[0], board_z[0], mk_board_x[1], board_z[1]], mk_g, mk_parts, [bosses[0], bosses[1]],
              keep = [[cell_box, "lamp cells"]], jumpers = [for (n = pb_nets(mk_parts)) if (pb_in(n, lg_header_nets)) n], title = "Marker board, from the front");
   pb_legend([mk_board_x[0], board_z[0] - 3], true);
}

module logic_board_view() {
   pb_drawing([0, 0, lg_board.x, lg_board.y], lg_g, lg_parts,
              keep = [[[-0.01, -0.01, drv_over + fit, lg_board.y], ""], [[lg_board.x - drv_over - fit, -0.01, lg_board.x + 0.01, lg_board.y], ""]],
              title = "Logic board, from above", title_dy = 14);
   translate([lg_board.x / 2, -18]) color("#555555") linear_extrude(0.05) text("front edge, towards the face", size = 1.2, font = font, halign = "center");
   pb_legend([2, -22], false);
}

// Logic board in its rails, from the same lists
module logic_part() {
   translate([lg_board_x0, lg_y0, lg_board_z]) {
      color(c_board) cube([lg_board.x, lg_board.y, board_t]);
      translate([0, 0, board_t]) pb_parts_3d(lg_g, lg_parts);
   }
}

module toggle_part(z, a) {
   translate([tg_x, 0, z]) {
      color(c_steel) {
         translate([-tg_body.x / 2, plate_t, -tg_body.y / 2]) cube([tg_body.x, tg_body.z, tg_body.y]);
         for (dz = [-4, 0, 4])
            translate([-1, plate_t + tg_body.z, dz - 0.3]) cube([2, tg_lugs, 0.6]);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = tg_bush[0], h = tg_bush[1], $fn = 32);
         translate([0, plate_t - tg_bush[1], 0])
            rotate([a + 90, 0, 0]) {
               cylinder(d = tg_bat[0], h = tg_bat[1], $fn = 16);
               translate([0, 0, tg_bat[1]]) sphere(d = tg_bat[0] + 0.6, $fn = 16);
            }
      }
      color("#d0d0d0") translate([0, -face_t, 0]) rotate([90, 0, 0]) cylinder(d = corners(tg_nut[0]), h = tg_nut[1], $fn = 6);
   }
}

module pot_part() {
   translate([vol_x, 0, vol_z]) {
      color(c_steel) {
         rotate([-90, 0, 0]) translate([0, 0, plate_t]) cylinder(d = vol_body[0], h = vol_body[1], $fn = 48);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = vol_bush[0], h = vol_bush[1], $fn = 32);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = vol_shaft[0], h = vol_shaft[1], $fn = 32);
      }
      color("#d0d0d0") translate([0, -face_t, 0]) rotate([90, 0, 0]) cylinder(d = corners(vol_nut[0]), h = vol_nut[1], $fn = 6);
   }
   color(c_steel) pot_tab_part(vol_x, vol_z);
}

module rotary_part() {
   translate([mic_x, 0, mic_z]) {
      color(c_steel) {
         rotate([-90, 0, 0]) translate([0, 0, plate_t]) cylinder(d = rot_body[0], h = rot_body[1], $fn = 48);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = rot_bush[0], h = rot_bush[1], $fn = 32);
         rotate([90, 0, 0]) translate([0, 0, -plate_t]) cylinder(d = rot_shaft[0], h = rot_shaft[1], $fn = 32);
      }
      color("#d0d0d0") translate([0, -face_t, 0]) rotate([90, 0, 0]) cylinder(d = corners(rot_nut[0]), h = rot_nut[1], $fn = 6);
   }
}

// The knobs in place, the mic knob turned to position i
module knob_vol_part(e = 0) {
   color(c_knob)
      translate([vol_x, -k_back - e, vol_z]) rotate([90, 0, 0]) knob_vol();
}

module knob_mic_part(i, e = 0) {
   color(c_knob)
      translate([mic_x, -k_back - e, mic_z]) rotate([90, 0, 0]) rotate([0, 0, -mic_a(i)]) knob_mic();
   color(c_label)
      translate([mic_x, -k_back - e, mic_z]) rotate([90, 0, 0]) rotate([0, 0, -mic_a(i)]) mic_pointer();
}

module knobs_part(i, e = 0) {
   knob_vol_part(e);
   knob_mic_part(i, e);
}

// The face with its lettering, e in front of its place
module face_plate_part(e = 0) {
   translate([0, -e, 0]) {
      color(c_face) face();
      color(c_label) face_labels();
   }
}

module mount_screws_part() {
   for (p = unit_holes(unit_w, ap_h))
      translate([p.x, -face_t, p.y]) mount_screw(plate_t + face_t + 8);
}

module face_part(e = 0) {
   face_plate_part(e);
   mount_screws_part();
}

module parts_inside() {
   color(c_face) socket();
   boards_part();
   holder_part();
   logic_part();
   toggle_part(tg_zs[0], tg_throw);
   toggle_part(tg_zs[1], 0);
   pot_part();
   rotary_part();
}

lit_bars = ["COM1", "NAV1", "MKR"];

// back: with the back panel on
module assembled_view(back = true) {
   color(c_face) unit_body();
   if (back) color(c_face) back_part();
   face_part();
   caps_part();
   bars_part(lit_bars);
   lenses_part(["M"]);
   knobs_part(1);
   parts_inside();
}

// The frame's cockpit view (frame/frame.scad) takes the unit from here
module cockpit_kma26() {
   assembled_view();
}

module exploded_view(e = explode) {
   color(c_face) unit_body();
   color(c_face) translate([0, e, 0]) back_part();
   face_part(e);
   caps_part(e);
   lenses_part(["M"], e);
   knobs_part(1, 2 * e);
   parts_inside();
}

// Cut through the COM2 and DME buttons, seen from the left
module cut() {
   render()
      intersection() {
         children();
         translate([btn_xs[1], -60, -1]) cube([200, 200, ap_h + 2]);
      }
}

module section_view() {
   color(c_plate) cut() unit_body();
   color(c_face) cut() face();
   color(c_cap) cut() caps_part();
   color(c_board) cut() boards_part();
   color(c_face) cut() holder();
   color(c_face) cut() socket();
   color(c_board) cut() logic_part();
}

module parts_view() {
   for (i = [0 : len(buttons) - 1])
      translate([(i % 5) * (btn_flange.x + 3), floor(i / 5) * (btn_flange.y + 3), btn_stem]) {
         color(c_cap) button_cap(buttons[i][0]);
         color(c_label) button_label(buttons[i][0]);
         color(c_bar) button_bar();
      }
   color("#efe6c8") translate([-14, 0, btn_stem]) mute_cap();
   color(c_knob) {
      translate([-35, 5, 0]) knob_vol();
      translate([-35, 30, 0]) knob_mic();
   }
   color(c_label) translate([-35, 30, 0]) mic_pointer();
}

rotate([90, 0, 0]) unit_body(); // Make module body
rotate([-90, 0, 0]) face(); // Make module face
rotate([-90, 0, 0]) face_labels(); // Make module face_white
rotate([-90, 0, 0]) lenses(); // Make module face_natural
translate([0, 0, mute_flange[1] + mute_len]) rotate([180, 0, 0]) mute_cap(); // Make module mute white
translate([0, 0, v_len]) rotate([180, 0, 0]) knob_vol(); // Make module knob_vol
translate([0, 0, hd_y1]) rotate([-90, 0, 0]) holder(); // Make module holder
translate([0, 0, -wall]) socket(); // Make module socket
// Two colours: <part> and its inlays <part>_white / <part>_black in the
// same place (the buttons three, with buttons_natural); load them into
// the slicer as one object with several parts
button_caps(); // Make module buttons grey
button_caps(white = true); // Make module buttons_white
button_caps(natural = true); // Make module buttons_natural
translate([0, 0, m_len]) rotate([180, 0, 0]) knob_mic(); // Make module knob_mic
translate([0, 0, m_len]) rotate([180, 0, 0]) mic_pointer(); // Make module knob_mic_white
rotate([-90, 0, 0]) translate([0, -unit_d - back_t, 0]) back_part(); // Make module back

//assembled_view(); // Ignore module

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view()
//color(c_face) unit_body(); // Make part body 0,0,0
//color(c_face) back_part(); // Make part back_panel 0,30,0
//face_plate_part(); // Make part face 0,-30,0
//mount_screws_part(); // Make part mount_screws 0,0,0
//lenses_part(["M"]); // Make part marker_lenses 0,-30,0
//audio_buttons_part(lit_bars); // Make part audio_buttons 0,-60,0
//mute_cap_part(); // Make part mute_button 0,-60,0
//knob_vol_part(); // Make part intercom_knob 0,-60,0
//knob_mic_part(1); // Make part mic_knob 0,-60,0
//marker_board_part(); // Make part marker_board 0,0,0
//button_board_part(); // Make part button_board 0,0,0
//holder_part(); // Make part button_holder 0,0,0
//color(c_face) socket(); // Make part socket 0,0,0
//logic_part(); // Make part logic_board 0,0,0
//toggle_part(tg_zs[0], tg_throw); // Make part sens_toggle 0,0,0
//toggle_part(tg_zs[1], 0); // Make part intercom_toggle 0,0,0
//pot_part(); // Make part intercom_pot 0,0,0
//rotary_part(); // Make part mic_switch 0,0,0

//assembled_view(); // Make view main 80,0,-25
//assembled_view(); // Make view front 90,0,0
//exploded_view(); // Make view exploded 70,0,-35
//assembled_view(); // Make view back 60,0,150
//assembled_view(back = false); // Make view inside 60,0,150
//section_view(); // Make view section 90,0,-90
//parts_view(); // Make view parts 40,0,20
//button_board_view(); // Make view button_board 0,0,0
//marker_board_view(); // Make view marker_board 0,0,0
//logic_board_view(); // Make view logic_board 0,0,0
