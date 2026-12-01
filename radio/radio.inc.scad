// Radio stack basics, shared by the units of the radio stack
//
// The stack is the KMA 26 audio panel (kma26.scad), two KX155 NAV/COM
// units (kx155.scad) and the KT 76C transponder (kt76c.scad), top to
// bottom, stacked without gaps like in the real panel.
// All units are unit_w wide, as wide as the KX155 has to be for its 7
// segment digits; each has its real height. They go through
// one cut-out in the cockpit sheet (frame/). Each unit's face has a flange on
// its left and right ends only (none at the top and bottom, where the units
// meet), with two M3 screws in each flange onto the sheet, nuts behind it.
// Stacked units' bodies touch: the cut-out is as high as the stack.
//
// Coordinates are the cockpit's: x to the pilot's right, y backwards (into
// the panel), z up. A unit's front plate starts at y=0 and is plate_t
// thick, its front layer (the face: the lettering, smaller holes) is in
// front of it (y from -face_t to 0), the body goes back from it; all one
// print, front side down, the lettering a white inlay in the first layers. x goes from 0 (the face's left
// end) to unit_w, z from 0 (its bottom) to the unit's height (unit_h for
// the KX155).

// --- Unit ---
unit_w = 224;                // every unit, the KX155's width (kx155.scad checks it)
unit_h = 50.8;               // KX155 face height, 2.00"
plate_t = 2;                 // printed plate behind the front layer
face_t = 1;                  // the body's front layer (the face)
flange_w = 9;                // face beyond the body, left and right
wall = 2;                    // body walls
corner_r = 1;                // face corners
mount_d = 3.3;               // M3
mount_inset = 4.5;           // mount hole center to the face's end and its top/bottom
mount_nut_r = 3.2;           // M3 nut, across the corners / 2, behind the sheet
sheet_cut_clear = 1;         // sheet cut-out beyond the bodies, left and right (frame/)

// --- 7 segment digits, MEASURE (0.28" 3 digit, common cathode, e.g. LDT-N2804RI) ---
dig_n = 3;                   // digits per module
dig_pitch = 7.5;             // digit to digit
dig_mod = [22.5, 6.1, 10];   // module: width (x), depth (y, without pins), height (z)
dig_char_h = 7;              // lit digit height (0.28")
filter_t = 2;                // red transparent acrylic behind the windows
board_t = 1.6;               // perfboard

// --- Parts the units share, MEASURE ---
tact = [6, 3.5, 1.5];        // tactile switch 6 x 6: body square, body height, button above the body
drv_board = [32, 32];        // MAX7219 8x8 matrix kit board: x, y (lying on the floor)
drv_high = 14;               // the parts on it, above the board

// --- Arduino Nano (lib/nano.inc.scad: the board, its pinout, its holder) ---
// Every unit has its own, running MobiFlight, with a USB cable out of the
// open back to the powered USB hub (README.md, Connections); along y, the
// USB jack at the back end
include <nano.inc.scad>
// The USB cable, tied onto a tie post beside the logic board where the
// Nano sits on one (lib/usb.inc.scad); a Nano of its own is in lib's holder
include <usb.inc.scad>
nano_high = 14;              // MEASURE: on a logic board: female header, board, USB jack

// --- CD74HC4067 breakout, MEASURE ---
mux_board = [41, 18];
// Its pins, in holes of 2.54 mm: C0..C15 in a row along one long edge,
// the control row along the other mux_rows holes away, its first pin
// mux_ctl_dx holes along from C0 (guesses)
mux_rows = 6;
mux_ctl = ["SIG", "S3", "S2", "S1", "S0", "EN", "VCC", "GND"];
mux_ctl_dx = 4;

// --- Rotary switch, MEASURE (1 pole 12 way, RS26 type; the bushing and
// nut are guesses) ---
// KT 76C function selector, KMA 26 mic selector. The one ordered: 28.5 mm
// across its clips, 38 mm from the shaft's tip to the pins' ends, the
// shaft 5.9 mm (knurled) 11 mm out of the bushing; a stop washer under
// the nut sets the positions, a peg on the body's front locates it in a
// pocket in the plate's back (rot_peg_pocket)
rot_bush = [9.5, 9];         // threaded bushing: diameter, length from the mounting face
rot_nut = [14, 2.4];         // its nut: across flats, thickness
rot_body = [28.5, 38 - 11 - rot_bush[1]];   // body: diameter, depth behind the mounting face (with the pins)
rot_shaft = [6, rot_bush[1] + 11];          // diameter, length from the mounting face
rot_peg = [2.5, 2];          // locating peg: diameter, height over the body's front
rot_peg_r = [10.5, 13];      // its distance from the axis, somewhere in here: the pocket is a slot over it
rot_peg_a = 90;              // the pocket's direction, degrees clockwise from up (the units keep their lettering out of its way)
rot_step = 30;               // degrees per position

