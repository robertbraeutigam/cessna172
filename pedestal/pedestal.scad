// Pedestal: elevator trim wheel and trim indicator
//
// The top of the 172's pedestal, under the throttle: the trim wheel's rim
// stands out of a tall slot in the face, NOSE DOWN at its top, NOSE UP at
// its bottom, and left of it the trim indicator, a pointer moving up and
// down in a narrow slot past the TAKE OFF mark. It hangs under the
// cockpit frame's (frame/) bottom bar, under the throttle box, on no
// sheet (like the parking brake): a box open at the back, the face (a
// print of its own glued onto its front plate, the lettering white letters
// standing out of it) in the sheet's front plane. Two
// M5 bolts up through its top plate go into T-nuts in the bar's bottom
// slot, and a lip on the top plate's back edge goes up behind the bar, so
// pushing the wheel does not tip it. Everything else is on the front
// plate's back and the bottom; the cheeks are braced down to the bottom.
//
// - The wheel is glued onto a 6 mm rod that turns in two cheeks on the
//   front plate's back, one each side of the wheel, which frame the wheel
//   slot. The cheeks' bearings are slots open to the back (the wheel goes
//   in from behind with its rod); a printed keeper screwed onto each
//   cheek's back closes it, its tongue on the rod.
// - The rod's right end is glued into a printed coupler, which turns in
//   the right cheek's bearing and takes the D shaft of an EC11 rotary
//   encoder (with detents) in its other end. The encoder's bushing sits in
//   a slot in a plate right of the cheek, open to the back like the
//   bearings, clamped by its nut, so the wheel, the rod, the coupler and
//   the encoder go in from behind as one. MobiFlight sends X-Plane's
//   pitch trim up/down command for every click (D2, D3), so the wheel and
//   the yoke's trim rocker both trim. Resistance: a felt (or rubber) pad
//   in a keeper's tongue presses on the rod or the coupler.
// - The indicator: a rack slides up and down in a channel on the front
//   plate's back, its pointer through the indicator slot. An SG90 servo
//   on a bracket behind it turns the pinion (sv_sweep for the full
//   travel); MobiFlight drives it from X-Plane's elevator trim.
// - Vents: MobiFlight keeps the servo powered, holding its position, so
//   it can get warm (more if something loads it). The box is open at the
//   back; slots in the bottom under the servo and in the top plate behind
//   the bar (under the throttle box, 20 mm of air over it) make a chimney
//   through the servo's corner: cool air in below, warm air out on top.
//   Both are out of sight from the seat.
// - An Arduino Nano of its own (MobiFlight) in the shared holder
//   (lib/nano.inc.scad) on the front plate's back, right of the encoder,
//   its USB jack up: dropped into a pocket, its far end (at the bottom)
//   clamped by a printed keeper with one screw from behind, so the cable
//   plugs in and out without moving it (README.md, Connections); the
//   cable bends back under the top plate, out of the open back.
//
// Coordinates, installed: x to the right (seen from the pilot), y
// backwards, z up; y = 0 is the face's front (the sheet's front), z = 0
// the box's underside (its top, body.z, on the bar's bottom), x = 0 the
// body's middle.
//
// Prints: the body on its front plate (the walls, the cheeks, the
// channel, the posts and the rails stand on it), the face front side up
// (the lettering white letters standing label_raise out of its front, on
// its top layers, face_white: two colours), the wheel on its web, the rack on its
// side, the bracket on its front, the pinion and the keepers flat, the
// coupler on its collar, the Nano's keeper flat.
//
// Parts to buy (README.md): 6 mm rod (rod_len), EC11 rotary encoder,
// SG90 servo, Arduino Nano, felt pad, M3 screws (bracket, keepers, the
// Nano's keeper), glue (CA or double sided tape) for the face,
// 2 M5 bolts + T-nuts (frame).

$fn = 60;

include <nano.inc.scad>
include <usb.inc.scad>

// Preview
view_trim = 0.12;            // -1 (nose down) .. 1 (nose up)
explode = 40;

bed = [255, 255];

// --- Body, the frame's pedestal_* (frame/frame.inc.scad) ---
body = [115, 120, 150];      // width, depth from the face's front, height (the frame's pedestal_size)
wall = 3;                    // the side walls and the bottom
top_t = 5;                   // the top plate, on the bar (the frame's pedestal_top_t)
face_t = 2;                  // the face, a print of its own glued onto the front plate (the lettering on it)
plate_t = 3;                 // the body's front plate behind it
sheet_t = 3;                 // the face's front in the sheet's front plane, the bar behind the sheet
ext = 20;                    // the frame's bottom bar
lip = [3, 15];               // behind the bar: thick, high (the frame's pedestal_lip; under the throttle box's floor)
lip_play = 0.3;
m5_d = 5.3;
bolt_dx = 20;                // the top plate's bolts from the middle (the frame's pedestal_bolt_dx)
m5_head = [9.5, 3];          // button head: diameter, height
pilot_d = 2.8;               // M3 self tapping
clear_d = 3.3;

// --- Trim wheel ---
wheel_d = 120;
wheel_w = 12;                // the rim, across
wheel_x = -2;                // its middle, from the body's middle (the encoder needs the room on the right)
wheel_out = 12;              // the rim out of the face's front
rim_t = 5;
web_t = 3;                   // the web on the wheel's left side
hub_d = 16;
rib_n = 40;                  // grooves across the rim
rib_d = 2.4;
rib_depth = 0.8;
wheel_gap = 0.5;             // the wheel to the cheeks, the rim to the slot's sides
slot_clear = 1;              // the rim to the slot's ends

