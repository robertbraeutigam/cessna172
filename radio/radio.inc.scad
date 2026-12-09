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
// thick, the face (the lettering, smaller holes) is in front of it (y from
// -face_t to 0), the body goes back from it. The body is printed front side
// down; the face is a print of its own, front side up, its lettering white
// letters standing label_raise out of its front (a second colour on its top
// layers: small letters print there, not on the bed), clamped onto the
// plate by the mount screws and the nuts of what goes through it. x goes
// from 0 (the face's left end) to unit_w, z from 0 (its bottom) to the
// unit's height (unit_h for the KX155).

// --- Unit ---
unit_w = 224;                // every unit, the KX155's width (kx155.scad checks it)
unit_h = 50.8;               // KX155 face height, 2.00"
plate_t = 2;                 // printed plate behind the front layer
face_t = 1;                  // the face, a print of its own in front of the plate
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
// Its 12 pins, MEASURE (a guess: the usual 3 digit pinout): two rows of 6,
// dig_rows holes apart, pin 1 at the bottom left seen from the front,
// 1..6 along the bottom, 7..12 back along the top; segments A..G, DP and
// the digits' cathodes 1..3 (left to right), "" not connected
dig_rows = 3;
dig_pinout = ["E", "D", "DP", "C", "G", "", "B", "3", "2", "F", "A", "1"];
board_t = 1.6;               // perfboard

// --- Parts the units share, MEASURE ---
tact = [6, 3.5, 1.5];        // tactile switch 6 x 6: body square, body height, button above the body
drv_board = [32, 32];        // MAX7219 8x8 matrix kit board: x, y (lying on the floor)
drv_high = 14;               // the parts on it, above the board

// --- Arduino Nano (lib/nano.inc.scad: the board, its pinout, its holder) ---
// Every unit has its own, running MobiFlight, with a USB cable out of the
// back panel to the powered USB hub (README.md, Connections); along y, the
// USB jack at the back end
include <nano.inc.scad>
// The USB cable (lib/usb.inc.scad): its plug through the back panel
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
// pocket in the plate's back (rot_peg_pocket); the peg's place fitted to the received switch
rot_bush = [9.5, 9];         // threaded bushing: diameter, length from the mounting face
rot_nut = [14, 2.4];         // its nut: across flats, thickness
rot_body = [28.5, 38 - 11 - rot_bush[1]];   // body: diameter, depth behind the mounting face (with the pins)
rot_shaft = [6, rot_bush[1] + 11];          // diameter, length from the mounting face
rot_peg = [2.5, 2];          // locating peg: diameter, height over the body's front
rot_peg_r = [8.5, 11];       // its distance from the axis, somewhere in here: the pocket is a slot over it (fitted: the
                             // peg sat about 1 mm inside the first slot's 10.5..13, the slot is moved in 2 mm)
rot_peg_a = 90;              // the pocket's direction, degrees clockwise from up (the units keep their lettering out of its way)
rot_step = 30;               // degrees per position

// --- 3 mm LED, MEASURE ---
led = [3, 3.8, 5.3];         // diameter, flange diameter, height over the board

// --- Printing ---
fit = 0.3;
pilot_d = 2.8;               // M3 self tapping
boss_d = 5.6;
rail = [4.6, 5];             // driver and logic board rails: width, height
rail_lip = 1.6;              // a rail's lip over its board
drv_over = 1;                // a board's edge in its rail's slot
rib_w = 0.8;                 // knob ribs
rib_depth = 0.6;
bore_play = 0.15;            // D bore
crush = [0.3, 0.45];         // round bores: oversize, crush ribs reaching this far in

// --- Lettering: a second colour (white) ---
// On the faces raised, label_raise out of the front (printed on top); on
// the button caps and knobs inlaid, label_depth deep and flush with their
// front (printed front side down, so their letters are at least
// btn_text_min high: the KMA 26's, the smallest that print there)
label_raise = 0.6;           // white filament: thick enough not to look grey
label_depth = 0.6;
btn_text_min = 2.6;
font = "Liberation Sans:style=Bold";
label_size = 2.4;
label_bold = 0.1;            // strokes this much wider each side: the font's thinnest
                             // (~0.4 mm) are a 0.4 nozzle's single line, ~0.6 prints
gitrev_depth = 0.4;

// --- View colors ---
c_face = "#1d1f22";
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

// The face's lettering (its children, 2D), standing label_raise out of the
// face's front
module face_raised() {
   ext_y(-face_t - label_raise, label_raise)
      children();
}

// Extrudes a 2D shape in x/z (z as the 2D y) from y0 to y0 + t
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

// --- 16 mm pots (the KX155's and KMA 26's volume pots), from the
// WH148 type's drawing ---
// Seen from the front with the pins down, the anti-rotation tab is at 9
// o'clock: a lug bent forward out of the pot's front plate, in a pocket
// through the plate's back and a little into the face's back
// (pot_tab_pocket; the lettering stays off it, pot_tab_box). The three
// pins come down out of a block under the body; they are bent 90 degrees
// backwards at their shoulders and the jumper wires soldered on there.
pot_tab = [7.8, 1.2, 2.8, 2];   // inner edge from the axis, thick (radial), wide, out of the mounting face
pot_tab_a = 270;                // its direction, degrees clockwise from up, seen from the front
pot_tab_rc = pot_tab[0] + pot_tab[1] / 2;     // its middle from the axis
pot_pins = [12.5, 5, 3.8, 4, 0.8];   // shoulders below the axis, pitch, behind the mounting face, length, thick
pot_block = 14.5;               // the pins' block under the body: width
pot_tab_depth = pot_tab[3] + 0.3;
module pot_tab_pocket_2d(x, z) {
   translate([x, z]) rotate(-pot_tab_a) translate([0, pot_tab_rc])
      square([pot_tab[2] + 2 * fit, pot_tab[1] + 2 * fit], center = true);
}
module pot_tab_pocket(x, z) {
   ext_y(plate_t - pot_tab_depth, pot_tab_depth + 0.01) pot_tab_pocket_2d(x, z);
}
// Its box on the face [x0, z0, x1, z1]
function pot_tab_box(x, z) =
   let (c = [x + pot_tab_rc * sin(pot_tab_a), z + pot_tab_rc * cos(pot_tab_a)],
        h = [abs(cos(pot_tab_a)) * pot_tab[2] + abs(sin(pot_tab_a)) * pot_tab[1],
             abs(sin(pot_tab_a)) * pot_tab[2] + abs(cos(pot_tab_a)) * pot_tab[1]] / 2 + [fit, fit])
      [c.x - h.x, c.y - h.y, c.x + h.x, c.y + h.y];
