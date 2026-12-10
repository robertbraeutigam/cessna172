// Fuel selector: LEFT - BOTH - RIGHT - OFF, a handle on the floor at the pedestal's foot
//
// The 172N's fuel selector valve: a handle lying over a placard at the
// foot of the pedestal, pointing at the tank it feeds from, BOTH forward
// (towards the panel), LEFT and RIGHT to the sides, OFF back (towards the
// pilot). It turns all the way round with a detent at each of the four.
// Here it is a box hanging under the pedestal (pedestal/, which hangs
// under the frame's bottom bar), its top flat: under the pedestal it is
// screwed up to the pedestal's bottom, in front of it it is the deck with
// the placard (the face, a print of its own glued onto it, the lettering
// white letters standing out of it) and the handle on it. It is open at
// the bottom, where everything goes in.
//
// Mechanism:
// - The handle sits on the face. Under the deck a rotor turns on its
//   sleeve, which goes up through the deck and a boss under it (the
//   bearing) and ends in a D-shaped key above the face; the handle goes
//   onto the key (the D lets it go on one way only) and an M3 x 35 from
//   the rotor's bottom, up through the sleeve, screws into it. The handle
//   on the face and the rotor under the boss hold each other in.
// - Detents: a 6 mm steel ball pushed by a spring (a radial channel in a
//   block beside the rotor, towards the pilot) into one of four grooves
//   in the rotor's rim, one for each position (the ignition's detent).
// - Sensing: a magnet in the rotor's top face, 45 degrees from the
//   pointer, comes under one of four A3144 hall sensors in pockets in the
//   boss's bottom face, one for each position. They go to its own Nano
//   (D2 LEFT, D3 BOTH, D4 RIGHT, D5 OFF, 5 V, GND), so each position is a
//   switch to GND, closed while the handle is in it.
// - An Arduino Nano of its own (MobiFlight) in the shared holder
//   (lib/nano.inc.scad) under the deck, behind the bearing, its component
//   side down, its USB jack back: dropped into the holder, a keeper
//   screwed over its far end. The USB cable leaves through a slot in the
//   back wall (open at the bottom, the cable drops in), under the
//   pedestal, to the powered USB hub. No wire leaves the box but the USB
//   cable.
// - Mounting: two M3 socket head screws from inside the pedestal (an L
//   hex key from its open back) down through its bottom into bosses on
//   the selector's top plate.
//
// Coordinates, installed: the pedestal's (pedestal/pedestal.scad): x to
// the right (seen from the pilot), y backwards, z up; x = 0 the pedestal's
// middle, y = 0 its face's front (the sheet's front plane), z = 0 its
// underside, which is the selector's top. Angles round the handle's axis:
// from +x towards +y, seen from above (0 right, 90 forward, 180 left, 270
// back towards the pilot).
//
// Prints: the body on its top (the deck on the bed: the walls, the
// bosses, the detent block and the Nano's holder stand on it), the face front side up (the
// lettering on its top layers, face_white: two colours), the handle
// standing on its bottom, the rotor on its bottom (the sleeve up).
//
// Parts to buy (README.md): Arduino Nano and a mini USB cable, 4 A3144
// hall sensors, a 5 x 2 mm disc magnet (two 5 x 1), a 6 mm steel ball and
// a spring (detent_spring_*), M3 x 35 socket head screw (the handle), 2 M3
// x 12 socket head screws (onto the pedestal), 1 M3 x 8 button head self
// tapping screw (the Nano's keeper), glue (CA or double sided tape) for
// the face.

$fn = 60;

include <stepper.inc.scad>
include <nano.inc.scad>
include <usb.inc.scad>

// Preview: the handle's position (0 LEFT, 1 BOTH, 2 RIGHT, 3 OFF)
view_pos = 1;
explode = 40;

bed = [255, 255];

// --- Positions: name, the pointer's angle ---
positions = [["LEFT", 180], ["BOTH", 90], ["RIGHT", 0], ["OFF", 270]];
function pos_a(i) = positions[i][1];

