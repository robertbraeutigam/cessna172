// KMA 26 audio panel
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
// - Marker lamps: lenses printed in their windows with the body
//   (natural, translucent filament, flush with the front, the letter a
//   black inlay); a 3 mm LED in its own cell behind each.
// - Toggles: mini toggle switches (MTS type, 6 mm bushing), the volume a
//   10 kOhm pot, the mic selector the KT 76C's 1 pole 12 way rotary switch
//   set to 5 positions (its locating peg in a pocket in the plate's
//   back); all nutted onto the face.
// - Inside: two front perfboards on bosses on the plate back: the marker
//   board (lamp LEDs, MKR MUTE switch) and the button board (10 switches,
//   10 LEDs); the face is laid out on their 2.54 mm grid. Like every unit,
//   the audio panel has its own MobiFlight board:
//   an Arduino Nano on the logic board, a perfboard in rails on the
//   floor (like the KX155's driver boards) with a CD74HC4067 mux for the
//   inputs and two 74HC595 shift registers for the 13 lamps, each with a
//   1 kOhm network for its LEDs. Jumper wires, soldered on at the front
//   boards and the switches, plug onto header pins on the logic board.
//   Its USB cable runs out of the open back to the powered USB hub, tied
//   onto the tie post.
// - Board drawings (views button_board, marker_board, logic_board): every
//   board as built, from the lists the model uses (bt_parts, mk_parts,
//   lg_parts); the checks keep each part on its grid and holes, nets in
//   one piece and the jumpers' ends matched.
//
// Coordinates: radio.inc.scad (installed: x right, y backwards, z up).
// Printed: the body front side down (black, the lettering white, the
// lenses natural with black letters: body_white, body_natural,
// body_black), the button caps (gray, the labels white, the bars
// natural: buttons_white, buttons_natural), the MKR MUTE cap
// (white) and the knobs (the mic knob's pointer white) on their front.
// Colours: inlays flush with the front, each a *_white, *_natural or
// *_black STL in the same place as its part; load them into the slicer as
// one object with several parts and give each its filament.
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
// - perfboard, 2.54 mm: marker board, button board, logic board (lg_board)
// - 2 female headers 1 x 15 (the Nano), 41 male header pins (cut from
//   strips), 41 female Dupont jumper wires, 20 cm (one plug cut off, that
//   end soldered on)
// - M3: 4x M3x10 pan head + nuts (flanges onto the sheet); M2: 4x M2x6
//   pan head self tapping (front boards onto the bosses, through grid
//   holes drilled out to 2.4 mm)
//
// Assembly: button caps and the MUTE cap in from the back. Build the
// boards as drawn (the LEDs standing on the board, their leads bent to
// the drawn holes), screw the front boards onto their bosses. Toggles, pot and rotary
// switch through plate and face from the back, nuts on the front. Logic
// board into its rails, wiring, USB cable tied onto the tie post. Knobs
// on last, the mic knob pointing at EMG with the switch turned fully left.
// Into the sheet over the KX155s, the 4 screws through the end flanges.

$fn = 64;

include <radio.inc.scad>

explode = 30;
pb = 2.54;                   // perfboard hole pitch: what sits on a front board is on its grid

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
lg_board = [72, 50];         // perfboard in the rails: x, y
lg_high = 14;                // the parts on it, above the board
lg_cx = 131;                 // its middle

// --- Marker lamps, top to bottom ---
lamps = [["O", "#2448c8"], ["M", "#e8901c"], ["I", "#f2f2ee"]];
lamp_x = 16;
lamp_z0 = 24;                // top lamp
lamp_pitch = 3 * pb;
lamp = [6, 5.5];             // window: x, z
lamp_text = 4;
lamp_inlay = 0.8;            // letter depth (black: opaque against the LED)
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
tie_x = 175;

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
lg_board_x0 = lg_x + rail.x + fit - drv_over;
lg_board_z = wall + rail.y - 1.6 - board_t;
unit_d = lg_y0 + lg_board.y + 4;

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
   for (j = [0 : len(labels) - 1])
      if (j > i)
         assert(apart(label_boxes[i], label_boxes[j]), str(labels[i][0], " and ", labels[j][0], " overlap"));
}
// Lamps
assert(lamp_pitch - lamp.y - 2 * fit >= 1.2, "Lamp cells' walls too thin");
assert(lamp.y + 2 * fit >= led[1] + 0.4 && lamp.x + 2 * fit >= led[1] + 0.4, "Lamp LED does not fit its cell");
assert(board_y - led[2] >= plate_t + 0.3, "Lamp LEDs touch the lenses");
assert(cell_box[0] >= x_in0 + 0.3 && cell_box[1] >= wall && cell_box[3] <= ap_h - wall, "Lamp cells do not fit");
assert(lamp_inlay <= face_t + plate_t - 1, "Lamp letters too deep for the lenses");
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
assert(nano_board.x + mux_board.x + 6 <= lg_board.x && nano_board.y + 4 <= lg_board.y, "Nano and mux do not fit the logic board");
assert(tie_x + tie_post.x <= x_in1 - 0.5 && (tie_x >= lg_x + lg_pitch + rail.x + 1 || tie_x + tie_post.x <= lg_x - 1), "Tie post does not fit beside the rails");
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