// --- Rod and cheeks ---
rod_d = 6;
rod_hole = 6.2;              // the cheeks' bearings
rod_glue = 6.1;              // the wheel's and the coupler's bores, glued
cheek_t = 6;
cheek_h = 14;                // the cheeks over and under the axle
keeper = [cheek_t, 2 * 12, 3];   // its plate: across, high, thick
keeper_screw = 9;            // its screws over and under the axle
pad = [4, 4, 1.5];           // felt or rubber pad in a keeper's tongue: across, along z, thick (MEASURE)
pad_pocket = 1;              // its pocket in the tongue
pad_squeeze = 0.4;           // pressed onto the rod or the coupler (more: stiffer wheel)

// --- EC11 rotary encoder with detents, MEASURE (bare EC11, the heading indicator's, instruments/hi.scad) ---
enc_body = [12.5, 6.5, 5];   // square body: side, depth, pins behind it
enc_bush = [7, 7];           // threaded bushing M7: diameter, length
enc_nut = [9.5, 2];          // its nut: across flats, height
enc_shaft = [6, 4.5, 20];    // D shaft: diameter, across the flat, length from the mounting face
enc_wires = 3;               // behind its pins for the soldered wires
enc_in = 7;                  // the shaft in the coupler
enc_plate = 2.5;             // the plate its bushing is clamped in
// --- Coupler: the rod to the encoder's shaft ---
coupler_d = 10;              // in the right cheek's bearing
coupler_hole = 10.4;
collar_d = 14;               // outside the right cheek, keeps the wheel from sliding
rod_in = 6;                  // the rod in the coupler

// --- SG90 servo, MEASURE (the NAV indicator's flag servo, instruments/cdi.scad) ---
sv_body = [22.8, 12.2, 22.7];   // length, width, height (its top to its bottom)
sv_shaft_dx = 5.9;           // the shaft from the body's near end
sv_boss = [11.8, 4];         // the round boss on its top round the shaft: diameter, height
sv_bump = [6, 8];            // the small bump beside it: diameter, from the shaft
sv_spline = [4.8, 3];        // the output spline: diameter, length
sv_spline_fit = 4.6;         // the pinion's hole, pressed on (and its screw)
sv_tab = [32.3, 2.5, 4.5];   // the mounting tabs: length over both, thickness, the body's top to their top
sv_tab_hole = 27.8;          // their holes apart
sv_pilot = 1.8;              // the servo's own 2 mm screws
sv_screw = [2.2, 4.5, 1.6];  // its horn screw: clearance, head diameter, head height
sv_sweep = 160;              // degrees for the full travel (set in MobiFlight)

// --- Indicator ---
gear_m = 1;
gear_play = 0.15;
pin_z = 24;                  // pinion teeth
pin_w = 6;
ind_z = 62;                  // the travel's middle over the box's underside
rack_w = 5;                  // behind the teeth's root
rack_play = 0.3;
chan_wall = 1.5;
tab = [3, 3];                // the pointer: across, high
ind_slot_w = 4;
to_trim = 0.12;              // TAKE OFF mark at this trim (-1 nose down, at the top .. 1 nose up)

// --- Vents (slots along y, upright when printed, in segments) ---
vent = [2, 4];               // width, pitch
vent_seg = 24;               // a slot's length at most, bars between
vent_bar = 3;
vent_rim = 2;                // to the walls, the lip and what stands nearby

// --- Lettering ---
label_raise = 0.6;           // lettering out of the face (white: thick enough not to look grey)
font = "Liberation Sans:style=Bold";
label_size = 3.2;

// --- Calculated ---
y_pl = face_t;                       // the front plate's front, the face in front of it
y_in = face_t + plate_t;             // its back, the inside
side_in = body.x / 2 - wall;         // everything inside stays within the walls, |x|
top_in = body.z - top_t;             // and under the top plate
face_w = body.x;
face_h = body.z;
bolt_y = sheet_t + ext / 2;          // under the bar's bottom slot
top_bolts = [for (s = [-1, 1]) [s * bolt_dx, bolt_y]];
lip_y = sheet_t + ext + lip_play;    // its front, behind the bar

wheel_r = wheel_d / 2;
y_ax = wheel_r - wheel_out;          // the axle behind the face's front
z_ax = top_in - 2 - wheel_r;
wx = [wheel_x - wheel_w / 2, wheel_x + wheel_w / 2];   // the rim, x
slot_x = [wx[0] - wheel_gap, wx[1] + wheel_gap];
slot_hl = sqrt(wheel_r * wheel_r - (y_ax - y_in) * (y_ax - y_in)) + slot_clear + (slot_x[1] - slot_x[0]) / 2;   // half its length, the round ends beyond the rim
ch_l = [slot_x[0] - cheek_t, slot_x[0]];               // left cheek, x
ch_r = [slot_x[1], slot_x[1] + cheek_t];               // right cheek, x
cp_x = [wx[1], wx[1] + rod_in + 0.5 + enc_in];        // the coupler, from the hub
collar_x0 = ch_r[1] + 0.3;
enc_mount = cp_x[0] + rod_in + 0.5 + enc_shaft[2];      // the encoder's mounting face (x)
enc_pl = [enc_mount - enc_plate, enc_mount];           // its plate
rod_x = [ch_l[0], cp_x[0] + rod_in];
rod_len = rod_x[1] - rod_x[0];
cheek_back = y_ax + 8;