// Its lowest point, the pins bent back under the block, below the axis
pot_low = pot_pins[0] + pot_pins[4];
// The tab and the block with the bent pins in the views, the axis at [x, z]
module pot_tab_part(x, z) {
   translate([x, plate_t, z]) {
      rotate([0, pot_tab_a, 0]) translate([0, 0, pot_tab_rc])
         translate([-pot_tab[2] / 2, -pot_tab[3], -pot_tab[1] / 2]) cube([pot_tab[2], pot_tab[3] + 0.01, pot_tab[1]]);
      translate([-pot_block / 2, 0, -pot_pins[0]]) cube([pot_block, pot_pins[2] + 1.5, pot_pins[0]]);
      for (i = [-1 : 1])
         translate([i * pot_pins[1] - 0.4, pot_pins[2] - pot_pins[4] / 2, -pot_low]) cube([0.8, pot_pins[3], pot_pins[4]]);
   }
}
assert(pot_tab_depth <= plate_t + face_t - 0.6, "Pot tab pocket leaves the face too thin");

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

// --- Board rails ---
// A group of boards side by side in rails on the floor, g = [x of its
// first rail, pitch (rail to rail), boards, y of the boards' front edge,
// y of their back edge]. A rail is a block on the floor, from the front
// stop (a bar across the rails in front of the boards) to the back; the
// slot for a board's edge is cut into its inner side (both sides between
// two boards), its outer side closes it: the ledge under the board, the
// lip over it and the side hang together.
rail_slot = drv_over + fit;                           // the slot's depth into the rail
rail_board_z = wall + rail.y - rail_lip - board_t;    // a board's bottom
assert(rail.x - 2 * rail_slot >= 1.6, "A rail between two boards is too thin between its slots");
assert(rail_board_z - fit - wall >= 1, "The rails' ledge under the boards is too thin");
function rail_x(g, i) = g[0] + i * g[1];
function rail_board_x0(g, i) = rail_x(g, i) + rail.x + fit - drv_over;   // board i's left edge
module board_rails(g, y1) {
   for (i = [0 : g[2]])
      translate([rail_x(g, i), g[3] - 2, wall - 0.01])
         cube([rail.x, y1 - g[3] + 2, rail.y + 0.01]);
   translate([g[0], g[3] - 2, wall - 0.01])
      cube([g[2] * g[1] + rail.x, 2, rail.y + 0.01]);
}
// in the body's difference
module board_slots(g, y1) {
   for (i = [0 : g[2]], s = [-1, 1])
      if ((s < 0 && i > 0) || (s > 0 && i < g[2]))
         translate([s > 0 ? rail_x(g, i) + rail.x - rail_slot : rail_x(g, i) - 0.01, g[3], rail_board_z - fit])
            cube([rail_slot + 0.01, y1 - g[3] + 1, board_t + 2 * fit]);
}