// --- Pedestal (pedestal/pedestal.scad) ---
ped_size = [115, 120];       // its body: width, depth (from the face's front)
ped_floor = 3;               // its bottom (wall)
// Copy in pedestal.scad (fuel_bolts): the screws down through its bottom
// into the bosses, [x, y]
bolts = [[-40, 55], [40, 55]];
clear_d = 3.3;
pilot_d = 2.8;               // M3 self tapping
bolt_screw = [12, 5.5, 3];   // M3 x 12 socket head, MEASURE: length, head diameter, height
bolt_boss = [8, 14];         // under the top plate: diameter, down from the top

// --- Body ---
body_w = 150;
body_y = [-126, 75];         // its front (towards the pilot), its back (under the pedestal)
body_h = 30;
deck_t = 5;                  // the top plate: the deck in front of the pedestal, the mount under it
wall = 3;
corner_r = 10;               // its front corners, seen from above
face_t = 1.2;                // the placard, a print of its own glued onto the deck
face_gap = 0.5;              // its back edge in front of the pedestal's face
ax_y = -66;                  // the handle's axis (x = 0)
gitrev_depth = 0.4;

// --- Rotor and its sleeve, the bearing ---
rotor_d = 40;
rotor_h = 8;
rotor_gap = 0.5;             // its top under the boss
rotor_chamfer = 1.5;         // its top edge, pushes the ball back when it goes in
boss_d = 48;                 // under the deck round the bearing, the sensors in its bottom face
boss_h = 10;
sleeve_d = 12;
sleeve_hole = 12.4;          // through the deck and the boss
key_len = 6;                 // the sleeve above the face, into the handle
key_flat = 4.5;              // the D's flat from the axis, on the tail's side
key_play = 0.15;
handle_lift = 0.2;           // the handle's bottom over the face, the screw tight
ax_screw = [35, 5.5, 3];     // M3 x 35 socket head, MEASURE: length, head diameter, height
ax_screw_in = 6;             // into the handle above the sleeve, at least

// --- Detent (the ignition's): ball, spring, channel ---
ball_d = 6;
ball_ch = ball_d + 0.3;
notch_depth = 1.5;
detent_spring_len = 10;      // free length, MEASURE; OD under ball_d
detent_spring_preload = 2;
detent_a = 270;              // the ball's channel: towards the pilot
block_wall = 3;

// --- Sensing ---
mag_r = 14;                  // the magnet (and the sensors) from the axis
mag_a = 45;                  // the magnet from the pointer, so the sensors are clear of the detent block
sensor_slack = 0.2;          // the sensor's face over the boss's bottom (in its pocket)
mag_slack = 0.2;             // the magnet's face under the rotor's top
pins = ["D2", "D3", "D4", "D5"];   // the sensors' Nano inputs, in the order of positions

// --- Arduino Nano (lib/nano.inc.scad) under the deck, its jack back (+y),
// the USB cable (lib/usb.inc.scad) out through a slot in the back wall ---
nano_x = 0;
plug_gap = 2;                // the plug's end to the back wall's inside
cable_slot = cable_d + 1;    // the cable's slot in the back wall, open at the bottom

// --- Handle: a blade standing on the face, pointing at the position ---
tip = 45;                    // the axis to the pointer's tip
tip_w = 5;
tail = 20;                   // the axis to the tail's end
tail_w = 14;
hub_r = 11;
handle_h = 22;
handle_r = 3;                // its top edges rounded

// --- Placard: the X-Plane 172N's (its screenshot) ---
label_raise = 0.6;           // the labels out of the face (white: thick enough not to look grey)
inlay_d = 0.6;               // the cross and OFF, under the handle's sweep: flush, white in the face's top layers
font = "Liberation Sans:style=Bold";
line_gap = 1.2;
label_r = 48;                // the raised labels at least this far from the axis, beyond the pointer's tip
char_w = 0.72;               // a bold capital's width, x its size (an estimate, for the checks)
// the cross behind the handle, a white line: four arms with pointed ends
cross_l = 42;                // the axis to an arm's point
cross_w = 8;                 // an arm's half width
cross_line = 1.2;
off_size = 3.5;              // OFF, in the cross's back arm
off_r = 33;                  // its middle from the axis
// Text blocks: lines, their sizes, the anchor from the axis [x, y]
// (forward is +y), halign (the anchor on the block's left, middle or
// right), the anchor the block's top
labels = [[["BOTH", "40 GAL"], [4, 3], [0, 56.2], "center"],
          [["TAKEOFF", "LANDING"], [2.5, 2.5], [-13, 56.2], "right"],
          [["ALL FLIGHT", "ATTITUDES"], [2.5, 2.5], [13, 56.2], "left"],
          [["FUEL", "SELECTOR"], [3, 3], [40, 37], "left"],
          [["LEFT", "20 GAL", "", "LEVEL", "FLIGHT", "ONLY"], [4, 3, 0.8, 2.5, 2.5, 2.5], [-61, 7], "center"],
          [["RIGHT", "20 GAL", "", "LEVEL", "FLIGHT", "ONLY"], [4, 3, 0.8, 2.5, 2.5, 2.5], [61, 7], "center"]];