pin_r = gear_m * pin_z / 2;
ind_travel = pin_r * sv_sweep * PI / 180;
rack_xr = ch_l[0] - chan_wall - rack_play;             // the rack's right side
rack_root = rack_xr - rack_w;
rack_pitch = rack_root - 1.25 * gear_m;
rack_tip = rack_pitch - gear_m;
pin_c = [rack_pitch - pin_r, ind_z];                   // [x, z]
pin_ra = pin_r + gear_m;
pin_y = [y_in + 1, y_in + 1 + pin_w];
rack_y = [y_in + rack_play, pin_y[1] + 0.8];
rack_len = ceil(ind_travel + 2 * 0.8 * pin_r);
chan_z = [ind_z - rack_len / 2 - ind_travel / 2 - 1, ind_z + rack_len / 2 + ind_travel / 2 + 1];
ind_x = (rack_root + rack_xr) / 2;                     // the pointer and its slot
ind_hl = ind_travel / 2 + tab[1] / 2 + 1;              // the slot, half its length
function trim_z(t) = ind_z - t * ind_travel / 2;       // the pointer at trim t
to_z = trim_z(to_trim);

sv_top = pin_y[1] + sv_boss[1];                        // the servo's top (y)
y_br = [rack_y[1] + 0.3, sv_top + sv_tab[2]];          // the bracket: front, back (the tabs on it)
sv_dir = -1;                                           // the servo's body from its shaft, along z
sv_bc = pin_c.y + sv_dir * (sv_body[0] / 2 - sv_shaft_dx);   // its body's middle, z
sv_holes = [for (s = [-1, 1]) [pin_c.x, sv_bc + s * sv_tab_hole / 2]];
br_x = [-side_in + 0.5, ch_l[0] - 0.1];
br_z = [chan_z[0], chan_z[1]];
br_posts = [for (x = [-side_in + 6, pin_c.x + 4], z = [br_z[0] + 6, br_z[1] - 6]) [x, z]];

// the vents over and under the servo's corner: x, y (bottom), y (top plate)
vent_x = [-side_in + vent_rim, ch_l[0] - vent_rim];
vent_y_bot = [y_in + vent_rim, body.y - vent_rim];
vent_y_top = [lip_y + lip[0] + vent_rim, body.y - vent_rim];

// the Nano on the front plate's back right of the encoder's plate, [x, z] of its middle, the jack up
nano_c = [side_in - nano_rail_hw - 0.5, wall - nano_holder_y0 + 1];   // the holder (lib/nano.inc.scad) over the bottom
usb_y = y_in + nano_top_h + nano_usb.y / 2;            // the jack's axis
nano_jack_z = nano_c.y + nano_board.y / 2 + nano_usb_out;

echo(rod_len = rod_len, ind_travel = ind_travel, wheel_axle = [wheel_x, y_ax, z_ax], wheel_slot = [slot_x, z_ax - slot_hl, z_ax + slot_hl],
     ind_slot = [ind_x, ind_z, 2 * ind_hl]);

