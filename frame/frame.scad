// Cockpit frame: aluminium extrusion frame and panel sheets on the desk
//
// Two parts of 2020 extrusion: the front part (vertical, in front of the
// desk edge: a bottom bar under the lower panel, which hangs below the
// desk top, three uprights on it (left end, the post, right end) and a top
// bar on them, both bars over the whole width) and the desk part (a ladder
// on the desk, the force feedback yoke's housing behind its front rail),
// bolted together and braced at 45 degrees; four 3 mm plywood or HDF
// sheets over the front, one per group of components (switches, throttle,
// yoke, radio), each held on three sides (the sheets right of the post on
// it, the ones left of it on corner brackets on its left side), with a
// cut-out for every component, laid out like the X-Plane 172N panel. The
// parking brake and the pedestal hang under the bottom bar, the fuel
// selector under the pedestal. Values, layout
// and checks are in frame.inc.scad; this file has the views and the cut
// list (echo). It has no printed parts. The main, front, back and behind
// views are the complete cockpit, with every component's own model (use,
// the cockpit_* modules) and the rudder pedals on the floor; the others
// show the components as blocks.
//
// Bought parts (lengths: see the echo of the build, or the README):
// - 2020 extrusion, front part (cut to length): bottom bar, 3 uprights
//   (left end, post, right end), top bar
// - 2020 extrusion, desk part (stock lengths): front rail, rear rail,
//   3 crossbars, the PSU bar (as long), 3 braces (cut square); 2040: the 2 yoke bars, as long
//   as the crossbars (the force feedback yoke's, yoke/ffb.scad)
// - 6 45 degree connectors for 2020, one at each brace end
// - corner brackets, M5 screws and T-nuts (6 mm slot); corner brackets
//   on the post for the left sheets (post_brackets), an M5 nut glued on
//   each one's free leg
// - 3 mm plywood or HDF: the switches, throttle, yoke and radio sheets
// - 2 screw clamps with rubber jaws, at least ext + desk.z opening
//   (clamp_open, clamp_reach), to clamp the rail ends onto the desk
// - felt pads on the uprights' backs, against the desk edge
//
// Assembly:
// 1. Front part, flat on the floor: the three uprights between the bottom
//    bar and the top bar, with corner brackets.
// 2. Cut the sheets (sheet_* and cuts, col_cut and the instruments' holes
//    (round, inst_c), sheet_screws in the echo, the "sheet" view), drill
//    their screw holes, and screw them onto the front slots with T-nuts
//    (drop-in T-nuts, so every sheet comes off on its own). The left
//    sheets' edges at the post go onto corner brackets on the post's left
//    side slot (post_brackets), their free legs flush with the post's
//    front, an M5 nut glued onto each leg's back so the screw comes out
//    from the front.
// 3. Desk part: the front rail, the rear rail, the crossbars, the PSU
//    bar (psu_bar_x, under the power supply's box) and the yoke bars (2040 on edge, ffb_bar_dx either side of the column,
//    two corner brackets on each end).
// 4. Put the desk part on the desk, stand the front part in front of the
//    desk edge, the uprights' backs against the edge (felt pads), the lower
//    panel hanging below the desk top, and bolt it on: a corner bracket
//    from each upright's back to the front rail, the braces from them to
//    the crossbars with a 45 degree connector on each end, in the obtuse
//    angle. Clamp each rail end (ear) onto the desk with a screw clamp.
// 5. Build the force feedback base on the yoke bars (yoke/ffb.md),
//    its case front at ffb_front_y; the wheel's tube through the column
//    hole.
// 6. Push the throttle box through its cut-out onto the bottom bar until
//    its face is on the sheet, bolt its floor into the bar
//    (throttle_bolts), drill the sheet through its flange holes and screw
//    the flange on (M3, nuts behind the sheet). The flaps panel goes
//    through its cut-out right of it onto the bar, its plate screwed onto
//    the sheet; the pedestal and the parking brake hang under the bottom
//    bar (two M5 each up into its bottom slot, pedestal_bolts).
// 7. Bolt the compass stand into T-nuts in the top bar's top slot
//    (compass_bolts).
// 8. Set the force feedback base's power supply box (yoke/psu.md) on
//    the right end crossbar and the PSU bar, its back flush with the
//    frame's, and bolt its flanges into T-nuts in their top slots
//    (psu_bolts, M5 with washers).

include <frame.inc.scad>

