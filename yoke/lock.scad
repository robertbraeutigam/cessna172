// Control lock: a pin through a collar on the panel into the control tube
//
// The 172's control lock (gust lock): a pin with a red flag goes through
// a collar on the instrument panel, round the control column, into a hole
// in the column, and holds the wheel level and in the middle of its
// travel. Here it also tells the force feedback base where it is: the
// VPforce motors' encoders are absolute within one motor turn only, and
// each axis takes 2.1 turns (ffb.scad), so the controller must wake up
// at the centre its encoders were aligned to (near 2048) to count the
// turns right: the lock holds roll level and pitch exactly in the middle
// of its travel. The lock goes in before the rig is switched off and
// comes out after it is switched on.
//
// - Collar: in front of the yoke sheet round the column hole, a flange on
//   the sheet (a spigot in the hole centres it), a ring round the tube
//   and a boss on its top with the pin's bore, vertical, down to the
//   tube's top. Four M3 through the flange and the sheet, self tapping
//   into the bracket, clamp the sheet between them.
// - Bracket: behind the sheet, from the sheet down to the desk part's
//   front rail (the frame's 2020 on the desk, just behind the front
//   part), a plate round the tube and a foot over the rail's top, two M5
//   down into T-nuts in its top slot. The pin's force goes collar,
//   screws, bracket, rail: not into the sheet, which is loose at its
//   bottom edge.
// - Pin: a 6 mm steel rod in a printed handle, the flag glued into a
//   slot in the handle's left side (a face of its own, front up, white
//   letters raised on it). The flag points left, under the six-pack's
//   lower row, under the HI's knobs (the frame checks them).
// - The hole in the tube: drilled in place through the collar's bore
//   (the bore is the drill's guide) with the wheel at the controller's
//   centre (roll level, pitch exactly in the middle of its travel, the
//   encoders aligned there: ffb.md step 12; both axes 0 in the VPforce
//   Configurator), to the depth echoed
//   (drill_depth, from the boss's top), blind: the tube's 5 mm wall keeps
//   the wheel's USB cable in the bore safe.
//
// What it must hold (checked): the base's peaks, which the motors could
// push against it with (ffb.md: 7.6 N.m roll, 149 N pitch). Forcing the
// locked wheel by hand is abuse, as in the airplane.
//
// Coordinates: x to the pilot's right, y away from the pilot (into the
// panel), z up; 0 the tube's axis on the yoke sheet's front face (the
// frame places it at col_x, -sheet_t, col_z).
//
// Parts to buy: 6 mm steel rod (pin_len; the parking brake's rod), 4x M3
// x m3_len (self tapping), 2x M5 x 10 button head with DIN 125 washers and
// M5 T-nuts, a 6 mm drill with a depth stop, CA glue (the flag).

$fn = 64;

// --- The frame and the base (frame/frame.inc.scad, ffb.scad) ---
sheet_t = 3;                 // the yoke sheet
hole_d = 32;                 // its column hole (yoke_hole_d)
shaft_z = 65;                // the tube's axis over the desk (yoke_shaft_z)
ext = 20;                    // 2020
rail_y = ext + sheet_t;      // the desk part's front rail's front face behind the sheet's front (the front part's bars between)
tube_od = 25;                // the control tube, 25 x 5 aluminium
tube_wall = 5;
tube_yield = 120;            // 6060 T5, the weakest likely, MPa (ffb.scad)
wheel_hub = 70;              // the wheel's hub in front of the sheet, the tube all in (ffb.scad: wheel_y + yoke_hub, the frame's 2 ext + sheet_t)
yoke_collar = 45;            // the wheel's collar on the tube in front of its hub (yoke.scad collar_len)
t_hold = 7.6;                // N.m: the base's roll peak (ffb.scad roll_peak)
f_hold = 149;                // N: its pitch peak (pitch_peak)
print_allow = 15;            // MPa, printed PETG in bending and bearing, short loads (ffb.scad)
petg_hold = 10;              // MPa, PETG under a washer for good (ffb.scad)
mu_bar = 0.25;               // PETG on aluminium (ffb.scad)

// --- Screws ---
m3_pilot = 2.8; m3 = 3.3; m3_head = [5.5, 3];
m3_len = 16;                 // the collar's screws: flange, sheet, into the bracket
m5 = 5.3; m5_head = [9.5, 2.8]; m5_washer = [10, 1];

// --- Pin and the hole in the tube ---
pin_d = 6;
pin_bore = 6.2;              // in the collar's boss: the pin, and the drill as its guide
pin_press = 5.9;             // in the handle (pressed, glued)
hole_full = 2.5;             // the hole's full diameter into the tube's wall
drill_point = pin_d / 2 / tan(59);   // a 118 degree drill's point below that
pin_chamfer = 0.5;

