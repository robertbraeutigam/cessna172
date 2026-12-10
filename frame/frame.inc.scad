// Cockpit frame basics, shared by the files in frame/
//
// The frame is two parts of 2020 extrusion, each built on its own and then
// bolted together. 3 mm plywood or HDF sheets cover the front, one
// rectangle per group of components, each mounted and taken off on its
// own: switches (primer, ignition, switch row), throttle (throttle box,
// flaps), radio (the stack) and yoke (the yoke column and the
// instruments). Every cockpit component brings its own front face, a hole is
// cut into its sheet for it and its face is screwed onto the sheet. Heavy
// or pulled components (the throttle box) also stand on the frame and are
// bolted to it; the parking brake and the pedestal hang under the bottom
// bar with their own faces, on no sheet.
//
// A sheet is held on three sides, the fourth is loose: the four sheets
// meet at the desk top (no bar there), and at
// the post, the one middle upright. The sheets right of it cover the post
// and are screwed onto it; the edges of the sheets left of it are screwed
// onto corner brackets on the post's left side slot, their free legs in
// the front plane (post_bracket), so every sheet comes off on its own.
//
// Coordinates, seen from the pilot: x to the right, y away from the pilot
// (towards the monitor), z up. The origin is the front left corner of the
// frame at desk height: the front part has its front face at y = 0, the
// sheet is in front of it (y = -sheet_t .. 0).
//
// The layout follows the X-Plane 172N panel (the n172_* values), with
// the yoke on the desk and its column as the reference: the lower panel
// (switch row, primer, throttle, flaps) hangs below the desk top, as far
// below the column as in the 172N (or lower where the desk is in the
// way); the pilot lowers the chair for it.
//
//   yoke sheet                                 radio sheet
//   six-pack | NAV 1/2                         radio stack
//   yoke column, RPM
//   ---------------------------- desk top ------------------------------
//   switches sheet: primer,       |  throttle sheet: throttle, flaps
//   ignition, switches            |
//   (parking brake under the column)  (pedestal under the throttle,
//                                      the fuel selector under it)
//
// The frame is planned for the physical instruments, the DIY radio stack
// and the force feedback yoke only (the Saitek yoke and radio panel are
// bridged outside the model).
//
// - Front part, vertical, in front of the desk edge: a bottom bar under
//   the lower panel, three uprights standing on it (the left end one, the
//   post between the switch panel and the throttle box below and between
//   the NAV indicators and the radios above, the right end one) and one
//   top bar on them over the instruments and the radio stack, the bottom
//   and the top bar continuous over the whole width. The uprights' backs
//   touch the desk edge (felt pads). The throttle box and the flaps panel
//   stand on the bottom bar, the parking brake and the pedestal hang under
//   it.
// - Desk part, flat on the desk behind it: a ladder (front rail, rear rail,
//   crossbars), both rails continuous; the force feedback yoke's housing
//   stands behind the front rail (ffb_back). The front part is bolted to the
//   front rail, and a 45 degree brace from each upright down to a crossbar
//   stops it from rocking: a stock length, cut square, held by a bought 45
//   degree connector at each end. The powered USB hub (README.md,
//   Connections) stands on the desk between the post's and the right end
//   crossbar.
//
// The front rail runs past the sheet at both ends (ear_len): there a
// bought screw clamp (rubber jaws) on each end clamps the rail onto the
// desk. All metal, printed parts creep under constant load.
// knee_w around the yoke column is the pilot's leg room: below the desk
// top everything there stays above knee_z (the knees with the chair
// lowered), but for the parking brake, which hangs under the bottom bar
// in the gap between the knees (knee_gap); the pedestal hangs right of it.
//
// The desk part's bars are stock lengths (multiples of round_d); the
// front part's are cut to length (round_cut), as its heights come from
// the parts on the sheet.

// --- Extrusion: 2020 only, 6 mm slot, M5 T-nuts everywhere ---
ext = 20;
round_d = 50;                // the desk part's bars rounded to this (stock lengths)
round_cut = 10;              // the front part's bars and heights rounded to this (cut)
brace_len = 200;             // a stock length, cut square
slot_w = 6;
m5_d = 5.3;                  // M5 clearance, sheet and printed parts
m5_head_d = 9.5;             // button head

// --- Sheet ---
sheet_t = 3;                 // plywood or HDF, the same as the printed panel_t
sheet_h_max = 330;           // the panel's height above the desk (sheet_h) at most: the monitor shows the view over it
sheet_edge = 25;             // sheet edge to a cut-out, at least
sheet_web = 20;              // sheet between two cut-outs, at least
screw_edge = 6;              // screw hole center to a cut-out, at least
sheet_screw_edge = 8;        // screw hole center to the sheet's edge, at least (wood: about 2 screw diameters)
screw_step = 150;            // screws along a bar, at most this far apart
screw_step_upright = 100;
seam_gap = 1;                // between two sheets at the post
// 2020 corner bracket (cast, a triangular web) on the post's left side
// slot, its free leg in the front plane: the left sheets' edges are
// screwed through its hole (M5, the nut glued onto the leg's back), MEASURE
post_bracket = [20, 20, 4];  // leg length (from the corner), width, thickness
post_bracket_hole = 10;      // its hole from the corner

// --- Desk and pilot, MEASURE ---
desk = [1200, 700, 30];      // width, depth, thickness
desk_h = 710;                // the desk top over the floor
desk_skirt = 0;              // frame or drawer under the top at its front edge, height below the top
desk_clear = 3;              // anything under the desk to its underside, at least
knee_w = 460;                // the pilot's leg room, centered on the yoke column
knee_z = -190;               // top of the knees below the desk top, the chair lowered (measured: 520 mm
                             // over the floor; 590 with the chair up, which does not fit)
knee_gap = 220;              // MEASURE: between the knees (inner edges), centred on the yoke column
edge_play = 2;               // front part back to the desk edge: a felt pad, the front part stops the frame against the edge
frame_overhang = ext + edge_play;     // frame front in front of the desk edge
desk_low = -(desk.z + desk_skirt);    // the desk's underside at its front edge