// --- Checks ---
assert(body.x <= bed.x && body.z + lip[1] <= bed.y && body.y <= 250, "Body does not fit the printer");
assert(z_ax - wheel_r >= wall + 2, "The wheel runs into the bottom");
assert(z_ax + slot_hl <= top_in, "The wheel slot runs into the face's top");
assert(ch_l[0] - chan_wall - 0.1 > rack_xr, "Rack channel runs into the left cheek");
assert(lip_y + lip[0] <= body.y, "The lip off the top plate");
assert(enc_mount + enc_body[1] + enc_body[2] + enc_wires <= side_in, "The encoder's wires run out of the cut-out");
assert(cp_x[1] - collar_x0 >= 2, "The coupler's collar too short");
assert(enc_pl[0] - enc_nut[1] >= cp_x[1] + 0.5, "The encoder's nut runs into the coupler");
assert(enc_bush[1] >= enc_plate + enc_nut[1], "The encoder's bushing too short for its plate and nut");
assert(keeper_screw - pilot_d / 2 >= coupler_hole / 2 + 1, "Keeper screws in the coupler's bearing");
assert(pin_c.x - pin_ra >= -side_in + 1, "The pinion runs out of the cut-out");
assert(pin_c.x - sv_body[1] / 2 >= -side_in + 0.5, "The servo runs out of the cut-out");
assert(sv_bc - sv_tab[0] / 2 >= br_z[0] && sv_bc + sv_tab[0] / 2 <= br_z[1], "The servo's tabs off the bracket");
assert(chan_z[0] >= wall + 1 && chan_z[1] <= top_in - 1, "The rack channel runs into the bottom or the top plate");
assert(ind_x - ind_slot_w / 2 >= -side_in + 2, "Indicator slot runs into the left wall");
assert(ind_x + ind_slot_w / 2 + 3.5 <= slot_x[0] - 1, "No room for the TAKE OFF mark between the slots");
for (p = br_posts) {
   assert(norm(p - pin_c) >= pin_ra + 3.5 + 0.5, "A bracket post runs into the pinion");
   assert(p.x + 3.5 <= rack_tip - chan_wall - 0.5, "A bracket post runs into the rack's channel");
   assert(abs(p.y - sv_bc) >= sv_tab[0] / 2 + 3.5 || abs(p.x - pin_c.x) >= sv_body[1] / 2 + 3.5, "A bracket post runs into the servo");
}
assert(nano_c.x - nano_rail_hw >= enc_pl[1] + 1, "The Nano's rails run into the encoder's plate");
assert(usb_y + usb_plug.y / 2 + 1 <= y_ax - enc_body[0] / 2, "The USB plug and cable run into the encoder");
assert(nano_c.x - nano_holder_box[2] >= enc_pl[1] + 1 && nano_c.x + nano_holder_box[2] <= side_in, "The Nano's holder runs into the encoder's plate or out of the cut-out");
assert(nano_c.y + nano_holder_plug_box[3] + cable_d + 5 <= top_in - m5_head[1], "No room for the USB cable to bend back under the top plate");
assert(plate_t >= nano_holder_surface, "The front plate too thin for the Nano's keeper's screw");
assert(nano_c.y + nano_holder_screw.y - nano_holder_head[0] / 2 >= wall + 0.5, "The Nano's keeper's screw not reached from behind over the bottom");
assert(usb_plug.x <= nano_holder_plug.x, "The USB plug wider than the Nano's holder takes");
// the top plate's bolts: their heads under it, clear of the wheel, the
// cheeks, the bracket and the Nano, driven from below and behind
for (b = top_bolts) {
   assert(b.x - m5_head[0] / 2 - 0.5 >= wx[1] + wheel_gap || b.x + m5_head[0] / 2 + 0.5 <= wx[0] - wheel_gap, "A top bolt's head runs into the wheel");
   assert(abs(b.x) + m5_head[0] / 2 <= side_in && b.y - m5_head[0] / 2 >= y_in, "A top bolt's head runs into a wall or the front plate");
}
assert(max(z_ax + cheek_h, br_z[1], nano_c.y + nano_holder_plug_box[3]) <= top_in - m5_head[1] - 1, "The cheeks, the bracket or the Nano run into the top bolts' heads");
assert(y_ax + wheel_r <= body.y, "The wheel deeper than the frame's pedestal_size");
assert(vent_x[0] <= pin_c.x - sv_body[1] / 2 && vent_x[1] >= pin_c.x + sv_body[1] / 2, "The vents not over and under the servo");
assert(vent_x[1] - vent_x[0] >= 4 * vent.y, "No room for the vents");
assert(vent_x[1] + vent_rim <= wx[0] - wheel_gap && vent_x[1] + vent_rim <= ch_l[0], "The vents run into the cheek or the wheel");
for (b = top_bolts) assert(b.y + m5_head[0] / 2 + vent_rim <= vent_y_top[0] || b.x - m5_head[0] / 2 >= vent_x[1] + vent_rim,
                           "The top vents run into a bolt's head");

// --- Helpers ---
// along y from y0 to y1, a 2D shape in x (right) and z (up)
module along_y(y0, y1) {
   translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) children();
}
// along x from x0 to x1, a 2D shape in y (back) and z (up)
module along_x(x0, x1) {
   translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children();
}
module stadium(c, w, hl) {
   hull() for (s = [-1, 1]) translate([c.x, c.y + s * (hl - w / 2)]) circle(d = w);
}

// Involute spur gear, 20 degree pressure angle; play thins the teeth (a
// copy of instruments/instrument.inc.scad's gear_2d, keep them the same)
module gear_2d(z, m = gear_m, play = gear_play) {
   rp = m * z / 2;
   rb = rp * cos(20);
   ra = rp + m;
   rf = rp - 1.25 * m;
   tmax = sqrt(ra * ra / (rb * rb) - 1);
   hb = 90 / z + (tan(20) - 20 * PI / 180) * 180 / PI - play / 2 / rp * 180 / PI;   // half tooth on the base circle
   flank = [for (i = [0 : 12]) let(t = tmax * i / 12) [rb * sqrt(1 + t * t), hb - (t - atan(t) * PI / 180) * 180 / PI]];
   circle(r = max(rf, rb - 0.01), $fn = 4 * z);
   for (k = [0 : z - 1]) rotate(k * 360 / z)
      polygon(concat([[0, 0]],
                     [for (p = flank) p[0] * [cos(-p[1]), sin(-p[1])]],
                     [for (i = [len(flank) - 1 : -1 : 0]) flank[i][0] * [cos(flank[i][1]), sin(flank[i][1])]]));
}

// A rack along y, its pitch line on x = 0, the teeth towards -x, the base
// back to x = base (beyond the root), from y = 0 to len
module rack_2d(len, base, m = gear_m, play = gear_play) {
   p = PI * m;
   s = p / 2 - play;                     // the tooth on the pitch line
   t = tan(20);
   translate([1.25 * m, 0]) square([base, len]);
   for (k = [0 : floor(len / p)]) let(c = k * p + p / 2) if (c - p / 2 >= 0 && c + p / 2 <= len)
      polygon([[1.25 * m + 0.01, c - s / 2 - 1.25 * m * t], [-m, c - s / 2 + m * t],
               [-m, c + s / 2 - m * t], [1.25 * m + 0.01, c + s / 2 + 1.25 * m * t]]);
}