// --- Collar (in front of the sheet) ---
col_l = 20;                  // in front of the sheet
col_ring = 40;               // the ring round the tube
col_bore = tube_od + 0.8;
flange = [62, 4];            // on the sheet: diameter, thickness
spigot = hole_d - 0.4;       // into the sheet's hole
boss = [16, 14];             // over the tube: width, the pin's guide (the tube's top to the boss's top)
pin_y = -col_l / 2 - flange[1] / 2;   // the pin's axis
screw_r = 24;                // the four M3 on the diagonals
boss_top = tube_od / 2 + boss[1];

// --- Bracket (behind the sheet) ---
br = [80, 30];               // width, its top over the axis
br_y = [sheet_t, rail_y];    // the plate between the sheet and the rail
br_bore = tube_od + 3;
foot = [ext, 6];             // over the rail's top: along y, thick
bolt_dx = 32;                // the two M5 from the axis
m3_depth = m3_len - flange[1] - sheet_t;   // the collar's screws into the plate

// --- Handle and flag ---
hub = [18, 12, 22];          // the handle: x, y, height on the boss
hub_slot = [4, 3.3];         // the flag's slot in its left side: deep, wide
pin_len = 36;                // the pin: from the hole's bottom up into the handle
pin_in_hub = tube_od / 2 - hole_full + pin_len - boss_top;   // its top end in the handle
flag = [74, 16, 3];          // width (from the slot's bottom), height, thickness (its top under the HI's knobs)
flag_r = 3;                  // its outer corners rounded
label_raise = 0.6;
font = "Liberation Sans:style=Bold";
label = [["CONTROL LOCK", 5], ["REMOVE BEFORE STARTING ENGINE", 2.6]];
label_z = [8.5, 3];          // baselines over the flag's bottom
label_x = -2;                // the text's middle left of the flag's middle: the middle of its part outside the slot
label_w = 65.4;              // the longest line's width (measured from its render)

// --- Colours ---
c_print = "#3a3d42";
c_flag = "#c8322b";
c_white = "#f2f2f2";
c_steel = "#b9c0c8";
c_alu = "#d4d8dd";
c_sheet = "#c8a77a";

// --- Derived numbers, echoed ---
drill_depth = boss[1] + hole_full;                 // from the boss's top to the hole's full diameter
wall_left = tube_wall - hole_full - drill_point;   // the tube's wall under the hole's point
pin_force = t_hold / (tube_od / 2000);             // roll: the pin across, at the tube's surface
pin_alu = pin_force / (pin_d * hole_full);         // on the hole's side in the aluminium
pin_petg = pin_force / (pin_d * boss[1]);          // on the boss's bore
pin_sigma = 32 * pin_force * (hole_full / 2 + 0.5) / (PI * pow(pin_d, 3));   // bending, at the tube's surface
screw_shear = t_hold / (screw_r / 1000) / 4;       // each of the collar's M3, across
screw_bear = screw_shear / (m3 * flange[1]);       // on the flange's PETG
// pitch, the pilot pulling: the bracket tips forward over the rail's top
// front edge, its foot's M5 hold it back
tip_force = f_hold * (shaft_z - ext) / (foot.x / 2);
bolt_bear = tip_force / 2 / (PI / 4 * (m5_washer[0] * m5_washer[0] - m5 * m5));
// roll: the foot's two M5 hold the bracket by friction (their clamp crept
// down to petg_hold under the washer)
m5_slip = petg_hold * PI / 4 * (m5_washer[0] * m5_washer[0] - m5 * m5) * mu_bar;
br_turn = 2 * m5_slip * bolt_dx / 1000;
br_sigma = 6 * f_hold * (shaft_z - ext) / (br.x * (br_y[1] - br_y[0]) * (br_y[1] - br_y[0]));   // the plate where the foot joins it

echo(lock = [str("drill 6 mm ", drill_depth, " mm deep from the boss's top (the point ", drill_point, " mm further, ", wall_left, " mm of the wall left)"),
             str("pin ", pin_d, " x ", pin_len, " mm")]);
echo(lock_loads = [str("roll ", t_hold, " N.m: pin ", pin_force, " N, on the tube ", pin_alu, " MPa, on the boss ", pin_petg, " MPa, bending ", pin_sigma, " MPa"),
                   str("collar's M3 ", screw_shear, " N each, ", screw_bear, " MPa"),
                   str("pitch ", f_hold, " N: the foot's M5 ", tip_force, " N, ", bolt_bear, " MPa under the washers; plate ", br_sigma, " MPa"),
                   str("the foot holds ", br_turn, " N.m by friction")]);