// The components' own models, for the complete cockpit; each
// has a cockpit_* module (or the instruments' *_parts) in its own
// coordinates, placed here. The paths are from target/, where the views are
// rendered; the Makefile puts lib/ on OPENSCADPATH for their includes.
use <../../throttle/throttle_box.scad>
use <../../flaps/flaps.scad>
use <../../pedestal/pedestal.scad>
use <../../fuelselector/fuelselector.scad>
use <../../switchpanel/switches.scad>
use <../../switchpanel/primer.scad>
use <../../parkbrake/parkbrake.scad>
use <../../pedals/pedals.scad>
use <../../ignition/ignition.scad>
use <../../yoke/yoke.scad>
use <../../yoke/ffb.scad>
use <../../yoke/psu.scad>
use <../../yoke/lock.scad>
use <../../compass/compass.scad>
use <../../radio/kma26.scad>
use <../../radio/kx155.scad>
use <../../radio/kt76c.scad>
use <../../instruments/tc.scad>
use <../../instruments/hi.scad>
use <../../instruments/vsi.scad>
use <../../instruments/asi.scad>
use <../../instruments/ai.scad>
use <../../instruments/alt.scad>
use <../../instruments/cdi.scad>
use <../../instruments/rpm.scad>

$fn = 40;

// --- View colors ---
c_alu = "#c3c9d0";
c_sheet = "#4a4f57";
c_desk = "#c8a77a";
c_device = "#1d1f22";
c_box = "#1d1f22";
c_switch = "#1d1f22";

echo(frame = [frame_w, frame_d], top = sheet_h, bottom = sheet_bottom);
echo(front_part_2020_cut = [["bottom bar", frame_w], ["uprights", [for (u = uprights) u[2] - u[1]]], ["top bar", frame_w]]);
echo(desk_part_2020 = [["front rail", rail_len], ["rear rail", frame_w], [str(len(crossbar_xs), " crossbars"), crossbar_len], ["PSU bar", crossbar_len],
                       [str(len(brace_xs), " braces, cut square"), brace_len]],
     desk_part_2040 = [["2 yoke bars", ffb_bar_len]]);
echo(sheets = [for (i = [0 : len(sheets) - 1]) [sheet_names[i], sheets[i], len(screws_on(sheet_screws, sheets[i])), sides_held(sheet_screws, sheets[i])]],
     screws = len(sheet_screws), post = x_p, seam = x_seam);
echo(post_brackets = post_brackets);
echo(switch_z = switch_z, switch_ign_rise = switch_ign_rise, throttle_z = throttle_z, col = [col_x, col_z]);
echo(ign_cut = ign_cut, switch_cut = switch_cut, primer_cut = primer_cut, park_face = park_face,
     col_cut_round = [col_x, col_z, yoke_hole_d], throttle_cut = throttle_cut, flaps_cut = flaps_cut,
     stack_cut = stack_cut);
echo(instruments = [for (i = [0 : len(inst_c) - 1]) [inst_names[i], inst_c[i]]], inst_cut_d = inst_cut_d);
echo(sheet_screws = sheet_screws, throttle_bolts = throttle_bolts, flaps_bolts = flaps_bolts);
echo(pedestal_face = pedestal_face, pedestal_bolts = pedestal_bolts, fuel_box = fuel_box);
echo(compass_bolts = compass_bolts);
echo(psu_box = [psu_x1 - psu_box.y, psu_y0, psu_x1, psu_y0 + psu_box.x], psu_bar_x = psu_bar_x, psu_bolts = psu_bolts,
     hub_room = [[crossbar_xs[1] + ext, 2 * ext, psu_bar_x, rear_y], [psu_bar_x + ext, 2 * ext, crossbar_xs[2], psu_y0]]);
echo(m5 = len(sheet_screws) + 2 + 2 + 2 + 2 + len(compass_bolts) + len(psu_bolts), post_brackets = len(post_brackets), desk_clamps = len(clamp_xs), clamp_y = clamp_y);

// --- Frame ---

module bar(p0, size) {
   color(c_alu) translate(p0) cube(size);
}

