// Parking brake: pull, turn down, and it stays set
//
// The 172's parking brake handle, hanging under the lower panel in line
// with the yoke column, between the knees (frame/: park_*). Stowed, the handle lies horizontal, pointing
// left, almost flush with the panel. To set the brake it is pulled out
// against a spring (pull), turned 90 degrees down to vertical and let go:
// the spring pulls it back a little (notch) into a notch, where it stays,
// still out by set_out. To release it, it is pulled out of the notch
// (notch, a little) and turned back left, and the spring pulls it in.
//
// Mechanism:
// - A 6 mm rod: the printed handle on its front end (its shape traced from
//   a photo of a 172's, handle_px: a round hub and a curved horn), a printed collar on
//   its back end. The rod turns and slides in the body's front wall, the
//   collar in the body's tube (the two bearings).
// - The gate: the collar's lug (an M3 screw through a slot in the tube
//   wall, self tapping into the collar, its tip pressing on the rod, so it
//   also clamps the collar on the rod) runs in an h shaped slot: straight
//   along the tube (the stowed slot, at the bottom), at the front end a
//   quarter turn round the tube, and from there a short notch back (the
//   set notch, at the right). A compression spring on the rod between the
//   front wall and the collar pushes the lug to the back end of a slot:
//   the stowed slot's end (in, stowed) or the notch's end (set). The
//   quarter turn is only open at the front, so the handle cannot turn
//   unless it is pulled out.
// - Set or not: a magnet in the collar's side comes over an A3144 hall
//   sensor in the tube wall only in the set position (the sensor at the
//   left, behind where the quarter turn is). Its legs run back along a
//   groove in the tube wall.
// - An Arduino Nano of its own (MobiFlight) reads it: 5 V, GND, its output
//   on D2 (nano_sensor_pin), so the parking brake is a switch to GND:
//   set = pressed. The Nano is in the shared holder (lib/nano.inc.scad:
//   dropped into a pocket, stops beside the plug and at the far end, a
//   keeper screwed down over its far end with one screw) under the top
//   plate, left of the tube, component side down, its USB jack back: the
//   sensor's three short wires go across under the plate, and the USB
//   cable leaves backwards under the bar to the powered USB hub. The
//   holder starts behind the left bolt, so a hex key still reaches it
//   from below, and a 45 degree lead-in under its front end lets the body
//   print on its front wall without supports. The plate reaches back over
//   the plug.
// - The body hangs under the frame's bottom bar, below the sheet (like
//   the real one, it is not part of the panel): a top plate under the bar
//   (two M5 up into its bottom slot, their heads under the plate), the
//   tube under it, and a front wall with the face glued onto it in the
//   sheet's front plane (a print of its own, its label white letters
//   standing out of it, face_white). It is open at the
//   bottom (the lug's head turns under the tube, the Nano drops into its
//   holder from below) and at the tube's back (spring and collar go in
//   from there).
//
// Coordinates, installed: x to the right (seen from the pilot), y
// backwards, z up; the rod's axis is x = z = 0, y = 0 the sheet's front
// plane (the face's front).
// Angles round the rod: from +x towards +z, counterclockwise seen from
// the pilot (0 right, 90 up, 180 left, 270 down).
//
// Prints: the body on its front wall, the face front side up (two
// colours: face_white in the same place, the label on its top layers), the
// handle on its side, the collar on its end, the Nano's keeper flat.
//
// Parts to buy (README.md): 6 mm rod (rod_len), compression spring
// (spring_*), A3144 hall sensor, 5 x 2 mm disc magnet (two 5 x 1),
// Arduino Nano and a mini USB cable to the powered USB hub, M3 screws: 1x
// M3x8 socket head (the lug), 1x M3x4 socket head (the handle), 1x M3x8
// button head self tapping (the Nano's keeper); 2x M5 button head +
// T-nuts (frame); glue (CA or double sided tape) for the face.
//
// Assembly (README.md): magnets, sensor and face glued in, spring, collar
// and rod into the tube, the lug through the gate, the body bolted under
// the bar, the handle onto the rod; the Nano into its holder from below,
// its keeper screwed on, the sensor's wires soldered to it, the USB cable
// plugged in.