// the placard's screws, raised dots near its corners (the face's colour), [x, y] from the body's middle
screw_dots = [for (x = [-66, 66], y = [-117, -10]) [x, y]];
screw_dot = [3.5, 0.6];

// --- Derived ---
z_deck = -deck_t;                              // the deck's underside
z_boss = z_deck - boss_h;                      // the boss's bottom face
z_rt = z_boss - rotor_gap;                     // the rotor's top
z_rb = z_rt - rotor_h;                         // its bottom
z_face = face_t;                               // the face's top, the handle's bottom (+ handle_lift)
z_key = z_face;                                // the key from here up
sleeve_len = rotor_gap + boss_h + deck_t + face_t + key_len;
rotor_r = rotor_d / 2;
notch_c = rotor_r + ball_d / 2 - notch_depth;  // the ball's centre in a groove
ch_r0 = rotor_r + 0.5;                         // the channel's mouth
detent_end = notch_c + ball_d / 2 + detent_spring_len - detent_spring_preload;
block_r1 = detent_end + block_wall;
block_hw = ball_ch / 2 + block_wall;
z_ch = (z_rt + z_rb) / 2;                      // the channel's axis
z_block = z_rb - 2;                            // the block's bottom
ax_cb = ax_screw[2] + 0.5;                     // its head sunk in the rotor's bottom
ax_screw_top = z_rb + ax_cb + ax_screw[0];
mag_gap = rotor_gap + sensor_slack + mag_slack;
face_y = [body_y[0], -face_gap];
// the Nano's middle: its plug ends plug_gap before the back wall
nano_y = body_y[1] - wall - plug_gap - nano_holder_plug_box[3];
z_usb = z_deck - nano_top_h - nano_usb.y / 2;     // the jack's and the cable's axis
function sum(v, n) = n <= 0 ? 0 : v[n - 1] + sum(v, n - 1);
// a line's baseline under the block's top
function line_y(b, i) = sum(b[1], i + 1) + i * line_gap;
function block_h(b) = line_y(b, len(b[0]) - 1);
function block_w(b) = max([for (i = [0 : len(b[0]) - 1]) len(b[0][i]) * char_w * b[1][i]]);
// a block's box on the face, [x0, y0, x1, y1], from the axis
function label_box(b) = let(w = block_w(b), x = b[2].x, y = b[2].y,
                            x0 = b[3] == "right" ? x - w : b[3] == "left" ? x : x - w / 2)
   [x0, y - block_h(b), x0 + w, y];

echo(fuel_size = [body_w, body_y[1] - body_y[0], body_h], fuel_y = body_y, fuel_axis_y = ax_y,
     fuel_handle = [tip, handle_h], magnet_gap = mag_gap, ax_screw_in = ax_screw_top - (z_key + key_len));