// --- 3 mm LED, MEASURE ---
led = [3, 3.8, 5.3];         // diameter, flange diameter, height over the board

// --- Printing ---
fit = 0.3;
pilot_d = 2.8;               // M3 self tapping
boss_d = 5.6;
rail = [3, 5, 1];            // driver board rails: width, height, groove depth
drv_over = 1;                // driver board edge in the groove
rib_w = 0.8;                 // knob ribs
rib_depth = 0.6;
bore_play = 0.15;            // D bore
crush = [0.3, 0.45];         // round bores: oversize, crush ribs reaching this far in

// --- Lettering: a second colour (white), inlays flush with the front ---
label_depth = 0.6;           // white filament: thick enough not to look grey
assert(label_depth <= face_t - 0.4, "Lettering too deep for the face");
font = "Liberation Sans:style=Bold";
label_size = 2.4;
label_bold = 0.1;            // strokes this much wider each side: the font's thinnest
                             // (~0.4 mm) are a 0.4 nozzle's single line, ~0.6 prints
gitrev_depth = 0.4;

// --- View colors ---
c_face = "#1e1f22";
c_plate = "#3d7bd9";
c_label = "#f4f4f4";
c_knob = "#141516";
c_filter = "#5a0a0a";
c_lit = "#ff3a1a";
c_board = "#2f7d4a";
c_part = "#2a2b2e";
c_steel = "#b9c0c8";

assert(mount_inset + mount_nut_r + 0.3 <= flange_w - sheet_cut_clear,
       "Mount nuts do not sit on the sheet, make flange_w wider");
assert(mount_d / 2 + 1.2 <= mount_inset, "Mount holes too close to the face edge");
assert(abs(dig_mod.x - dig_n * dig_pitch) < 0.5, "Digit modules do not butt into an even row");

// Mount holes of a unit w wide and h high: [x, z], two in each end flange
function unit_holes(w, h = unit_h) =
   [for (x = [mount_inset, w - mount_inset], z = [mount_inset, h - mount_inset]) [x, z]];

// Nut across the flats -> across the corners
function corners(af) = af / cos(30);

// Face outline in x/z
module unit_face_2d(w, h = unit_h) {
   offset(r = corner_r) offset(delta = -corner_r)
      square([w, h]);
}

module mount_holes_2d(w, h = unit_h) {
   for (p = unit_holes(w, h))
      translate(p)
         circle(d = mount_d, $fn = 24);
}

// Lettering (2D) in the font, label_bold thicker, spaced out so the gaps
// between letters stay as they were (K X, the tightest pair, needs 0.45); every
// inlay, its pocket and the stencils take it, so they stay the same shape
module label_text(t, size, halign = "left", valign = "baseline") {
   offset(delta = label_bold)
      text(t, size = size, font = font, halign = halign, valign = valign,
           spacing = 1 + 2 * label_bold / (0.45 * size));
}

// Extrudes a 2D shape in x/z (z as the 2D y) from y0 to y0 + t
// The face's lettering (its children, 2D) as an inlay label_depth deep
// from the face's front; over: that much further out (to cut its pocket)
module face_inlay(over = 0) {
   ext_y(-face_t - over, label_depth + over)
      children();
}

module ext_y(y0, t) {
   translate([0, y0 + t, 0])
      rotate([90, 0, 0])
         linear_extrude(t)
            children();
}