$fn = 60;

include <stepper.inc.scad>
include <nano.inc.scad>
include <usb.inc.scad>

// Preview: pulled out by view_pull, turned by view_turn (0 stowed .. turn)
view_pull = 0;
view_turn = 0;
explode = 20;

// --- Travel ---
pull = 50;                   // pulled out this far to turn it (frame: park_pull)
notch = 8;                   // the set notch: pulled this far to turn it back
turn = 90;                   // from stowed (left) to set (down)
a_stow = 180;                // the handle's angle stowed: left
set_out = pull - notch;      // the handle stays out this far when set (frame: park_set_out)

// --- Frame (frame/frame.inc.scad) ---
sheet_t = 3;                 // sheet_t
axis_h = 15;                 // the rod under the bottom bar's bottom (frame: park_axis_h)
bar_slot_y = 10;             // the bottom bar's bottom slot behind the sheet's back (ext / 2)
m5_d = 5.3;
m5_head = [9.5, 2.8];        // button head: diameter, height
bolt_dx = 17;                // the two M5 from the axis (frame: park_bolt_dx)

// --- Rod ---
rod_d = 6;
rod_hole = 6.2;

// --- Spring, MEASURE: any compression spring that fits over the rod ---
spring_od = 10;
spring_wire = 0.8;
spring_free = 80;
spring_solid = 14;           // fully compressed

// --- Collar and lug ---
col_d = 14;
col_len = 14;
col_play = 0.2;              // radial, in the tube
lug_screw = [8, 5.5, 3];     // M3 socket head, MEASURE: length under the head, head diameter, height
lug_slot = 3.6;              // the slot's width (the M3's shank)
pilot_d = 2.8;               // M3 self tapping

// --- Body ---
plate_t = 5;                 // the top plate, under the bar
front_t = 5;                 // the face and the front wall behind it
body_w = 68;                 // wide enough for the Nano's holder left of the tube
web_w = 8;                   // over the tube, up to the plate
skin = 0.6;                  // tube wall left between the sensor and the collar

// --- Face: in front of the front wall, in the sheet's front plane ---
face = [-34, 38];            // x from, x to (frame: park_face_x); from the bar down to under the lug
face_r = 4;                  // its lower corners rounded
face_t = 1;                  // a print of its own, glued onto the front wall (the label on it)
label_raise = 0.6;           // the label out of its front (white: thick enough not to look grey)
font = "Liberation Sans:style=Bold";
label_size = 3;
label = ["PARK", "BRAKE"];
label_x = 26;                // the label's middle
label_z = 6.5;               // its first line's baseline over the axis
gitrev_depth = 0.4;

// --- Arduino Nano (lib/nano.inc.scad) under the top plate, left of the
// tube, component side down, its USB jack back ---
nano_sensor_pin = "D2";      // the sensor's output, low when set
nano_tube_gap = 1;           // the holder to the tube
nano_bolt_gap = 0.5;         // its lead-in behind the left bolt's head

// --- Handle ---
// Traced from a photo of a 172's handle: a short round hub on the rod's
// end and a horn on it, wide at the root (reaching past the hub's end
// towards the pilot and a little behind the axis), leaning towards the
// pilot and curving up to a rounded tip. handle_px is its side view in
// the photo's pixels: [out from the axis, towards the pilot from the hub's
// back]; handle_len scales it.
handle_len = 100;            // the axis to its tip
handle_px = [[25, 13], [40, 28], [90, 58], [160, 88], [240, 113], [300, 124], [322, 129],
             [335, 133], [342, 143], [340, 154], [332, 164], [322, 168], [280, 159],
             [180, 141], [80, 124], [0, 113], [-25, 110], [-38, 102], [-42, 88],
             [-38, 70], [-25, 58], [0, 45], [15, 25]];