// --- Checks ---
assert(wall_left >= 0.5, "The hole's point too close to the tube's bore (the USB cable)");
assert(pin_alu <= tube_yield / 2, "Pin presses the tube's hole too hard");
assert(pin_petg <= print_allow && screw_bear <= print_allow && br_sigma <= print_allow / 3, "Printed parts too weak for the base's peaks");
assert(pin_sigma <= 300, "Pin bends");
assert(bolt_bear <= petg_hold, "The foot's M5 press its PETG too hard");
assert(br_turn >= t_hold, "Bracket turns on the rail under the roll peak");
// the collar: in front of the sheet, clear of the wheel's collar with
// the tube all in; the pin's bore in the boss, behind the flange
assert(col_l + 5 <= wheel_hub - yoke_collar, "Collar in the wheel's collar's way (the tube all in)");
assert(abs(pin_y) - pin_bore / 2 >= flange[1] + 1 && abs(pin_y) + pin_bore / 2 <= col_l - 2, "Pin's bore off the boss");
assert(boss[0] / 2 - pin_bore / 2 >= 3, "Boss too thin round the pin");
// the four M3: on the flange, clear of the ring and the boss, in the plate
assert(screw_r - m3_head[0] / 2 >= col_ring / 2 + 0.5 && screw_r + m3_head[0] / 2 <= flange[0] / 2 - 1, "Collar's screws off the flange");
assert(screw_r * sin(45) - m3 / 2 >= boss[0] / 2 + 1, "Collar's screws in the boss");
assert(screw_r - m3 / 2 >= br_bore / 2 + 2 && screw_r * sin(45) + 3 <= br.y, "Collar's screws off the bracket's plate");
assert(m3_depth >= 8 && m3_depth <= br_y[1] - br_y[0] - 2, "Collar's screws too short or too long");
assert(flange[0] / 2 <= br.x / 2 && flange[0] / 2 <= br.y + 10, "Flange wider than the bracket behind the sheet");
assert(spigot >= col_bore + 2, "Spigot too thin");
// the handle: the pin in it, the flag's slot clear of the pin
assert(pin_in_hub >= 12 && pin_in_hub <= hub.z - 2 && hub.x / 2 - hub_slot[0] >= pin_press / 2 + 1.2, "Pin not far enough into the handle, or out of its top, or the flag's slot in the pin");
assert(-flag.x / 2 + label_x - label_w / 2 >= -flag.x + 2 && -flag.x / 2 + label_x + label_w / 2 <= -hub_slot[0] - 2, "Label off the flag, or into the slot");
// the bracket: its bolts on the rail's top, clear of the plate
assert(bolt_dx + m5_washer[0] / 2 <= br.x / 2 && bolt_dx - m5_washer[0] / 2 >= br_bore / 2, "Foot's bolts off the foot");

// ===== Parts =====

module collar() {
   difference() {
      union() {
         translate([0, -flange[1], 0]) ay() cylinder(d = flange[0], h = flange[1]);
         translate([0, -0.01, 0]) ay() cylinder(d = spigot, h = sheet_t - 0.2);
         translate([0, -col_l, 0]) ay() cylinder(d = col_ring, h = col_l);
         translate([-boss[0] / 2, -col_l, 0]) cube([boss[0], col_l - 0.01, boss_top]);
      }
      translate([0, -col_l - 1, 0]) ay() cylinder(d = col_bore, h = col_l + sheet_t + 2);
      // the pin's bore, down to the tube
      translate([0, pin_y, 0]) cylinder(d = pin_bore, h = boss_top + 1);
      translate([0, pin_y, boss_top - 0.8]) cylinder(d1 = pin_bore, d2 = pin_bore + 2, h = 0.81);
      // the four M3, heads on the flange
      for (a = [45, 135, 225, 315]) translate([screw_r * cos(a), -flange[1] - 1, screw_r * sin(a)]) ay() cylinder(d = m3, h = flange[1] + 2);
   }
}

module bracket() {
   difference() {
      union() {
         translate([-br.x / 2, br_y[0], ext - shaft_z]) cube([br.x, br_y[1] - br_y[0], shaft_z - ext + br.y]);
         translate([-br.x / 2, br_y[0], -shaft_z]) cube([br.x, br_y[1] - br_y[0], ext]);
         // the foot over the rail
         translate([-br.x / 2, br_y[1] - 0.01, ext - shaft_z]) cube([br.x, foot.x + 0.01, foot.y]);
      }
      translate([0, br_y[0] - 1, 0]) ay() cylinder(d = br_bore, h = br_y[1] - br_y[0] + 2);
      // the collar's M3, self tapping
      for (a = [45, 135, 225, 315]) translate([screw_r * cos(a), br_y[0] - 1, screw_r * sin(a)]) ay() cylinder(d = m3_pilot, h = m3_depth + 2);
      // the foot's M5 into the rail's top slot
      for (s = [-1, 1]) translate([s * bolt_dx, br_y[1] + foot.x / 2, ext - shaft_z - 1]) cylinder(d = m5, h = foot.y + 2);
   }
}