// 45 degree brace behind the upright at x, cut square: its inner edge
// from the upright's back at brace_top down to the crossbar top, and a 45
// degree connector in the obtuse angle at each end (drawn on its +x side)
module brace(x) {
   a = [ext, brace_top];
   d = [1, -1] / sqrt(2);       // along the brace (y, z)
   o = [1, 1] / sqrt(2);        // away from the corner
   multmatrix([[1, 0, 0, x], [0, d.x, o.x, a.x], [0, d.y, o.y, a.y], [0, 0, 0, 1]])
      color(c_alu) cube([ext, brace_len, ext]);
   // connectors (view only): one leg on the brace, one on the upright / crossbar
   color("#5a6068") translate([x + ext, 0, 0]) rotate([0, 90, 0]) linear_extrude(3)
      for (e = [[a, [0, 1], d], [a + brace_len * d, [1, 0], -d]])
         hull() {
            translate([-(e[0].y + 2), e[0].x + 2]) square(1);
            translate([-(e[0].y + 2 + 30 * e[1].y), e[0].x + 2 + 30 * e[1].x]) square(1);
            translate([-(e[0].y + 2 + 30 * e[2].y), e[0].x + 2 + 30 * e[2].x]) square(1);
         }
}

module front_part() {
   for (b = front_bars)
      bar([b[0], 0, b[2]], [b[1] - b[0], ext, ext]);
   for (u = uprights)
      bar([u[0], 0, u[1]], [ext, ext, u[2] - u[1]]);
   for (p = post_brackets)
      post_bracket_part(p.y);
}

// A corner bracket on the post's left side, its free leg in the front
// plane under the left sheet's edge, its web behind (view only)
module post_bracket_part(z) {
   b = post_bracket;
   color("#5a6068") translate([x_p, 0, z - b.y / 2]) {
      translate([-b.z, 0, 0]) cube([b.z, b.x, b.y]);                 // on the post's side
      translate([-b.x, 0, 0]) cube([b.x, b.z, b.y]);                 // in the front plane
      translate([0, 0, b.y / 2 - 1.5]) linear_extrude(3)
         polygon([[-b.z, b.z], [-b.x + 1, b.z], [-b.z, b.x - 1]]);                         // web
   }
}

module desk_frame_part() {
   bar([rail[0], ext, 0], [rail[1] - rail[0], ext, ext]);
   bar([0, rear_y, 0], [frame_w, ext, ext]);
   for (x = concat(crossbar_xs, [psu_bar_x]))
      bar([x, 2 * ext, 0], [ext, crossbar_len, ext]);
   for (s = [-1, 1])
      bar([col_x + s * ffb_bar_dx - ffb_bar.x / 2, 2 * ext, 0], [ffb_bar.x, ffb_bar_len, ffb_bar.y]);
   for (x = brace_xs)
      brace(x);
}

module frame_part() {
   front_part();
   desk_frame_part();
}

// Bought screw clamp, view only: the fixed jaw on the rail end, the spine
// in front of the rail, the screw jaw on the desk underside
module desk_clamp_part(x) {
   bar_w = 12;                                // the clamp's bars, across (x) and thick
   spine_y = clamp_y - clamp_reach;           // spine inner face
   top = ext + 3;                             // over the rubber jaw
   low = ext + 3 - clamp_open - 12;        // bottom bar top, the opening left as screw travel
   translate([x, 0, 0]) {
      color("#5a6068") {
         translate([-bar_w / 2, spine_y - bar_w, low - bar_w]) cube([bar_w, bar_w, top + bar_w - low + bar_w]);
         translate([-bar_w / 2, spine_y - bar_w, top]) cube([bar_w, clamp_reach + bar_w + clamp_pad_d / 2, bar_w]);
         translate([-bar_w / 2, spine_y - bar_w, low - bar_w]) cube([bar_w, clamp_reach + bar_w + 8, bar_w]);
      }
      color("#b9c0c8") translate([0, clamp_y, low - bar_w - 25]) {
         cylinder(d = 8, h = -desk.z - 6 - (low - bar_w - 25));
         translate([0, 0, 6]) rotate([0, 90, 0]) cylinder(d = 7, h = clamp_w + 15, center = true);
         translate([0, 0, -desk.z - 6 - (low - bar_w - 25)]) cylinder(d = clamp_pad_d, h = 3);
      }
      color("#222") translate([0, clamp_y, 0]) {
         translate([0, 0, ext]) cylinder(d = clamp_pad_d, h = 3);
         translate([0, 0, -desk.z - 3]) cylinder(d = clamp_pad_d, h = 3);
      }
   }
}

module clamps_part() {
   for (x = clamp_xs) desk_clamp_part(x);
}

// --- Sheet, x / z on the sheet ---

module rect(r) {
   translate([r[0], r[1]]) square([r[2] - r[0], r[3] - r[1]]);
}