hs = handle_len / max([for (p = handle_px) p.x]);   // mm per pixel
hub_r = 25 * hs;             // the round hub on the rod
hub_len = 60 * hs;           // along the rod
hub_gap = 1;                 // stowed, the hub's back in front of the face
handle_t = 12;               // its thickness (across the horn, tangential); the hub is rounder
handle_r = 3;                // its edges rounded
rod_in_hub = 95 * hs;        // the rod into the handle, past the hub into the horn's root
hub_screw_v = 85 * hs;       // the screw from behind the axis, where the root reaches furthest
hub_back = 40 * hs;          // the root behind the axis there
hub_screw = [4, 5.5, 3];     // M3x4 socket head, MEASURE: length, head diameter, height

// --- Derived ---
bore = col_d + 2 * col_play;
tip_r = rod_d / 2;                            // the lug screw's tip on the rod
head_r0 = tip_r + lug_screw[0];               // under its head
tube_r = head_r0 - 0.5;                       // the tube's outside
head_r1 = head_r0 + lug_screw[2];
y_b0 = 0;                                     // the face's front (the sheet's front plane)
y_f = y_b0 + face_t;                          // the body's front, behind the face
y_wall = y_b0 + front_t;                      // the front wall's back, the spring's seat
spring_rest = spring_solid + 1 + pull;        // the spring stowed (and pulled out: spring_solid + 1)
y_cf = y_wall + spring_rest;                  // the collar's front, stowed
y_lug = y_cf + col_len / 2;                   // the lug (and the magnet), stowed
y_full = y_lug - pull;                        // the lug pulled out: the quarter turn
y_set = y_full + notch;                       // the lug set
y_b1 = y_cf + col_len + 1;                    // the tube's (and the body's) back
a_lug = a_stow + 90;                          // the lug stowed: down; set: right
a_mag = a_lug + 180;                          // the magnet stowed: up; set: left
a_sensor = a_mag + turn;
bolt_y = sheet_t + bar_slot_y;
face_z0 = -head_r1;                           // the face's bottom: down to the lug's head, stowed
y_hub = -hub_gap;                             // the hub's back, stowed
rod_in_col = col_len - 2;
rod_len = ceil(y_cf + rod_in_col - (y_hub - rod_in_hub));
spring_id = spring_od - 2 * spring_wire;
function arc(len, r) = len / r * 180 / PI;
z_pl = axis_h - plate_t;                      // the plate's underside, the holder's surface
nano_lead = nano_holder_wall_h;               // the 45 degree lead-in under the holder's front end
nano_x = -(tube_r + nano_tube_gap + nano_rail_hw);   // the board's middle
nano_y = bolt_y + m5_head[0] / 2 + nano_bolt_gap + nano_lead - nano_holder_y0;
nano_y0 = nano_y + nano_holder_y0;            // the holder's front end
nano_jack_y = nano_y + nano_board.y / 2 + nano_usb_out;
usb_z = z_pl - nano_top_h - nano_usb.y / 2;   // the jack's axis
y_pl1 = max(y_b1, ceil(nano_y + nano_holder_plug_box[3]));   // the plate's back, over the plug

echo(park_size = [body_w, y_pl1 - y_b0, axis_h - face_z0], park_axis_h = axis_h, park_pull = pull,
     park_set_out = set_out, park_face_x = face, park_bolt_dx = bolt_dx, park_handle = handle_len,
     rod_len = rod_len, spring_preload = spring_free - spring_rest);