// The rotary switch's locating peg pocket, a radial slot blind in the
// plate's back (and a little into the face), the axis at [x, z]
rot_peg_depth = rot_peg[1] + 0.3;
module rot_peg_pocket_2d(x, z) {
   translate([x, z]) rotate(-rot_peg_a)
      hull() for (r = rot_peg_r) translate([0, r]) circle(d = rot_peg[0] + 2 * fit, $fn = 24);
}
module rot_peg_pocket(x, z) {
   ext_y(plate_t - rot_peg_depth, rot_peg_depth + 0.01) rot_peg_pocket_2d(x, z);
}
// Its box on the face [x0, z0, x1, z1]: the lettering stays off it
function rot_peg_box(x, z) =
   let (e = [for (r = rot_peg_r) [x + r * sin(rot_peg_a), z + r * cos(rot_peg_a)]], h = rot_peg[0] / 2 + fit)
      [min(e[0].x, e[1].x) - h, min(e[0].y, e[1].y) - h, max(e[0].x, e[1].x) + h, max(e[0].y, e[1].y) + h];
assert(rot_peg_depth <= plate_t + face_t - 0.6, "Rotary switch peg pocket leaves the face too thin");
assert(rot_peg_r[1] + rot_peg[0] / 2 <= rot_body[0] / 2, "Rotary switch peg off its body");

// Room for the rotary switch's body behind the plate, the axis at [x, z]:
// cut from the unit's back, the walls give way where it comes near them
rot_gap = 0.3;
module rot_clearance(x, z) {
   translate([x, plate_t - 0.01, z]) rotate([-90, 0, 0])
      cylinder(d = rot_body[0] + 2 * rot_gap, h = rot_body[1] + 0.5, $fn = 64);
}
// The thinnest the floor or the top wall is left there (unit height h)
function rot_wall_left(z, h) = min(wall, z - rot_body[0] / 2 - rot_gap, h - z - rot_body[0] / 2 - rot_gap);

// Pan head screw from the front, head at y=0, shank to +y
module mount_screw(len) {
   color(c_steel)
      rotate([-90, 0, 0]) {
         translate([0, 0, -1.8]) cylinder(d = 5.6, h = 1.8, $fn = 24);
         cylinder(d = 3, h = len, $fn = 16);
      }
}

// A perfboard screwed onto bosses: M2 self tapping, through a grid hole
// drilled out (pb_drill), its pan head (pb_head) and its boss (pb_boss_d)
// over the board, so the 4 holes beside it stay free (CLAUDE.md, Perfboards)
pb_drill = 2.4;
pb_head = 3.8;
pb_boss_d = 4.5;
pb_pilot = 2.1;

// Boss on the plate back, up to y1, with a pilot hole
module boss(x, z, y1, d = boss_d, pilot = pilot_d) {
   translate([x, plate_t - 0.01, z])
      rotate([-90, 0, 0])
         difference() {
            cylinder(d = d, h = y1 - plate_t + 0.01, $fn = 32);
            translate([0, 0, 2])
               cylinder(d = pilot, h = y1, $fn = 24);
         }
}

// Version, engraved into the back of the plate at x, z (on a flange)
module gitrev_cut(x, z) {
   translate([x, plate_t + 0.01, z])
      rotate([90, 0, 0])
         linear_extrude(gitrev_depth + 0.01)
            mirror([1, 0])
               rotate([0, 0, 90])
                  text("{{gitrev}}", size = 3, halign = "center", valign = "center");
}

// Ribbed round knob body along +z, back at z=0, front chamfered
module knob_body(d, len, ribs, skirt = [0, 0], ch = 1) {
   difference() {
      rotate_extrude($fn = 96)
         polygon(concat(
            skirt[0] > 0 ? [[0, 0], [skirt[0] / 2, 0], [skirt[0] / 2, skirt[1]], [d / 2, skirt[1] + (skirt[0] - d) / 2]]
                         : [[0, 0], [d / 2, 0]],
            [[d / 2, len - ch], [d / 2 - ch, len], [0, len]]));
      for (i = [0 : ribs - 1])
         rotate([0, 0, i * 360 / ribs])
            translate([d / 2, 0, skirt[1] + (skirt[0] > 0 ? (skirt[0] - d) / 2 : 0) + 0.5])
               rotate([0, 0, 45])
                  cube([rib_w, rib_w, len], center = false);
   }
}

// Round bore with three crush ribs, from z=z0, depth long
module crush_bore(d, z0, depth) {
   translate([0, 0, z0])
      difference() {
         cylinder(d = d + crush[0], h = depth, $fn = 48);
         for (a = [0, 120, 240])
            rotate([0, 0, a])
               translate([d / 2 - crush[1] / 2 + crush[0] / 2, -0.4, -1])
                  cube([crush[1] + 1, 0.8, depth + 2]);
      }
}