// --- Checks ---
assert(body_w <= bed.x && body_y[1] - body_y[0] <= bed.y, "Body does not fit the printer");
assert(body_y[1] <= ped_size.y - 10, "Body reaches out of the pedestal's open back");
for (b = bolts) {
   assert(abs(b.x) + bolt_boss[0] / 2 <= body_w / 2 - wall && b.y - bolt_boss[0] / 2 >= 3 && b.y + bolt_boss[0] / 2 <= body_y[1] - wall,
          "A mounting boss runs into a wall or out from under the pedestal");
   assert(abs(b.x) + bolt_screw[1] / 2 + 1 <= ped_size.x / 2 - 3, "A mounting screw's head runs into the pedestal's side wall");
   assert(bolt_screw[0] - ped_floor <= bolt_boss[1] - 2 && bolt_screw[0] - ped_floor >= 6, "Mounting screw too long or too short for its boss");
   assert(abs(b.x - nano_x) - bolt_boss[0] / 2 >= nano_holder_box[2] + 1 || b.y - bolt_boss[0] / 2 >= nano_y + nano_holder_plug_box[3] + 1,
          "A mounting boss runs into the Nano's holder or plug");
}
assert(deck_t >= nano_holder_surface, "The deck too thin for the Nano's keeper's screw");
assert(usb_plug.x <= nano_holder_plug.x, "The USB plug wider than the Nano's holder takes");
assert(abs(nano_x) + nano_holder_box[2] <= body_w / 2 - wall - 1, "The Nano's holder runs into a side wall");
assert(nano_y + nano_holder_box[1] >= ax_y + boss_d / 2 + 3, "The Nano's holder runs into the bearing's boss (or the sensors' legs)");
assert(z_usb - usb_plug.y / 2 >= -body_h + 2, "The USB plug hangs out of the body's bottom");
assert(ax_y + tip + 3 <= 0, "Handle (at BOTH) runs into the pedestal's face");
assert(z_block >= -body_h + 2, "Rotor or detent block below the body's walls");
assert(norm([body_w / 2 - wall, 0]) >= boss_d / 2 + 2 && ax_y - block_r1 >= body_y[0] + wall + 1, "Detent block or boss runs into the walls");
assert(boss_d / 2 >= rotor_r + 2, "Boss narrower than the rotor: the sensors' legs need room");
assert(mag_r - sensor[2] / 2 - 0.15 >= sleeve_hole / 2 + 2, "Sensor pockets run into the bearing");
assert(mag_r + magnet[0] / 2 <= rotor_r - notch_depth - 1, "Magnet runs into the detent grooves");
assert(mag_gap <= magnet_gap_max, "Magnet too far from the sensors");
assert(2 * mag_r * sin(45) >= magnet[0] + sensor[0] + 4, "Magnet near two sensors at once");
// the sensors (at the positions + mag_a) clear of the detent block
for (i = [0 : 3]) let(a = pos_a(i) + mag_a, d = abs((a - detent_a + 540) % 360 - 180))
   assert((boss_d / 2 + 1) * sin(min(d, 90)) >= block_hw + sensor_legs_w / 2 + 1, "A sensor's legs run into the detent block");
assert(detent_spring_len - detent_spring_preload >= 6, "Detent spring too short");
assert(ax_screw_top - (z_key + key_len) >= ax_screw_in, "Handle screw too short: it holds in too little of the handle");
assert(ax_screw_top + 1.5 <= z_face + handle_lift + handle_h - 4, "Handle screw runs out of the handle's top");
assert(key_flat >= 3.3 / 2 + 2 && key_flat <= sleeve_d / 2 - 1, "Key's flat runs into the screw or does not key");
assert(hub_r >= sleeve_d / 2 + 3, "Handle's hub too thin round the key");
for (l = labels) let(b = label_box(l)) {
   assert(b[0] >= -body_w / 2 + 3 && b[2] <= body_w / 2 - 3 && ax_y + b[1] >= face_y[0] + 3 && ax_y + b[3] <= face_y[1] - 2,
          str(l[0][0], " label off the face"));
   assert(norm([max(0, abs(b[0] + b[2]) / 2 - (b[2] - b[0]) / 2), max(0, abs(b[1] + b[3]) / 2 - (b[3] - b[1]) / 2)]) >= label_r,
          str(l[0][0], " label under the handle's sweep"));
   for (m = labels) if (m != l) let(c = label_box(m))
      assert(b[2] + 2 <= c[0] || c[2] + 2 <= b[0] || b[3] + 2 <= c[1] || c[3] + 2 <= b[1], str(l[0][0], " label runs into ", m[0][0]));
}
assert(cross_l + cross_line / 2 <= label_r - 2, "The cross runs into the labels");
assert(off_r + off_size / 2 <= cross_l - 2 && 3 * char_w * off_size / 2 <= cross_w - cross_line, "OFF off the cross's arm");
assert(inlay_d <= face_t - 0.4, "Face too thin under the inlay");
for (d = screw_dots)
   assert(abs(d.x) + screw_dot[0] / 2 <= body_w / 2 - 3 && d.y - screw_dot[0] / 2 >= face_y[0] + 3 && d.y + screw_dot[0] / 2 <= face_y[1] - 2,
          "A placard screw off the face");