// --- The front: outline, slots ---
module front_outline() {
   translate([-face_w / 2, 0]) square([face_w, face_h]);
}
module front_holes() {
   stadium([(slot_x[0] + slot_x[1]) / 2, z_ax], slot_x[1] - slot_x[0], slot_hl);
   stadium([ind_x, ind_z], ind_slot_w, ind_hl);
}

// vent slots in a rectangle x0..x1, y0..y1 (2D: x, y), along y, split
// into segments of at most vent_seg
module vents_2d(x, y) {
   n = floor((x[1] - x[0] - vent.x) / vent.y);
   m = ceil((y[1] - y[0] + vent_bar) / (vent_seg + vent_bar));
   l = (y[1] - y[0] - (m - 1) * vent_bar) / m;
   x0 = (x[0] + x[1] - n * vent.y - vent.x) / 2;
   for (i = [0 : n], j = [0 : m - 1])
      translate([x0 + i * vent.y, y[0] + j * (l + vent_bar)]) square([vent.x, l]);
}

// --- Body ---
// the Nano's own coordinates (lib/nano.inc.scad) on the front plate's back, its jack up
module on_nano() {
   translate([nano_c.x, y_in, nano_c.y]) rotate([90, 0, 180]) children();
}

// cheek outline in [y, z]: a block round the axle, braced down to the bottom
module cheek_2d(h) {
   polygon([[y_pl, wall - 0.01], [y_pl + 22, wall - 0.01], [cheek_back, z_ax - h - 10],
            [cheek_back, z_ax + h], [y_pl, z_ax + h]]);
}
// a bearing slot open to the back, [y, z]
module back_slot_2d(d) {
   hull() {
      translate([y_ax, z_ax]) circle(d = d);
      translate([cheek_back + 1, z_ax - d / 2]) square([0.1, d]);
   }
}

module body() {
   difference() {
      union() {
         // front plate, side walls, bottom, top plate, the lip behind the bar
         along_y(y_pl, y_in) front_outline();
         for (x = [-body.x / 2, side_in]) translate([x, y_pl, 0]) cube([wall, body.y - y_pl, body.z]);
         translate([-body.x / 2, y_pl, 0]) cube([body.x, body.y - y_pl, wall]);
         translate([-body.x / 2, y_pl, top_in]) cube([body.x, body.y - y_pl, top_t]);
         translate([-body.x / 2, lip_y, top_in]) cube([body.x, lip[0], top_t + lip[1]]);
         // cheeks: the left one (the rod), the right one (the coupler), the encoder's plate
         along_x(ch_l[0], ch_l[1]) cheek_2d(cheek_h);
         along_x(ch_r[0], ch_r[1]) cheek_2d(cheek_h);
         along_x(enc_pl[0], enc_pl[1]) cheek_2d(cheek_h);
         // the rack's channel: the right wall on the left cheek, the left one above and below the pinion
         translate([rack_xr + rack_play, y_in - 0.01, chan_z[0]]) cube([ch_l[0] - rack_xr - rack_play + 0.01, y_br[0] - y_in, chan_z[1] - chan_z[0]]);
         for (z = [[chan_z[0], pin_c.y - pin_ra - 1], [pin_c.y + pin_ra + 1, chan_z[1]]])
            translate([rack_tip - rack_play - chan_wall, y_in - 0.01, z[0]]) cube([chan_wall, rack_y[1] - y_in + 0.01, z[1] - z[0]]);
         // the bracket's posts
         for (p = br_posts) along_y(y_in - 0.01, y_br[0]) translate(p) circle(d = 7);
         // the Nano's holder (lib/nano.inc.scad)
         on_nano() nano_holder();
      }
      // through the front
      translate([0, y_pl - 1, 0]) along_y(0, y_in - y_pl + 2) front_holes();
      // bearings: the rod in the left cheek, the coupler in the right one, the encoder's bushing in its plate
      along_x(ch_l[0] - 1, ch_l[1] + 0.01) back_slot_2d(rod_hole);
      along_x(ch_r[0] - 0.01, ch_r[1] + 1) back_slot_2d(coupler_hole);
      along_x(enc_pl[0] - 1, enc_pl[1] + 1) back_slot_2d(enc_bush[0] + 0.4);
      // keeper screws
      for (x = [(ch_l[0] + ch_l[1]) / 2, (ch_r[0] + ch_r[1]) / 2], s = [-1, 1])
         translate([x, cheek_back + 1, z_ax + s * keeper_screw]) rotate([90, 0, 0]) cylinder(d = pilot_d, h = 9);
      // the bracket's screws
      for (p = br_posts) translate([p.x, y_in + 1, p.y]) rotate([-90, 0, 0]) cylinder(d = pilot_d, h = 20);
      // the top plate's bolts
      for (b = top_bolts) translate([b.x, b.y, top_in - 1]) cylinder(d = m5_d, h = top_t + 2);
      // the Nano's keeper's screw
      on_nano() nano_holder_holes();
      // vents under and over the servo
      translate([0, 0, -1]) linear_extrude(wall + 2) vents_2d(vent_x, vent_y_bot);
      translate([0, 0, top_in - 1]) linear_extrude(top_t + 2) vents_2d(vent_x, vent_y_top);
   }
}