// --- Checks ---
assert(spring_id >= rod_d + 0.5 && spring_od <= bore - 1, "Spring does not fit over the rod or in the tube");
assert(spring_free >= spring_rest + 3, "Spring too short: it does not hold the handle in");
assert(tube_r - bore / 2 >= 2.5, "Tube wall too thin round the gate");
assert(col_d / 2 - tip_r >= 3.5, "Lug screw holds in too little of the collar");
assert(col_d / 2 - magnet[1] - 0.2 - rod_hole / 2 >= 1.2, "Magnet pocket runs into the rod");
assert(notch >= magnet[0] + 2, "Set notch too short: the sensor sees the magnet while it turns");
assert(notch >= lug_slot + 2 && pull >= notch + lug_slot + 2, "Notch or pull too short for the lug");
assert(y_full - lug_slot / 2 >= y_wall + 2, "Gate runs into the front wall");
assert(y_full - lug_screw[1] / 2 >= bolt_y + m5_head[0] / 2 + 1, "Lug head runs under the plate's bolts");
assert(bolt_y - m5_head[0] / 2 >= y_wall + 1, "Plate bolts' heads run into the front wall");
assert(bolt_dx - m5_head[0] / 2 >= tube_r + 1 && bolt_dx + m5_head[0] / 2 <= body_w / 2,
       "Plate bolts run into the tube (no hex key from below) or off the plate");
assert(axis_h - plate_t >= 0 && axis_h - plate_t <= tube_r, "Tube not on the plate");
assert(axis_h - plate_t - m5_head[1] >= lug_screw[1] / 2 + 1, "Lug head (set, right) runs into the plate's bolt heads");
assert(face[0] <= -body_w / 2 && face[1] >= body_w / 2, "Face narrower than the body");
assert(hub_back >= tip_r + hub_screw[0] - 0.5 + hub_screw[2] + 0.5, "Handle screw's head sticks out of the horn's root");
assert(handle_t - rod_hole >= 5, "Hub wall too thin round the rod");
assert(113 * hs - rod_in_hub >= 3, "Rod too close to the horn's front");
assert(hub_screw_v + pilot_d / 2 + 1 <= rod_in_hub && hub_screw_v - (hub_screw[1] + 0.7) / 2 >= hub_len,
       "Handle screw misses the rod or runs into the hub");
assert(label_z + label_size <= axis_h - 1, "Label runs into the bar");
assert(-nano_x + nano_rail_hw <= body_w / 2, "The Nano's holder runs off the plate's left edge");
assert(nano_x + nano_rail_hw <= -tube_r - 0.5, "The Nano's holder runs into the tube");
assert(nano_y0 - nano_lead >= bolt_y + m5_head[0] / 2, "The Nano's holder over the left bolt (no hex key from below)");
assert(plate_t >= nano_holder_surface, "The plate too thin for the Nano's keeper's screw");
assert(usb_plug.x <= nano_holder_plug.x, "The USB plug wider than the Nano's holder takes");
assert(nano_x + usb_plug.x / 2 <= -tube_r - 0.5, "The USB plug runs into the tube");
assert(z_pl - nano_holder_h >= face_z0, "The Nano hangs below the face");
assert(label_x + 9 <= face[1] - 1 && label_x - 9 >= hub_r + 2, "Label off the face or behind the handle's hub");

// --- Helpers ---

// Rod coordinates (the axis along z, backwards; angles from +x towards
// +y) to installed ones (x, z): local (u, v, w) -> (u, w, v)
module ax() {
   multmatrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]) children();
}

// A radial cylinder at angle a and y, from r0 to r1
module radial(a, y, r0, r1, d) {
   ax() translate([0, 0, y]) rotate([0, 0, a]) rotate([0, 90, 0])
      translate([0, 0, r0]) cylinder(d = d, h = r1 - r0, $fn = 24);
}

// The lug's slot through the tube wall, from (a0, y0) to (a1, y1)
module slot(a0, y0, a1, y1) {
   r0 = bore / 2 - 0.5;
   r1 = tube_r + 0.5;
   n = max(1, ceil(abs(a1 - a0) / 5));
   for (i = [0 : n - 1])
      hull() {
         radial(a0 + (a1 - a0) * i / n, y0 + (y1 - y0) * i / n, r0, r1, lug_slot);
         radial(a0 + (a1 - a0) * (i + 1) / n, y0 + (y1 - y0) * (i + 1) / n, r0, r1, lug_slot);
      }
}