// the switches, throttle, yoke and radio sheets (seam_gap apart at the
// post, a hairline at the desk top in the views)
module sheet_2d() {
   gap = 0.25;
   difference() {
      union()
         for (r = sheets)
            rect(r + [0, r[1] >= z_seam ? gap : 0, 0, 0]);
      for (c = cuts) rect(c);
      translate([col_x, col_z]) circle(d = yoke_hole_d);
      for (c = inst_c) translate(c) circle(d = inst_cut_d, $fn = 120);
      for (p = sheet_screws)
         translate(p) circle(d = m5_d);
   }
}

module sheet_part() {
   color(c_sheet)
      rotate([90, 0, 0])
         linear_extrude(sheet_t)
            sheet_2d();
}

// --- Components, view only ---

module desk_part() {
   color(c_desk)
      translate([-100, frame_overhang, -desk.z])
         cube([frame_w + 200, desk.y, desk.z]);
}

// The force feedback yoke: its housing behind the front rail, the shaft
// through the column hole, the wheel (a block)
module yoke_part() {
   wy = yoke_front_y - yoke_reach + yoke_wheel_t / 2;   // wheel middle
   color(c_device) {
      translate([yoke_x[0], ffb_front_y, 0])
         cube([yoke_housing.x, yoke_housing.y, ffb_h]);
      translate([col_x, ffb_front_y + 1, col_z])
         rotate([90, 0, 0]) cylinder(d = yoke_shaft_d, h = ffb_front_y + 1 - wy);
      translate([col_x, wy, col_z]) {
         cube([yoke_wheel_w - 80, 24, 26], center = true);
         for (s = [-1, 1])
            translate([s * (yoke_wheel_w / 2 - 20), 0, 0])
               rotate([0, s * 15, 0]) cylinder(d = 32, h = 110, center = true);
      }
   }
}

// The DIY radio stack's units (blocks), their faces on the sheet
module radio_part() {
   h = stack_units_h;
   color(c_device)
      for (i = [0 : len(h) - 1])
         let(z1 = stack_top - (i == 0 ? 0 : h[0] + (i > 1 ? h[1] : 0) + (i > 2 ? h[2] : 0)))
            translate([stack_face[0], -sheet_t - 5, z1 - h[i] + 0.5]) cube([stack_w, 5, h[i] - 1]);
}

// The instruments (blocks): the cases behind the sheet, the faces in front
module instruments_block_part() {
   for (c = inst_c)
      translate([c.x, -sheet_t, c.y]) rotate([-90, 0, 0]) {
         color(c_device) cylinder(d = inst_body_d, h = sheet_t + inst_depth);
         color("#e8e8e8") translate([0, 0, -1]) cylinder(d = inst_cut_d - 6, h = 1);
      }
}

module switch_panel_part() {
   f = switch_flange;
   y_face = -sheet_t - 3;           // panel_t, the face on the sheet
   z_ign = ign_z + f;               // backs' bottoms
   z_sw = switch_z + f;
   // [back x0, back z0, back width] of the ignition and the switches
   backs = [[x_sw0 + f, z_ign, switch_ign_w], [x_s0, z_sw, switch_back.x]];
   color(c_sheet)
      for (p = backs) {
         translate([p[0] - f, y_face, p[1] - f]) cube([p[2] + 2 * f, 3, switch_back.y + 2 * f]);
         // rim, through the sheet
         difference() {
            translate([p[0], y_face + 3, p[1]]) cube([p[2], 8, switch_back.y]);
            translate([p[0] + 2.5, y_face, p[1] + 2.5]) cube([p[2] - 5, 20, switch_back.y - 5]);
         }
      }
   color(c_switch)
      for (p = backs)
         translate([p[0] + 4, 5, p[1] + 4]) cube([p[2] - 8, switch_depth, switch_back.y - 8]);
   // key, rockers and toggles on the face
   color("#b9c0c8") translate([x_sw0 + f + 38.5, y_face, z_ign + 40]) rotate([90, 0, 0]) cylinder(d = 24, h = 4);
   color("#c0392b") translate([x_s0 + 11, y_face - 4, z_sw + 23]) cube([24, 4, 31]);
   color("#222") translate([x_sw1 - f - 35, y_face - 4, z_sw + 23]) cube([24, 4, 31]);
   for (i = [0 : 5])
      color("#d0d4da") translate([x_s0 + 51 + i * 19, y_face, z_sw + 27])
         rotate([90, 0, 0]) cylinder(d = 4, h = 18);
}