// --- Face: in front of the front plate, printed front side up, the lettering on it ---
module face() {
   difference() {
      along_y(0, y_pl) front_outline();
      translate([0, -1, 0]) along_y(0, y_pl + 2) front_holes();
   }
}
module labels_2d() {
   lx = (-side_in + ind_x - ind_slot_w / 2) / 2;   // between the face's side wall and the indicator
   for (l = [["NOSE", z_ax + slot_hl - 6], ["DOWN", z_ax + slot_hl - 6 - 1.6 * label_size],
             ["NOSE", z_ax - slot_hl + 1.6 * label_size], ["UP", z_ax - slot_hl]])
      translate([lx, l[1]]) text(l[0], size = label_size, font = font, halign = "center");
   // TAKE OFF, read downwards, a triangle at the mark pointing at the slot and a line beyond it
   tx = ind_x - ind_slot_w / 2 - 3.5;
   translate([tx + label_size / 2, to_z + 3]) rotate(-90) text("TAKE", size = 0.8 * label_size, font = font, halign = "right", valign = "center");
   translate([tx + label_size / 2, to_z - 3]) rotate(-90) text("OFF", size = 0.8 * label_size, font = font, halign = "left", valign = "center");
   translate([ind_x - ind_slot_w / 2 - 0.6, to_z]) polygon([[0, 0], [-2.6, 1.6], [-2.6, -1.6]]);
   translate([ind_x + ind_slot_w / 2 + 0.6, to_z - 0.5]) square([3, 1]);
}

// the lettering, white, standing out of the face's front
module labels_in_place() {
   along_y(-label_raise, 0) labels_2d();
}

// --- Wheel: printed on its web (x = wx[0]) ---
module wheel() {
   difference() {
      union() {
         difference() {
            cylinder(r = wheel_r, h = wheel_w, $fn = 180);
            translate([0, 0, web_t]) cylinder(r = wheel_r - rim_t, h = wheel_w, $fn = 120);
            // grooves across the rim
            for (k = [0 : rib_n - 1]) rotate(k * 360 / rib_n)
               translate([wheel_r + rib_d / 2 - rib_depth, 0, -1]) cylinder(d = rib_d, h = wheel_w + 2, $fn = 16);
            // the rim's edges rounded off
            for (z = [0, wheel_w]) translate([0, 0, z]) rotate_extrude($fn = 180)
               translate([wheel_r, 0]) rotate(45) square(1.6, center = true);
            // lightening holes in the web
            for (k = [0 : 5]) rotate(k * 60) translate([(hub_d / 2 + wheel_r - rim_t) / 2, 0, -1]) cylinder(d = 26, h = web_t + 2);
         }
         cylinder(d = hub_d, h = wheel_w);
      }
      translate([0, 0, -1]) cylinder(d = rod_glue, h = wheel_w + 2);
   }
}
module wheel_in_place(a = 0) {
   translate([wx[0], y_ax, z_ax]) rotate([a, 0, 0]) rotate([0, 90, 0]) wheel();
}

// --- Coupler: the rod in one end, the encoder's D shaft in the other;
// printed on its collar ---
module coupler() {
   l = cp_x[1] - cp_x[0];
   difference() {
      union() {
         cylinder(d = coupler_d, h = l);
         translate([0, 0, collar_x0 - cp_x[0]]) cylinder(d = collar_d, h = cp_x[1] - collar_x0);
      }
      translate([0, 0, -1]) cylinder(d = rod_glue, h = rod_in + 1);
      translate([0, 0, l - enc_in]) intersection() {
         cylinder(d = enc_shaft[0] + 0.15, h = enc_in + 1);
         translate([-enc_shaft[0], -(enc_shaft[1] + 0.1) / 2, 0]) cube([2 * enc_shaft[0], enc_shaft[1] + 0.1, enc_in + 1]);
      }
   }
}
module coupler_in_place() {
   translate([cp_x[0], y_ax, z_ax]) rotate([0, 90, 0]) coupler();
}

// --- Keeper: closes a cheek's bearing (w wide: the rod's, the coupler's),
// its tongue pressing a pad onto what turns in it (r: its radius) ---
function tongue(r) = cheek_back - (y_ax + r + pad[2] - pad_pocket - pad_squeeze);
module keeper(w, r) {
   t = tongue(r);
   difference() {
      union() {
         translate([-keeper.x / 2, -keeper.y / 2, 0]) cube(keeper);
         translate([-keeper.x / 2, -(w - 0.3) / 2, 0]) cube([keeper.x, w - 0.3, keeper.z + t]);
      }
      for (s = [-1, 1]) translate([0, s * keeper_screw, -1]) cylinder(d = clear_d, h = keeper.z + 2);
      translate([-(pad.x + 0.3) / 2, -(pad.y + 0.3) / 2, keeper.z + t - pad_pocket]) cube([pad.x + 0.3, pad.y + 0.3, pad_pocket + 1]);
   }
}
// printed on its plate; in place its plate on the cheek's back, the tongue forward
module keeper_in_place(xc, w, r) {
   translate([xc, cheek_back + keeper.z, z_ax]) rotate([90, 0, 0]) keeper(w, r);
}
module keepers_in_place() {
   keeper_in_place((ch_l[0] + ch_l[1]) / 2, rod_hole, rod_d / 2);
   keeper_in_place((ch_r[0] + ch_r[1]) / 2, coupler_hole, coupler_d / 2);
}