// --- Helpers ---
function polar(r, a) = [r * cos(a), r * sin(a)];

// round the handle's axis, seen from above (angles from +x towards +y)
module on_axis() {
   translate([0, ax_y, 0]) children();
}

// the Nano's own coordinates (lib/nano.inc.scad) under the deck: its
// component side down, its jack back (+y)
module on_nano() {
   translate([nano_x, nano_y, z_deck]) rotate([0, 180, 0]) children();
}

// the body's outline from above, its front corners rounded
module body_2d(y1 = body_y[1]) {
   hull() {
      for (s = [-1, 1]) translate([s * (body_w / 2 - corner_r), body_y[0] + corner_r]) circle(r = corner_r);
      translate([-body_w / 2, y1 - 1]) square([body_w, 1]);
   }
}

// --- Body ---
// The detent block, round the axis (its channel at detent_a)
module detent_block() {
   rotate(detent_a) translate([ch_r0, -block_hw, z_block]) cube([block_r1 - ch_r0, 2 * block_hw, z_deck - z_block + 0.01]);
}
module detent_channel() {
   rotate(detent_a) translate([ch_r0 - 1, 0, z_ch]) rotate([0, 90, 0]) cylinder(d = ball_ch, h = detent_end - ch_r0 + 1, $fn = 30);
}

// a sensor's pocket in the boss's bottom face at angle a, its legs' groove outwards
module sensor_pocket(a) {
   d = sensor[1] + sensor_slack;
   rotate(a) {
      translate([mag_r - sensor[2] / 2 - 0.15, -sensor[0] / 2 - 0.15, z_boss - 1]) cube([sensor[2] + 0.3, sensor[0] + 0.3, d + 1]);
      translate([mag_r, -sensor_legs_w / 2, z_boss - 1]) cube([boss_d / 2 - mag_r + 1, sensor_legs_w, d + 1]);
   }
}

module body() {
   difference() {
      union() {
         translate([0, 0, z_deck]) linear_extrude(deck_t) body_2d();
         translate([0, 0, -body_h]) linear_extrude(body_h) difference() {
            body_2d();
            offset(delta = -wall) body_2d();
         }
         on_axis() {
            translate([0, 0, z_boss]) cylinder(d = boss_d, h = boss_h + 0.01);
            detent_block();
         }
         for (b = bolts) translate([b.x, b.y, -bolt_boss[1]]) cylinder(d = bolt_boss[0], h = bolt_boss[1]);
         // the Nano's holder (lib/nano.inc.scad)
         on_nano() nano_holder();
      }
      on_axis() {
         translate([0, 0, z_boss - 1]) cylinder(d = sleeve_hole, h = boss_h + deck_t + 2);
         detent_channel();
         for (i = [0 : 3]) sensor_pocket(pos_a(i) + mag_a);
      }
      // the screws from the pedestal
      for (b = bolts) translate([b.x, b.y, -bolt_screw[0] + ped_floor - 1]) cylinder(d = pilot_d, h = bolt_screw[0], $fn = 24);
      // the Nano's keeper's screw; the USB cable's slot in the back wall, open at the bottom
      on_nano() nano_holder_holes();
      translate([nano_x, body_y[1] - wall - 1, 0]) {
         translate([-cable_slot / 2, 0, -body_h - 1]) cube([cable_slot, wall + 2, z_usb + body_h + 1]);
         translate([0, 0, z_usb]) rotate([-90, 0, 0]) cylinder(d = cable_slot, h = wall + 2, $fn = 24);
      }
      // version in the deck's underside, under the pedestal
      translate([-45, 20, z_deck - 1])
         linear_extrude(1 + gitrev_depth) mirror([1, 0]) text("{{gitrev}}", size = 4, halign = "center", valign = "center");
   }
}