// --- Parts ---

// The body: top plate, front wall (the face in front of it), the tube with the gate, the web over it
module body() {
   difference() {
      union() {
         translate([-body_w / 2, y_f, z_pl]) cube([body_w, y_pl1 - y_f, plate_t]);
         rotate([90, 0, 0]) translate([0, 0, -y_wall]) linear_extrude(y_wall - y_f) face_2d();
         ax() translate([0, 0, y_f]) cylinder(r = tube_r, h = y_b1 - y_f, $fn = 90);
         translate([-web_w / 2, y_f, 0]) cube([web_w, y_b1 - y_f, axis_h]);
         // the Nano's holder and the lead-in under its front end
         on_nano() nano_holder();
         nano_lead_in();
      }
      on_nano() nano_holder_holes();
      // rod, collar
      ax() translate([0, 0, y_b0 - 1]) cylinder(d = rod_hole, h = front_t + 2);
      ax() translate([0, 0, y_wall]) cylinder(d = bore, h = y_b1, $fn = 90);
      // the gate: stowed slot, quarter turn, set notch
      slot(a_lug, y_lug, a_lug, y_full);
      slot(a_lug, y_full, a_lug + turn, y_full);
      slot(a_lug + turn, y_full, a_lug + turn, y_set);
      // the sensor, flat face in, its legs back in a groove
      sensor_cut();
      // the plate's bolts up into the bar, their heads under it
      for (s = [-1, 1]) translate([s * bolt_dx, bolt_y, axis_h - plate_t - 1]) cylinder(d = m5_d, h = plate_t + 2);
      // version under the plate's back end
      translate([body_w / 2 - 5, (y_wall + y_b1) / 2, axis_h - plate_t - 1 + gitrev_depth])
         linear_extrude(1) mirror([1, 0]) rotate(90) text("{{gitrev}}", size = 3, halign = "center", valign = "center");
   }
}

// The Nano's own coordinates (lib/nano.inc.scad) under the plate: its
// surface the plate's underside, the component side down, the jack back
module on_nano() {
   translate([nano_x, nano_y, z_pl]) rotate([0, 180, 0]) children();
}

// A 45 degree wedge under the holder's front end (the body prints on its
// front wall, so the holder's walls and seat stand on it)
module nano_lead_in() {
   hull() {
      translate([nano_x - nano_rail_hw, nano_y0 - 0.01, z_pl - nano_lead]) cube([2 * nano_rail_hw, 0.01, nano_lead + 0.01]);
      translate([nano_x - nano_rail_hw, nano_y0 - nano_lead, z_pl - 0.01]) cube([2 * nano_rail_hw, 0.01, 0.02]);
   }
}

module sensor_cut() {
   r_face = bore / 2 + skin;
   ax() translate([0, 0, y_set]) rotate([0, 0, a_sensor]) {
      translate([r_face, -sensor[0] / 2 - 0.15, -sensor[2] / 2 - 0.15])
         cube([tube_r, sensor[0] + 0.3, sensor[2] + 0.3]);
      translate([r_face + 0.3, -sensor_legs_w / 2, 0])
         cube([tube_r, sensor_legs_w, y_b1]);
   }
}

// The collar, its front at z = 0, the lug's pilot at +x, the magnet's pocket at -x
module collar() {
   difference() {
      cylinder(d = col_d, h = col_len);
      translate([0, 0, -1]) cylinder(d = rod_hole, h = rod_in_col + 1);
      translate([0, 0, col_len / 2]) rotate([0, 90, 0]) cylinder(d = pilot_d, h = col_d, $fn = 24);
      translate([0, 0, col_len / 2]) rotate([0, -90, 0])
         translate([0, 0, col_d / 2 - magnet[1] - 0.2]) cylinder(d = magnet[0] + 0.2, h = magnet[1] + 1, $fn = 30);
   }
}