// Primer: face, tube through the sheet, bracket behind it, knob
module primer_part() {
   y_face = -sheet_t - 3;           // panel_t
   color(c_sheet)
      translate([primer_face_r[0], y_face, primer_face_r[1]]) cube([primer_face, 3, primer_face]);
   color("#3d7bd9") {
      translate([primer_x - 11, y_face + 3, primer_z - 11]) cube([22, primer_tube, 22]);
      translate([primer_x - 11, y_face + 3 + primer_tube, primer_z - primer_bracket.y / 2])
         cube([11 + primer_bracket.x, primer_bracket.z, primer_bracket.y]);
   }
   color("#b9c0c8")
      translate([primer_x, y_face + 3 + primer_tube, primer_z]) rotate([-90, 0, 0]) cylinder(d = 6, h = primer_depth - primer_tube);
   color("#1d1f22")
      translate([primer_x, y_face, primer_z]) rotate([90, 0, 0]) cylinder(d = 22, h = 14);
}

module throttle_part() {
   r = 10;
   f = throttle_flange;
   translate([throttle_x0, throttle_y0, throttle_z]) {
      color(c_box) {
         difference() {
            hull()
               for (x = [r, throttle_size.x - r], y = [r, throttle_size.y - r])
                  translate([x, y, 0]) cylinder(r = r, h = throttle_size.z);
            translate([3, 3, 3]) cube(throttle_size - [6, 6, 0]);
         }
         translate([-f, 0, 0]) cube([throttle_size.x + 2 * f, throttle_face_t, throttle_size.z + f]);
      }
      color("#b9c0c8")
         for (x = throttle_bolt_xs)
            translate([x, throttle_bolt_y, 3]) cylinder(d = m5_head_d, h = 3);
      for (i = [0 : 2])
         translate([throttle_rod_xs[i], 0, throttle_rod_z]) {
            color("#b9c0c8") rotate([90, 0, 0]) cylinder(d = 6, h = 60);
            color(["#222", "#9aa0a8", "#c0392b"][i])
               translate([0, -60, 0]) rotate([90, 0, 0]) cylinder(d = 26, h = 14);
         }
   }
}

// The pedestal under the bottom bar: a box open at the back, its face in
// the sheet's front plane, the lip behind the bar, its bolts up into the bar
module pedestal_part() {
   size = pedestal_size;
   t = 3;
   translate([pedestal_x - size.x / 2, -sheet_t, pedestal_z]) {
      color(c_box) difference() {
         union() {
            cube(size);
            translate([0, sheet_t + ext, size.z - 1]) cube([size.x, pedestal_lip[0], pedestal_lip[1] + 1]);
         }
         translate([t, t, t]) cube([size.x - 2 * t, size.y, size.z - t - pedestal_top_t]);
      }
      color("#b9c0c8")
         for (s = [-1, 1])
            translate([size.x / 2 + s * pedestal_bolt_dx, sheet_t + ext / 2, size.z - pedestal_top_t - 3]) cylinder(d = m5_head_d, h = 3);
   }
   // trim wheel rim out of a slot in the face, the trim indicator slot left of it
   w = pedestal_wheel;
   color("#222")
      translate([pedestal_x + w[0] - w[4] / 2, -sheet_t + w[1], pedestal_z + w[2]])
         rotate([0, 90, 0]) cylinder(d = w[3], h = w[4]);
   i = pedestal_ind;
   color("#ddd")
      translate([pedestal_x + i[0] - i[2] / 2, -sheet_t - 0.5, pedestal_z + i[1] - i[3] / 2]) cube([i[2], 1, i[3]]);
}

// Fuel selector under the pedestal: the box, the placard on its top in
// front of the pedestal, the handle on it pointing forward (BOTH)
module fuel_part() {
   b = fuel_box;
   color(c_device) translate([b[0], b[1], b[2]]) cube([b[3] - b[0], b[4] - b[1], b[5] - b[2]]);
   color("#141414") translate([pedestal_x - 6, -sheet_t + fuel_axis_y - 12, pedestal_z])
      cube([12, fuel_handle[0] + 12, fuel_handle[1]]);
}

// Flaps panel (flaps/): its face on the sheet right of the throttle box,
// the foot on the bottom bar, the indicator's slot and the lever
module flaps_part() {
   y = -sheet_t - flaps_face_t;
   color(c_device) {
      translate([flaps_face[0], y, flaps_face[1]])
         cube([flaps_plate.x, flaps_face_t, flaps_plate.y]);
      translate([flaps_x - flaps_body.x / 2, y, throttle_z])
         cube([flaps_body.x, flaps_body.z, 3]);
   }
   color("#ddd") translate([flaps_x + 6.4, y - 0.5, throttle_z + 15]) cube([3, 1, 48]);
   color("#eee") translate([flaps_x + 17.7, y - 7, throttle_z + 58]) cube([26, 5, 10]);
}