// --- Face: the placard, printed front side up, glued onto the deck ---
module face_2d() {
   intersection() {
      body_2d();
      translate([-body_w, face_y[0] - 1]) square([2 * body_w, face_y[1] - face_y[0] + 1]);
   }
}
module face() {
   difference() {
      union() {
         linear_extrude(face_t) face_2d();
         for (d = screw_dots) translate([d.x, d.y, face_t - 0.01]) {
            cylinder(d = screw_dot[0], h = screw_dot[1] - 0.4 + 0.01, $fn = 24);
            translate([0, 0, screw_dot[1] - 0.4]) cylinder(d1 = screw_dot[0], d2 = screw_dot[0] - 1, h = 0.4, $fn = 24);
         }
      }
      on_axis() translate([0, 0, -1]) cylinder(d = sleeve_hole + 0.2, h = face_t + 2);
      translate([0, 0, face_t - inlay_d]) linear_extrude(inlay_d + 1) inlay_2d();
   }
}
// a text block, its anchor at the origin
module label_2d(b) {
   for (i = [0 : len(b[0]) - 1]) if (b[0][i] != "")
      translate([0, -line_y(b, i)]) text(b[0][i], size = b[1][i], font = font, halign = b[3]);
}
module labels_2d() {
   on_axis() for (b = labels) translate(b[2]) label_2d(b);
}
// an arm along +x and -x, its ends pointed
module cross_arm_2d() {
   l = cross_l;
   w = cross_w;
   polygon([[-l, 0], [-l + w, w], [l - w, w], [l, 0], [l - w, -w], [-l + w, -w]]);
}
module cross_2d() {
   cross_arm_2d();
   rotate(90) cross_arm_2d();
}
// the cross's line and OFF in its back arm (round the axis)
module inlay_2d() {
   on_axis() difference() {
      union() {
         difference() {
            offset(delta = cross_line / 2) cross_2d();
            offset(delta = -cross_line / 2) cross_2d();
         }
         translate([0, -off_r]) text("OFF", size = off_size, font = font, halign = "center", valign = "center");
      }
      circle(d = sleeve_hole + 0.2);
   }
}
// the white part: the labels standing out of the face, the cross and OFF in its top
module face_labels() {
   translate([0, 0, face_t]) linear_extrude(label_raise) labels_2d();
   translate([0, 0, face_t - inlay_d]) linear_extrude(inlay_d) inlay_2d();
}

// --- Rotor: its bottom at z = 0, the pointer along +x, the sleeve up ---
module rotor() {
   difference() {
      union() {
         rotate_extrude($fn = 120) polygon([[0, 0], [rotor_r, 0], [rotor_r, rotor_h - rotor_chamfer], [rotor_r - rotor_chamfer, rotor_h], [0, rotor_h]]);
         translate([0, 0, rotor_h - 0.01]) difference() {
            cylinder(d = sleeve_d, h = sleeve_len + 0.01);
            // the key's flat, on the tail's side, only above the face
            translate([-sleeve_d - key_flat, -sleeve_d, sleeve_len - key_len]) cube([sleeve_d, 2 * sleeve_d, key_len + 1]);
         }
      }
      // the detent grooves: one for each position (the ball stays at detent_a)
      for (i = [0 : 3]) rotate(detent_a - pos_a(i)) translate([notch_c, 0, -1]) cylinder(d = ball_d + 0.2, h = rotor_h + 2, $fn = 30);
      // the magnet's pocket in its top
      rotate(mag_a) translate([mag_r, 0, rotor_h - magnet[1] - mag_slack]) cylinder(d = magnet[0] + 0.2, h = magnet[1] + 1, $fn = 30);
      // the handle's screw up through it, its head sunk in the bottom
      translate([0, 0, -1]) cylinder(d = clear_d, h = rotor_h + sleeve_len + 2, $fn = 24);
      translate([0, 0, -1]) cylinder(d = ax_screw[1] + 0.6, h = ax_cb + 1, $fn = 30);
   }
}
module rotor_in_place(a) {
   on_axis() translate([0, 0, z_rb]) rotate(a) children();
}