// --- Back panel ---
// A print of its own (its outside on the bed) closing the unit's back
// (y1, the walls' end), as large as the body behind the flanges. Four M3
// self tapping screws into bosses: the top corners, and at the bottom
// the ends of the outer rails (the boss on the rail, its inner face
// flush with the rail's, so the boards still slide in), each boss
// chamfered 45 degrees towards its wall for printing the body front
// down. A lip inside the top wall, vent slots over the rails' bosses, a
// slot for the USB plug (threaded through before it is plugged in), and
// on its inside a stop bar on the floor between each board's rails up to
// the board's back edge: the boards cannot leave their rails backwards
// (the front stop holds them forwards), a pull on the cable unplugs it.
back_t = 2.5;
back_boss = 6.5;             // square
back_boss_len = 8;           // along y
back_hole = 3.3;
back_lip = [1.6, 3];         // inside the top wall: thickness, depth
usb_clear = 0.5;             // the USB plug to its slot
vent = [2, 5];               // vent slots: width, pitch
vent_margin = 2;
back_x = [flange_w, unit_w - flange_w];
back_in = [flange_w + wall, unit_w - flange_w - wall];
stop_top = rail_board_z + board_t + 1;
// The screw places [x, z]: the top corners of a unit h high, the end of
// group g's left (side 0) or right (side 1) rail
function back_corners(h) = [[back_in[0] + back_boss / 2, h - wall - back_boss / 2], [back_in[1] - back_boss / 2, h - wall - back_boss / 2]];
function rail_screw(g, side) = [side == 0 ? rail_x(g, 0) + rail.x - back_boss / 2 : rail_x(g, g[2]) + back_boss / 2, wall + rail.y + back_boss / 2];
// The stop bars of group g: [x0, x1, y0] (from y0 to the panel)
function rail_stops(g) = [for (i = [0 : g[2] - 1]) [rail_x(g, i) + rail.x + fit, rail_x(g, i + 1) - fit, g[4] + fit]];
// A boss on the body, the screw at p, from the floor (low) or the top
// wall (high) of a unit h high
module back_boss_body(p, h, y1) {
   low = p.y < h / 2;
   z0 = low ? wall - 0.01 : p.y - back_boss / 2;
   z1 = low ? p.y + back_boss / 2 : h - wall + 0.01;
   hull() {
      translate([p.x - back_boss / 2, y1 - back_boss_len, z0]) cube([back_boss, back_boss_len, z1 - z0]);
      translate([p.x - back_boss / 2, y1 - back_boss_len - 1.2 * (z1 - z0), low ? z0 : z1 - 0.01]) cube([back_boss, 0.01, 0.01]);
   }
}
// its pilot hole, in the body's difference
module back_boss_hole(p, y1) {
   translate([p.x, y1 + 0.01, p.y]) rotate([90, 0, 0]) cylinder(d = pilot_d, h = back_boss_len - 1, $fn = 24);
}
function usb_box(u) = [u.x - usb_plug.x / 2 - usb_clear, u.y - usb_plug.y / 2 - usb_clear, u.x + usb_plug.x / 2 + usb_clear, u.y + usb_plug.y / 2 + usb_clear];
// The vent slots [x, z0, z1] of a unit h high, its USB plug's middle at
// u: over the bottom bosses and the stop bars, under the lip, between
// the top bosses, none beside the USB slot
function back_vents(h, u) =
   let (za = max(wall + rail.y + back_boss, stop_top) + vent_margin, zb = h - wall - fit - back_lip[0] - vent_margin,
        xa = back_in[0] + back_boss + vent_margin, xb = back_in[1] - back_boss - vent_margin, b = usb_box(u),
        n = floor((xb - xa - vent.x) / vent.y), x0 = (xa + xb - n * vent.y - vent.x) / 2)
      [for (k = [0 : n]) let (x = x0 + k * vent.y)
         if (x + vent.x <= b[0] - vent_margin || x >= b[2] + vent_margin || b[3] + vent_margin <= za || b[1] - vent_margin >= zb)
            [x, za, zb]];