// Parking brake: the body hanging under the bottom bar, its face in the
// sheet's front plane, the handle stowed (pointing left, almost flush) or
// set (pulled out, pointing down)
module park_part(set = false) {
   z = park_axis_z;
   pull = set ? park_set_out : 0;
   color(c_device) {
      translate([park_x - park_size.x / 2, -sheet_t, park_z - park_size.z]) cube(park_size);
      translate([park_face[0], -sheet_t, park_face[1]]) cube([park_face[2] - park_face[0], 5, park_size.z]);
   }
   color("#b9c0c8") {
      for (s = [-1, 1])
         translate([park_x + s * park_bolt_dx, ext / 2, park_z - 6]) cylinder(d = 5, h = 6);
      translate([park_x, 1 - sheet_t, z]) rotate([90, 0, 0]) cylinder(d = 6, h = 2 + pull);
   }
   color("#1d1f22")
      translate([park_x, -sheet_t - 1 - pull - 12, z])
         rotate(set ? [180, 0, 0] : [0, -90, 0])
            translate([-6, -9, -6]) cube([12, 18, park_handle + 6]);
}

// Compass over the panel on the right top bar: the stand, the body with
// its bezel and the card behind the window
module compass_part() {
   translate([compass_x, ext / 2, z_tr + ext]) {
      color(c_box) {
         translate([-compass_foot.x / 2, -compass_foot.y / 2, 0]) cube(compass_foot);
         translate([-compass_neck.x / 2, -compass_neck.y / 2, 0]) cube([compass_neck.x, compass_neck.y, compass_rise]);
      }
      translate([0, -compass_stand_dy, compass_rise]) {
         color(c_device) translate([-compass_body.x / 2, compass_face_dy, 0]) cube(compass_body);
         color("#e8e8e8") translate([-24, compass_face_dy - 0.5, compass_body.z / 2 - 13]) cube([48, 1, 26]);
      }
      color("#b9c0c8") for (s = [-1, 1]) translate([s * compass_bolt_dx, 0, compass_foot.z]) cylinder(d = m5_head_d, h = 3);
   }
}

module components() {
   compass_part();
   yoke_part();
   radio_part();
   instruments_block_part();
   switch_panel_part();
   primer_part();
   throttle_part();
   pedestal_part();
   fuel_part();
   flaps_part();
   park_part();
   clamps_part();
   psu_block_part();
}

// the force feedback base's power supply on the desk, under the radio stack
module psu_block_part() {
   color(c_device) translate([psu_x1 - psu_box.y, psu_y0, psu_z]) cube([psu_box.y, psu_box.x, psu_box.z]);
}

// --- The complete cockpit, the components' own models ---

// The DIY yoke's wheel where the Saitek's is, its tube all in, the force
// feedback base (yoke/ffb.scad) behind the front rail (its bars are the
// desk part's, desk_frame_part)
module ffb_yoke_part() {
   wheel_at();
   ffb_at();
   lock_at();
}

module wheel_at() {
   wy = yoke_front_y - yoke_reach + yoke_wheel_t / 2;   // wheel middle
   translate([col_x, wy, col_z]) cockpit_yoke();
}

module ffb_at() {
   translate([col_x, 2 * ext, 0]) cockpit_ffb();
}

// the control lock on the yoke sheet, in
module lock_at() {
   translate([col_x, -sheet_t, col_z]) cockpit_lock();
}

// its box turned: the fan end to the pilot, on the right end crossbar and the PSU bar
module psu_at() {
   translate([psu_x1, psu_y0, psu_z]) rotate([0, 0, 90]) cockpit_psu();
}

module compass_at() {
   translate([compass_x, ext / 2 - compass_stand_dy, z_tr + ext]) cockpit_compass();
}

// The DIY radio stack, top to bottom; a unit's plate on the sheet
module stack_part() {
   for (i = [0 : 3]) stack_unit_at(i);
}

// Unit i of the stack, from the top
module stack_unit_at(i) {
   y = -sheet_t - 2;            // plate_t
   h = stack_units_h;
   z = [for (s = [h[0], h[0] + h[1], h[0] + h[1] + h[2], stack_h]) stack_top - s];   // the units' bottoms
   translate([stack_face[0], y, z[i]])
      if (i == 0) cockpit_kma26();
      else if (i == 1) cockpit_kx155();
      else if (i == 2) cockpit_kx155(second = true);
      else cockpit_kt76c();
}