// --- Handle: its bottom at z = 0, the pointer along +x ---
module handle_2d() {
   hull() {
      circle(r = hub_r);
      translate([tip - tip_w / 2, 0]) circle(d = tip_w);
   }
   hull() {
      circle(r = hub_r);
      translate([-tail + tail_w / 2, 0]) circle(d = tail_w);
   }
}
module handle() {
   difference() {
      intersection() {
         minkowski() {
            linear_extrude(handle_h - handle_r) offset(delta = -handle_r) handle_2d();
            sphere(r = handle_r, $fn = 16);
         }
         translate([-2 * tip, -2 * tip, 0]) cube([4 * tip, 4 * tip, handle_h]);
      }
      // the key's socket (the D), the screw's pilot over it
      translate([0, 0, -1]) intersection() {
         cylinder(d = sleeve_d + 2 * key_play, h = key_len - handle_lift + 1);
         translate([-key_flat - key_play, -sleeve_d, 0]) cube([2 * sleeve_d, 2 * sleeve_d, key_len + 2]);
      }
      cylinder(d = pilot_d, h = ax_screw_top - z_face - handle_lift + 1.5, $fn = 24);
   }
}
module handle_in_place(a) {
   on_axis() translate([0, 0, z_face + handle_lift]) rotate(a) children();
}

// --- View-only parts ---
c_body = "#1d1f22";
c_white = "#f4f4f4";
c_handle = "#a8a9ad";
c_rotor = "#d8d8d8";
c_steel = "#b9c0c8";
c_sensor = "#202020";
c_magnet = "#c0392b";
c_ped = "#3a3e44";

// the pedestal's lowest part over it, for the views (its body is pedestal/'s)
module pedestal_stub_part(h = 40) {
   color(c_ped, 0.6) difference() {
      translate([-ped_size.x / 2, 0, 0]) cube([ped_size.x, ped_size.y, h]);
      translate([-ped_size.x / 2 + 3, 5, ped_floor]) cube([ped_size.x - 6, ped_size.y, h]);
   }
}

module sensors_part() {
   on_axis() for (i = [0 : 3]) rotate(pos_a(i) + mag_a) {
      color(c_sensor) translate([mag_r - sensor[2] / 2, -sensor[0] / 2, z_boss + sensor_slack]) cube([sensor[2], sensor[0], sensor[1]]);
      // the legs out along the groove, bent down past the boss
      color(c_steel) for (d = [-1.27, 0, 1.27]) {
         translate([mag_r + sensor[2] / 2, d - 0.2, z_boss + sensor_slack + 0.6]) cube([boss_d / 2 + 1.5 - mag_r - sensor[2] / 2, 0.4, 0.4]);
         translate([boss_d / 2 + 1.1, d - 0.2, z_boss - 6]) cube([0.4, 0.4, 6 + sensor_slack + 1]);
      }
   }
}

module magnet_part(a = pos_a(view_pos)) {
   color(c_magnet) rotor_in_place(a) rotate(mag_a) translate([mag_r, 0, rotor_h - magnet[1] - mag_slack]) cylinder(d = magnet[0], h = magnet[1]);
}

module detent_part() {
   ball_c = notch_c;
   on_axis() rotate(detent_a) {
      color(c_steel) translate([ball_c, 0, z_ch]) sphere(d = ball_d, $fn = 30);
      len = detent_end - ball_c - ball_d / 2;
      color("#9aa3ad") translate([ball_c + ball_d / 2, 0, z_ch]) rotate([0, 90, 0])
         linear_extrude(height = len, twist = -360 * 6, slices = 120, convexity = 10)
            translate([(ball_d - 1 - 0.6) / 2, 0]) circle(d = 0.6, $fn = 8);
   }
}

module screws_part() {
   color(c_steel) {
      on_axis() translate([0, 0, z_rb + ax_cb - ax_screw[2]]) {
         cylinder(d = ax_screw[1], h = ax_screw[2]);
         cylinder(d = 3, h = ax_screw[2] + ax_screw[0]);
      }
      for (b = bolts) translate([b.x, b.y, -bolt_screw[0] + ped_floor]) {
         cylinder(d = 3, h = bolt_screw[0]);
         translate([0, 0, bolt_screw[0]]) cylinder(d = bolt_screw[1], h = bolt_screw[2]);
      }
   }
}

// the Nano in its holder, the keeper on it
module nano_view_part() {
   on_nano() nano_part();
   color(c_body) on_nano() nano_holder_keeper();
}
// the USB plug in the jack and its cable out through the back wall
module usb_cable_part() {
   y0 = nano_y + nano_board.y / 2 + nano_usb_out;
   color("#2a2a2a") {
      translate([nano_x - usb_plug.x / 2, y0, z_usb - usb_plug.y / 2]) cube([usb_plug.x, usb_plug.z, usb_plug.y]);
      translate([nano_x, y0 + usb_plug.z, z_usb]) rotate([-90, 0, 0]) cylinder(d = cable_d, h = body_y[1] - y0 - usb_plug.z + 40);
   }
}