// --- Yoke ---
// The force feedback yoke (yoke/ffb.scad, VPforce): its case stands on the
// desk set back ffb_back behind the desk edge, behind the front rail, so
// the instruments' cases fit in front of it; its tube is made as long as
// that needs. Its two 2040 bars (on edge, under the case, the rails on
// them) are bars of the desk part: from the front rail to the rear rail,
// as long as the crossbars, bolted to both. The column (shaft height,
// wheel's reach) is the Saitek yoke's (spec sheet: 310 mm wide (the
// wheel), 380-464 mm deep with the shaft in / out). Copies of ffb.scad's
// values (case_x, case_d, case_h, shaft_z, tube_od, bar, bar_dx, bar_len).
yoke_housing = [254.5, 441, 130];   // the case: width, depth, height
ffb_x0 = -132.5;              // the case's left side from the tube's axis
ffb_h = yoke_housing.z;      // the force feedback yoke's height
ffb_back = 36;               // its case front behind the desk edge
yoke_shaft_z = 65;           // shaft center above the desk (the yoke column)
yoke_shaft_d = 25;           // the control tube through the sheet
yoke_hole_d = 32;            // its round hole in the sheet
ffb_bar = [20, 40];          // the yoke bars, 2040 on edge
ffb_bar_dx = 85;             // their middles from the tube's axis
ffb_bar_len = 500;           // from the front rail to the rear rail
yoke_play = 5;               // housing to the crossbars
yoke_reach = 137.5;          // housing front to the wheel's front, shaft in: its collar clear of the lock's (ffb.scad wheel_y)
yoke_wheel_t = 45;           // the wheel with its grips, front to back
yoke_collar = 45;            // the wheel's collar on the tube in front of it (yoke.scad collar_len)
yoke_wheel_w = 310;          // view only
// Its 24 V supply (yoke/psu.scad): a printed box sitting on two 2020 bars
// of the desk part in the right bay, under the radio stack: its long walls
// over the right end crossbar and the PSU bar (a bar of its own, as long
// as the crossbars, from the front rail to the rear rail), the floor's
// flanges on their tops, two M5 through each into T-nuts in their top
// slots. Its fan end towards the pilot, its inlet's end (the inlet, the
// cord's plug, the DC cable) flush with the frame's back, over the rear
// rail. Copies of psu.scad's box, flange.x, bars, bolt_xs.
psu_box = [251, 177, 69];    // length (along y here), width, height
psu_flange = 17;             // the floor's flanges past the long walls, on the bars
psu_bar_in = 3;              // a bar under a long wall: this far inside the box
psu_bolt_ys = [30, 210];     // the flanges' M5 from the box's front
psu_plug_room = 60;          // behind the box: the cord's plug and its bend, on the desk

// --- DIY radio stack, from radio/ ---
// It hangs from where the 172N's starts (n172_stack_dz), in the middle of
// the radio sheet. Its units are stack_w wide with a flange on the left
// and right ends only, stacked without gaps in one cut-out as high as the
// stack.
stack_w = 224;               // unit_w
stack_flange = 9;            // flange_w
stack_cut_clear = 1;         // sheet_cut_clear
// unit heights, top to bottom: KMA 26 audio panel (ap_h), KX155 (unit_h)
// twice, KT 76C (xp_h)
stack_units_h = [33, 50.8, 50.8, 41.9];
stack_h = stack_units_h[0] + stack_units_h[1] + stack_units_h[2] + stack_units_h[3];

// --- Throttle box, from throttle/throttle_box.scad ---
// The box (full_width x (depth + 2 * roundness) x height, open top) goes
// through its cut-out in the throttle sheet and stands on the bottom
// bar, its body under the desk top. Its front wall
// (face_t) is the face; the flange (flange_w, on the top and the two
// sides, none at the bottom) is screwed onto the sheet with M3 (drill
// through the box's holes), and two M5 bolts through its floor go into
// the bottom bar's top slot.
throttle_size = [150, 190, 50];
throttle_rod_xs = [20, 75, 130];  // roundness + end_gap + i * control_gap
throttle_rod_z = 38;         // wall + stand + pot module + 15 + 7
throttle_face_t = 3;         // face_t
throttle_flange = 10;        // flange_w
throttle_play = 1;           // box to its cut-out, sheet_cut_clear
throttle_bolt_xs = [47.5, 102.5]; // floor_bolt_xs
throttle_bolt_y = 16;        // floor_bolt_y, from the face front

// --- Flaps panel, from flaps/flaps.scad ---
// Right of the mixture, like in the 172N: its front plate (flange left,
// right and bottom, none at the top) is screwed onto the sheet, what
// hangs on its back goes through the cut-out, and its foot stands on the
// bottom bar, two M5 into the bar's top slot. No housing.
flaps_plate = [86, 87.5];    // the face: width, height (from the flange's bottom to the cut-out's top)
flaps_body = [68, 78, 112];  // behind the sheet: width, height (from the bar's top), depth from the face's front
flaps_face_t = 5;            // face_t + plate_t
flaps_bolt_xs = [5, 22];     // foot_bolt_xs, from its middle
flaps_play = 0.5;            // body to its cut-out, sheet_cut_clear
flaps_gap = 40;              // throttle box face to the flaps plate (172N: 70; less, as the box is moved right for the post)

// --- Compass, from compass/compass.scad ---
// It stands over the panel on the top bar, about at the windshield's
// middle like the 172's (which hangs from the windshield's top): a printed
// stand, its foot bolted into the bar's top slot (two M5, T-nuts), the
// compass on its neck. It has its own Nano on a USB cable, nothing on the
// sheet.
compass_body = [65, 118.45, 65];   // body_w, depth (bezel to back), body_h
compass_face_dy = -35.1;     // the bezel's front from the card axis (axis_to_face)
compass_stand_dy = 14;       // stand_dy: the stand's middle behind the card axis
compass_rise = 25;           // rise: the compass's bottom over the bar
compass_foot = [70, 20, 5];  // foot
compass_neck = [28, 20];     // neck
compass_bolt_dx = 25;        // foot_bolt_dx

// --- Switch panel, from ignition/ and switchpanel/ ---
// Two panels side by side, each with its own hole and a face flange
// (flange_w) all round, screwed onto the sheet with M3 (drill through the
// panel's holes): the ignition (back 77 wide) on the left, switch_ign_rise
// higher than the switches (back 196.6), with the primer left of it. Both
// backs are panel_h high; sheet_web of sheet between their holes. Their
// backs reach behind the sheet, under the desk, so they stay under the
// desk's underside.
switch_ign_w = 77;
switch_back = [196.6, 80];   // the switches' back; panel_h
switch_ign_rise_max = 49;    // the ignition over the switches at most (the 172N has it level)
switch_flange = 10;          // flange_w
switch_cut_clear = 1;        // sheet_cut_clear
switch_backs_gap = sheet_web + 2 * switch_cut_clear;   // ignition back to the switches' back
switch_panel = [switch_ign_w + switch_backs_gap + switch_back.x, switch_back.y] + 2 * [switch_flange, switch_flange];   // both faces
switch_depth = 40;           // switches and the mux carrier behind the sheet's back (+ 5 mm), MEASURE
switch_back_y = 5 + switch_depth;   // the switch panel's back ends here