// The body behind the front layer: plate, walls and what is on them
module unit_back() {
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
         // Logic board rails and their front stop
         for (i = [0, 1])
            translate([lg_x + i * lg_pitch, lg_y0 - 2, wall - 0.01])
               cube([rail.x, unit_d - lg_y0 + 2, rail.y + 0.01]);
         translate([lg_x, lg_y0 - 2, wall - 0.01])
            cube([lg_pitch + rail.x, 2, rail.y + 0.01]);
         // Cable tie post, at the back
         translate([tie_x + tie_post.x / 2, unit_d - tie_post.y / 2, wall])
            tie_post();
      }
      // Lamp windows, the lenses fill them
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
      // Grooves in the rails for the logic board edges
      for (i = [0, 1])
         translate([lg_x + i * lg_pitch - drv_over - fit, lg_y0, wall + rail.y - 1.6 - board_t - fit])
            cube([rail.x + 2 * (drv_over + fit), unit_d, board_t + 2 * fit]);
      gitrev_cut(unit_w - flange_w / 2, ap_h / 2);
   }
}

// The body: its front layer (face_t, the lettering's pockets in its front,
// face_labels fills them) and what is behind it, one print, front side down
module unit_body() {
   unit_back();
   front_layer();
}

module front_layer() {
   difference() {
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
         // Divider lines
         ext_y(-face_t - 1, groove[1] + 1)
            for (x = groove_xs)
               translate([x - groove.x / 2, -1]) square([groove.x, ap_h + 2]);
      }
      face_inlay(over = 0.01) labels_2d();
   }
}

// The lettering, white, flush with the front
module face_labels() {
   face_inlay() labels_2d();
}

