// Control wheel: hollow Cessna 172 control wheel
//
// The Cessna control wheel: a trapezoid hub in the middle that the control
// tube goes into, a bar under it with a flat top and a bottom that sags in
// a curve, and an arm ("horn") at each end, flared at its root and leaning
// 25 degrees inwards, going on into a head at about its width, square on
// its end (its top sloping down towards the middle) and standing out
// towards the pilot: a flat top pad (the red A/P disconnect button on the
// left one), a 45 degree pad for the thumb between it and the pilot face
// (the black PTT button on the left one) and a thumb rest (a separate print, screwed on) on its inner side:
// a shelf square to the side, tilted 30 degrees so its top faces the
// pilot, its top a concave round from the side into the shelf, its
// underside angled back into the side; all of it on the head's side.
// Everything is hollow: the wires run from the heads down the arms and
// along the bar to an Arduino Nano running MobiFlight in the hub, and its
// USB cable from there through the hollow control tube to the powered USB
// hub (README.md, Connections).
//
// Printing: 378 mm wide, so the wheel is cut into six shells, all printed
// outer face down (both faces are flat, the edges rounded), no supports:
// - the shape is cut in its middle plane (y=0) into a front half (towards
//   the panel, fwd) and a back half (towards the pilot, aft);
// - each half is cut across the bar into a center piece and two horn
//   pieces, at a different place for the front and the back half
//   (xs_fwd, xs_aft; above cut_z the front cut steps in to cut_x, as the
//   arm's top leans in over xs_fwd), so the pieces overlap like bricks: the front center
//   piece reaches over the joints of the back half and holds the back horn
//   pieces, the front horn pieces sit on the back horn pieces.
// - M3 screws from the front (the side the pilot does not see) go through
//   bosses in the front pieces into bosses in the back pieces. A lip
//   around the back pieces' rim goes into the front pieces and lines them up.
// - The heads are separate prints (top face down), cups open underneath
//   so the hats and buttons go in from below on the bench. A base (printed
//   on its front face) closes each: a plate in the head's bottom opening,
//   held by two M3 from below (where the head stands out beyond the arm)
//   and one from the front, and a spigot under it that goes into the arm's
//   open end, one M3 from the front holds it. The heads stand out towards
//   the pilot (head_bulge), which the flat shells can not.
// - The control tube (bought aluminium tube, ffb.scad's) goes into a collar, a separate
//   print that is bolted onto the front of the hub with 4 M4 (nuts inside)
//   and holds the tube with four short M5 screws (two pairs at right
//   angles), each in a thread tapped in the tube's near wall, so nothing
//   crosses the bore (the USB cable); the tube's end stands on the hub's
//   front, the cable goes through a hole there.
//
// Inside: the Nano standing in its holder (lib/nano.inc.scad: dropped in,
// its far end clamped by a printed keeper with one screw) on the back
// center piece under the tube's hole, its USB jack up, the plug's end just
// under the hole; a plug pushed in or pulled out does not move it. Inputs: D2
// PTT, D3 A/P disconnect, D5..D8 the top hat and D9..D12
// the pad hat (up, down, left, right), all to GND (active low, the Nano's
// internal pull-ups).
//
// Hats, on the right head, one on the top pad and one on the 45 degree
// pad: four tactile switches in a cross on a small perfboard, screwed
// (M2 from its back) onto posts under the pad; a printed cap through a
// hole in the pad, its flange under the wall, rocks on a nub on the
// board's middle, a ring under the flange presses the switch on the side
// pushed (a diagonal presses two). The switches are 2.5 holes from the
// middle, so neighbouring ones would share a hole: each has its leg
// there cut off (the other leg of that pair is the contact), see hat_legs.
//
// Coordinates: x to the pilot's right, y forward (along the control tube,
// towards the panel), z up, z=0 the lowest point of the bar; the tube's
// axis is at x=0, z=z_shaft, the middle plane y=0.
//
// Parts to buy:
// - aluminium round tube tube_od x tube_wall (the control tube, as long
//   as the force feedback base needs: ffb.scad's tube_len)
// - 2x 12 mm momentary push button, a red and a black cap (btn_*, MEASURE)
// - 8x tactile switch 6 x 6 mm, 5 mm high (tact, MEASURE; the radios')
// - perfboard 2.54 mm, 2 pieces hat_board_hw * 2 square
// - Arduino Nano (ATmega328P, 5 V, mini USB)
// - mini USB cable, long enough through the tube to the powered USB hub
// - 22x M3x12 socket head screws (shells), 2x M3x10 (heads), 10x M3x8
//   socket head (4 thumb rests, 6 head bases), 1x M3x8 button head self tapping (the Nano's
//   keeper), 8x M2x6 self tapping (the hat boards),
//   4x M4x20 + nuts + washers (collar onto the hub),
//   4x M5x12 (into threads in the tube's wall)
//
// Assembly: screw the thumb rests onto the heads,
// put the buttons into the left head (nuts inside),
// solder a wire pair to each; solder the hat boards; with the right head
// upside down drop the caps into their holes and screw the boards over
// them straight in through its open bottom (the pad hat first). Thread
// the wires through the bases' spigots and screw the bases into the heads
// (two from below, one from the front). Bolt the collar onto the front
// center piece (nuts inside), push the tube into the collar up to the hub, drill
// it through the collar's side holes (4.2 mm, through both walls), tap M5,
// screw the four screws in; push the USB cable through the tube. Lay the back pieces face down side by side, push the head wires down
// the arms and along the bar, solder them to the Nano, drop it into its
// holder, screw the keeper on, plug the cable in. Put the front pieces on (lips in) and screw them
// on, then the heads (spigots into the arms), one screw each.

$fn = 48;

include <nano.inc.scad>
include <usb.inc.scad>

bed = [255, 255];
explode = 40;

// --- Shape, in the wheel plane (proportions from photos, not measured) ---
yoke_d = 40;                 // depth along the tube, both faces flat
edge_r = 8;                  // rounding of the face edges
edge_steps = 4;              // the rounding is printed in steps, per edge
wall = 2.5;
fillet = 15;                 // inner corners (hub base, arm roots)
round = 8;                   // outer corners
bar_sag = 21;                // bar bottom: up this much at bar_x from the middle
bar_x = 175;
bar_top = [[56, 57], [150, 50]];  // bar top (x, z): at the hub, at the arm
hub_top = [40, 157];         // hub top: half width, height
z_shaft = 110;               // control tube axis
// Right arm: it leans inwards, the head sits square on its end
arm_end = [122, 165];        // center of its end
arm_tilt = 25;               // inwards from vertical
arm_w = 34;                  // across, at the end
// below the end: outer edge from the root up, inner edge from the end down
arm_outer = [[184, 27], [189, 37], [187, 52], [180, 72], [169, 102], [154, 136]];
arm_inner = [[123.5, 121.6], [136, 94.4], [147, 71.7], [153, 55]];

// --- Heads ---
// The arm goes on into the head at about its width: a flat top pad (the
// A/P disconnect) and a 45 degree pad towards the pilot (thumb, the PTT)
head = [36, 44];             // width, height (along the arm)
head_bulge = 14;             // stands out towards the pilot beyond the shells
head_chamfer = 22;           // the 45 degree pad between the top and the pilot face
head_r = 4;

// --- Thumb rest: a separate print screwed onto the head's inner side ---
// Only on the head's flat side, nothing below it. Its profile, square to
// the side: the top a concave round (thumb_round) from tangent with the
// side into a shelf at 90 degrees to it, a rounded tip, and the underside
// straight from the tip back into the side, as steep as the height allows.
// The profile runs along a line on the side tilted thumb_angle (pilot end
// lower), so the shelf's top faces the pilot. Two M3 through counterbores
// in the underside, into pads inside the head wall. Printed on its back.
thumb_angle = 30;            // the line along the side, up towards the front
thumb_pos = [-6, 20];        // middle of its back on the head's side (y, z)
thumb = [16, 26, 20];        // out of the side, along the line, back height
thumb_round = 9;             // concave round on the top
thumb_t = 3.5;               // shelf thickness at its tip
thumb_r = 6;                 // corners at the tip's ends
thumb_screw = [7, 5];        // along the line from the middle, up from the back's bottom
thumb_seat = 3;              // material under the screw heads
thumb_pad = [8, 5];          // pads inside the head wall: diameter, length
head_wall = 2.5;
spigot_h = 12;               // into the arm
spigot_wall = 2;
spigot_clear = 0.3;
head_screw_z = 6;            // below the arm end, M3 from the front into the spigot
head_screw_pad = 4;
// The head's base: a plate in the head's bottom opening (base_clear all
// round, its front flush with the spigot's), the spigot under it. Two M3
// x 8 from below, where the head stands out towards the pilot beyond the
// arm, through pads on the plate (heads sunk) into bosses in the head's
// back corners; one M3 x 8 from the front through the head's front wall
// into a boss on the plate
base_clear = 0.2;
base_boss_d = 7;
base_pad_h = 5;              // the plate's pads, up to the head's bosses
base_seat = 1.8;             // under the screw heads
base_boss_top = 11.5;        // the head's bosses, their tops sloping 45 degrees up to the pilot face's wall
base_screw_len = 8;
base_front_z = 7.5;          // the screw from the front, above the arm end
base_front_d = 8;            // its boss, back from the plate's front