// Primer, from switchpanel/primer.scad: its own small panel left of the
// ignition, at the key's height, sheet_web left of the ignition's hole
// (the X-Plane 172N has it under the key, but there it would set the
// lower panel's bottom, over the knees). The square back (primer_back,
// the tube for the knob) goes through its own cut-out, the face flange
// (all round) is screwed onto the sheet; the bracket with the pot behind
// it is wider than the cut-out and goes on from behind, behind the
// ignition's back (towards the pilot's right).
primer_back = 27;            // back_w
primer_flange = 10;          // flange_w
primer_face = primer_back + 2 * primer_flange;
primer_depth = 226.8;         // behind the panel with the knob in (view only)
primer_tube = 50.5;          // tube_len (view only)
primer_bracket = [38.1, 26, 149];   // beside the rod towards the pilot's right, height, length (view only)

// --- Under the lower panel ---
// Pedestal (trim wheel and trim indicator, pedestal/pedestal.scad): a box
// open at the back (width x depth x height) hanging under the bottom bar
// under the throttle box, its front the face, in the sheet's front plane,
// two M5 up through its top plate into the bar's bottom slot, a lip on
// the plate behind the bar.
pedestal_size = [115, 120, 150];  // body
pedestal_top_t = 5;          // top_t
pedestal_lip = [3, 15];      // lip: thick, high (behind the bar, under the throttle box's floor)
pedestal_bolt_dx = 20;       // bolt_dx: its bolts from the middle
pedestal_wheel = [-2, 48, 83, 120, 12];   // the trim wheel: x from the middle, axle behind the face front and over the box's underside, diameter, width
pedestal_ind = [-18.8, 62, 4, 38.5];      // the indicator slot: x from the middle, middle over the underside, width, length
// Fuel selector, from fuelselector/fuelselector.scad: a box hanging under
// the pedestal (screwed up into its bottom), reaching out in front of it
// towards the pilot, the placard and the handle on its flat top, like the
// 172's at the pedestal's foot (width x depth x height, its y from the
// pedestal's face front: fuel_y; the handle's axis, its tip from it, its
// height over the top).
fuel_size = [150, 201, 30];
fuel_y = [-126, 75];
fuel_axis_y = -66;
fuel_handle = [45, 22];
// Parking brake, from parkbrake/parkbrake.scad: like the real one it is
// not in the panel, it hangs under it: a body (width x depth x height,
// down from the bar's bottom) under the bottom bar at the yoke column,
// between the knees, two M5 up into the bar's bottom slot, its front wall
// (the face, x from, x to the axis) in the sheet's front plane. Stowed,
// the handle lies sideways (left), almost flush; set, it is pulled out by
// park_set_out and points down (to turn it, it is pulled out by
// park_pull).
park_size = [68, 105, 29];
park_axis_h = 15;            // the rod under the bar's bottom
park_face_x = [-34, 38];
park_bolt_dx = 17;           // bolts from its center, into the bottom bar's bottom slot
park_pull = 50;              // pull
park_set_out = 42;           // set_out
park_handle = 100;           // handle_len, the axis to the tip

// Rudder pedals, from pedals/pedals.scad: not on the frame, they stand
// on the floor under the desk, centred on the yoke column; the base's
// size (width, depth, the pads' top over the floor), its back and the
// pads' hinges (centred) from its origin. pedals_y is where the pilot's
// feet reach (MEASURE).
pedals_size = [340, 672, 250];
pedals_back = 270;
pedals_pad_y = 143;
pedals_y = 430;              // the pads' hinges behind the sheet's front

// Control lock, from yoke/lock.scad: a collar on the yoke sheet round the
// column hole (its flange, lock_col_l in front of the sheet), a bracket
// behind the sheet from above the column down to the desk part's front
// rail (two M5 into its top slot), a pin on the collar's top with a flag
// pointing left (its left end and top from the column's axis)
lock_flange_d = 62;          // flange[0]
lock_col_l = 20;             // col_l
lock_br = [80, 30];          // br: the bracket's width, its top over the axis
lock_flag = [-79, 44.5];     // the flag's left end, its top (x, z from the axis)
// the HI's knobs stand out of the sheet (instruments/hi.scad: enc_r,
// enc_a clockwise from 12 o'clock, hi_knob's diameter)
hi_knob_r = 49;
hi_knob_a = [225, 135];
hi_knob_d = 14;

// --- Desk clamps: bought screw clamps with rubber jaws, MEASURE ---
// One on each front rail end (ear), beside the sheet: the fixed jaw on the
// rail top, the spine in front of the rail, the screw jaw under the desk.
// The jaws sit where the rail lies on the desk (frame_overhang .. 2 * ext).
ear_len = 50;                // front rail past the sheet at each end
clamp_open = 60;             // MEASURE: largest opening, jaw to jaw
clamp_reach = 40;            // MEASURE: spine inner face to the screw axis
clamp_w = 25;                // MEASURE: across the clamp (x), the widest part
clamp_pad_d = 20;            // MEASURE: rubber jaw diameter
clamp_y = (frame_overhang + 2 * ext) / 2;  // screw axis from the frame front

// --- 172N layout ---
// Measured off the X-Plane 172N panel, scaled by its 3 1/8" instruments
// (0.59 mm per pixel of a 1440 pixel wide screenshot): x from the switch
// panel's left face edge (the ignition's) or as noted, z from the yoke column.
n172_col_dx = 241;           // yoke column
n172_switch_dz = 159;        // the column over the switch row's face bottom
n172_throttle_dz = 56;       // throttle rods over the switch row's face bottom
n172_throttle_dx = 472;      // throttle rod, the throttle box's middle
throttle_shift = 116;        // the throttle box right of the 172N's place: over the pedestal, right of the post
n172_six_dx = -9;            // six-pack's middle column from the yoke column
n172_six_dz = [92, 180];     // six-pack's (and the NAV indicators') rows over the yoke column
n172_nav_dx = 100;           // NAV indicators' column right of the six-pack's right one
n172_rpm = [6, 6];           // RPM indicator from the six-pack's right column / the yoke column
n172_stack_dz = 224;         // radio stack's top over the yoke column
n172_glare_dz = 241;         // glareshield (the panel top) over the yoke column
n172_compass_dx = 290;       // the compass (the windshield's middle) right of the yoke column, a guess:
                             // about over the radio stack's left edge