// Marker lamp lens, installed: printed in its window (translucent
// filament), flush with the front, through the front layer and the plate;
// the letter's pocket in its front (lens_letter fills it)
module lens(letter) {
   difference() {
      ext_y(-face_t, face_t + plate_t) square([lamp.x, lamp.y], center = true);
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

// The three lenses in place (printed with the body); black: their letters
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

// --- View-only parts ---

c_cap = "#55585e";
c_bar = "#d8d4c8";           // unlit translucent bar

module caps_part(e = 0) {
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
   color("#efe6c8")
      translate([mute_x, btn_y1 - 2 * e, mute_z])
         rotate([90, 0, 0])
            mute_cap();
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

module boards_part() {
   color(c_board) {
      translate([mk_board_x[0], board_y, board_z[0]])
         cube([mk_board_x[1] - mk_board_x[0], board_t, board_z[1] - board_z[0]]);
      translate([bt_board_x[0], board_y, board_z[0]])
         cube([bt_board_x[1] - bt_board_x[0], board_t, board_z[1] - board_z[0]]);
   }
   for (b = buttons) {
      translate([b[1], board_y - tact.y - tact.z, b[2] + tact_dz])
         tact_part();
      color("#f4f4f0", 0.9)
         translate([b[1] - bar_led.x / 2, board_y - bar_led.z, b[2] + bar_dz - bar_led.y / 2])
            cube([bar_led.x, bar_led.z, bar_led.y]);
   }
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

// --- The boards ---
// Each perfboard on its 2.54 mm grid, holes [column, row] from its first
// hole: parts are lists [type, label, centre (holes), pins [[hole, net]]]
// (net "" a leg with nothing on it). A net runs from pin to pin, each to
// the nearest one already joined: a solder bridge (or tinned wire) on the
// back where the two holes are in a line at most 3 apart with nothing
// between, else an insulated wire on the back. The front boards' pins
// whose net is a logic board header's get a jumper wire, soldered on there,
// its Dupont plug onto that header pin.

// A grid: [first hole, columns, rows], its holes in [x0, x1] x [y0, y1],
// at least edge from the edges, on the lines through anchor
function pb_grid(x0, x1, y0, y1, anchor, edge = 1.5) =
   let (c0 = ceil((x0 + edge - anchor.x) / pb), c1 = floor((x1 - edge - anchor.x) / pb),
        r0 = ceil((y0 + edge - anchor.y) / pb), r1 = floor((y1 - edge - anchor.y) / pb))
      [anchor + [c0, r0] * pb, c1 - c0 + 1, r1 - r0 + 1];
function pb_pos(g, h) = g[0] + h * pb;              // hole -> position
function pb_c(g, p) = (p - g[0]) / pb;              // position -> holes, not rounded
function pb_h(g, p) = let (c = pb_c(g, p)) [round(c.x), round(c.y)];
function pb_in(h, l) = len([for (x = l) if (x == h) 1]) > 0;
function pb_pins(parts) = [for (p = parts, q = p[3]) q];
function pb_holes(parts) = [for (q = pb_pins(parts)) q[0]];
function pb_nets(parts) = let (n = [for (q = pb_pins(parts)) if (q[1] != "") q[1]])
   [for (i = [0 : len(n) - 1]) if (len([for (j = [0 : i]) if (n[j] == n[i]) 1]) == 1) n[i]];
function pb_net_holes(parts, net) = [for (q = pb_pins(parts)) if (q[1] == net) q[0]];
// A net's links: each pin to the nearest one already joined
function pb_tree(done, rest) =
   len(rest) == 0 ? [] :
   let (c = [for (a = done, k = [0 : len(rest) - 1]) [norm(a - rest[k]), a, k]],
        m = min([for (x = c) x[0]]), b = [for (x = c) if (x[0] == m) x][0])
      concat([[b[1], rest[b[2]]]], pb_tree(concat(done, [rest[b[2]]]), [for (k = [0 : len(rest) - 1]) if (k != b[2]) rest[k]]));
function pb_links(parts, net) = let (h = pb_net_holes(parts, net)) len(h) < 2 ? [] : pb_tree([h[0]], [for (k = [1 : len(h) - 1]) h[k]]);
// A link is a bridge: in a line, at most 3 apart, no used hole between
function pb_bridge(parts, l) =
   let (d = l[1] - l[0], n = max(abs(d.x), abs(d.y)))
      (d.x == 0 || d.y == 0) && n <= 3 && len([for (k = [1 : max(1, n - 1)]) if (n > 1 && pb_in(l[0] + d / n * k, pb_holes(parts))) 1]) == 0;
// Part bodies on the board, [x0, y0, x1, y1] in holes (a 74HC595 in its
// socket, the network bare; a header pin its Dupont plug)
function pb_body(p) =
   let (s = p[0] == "tact" ? [tact.x, tact.x] : p[0] == "bar" ? [bar_led.x, bar_led.y] : p[0] == "led3" ? [led[1], led[1]]
          : p[0] == "dip" ? [8 * pb, 3 * pb + (p[1] == "74HC595" ? 2.5 : -0.9)] : p[0] == "pin" ? [pb, pb] : p[0] == "nano" ? nano_board
          : p[0] == "mux" ? mux_board : [0, 0])
      [p[2].x - s.x / pb / 2, p[2].y - s.y / pb / 2, p[2].x + s.x / pb / 2, p[2].y + s.y / pb / 2];
function pb_apart(a, b) = a[2] <= b[0] + 0.001 || b[2] <= a[0] + 0.001 || a[3] <= b[1] + 0.001 || b[3] <= a[1] + 0.001;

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
// A tactile switch: the diagonal legs are the switch (the others are
// joined to them inside); top left the signal, bottom right GND
function tact_on(g, label, p) = ["tact", label, pb_c(g, p),
   [[pb_h(g, p + [-1.5, 1] * pb), label], [pb_h(g, p + [1.5, -1] * pb), "GND"],
    [pb_h(g, p + [1.5, 1] * pb), ""], [pb_h(g, p + [-1.5, -1] * pb), ""]]];
// An LED, leads along x: anode left, cathode (GND) right
function led_on(g, type, label, p) = [type, label, pb_c(g, p),
   [[pb_h(g, p - [pb / 2, 0]), str(label, " LED")], [pb_h(g, p + [pb / 2, 0]), "GND"]]];
bt_parts = concat(
   [for (b = buttons) tact_on(bt_g, b[0], [b[1], b[2] + tact_dz])],
   [for (b = buttons) led_on(bt_g, "bar", b[0], [b[1], b[2] + bar_dz])]);
mk_parts = concat(
   [for (i = [0 : len(lamps) - 1]) led_on(mk_g, "led3", lamps[i][0], [lamp_x, lamp_zs[i]])],
   [tact_on(mk_g, "MUTE", [mute_x, mute_z])]);

// Logic board, from above, the front edge (towards the face) at row 0
lg_g = [[(lg_board.x - (floor((lg_board.x - 3) / pb)) * pb) / 2, (lg_board.y - (floor((lg_board.y - 3) / pb)) * pb) / 2],
        floor((lg_board.x - 3) / pb) + 1, floor((lg_board.y - 3) / pb) + 1];
lg_nano = [23, 9];           // the Nano's middle (on female headers), the jack at the back
lg_mux = [1, 2];             // C0
lg_dips = [[1, 10], [10, 10]];   // the 74HC595s, pin 16 (each with its 1 kOhm network behind it)
dupont_h = 21;               // a female Dupont plug on a header pin and its bent wire, over the board
nano_nets = [["D2", "S0"], ["D3", "S1"], ["D4", "S2"], ["D5", "S3"], ["D6", "SIG"],
             ["D7", "EMG"], ["D8", "C1"], ["D9", "C2"], ["D10", "C3"], ["D11", "PA"],
             ["D12", "DATA"], ["D13", "CLOCK"], ["A0", "LATCH"], ["A7", "VOL"], ["5V", "5V"]];
function nano_net(name, analog) = analog && name == "GND" ? "GND"
   : let (m = [for (n = nano_nets) if (n[0] == name) n[1]]) len(m) ? m[0] : "";
// The mux inputs, C0.. (README: Wiring), and where each comes from
mux_in = [["COM1", "button board"], ["COM2", "button board"], ["COM3", "button board"], ["NAV1", "button board"],
          ["NAV2", "button board"], ["MKR", "button board"], ["DME", "button board"], ["ADF", "button board"],
          ["AUX", "button board"], ["MONI", "button board"], ["MUTE", "marker board"],
          ["HI SENS", "HI/LO/TEST toggle"], ["TEST", "HI/LO/TEST toggle"], ["PILOT", "PILOT/CREW/ALL toggle"],
          ["ALL", "PILOT/CREW/ALL toggle"]];
// The lamps on the shift registers' Q0..Q7 (README: Wiring)
lamps_sr = [["COM1", "COM2", "COM3", "NAV1", "NAV2", "MKR", "DME", "ADF"], ["AUX", "MONI", "O", "M", "I", "", "", ""]];
function lamp_board(l) = len([for (x = lamps) if (x[0] == l) 1]) ? "marker board" : "button board";
// A DIP 16 from above, h its front left pin: up, pins 1..8 in its back
// row (pin 1 at the right), else in its front row (pin 1 at the left);
// pins k and 17 - k face each other. [type, label, centre, pins, pin 1]
function dip_on(label, h, nets, up) = ["dip", label, h + [3.5, 1.5],
   [for (j = [0 : 7]) each up ? [[h + [j, 3], nets[7 - j]], [h + [j, 0], nets[8 + j]]]
                              : [[h + [j, 0], nets[j]], [h + [j, 3], nets[15 - j]]]],
   up ? h + [7, 3] : h];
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
   [for (k = [0 : len(mux_in) - 1]) [lg_mux + [k, -2], mux_in[k][0], mux_in[k][1]]],
   [[[16, 0], "GND", "HI/LO/TEST toggle"], [[17, 0], "GND", "PILOT/CREW/ALL toggle"],
    [[18, 0], "GND", "volume pot"], [[18, 1], "VOL", "volume pot"], [[18, 2], "5V", "volume pot"]],
   [for (k = [0 : len(mics) - 1]) [[18, 3 + k], mics[k], "MIC switch"]],
   [[[18, 3 + len(mics)], "GND", "MIC switch"]],
   [for (i = [0, 1], j = [0 : 7]) let (l = lamps_sr[i][sr_q(j)]) if (l != "")
      [lg_dips[i] + [j, 8], str(l, " LED"), lamp_board(l)]],
   // GND to the front boards, where the second network's unused Q5..Q7 would be
   [[lg_dips[1] + [1, 8], "GND", "marker board"], [lg_dips[1] + [2, 8], "GND", "button board"]]);
lg_parts = concat(
   [["nano", "Nano", lg_nano,
     [for (k = [0 : nano_row_pins - 1]) each
        [[lg_nano + [3, 7 - k], nano_net(nano_digital_row[k], false)],
         [lg_nano + [-3, 7 - k], nano_net(nano_analog_row[k], true)]]]]],
   [["mux", "CD74HC4067", lg_mux + [7.5, mux_rows / 2],
     concat([for (k = [0 : 15]) [lg_mux + [k, 0], k < len(mux_in) ? mux_in[k][0] : ""]],
            [for (j = [0 : 7]) [lg_mux + [mux_ctl_dx + j, mux_rows],
                                mux_ctl[j] == "EN" ? "GND" : mux_ctl[j] == "VCC" ? "5V" : mux_ctl[j]]])]],
   [for (i = [0, 1]) dip_on("74HC595", lg_dips[i], sr_nets(i), true)],
   [for (i = [0, 1]) dip_on("1k x 8", lg_dips[i] + [0, 4], net_nets(i), false)],
   [for (h = lg_headers) ["pin", h[2], h[0], [[h[0], h[1]]]]]);
lg_header_nets = [for (h = lg_headers) h[1]];

// --- Board checks ---
module pb_checks(name, parts, g, edge_cols = 0) {
   hs = pb_holes(parts);
   for (i = [0 : len(hs) - 1]) {
      assert(hs[i].x >= edge_cols && hs[i].x < g[1] - edge_cols && hs[i].y >= 0 && hs[i].y < g[2], str(name, ": hole ", hs[i], " off the grid"));
      for (j = [0 : i - 1]) if (i > 0) assert(hs[i] != hs[j], str(name, ": hole ", hs[i], " used twice"));
   }
   for (i = [0 : len(parts) - 1], j = [0 : len(parts) - 1])
      if (i < j) assert(pb_apart(pb_body(parts[i]), pb_body(parts[j])), str(name, ": ", parts[i][1], " runs into ", parts[j][1]));
}
pb_checks("Button board", bt_parts, bt_g);
pb_checks("Marker board", mk_parts, mk_g);
pb_checks("Logic board", lg_parts, lg_g, 1);   // its edge columns are in the rails
// The front boards' parts are on their grid (the face is laid out on it)
for (b = [[bt_g, bt_parts], [mk_g, mk_parts]], p = b[1], q = p[3])
   let (c = pb_c(b[0], pb_pos(b[0], q[0])))
      assert(norm(c - q[0]) < 0.01, str(p[1], " is off its board's grid"));
for (b = buttons, d = [tact_dz, bar_dz])
   let (c = pb_c(bt_g, [b[1], b[2] + d]))
      assert(abs(c.x - floor(c.x) - 0.5) < 0.01 && abs(c.y - round(c.y)) < 0.01, str(b[0], ": its switch or LED is off the grid"));
for (p = concat([for (i = [0 : len(lamps) - 1]) [lamp_x, lamp_zs[i]]], [[mute_x, mute_z]]))
   let (c = pb_c(mk_g, p))
      assert(abs(c.x - floor(c.x) - 0.5) < 0.01 && abs(c.y - round(c.y)) < 0.01, "A lamp or MUTE is off the marker board's grid");
// The front boards' screws: in a grid hole, the 4 beside it free (the
// head behind, the boss in front), the boss clear of every part, far
// enough from the board's edge
for (b = [["Button board", bt_g, bt_parts, bt_screws, bt_board_x], ["Marker board", mk_g, mk_parts, mk_screws, mk_board_x]],
     s = b[3]) {
   for (h = pb_holes(b[2]))
      assert(norm(h - s) > 1, str(b[0], ": the screw at ", s, " is on or beside a pin"));
   for (p = b[2])
      assert(pb_apart(pb_body(p), [s.x, s.y, s.x, s.y] + [-1, -1, 1, 1] * pb_boss_d / 2 / pb), str(b[0], ": the screw's boss at ", s, " runs into ", p[1]));
   assert(s.x >= 0 && s.x < b[1][1] && s.y >= 0 && s.y < b[1][2], str(b[0], ": the screw at ", s, " is off the grid"));
   let (p = pb_pos(b[1], s))
      assert(min(p.x - b[4][0], b[4][1] - p.x, p.y - board_z[0], board_z[1] - p.y) >= pb_drill / 2 + 1.5, str(b[0], ": the screw at ", s, " is too close to the edge"));
}
assert(bosses[0][1] + pb_boss_d / 2 + 0.5 <= mute_z - tact.x / 2 && bosses[1][1] - pb_boss_d / 2 - 0.5 >= mute_z + tact.x / 2, "A marker board screw hits the MUTE switch");
// Every front board net leaves on a jumper or stays on its board, and
// every jumper to a front board has its net there
for (b = [["button board", bt_parts], ["marker board", mk_parts]], n = pb_nets(b[1]))
   assert(n == "GND" ? len([for (h = lg_headers) if (h[1] == "GND" && h[2] == b[0]) 1]) == 1
          : pb_in(n, lg_header_nets) && len(pb_net_holes(b[1], n)) == 1, str(b[0], ": net ", n, " goes nowhere"));
for (h = lg_headers)
   let (parts = h[2] == "button board" ? bt_parts : h[2] == "marker board" ? mk_parts : [])
      assert(len(parts) == 0 || pb_in(h[1], pb_nets(parts)), str("Logic board: header ", h[1], " has no pin on the ", h[2]));
// Every logic board net joins at least two pins
for (n = pb_nets(lg_parts))
   assert(len(pb_net_holes(lg_parts, n)) >= 2, str("Logic board: net ", n, " has one pin"));
assert(lg_board_z + board_t + dupont_h <= ap_h - wall - 0.5, "No room over the logic board for the jumpers' plugs");
assert(lg_board_z + board_t + 8.5 + nano_t + nano_usb.y <= ap_h - wall - 0.5, "The Nano on its female headers hits the top");

// --- Board drawings ---
// A board as built, seen from its component side: rect [x0, y0, x1, y1]
// (mm), the grid, its parts, screw holes [[x, y]], keep-free areas [[x0,
// y0, x1, y1], text], the wiring of its back drawn through it (the wires
// as straight lines, run them as you like); front: the jumpers' wire ends
c_perf = "#d9c79a";
c_net = ["#1e8449", "#c0392b", "#222222"];   // signal, 5 V, GND wires
function net_c(n) = n == "GND" ? c_net[2] : n == "5V" ? c_net[1] : c_net[0];
module pb_drawing(rect, g, parts, screws = [], keep = [], front = false, title = "", title_dy = 2) {
   lt = 0.05;
   module layer(n) translate([0, 0, n * lt]) linear_extrude(lt) children();
   module label(t, size = 0.7, c = "#222222", ha = "center", va = "center", l = 12, patch = false) {
      color(c) layer(l) text(t, size = size, font = font, halign = ha, valign = va);
      if (patch) color(c_perf) layer(l - 1) offset(delta = 0.15) hull() text(t, size = size, font = font, halign = ha, valign = va);
   }
   function at(h) = pb_pos(g, h);
   function body(p) = let (b = pb_body(p)) [at([b[0], b[1]]), at([b[2], b[3]])];
   module frame(p, w = 0.25) {
      b = body(p);
      difference() { translate(b[0]) square(b[1] - b[0]); translate(b[0] + [w, w]) square(b[1] - b[0] - [2 * w, 2 * w]); }
   }
   // Board, holes
   color(c_perf) layer(0) difference() {
      translate([rect[0], rect[1]]) square([rect[2] - rect[0], rect[3] - rect[1]]);
      for (s = screws) translate(s) circle(d = pb_drill, $fn = 24);
   }
   function drilled(c, r) = len([for (s = screws) if (norm(at([c, r]) - s) < 0.1) 1]) > 0;
   color("#b08a3e") layer(1) for (c = [0 : g[1] - 1], r = [0 : g[2] - 1]) if (!drilled(c, r)) translate(at([c, r])) circle(d = 1.2, $fn = 12);
   color("#3a2f1a") layer(2) for (c = [0 : g[1] - 1], r = [0 : g[2] - 1]) if (!drilled(c, r)) translate(at([c, r])) circle(d = 0.5, $fn = 8);
   // Screws: a grid hole drilled out to pb_drill, an M2 through it
   for (s = screws) {
      color("#2471a3") layer(3) translate(s) difference() { circle(d = pb_head, $fn = 32); circle(d = pb_head - 0.3, $fn = 32); }
      translate(s + [0, pb_head / 2 + 0.2]) label("M2", 0.6, "#2471a3", va = "bottom", patch = true);
   }
   // Keep free
   for (k = keep) {
      color("#e74c3c") layer(3) difference() {
         translate([k[0][0], k[0][1]]) square([k[0][2] - k[0][0], k[0][3] - k[0][1]]);
         translate([k[0][0] + 0.3, k[0][1] + 0.3]) square([k[0][2] - k[0][0] - 0.6, k[0][3] - k[0][1] - 0.6]);
      }
      translate([(k[0][0] + k[0][2]) / 2, k[0][3] + 0.3]) label(k[1], 0.6, "#e74c3c", va = "bottom", patch = true);
   }
   // The back: bridges, then wires
   for (n = pb_nets(parts), l = pb_links(parts, n))
      if (pb_bridge(parts, l)) color("#7f8c8d") layer(4) hull() for (h = l) translate(at(h)) circle(d = 0.9, $fn = 12);
      else color(net_c(n)) layer(5) hull() for (h = l) translate(at(h)) circle(d = 0.28, $fn = 8);
   // Parts
   for (p = parts) {
      c = at(p[2]);
      if (p[0] == "tact") {
         color(c_part) layer(6) frame(p, 0.3);
         color("#777777") layer(6) translate(c) circle(d = 3.5, $fn = 24);
         translate(c) label(p[1], 0.8, "#ffffff", l = 7);
      } else if (p[0] == "bar" || p[0] == "led3") {
         color(p[0] == "bar" ? "#f4f4f0" : [for (x = lamps) if (x[0] == p[1]) x[1]][0]) layer(6)
            if (p[0] == "bar") translate(c) square([bar_led.x, bar_led.y], center = true);
            else translate(c) difference() { circle(d = led[1], $fn = 32); translate([led[1] / 2 - 0.4, -2]) square(4); }
         translate(at(p[3][0][0]) - [1.5, 0]) label("+", 1);   // the anode
         if (p[0] == "led3") translate(c + [0, 2.4]) label(p[1], 0.9, patch = true);
      } else if (p[0] == "dip") {
         color(c_part) layer(6) frame(p, 0.3);
         // the notch at the pin 1 end, the pin 1 number
         n = p[4].x > p[2].x ? 1 : -1;
         color(c_part) layer(6) translate([at(p[2]).x + n * 3.7 * pb, at(p[2]).y]) circle(d = 1.6, $fn = 16);
         translate(c) label(p[1], 0.9);
         translate(at(p[4]) + [0, p[4].y > p[2].y ? 1.5 : -1.5]) label("1", 0.6, "#555555", patch = true);
      } else if (p[0] == "nano" || p[0] == "mux") {
         color(p[0] == "nano" ? "#1d4fa0" : "#6a1b9a") layer(6) frame(p, 0.35);
         translate(c) label(p[1], 1.2, p[0] == "nano" ? "#1d4fa0" : "#6a1b9a", patch = true);
         if (p[0] == "nano") color(c_steel) layer(6) translate(at(p[2]) + [-4, nano_board.y / 2 - 5]) square([8, 6]);
         if (p[0] == "nano") translate(at(p[2]) + [0, nano_board.y / 2 + 0.8]) label("USB, back", 0.8, "#555555", va = "bottom");
      } else if (p[0] == "pin") {
         color(c_part) layer(6) translate(c) square(1.9, center = true);
      }
   }
   // Pins: copper ring coloured by net, names beside the Nano's and the mux's
   for (p = parts, q = p[3]) {
      color(q[1] == "" ? "#9a8a60" : net_c(q[1])) layer(8) translate(at(q[0])) difference() { circle(d = 1.3, $fn = 16); circle(d = 0.6, $fn = 12); }
   }
   for (p = parts) if (p[0] == "nano")
      for (k = [0 : nano_row_pins - 1]) {
         translate(at(p[2] + [3, 7 - k]) - [1.1, 0]) label(nano_digital_row[k], 0.6, "#1d4fa0", "right", patch = true);
         translate(at(p[2] + [-3, 7 - k]) + [1.1, 0]) label(nano_analog_row[k], 0.6, "#1d4fa0", "left", patch = true);
      }
   for (p = parts) if (p[0] == "mux") {
      for (k = [0 : 15]) translate(at(lg_mux + [k, 0]) + [0, 1.1]) label(str("C", k), 0.55, "#6a1b9a", va = "bottom", patch = true);
      for (j = [0 : 7]) translate(at(lg_mux + [mux_ctl_dx + j, mux_rows]) - [0, 1.1]) label(mux_ctl[j], 0.55, "#6a1b9a", va = "top", patch = true);
   }
   // Header pins: their net, and where the jumper goes
   for (p = parts) if (p[0] == "pin") {
      h = p[3][0];
      side = h[0].y == 0 ? -1 : h[0].y == g[2] - 1 ? 1 : 0;
      if (side != 0) translate(at(h[0]) + [0, side * 1.3])
         rotate(90) label(str(h[1], h[1] == "GND" || h[1] == "5V" ? str(" ", p[1]) : ""), 0.65, net_c(h[1]), side > 0 ? "left" : "right", patch = true);
      else translate(at(h[0]) + [1.3, 0]) label(h[1], 0.65, net_c(h[1]), "left", patch = true);
   }
   // Header pins in a column inside the board: where their jumpers go, once a group
   inner = [for (p = parts) if (p[0] == "pin" && p[3][0][0].y > 0 && p[3][0][0].y < g[2] - 1) p];
   for (d = [for (i = [0 : len(inner) - 1]) if (i == 0 || inner[i][1] != inner[i - 1][1]) inner[i][1]])
      let (rs = [for (p = inner) if (p[1] == d) p[2]])
         translate(at([rs[0].x, (min([for (r = rs) r.y]) + max([for (r = rs) r.y])) / 2]) - [1.4, 0])
            rotate(90) label(d, 0.65, "#555555", va = "bottom", patch = true);
   // Jumper wire ends (front boards)
   if (front) {
      gnd = [for (p = parts, q = p[3]) if (q[1] == "GND") q[0]][0];
      for (p = parts, q = p[3]) if ((q[1] != "GND" && pb_in(q[1], lg_header_nets)) || q[0] == gnd) {
         led = p[0] == "bar" || p[0] == "led3";
         color("#2471a3") layer(9) translate(at(q[0])) difference() { circle(d = 2.1, $fn = 20); circle(d = 1.6, $fn = 20); }
         // over the pin, an LED's under it
         translate(at(q[0]) + [0, led ? -1.5 : 1.5]) label(q[1], 0.6, "#2471a3", va = led ? "top" : "bottom", patch = true);
      }
   }
   if (title != "") translate([(rect[0] + rect[2]) / 2, rect[3] + title_dy]) label(title, 1.6, va = "bottom", l = 12);
}

module pb_legend(at, front) {
   lt = 0.05;
   module layer(n) translate([0, 0, n * lt]) linear_extrude(lt) children();
   items = concat(
      [[0, "solder bridge (or tinned wire) on the back"],
       [1, "insulated wire on the back: signal, 5 V, GND (run as you like)"]],
      front ? [[2, "jumper wire soldered on here, to the logic board's header pin of that name"],
               [3, "keep free: something comes within 0.3 mm of the board"]]
            : [[4, "male header pin, a jumper's Dupont plug on it (where it goes beside it)"]]);
   for (i = [0 : len(items) - 1]) translate(at + [0, -i * 2.2]) {
      k = items[i][0];
      if (k == 0) color("#7f8c8d") layer(4) square([2, 0.9], center = true);
      else if (k == 1) for (j = [0 : 2]) color(c_net[j]) layer(5) translate([-1, -0.5 + j * 0.4]) square([2, 0.28]);
      else if (k == 2) color("#2471a3") layer(9) difference() { circle(d = 2.1, $fn = 20); circle(d = 1.6, $fn = 20); }
      else if (k == 3) color("#e74c3c") layer(3) difference() { square([2, 1.4], center = true); square([1.4, 0.8], center = true); }
      else color(c_part) layer(6) square(1.9, center = true);
      color("#222222") layer(12) translate([2, 0]) text(items[i][1], size = 0.9, font = font, valign = "center");
   }
}

module button_board_view() {
   pb_drawing([bt_board_x[0], board_z[0], bt_board_x[1], board_z[1]], bt_g, bt_parts, [bosses[2], bosses[3]],
              front = true, title = "Button board, seen from the front (the parts' side)");
   pb_legend([bt_board_x[0] + 2, board_z[0] - 3], true);
}

module marker_board_view() {
   pb_drawing([mk_board_x[0], board_z[0], mk_board_x[1], board_z[1]], mk_g, mk_parts, [bosses[0], bosses[1]],
              keep = [[cell_box, "lamp cells"]], front = true, title = "Marker board, from the front");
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
      translate([0, 0, board_t])
         for (p = lg_parts) {
            c = pb_pos(lg_g, p[2]);
            if (p[0] == "nano") translate(c) {
               color("#202020") for (dx = [-1, 1]) translate([dx * nano_row / 2 - 1.27, -nano_row_pins * pb / 2, 0]) cube([2.54, nano_row_pins * pb, 8.5]);
               color("#1d4fa0") translate([-nano_board.x / 2, -nano_board.y / 2, 8.5]) cube([nano_board.x, nano_board.y, nano_t]);
               color(c_steel) translate([-nano_usb.x / 2, nano_board.y / 2 - nano_usb_len + nano_usb_out, 8.5 + nano_t]) cube([nano_usb.x, nano_usb_len, nano_usb.y]);
            } else if (p[0] == "mux") translate(c) {
               color("#202020") for (dy = [-1, 1]) translate([-mux_board.x / 2 + 1, dy * mux_rows * pb / 2 - 1.27, 0]) cube([mux_board.x - 2, 2.54, 2.5]);
               color("#6a1b9a") translate([-mux_board.x / 2, -mux_board.y / 2, 2.5]) cube([mux_board.x, mux_board.y, 1.6]);
            } else if (p[0] == "dip") {
               b = pb_body(p);
               color(c_part) translate(pb_pos(lg_g, [b[0], b[1]])) cube([(b[2] - b[0]) * pb, (b[3] - b[1]) * pb, p[1] == "74HC595" ? 8 : 5]);
            } else if (p[0] == "pin") translate(c) {
               color(c_part) translate([-1.27, -1.27, 0]) cube([2.54, 2.54, 2.5]);
               color(c_steel) translate([-0.32, -0.32, 0]) cube([0.64, 0.64, 8.5]);
            }
         }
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
module knobs_part(i, e = 0) {
   color(c_knob) {
      translate([vol_x, -k_back - e, vol_z]) rotate([90, 0, 0]) knob_vol();
      translate([mic_x, -k_back - e, mic_z]) rotate([90, 0, 0]) rotate([0, 0, -mic_a(i)]) knob_mic();
   }
   color(c_label)
      translate([mic_x, -k_back - e, mic_z]) rotate([90, 0, 0]) rotate([0, 0, -mic_a(i)]) mic_pointer();
}

module face_part() {
   color(c_label) face_labels();
   for (p = unit_holes(unit_w, ap_h))
      translate([p.x, -face_t, p.y]) mount_screw(plate_t + face_t + 8);
}

module parts_inside() {
   boards_part();
   logic_part();
   toggle_part(tg_zs[0], tg_throw);
   toggle_part(tg_zs[1], 0);
   pot_part();
   rotary_part();
}

lit_bars = ["COM1", "NAV1", "MKR"];

module assembled_view() {
   color(c_face) unit_body();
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
   face_part();
   caps_part(e);
   lenses_part(["M"]);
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
   color(c_cap) cut() caps_part();
   color(c_board) cut() boards_part();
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
rotate([90, 0, 0]) face_labels(); // Make module body_white
rotate([90, 0, 0]) lenses(); // Make module body_natural
rotate([90, 0, 0]) lenses(black = true); // Make module body_black
translate([0, 0, mute_flange[1] + mute_len]) rotate([180, 0, 0]) mute_cap(); // Make module mute
translate([0, 0, v_len]) rotate([180, 0, 0]) knob_vol(); // Make module knob_vol
// Two colours: <part> and its inlays <part>_white / <part>_black in the
// same place (the buttons three, with buttons_natural); load them into
// the slicer as one object with several parts
button_caps(); // Make module buttons
button_caps(white = true); // Make module buttons_white
button_caps(natural = true); // Make module buttons_natural
translate([0, 0, m_len]) rotate([180, 0, 0]) knob_mic(); // Make module knob_mic
translate([0, 0, m_len]) rotate([180, 0, 0]) mic_pointer(); // Make module knob_mic_white

//assembled_view(); // Ignore module

//assembled_view(); // Make view main 80,0,-25
//assembled_view(); // Make view front 90,0,0
//exploded_view(); // Make view exploded 70,0,-35
//assembled_view(); // Make view back 60,0,150
//section_view(); // Make view section 90,0,-90
//parts_view(); // Make view parts 40,0,20
//button_board_view(); // Make view button_board 0,0,0
//marker_board_view(); // Make view marker_board 0,0,0
//logic_board_view(); // Make view logic_board 0,0,0