// --- Cuts into printable pieces ---
xs_fwd = 115;                // front center piece |x| <= xs_fwd
xs_aft = 70;                 // back center piece |x| <= xs_aft
// The arm's top leans in over xs_fwd: above cut_z a center piece ends at
// cut_x, between the hub and the arm
cut_z = 100;
cut_x = 75;
lip_w = 1.6;                 // lip on the back pieces' rim, into the front pieces
lip_h = 2.5;
lip_clear = 0.2;

// --- Shell screws: M3 from the front into the back pieces ---
boss_d = 10;
screw_len = 12;
screw_seat = 4;              // head seat in front of the middle plane
clear_d = 3.3;
pilot_d = 2.8;               // M3 self tapping
head_bore = 6.2;             // M3 socket head

// --- Control tube and collar, MEASURE the tube ---
tube_od = 25;                // aluminium tube (ffb.scad), about the real 1"
tube_wall = 5;
tube_view_len = 160;         // view only
tube_clear = 0.3;
cable_hole = tube_od - 2 * tube_wall;  // through the hub front
collar_flange = [64, 6];     // diameter, thickness
collar_len = 45;             // from the hub front (lock.scad and frame.inc.scad yoke_collar)
collar_wall = 8.5;           // round the tube: room for the tube screws' heads to seat deep
collar_fillet = 3;           // the socket's foot on the flange: this much wider
collar_bolt_r = 27.5;         // 4x M4 onto the hub
collar_pad = 3;              // hub front wall thickened inside for them
m4_clear = 4.3;
m4_head = [7.5, 4];
m4_nut = [7, 3.2];           // across flats, thickness
m5_clear = 5.3;
m5_head = [8.5, 5];          // socket head: diameter, height
cross_bolt_y = [16, 37];     // the tube's screws from the hub front: a pair along x, a pair along z
tube_screw = [5, 12];        // M5 x 12, in a thread tapped in the tube's wall (4.2 mm drill), as the base's 60T
tube_screw_short = 0.3;      // its end short of the bore
tube_screw_tip = tube_od / 2 - tube_wall + tube_screw_short;   // their ends from the axis
tube_screw_seat = tube_screw_tip + tube_screw[1];              // their heads' seats
// The collar carries the wheel's torque into the tube through the four
// screws: at most t_stop, the pilot's hand against the base's roll stops
// (ffb.scad's, as its print_allow: the collar is PETG, 4 walls, 40 %).
// Each screw presses the collar's PETG round it from the tube to its
// head's seat (collar_bear), as the 60T's do its hub (ffb.scad seat_bear)
t_stop = 20;                 // N.m, ffb.scad's
print_allow = 15;            // MPa, ffb.scad's

// --- Buttons, MEASURE: 12 mm momentary push button ---
btn_hole = 12.2;
btn_d = 12;
btn_head = [14, 3];          // bezel diameter, height above the pad
btn_body_len = 22;           // below the pad's face, with the solder tabs
btn_nut_af = 16;
btn_nut_t = 2.5;
// A/P disconnect: red, on the top pad; PTT: black, on the 45 degree pad
apd = [true, false];         // left, right head
apd_pos = [0, 7];            // on the top pad (x, y)
ptt = [true, false];         // left, right head
ptt_v = 0;                   // up along the 45 degree pad from its middle

// --- Hats, on the right head: on the top pad and on the 45 degree pad ---
// Tactile switch, MEASURE, the radios' (radio/radio.inc.scad tact): body
// square, body height, button above the body; it switches at tact_travel
tact = [6, 3.5, 1.5];
tact_travel = 0.25;
// Perfboard, radio/radio.inc.scad's
pb = 2.54;
board_t = 1.6;
pb_drill = 2.4;              // a screw's grid hole, drilled out
pb_pilot = 2.1;              // M2 self tapping
pb_boss_d = 4.5;
hats = [false, true];        // left, right head
hat_top_y = 5;               // the top hat's middle on the top pad (y)
hat_pad_v = -4.5;            // the pad hat's middle, up along the pad from its middle
hat_sw = 2.5;                // switches from the board's middle, holes
hat_post = 3;                // board screws on the diagonals, holes from the middle
hat_board_hw = 11.7;         // board, half its side
hat_solder = 2;              // legs and solder behind the board
hat_knob = [10, 5];          // cap: diameter, height out of the pad
hat_hole_clear = 0.7;        // round the knob (it tilts)
hat_gap = 0.5;               // flange under the wall: the cap's play
hat_flange = [16, 0.8];      // diameter, flat thickness under its cone
hat_ring = [3, 0.5];         // under the flange over the switches: width, height
hat_nub = 3;                 // the pivot's diameter
hat_pins = [["D5", "D6", "D7", "D8"], ["D9", "D10", "D11", "D12"]];   // top, pad hat: up, down, left, right

// --- Arduino Nano (lib/nano.inc.scad: the board, its pinout and its holder) ---
// Standing on the back wall, its USB jack up, component side forward; seen
// from the front (the panel side), the jack up, the digital row is on the
// right (-x).
input_pins = ["D2", "D3"];   // PTT, A/P disconnect (the hats: hat_pins)

// --- USB cable (lib/usb.inc.scad): the plug, from its end the cable bends
// forward into the tube's hole ---

gitrev_depth = 0.6;

// --- Calculated ---
function lerp(a, b, t) = a + (b - a) * t;
function bar_bottom(x) = bar_sag * pow(abs(x) / bar_x, 2);
function bar_top_z(x) = lerp(bar_top[0].y, bar_top[1].y, (abs(x) - bar_top[0].x) / (bar_top[1].x - bar_top[0].x));
function bar_mid(x) = (bar_bottom(x) + bar_top_z(x)) / 2;
arm_a = [-sin(arm_tilt), cos(arm_tilt)];     // along the right arm, up
arm_n = [cos(arm_tilt), sin(arm_tilt)];      // across it, outboard
// on the right arm: s along it from its end (negative: down), off outboard
function arm_pt(s, off) = arm_end + s * arm_a + off * arm_n;
arm_top_out = arm_pt(0, arm_w / 2);
arm_top_in = arm_pt(0, -arm_w / 2);
// Right half of the outline, from the bottom middle round to the hub's top
// middle; the arms run on beyond their ends so the cut there is open
right = concat(
   [for (x = [0 : 25 : 150]) [x, bar_bottom(x)]], [[170, bar_bottom(170)]],
   arm_outer,
   [arm_top_out, arm_top_out + 20 * arm_a, arm_top_in + 20 * arm_a, arm_top_in],
   arm_inner,
   [for (x = [bar_top[1].x, 120, 90]) [x, bar_top_z(x)]],
   [bar_top[0], hub_top, [0, hub_top.y]]);
outline = concat(right, [for (i = [len(right) - 2 : -1 : 1]) [-right[i].x, right[i].y]]);

hub_z0 = bar_top[0].y;
function hub_hw(z) = lerp(bar_top[0].x, hub_top.x, (z - hub_z0) / (hub_top.y - hub_z0));

y_fwd = yoke_d / 2;
y_aft = -yoke_d / 2;
y_in_aft = y_aft + wall;
y_in_fwd = y_fwd - wall;
x_max = max([for (p = arm_outer) p.x]);
z_arm = arm_top_out.y;

// Head: on the arm end, its front flush with the shells' front
head_y = [y_aft - head_bulge, y_fwd];
head_pad = [head_y[0] + head_chamfer / 2, head.y - head_chamfer / 2];  // 45 degree pad center (y, z)
head_top_y0 = head_y[0] + head_chamfer;      // top pad from here to the front
spigot = [arm_w - 2 * wall - 2 * spigot_clear, yoke_d - 2 * wall - 2 * spigot_clear];
spigot_r = edge_r - wall + 1.5;
// The base's plate: front (flush with the spigot's front), back, width
base_y = [head_y[0] + head_wall + base_clear, spigot.y / 2];
base_w = head.x - 2 * head_wall - 2 * base_clear;
base_r = max(head_r - head_wall, 0.5) + base_clear;
// The screws from below (x, y), in the head's back corners
base_screws = [for (s = [-1, 1]) [s * (base_w / 2 - head_bore / 2 - 0.8), head_y[0] + head_wall + base_boss_d / 2 - 1]];
// What the head's bosses and the base's front boss take in the head's (y,
// z): the boss's slope up the pilot face's wall, the front boss
base_boss_y1 = base_screws[0].y + base_boss_d / 2;
base_boss_poly = let(y0 = head_y[0] + head_wall)
   [[y0, base_pad_h], [base_boss_y1, base_pad_h], [base_boss_y1, base_boss_top], [y0, base_boss_top + base_boss_y1 - y0]];