// The panel of a unit h high, as installed (from y1 back): screws [[x,
// z]], the USB plug's middle u [x, z], stop bars (rail_stops)
module back_panel(h, y1, screws, u, stops) {
   b = usb_box(u);
   difference() {
      union() {
         translate([back_x[0], y1, 0]) cube([back_x[1] - back_x[0], back_t, h]);
         translate([back_in[0] + back_boss + fit, y1 - back_lip[1], h - wall - fit - back_lip[0]])
            cube([back_in[1] - back_in[0] - 2 * (back_boss + fit), back_lip[1] + 0.01, back_lip[0]]);
         for (s = stops)
            translate([s[0], s[2], wall + fit]) cube([s[1] - s[0], y1 - s[2] + 0.01, stop_top - wall - fit]);
      }
      for (p = screws)
         translate([p.x, y1 - 1, p.y]) rotate([-90, 0, 0]) cylinder(d = back_hole, h = back_t + 2, $fn = 24);
      translate([b[0], y1 - 1, b[1]]) cube([b[2] - b[0], back_t + 2, b[3] - b[1]]);
      for (v = back_vents(h, u))
         translate([v[0], y1 - 1, v[1]]) cube([vent.x, back_t + 2, v[2] - v[1]]);
   }
}
// Its checks: the USB slot on the panel, clear of the walls and the screws
module back_checks(name, h, screws, u) {
   b = usb_box(u);
   assert(b[1] >= wall + 0.5 && b[3] <= h - wall - fit - back_lip[0] - 0.5 && b[0] >= back_in[0] && b[2] <= back_in[1], str(name, ": the USB slot is off the back panel"));
   for (p = screws)
      assert(p.x + back_hole / 2 + 1 <= b[0] || p.x - back_hole / 2 - 1 >= b[2] || p.y + back_hole / 2 + 1 <= b[1] || p.y - back_hole / 2 - 1 >= b[3],
             str(name, ": a back panel screw is in the USB slot"));
   assert(len(back_vents(h, u)) > 0, str(name, ": no vents"));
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
      if (ribs > 0) for (i = [0 : ribs - 1])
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
// the jack stops' back at y1 (the back panel), centered on x = cx. On a pad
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

// --- Perfboards (CLAUDE.md, Perfboards) ---
// Each perfboard on its 2.54 mm grid, holes [column, row] from its first
// hole: parts are lists [type, label, centre (holes), pins [[hole, net]],
// pin 1 (a DIP's), body size (mm, else the type's), colour] (net "" a leg
// with nothing on it). A net runs from pin to pin, each to the nearest one
// already joined: a solder bridge (or tinned wire) on the back where the
// two holes are in a line at most 3 apart with nothing between, else an
// insulated wire on the back. A jumper wire leaves a front board at the
// first pin of each of its jumper nets, soldered on there, its plug onto
// the pin of that name (a logic board header, a driver's socket).
pb = 2.54;                   // the hole pitch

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
// Part bodies on the board, [x0, y0, x1, y1] in holes (a header pin's is
// its Dupont plug)
function pb_body(p) =
   let (s = len(p) > 5 && p[5] != undef ? p[5] : p[0] == "tact" ? [tact.x, tact.x] : p[0] == "led3" ? [led[1], led[1]]
          : p[0] == "pin" ? [pb, pb] : p[0] == "nano" ? nano_board : p[0] == "mux" ? mux_board
          : p[0] == "dig" ? [dig_mod.x, dig_mod.z] : [0, 0])
      [p[2].x - s.x / pb / 2, p[2].y - s.y / pb / 2, p[2].x + s.x / pb / 2, p[2].y + s.y / pb / 2];
function pb_apart(a, b) = a[2] <= b[0] + 0.001 || b[2] <= a[0] + 0.001 || a[3] <= b[1] + 0.001 || b[3] <= a[1] + 0.001;


// Parts on a board, from positions (mm, on the grid g) or holes:
// A tactile switch: the diagonal legs are the switch (the others are
// joined to them inside); top left the signal, bottom right GND
function tact_on(g, label, p, gnd = "GND") = ["tact", label, pb_c(g, p),
   [[pb_h(g, p + [-1.5, 1] * pb), label], [pb_h(g, p + [1.5, -1] * pb), gnd],
    [pb_h(g, p + [1.5, 1] * pb), ""], [pb_h(g, p + [-1.5, -1] * pb), ""]]];
// An LED, leads along x: anode left (net "<label> LED"), cathode (GND) right
// (vertical: leads along y, the anode at the top)
function led_on(g, type, label, p, size = undef, colour = "#c01010", vertical = false) =
   let (d = vertical ? [0, -pb / 2] : [pb / 2, 0])
   [type, label, pb_c(g, p), [[pb_h(g, p - d), str(label, " LED")], [pb_h(g, p + d), "GND"]], undef, size, colour];
// A DIP 16 from above, h its front left pin: up, pins 1..8 in its back
// row (pin 1 at the right), else in its front row (pin 1 at the left);
// pins k and 17 - k face each other. socket: in a DIP socket (wider);
// along_y: all of it turned 90 degrees about h (its rows along y, the
// "back" row 3 left of the "front")
function dip_on(label, h, nets, up, socket = false, along_y = false) =
   let (r = function (v) along_y ? [-v.y, v.x] : v, s = [8 * pb, 3 * pb + (socket ? 2.5 : -0.9)])
   ["dip", label, h + r([3.5, 1.5]),
    [for (j = [0 : 7]) each up ? [[h + r([j, 3]), nets[7 - j]], [h + r([j, 0]), nets[8 + j]]]
                               : [[h + r([j, 0]), nets[j]], [h + r([j, 3]), nets[15 - j]]]],
    up ? h + r([7, 3]) : h, along_y ? [s.y, s.x] : s];
// A 7 segment module, its middle at p (mm, between two holes): pre the
// segment nets' prefix ("SEG " gives "SEG A"), digits its 3 digits' nets
// (left to right, "" unwired), dp: its decimal points wired
function dig_on(g, label, p, pre, digits, dp = false) = ["dig", label, pb_c(g, p),
   [for (k = [0 : 11])
      let (f = dig_pinout[k], h = pb_h(g, p + [(k < 6 ? k - 2.5 : 2.5 - (k - 6)) * pb, (k < 6 ? -1 : 1) * dig_rows / 2 * pb]))
         [h, f == "" ? "" : f == "1" || f == "2" || f == "3" ? digits[ord(f) - 49] : f == "DP" && !dp ? "" : str(pre, f)]]];
// A header pin (dest: where its jumper goes)
function pin_on(h, net, dest) = ["pin", dest, h, [[h, net]]];
// The Nano on female headers, its middle at hole c, the jack towards +y:
// nets [[pin name, net]] (GND: the analog row's)
function nano_on(c, nets) =
   let (f = function (name, analog) analog || name != "GND"
                ? let (m = [for (n = nets) if (n[0] == name) n[1]]) len(m) ? m[0] : "" : "")
   ["nano", "Nano", c,
    [for (k = [0 : nano_row_pins - 1]) each
       [[c + [3, 7 - k], f(nano_digital_row[k], false)], [c + [-3, 7 - k], f(nano_analog_row[k], true)]]]];
// The mux breakout, C0 at hole h: channel nets C0..C15, the control row's
// [[name, net]] (EN to GND, VCC 5V unless given); along_y: turned 90
// degrees, the channels up along y, the control row a column left of them
function mux_on(h, ch, ctl, along_y = false) =
   let (f = function (n) let (m = [for (c = ctl) if (c[0] == n) c[1]]) len(m) ? m[0] : n == "EN" ? "GND" : n == "VCC" ? "5V" : n,
        r = function (v) along_y ? [-v.y, v.x] : v)
   ["mux", "CD74HC4067", h + r([7.5, mux_rows / 2]),
    concat([for (k = [0 : 15]) [h + r([k, 0]), k < len(ch) ? ch[k] : ""]],
           [for (j = [0 : 7]) [h + r([mux_ctl_dx + j, mux_rows]), f(mux_ctl[j])]]),
    along_y, along_y ? [mux_board.y, mux_board.x] : mux_board];

// --- Board checks ---
// Links [[hole, hole]] that must be solder bridges: both holes a pin on
// the same net, in a line, at most 3 apart, no used hole between
module pb_bridge_checks(name, parts, links) {
   for (l = links)
      let (n = [for (p = parts, q = p[3]) if (q[0] == l[0]) q[1]], m = [for (p = parts, q = p[3]) if (q[0] == l[1]) q[1]])
         assert(len(n) == 1 && len(m) == 1 && n[0] != "" && n[0] == m[0] && pb_bridge(parts, l), str(name, ": ", l[0], " and ", l[1], " are not bridged"));
}
module pb_checks(name, parts, g, edge_cols = 0) {
   hs = pb_holes(parts);
   for (i = [0 : len(hs) - 1]) {
      assert(hs[i].x >= edge_cols && hs[i].x < g[1] - edge_cols && hs[i].y >= 0 && hs[i].y < g[2], str(name, ": hole ", hs[i], " off the grid"));
      for (j = [0 : i - 1]) if (i > 0) assert(hs[i] != hs[j], str(name, ": hole ", hs[i], " used twice"));
   }
   for (i = [0 : len(parts) - 1], j = [0 : len(parts) - 1])
      if (i < j) assert(pb_apart(pb_body(parts[i]), pb_body(parts[j])), str(name, ": ", parts[i][1], " runs into ", parts[j][1]));
}
function pb_inside(p, r) = p.x >= r[0] && p.x <= r[2] && p.y >= r[1] && p.y <= r[3];
// No pin in a board's cut corners (their pads, 0.9, clear of the cut)
module pb_cut_checks(name, g, parts, cut) {
   for (h = pb_holes(parts), c = cut)
      assert(!pb_inside(pb_pos(g, h), c + [-0.9, -0.9, 0.9, 0.9]), str(name, ": the pin at ", h, " is off the board"));
}
// The parts' pins are on the grid (a front board's face is laid out on it)
module pb_on_grid(name, g, parts) {
   for (p = parts, q = p[3])
      let (c = pb_c(g, pb_pos(g, q[0])))
         assert(norm(c - q[0]) < 0.01, str(name, ": ", p[1], " is off the grid"));
}
// Screws (holes): in a grid hole, the 4 beside it free (the head behind,
// the boss in front), the boss clear of every part, far enough from the
// board's edges rect [x0, y0, x1, y1]
module pb_screw_checks(name, g, parts, screws, rect) {
   for (s = screws) {
      for (h = pb_holes(parts))
         assert(norm(h - s) > 1, str(name, ": the screw at ", s, " is on or beside a pin"));
      for (p = parts)
         assert(pb_apart(pb_body(p), [s.x, s.y, s.x, s.y] + [-1, -1, 1, 1] * pb_boss_d / 2 / pb), str(name, ": the screw's boss at ", s, " runs into ", p[1]));
      assert(s.x == round(s.x) && s.y == round(s.y) && s.x >= 0 && s.x < g[1] && s.y >= 0 && s.y < g[2], str(name, ": the screw at ", s, " is not in a grid hole"));
      let (p = pb_pos(g, s))
         assert(min(p.x - rect[0], rect[2] - p.x, p.y - rect[1], rect[3] - p.y) >= pb_drill / 2 + 1.5, str(name, ": the screw at ", s, " is too close to the edge"));
   }
}

// --- Board pieces and holders ---
// No board is bigger than a perfboard sheet: a longer front board is cut
// into pieces through free hole columns (snapped: the half holes of both
// edges make one column again, so the grid, and every part under its
// place on the face, runs on). Pieces with buttons are screwed from the
// front (M2 self tapping, through drilled out grid holes, into pilots)
// onto a printed holder behind them: ribs [x0, x1, z0, z1, notched]
// touching the board's back where it has no pins, a wire's notch at the
// board where wires cross a notched rib (z middles), beams [x0, x1, z0,
// z1, standoff] joining them, standing off the board for its solder (0:
// touching it, under no pins; the jumper wires leave between them). The
// holder goes onto bosses on the plate with the board (mounts: M2 from
// the back, the heads in counterbores), so a press on a button bends the
// holder, not the thin board.
pb_sheet = [90, 70];         // the perfboards bought: every board is cut from one
hd_clear = 1.8;              // holder to a pin's hole (its solder joint)
hd_notch = [4.5, 3.0];       // a wire's notch in a rib, at the board: height, depth
hd_standoff = 4;             // a beam behind the board's solder
hd_pad = 4;                  // under a mount screw's head (counterbored from the back)
hd_head = [3.8, 1.6];        // M2 pan head: diameter, height
hd_screw = 6;                // M2 self tapping from the front, through a piece into a rib
hd_mount_screw = 10;         // M2 self tapping from the back, through the holder and the board into a boss

// The holder, installed: y from y0 (the board's back) to y1, pilots for
// the front screws [[x, z]], mounts [[x, z]]
module pb_holder(y0, y1, ribs, beams, notches, pilots, mounts) {
   difference() {
      union() {
         for (r = ribs)
            translate([r[0], y0, r[2]]) cube([r[1] - r[0], y1 - y0, r[3] - r[2]]);
         for (b = beams)
            translate([b[0], y0 + b[4], b[2]]) cube([b[1] - b[0], y1 - y0 - b[4], b[3] - b[2]]);
      }
      for (r = ribs) if (r[4]) for (z = notches)
         translate([r[0] - 0.01, y0 - 1, z - hd_notch.x / 2]) cube([r[1] - r[0] + 0.02, hd_notch.y + 1, hd_notch.x]);
      for (p = pilots)
         translate([p.x, y0 - 0.01, p.y]) rotate([-90, 0, 0])
            cylinder(d = pb_pilot, h = hd_screw - board_t + 0.5, $fn = 24);
      for (m = mounts)
         translate([m.x, y0 - 1, m.y]) rotate([-90, 0, 0]) {
            cylinder(d = pb_drill, h = y1 - y0 + 2, $fn = 24);
            translate([0, 0, 1 + hd_pad]) cylinder(d = hd_head[0] + 0.8, h = y1 - y0, $fn = 32);
         }
   }
}

// The holder's checks: ribs and beams standing on no pin of the board
// (holes, grid g), the front screws (pilots) and the mounts each in a rib
// without a notch, deep enough; boss_y1: the bosses' back (the board's front)
function hd_in(r, p, m) = p.x - m >= r[0] - 0.01 && p.x + m <= r[1] + 0.01 && p.y - m >= r[2] - 0.01 && p.y + m <= r[3] + 0.01;
module pb_holder_checks(name, g, parts, y0, y1, ribs, beams, notches, pilots, mounts, boss_y1) {
   for (h = pb_holes(parts)) let (p = pb_pos(g, h)) {
      for (r = ribs)
         assert(!hd_in([r[0] - hd_clear, r[1] + hd_clear, r[2] - hd_clear, r[3] + hd_clear], p, 0.02), str(name, ": a holder rib is on the pin at ", h));
      for (b = beams) if (b[4] < hd_standoff)
         assert(!hd_in([b[0] - hd_clear, b[1] + hd_clear, b[2] - hd_clear, b[3] + hd_clear], p, 0.02), str(name, ": a holder beam is on the pin at ", h));
   }
   for (b = beams)
      assert(b[4] == 0 || b[4] >= hd_standoff, str(name, ": a holder beam is too close to the solder"));
   for (p = pilots)
      assert(len([for (r = ribs) if (hd_in(r, p, pb_boss_d / 2) && (!r[4] || len([for (z = notches) if (abs(z - p.y) < hd_notch.x / 2 + pb_boss_d / 2) 1]) == 0)) 1]) > 0,
             str(name, ": the front screw at ", p, " is not in a holder rib"));
   for (m = mounts)
      assert(len([for (r = ribs) if (!r[4] && hd_in(r, m, (hd_head[0] + 0.8) / 2 + 0.8)) 1]) > 0, str(name, ": the mount at ", m, " is not in a holder rib"));
   assert(hd_screw - board_t >= 3.5 && hd_screw - board_t + 0.5 <= y1 - y0, str(name, ": front screws do not fit the holder"));
   assert(hd_mount_screw - hd_pad - board_t >= 3.5 && hd_mount_screw - hd_pad - board_t <= boss_y1 - plate_t - 2 - 0.3, str(name, ": mount screws do not fit the bosses"));
   assert(y1 - y0 >= hd_pad + 3, str(name, ": holder too thin for the mounts' counterbores"));
}

// A cut through hole column c of grid g: the columns beside it free
module pb_cut_check(name, g, parts, c) {
   assert(abs(c - round(c)) < 0.01 && len([for (h = pb_holes(parts)) if (abs(h.x - c) < 1.5) 1]) == 0, str(name, ": the cut at column ", c, " is not through a free hole column"));
}
module pb_sheet_check(name, w, h) {
   assert(max(w, h) <= max(pb_sheet) && min(w, h) <= min(pb_sheet), str(name, " is bigger than a perfboard sheet"));
}
// For a drawing: the holder's ribs and the beams touching the board as
// keep-free areas (the notched ribs labelled, those at a cut x), the cuts dashed
function hd_keep(ribs, beams, cuts) = concat(
   [for (r = ribs) [[r[0], r[2], r[1], r[3]], !r[4] ? "" : len([for (x = cuts) if (x > r[0] && x < r[1]) 1]) ? "rib, cut" : "rib"]],
   [for (b = beams) if (b[4] == 0) [[b[0], b[2], b[1], b[3]], ""]]);
module pb_cut_lines(cuts, z0, z1) {
   color("#222222") translate([0, 0, 0.5]) linear_extrude(0.05)
      for (x = cuts, z = [z0 : 1.6 : z1 - 0.8]) translate([x - 0.15, z]) square([0.3, 0.8]);
}

// --- Board drawings ---
// A board as built, seen from its component side: rect [x0, y0, x1, y1]
// (mm), the grid, its parts, screw holes [[x, y]], keep-free areas [[x0,
// y0, x1, y1], text], the wiring of its back drawn through it (the wires
// as straight lines, run them as you like), the jumpers' wire ends (nets);
// cut: corners cut off the board, [[x0, y0, x1, y1]]; clip: only this
// window of it [x0, y0, x1, y1] (a long board in two drawings)
c_perf = "#d9c79a";
c_net = ["#1e8449", "#c0392b", "#222222"];   // signal, 5 V, GND wires
function net_c(n) = n == "GND" ? c_net[2] : n == "5V" ? c_net[1] : c_net[0];
module pb_drawing(rect, g, parts, screws = [], keep = [], jumpers = [], title = "", title_dy = 2, cut = [], clip = undef) {
   lt = 0.05;
   module layer(n) translate([0, 0, n * lt]) linear_extrude(lt)
      if (clip == undef) children();
      else intersection() { children(); translate([clip[0], clip[1]]) square([clip[2] - clip[0], clip[3] - clip[1]]); }
   // A label at p (drawing coordinates), turned a degrees
   module label(t, size = 0.7, c = "#222222", ha = "center", va = "center", l = 12, patch = false, p = [0, 0], a = 0) {
      color(c) layer(l) translate(p) rotate(a) text(t, size = size, font = font, halign = ha, valign = va);
      if (patch) color(c_perf) layer(l - 1) translate(p) rotate(a) offset(delta = 0.15) hull() text(t, size = size, font = font, halign = ha, valign = va);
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
      for (c = cut) translate([c[0], c[1]]) square([c[2] - c[0], c[3] - c[1]]);
   }
   function drilled(c, r) = len([for (s = screws) if (norm(at([c, r]) - s) < 0.1) 1]) > 0
                            || len([for (k = cut) if (pb_inside(at([c, r]), k)) 1]) > 0;
   color("#b08a3e") layer(1) for (c = [0 : g[1] - 1], r = [0 : g[2] - 1]) if (!drilled(c, r)) translate(at([c, r])) circle(d = 1.2, $fn = 12);
   color("#3a2f1a") layer(2) for (c = [0 : g[1] - 1], r = [0 : g[2] - 1]) if (!drilled(c, r)) translate(at([c, r])) circle(d = 0.5, $fn = 8);
   // Screws: a grid hole drilled out to pb_drill, an M2 through it
   for (s = screws) {
      color("#2471a3") layer(3) translate(s) difference() { circle(d = pb_head, $fn = 32); circle(d = pb_head - 0.3, $fn = 32); }
      label("M2", 0.6, "#2471a3", va = "bottom", patch = true, p = s + [0, pb_head / 2 + 0.2]);
   }
   // Keep free
   for (k = keep) {
      color("#e74c3c") layer(3) difference() {
         translate([k[0][0], k[0][1]]) square([k[0][2] - k[0][0], k[0][3] - k[0][1]]);
         translate([k[0][0] + 0.3, k[0][1] + 0.3]) square([k[0][2] - k[0][0] - 0.6, k[0][3] - k[0][1] - 0.6]);
      }
      label(k[1], 0.6, "#e74c3c", va = "bottom", patch = true, p = [(k[0][0] + k[0][2]) / 2, k[0][3] + 0.3]);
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
         label(p[1], 0.8, "#ffffff", l = 7, p = c);
      } else if (p[0] == "bar" || p[0] == "led3") {
         color(p[6]) layer(6)
            if (p[0] == "bar") translate(c) square(p[5], center = true);
            else translate(c) difference() { circle(d = led[1], $fn = 32); translate([led[1] / 2 - 0.4, -2]) square(4); }
         label("+", 1, p = at(p[3][0][0]) - [1.5, 0]);   // the anode
         if (p[0] == "led3") label(p[1], 0.9, patch = true, p = c + [0, 2.4]);
      } else if (p[0] == "dip") {
         color(c_part) layer(6) frame(p, 0.3);
         // the notch at the pin 1 end, the pin 1 number
         ly = p[5].y > p[5].x;   // its length along y
         n = ly ? (p[4].y > p[2].y ? 1 : -1) : (p[4].x > p[2].x ? 1 : -1);
         color(c_part) layer(6) translate(c + (ly ? [0, n] : [n, 0]) * 3.7 * pb) circle(d = 1.6, $fn = 16);
         label(p[1], 0.9, p = c, a = ly ? 90 : 0);
         label("1", 0.6, "#555555", patch = true, p = at(p[4]) + (ly ? [p[4].x > p[2].x ? 1.5 : -1.5, 0] : [0, p[4].y > p[2].y ? 1.5 : -1.5]));
      } else if (p[0] == "nano" || p[0] == "mux") {
         color(p[0] == "nano" ? "#1d4fa0" : "#6a1b9a") layer(6) frame(p, 0.35);
         label(p[1], 1.2, p[0] == "nano" ? "#1d4fa0" : "#6a1b9a", patch = true, p = c);
         if (p[0] == "nano") color(c_steel) layer(6) translate(at(p[2]) + [-4, nano_board.y / 2 - 5]) square([8, 6]);
         if (p[0] == "nano") label("USB, back", 0.8, "#555555", va = "bottom", p = at(p[2]) + [0, nano_board.y / 2 + 0.8]);
      } else if (p[0] == "pin") {
         color(c_part) layer(6) translate(c) square(1.9, center = true);
      } else if (p[0] == "dig") {
         color(c_part) layer(6) frame(p, 0.35);
         color("#c0392b") layer(6) for (j = [0 : dig_n - 1]) translate(c + [(j - (dig_n - 1) / 2) * dig_pitch, 0])
            difference() { square([3.6, 6], center = true); square([2.4, 1.6], center = true) ; for (y = [-1.5, 1.5]) translate([0, y]) square([2.4, 1.4], center = true); }
         label(p[1], 0.7, patch = true, p = c);
      }
   }
   // Pins: copper ring coloured by net, names beside the Nano's and the mux's
   for (p = parts, q = p[3]) {
      color(q[1] == "" ? "#9a8a60" : net_c(q[1])) layer(8) translate(at(q[0])) difference() { circle(d = 1.3, $fn = 16); circle(d = 0.6, $fn = 12); }
   }
   for (p = parts) if (p[0] == "nano")
      for (k = [0 : nano_row_pins - 1]) {
         label(nano_digital_row[k], 0.6, "#1d4fa0", "right", patch = true, p = at(p[2] + [3, 7 - k]) - [1.1, 0]);
         label(nano_analog_row[k], 0.6, "#1d4fa0", "left", patch = true, p = at(p[2] + [-3, 7 - k]) + [1.1, 0]);
      }
   for (p = parts) if (p[0] == "mux") {
      // inside the board: the channels' labels towards the control row's
      for (k = [0 : 15]) label(str("C", k), 0.55, "#6a1b9a", p[4] ? "right" : "center", p[4] ? "center" : "bottom", patch = true,
                               p = at(p[3][k][0]) + (p[4] ? [-1.1, 0] : [0, 1.1]));
      for (j = [0 : 7]) label(mux_ctl[j], 0.55, "#6a1b9a", p[4] ? "left" : "center", p[4] ? "center" : "top", patch = true,
                              p = at(p[3][16 + j][0]) + (p[4] ? [1.1, 0] : [0, -1.1]));
   }
   // Header pins: their net, and where the jumper goes; along the front
   // and back edges outside the board, turned; in the column beside a
   // rail outside the board, beside it, the jumpers' ends further out
   // (once a group); in a column inside the board right of the pin
   function rail_side(h) = h.y == 0 || h.y == g[2] - 1 ? 0 : h.x == 1 ? -1 : h.x == g[1] - 2 ? 1 : 0;
   for (p = parts) if (p[0] == "pin") {
      h = p[3][0];
      side = h[0].y == 0 ? -1 : h[0].y == g[2] - 1 ? 1 : 0;
      rs = rail_side(h[0]);
      if (side != 0) label(str(h[1], h[1] == "GND" || h[1] == "5V" ? str(" ", p[1]) : ""), 0.65, net_c(h[1]), side > 0 ? "left" : "right", patch = true, p = at(h[0]) + [0, side * 1.3], a = 90);
      else if (rs != 0) label(h[1], 0.65, net_c(h[1]), rs > 0 ? "left" : "right", p = [rs > 0 ? rect[2] + 0.6 : rect[0] - 0.6, at(h[0]).y]);
      else label(h[1], 0.65, net_c(h[1]), "left", patch = true, p = at(h[0]) + [1.3, 0]);
   }
   function groups(ps) = [for (i = [0 : len(ps) - 1]) if (i == 0 || ps[i][1] != ps[i - 1][1]) ps[i][1]];
   function mid(rs) = (min([for (r = rs) r.y]) + max([for (r = rs) r.y])) / 2;
   inner = [for (p = parts) if (p[0] == "pin" && p[3][0][0].y > 0 && p[3][0][0].y < g[2] - 1 && rail_side(p[2]) == 0) p];
   if (len(inner)) for (d = groups(inner))
      let (rs = [for (p = inner) if (p[1] == d) p[2]])
         label(d, 0.65, "#555555", va = "bottom", patch = true, p = at([rs[0].x, mid(rs)]) - [1.4, 0], a = 90);
   for (s = [-1, 1]) let (edge = [for (p = parts) if (p[0] == "pin" && rail_side(p[2]) == s) p]) if (len(edge)) for (d = groups(edge))
      let (rs = [for (p = edge) if (p[1] == d) p[2]])
         label(d, 0.65, "#555555", s > 0 ? "left" : "right", p = [s > 0 ? rect[2] + 5 : rect[0] - 5, at([0, mid(rs)]).y]);
   // Jumper wire ends, at the first pin of each jumper net
   for (n = jumpers)
      let (h = pb_net_holes(parts, n)[0], p = [for (p = parts) if (pb_in(h, [for (q = p[3]) q[0]])) p][0], q = [h, n]) {
         // over the pin, an LED's and a module's bottom row's under it
         led = p[0] == "bar" || p[0] == "led3" || (p[0] == "dig" && h.y < p[2].y);
         color("#2471a3") layer(9) translate(at(q[0])) difference() { circle(d = 2.1, $fn = 20); circle(d = 1.6, $fn = 20); }
         label(q[1], 0.6, "#2471a3", va = led ? "top" : "bottom", patch = true, p = at(q[0]) + [0, led ? -1.5 : 1.5]);
      }
   if (title != "") let (r = clip == undef ? rect : [max(rect[0], clip[0]), rect[1], min(rect[2], clip[2]), rect[3]])
      translate([(r[0] + r[2]) / 2, r[3] + title_dy, 12 * lt]) color("#222222") linear_extrude(lt)
         text(title, size = 1.6, font = font, halign = "center", valign = "bottom");
}