// The collar in place, the lug at angle a, pulled out by p
module collar_in_place(p, a) {
   ax() translate([0, 0, y_cf - p]) rotate([0, 0, a]) children();
}

// The face (x, z), from the bar down, its lower corners rounded
module face_2d() {
   hull() {
      translate([face[0], axis_h - 1]) square([face[1] - face[0], 1]);
      for (x = [face[0] + face_r, face[1] - face_r]) translate([x, face_z0 + face_r]) circle(r = face_r);
   }
}

module label_2d() {
   for (i = [0 : len(label) - 1])
      translate([label_x, label_z - i * (label_size + 1.6)])
         text(label[i], size = label_size, font = font, halign = "center");
}

// The face, glued onto the front wall
module face() {
   difference() {
      rotate([90, 0, 0]) translate([0, 0, -y_f]) linear_extrude(face_t) face_2d();
      ax() translate([0, 0, y_b0 - 1]) cylinder(d = rod_hole, h = face_t + 2);
   }
}

// The label, white, standing out of the face's front
module face_labels() {
   translate([0, y_b0 - label_raise, 0]) rotate([-90, 0, 0]) mirror([0, 1, 0])
      linear_extrude(label_raise) label_2d();
}

// The handle in its own coordinates: x out along the horn, y towards the
// pilot from the hub's back, z across (its thickness, from 0); the rod
// along y at x = 0, z = handle_t / 2
module handle_2d() {
   scale(hs) polygon(handle_px);
}

module handle() {
   difference() {
      union() {
         translate([0, 0, handle_r])
            minkowski() {
               linear_extrude(handle_t - 2 * handle_r) offset(delta = -handle_r) handle_2d();
               sphere(r = handle_r, $fn = 16);
            }
         // the hub, round but for a flat on the print bed (down, stowed)
         intersection() {
            translate([0, 0, handle_t / 2]) rotate([-90, 0, 0]) {
               cylinder(r1 = hub_r - 0.8, r2 = hub_r, h = 0.81);
               translate([0, 0, 0.8]) cylinder(r = hub_r, h = hub_len - 0.8);
            }
            translate([-hub_r - 1, -1, 0]) cube([2 * hub_r + 2, hub_len + 2, handle_t + 2 * hub_r]);
         }
      }
      // rod, blind
      translate([0, -1, handle_t / 2]) rotate([-90, 0, 0]) cylinder(d = rod_hole, h = rod_in_hub + 1);
      // its screw from behind the axis, the head sunk
      translate([0, hub_screw_v, handle_t / 2]) rotate([0, -90, 0]) {
         cylinder(d = pilot_d, h = hub_back + 1, $fn = 24);
         translate([0, 0, tip_r + hub_screw[0] - 0.5]) cylinder(d = hub_screw[1] + 0.7, h = hub_back, $fn = 24);
      }
   }
}

// The handle in place: pulled out by p, at angle a
module handle_in_place(p, a) {
   c = cos(a);
   s = sin(a);
   multmatrix([[c, 0, s, 0], [0, -1, 0, y_hub - p], [s, 0, -c, 0], [0, 0, 0, 1]])
      translate([0, 0, -handle_t / 2]) children();
}

// --- Views ---

c_body = "#1d1f22";
c_white = "#f4f4f4";
c_handle = "#1d1f22";
c_collar = "#f5a030";
c_steel = "#b9c0c8";
c_spring = "#9aa3ad";
c_sensor = "#202020";
c_magnet = "#c0392b";
c_bar = "#c3c9d0";