// The pieces, each a part of the 3D view
module body_part() { color(c_body) render() body(); }
module face_part() {
   color(c_body) face();
   color(c_white) face_labels();
}
module handle_part(a = pos_a(view_pos)) { color(c_handle) handle_in_place(a) handle(); }
module rotor_part(a = pos_a(view_pos)) { color(c_rotor) rotor_in_place(a) rotor(); }

module assembled(pos = view_pos, stub = true) {
   if (stub) pedestal_stub_part();
   body_part();
   face_part();
   handle_part(pos_a(pos));
   rotor_part(pos_a(pos));
   magnet_part(pos_a(pos));
   detent_part();
   sensors_part();
   screws_part();
   nano_view_part();
   usb_cable_part();
}

// The frame's complete cockpit (frame/frame.scad) takes the fuel selector
// from here, in the pedestal's coordinates, the handle at BOTH
module cockpit_fuelselector() {
   assembled(1, stub = false);
}

// the four positions side by side, from above
module positions_view() {
   for (i = [0 : 3]) translate([i * (body_w + 20), 0, 0]) {
      body_part();
      face_part();
      handle_part(pos_a(i));
   }
}

// cut through the axis, seen from the right
module section_view(pos = view_pos) {
   a = pos_a(pos);
   module cut() { render() intersection() { children(); translate([-200, -200, -100]) cube([200, 400, 300]); } }
   color(c_ped, 0.6) cut() pedestal_stub_part();
   color(c_body) cut() body();
   color(c_body) cut() face();
   color(c_white) cut() face_labels();
   color(c_handle) cut() handle_in_place(a) handle();
   color(c_rotor) cut() rotor_in_place(a) rotor();
   detent_part();
   sensors_part();
   color(c_steel) cut() screws_part();
}

// from below: the rotor, the detent and the sensors in the open body
module below_view(pos = view_pos) {
   assembled(pos, stub = false);
}

module exploded_view(e = explode) {
   a = pos_a(view_pos);
   pedestal_stub_part();
   translate([0, 0, -e]) {
      body_part();
      sensors_part();
      detent_part();
   }
   translate([0, 0, -2 * e]) {
      nano_view_part();
      usb_cable_part();
   }
   translate([0, 0, e]) face_part();
   translate([0, 0, 2.5 * e]) handle_part(a);
   translate([0, 0, -3 * e]) {
      rotor_part(a);
      magnet_part(a);
   }
   translate([0, 0, -4.5 * e]) color(c_steel) on_axis() translate([0, 0, z_rb + ax_cb - ax_screw[2]]) {
      cylinder(d = ax_screw[1], h = ax_screw[2]);
      cylinder(d = 3, h = ax_screw[2] + ax_screw[0]);
   }
}

// Print places
rotate([180, 0, 0]) body(); // Make module body darkgrey
face(); // Make module face black
face_labels(); // Make module face_white
handle(); // Make module handle silver wall_loops=4 sparse_infill_density=40%
rotor(); // Make module rotor lightgrey wall_loops=4 sparse_infill_density=40%
nano_holder_keeper(print = true); // Make module nano_keeper

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view()
//body_part(); // Make part body 0,0,-40
//sensors_part(); // Make part hall_sensors 0,0,-40
//detent_part(); // Make part detent 0,0,-40
//face_part(); // Make part face 0,0,40
//handle_part(); // Make part handle 0,0,100
//rotor_part(); // Make part rotor 0,0,-120
//magnet_part(); // Make part magnet 0,0,-120
//screws_part(); // Make part screws 0,0,-180
//nano_view_part(); // Make part nano 0,0,-80
//usb_cable_part(); // Make part usb_cable 0,0,-80

//assembled(); // Make view main 50,0,-25
//assembled(); // Make view top 0,0,0
//positions_view(); // Make view positions 0,0,0
//section_view(); // Make view section 90,0,90
//below_view(); // Make view below 150,0,-20
//exploded_view(); // Make view exploded 105,0,-35