// Instruments: 3 1/8" on 3.5" centres, the standard
// instrument from instruments/instrument.inc.scad: the case goes into the
// hole from behind, four screws through the sheet on the diagonals
six_step = 89;
inst_cut_d = 81;             // their hole (cut_d)
inst_body_d = 84;            // the case behind the sheet (case_d), its screw ears on the diagonals
inst_ear = [46, 9];          // the screw ears: from the axis, diameter (ear_r, ear_d)
// The standard instrument (instruments/instrument.inc.scad): the motor and the boards behind the case, within its
// outline, this deep behind the sheet's back (instrument_depth echo)
inst_depth = 53.6;
// The attitude indicator (instruments/ai.scad) is deeper (its bowl and two
// motors, ai_depth echo): it must be in the top row, over the force
// feedback yoke's housing
ai_depth = 131;
ai_bezel = 86;               // its square front bezel, in front of the sheet (bezel[0])
// The altimeter (instruments/alt.scad) is deeper too (two motors behind
// each other, alt_depth echo): it must be in the top row as well
alt_depth = 113.7;
// The heading indicator (instruments/hi.scad) has two motors side by side
// and its boards behind them (hi_depth echo), but only above hi_deep_z from
// its axis; under that it is hi_low_depth deep (the case, the back plate,
// the knobs' encoders): its lower edge may be in front of the housing
hi_depth = 77.1;
hi_deep_z = -24;
hi_low_depth = 18.5;
// The turn coordinator (instruments/tc.scad) is built like it: two motors
// side by side and its boards behind them (tc_depth echo) above tc_deep_z,
// tc_low_depth deep under it (the case and the back plate)
tc_depth = 80.3;
tc_deep_z = -24;
tc_low_depth = 21.7;
// The NAV indicators (instruments/cdi.scad): a motor, a servo and the
// boards behind the back plate (nav_depth echo), but only right of
// nav_deep_x from the axis; left of it they are as shallow as
// nav_low_depth (the case and the back plate): the force feedback yoke's
// housing ends just right of their left edge
nav_depth = 81.2;
nav_deep_x = -37;
nav_low_depth = 19.9;

// --- Layout, x ---
primer_x = sheet_edge + primer_face / 2;     // the primer's rod axis, its face at the sheet's edge distance
primer_cut_x = [primer_x - primer_back / 2 - switch_cut_clear, primer_x + primer_back / 2 + switch_cut_clear];
x_sw0 = primer_cut_x[1] + sheet_web + switch_cut_clear - switch_flange;   // switch panel (ignition), left face edge
x_sw1 = x_sw0 + switch_panel.x;
x_ign1 = x_sw0 + switch_flange + switch_ign_w;   // the ignition back's right end
x_s0 = x_ign1 + switch_backs_gap;                // the switches' back's left end
col_x = x_sw0 + n172_col_dx;                 // yoke column
x_rc = x_sw0 + n172_throttle_dx + throttle_shift;   // the throttle box's middle
throttle_x0 = x_rc - throttle_size.x / 2;
throttle_face_w = throttle_size.x + 2 * throttle_flange;
flaps_x = x_rc + throttle_face_w / 2 + flaps_gap + flaps_plate.x / 2;
// instruments: six-pack, NAV 1 and 2 right of it, RPM under its right column
six_x = col_x + n172_six_dx;
nav_x = six_x + six_step + n172_nav_dx;
// yoke: the case, the crossbars beside it
yoke_x = [col_x + ffb_x0, col_x + ffb_x0 + yoke_housing.x];
x_bay0 = yoke_x[0] - yoke_play;
x_bay1 = yoke_x[1] + yoke_play;
// the post: the seam on its middle, right of the NAV indicators
// and left of the throttle box (checked)
x_seam = nav_x + inst_cut_d / 2 + sheet_edge + seam_gap / 2;
x_p = x_seam + seam_gap / 2;                 // the post's left side: the right sheets cover it
x_br = x_p - post_bracket.x;                 // the brackets' left end, behind the left sheets
compass_x = col_x + n172_compass_dx;         // its card axis, on the top bar
compass_bolts = [for (s = [-1, 1]) [compass_x + s * compass_bolt_dx, ext / 2]];   // M5 into the top bar's top slot, [x, y]

// --- Layout, z ---
// Lower panel: the backs reach behind the sheet under the desk, so they
// stay under the desk's underside.
function overlaps(a, b) = a[0] < b[1] && b[0] < a[1];
back_top = desk_low - desk_clear;            // the backs' top at most
col_z = yoke_shaft_z;
switch_z = min(col_z - n172_switch_dz,
               back_top - switch_flange - switch_back.y);   // the switches' face bottom
switch_ign_rise = min(switch_ign_rise_max,
                      back_top - switch_flange - switch_back.y - switch_z);
ign_z = switch_z + switch_ign_rise;          // the ignition's face bottom
ign_cut = [x_sw0 + switch_flange - switch_cut_clear, ign_z + switch_flange - switch_cut_clear,
           x_ign1 + switch_cut_clear, ign_z + switch_flange + switch_back.y + switch_cut_clear];
switch_cut = [x_s0 - switch_cut_clear, switch_z + switch_flange - switch_cut_clear,
              x_sw1 - switch_flange + switch_cut_clear, switch_z + switch_flange + switch_back.y + switch_cut_clear];
primer_z = ign_z + switch_flange + switch_back.y / 2;   // the ignition key's height
primer_cut = [primer_cut_x[0], primer_z - primer_back / 2 - switch_cut_clear,
              primer_cut_x[1], primer_z + primer_back / 2 + switch_cut_clear];
primer_face_r = [primer_x - primer_face / 2, primer_z - primer_face / 2,
                 primer_x + primer_face / 2, primer_z + primer_face / 2];
// bottom bar under the lowest cut-out of the switches sheet, the sheets down to its bottom
low_cuts = [ign_cut, switch_cut, primer_cut];
z_bb = floor((min([for (c = low_cuts) c[1]]) - 3) / round_cut) * round_cut;   // bottom bar's top
sheet_bottom = z_bb - ext;
// throttle box: on the bottom bar, under the desk (its rods are lower over
// the switch row than in the 172N, n172_throttle_dz: checked)
throttle_z = z_bb;                           // box floor
throttle_y0 = -sheet_t - throttle_face_t;    // face front, the face on the sheet
throttle_cut = [throttle_x0 - throttle_play, throttle_z,
                throttle_x0 + throttle_size.x + throttle_play, throttle_z + throttle_size.z + throttle_play];
throttle_face = [throttle_x0 - throttle_flange, throttle_z,
                 throttle_x0 + throttle_size.x + throttle_flange, throttle_z + throttle_size.z + throttle_flange];
// flaps: right of the throttle box, its foot on the bottom bar too
flaps_cut = [flaps_x - flaps_body.x / 2 - flaps_play, throttle_z,
             flaps_x + flaps_body.x / 2 + flaps_play, throttle_z + flaps_body.y + 2 * flaps_play];
flaps_z = (flaps_cut[1] + flaps_cut[3]) / 2;           // center
flaps_face = [flaps_x - flaps_plate.x / 2, flaps_cut[3] - flaps_plate.y,
              flaps_x + flaps_plate.x / 2, flaps_cut[3]];