base_front_poly = [[base_y[1] - base_front_d, 0], [base_y[1], 0], [base_y[1], base_front_z + base_boss_d / 2], [base_y[1] - base_front_d, base_front_z + base_boss_d / 2]];
// The head's side profile (y, z) offset inwards by o (o = head_wall: its
// cavity): front, top pad, 45 degree pad, pilot face
function head_profile(o) = let(c = head_chamfer - o * (2 - sqrt(2)), y0 = head_y[0] + o, y1 = head_y[1] - o, h = head.y - o)
   [[y1, o], [y1, h], [y0 + c, h], [y0, h - c], [y0, o]];

// Hats: depths below the pad's face. The flange's top is a cone (the cap
// prints knob down), its edge at the hole hat_gap under the wall; the
// ring under it touches the buttons, the nub the board
hat_hole = hat_knob.x + 2 * hat_hole_clear;
hat_cone = (hat_flange.x - hat_knob.x) / 2;
hat_d_cone = head_wall + hat_gap - hat_hole_clear;       // the cone's top, at the knob
hat_d_flange = hat_d_cone + hat_cone + hat_flange.y;     // the flange's bottom
hat_d_button = hat_d_flange + hat_ring.y;                // the buttons' tops
hat_d_board = hat_d_button + tact.z + tact.y;            // the board's top
hat_d_back = hat_d_board + board_t + hat_solder;
hat_sw_r = hat_sw * pb;
hat_post_r = hat_post * pb * sqrt(2);
hat_screw = [2, 6];          // M2 x 6 self tapping, through the board into a post
// The cap tilts about the nub's tip until a switch has switched (and a
// little more)
hat_tilt = (tact_travel + 0.1) / hat_sw_r;               // radians
// Switch k (up, down, left, right) at angle a from +x: its legs (holes
// from the middle) kept, [signal, GND, GND], and the one cut off. The
// legs 1.5 holes either side along its 6.5 mm pitch are joined inside;
// its inner signal leg would share a hole with the next switch's inner
// GND leg, so it is cut, the outer one is the contact
hat_dirs = ["up", "down", "left", "right"];
hat_angles = [90, 270, 180, 0];
function hat_rot(a, p) = [round(p.x * cos(a) - p.y * sin(a)), round(p.x * sin(a) + p.y * cos(a))];
function hat_legs(k) = [for (p = [[hat_sw + 1.5, 1], [hat_sw - 1.5, -1], [hat_sw + 1.5, -1]]) hat_rot(hat_angles[k], p)];
function hat_cut_leg(k) = hat_rot(hat_angles[k], [hat_sw - 1.5, 1]);
hat_posts = [for (x = [-1, 1], y = [-1, 1]) [x, y] * hat_post];
// The space a hat takes in the head, two boxes in its frame [half
// width, depth from, to]: the switches, the posts and the cap; the board
// with its solder
hat_sw_half = max(hat_sw_r + tact.x / 2, hat_post * pb + pb_boss_d / 2, hat_flange.x / 2);
hat_boxes = [[hat_sw_half, head_wall, hat_d_board], [hat_board_hw, hat_d_board, hat_d_back]];
// A point of hat t (0 top, 1 pad) [up along it, depth] in the head's (y, z)
// A point on the 45 degree pad [up along it from its middle, depth] in the head's (y, z)
function pad_pt(v, d) = head_pad + v * [1, 1] / sqrt(2) + d * [1, -1] / sqrt(2);
function hat_pt(t, p) = t == 0 ? [hat_top_y + p.x, head.y - p.y] : pad_pt(hat_pad_v + p.x, p.y);
function hat_poly(t, b) = [for (c = [[-1, b[1]], [1, b[1]], [1, b[2]], [-1, b[2]]]) hat_pt(t, [c.x * b[0], c.y])];
// Convex polygons: a point inside (at least m from the edges); how far
// apart two are (negative: overlapping)
function poly_edges(P) = [for (i = [0 : len(P) - 1]) [P[i], P[(i + 1) % len(P)]]];
function poly_dir(P) = let(a = [for (e = poly_edges(P)) cross(e[0], e[1])]) sign(a * [for (x = a) 1]);
function in_poly(P, p, m) = let(s = poly_dir(P)) min([for (e = poly_edges(P)) s * cross(e[1] - e[0], p - e[0]) / norm(e[1] - e[0])]) >= m;
function polys_apart(A, B) = max([for (Q = [A, B], e = poly_edges(Q))
   let(d = e[1] - e[0], n = [-d.y, d.x] / norm(d), a = [for (p = A) p * n], b = [for (p = B) p * n]) max(min(b) - max(a), min(a) - max(b))]);
function square_at(p, r) = [p + [-r, -r], p + [r, -r], p + [r, r], p + [-r, r]];
// The buttons' bodies and nuts in the head's (y, z): [[half width, depth from, to]]
btn_nut_r = btn_nut_af / cos(30) / 2;
btn_boxes = [[btn_d / 2, head_wall, btn_body_len], [btn_nut_r, head_wall, head_wall + btn_nut_t]];
function apd_poly(b) = [for (c = [[-1, b[1]], [1, b[1]], [1, b[2]], [-1, b[2]]]) [apd_pos.y + c.x * b[0], head.y - c.y]];
function ptt_poly(b) = [for (c = [[-1, b[1]], [1, b[1]], [1, b[2]], [-1, b[2]]]) pad_pt(ptt_v + c.x * b[0], c.y)];

// Screw bosses (x, z), right half, mirrored for the left: hub; overlap of
// the front center and back horn pieces; horn pieces (bar, arm root, arm)
horn_bar_x = 128;
boss_dz = (bar_top_z(horn_bar_x) - bar_bottom(horn_bar_x)) / 2 - wall - boss_d / 2 + 0.5;
function bar_boss(x, s) = [x, bar_mid(x) + s * boss_dz];
arm_boss_s = [spigot_h + boss_d / 2 + 3, 58];   // from the arm end
arm_boss_off = arm_w / 2 - wall - boss_d / 2 + 0.5;
bosses_right = concat(
   [[hub_top.x - 7, hub_top.y - 13], [bar_top[0].x - 10, hub_z0 + 15]],
   [for (x = [xs_aft + boss_d, xs_fwd - boss_d], s = [-1, 1]) bar_boss(x, s)],
   [bar_boss(horn_bar_x, -1), bar_boss(horn_bar_x, 1), [166, bar_bottom(166) + wall + boss_d / 2 + 2]],
   [for (s = arm_boss_s) arm_pt(-s, arm_boss_off)]);
bosses = concat(bosses_right, [for (b = bosses_right) [-b.x, b.y]]);
screw_tip = screw_seat - screw_len;