// The instruments, their axes on the sheet's front (inst_names' order)
module instruments_part() {
   for (n = inst_names) instrument_at(n);
}

// The instrument named n (inst_names)
module instrument_at(n) {
   i = search([n], inst_names)[0];
   assert(i != [], str("No instrument ", n));
   translate([inst_c[i].x, -sheet_t, inst_c[i].y])
      if (n == "TC") tc_parts();
      else if (n == "HI") hi_parts();
      else if (n == "VSI") vsi_parts();
      else if (n == "ASI") asi_parts();
      else if (n == "AI") ai_parts();
      else if (n == "ALT") alt_parts();
      else if (n == "RPM") rpm_parts();
      else cdi_parts();
}

// The lower panel: ignition, primer, switches; throttle, flaps; the pedestal
module lower_panel_part() {
   ignition_at();
   primer_at();
   switches_at();
   throttle_at();
   flaps_at();
   pedestal_at();
   fuelselector_at();
   parkbrake_at();
}

module ignition_at() {
   f = switch_flange;
   translate([x_sw0 + f + switch_ign_w / 2, -sheet_t, ign_z + f + switch_back.y / 2]) cockpit_ignition();
}

module primer_at() { translate([primer_x, -sheet_t, primer_z]) cockpit_primer(); }

module switches_at() { translate([x_s0, -sheet_t - 3, switch_z + switch_flange]) cockpit_switches(); }  // panel_t

module throttle_at() { translate([throttle_x0, throttle_y0, throttle_z]) cockpit_throttle(); }

module flaps_at() { translate([flaps_x, -sheet_t - flaps_face_t, throttle_z]) cockpit_flaps(); }

module pedestal_at() { translate([pedestal_x, -sheet_t, pedestal_z]) cockpit_pedestal(); }

// in the pedestal's coordinates, under it
module fuelselector_at() { translate([pedestal_x, -sheet_t, pedestal_z]) cockpit_fuelselector(); }

module parkbrake_at() { translate([park_x, -sheet_t, park_axis_z]) cockpit_parkbrake(); }

// the rudder pedals on the floor, centred on the yoke column
module pedals_at() { translate([col_x, pedals_y - pedals_pad_y, -desk_h]) cockpit_pedals(); }

// From the left, cut at the yoke column: the desk, the yoke, the lower
// panel and the rudder pedals on the floor under them
module legs_view() {
   intersection() {
      union() {
         desk_part();
         frame_part();
         sheet_part();
         ffb_yoke_part();
         lower_panel_part();
         pedals_at();
      }
      translate([col_x - 400, -300, -desk_h - 10]) cube([400 + pedals_size.x / 2 - 60, 1200, desk_h + 500]);
   }
}

module complete_view(desk = true) {
   if (desk) desk_part();
   frame_part();
   sheet_part();
   compass_at();
   ffb_yoke_part();
   psu_at();
   stack_part();
   instruments_part();
   lower_panel_part();
   clamps_part();
   pedals_at();
}

// --- The components as blocks ---

module cockpit_view() {
   desk_part();
   frame_part();
   sheet_part();
   components();
}

// Sheet cutting view: the sheets with the frame behind them
module sheet_view() {
   frame_part();
   sheet_part();
}

// The yoke on the desk and the lower panel under it, cut through the yoke column (seen from the right)
module yoke_view() {
   intersection() {
      union() {
         desk_part();
         frame_part();
         sheet_part();
         yoke_part();
         switch_panel_part();
         park_part();
      }
      translate([col_x - 300, -200, park_face[1] - 10]) cube([300, 600, 400]);
   }
}

// Below the desk top: the lower panel and what hangs under it
module under_view() {
   intersection() {
      union() {
         desk_part();
         frame_part();
         sheet_part();
         pedestal_part();
         fuel_part();
         park_part(set = true);
         clamps_part();
         throttle_part();
         flaps_part();
         switch_panel_part();
         primer_part();
         yoke_part();
      }
      translate([-110, -200, fuel_z - 1]) cube([frame_w + 220, 600, -fuel_z + 1]);
   }
}