// M5 through its foot into T-nuts in the bottom bar's top slot, [x, y]
flaps_bolts = [for (x = flaps_bolt_xs) [flaps_x + x, ext / 2]];
// parking brake under the bottom bar at the yoke column, between the knees
park_x = col_x;
park_z = sheet_bottom;                       // body top, under the bar
park_axis_z = park_z - park_axis_h;
park_face = [park_x + park_face_x[0], park_z - park_size.z, park_x + park_face_x[1], park_z];
// what it takes below the bar, [x0, z0, x1, z1]: stowed (the handle to the left) and set (down)
park_reach = [park_x - park_handle, park_axis_z - park_handle, park_x + park_face_x[1], park_z];
// the sheets meet at the desk top (z_seam), their edges there loose
z_seam = 0;
// yoke column hole
col_cut = [col_x - yoke_hole_d / 2, col_z - yoke_hole_d / 2, col_x + yoke_hole_d / 2, col_z + yoke_hole_d / 2];
// the control lock round it: in front of the sheet the flange and the
// flag, behind it the bracket (down to the desk)
lock_face = [col_x - lock_flange_d / 2, col_z - lock_flange_d / 2, col_x + lock_flange_d / 2, col_z + lock_flange_d / 2];
lock_front = [col_x + lock_flag.x, col_z - lock_flange_d / 2, col_x + lock_flange_d / 2, col_z + lock_flag.y];
lock_back = [col_x - lock_br.x / 2, 0, col_x + lock_br.x / 2, col_z + lock_br.y];
// instruments, centres [x, z]
inst_c = concat([for (z = n172_six_dz, i = [-1 : 1]) [six_x + i * six_step, col_z + z]],
                [for (z = n172_six_dz) [nav_x, col_z + z]],
                [[six_x + six_step + n172_rpm[0], col_z + n172_rpm[1]]]);
inst_names = ["TC", "HI", "VSI", "ASI", "AI", "ALT", "NAV 1", "NAV 2", "RPM"];   // the lower row first
inst_box = [min([for (c = inst_c) c.x]) - inst_cut_d / 2, min([for (c = inst_c) c.y]) - inst_cut_d / 2,
            max([for (c = inst_c) c.x]) + inst_cut_d / 2, max([for (c = inst_c) c.y]) + inst_cut_d / 2];
// top bar: over the instruments' top row, at the glareshield
z_tr = ceil(max(inst_box[3] + sheet_web, col_z + n172_glare_dz - ext) / round_cut) * round_cut;
sheet_h = z_tr + ext;                        // the panel's top above the desk
// radio: the DIY stack hangs from the 172N's stack top
stack_top = min(col_z + n172_stack_dz, z_tr - sheet_web);
stack_z0 = stack_top - stack_h;
stack_cut_w = stack_w - 2 * (stack_flange - stack_cut_clear);

// frame width: the right end upright right of the stack and the flaps
frame_w = ceil(max(x_seam + seam_gap / 2 + 2 * sheet_edge + stack_cut_w, flaps_face[2] + sheet_edge, throttle_face[2] + sheet_edge)
               / round_d) * round_d;
stack_x = (x_seam + seam_gap / 2 + frame_w) / 2;   // the stack's middle, in the radio sheet's
stack_cut = [stack_x - stack_cut_w / 2, stack_z0, stack_x + stack_cut_w / 2, stack_top];
stack_face = [stack_x - stack_w / 2, stack_z0, stack_x + stack_w / 2, stack_top];

cuts = [ign_cut, switch_cut, throttle_cut, stack_cut, primer_cut, flaps_cut];   // [x0, z0, x1, z1] on the sheet (col_cut and the instruments' are round)

// Front part: uprights on the bottom bar, under the top bar,
// [left side x, z0, z1]: the left end one, the post, the right end one
uprights = [[0, z_bb, z_tr], [x_p, z_bb, z_tr], [frame_w - ext, z_bb, z_tr]];
upright_xs = [for (u = uprights) u[0]];
// bars along x, both over the whole width: [x0, x1, z0] (y 0 .. ext)
front_bars = [[0, frame_w, z_bb - ext],            // bottom bar, under the uprights
              [0, frame_w, z_tr]];                 // top bar, on them
// Sheets [x0, z0, x1, z1], rectangles meeting at the desk top (z_seam,
// loose) and at the post's left side (x_seam). Each is held on three sides:
// - switches: the left end upright, the bottom bar, the post's brackets
// - throttle: the post, the bottom bar, the right end upright
// - yoke: the left end upright, the top bar, the post's brackets
// - radio: the post, the top bar, the right end upright
sheet_switches = [0, sheet_bottom, x_seam - seam_gap / 2, z_seam];
sheet_throttle = [x_seam + seam_gap / 2, sheet_bottom, frame_w, z_seam];
sheet_yoke = [0, z_seam, x_seam - seam_gap / 2, sheet_h];
sheet_radio = [x_seam + seam_gap / 2, z_seam, frame_w, sheet_h];

// desk part: the front rail behind the front part, one stock length, at
// least ear_len past the sheet at both ends
crossbar_xs = upright_xs;    // left sides: under the uprights on the desk
brace_xs = upright_xs;
brace_room = 30;             // upright above the brace, for the connector's leg
// Brace: its inner edge (towards the corner) from the upright's back at
// brace_top down to the crossbar top, brace_rise lower and further back;
// a 45 degree connector in the obtuse angle at each end, so at the top the
// upright needs brace_room above it
brace_rise = brace_len / sqrt(2);
brace_top = ext + brace_rise;
brace_foot_y = ext + brace_rise + ext * sqrt(2);   // the brace's back end on the crossbar
yoke_front_y = frame_overhang;               // the desk edge, the Saitek's housing front
ffb_front_y = yoke_front_y + ffb_back;       // the force feedback yoke's housing front
crossbar_len = ceil((ffb_front_y + yoke_housing.y - ext) / round_d) * round_d;
rear_y = 2 * ext + crossbar_len;
frame_d = rear_y + ext;
rail_len = ceil((frame_w + 2 * ear_len) / round_d) * round_d;
rail = [(frame_w - rail_len) / 2, (frame_w + rail_len) / 2];   // the front rail's ends, [x0, x1]
clamp_xs = [rail[0] + ear_len / 2, rail[1] - ear_len / 2];   // desk clamps, on the rail ends
// the power supply's box: its wall at the crossbar's side (x) and front (y)
psu_x1 = crossbar_xs[2] + psu_bar_in;                    // its right long wall's outside
psu_bar_x = psu_x1 - psu_box.y - psu_flange;             // the PSU bar's left side
psu_bar_xs = [psu_bar_x, crossbar_xs[2]];                // the two bars under it
psu_y0 = rear_y + ext - psu_box.x;                       // its front: its back flush with the frame's
psu_z = ext;                                             // its bottom: on the bars
psu_bolts = [for (x = psu_bar_xs, y = psu_bolt_ys) [x + ext / 2, psu_y0 + y]];   // M5 into the bars' top slots, [x, y]