module pb_legend(at, front, jumper = "jumper wire soldered on here, to the logic board's header pin of that name") {
   lt = 0.05;
   module layer(n) translate([0, 0, n * lt]) linear_extrude(lt) children();
   items = concat(
      [[0, "solder bridge (or tinned wire) on the back"],
       [1, "insulated wire on the back: signal, 5 V, GND (run as you like)"]],
      front ? [[2, jumper],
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


// The parts of a board lying flat (a logic board), in 3D on its top at
// z = 0, from its grid g (Nano on female headers, mux on its pins, DIPs,
// header pins)
module pb_parts_3d(g, parts) {
   for (p = parts) {
      c = pb_pos(g, p[2]);
      if (p[0] == "nano") translate(c) {
         color("#202020") for (dx = [-1, 1]) translate([dx * nano_row / 2 - 1.27, -nano_row_pins * pb / 2, 0]) cube([2.54, nano_row_pins * pb, 8.5]);
         color("#1d4fa0") translate([-nano_board.x / 2, -nano_board.y / 2, 8.5]) cube([nano_board.x, nano_board.y, nano_t]);
         color(c_steel) translate([-nano_usb.x / 2, nano_board.y / 2 - nano_usb_len + nano_usb_out, 8.5 + nano_t]) cube([nano_usb.x, nano_usb_len, nano_usb.y]);
      } else if (p[0] == "mux") translate(c) rotate(p[4] ? 90 : 0) {
         color("#202020") for (dy = [-1, 1]) translate([-mux_board.x / 2 + 1, dy * mux_rows * pb / 2 - 1.27, 0]) cube([mux_board.x - 2, 2.54, 2.5]);
         color("#6a1b9a") translate([-mux_board.x / 2, -mux_board.y / 2, 2.5]) cube([mux_board.x, mux_board.y, 1.6]);
      } else if (p[0] == "dip") {
         b = pb_body(p);
         color(c_part) translate(pb_pos(g, [b[0], b[1]])) cube([(b[2] - b[0]) * pb, (b[3] - b[1]) * pb, min(p[5]) > 3 * pb ? 8 : 5]);
      } else if (p[0] == "pin") translate(c) {
         color(c_part) translate([-1.27, -1.27, 0]) cube([2.54, 2.54, 2.5]);
         color(c_steel) translate([-0.32, -0.32, 0]) cube([0.64, 0.64, 8.5]);
      }
   }
}