// Close-up of the left desk clamp, the desk and the frame around it cut off
module clamp_view() {
   x0 = rail[0] - 40;
   x1 = 60;
   color(c_desk) translate([x0, frame_overhang, -desk.z]) cube([x1 - x0, 110, desk.z]);
   color(c_alu) {
      translate([rail[0], ext, 0]) cube([x1 - rail[0], ext, ext]);
      translate([0, 0, -60]) cube([ext, ext, 130]);
      translate([0, 2 * ext, 0]) cube([ext, 90, ext]);
   }
   color(c_sheet) translate([0, -sheet_t, -60]) cube([x1, sheet_t, 130]);
   desk_clamp_part(clamp_xs[0]);
}

module throttle_view() {
   intersection() {
      union() {
         desk_part();
         frame_part();
         sheet_part();
         throttle_part();
         flaps_part();
      }
      translate([throttle_x0 - 40, -100, throttle_z - ext - 10]) cube([flaps_face[2] - throttle_x0 + 80, 400, -throttle_z + ext + 40]);
   }
}

// The interactive 3D view's parts (viewer/), the complete cockpit as in
// complete_view(), a part per component: exploded, the panel's components
// come out towards the pilot (the instruments too, which go in from
// behind, so that they stay in sight), the compass up off the top bar,
// the pedestal and the parking brake down off the bottom bar (the fuel
// selector further, and out towards the pilot), the force
// feedback base up off its bars; each names its file, for the viewer's
// links to its page and its own 3D view
//desk_part(); // Make part desk 0,0,0
//frame_part(); // Make part frame 0,0,0
//clamps_part(); // Make part clamps 0,0,0
//sheet_part(); // Make part sheets 0,0,0
//compass_at(); // Make part compass 0,0,200 compass/compass
//wheel_at(); // Make part yoke 0,-350,0 yoke/yoke
//lock_at(); // Make part control_lock 0,-150,0 yoke/lock
//ffb_at(); // Make part force_feedback_base 0,0,300 yoke/ffb
//psu_at(); // Make part power_supply 0,0,150 yoke/psu
//stack_unit_at(0); // Make part audio_panel 0,-250,0 radio/kma26
//stack_unit_at(1); // Make part nav_com_1 0,-250,0 radio/kx155
//stack_unit_at(2); // Make part nav_com_2 0,-250,0 radio/kx155
//stack_unit_at(3); // Make part transponder 0,-250,0 radio/kt76c
//instrument_at("ASI"); // Make part airspeed_indicator 0,-200,0 instruments/asi
//instrument_at("AI"); // Make part attitude_indicator 0,-200,0 instruments/ai
//instrument_at("ALT"); // Make part altimeter 0,-200,0 instruments/alt
//instrument_at("TC"); // Make part turn_coordinator 0,-200,0 instruments/tc
//instrument_at("HI"); // Make part heading_indicator 0,-200,0 instruments/hi
//instrument_at("VSI"); // Make part vertical_speed_indicator 0,-200,0 instruments/vsi
//instrument_at("NAV 1"); // Make part nav_1 0,-200,0 instruments/cdi
//instrument_at("NAV 2"); // Make part nav_2 0,-200,0 instruments/cdi
//instrument_at("RPM"); // Make part tachometer 0,-200,0 instruments/rpm
//ignition_at(); // Make part ignition 0,-250,0 ignition/ignition
//primer_at(); // Make part primer 0,-250,0 switchpanel/primer
//switches_at(); // Make part switch_panel 0,-250,0 switchpanel/switches
//throttle_at(); // Make part throttle 0,-250,0 throttle/throttle_box
//flaps_at(); // Make part flaps 0,-250,0 flaps/flaps
//pedestal_at(); // Make part pedestal 0,0,-200 pedestal/pedestal
//fuelselector_at(); // Make part fuel_selector 0,-100,-260 fuelselector/fuelselector
//parkbrake_at(); // Make part parking_brake 0,0,-200 parkbrake/parkbrake
//pedals_at(); // Make part rudder_pedals 0,-300,0 pedals/pedals

//complete_view(); // Make view main 62,0,-35
//complete_view(); // Make view front 90,0,0
//complete_view(); // Make view back 55,0,150
//complete_view(desk = false); // Make view behind 95,0,145
//cockpit_view(); // Make view blocks 62,0,-35
//frame_part(); // Make view frame 55,0,-35
//sheet_view(); // Make view sheet 90,0,0
//throttle_view(); // Make view throttle 55,0,150
//yoke_view(); // Make view yoke 90,0,90
//under_view(); // Make view under 80,0,-20
//legs_view(); // Make view legs 90,0,-90
//clamp_view(); // Make view clamp 75,0,-50