// --- Pedestal, under the bottom bar ---
legs = [col_x - knee_w / 2, col_x + knee_w / 2];         // open for the legs (under knee_z)
pedestal_x = x_rc;                                       // under the throttle box
pedestal_z = sheet_bottom - pedestal_size.z;             // the box's underside (its top on the bar's bottom)
pedestal_face = [pedestal_x - pedestal_size.x / 2, pedestal_z, pedestal_x + pedestal_size.x / 2, sheet_bottom];
// the fuel selector under it, [x0, y0, z0, x1, y1, z1]
fuel_z = pedestal_z - fuel_size.z;                       // its underside
fuel_box = [pedestal_x - fuel_size.x / 2, -sheet_t + fuel_y[0], fuel_z, pedestal_x + fuel_size.x / 2, -sheet_t + fuel_y[1], pedestal_z];

// --- Sheet screws: M5 through the sheet into T-nuts in the front slots ---
function spread(a, b, step) = let(n = max(1, ceil((b - a) / step))) [for (i = [0 : n]) a + (b - a) * i / n];
function clear_of(p, rects, m) =
   len([for (r = rects) if (p.x > r[0] - m && p.x < r[2] + m && p.y > r[1] - m && p.y < r[3] + m) 1]) == 0;
// The screws keep clear of the instruments' screw ears behind the sheet
// and the AI's bezel in front.
function circ(c, d) = [c.x - d / 2, c.y - d / 2, c.x + d / 2, c.y + d / 2];
avoid = concat(cuts, [col_cut, lock_face, throttle_face, primer_face_r, flaps_face, stack_face],
               [for (c = inst_c) circ(c, max(2 * inst_ear[0] + inst_ear[1], ai_bezel))]);
sheets = [sheet_switches, sheet_throttle, sheet_yoke, sheet_radio];
sheet_names = ["switches", "throttle", "yoke", "radio"];
function on_sheet(p, sheets = sheets) = len([for (r = sheets) if (p.x >= r[0] + sheet_screw_edge && p.x <= r[2] - sheet_screw_edge
                                                                    && p.y >= r[1] + sheet_screw_edge && p.y <= r[3] - sheet_screw_edge) 1]) > 0;
// the screws on one sheet
function screws_on(screws, r) = [for (p = screws) if (p.x >= r[0] - seam_gap && p.x <= r[2] + seam_gap && p.y >= r[1] && p.y <= r[3]) p];
// the sheet's edges held: at least two screws on it (on the bar behind
// the edge or in the seam), spread over half its length at least, one of
// them away from its ends (a screw in a corner holds both edges a little)
function side_held(s, along, len) = let(a = [for (p = s) p[along]])
   len(s) >= 2 && max(a) - min(a) >= len / 2 && len([for (p = s) if (min(p[along], len - p[along]) > ext / 2 + seam_gap) 1]) > 0;
function sides_held(screws, r) = let(s = screws_on(screws, r), m = ext / 2 + seam_gap,
                                     rel = [for (p = s) p - [r[0], r[1]]], w = r[2] - r[0], h = r[3] - r[1])
   (side_held([for (p = rel) if (p.x <= m) p], 1, h) ? 1 : 0) + (side_held([for (p = rel) if (w - p.x <= m) p], 1, h) ? 1 : 0)
   + (side_held([for (p = rel) if (p.y <= m) p], 0, w) ? 1 : 0) + (side_held([for (p = rel) if (h - p.y <= m) p], 0, w) ? 1 : 0);
// the left sheets' screws in the post's brackets, below and above the
// desk top: clear of the corner brackets of the post's joints on its left
// side (under the top bar, over the bottom bar), the two brackets either
// side of the desk top apart
post_brackets =
   [for (r = [[z_bb + ext + post_bracket.y / 2, z_seam - post_bracket.y / 2 - 1],
              [z_seam + post_bracket.y / 2 + 1, z_tr - ext - post_bracket.y / 2]],
         z = spread(r[0], r[1], screw_step_upright))
      if (clear_of([x_p - post_bracket_hole, z], avoid, screw_edge)) [x_p - post_bracket_hole, z]];
// on the end uprights (below and above the desk top, for the sheets
// there), the post (from the bottom bar's slot to the top bar's), the
// bars, and the brackets, [x, z]
sheet_screws = concat([for (p = concat(
      [for (u = [uprights[0], uprights[2]], r = [[u[1] + 20, z_seam - sheet_screw_edge], [z_seam + sheet_screw_edge, u[2] - 20]],
            z = spread(r[0], r[1], screw_step_upright)) [u[0] + ext / 2, z]],
      [for (r = [[z_bb - ext / 2, z_seam - sheet_screw_edge], [z_seam + sheet_screw_edge, z_tr + ext / 2]],
            z = spread(r[0], r[1], screw_step_upright / 2)) [x_p + ext / 2, z]],   // closer: the throttle face's flange covers some
      [for (b = front_bars, x = spread(b[0] + ext / 2, b[1] - ext / 2, screw_step)) [x, b[2] + ext / 2]]))
   if (clear_of(p, avoid, screw_edge) && on_sheet(p)) p], post_brackets);
// M5 through the throttle box floor into T-nuts in the bottom bar's top slot, [x, y]
throttle_bolts = [for (x = throttle_bolt_xs) [throttle_x0 + x, throttle_y0 + throttle_bolt_y]];
// M5 up through the pedestal's top plate into T-nuts in the bottom bar's bottom slot, [x, y]
pedestal_bolts = [for (s = [-1, 1]) [pedestal_x + s * pedestal_bolt_dx, ext / 2]];

// --- Checks ---
function inside(r, b, m) = r[0] >= b[0] + m && r[1] >= b[1] + m && r[2] <= b[2] - m && r[3] <= b[3] - m;
function apart(a, b, m) = a[2] + m <= b[0] || b[2] + m <= a[0] || a[3] + m <= b[1] || b[3] + m <= a[1];
// cut-outs on their sheets
for (c = [ign_cut, switch_cut, primer_cut])
   assert(inside(c, sheet_switches, sheet_edge), "A switches sheet cut-out is too close to its edges");
assert(col_cut[0] >= sheet_edge && col_cut[2] <= x_seam - sheet_edge && col_cut[1] >= z_seam + sheet_edge && col_cut[3] + sheet_web <= sheet_h,
       "Yoke column hole off the yoke sheet");
for (c = [throttle_cut, flaps_cut])
   // (its bottom on the bottom bar's top, the bar behind the sheet under it)
   assert(c[0] >= x_seam + sheet_edge && c[2] <= frame_w - sheet_edge && c[3] <= z_seam - sheet_edge,
          "Throttle or flaps cut-out off the throttle sheet");
assert(post_bracket_hole >= sheet_screw_edge + seam_gap, "The brackets' screws too close to the left sheets' edge");
for (i = [0 : len(post_brackets) - 2])
   assert(post_brackets[i + 1].y - post_brackets[i].y >= post_bracket.y + 1, "The post's brackets overlap");