// The Nano's holder (lib/nano.inc.scad) on a pad on the back wall (the
// wall alone is too thin for the keeper's screw), the plug's end just under
// the tube's hole, the Nano under it
nano_pad = max(0, nano_holder_surface - wall);
plug_z1 = z_shaft - cable_hole / 2 - 2;       // the plug's end
nano_z1 = plug_z1 - (nano_holder_plug_box[3] - nano_board.y / 2);   // the board's top end
nano_z0 = nano_z1 - nano_board.y;
nano_y = y_in_aft + nano_pad + nano_under;   // the board's back
nano_y1 = nano_y + nano_t;                   // its component side
usb_y = nano_y1 + nano_usb.y / 2;            // the jack's middle
nano_zc = nano_z0 + nano_board.y / 2;        // its middle
nano_box = [-nano_holder_box[2], nano_zc + nano_holder_box[1], -nano_holder_box[0], nano_zc + nano_holder_box[3]];   // the holder, [x0, z0, x1, z1]
// The Nano's own coordinates (lib/nano.inc.scad) on the pad
module on_nano() {
   translate([0, y_in_aft + nano_pad, nano_zc])
      multmatrix([[-1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
         children();
}
// A pin, [x, z] on the back wall
function yoke_nano_pin(name) = let(p = nano_pin(name)) [-p.x, nano_zc + p.y];

collar_bore = tube_od + tube_clear;
collar_od = tube_od + 2 * collar_wall;
collar_bolts = [for (a = [45 : 90 : 315]) [0, z_shaft] + collar_bolt_r * [cos(a), sin(a)]];
collar_screw_force = t_stop / (tube_od / 2000) / 4;    // each tube screw, N
collar_bear = collar_screw_force / (tube_screw[0] * (tube_screw_seat - collar_bore / 2));   // MPa

center_fwd_size = [2 * xs_fwd, hub_top.y];
horn_aft_size = [x_max - xs_aft, z_arm];

echo(yoke_size = [2 * x_max, yoke_d + head_bulge, arm_pt(head.y, arm_w / 2).y], center_fwd = center_fwd_size,
     horn_aft = horn_aft_size, screws = len(bosses),
     collar_screws = str(collar_screw_force, " N each, ", collar_bear, " MPa on the collar"));

// --- Checks ---
assert(edge_r - wall >= 2 && edge_r <= round, "Edge radius does not fit the shape");
assert(center_fwd_size.x <= bed.x && center_fwd_size.y <= bed.y, "Front center piece does not fit the bed");
assert(horn_aft_size.x <= bed.x && horn_aft_size.y <= bed.y, "Back horn piece does not fit the bed");
assert(head.x <= bed.x && yoke_d + head_bulge <= bed.y, "Head does not fit the bed");
assert(bar_top[0].x + 5 <= xs_aft, "Back center cut runs into the hub");
assert(cut_x >= hub_top.x + 10 && cut_x <= arm_top_in.x - 10 && cut_z >= bar_top[0].y + 20,
       "The center pieces' step does not run between the hub and the arms");
// the arm's inner edge (arm_inner, from its top down) is beyond the cut at cut_z
assert(lerp(arm_inner[1].x, arm_inner[0].x, (cut_z - arm_inner[1].y) / (arm_inner[0].y - arm_inner[1].y)) >= xs_fwd + 10,
       "The arm's inner edge crosses the front cut below cut_z");
assert(xs_fwd - xs_aft >= 2 * boss_d + 10, "Front and back cuts too close for the overlap screws");
assert(xs_fwd + 2 <= horn_bar_x - boss_d, "Horn piece bosses too close to the cut");
assert(boss_dz - boss_d / 2 >= cable_d / 2, "Bar bosses leave no room for the wires");
assert(screw_tip >= y_aft + 2.5, "Shell screws come out of the back");
assert(boss_d >= head_bore + 3, "Boss wall around the screw heads too thin");
// heads: flat bottom over the arm end, buttons inside
assert(head.x - 2 * head_r >= arm_w - 2 * edge_r, "Head narrower than the arm end");
assert(arm_boss_s[0] - boss_d / 2 >= spigot_h + 1, "Head spigot runs into the top arm boss");
assert(arm_boss_off - boss_d / 2 >= cable_d / 2 - arm_w / 2 + wall + 4, "Arm bosses leave no room for the wires");
// buttons: the bezels on the pads' flat parts, the nuts across the head,
// bodies and nuts inside it and clear of each other
assert(apd_pos.y - btn_head.x / 2 >= head_top_y0 + head_r && apd_pos.y + btn_head.x / 2 <= head_y[1] - head_r &&
       abs(apd_pos.x) + btn_head.x / 2 <= head.x / 2 - head_r, "A/P disconnect does not fit the flat top pad");
assert(abs(ptt_v) + btn_head.x / 2 <= head_chamfer * sqrt(2) / 2 - head_r, "PTT does not fit the 45 degree pad");
assert(abs(apd_pos.x) + btn_nut_r <= head.x / 2 - head_wall && btn_nut_r <= head.x / 2 - head_wall, "Button nuts too wide for the head");
for (b = btn_boxes, p = concat(apd_poly(b), ptt_poly(b)))
   assert(in_poly(head_profile(head_wall), p, -0.01), "A button runs out of the head");
for (a = btn_boxes, b = btn_boxes)
   assert(polys_apart(apd_poly(a), ptt_poly(b)) >= 1, "The PTT runs into the A/P disconnect");
// thumb rest: its back on the side's flat part (inside the rounded edges)
for (v = [-1, 1], w = [-1, 1]) let(p = thumb_side(v * thumb.y / 2, w * thumb.z / 2))
   assert(p.y >= head_r && p.x >= head_y[0] + head_r && p.x <= head_y[1] - head_r &&
          (p.y - (head.y - head_chamfer) - (p.x - head_y[0])) / sqrt(2) <= -head_r,
          "Thumb rest runs off the head's flat side");
assert(thumb_round + 2 <= thumb.x && thumb_t + thumb_round + 3 <= thumb.z, "Thumb rest round does not fit");
assert(thumb_depth(thumb_screw.y - head_bore / 2) >= thumb_seat + 0.5, "Thumb rest screw heads do not seat");
// hats: each switch has a leg of each pair (joined inside), no hole is used
// twice, the bodies, posts and the cap's ring apart
for (i = [0, 1]) assert(!(hats[i] && (ptt[i] || apd[i])), "A hat is in a head with a button");
hat_holes = [for (k = [0 : 3]) each hat_legs(k)];
for (i = [0 : len(hat_holes) - 1], j = [0 : len(hat_holes) - 1])
   assert(i == j || hat_holes[i] != hat_holes[j], "Hat switches share a hole");
for (k = [0 : 3]) assert(len([for (h = hat_holes) if (h == hat_cut_leg(k)) 1]) == 1, "A hat switch's cut leg is not where the next one's leg goes");
assert(abs(hat_sw - 1.5 - round(hat_sw - 1.5)) < 0.01, "Hat switch legs are off the grid");
assert(hat_sw_r - tact.x / 2 >= tact.x / 2 + 0.2, "Hat switches run into each other");
for (h = concat(hat_holes, [for (k = [0 : 3]) hat_cut_leg(k)]), p = hat_posts)
   assert(norm(h - p) > 1, "A hat board screw is on or beside a leg");
assert(hat_post * pb - pb_boss_d / 2 >= tact.x / 2 + 0.3, "Hat board posts run into the switches");
assert(hat_post_r - pb_boss_d / 2 >= hat_flange.x / 2 + 0.3, "The hat cap's flange runs into the posts");
assert(hat_sw_r + hat_ring.x / 2 <= hat_flange.x / 2, "The hat cap's ring is wider than its flange");
assert((hat_sw + 1.5) * pb + 1.5 <= hat_board_hw && hat_board_hw - hat_post * pb >= pb_drill / 2 + 1.5, "Hat board too small for its legs and screws");
assert(hat_flange.x >= hat_hole + 3, "The hat cap's flange does not hold it in");
assert(hat_screw[1] - board_t >= 3.5 && hat_screw[1] - board_t + 0.5 <= hat_d_board - head_wall, "Hat board screws do not fit the posts");
// the cap tilts far enough: its flange does not reach the wall, the knob the hole's edge
assert(hat_flange.x / 2 * hat_tilt <= hat_gap && hat_d_board * hat_tilt <= hat_hole_clear, "The hat cap can not tilt far enough");
// on the pads' flat parts, inside the head, clear of each other and of the thumb rest's pads
if (hats[0] || hats[1]) {
   assert(hat_top_y - hat_hole / 2 >= head_top_y0 + head_r && hat_top_y + hat_hole / 2 <= head_y[1] - head_r, "Top hat does not fit the top pad");
   assert(abs(hat_pad_v) + hat_hole / 2 <= head_chamfer * sqrt(2) / 2 - head_r, "Pad hat does not fit the 45 degree pad");
   assert(hat_board_hw <= head.x / 2 - head_wall - max(head_r - head_wall, 0.5), "Hat boards too wide for the head");
   for (t = [0, 1], b = hat_boxes, p = hat_poly(t, b))
      assert(in_poly(head_profile(head_wall), p, -0.01), str(t == 0 ? "Top" : "Pad", " hat runs out of the head"));
   for (a = hat_boxes, b = hat_boxes)
      assert(polys_apart(hat_poly(0, a), hat_poly(1, b)) >= 1, "The hats run into each other");
   for (t = [0, 1], b = hat_boxes, p = thumb_screws())
      assert(polys_apart(hat_poly(t, b), square_at(p, thumb_pad.x / 2)) >= 0.5, "A hat runs into the thumb rest's screw pads");
}
echo(hats_apart = min([for (a = hat_boxes, b = hat_boxes) polys_apart(hat_poly(0, a), hat_poly(1, b))]),
     hat_depth = hat_d_back);
for (b = btn_boxes, p = thumb_screws())
   assert(-head.x / 2 + head_wall + thumb_pad.y <= -btn_nut_r - 1 ||
          polys_apart(ptt_poly(b), square_at(p, thumb_pad.x / 2)) >= 0.5, "Thumb rest screw pads run into the PTT");
for (p = thumb_screws())
   assert(p.y - thumb_pad.x / 2 >= head_wall + 1, "Thumb rest screw pads run into the head's bottom");
// head base: the screws from below off the arm, their heads sunk in the
// plate, their ends in the head's bosses; the front screw on the front
// face's flat part; the bosses clear of the hats, the buttons and the
// thumb rest's pads
assert(base_y[1] <= head_y[1] - head_wall - 0.1, "Head base runs into the head's front wall");
assert(base_screws[0].y + head_bore / 2 <= y_aft - 1, "Head base screws from below are under the arm");
assert(abs(base_screws[0].x) + head_bore / 2 + 0.5 <= base_w / 2, "Head base screw heads run out of the plate");
assert(base_pad_h - base_seat >= 3 && base_seat >= 1.5, "Head base screw heads do not seat");
assert(base_pad_h - base_seat + base_screw_len <= base_boss_top - 0.3 &&
       base_pad_h - base_seat + base_screw_len >= base_pad_h + 4, "Head base screws do not fit the head's bosses");
assert(base_front_z - head_bore / 2 >= head_r && base_front_z - base_boss_d / 2 >= head_wall, "Head base front screw off the head's flat front");
assert(base_screw_len - head_wall - 0.3 <= base_front_d - 1, "Head base front screw comes out of its boss");
assert(base_y[1] - base_front_d >= -spigot.y / 2 + spigot_wall + 10, "Head base front boss closes the spigot");
for (q = [base_boss_poly, base_front_poly]) {
   for (t = [0, 1], b = hat_boxes) if (hats[0] || hats[1])
      assert(polys_apart(hat_poly(t, b), q) >= 0.5, "A head base boss runs into a hat");
   for (b = btn_boxes)
      assert(polys_apart(apd_poly(b), q) >= 0.5 && polys_apart(ptt_poly(b), q) >= 0.5, "A head base boss runs into a button");
   for (p = thumb_screws())
      assert(polys_apart(square_at(p, thumb_pad.x / 2), q) >= 0.5, "A head base boss runs into the thumb rest's screw pads");
}
// hub: collar, cable, Nano
assert(z_shaft + collar_flange.x / 2 <= hub_top.y - round - 2 &&
       collar_flange.x / 2 + wall <= hub_hw(z_shaft + collar_flange.x / 2), "Collar flange does not fit the hub");
assert(collar_bolt_r - m4_head.x / 2 >= (collar_od + collar_fillet) / 2 + 1 && collar_bolt_r + m4_head.x / 2 <= collar_flange.x / 2,
       "Collar bolts do not fit the flange");
assert(min([for (b = bosses, c = collar_bolts) norm(b - c)]) >= boss_d / 2 + m4_nut.x, "Collar nuts run into the bosses");
assert(cable_hole < tube_od - 1, "The tube does not stand on the hub front");
assert(tube_screw_short > 0 && tube_screw_short <= tube_wall - 1.2, "Tube screws: too little thread in the tube's wall, or in the bore");
assert(collar_bear <= print_allow, "The tube screws press the collar too hard");
assert(tube_screw_seat >= collar_bore / 2 + 3 && tube_screw_seat <= collar_od / 2 - 1, "Tube screws' heads do not seat in the collar");
assert(nano_box[0] >= -(hub_hw(hub_z0) - wall - edge_r) && nano_box[1] >= bar_bottom(nano_box[2]) + wall + edge_r,
       "Nano does not fit the hub and the bar");
assert(usb_y + usb_plug.y / 2 <= y_in_fwd - 2, "USB plug runs into the front wall");
assert(y_in_aft + nano_pad + nano_holder_h <= y_in_fwd - 2, "The Nano's holder runs into the front wall");
assert(usb_plug.x <= nano_holder_plug.x && usb_plug.z <= nano_holder_plug.z, "The USB plug is bigger than the Nano holder's plug zone");
for (b = bosses)
   assert(norm([max(0, min(nano_box[0], -usb_plug.x / 2) - b.x, b.x - max(nano_box[2], usb_plug.x / 2)), max(0, nano_box[1] - b.y, b.y - plug_z1)])
          >= boss_d / 2 + 0.5, "Nano, its holder or the plug runs into a boss");

// --- Shape ---

// Beyond the arm ends
module arm_cut_2d() {
   for (m = [0, 1])
      mirror([m, 0])
         translate(arm_end)
            rotate(arm_tilt)
               translate([-arm_w, 0]) square([2 * arm_w, 100]);
}

// The outline with its corners rounded, offset inwards by o; open beyond
// the arm ends unless closed
module outline_2d(o = 0, closed = true) {
   difference() {
      offset(delta = -o)
         offset(r = round) offset(delta = -round)
            offset(r = -fillet) offset(delta = fillet)
               polygon(outline);
      if (closed)
         arm_cut_2d();
   }
}

// The right (s=1) or left arm's end: z along the arm, x outboard
module arm_frame(s) {
   mirror([s > 0 ? 0 : 1, 0, 0])
      translate([arm_end.x, 0, arm_end.y])
         rotate([0, -arm_tilt, 0])
            children();
}

// Along y from y0 to y1
module y_extrude(y0, y1) {
   translate([0, y1, 0])
      rotate([90, 0, 0])
         linear_extrude(y1 - y0)
            children();
}

// The shell's outer shape (o=0) or its cavity (o=wall): the outline
// extruded over the depth, its face edges rounded in steps
module body(o = 0) {
   re = edge_r - o;
   core = yoke_d / 2 - edge_r;
   y_extrude(-core, core)
      outline_2d(o, o == 0);
   for (s = [-1, 1], i = [1 : edge_steps]) {
      t = re * (i - 0.5) / edge_steps;
      ya = core + re * (i - 1) / edge_steps;
      yb = core + re * i / edge_steps;
      y_extrude(s > 0 ? ya - 0.01 : -yb, s > 0 ? yb : -ya + 0.01)
         outline_2d(o + re - sqrt(re * re - t * t), o == 0);
   }
}

// Along y at (x, z)
module y_cyl(p, d, y0, y1) {
   translate([p.x, y0, p.y])
      rotate([-90, 0, 0])
         cylinder(d = d, h = y1 - y0);
}

// The Nano's holder on its pad on the back wall (lib/nano.inc.scad); it
// drops in from the front, the keeper clamps its bottom end
module nano_pocket() {
   if (nano_pad > 0)
      translate([nano_box[0], y_in_aft - 0.01, nano_box[1]]) cube([nano_box[2] - nano_box[0], nano_pad + 0.02, nano_box[3] - nano_box[1]]);
   on_nano()
      nano_holder();
}

// Solid additions inside the shell
module inner_parts() {
   intersection() {
      body(0);
      union() {
         for (b = bosses)
            y_cyl(b, boss_d, y_aft, y_fwd);
         // hub front, thicker under the collar bolts
         y_cyl([0, z_shaft], collar_flange.x, y_in_fwd - collar_pad, y_in_fwd + 0.01);
      }
   }
   nano_pocket();
}

module holes() {
   for (b = bosses) {
      y_cyl(b, pilot_d, screw_tip - 1, 0.01);
      y_cyl(b, clear_d, 0, screw_seat + 0.01);
      y_cyl(b, head_bore, screw_seat, y_fwd + 1);
   }
   y_cyl([0, z_shaft], cable_hole, 0, y_fwd + 1);
   on_nano() nano_holder_holes();
   for (b = collar_bolts)
      y_cyl(b, m4_clear, 0, y_fwd + 1);
   // head screws, through the front arm wall
   for (s = [-1, 1])
      arm_frame(s)
         y_cyl([0, -head_screw_z], clear_d, 0, y_fwd + 1);
}

// Version on the front of the bar, readable from the front
module gitrev(x) {
   translate([x, y_fwd + 0.01, bar_mid(x)])
      multmatrix([[-1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0]])
         translate([0, 0, -gitrev_depth])
            linear_extrude(gitrev_depth + 1)
               text("{{gitrev}}", size = 4, halign = "center", valign = "center");
}

// The whole shell with everything that is cut and added
module yoke() {
   difference() {
      union() {
         difference() {
            body(0);
            body(wall);
         }
         inner_parts();
      }
      holes();
      for (x = [-(xs_aft + xs_fwd) / 2, (xs_aft + xs_fwd) / 2, -144, 144])
         gitrev(x);
   }
}

// Lip around the back pieces' rim, standing into the front pieces (not
// at the arm ends, where the head spigots go in)
module lip() {
   difference() {
      union() {
         y_extrude(-1, 0.01)
            difference() {
               outline_2d(wall - 0.01, false);
               outline_2d(wall + lip_w, false);
            }
         y_extrude(0, lip_h)
            difference() {
               outline_2d(wall + lip_clear, false);
               outline_2d(wall + lip_w, false);
            }
      }
      for (b = bosses)
         y_cyl(b, boss_d + 2 * lip_clear + 1, -2, lip_h + 1);
      for (s = [-1, 1])
         arm_frame(s)
            translate([-arm_w, -5, -spigot_h - 1]) cube([2 * arm_w, 10, 100]);
   }
}

// --- Pieces ---

// A center piece cut at xs (x, z): |x| <= xs, above cut_z |x| <= cut_x
module center_2d(xs) {
   translate([-xs, -50]) square([2 * xs, cut_z + 50]);
   translate([-min(xs, cut_x), -50]) square([2 * min(xs, cut_x), 450]);
}

// The center piece (s=0) or the horn piece on side s of a half cut at xs,
// shrunk by o
module piece_region(xs, s, o = 0) {
   y_extrude(-50, 50)
      offset(delta = -o)
         if (s == 0) center_2d(xs);
         else difference() {
            translate([s > 0 ? 0 : -400, -50]) square([400, 450]);
            center_2d(xs);
         }
}

// side 1: front (y >= 0), -1: back (y <= 0); the center piece (s=0) or
// the horn piece on side s of the half cut at xs
module piece(xs, s, side) render() {
   intersection() {
      yoke();
      piece_region(xs, s);
      translate([-400, side > 0 ? 0 : -50, -50]) cube([800, 50, 450]);
   }
   if (side < 0)
      intersection() {
         difference() {
            lip();
            holes();
         }
         piece_region(xs, s, 0.01);
      }
}

module center_fwd() piece(xs_fwd, 0, 1);
module center_aft() piece(xs_aft, 0, -1);
module horn_fwd(s) piece(xs_fwd, s, 1);
module horn_aft(s) piece(xs_aft, s, -1);

module rrect(size, r) {
   offset(r = r) square(size - 2 * [r, r], center = true);
}

// Along x from x0 to x1, a 2D shape in (y, z)
module x_extrude(x0, x1) {
   translate([x0, 0, 0])
      rotate([90, 0, 90])
         linear_extrude(x1 - x0)
            children();
}

// Head side profile (y, z), offset inwards by o: front, top pad, 45 degree pad, pilot face
module head_profile_2d(o) polygon(head_profile(o));

// The head block offset inwards by o, its edges rounded (in steps across x)
module head_block(o) {
   r = max(head_r - o, 0.5);
   hull()
      for (t = [0, 30, 60, 90]) {
         w = head.x / 2 - o - r + r * sin(t);
         x_extrude(-w, w)
            offset(delta = -r * (1 - cos(t)))
               offset(r = r) offset(delta = -r)
                  head_profile_2d(o);
      }
}

// Thumb rest for the head's inner side (-x) in the head's frame. Local
// frame: u out of the side, v along the tilted line, w square to it in
// the side (up the back, from its middle)
function thumb_side(v, w) = thumb_pos + v * [cos(thumb_angle), sin(thumb_angle)]
                                      + w * [-sin(thumb_angle), cos(thumb_angle)];
function thumb_shelf() = thumb.z - thumb_round;      // shelf top, w from the back's bottom
// its depth (u) at w from the back's bottom, below the shelf
function thumb_depth(w) = thumb.x * w / (thumb_shelf() - thumb_t);
function thumb_screws() = [for (v = [-1, 1]) thumb_side(v * thumb_screw.x, thumb_screw.y - thumb.z / 2)];
module thumb_profile_2d() {   // (u, w), w from the back's bottom
   s = thumb_shelf();
   rt = thumb_t / 2;
   hull() {
      polygon([[0, 0], [0, s], [thumb.x - rt, s], [thumb.x - rt, s - thumb_t]]);
      translate([thumb.x - rt, s - rt]) circle(r = rt);
   }
   difference() {
      translate([0, s - 0.01]) square([thumb_round, thumb_round + 0.01]);
      translate([thumb_round, s + thumb_round]) circle(r = thumb_round, $fn = 96);
   }
}
module thumb_frame() {
   translate([-head.x / 2, thumb_pos.x, thumb_pos.y])
      mirror([1, 0, 0])
         rotate([thumb_angle, 0, 0])
            children();
}
module thumb_rest() render() {
   thumb_frame()
      difference() {
         intersection() {
            rotate([90, 0, 0])
               translate([0, -thumb.z / 2, 0])
                  linear_extrude(thumb.y, center = true)
                     thumb_profile_2d();
            translate([0, 0, -thumb.z])
               linear_extrude(2 * thumb.z)
                  offset(r = thumb_r) offset(delta = -thumb_r)
                     translate([-thumb_r, -thumb.y / 2]) square([thumb.x + thumb_r, thumb.y]);
         }
         for (v = [-1, 1])
            translate([0, v * thumb_screw.x, thumb_screw.y - thumb.z / 2])
               rotate([0, 90, 0]) {
                  translate([0, 0, -1]) cylinder(d = clear_d, h = thumb.x + 2);
                  translate([0, 0, thumb_seat]) cylinder(d = head_bore, h = thumb.x);
               }
      }
}

module thumb_in_place(s) arm_frame(s) thumb_rest();

// On the 45 degree pad: z out of it, y up along it
module pad_frame() {
   translate([0, head_pad.x, head_pad.y])
      rotate([45, 0, 0])
         children();
}

// The buttons, z out of their pads
module apd_frame() translate([apd_pos.x, apd_pos.y, head.y]) children();
module ptt_frame() pad_frame() translate([0, ptt_v, 0]) children();

// Hat t (0 on the top pad, 1 on the 45 degree pad): z out of the pad,
// y up (forward on the top pad, up along the 45 degree one), x outboard
module hat_frame(t) {
   if (t == 0) translate([0, hat_top_y, head.y]) children();
   else pad_frame() translate([0, hat_pad_v, 0]) children();
}

// The cap, in the hat's frame: the knob out of the pad, the flange under
// the wall (its top a cone), the ring over the switches, the nub on the board
module hat_cap() render() {
   difference() {
      union() {
         translate([0, 0, -hat_d_cone]) cylinder(d = hat_knob.x, h = hat_d_cone + hat_knob.y - 0.6);
         translate([0, 0, hat_knob.y - 0.6]) cylinder(d1 = hat_knob.x, d2 = hat_knob.x - 1.2, h = 0.6);
         translate([0, 0, -hat_d_cone - hat_cone]) cylinder(d1 = hat_flange.x, d2 = hat_knob.x, h = hat_cone + 0.01);
         translate([0, 0, -hat_d_flange]) cylinder(d = hat_flange.x, h = hat_flange.y + 0.01);
         translate([0, 0, -hat_d_button])
            difference() {
               cylinder(r = hat_sw_r + hat_ring.x / 2, h = hat_ring.y + 0.01);
               translate([0, 0, -1]) cylinder(r = hat_sw_r - hat_ring.x / 2, h = hat_ring.y + 2);
            }
         translate([0, 0, -hat_d_board + 0.5]) cylinder(d = hat_nub, h = hat_d_board - hat_d_flange - 0.49);
         translate([0, 0, -hat_d_board]) cylinder(d1 = hat_nub - 1, d2 = hat_nub, h = 0.51);
      }
      // a cross on the knob, to feel the directions
      for (a = [0, 90])
         rotate(a) translate([-hat_knob.x / 2, -0.6, hat_knob.y - 0.6]) cube([hat_knob.x, 1.2, 1]);
   }
}

// The head's boss for a base screw from below at p: into the side and
// the pilot face's walls, its top sloping up the latter at 45 degrees (the
// head prints upside down)
module base_boss(p) {
   y0 = head_y[0] + head_wall - 0.5;
   x1 = sign(p.x) * (head.x / 2 - head_wall + 0.5);
   hull() {
      translate([p.x, p.y, base_pad_h]) cylinder(d = base_boss_d, h = base_boss_top - base_pad_h);
      translate([min(p.x, x1), y0, base_pad_h]) cube([abs(x1 - p.x), base_boss_y1 - y0, base_boss_top - base_pad_h]);
      translate([min(p.x - sign(p.x) * base_boss_d / 2, x1), y0, base_pad_h])
         cube([abs(x1 - p.x) + base_boss_d / 2, 0.5, base_boss_top - base_pad_h + base_boss_y1 - y0 - 0.5]);
   }
}

// Head on the right arm (s=1) or the left one (s=-1), in place: its
// bottom on the arm end, open underneath (its base closes it)
module head(s) render() {
   i = s > 0 ? 1 : 0;
   arm_frame(s)
         difference() {
            union() {
               difference() {
                  head_block(0);
                  head_block(head_wall);
                  translate([0, 0, -head_wall - 3]) head_block(head_wall);
               }
               for (p = base_screws) base_boss(p);
               // pads for the thumb rest screws, inside the inner side
               for (p = thumb_screws())
                  translate([-head.x / 2 + 0.5, p.x, p.y])
                     rotate([0, 90, 0])
                        cylinder(d = thumb_pad.x, h = head_wall - 0.5 + thumb_pad.y);
               // posts under the pads for the hat boards
               if (hats[i])
                  for (t = [0, 1], p = hat_posts)
                     hat_frame(t)
                        translate([p.x * pb, p.y * pb, -hat_d_board])
                           cylinder(d = pb_boss_d, h = hat_d_board - head_wall + 0.5, $fn = 24);
            }
            // the base's screws: from below into the bosses, from the front
            for (p = base_screws)
               translate([p.x, p.y, base_pad_h - 1]) cylinder(d = pilot_d, h = base_boss_top - 0.3 - base_pad_h + 1);
            y_cyl([0, base_front_z], clear_d, head_y[1] - head_wall - 1, head_y[1] + 1);
            // pilot holes for the thumb rest's screws
            for (p = thumb_screws())
               translate([-head.x / 2 - 1, p.x, p.y])
                  rotate([0, 90, 0])
                     cylinder(d = pilot_d, h = head_wall + thumb_pad.y);
            if (apd[i])
               apd_frame() translate([0, 0, -head_wall - 1]) cylinder(d = btn_hole, h = head_wall + 2);
            if (ptt[i])
               ptt_frame() translate([0, 0, -head_wall - 1]) cylinder(d = btn_hole, h = head_wall + 2);
            if (hats[i])
               for (t = [0, 1])
                  hat_frame(t) {
                     translate([0, 0, -head_wall - 1]) cylinder(d = hat_hole, h = head_wall + 2);
                     for (p = hat_posts)
                        translate([p.x * pb, p.y * pb, -hat_d_board - 0.01])
                           cylinder(d = pb_pilot, h = hat_screw[1] - board_t + 0.5, $fn = 24);
                  }
            // version inside the front wall
            translate([0, head_y[1] - head_wall + 0.01, head.y - 14])
               rotate([90, 0, 0])
                  linear_extrude(gitrev_depth + 0.01)
                     text("{{gitrev}}", size = 3, halign = "center", valign = "center");
         }
}

// The head's base, in the head's frame: a plate in the head's bottom
// opening with pads and a front boss for its screws, the spigot under it
// into the arm, with a pad for the screw from the front
module head_base_local() {
   plate = [base_w, base_y[1] - base_y[0]];
   module plate_2d() translate([0, (base_y[0] + base_y[1]) / 2]) rrect(plate, base_r);
   inner = spigot - 2 * [spigot_wall, spigot_wall];
   difference() {
      union() {
         difference() {
            union() {
               linear_extrude(head_wall) plate_2d();
               intersection() {
                  linear_extrude(base_pad_h) plate_2d();
                  for (p = base_screws) translate(p) cylinder(d = base_boss_d, h = base_pad_h);
               }
               translate([0, 0, -spigot_h]) linear_extrude(spigot_h + head_wall) rrect(spigot, spigot_r);
            }
            translate([0, 0, -spigot_h - 1])
               linear_extrude(spigot_h + head_wall + 2)
                  rrect(inner, spigot_r - spigot_wall);
         }
         intersection() {
            translate([0, 0, -spigot_h]) linear_extrude(spigot_h) rrect(spigot, spigot_r);
            y_cyl([0, -head_screw_z], 8, spigot.y / 2 - spigot_wall - head_screw_pad, spigot.y / 2);
         }
         hull() {
            y_cyl([0, base_front_z], base_boss_d, base_y[1] - base_front_d, base_y[1]);
            translate([-base_boss_d / 2, base_y[1] - base_front_d, 0]) cube([base_boss_d, base_front_d, base_front_z]);
         }
      }
      y_cyl([0, -head_screw_z], pilot_d, 0, spigot.y);
      y_cyl([0, base_front_z], pilot_d, base_y[1] - base_front_d + 1, base_y[1] + 1);
      for (p = base_screws) {
         translate([p.x, p.y, -1]) cylinder(d = clear_d, h = base_pad_h + 2);
         translate([p.x, p.y, -1]) cylinder(d = head_bore, h = base_pad_h - base_seat + 1);
      }
   }
}

module head_base(s) render() arm_frame(s) head_base_local();

// Collar on the hub front: the flange at y_fwd, the socket forward
module collar() render() {
   translate([0, y_fwd, z_shaft])
      rotate([-90, 0, 0])
         difference() {
            union() {
               cylinder(d = collar_flange.x, h = collar_flange.y, $fn = 96);
               cylinder(d = collar_od, h = collar_len, $fn = 96);
               translate([0, 0, collar_flange.y - 0.01])
                  cylinder(d1 = collar_od + collar_fillet, d2 = collar_od, h = 6, $fn = 96);
            }
            translate([0, 0, -1])
               cylinder(d = collar_bore, h = collar_len + 2, $fn = 96);
            for (a = [45 : 90 : 315])
               rotate([0, 0, a])
                  translate([collar_bolt_r, 0, -1])
                     cylinder(d = m4_clear, h = collar_flange.y + 10);
            // the tube's screws: from either side, heads sunk (the hole
            // guides the 4.2 mm drill through both walls)
            for (i = [0, 1], m = [0, 1])
               translate([0, 0, cross_bolt_y[i]])
                  rotate([0, 0, i * 90 + m * 180])
                     rotate([0, 90, 0]) {
                        cylinder(d = m5_clear, h = collar_od);
                        translate([0, 0, tube_screw_seat])
                           cylinder(d = m5_head.x + 0.5, h = collar_od);
                     }
            translate([0, collar_flange.x / 2 - 4, -0.01])
               mirror([1, 0, 0])
                  linear_extrude(gitrev_depth + 0.01)
                     text("{{gitrev}}", size = 3, halign = "center", valign = "center");
         }
}

// --- Print placement: outer faces down ---
module print_fwd() translate([0, 0, y_fwd]) rotate([-90, 0, 0]) children();
module print_aft() translate([0, 0, -y_aft]) rotate([90, 0, 0]) children();
// Thumb rest on the flange's back: the head's side on the bed
module print_thumb() translate([0, 0, -head.x / 2]) rotate([0, 90, 0]) children();

// Hat cap, the knob's top on the bed
// Head base on its front face (plate, spigot and boss flush there)
module print_base() translate([0, 0, base_y[1]]) rotate([-90, 0, 0]) children();

module print_hat_cap() translate([0, 0, hat_knob.y]) rotate([180, 0, 0]) children();

module print_head(s) translate([0, 0, head.y]) rotate([180, 0, 0]) rotate([0, arm_tilt, 0])
   translate([-arm_end.x, 0, -arm_end.y]) mirror([s > 0 ? 0 : 1, 0, 0]) children();

// --- Views (rendered to PNG by "make views") ---

c_shell = "#2b2d31";
c_shell2 = "#3a3d42";
c_steel = "#b9c0c8";
c_pcb = "#1d4fa0";
c_body = "#1d1f22";
c_cable = "#3d7bd9";
c_red = "#e8433a";
c_cap = "#141516";           // the PTT's black cap
c_perf = "#d9c79a";
c_button = "#3a3a3a";

module tube_part() {
   color(c_steel)
      y_cyl([0, z_shaft], tube_od, y_fwd, y_fwd + tube_view_len);
}

// Buttons and hats in the heads
module controls_part(sides = [-1, 1]) {
   for (s = sides) {
      apd_part(s);
      ptt_part(s);
      hats_part(s);
   }
}

// The hats in head s, if it has them: cap, board, switches, screws
module hats_part(s) {
   i = s > 0 ? 1 : 0;
   if (hats[i])
      arm_frame(s)
         for (t = [0, 1])
            hat_frame(t) {
               color(c_shell2) hat_cap();
               translate([0, 0, -hat_d_board - board_t]) {
                  color(c_perf)
                     difference() {
                        translate([-hat_board_hw, -hat_board_hw, 0]) cube([2 * hat_board_hw, 2 * hat_board_hw, board_t]);
                        for (x = [-4 : 4], y = [-4 : 4]) translate([x * pb, y * pb, -1]) cylinder(d = 1, h = board_t + 2, $fn = 8);
                     }
                  color(c_steel) for (p = hat_posts) translate([p.x * pb, p.y * pb, -1.4]) cylinder(d = 3.8, h = 1.4, $fn = 24);
               }
               for (k = [0 : 3])
                  rotate(hat_angles[k])
                     translate([hat_sw_r, 0, -hat_d_board]) {
                        color(c_body) translate([-tact.x / 2, -tact.x / 2, 0]) cube([tact.x, tact.x, tact.y]);
                        color(c_button) cylinder(d = 3.5, h = tact.y + tact.z, $fn = 24);
                     }
            }
}

// A push button, its cap in colour c, z out of its pad
module button_part(c) {
   color(c_steel) cylinder(d = btn_head.x, h = btn_head.y - 1.5);
   color(c) cylinder(d = btn_d - 4, h = btn_head.y + 2);
   color(c_body) translate([0, 0, -btn_body_len]) cylinder(d = btn_d, h = btn_body_len);
   color(c_steel)
      translate([0, 0, -head_wall - btn_nut_t])
         cylinder(d = btn_nut_af / cos(30), h = btn_nut_t, $fn = 6);
}

// The A/P disconnect (red) in head s, if it has one
module apd_part(s) {
   if (apd[s > 0 ? 1 : 0]) arm_frame(s) apd_frame() button_part(c_red);
}

// The PTT (black) in head s, if it has one
module ptt_part(s) {
   if (ptt[s > 0 ? 1 : 0]) arm_frame(s) ptt_frame() button_part(c_cap);
}

// The Nano: component side forward, its jack up
module yoke_nano_part() {
   on_nano() {
      nano_part(c_pcb);
      color(c_shell) nano_holder_keeper();
   }
}

module wire(path, d = 1.4) {
   for (i = [0 : len(path) - 2])
      hull() {
         translate(path[i]) sphere(d = d, $fn = 8);
         translate(path[i + 1]) sphere(d = d, $fn = 8);
      }
}

// The USB cable out of the tube, plugged into the Nano; a wire from each
// button down the arm and along the bar to its pin
module wiring_part() {
   usb_cable_part();
   button_wires_part();
}

// The USB cable out of the tube, plugged into the Nano
module usb_cable_part() {
   z_plug0 = nano_zc + nano_holder_plug_box[1];             // the plug, from the jack
   color(c_cable) {
      wire([[0, y_fwd + 40, z_shaft], [0, y_in_fwd - 2, z_shaft], [0, usb_y + 8, z_shaft - 2],
            [0, usb_y + 1, plug_z1 + 3], [0, usb_y, plug_z1]], cable_d);
      translate([-usb_plug.x / 2, usb_y - usb_plug.y / 2, z_plug0]) cube([usb_plug.x, usb_plug.y, plug_z1 - z_plug0]);
   }
}

// A point of the right head's frame (x, y, z) in place on side s
function head_pt(s, p) = let(c = cos(arm_tilt), n = sin(arm_tilt))
   [s * (arm_end.x + p.x * c - p.z * n), p.y, arm_end.y + p.x * n + p.z * c];

// A wire from each button down the arm and along the bar to its pin
module button_wires_part() {
   // down the inner side of the arm: left D2 PTT, D3 A/P disconnect; right the
   // hats, from the middle of each board's back
   function arm_path(s, off) = [for (q = [arm_pt(10, off), arm_pt(-10, off), arm_pt(-50, off - 2),
                                         arm_pt(-85, off), arm_pt(-108, off + 8), [150, 30 + off / 3]])
                                [s * q.x, q.y]];
   colours = [c_red, "#f2c23a", "#3dbf5a", "#3d7bd9"];
   runs = concat([for (k = [0 : len(input_pins) - 1]) [-1, input_pins[k], colours[k], undef]],
                 [for (t = [0, 1], k = [0 : 3]) if (hats[1]) [1, hat_pins[t][k], colours[k], t]]);
   for (j = [0 : len(runs) - 1]) {
      r = runs[j];
      s = r[0];
      p = yoke_nano_pin(r[1]);
      dy = (s < 0 ? -6 + j * 1.6 : -9 + (j - len(input_pins)) * 1.6);
      start = r[3] == undef ? [] : [head_pt(s, hat_back(r[3]) + [0, dy * 0.1, 0])];
      color(r[2])
         wire(concat(start, [for (q = arm_path(s, -6)) [q.x, dy, q.y]],
                     [[s * 130, dy, bar_mid(130) + 2], [s * 48, dy, bar_mid(60) + 2],
                      [p.x - 6, dy, p.y], [p.x, nano_y1 + 1.5, p.y]]));
   }
   // the GND wires: chained over the left buttons, and from the hat boards
   gnd = yoke_nano_pin("GND");
   for (s = [-1, 1]) if (s < 0 || hats[1]) {
      dy = s < 0 ? -3 : 4;
      start = s < 0 ? [] : [head_pt(s, hat_back(1)), head_pt(s, hat_back(0))];
      color("#222222")
         wire(concat(start, [for (q = arm_path(s, -9)) [q.x, dy, q.y]],
                     [[s * 130, dy, bar_mid(130) - 2], [s * 48, dy, bar_mid(60) - 2],
                      [gnd.x - 6, dy, gnd.y], [gnd.x, nano_y1 + 1.5, gnd.y]]));
   }
}
// The middle of hat t's board's back, in the head's frame
function hat_back(t) = let(p = hat_pt(t, [0, hat_d_back])) [0, p.x, p.y];

module collar_bolts_part() {
   color(c_steel) {
      for (b = collar_bolts) {
         y_cyl(b, m4_head.x, y_fwd + collar_flange.y, y_fwd + collar_flange.y + m4_head.y);
         translate([b.x, y_in_fwd - collar_pad - m4_nut.y, b.y])
            rotate([-90, 0, 0]) cylinder(d = m4_nut.x / cos(30), h = m4_nut.y, $fn = 6);
      }
      for (i = [0, 1], m = [0, 1])
         translate([0, y_fwd + cross_bolt_y[i], z_shaft])
            rotate([0, i * 90 + m * 180, 0])
               rotate([0, 90, 0]) {
                  translate([0, 0, tube_screw_tip]) cylinder(d = tube_screw[0], h = tube_screw[1]);
                  translate([0, 0, tube_screw_seat]) cylinder(d = m5_head.x, h = m5_head.y);
               }
   }
}

module fwd_parts() {
   color(c_shell) center_fwd();
   color(c_shell2) for (s = [-1, 1]) horn_fwd(s);
}

module aft_parts() {
   color(c_shell2) center_aft();
   color(c_shell) for (s = [-1, 1]) horn_aft(s);
}

module heads_part() {
   color(c_shell) for (s = [-1, 1]) head(s);
   color(c_shell2) for (s = [-1, 1]) head_base(s);
   color(c_shell2) for (s = [-1, 1]) thumb_in_place(s);
   controls_part();
}

module assembled_view() {
   fwd_parts();
   aft_parts();
   heads_part();
   color(c_shell) collar();
   collar_bolts_part();
   tube_part();
}

// The frame's cockpit view (frame/frame.scad) takes the wheel from here,
// the tube's axis at the origin
module cockpit_yoke() {
   translate([0, 0, -z_shaft]) assembled_view();
}

// The back pieces with everything in them, seen from the front
module inside_view() {
   aft_parts();
   yoke_nano_part();
   wiring_part();
   controls_part();
}

module exploded_view(e = explode) {
   for (s = [-1, 1]) {
      translate([s * e, 2 * e, 0]) color(c_shell2) horn_fwd(s);
      translate([s * e, 0, 0]) color(c_shell) horn_aft(s);
      translate([s * e, 0, 1.5 * e]) color(c_shell) head(s);
      translate([s * e, 0, 0.75 * e]) color(c_shell2) head_base(s);
      translate([s * e, 0, 1.5 * e]) controls_part([s]);
      translate([s * 2 * e, 0, 1.5 * e]) color(c_shell2) thumb_in_place(s);
   }
   translate([0, 2 * e, 0]) color(c_shell) center_fwd();
   color(c_shell2) center_aft();
   yoke_nano_part();
   translate([0, 3 * e, 0]) {
      color(c_shell) collar();
      translate([0, e, 0]) tube_part();
   }
}

print_fwd() center_fwd(); // Make module center_fwd wall_loops=3 top_shell_layers=6 bottom_shell_layers=6
nano_holder_keeper(print = true); // Make module nano_keeper
print_aft() center_aft(); // Make module center_aft wall_loops=3 top_shell_layers=6 bottom_shell_layers=6
print_fwd() horn_fwd(-1); // Make module horn_fwd_left wall_loops=3 top_shell_layers=6 bottom_shell_layers=6
print_fwd() horn_fwd(1); // Make module horn_fwd_right wall_loops=3 top_shell_layers=6 bottom_shell_layers=6
print_aft() horn_aft(-1); // Make module horn_aft_left wall_loops=3 top_shell_layers=6 bottom_shell_layers=6
print_aft() horn_aft(1); // Make module horn_aft_right wall_loops=3 top_shell_layers=6 bottom_shell_layers=6
print_head(-1) head(-1); // Make module head_left wall_loops=4 sparse_infill_density=40%
print_head(1) head(1); // Make module head_right wall_loops=4 sparse_infill_density=40%
print_base() head_base_local(); // Make module head_base wall_loops=4 sparse_infill_density=40%
mirror([1, 0, 0]) print_thumb() thumb_rest(); // Make module thumb_left
print_thumb() thumb_rest(); // Make module thumb_right
for (x = [-1, 1]) translate([x * (hat_flange.x / 2 + 2), 0, 0]) print_hat_cap() hat_cap(); // Make module hat_caps
translate([0, 0, -y_fwd]) rotate([90, 0, 0]) translate([0, 0, -z_shaft]) collar(); // Make module collar petg wall_loops=4 sparse_infill_density=40%

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view() (explode = 40); the Nano and the wiring
// are inside the assembled wheel, like inside_view()
//color(c_shell) center_fwd(); // Make part center_fwd 0,80,0
//color(c_shell2) center_aft(); // Make part center_aft 0,0,0
//color(c_shell2) horn_fwd(-1); // Make part horn_fwd_left -40,80,0
//color(c_shell2) horn_fwd(1); // Make part horn_fwd_right 40,80,0
//color(c_shell) horn_aft(-1); // Make part horn_aft_left -40,0,0
//color(c_shell) horn_aft(1); // Make part horn_aft_right 40,0,0
//color(c_shell) head(-1); // Make part head_left -40,0,60
//color(c_shell) head(1); // Make part head_right 40,0,60
//color(c_shell2) head_base(-1); // Make part head_base_left -40,0,30
//color(c_shell2) head_base(1); // Make part head_base_right 40,0,30
//color(c_shell2) thumb_in_place(-1); // Make part thumb_rest_left -80,0,60
//color(c_shell2) thumb_in_place(1); // Make part thumb_rest_right 80,0,60
//ptt_part(-1); // Make part ptt -40,0,60
//hats_part(1); // Make part hats 40,0,60
//apd_part(-1); // Make part ap_disconnect -40,0,60
//color(c_shell) collar(); // Make part collar 0,120,0
//collar_bolts_part(); // Make part collar_bolts 0,120,0
//tube_part(); // Make part tube 0,160,0
//yoke_nano_part(); // Make part nano 0,0,0
//usb_cable_part(); // Make part usb_cable 0,0,0
//button_wires_part(); // Make part button_wires 0,0,0

//assembled_view(); // Make view main 70,0,-25
//assembled_view(); // Make view pilot 90,0,0
//assembled_view(); // Make view front 80,0,160
//inside_view(); // Make view inside 90,0,180
//exploded_view(); // Make view exploded 65,0,-35