// The bottom bar over it (the sheet in front of the bar ends at its bottom, not shown)
module bar_part() {
   x0 = face[0] - 25;
   w = face[1] - face[0] + 50;
   color(c_bar) translate([x0, sheet_t, axis_h]) cube([w, 20, 20]);
   color(c_steel) for (s = [-1, 1]) translate([s * bolt_dx, bolt_y, axis_h - plate_t - m5_head[1]]) cylinder(d = m5_head[0], h = m5_head[1]);
}

module spring_part(p) {
   len = spring_rest - p;
   turns = 10;
   color(c_spring)
      ax() translate([0, 0, y_wall])
         linear_extrude(height = len, twist = -360 * turns, slices = turns * 20, convexity = 10)
            translate([(spring_od - spring_wire) / 2, 0]) circle(d = spring_wire, $fn = 8);
}

module lug_part(p, a) {
   color(c_steel) {
      radial(a, y_lug - p, tip_r, head_r0, 3);
      radial(a, y_lug - p, head_r0, head_r1, lug_screw[1]);
   }
}

module sensor_part() {
   ax() translate([0, 0, y_set]) rotate([0, 0, a_sensor]) {
      color(c_sensor) translate([bore / 2 + skin, -sensor[0] / 2, -sensor[2] / 2]) cube([sensor[1], sensor[0], sensor[2]]);
      color(c_steel) for (d = [-1.27, 0, 1.27]) translate([bore / 2 + skin + 0.6, d - 0.2, sensor[2] / 2]) cube([0.4, 0.4, 14]);
   }
}

// The Nano and its keeper
module nano_view_part() {
   on_nano() nano_part();
   on_nano() color(c_body) nano_holder_keeper();
}

// The USB plug in the jack and the cable back under the bar
module usb_cable_part() {
   color("#202020") {
      translate([nano_x - usb_plug.x / 2, nano_jack_y, usb_z - usb_plug.y / 2]) cube([usb_plug.x, usb_plug.z, usb_plug.y]);
      translate([nano_x, nano_jack_y + usb_plug.z, usb_z]) rotate([-90, 0, 0]) cylinder(d = cable_d, h = 40);
   }
}

// The sensor's three wires from its legs (at the groove's end) to the Nano
module wires_part() {
   r = bore / 2 + skin + 0.8;                  // the legs, left of the axis
   y = y_set + sensor[2] / 2 + 14;             // their ends
   pins = [["5V", "analog", "#d03030"], ["GND", "analog", "#202020"], [nano_sensor_pin, "digital", "#f0f0f0"]];
   for (i = [0 : 2]) let(p = nano_pin(pins[i][0], pins[i][1]), a = [-r, y, 1.27 * (1 - i)],
                         b = [nano_x - p.x, nano_y + p.y, z_pl - nano_top_h - 1.5], m = [(a.x + b.x) / 2, (a.y + b.y) / 2, b.z])
      color(pins[i][2]) {
         hull() { translate(a) sphere(d = 1, $fn = 8); translate(m) sphere(d = 1, $fn = 8); }
         hull() { translate(m) sphere(d = 1, $fn = 8); translate(b) sphere(d = 1, $fn = 8); }
      }
}

module electronics_part() {
   nano_view_part();
   wires_part();
}

// Pulled out by p, turned by t (0 .. turn)
module moving_parts(p, t) {
   a = a_lug + t;
   handle_part(p, t);
   rod_part(p);
   collar_part(p, a);
   lug_part(p, a);
   spring_part(p);
}

// The pieces, each a part of the 3D view
module body_part() { color(c_body) body(); }

module face_part() {
   color(c_body) face();
   color(c_white) face_labels();
}

module handle_part(p = 0, t = 0) {
   color(c_handle) handle_in_place(p, a_stow + t) handle();
}

module rod_part(p = 0) {
   color(c_steel) ax() translate([0, 0, y_hub - p - rod_in_hub]) cylinder(d = rod_d, h = rod_len);
}