assert(compass_x - compass_foot.x / 2 >= 0 && compass_x + compass_foot.x / 2 <= frame_w, "Compass stand off the top bar");
assert(stack_cut[0] - x_seam >= sheet_edge, "Radio stack too close to the post");
assert(frame_w - max(stack_cut[2], flaps_cut[2]) >= sheet_edge, "Right part's cut-outs too close to the sheet edge");
assert(stack_cut[1] >= z_seam + sheet_edge, "Radio stack too close to the radio sheet's bottom");
assert(stack_cut[3] <= z_tr - sheet_web + 0.01, "Radio stack too high for the radio sheet");
assert(stack_face[0] >= x_seam + screw_edge && stack_face[2] <= frame_w - screw_edge, "Radio stack runs off the radio sheet");
assert(switch_cut[0] - ign_cut[2] >= sheet_web - 0.01, "Ignition and switch panel holes too close");
assert(x_seam - switch_cut[2] >= sheet_edge && x_s0 + switch_back.x + 3 <= x_br, "Switch panel too close to the post or its brackets");
assert(primer_face_r[2] + 1 <= x_sw0, "Primer face runs into the ignition face");
assert(primer_face_r[0] >= 3 && primer_face_r[1] >= sheet_bottom + 3, "Primer face off the switches sheet");
assert(primer_cut[3] <= back_top, "Primer's back runs into the desk");
assert(primer_x - primer_back / 2 >= ext + 3, "Primer runs into the left upright behind the sheet");
// its bracket goes behind the ignition's back (on the tube's end: panel_t + tube behind the sheet's back)
assert(primer_x - 11 + primer_bracket.x <= x_sw0 + switch_flange || -sheet_t + primer_tube >= switch_back_y + 2,
       "Primer's bracket runs into the ignition's back");
assert(park_x + park_face_x[0] - 10 >= 0 && park_face[2] + 10 <= x_p, "Parking brake not under the left part's bottom bar");
assert(min([for (c = low_cuts) c[1]]) - sheet_bottom >= sheet_web, "Lower panel cut-outs too close to the sheet's bottom");
// the backs behind the sheet: under the desk
assert(switch_cut[3] <= back_top + switch_cut_clear,
       "Switch panel's back runs into the desk");
assert(ign_cut[3] <= back_top + switch_cut_clear, "Ignition's back runs into the desk");
assert(throttle_cut[3] <= back_top + throttle_play, "Throttle box runs into the desk");
assert(flaps_cut[3] <= back_top, "Flaps body runs into the desk");
// every sheet held on three sides at least, two screws on each
for (i = [0 : len(sheets) - 1])
   assert(sides_held(sheet_screws, sheets[i]) >= 3, str("The ", sheet_names[i], " sheet is held on fewer than three sides"));
assert(yoke_front_y - yoke_reach + yoke_wheel_t <= -sheet_t - 15, "Yoke wheel too close to the sheet with the shaft in");
assert(yoke_front_y - yoke_reach + yoke_wheel_t + yoke_collar <= -sheet_t - lock_col_l - 2,
       "Yoke wheel's collar runs into the control lock with the shaft in");
assert(yoke_hole_d >= yoke_shaft_d + 4, "Yoke column hole too tight");
assert(crossbar_len == ffb_bar_len, "Yoke bars not as long as the crossbars (ffb.scad bar_len)");
assert(col_x - ffb_bar_dx - ffb_bar.x / 2 >= x_bay0 && col_x + ffb_bar_dx + ffb_bar.x / 2 <= x_bay1, "Yoke bars outside the case");
assert(x_bay0 >= ext + 3 && x_bay1 + 3 <= x_p, "Yoke runs into the left upright's or the post's crossbar");
assert(ffb_front_y >= 2 * ext + 3, "Force feedback yoke's housing runs into the front rail");
// instruments
for (i = [0 : len(inst_c) - 1])
   let(r = circ(inst_c[i], inst_cut_d)) {
      assert(inside(r, sheet_yoke, sheet_edge) && r[3] <= z_tr - sheet_web + 0.01,
             str(inst_names[i], " off the yoke sheet"));
      assert(apart(r, col_cut, sheet_web), str(inst_names[i], " too close to the yoke column hole"));
      // the control lock's bracket behind the sheet clear of its case and
      // its screw ears
      assert(apart(lock_back, circ(inst_c[i], inst_body_d), 2)
             && len([for (a = [45, 135, 225, 315]) let(e = inst_c[i] + inst_ear[0] * [cos(a), sin(a)])
                    if (!apart(lock_back, circ(e, inst_ear[1]), 2)) 1]) == 0,
             str(inst_names[i], " runs into the control lock's bracket"));
      for (j = [0 : len(inst_c) - 1])
         assert(i == j || norm(inst_c[i] - inst_c[j]) >= max(inst_cut_d + 3, inst_body_d + 1), str(inst_names[i], " runs into another instrument"));
      let(b = circ(inst_c[i], inst_body_d))
         assert(!overlaps([b[0], b[2]], yoke_x) || b[1] >= ffb_h || inst_depth <= ffb_front_y - 3,
                str(inst_names[i], " runs into the force feedback yoke's housing"));
      assert(r[2] <= x_seam - sheet_edge, str(inst_names[i], " too close to the post"));
      assert(circ(inst_c[i], inst_body_d)[2] + 3 <= x_br, str(inst_names[i], " case runs into the post's brackets"));
   }
// the control lock in front of the sheet: clear of the AI's bezel, its
// bracket on the yoke sheet
let(i = search(["AI"], inst_names)[0])
   assert(apart(lock_front, circ(inst_c[i], ai_bezel), 3), "Control lock's flag runs into the AI's bezel");
let(i = search(["HI"], inst_names)[0])
   for (a = hi_knob_a) let(k = inst_c[i] + hi_knob_r * [sin(a), cos(a)])
      assert(apart(lock_front, circ(k, hi_knob_d), 2), "Control lock's flag runs into the HI's knobs");
assert(inside(lock_face, sheet_yoke, 0) && lock_back[0] >= ext + 3 && lock_back[2] <= x_p - 3, "Control lock off the yoke sheet, or into an upright");
let(i = search(["AI"], inst_names)[0])
   for (j = [0 : len(inst_c) - 1]) if (j != i)
      let(d = [abs(inst_c[j].x - inst_c[i].x), abs(inst_c[j].y - inst_c[i].y)])
         assert(norm([max(0, d.x - ai_bezel / 2), max(0, d.y - ai_bezel / 2)]) >= inst_cut_d / 2 + 1,
                str("AI's bezel runs into ", inst_names[j]));