// Recesses in a knob's back for the nut and the bushing
module recesses(nut, bush) {
   translate([0, 0, -1]) cylinder(d = nut[0], h = nut[1] + 1, $fn = 6);
   translate([0, 0, -1]) cylinder(d = bush[0], h = bush[1] + 1, $fn = 48);
}

// --- View-only parts ---

// One 7 segment digit, c is "0".."9" or " ", dp: the point after it
seg_on = ["abcdef", "bc", "abdeg", "abcdg", "bcfg", "acdfg", "acdefg", "abc", "abcdefg", "abcdfg"];
module digit_2d(c, dp = false) {
   w = 3.8; h = dig_char_h; t = 0.9;
   segs = c == " " ? "" : seg_on[ord(c) - ord("0")];
   rects = [["a", [-w / 2, h / 2 - t, w, t]], ["d", [-w / 2, -h / 2, w, t]], ["g", [-w / 2, -t / 2, w, t]],
            ["f", [-w / 2, 0.2, t, h / 2 - 0.2]], ["e", [-w / 2, -h / 2, t, h / 2 - 0.2]],
            ["b", [w / 2 - t, 0.2, t, h / 2 - 0.2]], ["c", [w / 2 - t, -h / 2, t, h / 2 - 0.2]]];
   multmatrix([[1, 0.1, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0]]) {
      for (r = rects)
         if (len([for (k = segs) if (k == r[0]) 1]) > 0)
            translate([r[1][0], r[1][1]]) square([r[1][2], r[1][3]]);
      if (dp)
         translate([w / 2 + 1, -h / 2 + 0.45]) circle(d = 0.9, $fn = 12);
   }
}

// A 3 digit module's body, front at y=0, left end at x=0, centered on z=0
module digit_module_part() {
   color(c_part)
      translate([0.1, 0, -dig_mod.z / 2])
         cube([dig_mod.x - 0.2, dig_mod.y, dig_mod.z]);
}

// MAX7219 kit board without the matrix, board's bottom left front corner at 0
module driver_board_part() {
   color("#c23b30") cube([drv_board.x, drv_board.y, board_t]);
   color(c_part) translate([drv_board.x / 2 - 7.6, 4, board_t]) cube([15.2, 31.8 - 8, 4]);
   color("#202020")
      for (dx = [3, drv_board.x - 5.5])
         translate([dx, 4, board_t]) cube([2.5, 20.3, 8.5]);
}

// A Nano of its own in lib's holder on the floor (lib/nano.inc.scad:
// dropped in from above, its far end clamped by the keeper, one screw),
// the jack stops' back at y1 (the open back), centered on x = cx. On a pad
// where the floor is thinner than the keeper's screw needs.
unit_nano_pad = max(0, nano_holder_surface - wall);
unit_nano_z = wall + unit_nano_pad;                   // the holder's surface
unit_nano_top = unit_nano_z + nano_holder_h;          // the Nano with its holder, its top
// its footprint on the floor: [x0, y0, x1, y1]
function unit_nano_box(cx, y1) = [cx + nano_holder_box[0], y1 - nano_rail_end + nano_holder_box[1], cx + nano_holder_box[2], y1];

module on_unit_nano(cx, y1) {
   translate([cx, y1 - nano_rail_end, unit_nano_z]) children();
}

module unit_nano_holder(cx, y1) {
   b = unit_nano_box(cx, y1);
   if (unit_nano_pad > 0) translate([b[0], b[1], wall - 0.01]) cube([b[2] - b[0], b[3] - b[1], unit_nano_pad + 0.01]);
   on_unit_nano(cx, y1) nano_holder();
}

// its keeper's pilot hole, in the body's difference
module unit_nano_holes(cx, y1) {
   on_unit_nano(cx, y1) nano_holder_holes();
}

// The Nano in its holder with the keeper (view only)
module unit_nano_part(cx, y1) {
   on_unit_nano(cx, y1) {
      nano_part();
      color(c_plate) nano_holder_keeper();
   }
}

// Tactile switch, the button's top at y=0, pressed along +y, centered on x/z
module tact_part() {
   color(c_part) translate([-tact.x / 2, tact.z, -tact.x / 2]) cube([tact.x, tact.y, tact.x]);
   color("#3a3a3a") rotate([-90, 0, 0]) cylinder(d = 3.5, h = tact.z + 0.1, $fn = 24);
}