// --- Rack: the pointer tab on its front, printed on its side ---
module rack() {
   along_y(rack_y[0], rack_y[1]) translate([rack_pitch, ind_z - rack_len / 2]) rack_2d(rack_len, rack_xr - rack_root);
   translate([ind_x - tab[0] / 2, 0.4, ind_z - tab[1] / 2]) cube([tab[0], rack_y[0] - 0.4 + 0.01, tab[1]]);
}
module rack_in_place(t = 0) {
   translate([0, 0, trim_z(t) - ind_z]) rack();
}

// --- Pinion on the servo's spline ---
module pinion() {
   difference() {
      linear_extrude(pin_w) gear_2d(pin_z);
      translate([0, 0, pin_w - sv_spline[1]]) cylinder(d = sv_spline_fit, h = sv_spline[1] + 1);
      translate([0, 0, -1]) cylinder(d = sv_screw[0], h = pin_w + 2);
      translate([0, 0, -1]) cylinder(d = sv_screw[1] + 0.4, h = sv_screw[2] + 1.2);
   }
}
module pinion_in_place(t = 0) {
   translate([pin_c.x, pin_y[0], pin_c.y]) rotate([-90, 0, 0]) rotate(t * sv_sweep / 2) pinion();
}

// --- Servo bracket: the rack's back, the servo's tabs on its back ---
module bracket() {
   difference() {
      translate([br_x[0], 0, br_z[0]]) cube([br_x[1] - br_x[0], y_br[1] - y_br[0], br_z[1] - br_z[0]]);
      // the servo's boss and bump through, its body's top in a pocket
      translate([pin_c.x, -1, pin_c.y]) rotate([-90, 0, 0]) cylinder(d = sv_boss[0] + 0.6, h = 20);
      translate([pin_c.x, -1, pin_c.y + sv_dir * sv_bump[1]]) rotate([-90, 0, 0]) cylinder(d = sv_bump[0] + 0.6, h = 20);
      translate([pin_c.x - sv_body[1] / 2 - 0.3, sv_top - y_br[0], sv_bc - sv_body[0] / 2 - 0.3]) cube([sv_body[1] + 0.6, 20, sv_body[0] + 0.6]);
      for (h = sv_holes) translate([h.x, y_br[1] - y_br[0] - 6, h.y]) rotate([-90, 0, 0]) cylinder(d = sv_pilot, h = 7);
      // its screws into the posts, heads behind
      for (p = br_posts) translate([p.x, -1, p.y]) rotate([-90, 0, 0]) cylinder(d = clear_d, h = 20);
   }
}
module bracket_in_place() {
   translate([0, y_br[0], 0]) bracket();
}

// --- View-only parts ---
c_body = "#1d1f22";
c_label = "#f4f4f4";
c_wheel = "#1c1c1c";
c_print = "#d8d8d8";
c_steel = "#b9c0c8";

module servo_part(t = 0) {
   color("#1f5fbf") {
      translate([pin_c.x - sv_body[1] / 2, sv_top, sv_bc - sv_body[0] / 2]) cube([sv_body[1], sv_body[2], sv_body[0]]);
      translate([pin_c.x - sv_body[1] / 2, sv_top + sv_tab[2], sv_bc - sv_tab[0] / 2]) cube([sv_body[1], sv_tab[1], sv_tab[0]]);
      translate([pin_c.x, pin_y[1], pin_c.y]) rotate([-90, 0, 0]) cylinder(d = sv_boss[0], h = sv_boss[1]);
   }
}
module enc_part() {
   translate([enc_mount, y_ax, z_ax]) {
      color("#b9c0c8") {
         rotate([0, -90, 0]) cylinder(d = enc_bush[0], h = enc_bush[1]);
         translate([-enc_plate, 0, 0]) rotate([0, -90, 0]) cylinder(d = enc_nut[0] / cos(30), h = enc_nut[1], $fn = 6);
         rotate([0, -90, 0]) cylinder(d = enc_shaft[0], h = enc_shaft[2]);
      }
      color("#2a2a2a") translate([0, -enc_body[0] / 2, -enc_body[0] / 2]) cube([enc_body[1], enc_body[0], enc_body[0]]);
      color("#b9c0c8") for (k = [-1 : 1]) translate([enc_body[1], k * 5 - 0.4, -enc_body[0] / 2 + 1]) cube([enc_body[2], 0.8, 0.4]);
   }
}
module rod_part() {
   color(c_steel) translate([rod_x[0], y_ax, z_ax]) rotate([0, 90, 0]) cylinder(d = rod_d, h = rod_len);
}
module nano_view() {
   pedestal_nano_part();
   usb_cable_part();
}
module pedestal_nano_part() {
   on_nano() nano_part();
   on_nano() color(c_body) nano_holder_keeper();
}
module usb_cable_part() {
   color("#333") {
      translate([nano_c.x - usb_plug.x / 2, usb_y - usb_plug.y / 2, nano_jack_z]) cube([usb_plug.x, usb_plug.y, usb_plug.z]);
      // up, then back under the top plate, out of the open back
      cz = top_in - m5_head[1] - 1 - cable_d / 2;
      translate([nano_c.x, usb_y, nano_jack_z + usb_plug.z]) cylinder(d = cable_d, h = cz - nano_jack_z - usb_plug.z);
      translate([nano_c.x, usb_y, cz]) sphere(d = cable_d);
      translate([nano_c.x, usb_y, cz]) rotate([-90, 0, 0]) cylinder(d = cable_d, h = body.y - usb_y + 40);
   }
}
module bolts_part() {
   color(c_steel) for (b = top_bolts) translate([b.x, b.y, top_in - m5_head[1]]) cylinder(d = m5_head[0], h = m5_head[1]);
}
// the frame's bottom bar it hangs from and the sheet over it, for the views
module frame_part() {
   color("#c3c9d0") translate([-body.x / 2 - 40, sheet_t, body.z]) cube([body.x + 80, ext, ext]);
   color("#9aa4ad", 0.5) translate([-body.x / 2 - 40, 0, body.z]) cube([body.x + 80, sheet_t, 60]);
}