let(i = search(["AI"], inst_names)[0], b = circ(inst_c[i], inst_body_d))
   assert(!overlaps([b[0], b[2]], yoke_x) || b[1] >= ffb_h || ai_depth <= ffb_front_y - 3,
          "AI runs into the force feedback yoke's housing");
let(i = search(["ALT"], inst_names)[0], b = circ(inst_c[i], inst_body_d))
   assert(!overlaps([b[0], b[2]], yoke_x) || b[1] >= ffb_h || alt_depth <= ffb_front_y - 3,
          "ALT runs into the force feedback yoke's housing");
let(i = search(["HI"], inst_names)[0], b = circ(inst_c[i], inst_body_d))
   assert(!overlaps([b[0], b[2]], yoke_x) || (inst_c[i].y + hi_deep_z >= ffb_h || hi_depth <= ffb_front_y - 3)
                                           && (b[1] >= ffb_h || hi_low_depth <= ffb_front_y - 3),
          "HI runs into the force feedback yoke's housing");
let(i = search(["TC"], inst_names)[0], b = circ(inst_c[i], inst_body_d))
   assert(!overlaps([b[0], b[2]], yoke_x) || (inst_c[i].y + tc_deep_z >= ffb_h || tc_depth <= ffb_front_y - 3)
                                           && (b[1] >= ffb_h || tc_low_depth <= ffb_front_y - 3),
          "TC runs into the force feedback yoke's housing");
for (n = ["NAV 1", "NAV 2"]) let(i = search([n], inst_names)[0], b = circ(inst_c[i], inst_body_d))
   assert(!overlaps([b[0], b[2]], yoke_x) || b[1] >= ffb_h
          || (!overlaps([inst_c[i].x + nav_deep_x, b[2]], yoke_x) || nav_depth <= ffb_front_y - 3) && nav_low_depth <= ffb_front_y - 3,
          str(n, " runs into the force feedback yoke's housing"));
assert(sheet_h <= sheet_h_max, "Panel too high for the monitor");
assert(abs(throttle_y0 + throttle_bolt_y - ext / 2) < 0.01, "Throttle floor bolts miss the bottom bar's slot");
assert(x_p + ext + 3 <= throttle_x0 - throttle_play && flaps_cut[2] <= frame_w - ext, "Throttle box or flaps over an upright");
assert(throttle_z + throttle_rod_z <= switch_z + n172_throttle_dz, "Throttle rods higher than in the 172N");
assert(throttle_cut[1] - sheet_bottom >= ext && flaps_cut[1] - sheet_bottom >= ext, "Throttle or flaps cut-out over the bottom bar");
assert(ext + brace_rise + ext / sqrt(2) <= rear_y, "Braces do not land on the crossbars");
assert(brace_top + brace_room <= z_tr, "Braces too long: no room for the connector on the upright");
assert(rail_len <= desk.x && frame_d <= frame_overhang + desk.y, "Frame does not fit on the desk");
assert(2 * ext - frame_overhang >= 10, "Front rail barely on the desk");
// leg room: under the desk top only what stays over the knees
assert(sheet_bottom >= knee_z + 10 || legs[1] <= 0, "Lower panel runs into the knees (lower the chair, knee_z)");
assert(primer_z - primer_bracket.y / 2 >= knee_z + 10, "Primer runs into the knees");
// the parking brake hangs between the knees: what is lower than knee_z + 10 stays in knee_gap
assert(park_reach[1] >= knee_z + 10
       || park_reach[0] >= col_x - knee_gap / 2 + 10 && park_reach[2] <= col_x + knee_gap / 2 - 10,
       "Parking brake (its handle stowed or set) runs into the knees (knee_gap)");
assert(pedestal_face[1] >= knee_z + 10 || pedestal_face[0] >= legs[1], "Pedestal in the leg room");
assert(pedestal_face[0] >= x_p + ext + 3 && pedestal_face[2] <= frame_w - ext - 3, "Pedestal under an upright (its lip behind the bottom bar)");
assert(pedestal_face[0] > park_face[2] + 10, "Pedestal runs into the parking brake");
// the fuel selector under the pedestal: right of the leg room (it is below
// the knees), under the frame, clear of the parking brake
assert(fuel_box[0] >= legs[1] + 10, "Fuel selector in the leg room");
assert(fuel_box[0] >= ext && fuel_box[3] <= frame_w - ext, "Fuel selector wider than the frame");
assert(fuel_box[0] > park_reach[2] + 10, "Fuel selector runs into the parking brake");
assert(fuel_y[1] <= pedestal_size.y - 10, "Fuel selector reaches out of the pedestal's back");
assert(fuel_box[2] >= -desk_h + 150, "Fuel selector too near the floor");
assert(pedestal_lip[1] <= ext - 3, "Pedestal's lip runs into the throttle box's floor");
assert(pedestal_x - pedestal_size.x / 2 <= throttle_x0 + throttle_size.x, "Pedestal not under the throttle box");
assert(clamp_open >= ext + desk.z + 1, "Desk clamps do not open far enough for the rail and the desk");
assert(clamp_reach >= clamp_y + 2, "Desk clamps do not reach over the rail to the desk");
assert(clamp_y - clamp_pad_d / 2 >= frame_overhang - 3, "Desk clamp jaw not under the desk");
assert(clamp_w + 10 <= ear_len, "Desk clamps do not fit on the rail ends beside the sheet");
assert(park_size.y <= desk.y / 3, "Parking brake body too deep under the desk");
// the rudder pedals on the floor under the desk, under the knees
assert(pedals_y - pedals_pad_y - pedals_back + pedals_size.y <= frame_overhang + desk.y, "Rudder pedals reach past the desk's back");
assert(-desk_h + pedals_size.z <= knee_z - 150, "Rudder pedals' pads too high for the knees");
assert(pedals_size.x <= knee_w + 60, "Rudder pedals wider than the leg room");
assert(park_bolt_dx * 2 + m5_head_d <= park_size.x, "Parking brake bolts do not fit");
// the power supply's box in the right bay, under the radio stack
assert(psu_bar_x >= crossbar_xs[1] + ext + 50, "PSU bar too near the post's crossbar");
assert(psu_bar_x + ext == psu_x1 - psu_box.y + psu_bar_in, "PSU bar not under the box's left wall");
assert(psu_y0 + psu_bolt_ys[0] - 10 >= brace_foot_y + 10, "Power supply's front bolt on the right brace's foot");
assert(psu_y0 >= 2 * ext + 3, "Power supply's box runs into the front rail");
assert(psu_y0 + psu_bolt_ys[1] + 6 <= rear_y, "Power supply's rear bolts off the bars (on the rear rail)");
assert(psu_z + psu_box.z + 10 <= stack_z0, "Power supply's box under the radio stack: too high");
assert(frame_overhang + desk.y - (rear_y + ext) >= psu_plug_room, "No room on the desk behind the frame for the power supply's plug");