// the handle on the pin, the flag's slot on its left
module handle() {
   difference() {
      translate([-hub.x / 2, pin_y - hub.y / 2, boss_top]) cube(hub);
      translate([0, pin_y, boss_top - 1]) cylinder(d = pin_press, h = pin_in_hub + 1.5);
      translate([-hub.x / 2 - 1, pin_y - hub_slot[1] / 2, boss_top + 2]) cube([hub_slot[0] + 1, hub_slot[1], hub.z]);
   }
}

// the flag (a face, front up when printed): its right edge in the
// handle's slot, its front towards the pilot
module flag_2d() {
   hull() {
      translate([0, 0]) square([1, flag.y]);
      for (z = [flag_r, flag.y - flag_r]) translate([-flag.x + flag_r, z]) circle(r = flag_r);
   }
}
module label_2d() {
   for (i = [0 : len(label) - 1])
      translate([-flag.x / 2 + label_x, label_z[i]]) text(label[i][0], size = label[i][1], font = font, halign = "center");
}
module in_flag() {
   translate([-hub.x / 2 + hub_slot[0], pin_y + flag.z / 2, boss_top + 2]) rotate([90, 0, 0]) children();
}
// flat, front up (its print), and in place
module face() { linear_extrude(flag.z) flag_2d(); }
module face_labels() { translate([0, 0, flag.z]) linear_extrude(label_raise) label_2d(); }
module flag() { in_flag() face(); }
module flag_labels() { in_flag() face_labels(); }

module pin() {
   translate([0, pin_y, tube_od / 2 - hole_full]) {
      cylinder(d1 = pin_d - 2 * pin_chamfer, d2 = pin_d, h = pin_chamfer);
      translate([0, 0, pin_chamfer]) cylinder(d = pin_d, h = pin_len - pin_chamfer);
   }
}

module ay() { rotate([-90, 0, 0]) children(); }

// --- View only: the sheet, the tube, the rail ---
module sheet_view() {
   color(c_sheet) difference() {
      translate([-110, 0, -shaft_z]) cube([220, sheet_t, shaft_z + 90]);
      translate([0, -1, 0]) ay() cylinder(d = hole_d, h = sheet_t + 2);
   }
}
module tube_view() {
   color(c_alu) difference() {
      translate([0, -80, 0]) ay() cylinder(d = tube_od, h = 160);
      translate([0, -81, 0]) ay() cylinder(d = tube_od - 2 * tube_wall, h = 162);
      translate([0, pin_y, tube_od / 2 - hole_full]) cylinder(d = pin_d, h = 10);
   }
}
module rail_view() {
   color(c_alu) translate([-110, rail_y, -shaft_z]) cube([220, ext, ext]);
}

module collar_part() { color(c_print) collar(); }
module bracket_part() { color(c_print) bracket(); }
module pin_part() { color(c_steel) pin(); }
module handle_part() { color(c_print) handle(); }
module flag_part() {
   color(c_flag) flag();
   color(c_white) flag_labels();
}

module locked(context = true) {
   if (context) { sheet_view(); tube_view(); rail_view(); }
   collar_part();
   bracket_part();
   pin_part();
   handle_part();
   flag_part();
}

module exploded_view(e = 30) {
   sheet_view();
   tube_view();
   rail_view();
   translate([0, -e, 0]) collar_part();
   translate([0, e, 0]) bracket_part();
   translate([0, -e, 2 * e]) { pin_part(); translate([0, 0, e]) { handle_part(); translate([-e, 0, 0]) flag_part(); } }
}

// The frame's complete cockpit (frame/frame.scad) takes the lock from
// here, in place: its sizes are in frame/frame.inc.scad (lock_*)
module cockpit_lock() {
   collar_part();
   bracket_part();
   pin_part();
   handle_part();
   flag_part();
}

translate([0, 0, col_l]) rotate([90, 0, 0]) collar(); // Make module collar darkgrey petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, -br_y[0]]) rotate([90, 0, 0]) bracket(); // Make module bracket darkgrey petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, -boss_top]) handle(); // Make module handle darkgrey petg
face(); // Make module face red petg
face_labels(); // Make module face_white

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view()
//sheet_view(); // Make part sheet 0,0,0
//tube_view(); // Make part tube 0,0,0
//rail_view(); // Make part front_rail 0,0,0
//collar_part(); // Make part collar 0,-30,0
//bracket_part(); // Make part bracket 0,30,0
//pin_part(); // Make part pin 0,-30,60
//handle_part(); // Make part handle 0,-30,90
//flag_part(); // Make part flag -30,-30,90

//locked(); // Make view main 70,0,-30
//locked(); // Make view side 90,0,90
//locked(); // Make view back 65,0,140
//exploded_view(); // Make view exploded 70,0,-30