// The pieces, each a part of the 3D view
module body_part() { color(c_body) body(); }
module face_part() {
   color(c_body) face();
   color(c_label) labels_in_place();
}
module wheel_part() { color(c_wheel) wheel_in_place(); }
module coupler_part() { color(c_print) coupler_in_place(); }
module keeper_left_part() { color(c_print) keeper_in_place((ch_l[0] + ch_l[1]) / 2, rod_hole, rod_d / 2); }
module keeper_right_part() { color(c_print) keeper_in_place((ch_r[0] + ch_r[1]) / 2, coupler_hole, coupler_d / 2); }
module rack_part(t = view_trim) { color("#eeeeee") rack_in_place(t); }
module pinion_part(t = view_trim) { color(c_print) pinion_in_place(t); }
module bracket_part() { color("#555") bracket_in_place(); }

module assembled(t = view_trim, sheet = true) {
   body_part();
   face_part();
   wheel_part();
   coupler_part();
   keeper_left_part();
   keeper_right_part();
   rack_part(t);
   pinion_part(t);
   bracket_part();
   rod_part();
   servo_part();
   enc_part();
   nano_view();
   bolts_part();
   if (sheet) frame_part();
}

// The frame's cockpit view (frame/frame.scad) takes the pedestal from here,
// in these coordinates
module cockpit_pedestal() {
   assembled(sheet = false);
}

module exploded_view(e = explode) {
   color(c_body) body();
   translate([0, -e, 0]) {
      color(c_body) face();
      color(c_label) labels_in_place();
   }
   translate([0, 2 * e, 0]) {
      color(c_wheel) wheel_in_place();
      rod_part();
      color(c_print) coupler_in_place();
      enc_part();
   }
   translate([0, 3 * e, 0]) color(c_print) keepers_in_place();
   translate([0, 1.2 * e, 0]) color("#eeeeee") rack_in_place(0);
   translate([0, 2.2 * e, 0]) {
      color(c_print) pinion_in_place(0);
      color("#555") bracket_in_place();
      servo_part();
   }
   translate([0, 1.5 * e, 0]) nano_view();
}

// cut in the wheel's middle plane, seen from the right
module section_view(x = wheel_x) {
   intersection() {
      assembled(sheet = false);
      translate([x - 200, -50, -50]) cube([200, 300, 300]);
   }
}


// the indicator seen from behind, cut in front of the bracket: rack, pinion, channel
module indicator_view(t = view_trim) {
   intersection() {
      assembled(t, sheet = false);
      translate([-side_in - 0.5, -50, -50]) cube([side_in + ch_r[0], 50 + y_br[0] - 0.05, 300]);
   }
}

// Print places
rotate([90, 0, 0]) translate([0, -y_pl, 0]) body(); // Make module body
rotate([-90, 0, 0]) face(); // Make module face
rotate([-90, 0, 0]) labels_in_place(); // Make module face_white
wheel(); // Make module wheel
translate([0, 0, cp_x[1] - cp_x[0]]) rotate([180, 0, 0]) coupler(); // Make module coupler
keeper(rod_hole, rod_d / 2); // Make module keeper_left
keeper(coupler_hole, coupler_d / 2); // Make module keeper_right
translate([0, 0, rack_xr]) rotate([0, 90, 0]) rack(); // Make module rack
rotate([90, 0, 0]) bracket(); // Make module bracket
pinion(); // Make module pinion
nano_holder_keeper(print = true); // Make module nano_keeper

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view()
//body_part(); // Make part body 0,0,0
//bolts_part(); // Make part top_bolts 0,0,0
//face_part(); // Make part face 0,-40,0
//wheel_part(); // Make part wheel 0,80,0
//rod_part(); // Make part rod 0,80,0
//coupler_part(); // Make part coupler 0,80,0
//enc_part(); // Make part encoder 0,80,0
//keeper_left_part(); // Make part keeper_left 0,120,0
//keeper_right_part(); // Make part keeper_right 0,120,0
//rack_part(); // Make part rack 0,48,0
//pinion_part(); // Make part pinion 0,88,0
//bracket_part(); // Make part bracket 0,88,0
//servo_part(); // Make part servo 0,88,0
//pedestal_nano_part(); // Make part nano 0,60,0
//usb_cable_part(); // Make part usb_cable 0,60,0

//assembled(); // Make view main 70,0,-35
//assembled(); // Make view front 90,0,0
//exploded_view(); // Make view exploded 65,0,150
//assembled(sheet = false); // Make view back 35,0,200
//indicator_view(); // Make view indicator 90,0,180
//section_view(); // Make view section 90,0,90