// the collar with its magnet
module collar_part(p = 0, a = a_lug) {
   color(c_collar) collar_in_place(p, a) collar();
   color(c_magnet) collar_in_place(p, a) translate([0, 0, col_len / 2]) rotate([0, -90, 0])
      translate([0, 0, col_d / 2 - magnet[1]]) cylinder(d = magnet[0], h = magnet[1]);
}

module assembled(p = view_pull, t = view_turn, bar = true) {
   if (bar) bar_part();
   color(c_body) body();
   color(c_body) face();
   color(c_white) face_labels();
   sensor_part();
   electronics_part();
   usb_cable_part();
   moving_parts(p, t);
}

// The handle's three states side by side: stowed, pulled out and turned, set
module states_view() {
   for (i = [0 : 2])
      translate([i * 110, 0, 0]) {
         bar_part();
         color(c_body) body();
         color(c_body) face();
         color(c_white) face_labels();
         moving_parts([0, pull, set_out][i], [0, turn, turn][i]);
      }
}

// Cut along the axis: the spring, the collar and the lug in the gate
module section_view(p = 0, t = 0) {
   intersection() {
      union() { assembled(p, t); }
      translate([-100, -100, -100]) cube([200, 300, 100]);
   }
}

// From below: the gate's h in the tube
module gate_view(p = set_out, t = turn) {
   color(c_body) body();
   sensor_part();
   electronics_part();
   usb_cable_part();
   moving_parts(p, t);
}

module exploded_view(e = explode) {
   color(c_body) body();
   translate([0, -e, 0]) {
      color(c_body) face();
      color(c_white) face_labels();
   }
   sensor_part();
   translate([0, 0, -1.5 * e]) electronics_part();
   translate([0, 1.5 * e, -1.5 * e]) usb_cable_part();
   color(c_handle) translate([0, -3.5 * e, 0]) handle_in_place(0, a_stow) handle();
   color(c_steel) ax() translate([0, 0, y_hub - rod_in_hub - e]) cylinder(d = rod_d, h = rod_len);
   translate([0, 3 * e, 0]) {
      color(c_collar) collar_in_place(0, a_lug) collar();
      translate([0, 0, e]) lug_part(0, a_lug);
   }
   translate([0, 1.5 * e, 0]) spring_part(0);
}

// The frame's complete cockpit (frame/frame.scad) takes the parking brake
// from here, installed, stowed or set
module cockpit_parkbrake(set = false) {
   color(c_body) body();
   color(c_body) face();
   color(c_white) face_labels();
   nano_view_part();
   usb_cable_part();
   moving_parts(set ? set_out : 0, set ? turn : 0);
}

rotate([90, 0, 0]) translate([0, -y_f, 0]) body(); // Make module body darkgrey petg wall_loops=4 sparse_infill_density=40%
rotate([-90, 0, 0]) face(); // Make module face darkgrey
rotate([-90, 0, 0]) face_labels(); // Make module face_white
handle(); // Make module handle wall_loops=4 sparse_infill_density=40%
collar(); // Make module collar petg wall_loops=4 sparse_infill_density=100%
nano_holder_keeper(print = true); // Make module nano_keeper

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view()
//body_part(); // Make part body 0,0,0
//face_part(); // Make part face 0,-20,0
//sensor_part(); // Make part hall_sensor 0,0,0
//handle_part(); // Make part handle 0,-70,0
//rod_part(); // Make part rod 0,-20,0
//spring_part(0); // Make part spring 0,30,0
//collar_part(); // Make part collar 0,60,0
//lug_part(0, a_lug); // Make part lug_screw 0,60,20
//electronics_part(); // Make part nano 0,0,-30
//usb_cable_part(); // Make part usb_cable 0,30,-30

//assembled(); // Make view main 70,0,-35
//states_view(); // Make view states 90,0,0
//assembled(set_out, turn); // Make view set 70,0,-35
//section_view(); // Make view section 90,0,90
//gate_view(); // Make view gate 180,0,90
//exploded_view(); // Make view exploded 60,0,35
