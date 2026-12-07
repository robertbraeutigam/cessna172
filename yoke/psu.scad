// Power supply: the force feedback base's 24 V PSU in a printed box
//
// The VPforce controller (ffb.scad) runs on a 24 V supply of its own
// (VPforce: 15 A for two axes). This is a closed printed box for a cheap
// open frame 24 V 360 W supply (the S-360-24 type, with a fan in its top
// cover; a Mean Well LRS-350-24 is the same idea, 30 mm high: change psu_*),
// which has its mains on bare screw terminals:
// - Mains in through a fused IEC C14 inlet with a lit rocker switch
//   (inlet_*, the 28 x 47 mm cut-out type, two M3 screws through its
//   flange), in the box's end wall beside the PSU's terminals, in a bay of
//   its own (bay_w). The plug's push and pull go into a backing block
//   (block_d) behind the wall: the cut-out and the M3 nuts are in it, and
//   it is one piece with the floor, the end wall and the side wall over
//   the box's whole height, the lid screwed onto its top.
// - The PSU lies on four pads (pad_h, air under it) at its bottom's
//   threaded holes (psu_holes, MEASURE), M4 from below, the heads sunk in
//   the floor. Its L and N terminals face the bay.
// - Cooling: the fan in the PSU's top draws air in through a grille in the
//   lid over it (top_gap between them); the air leaves through the PSU's
//   perforated sides and the slots in the walls (vents_*) beside them. No
//   openings over the terminals or the mains bay, the slots too narrow for
//   a finger (vent_w).
// - Three DC outputs (dc_n, the PSU's three -V, +V pairs; dc_d, MEASURE,
//   ffb.scad's psu_d, keep them the same): each cable out of a hole of its
//   own in the end wall on the PSU's side, away from the mains, held by a
//   printed clamp of its own (dc_clamp) on a saddle in the floor (strain
//   relief). The first feeds the force feedback base; an output not used
//   is closed by a printed blank (dc_blank) in its hole and clamp.
// - The lid: screwed (M3) into the four corner posts, a lip inside the
//   walls.
// - On the frame (frame/frame.inc.scad, psu_*): it sits on two 2020 bars
//   of the desk part, its long walls over them (the right end crossbar
//   and a bar of its own, the PSU bar), in the desk part's right bay
//   under the radio stack, its fan end towards the pilot, its inlet's end
//   flush with the frame's back over the rear rail: the inlet, the cord's
//   plug and the DC cable are all over and behind the rail, nothing in
//   front of the inlet. The floor runs on as a flange (flange) along both
//   long sides, lying on the bars' tops, a row of M5 holes in each
//   (hole_xs, to mount it elsewhere too), two of them bolted into T-nuts
//   in each bar's top slot (bolt_xs): the bars carry the box, also when
//   the frame is lifted off the desk.
//
// Coordinates: x along the PSU (0 the box's end at the PSU's fan end, the
// inlet's end wall at box.x), y across (0 the side away from the bay), z
// up from the box's bottom.
//
// Parts to buy (psu.md has the links): a 24 V 360 W (15 A) open frame
// PSU; an IEC C14 inlet with fuse holder and switch, a T4 A 5 x 20 mm
// slow-blow fuse; 4x M4 x 6 (the PSU), 2x M3 x 12 + nut (the inlet),
// 4x M3 x 10 (the lid), 6x M3 x 16 (the DC clamps); 6.3 mm insulated
// receptacles, 0.75 mm2 wire (brown, blue, green-yellow), ring or fork
// terminals; the DC cable, 2 x 1.5 mm2; 4x M5 x 12, washer and T-nut
// (the flanges onto the bars).

$fn = 48;

bed = [255, 255];

// --- The PSU (open frame, 24 V 360 W, S-360-24 type), MEASURE ---
psu = [215, 115, 50];                      // length (x), width (y), height
psu_holes = [[32.5, 32.5], [32.5, 82.5], [182.5, 32.5], [182.5, 82.5]];  // threaded holes in its bottom, from its corner at the fan end, away from L N
psu_fan = [45, 57.5];                      // the fan's middle on its top, from the same corner
psu_fan_d = 60;
psu_terms = ["L", "N", "FG", "-V", "-V", "-V", "+V", "+V", "+V"];  // terminals along its end, from the bay's side
term_pitch = 9.5;
term_block = [12, 16];                     // terminal block: depth (x, in the PSU's length), height
psu_screw_in = 4;                          // how deep a screw may go into the PSU (check its data sheet)

// --- The IEC inlet (C14, fuse, switch; the drawing's sizes), MEASURE ---
inlet_cut = [27.4, 47.3];                  // panel cut-out: width (y), height (z)
inlet_flange = [49.2, 54.4, 28.2, 3];      // width over the ears, height, width at its top and bottom, thickness
inlet_hole_dy = 40;                        // its two screw holes, either side of the middle
inlet_depth = 40;                          // behind the panel, the tabs included
inlet_wire_room = 12;                      // behind the tabs: the receptacles and the wires' bend
inlet_clear = 2;                           // round its body in the block (its latches)

// --- The DC cable, MEASURE ---
dc_d = 6.5;                                // 2 x 1.5 mm2 (ffb.scad's psu_d)

// --- Screws ---
m3 = 3.3; m3_pilot = 2.8; m3_head = [5.5, 3];
m3_nut = [5.8, 2.6];                       // the nut's pocket: across the flats, depth
m4 = 4.2; m4_head = [7.5, 4];              // the PSU's screws: clearance, head pocket

// --- The box ---
t = 3;                                     // walls
floor_t = 3;
lid_t = 3;
gap = [4, 8];                              // the PSU to the walls: its fan end (x), its long side (y)
term_room = 26;                            // its terminals to the end wall: the wires, the DC clamp
bay_w = 48;                                // the mains bay beside the PSU: the inlet
pad = [12, 3];                             // pads under the PSU: size, height
top_gap = 10;                              // the PSU's top (the fan) to the lid
post = 7;                                  // the lid's corner posts
lip = [2, 4, 0.3];                         // the lid's lip: width, height, play
block_d = 10;                              // the inlet's backing block behind the end wall
// the frame: the floor's flanges on the two bars under the long walls
ext = 20;                                  // the frame's 2020 (frame.inc.scad's ext)
m5 = 5.3; m5_washer = 10;
flange = [17, 5];                          // the floor's flanges on the bars: width (past the wall), thickness
gusset = [20, 3, 20];                      // a rib from the block's back to the floor, at its PSU side: length, thickness, height
nut_face = 5;                              // solid in front of the inlet's nuts (wall and block)
vent_w = 2.5;                              // the wall slots: width (no finger, no probe), pitch
vent_pitch = 6;
grille = [psu_fan_d - 2, 2.5, 5];          // the lid's grille over the fan: diameter, slot width, pitch

in_l = gap.x + psu.x + term_room;
in_w = gap.y + psu.y + bay_w;
wall_h = floor_t + pad.y + psu.z + top_gap;  // the base's height
box = [in_l + 2 * t, in_w + 2 * t, wall_h + lid_t];
psu_o = [t + gap.x, t + gap.y, floor_t + pad.y];   // the PSU's corner (fan end, away from the bay, bottom)
bay_y = psu_o.y + psu.y;                   // the bay's side towards the PSU
x_in = box.x - t;                          // the end wall's inner face
bars = [-flange.x, box.y + flange.x - ext];  // the bars under the flanges and walls (y of their sides towards y = 0)
hole_pitch = 20;                           // the flanges' M5 holes: a row along each, this far apart
hole_xs = [for (x = [10 : hole_pitch : box.x - 10]) x];
bolt_xs = [30, 210];                       // the holes bolted on the frame (in front of the rear rail; frame.inc.scad's psu_bolt_ys)
bolt_ys = [bars[0] + ext / 2, bars[1] + ext / 2];   // over the bars' top slots

// the inlet: its middle on the end wall (y, z)
inlet_y = (bay_y + box.y - t) / 2;
inlet_z = (floor_t + wall_h) / 2 + 1;
cut_c = [inlet_cut.x + 2 * inlet_clear, inlet_cut.y + 2 * inlet_clear];   // the block's opening
block_x = x_in - block_d;
inlet_low = inlet_z - 22;                  // the inlet's lowest part outside (its switch, inlet_part)
inlet_back = x_in - inlet_depth;           // its tabs' ends

// the DC cable: through the end wall low on the PSU's side; the saddle
// under it, the clamp over it (grooves r - 1 deep, clamp_gap open with
// the cable loose, the screws close it)
dc_n = 3;                                  // DC outputs (the PSU has three -V, +V pairs), each its own hole and clamp
dc_pitch = 30;
dc_ys = [for (i = [0 : dc_n - 1]) psu_o.y + 17 + i * dc_pitch];   // the first for the force feedback base
dc_z = floor_t + 10;                       // its axis
clamp_l = 12;                              // along the cable
clamp_x = x_in - 4 - clamp_l;
clamp_dy = dc_d / 2 + 4;                   // its screws either side of the cable
clamp_w = 2 * clamp_dy + 8;
clamp_gap = 2;
clamp_top = 5;                             // over the groove

// the wall slots: z, and their ranges along each wall
vent_z = [psu_o.z + 8, psu_o.z + psu.z - 8];
vents_side0 = [psu_o.x + 10, psu_o.x + psu.x - 20];          // the y = 0 wall
vents_side1 = [psu_o.x + 10, inlet_back - inlet_wire_room - 15];   // the bay's side, clear of the mains
vents_end = [psu_o.y + 10, psu_o.y + psu.y - 10];            // the fan end

// the PSU's terminals (x, y, z of a screw), the first at the bay's side
function term_at(i) = [psu_o.x + psu.x - term_block.x / 2, psu_o.y + psu.y - 9 - i * term_pitch, psu_o.z + psu.z - 3];
function hole_at(h) = [psu_o.x + h.x, psu_o.y + h.y];
fan_c = [psu_o.x + psu_fan.x, psu_o.y + psu_fan.y];
posts = [[t, t], [box.x - t - post, t], [t, box.y - t - post], [box.x - t - post, box.y - t - post]];
function post_c(p) = p + [post, post] / 2;

echo(str("PSU box: ", box.x, " x ", box.y, " x ", box.z, " mm, base ", wall_h, " high"));

// --- Checks ---
assert(box.x <= bed.x && box.y + 2 * flange.x <= bed.y, "Box too big for the bed");
// the frame: the bars under the walls, the bolts' washers clear of them
assert(bars[0] + ext >= t && bars[1] <= box.y - t, "Bars not under the long walls");
for (x = bolt_xs) assert(len([for (h = hole_xs) if (h == x) h]) == 1, "A frame bolt not on a flange hole");
for (y = bolt_ys) assert(y - m5_washer / 2 >= -flange.x && y + m5_washer / 2 <= box.y + flange.x
                         && (y + m5_washer / 2 <= -0.5 || y - m5_washer / 2 >= box.y + 0.5), "Flange bolts' washers off the flange or on the wall");
assert(hole_xs[0] - m5_washer / 2 >= 0 && hole_xs[len(hole_xs) - 1] + m5_washer / 2 <= box.x, "Flange holes off the flange");
assert(inlet_low >= 5, "Inlet's switch too near the box's bottom");
assert(psu_o.y >= t + post + 1 || psu_o.x >= t + post + 1, "PSU runs into the fan end's corner posts");
assert(psu_o.x + psu.x <= box.x - t - post - 1 || psu_o.y >= t + post + 1, "PSU runs into the end wall's corner post");
for (h = psu_holes) assert(h.x - pad.x / 2 >= 0 && h.x + pad.x / 2 <= psu.x && h.y - pad.x / 2 >= 0 && h.y + pad.x / 2 <= psu.y, "PSU's pad off its bottom");
assert(floor_t + pad.y - m4_head.y >= 2 && floor_t + pad.y - m4_head.y + psu_screw_in <= 6.5, "PSU screws: no M4 x 6 (seat, depth into the PSU)");
assert(top_gap >= 8, "Too little air over the fan");
assert(fan_c.x + grille.x / 2 <= psu_o.x + psu.x - term_block.x - 5, "Grille over the terminals");
// the inlet
assert(inlet_y + inlet_flange.x / 2 <= box.y - 1 && inlet_y - inlet_flange.x / 2 >= dc_ys[dc_n - 1] + dc_d / 2 + 8, "Inlet's flange off the end wall or over a DC cable");
assert(inlet_z - cut_c.y / 2 >= floor_t + 3, "Inlet's opening too low in the block");
assert(inlet_z + inlet_flange.y / 2 <= wall_h - 1, "Inlet's flange over the base's top");
assert(inlet_y - cut_c.x / 2 - bay_y >= 6 && box.y - t - inlet_y - cut_c.x / 2 >= 6, "Backing block too thin beside the inlet");
for (s = [-1, 1]) {
   ny = inlet_y + s * inlet_hole_dy / 2;
   nr = m3_nut.x / cos(30) / 2;
   assert(ny - nr >= max(bay_y, inlet_y - inlet_hole_dy) && ny + nr <= box.y - t && abs(ny - inlet_y) - nr >= cut_c.x / 2 + 0.5, "Inlet's nut pocket off the block");
}
assert(t + block_d - nut_face >= m3_nut.y + 1, "Block too thin for the inlet's nuts");
assert(inlet_back - inlet_wire_room >= psu_o.x + psu.x - term_block.x - 20, "Inlet's wires far from the terminals");
assert(inlet_y - cut_c.x / 2 >= bay_y + 3, "Inlet's body beside the PSU, not in the bay");
assert(inlet_y - inlet_cut.x / 2 >= bay_y + gusset.y + 3, "Gusset under the inlet's body");
// the DC cable and its clamp
assert(clamp_x >= psu_o.x + psu.x + 4, "DC clamp runs into the PSU");
assert(dc_ys[0] - clamp_w / 2 >= t + post + 1 && dc_ys[dc_n - 1] + clamp_w / 2 <= inlet_y - inlet_flange.x / 2, "DC clamps into the corner post or under the inlet");
assert(dc_pitch >= clamp_w + 3, "DC clamps run into each other");
assert(dc_n <= 3 && dc_ys[dc_n - 1] <= term_at(3).y + 5, "DC cables: more than the PSU's pairs, or far from the DC terminals");
// slots and posts
assert(vents_side0[1] <= box.x - t - post - 3 && vents_end[0] >= t + post + 3 && vents_end[1] <= box.y - t - post - 3, "Vent slots into a corner post");
assert(vents_side1[1] > vents_side1[0] + 30, "No room for slots on the bay's side");
assert(vent_z[0] >= floor_t + 3 && vent_z[1] <= wall_h - lip.y - 3, "Vent slots too high or too low");

// --- Colours (views) ---
c_print = "#e07b39";
c_print2 = "#4f7cac";
c_steel = "#b9c0c8";
c_black = "#222";
c_switch = "#d33";
c_brown = "#7a4a26";
c_blue = "#2f5fb3";
c_pe = "#3a9a3a";
c_dc = "#333";
c_alu = "#c3c9d0";

// ===== The base =====

module base() {
   difference() {
      union() {
         difference() {
            cube([box.x, box.y, wall_h]);
            translate([t, t, floor_t]) cube([in_l, in_w, wall_h]);
         }
         // corner posts for the lid's screws
         for (p = posts) translate([p.x, p.y, 0]) cube([post, post, wall_h]);
         // the flanges on the bars
         translate([0, -flange.x, 0]) cube([box.x, box.y + 2 * flange.x, flange.y]);
         // the PSU's pads
         for (h = psu_holes) translate([hole_at(h).x - pad.x / 2, hole_at(h).y - pad.x / 2, 0]) cube([pad.x, pad.x, floor_t + pad.y]);
         // the inlet's backing block: floor to top, end wall to side wall
         translate([block_x, bay_y, 0]) cube([x_in - block_x + 0.01, box.y - t - bay_y + 0.01, wall_h]);
         // its gusset to the floor, under the mains wires
         translate([block_x + 0.01, bay_y, 0]) rotate([90, 0, 0]) translate([0, 0, -gusset.y])
            linear_extrude(gusset.y) polygon([[0, 0], [-gusset.x, 0], [-gusset.x, floor_t], [0, floor_t + gusset.z]]);
         // the DC cable's saddle
         for (y = dc_ys) translate([clamp_x, y - clamp_w / 2, 0]) cube([clamp_l, clamp_w, dc_z - 1]);
      }
      // the flanges' bolts
      for (x = hole_xs, y = bolt_ys) translate([x, y, -1]) cylinder(d = m5, h = flange.y + 2);
      // lid screws
      for (p = posts) translate([post_c(p).x, post_c(p).y, wall_h - 14]) cylinder(d = m3_pilot, h = 15);
      // the PSU's screws, their heads sunk in the floor
      for (h = psu_holes) translate(hole_at(h)) {
         translate([0, 0, -1]) cylinder(d = m4, h = 20);
         translate([0, 0, -1]) cylinder(d = m4_head.x, h = m4_head.y + 1);
      }
      // the inlet: cut-out through the wall, the block's opening behind it
      translate([x_in - 1, inlet_y - inlet_cut.x / 2 - 0.15, inlet_z - inlet_cut.y / 2 - 0.15]) cube([t + 2, inlet_cut.x + 0.3, inlet_cut.y + 0.3]);
      translate([block_x - 1, inlet_y - cut_c.x / 2, inlet_z - cut_c.y / 2]) cube([block_d + 1.01, cut_c.x, cut_c.y]);
      // its screws and the nuts' pockets, open to the inside
      for (s = [-1, 1]) translate([0, inlet_y + s * inlet_hole_dy / 2, inlet_z]) rotate([0, 90, 0]) {
         translate([0, 0, block_x - 1]) cylinder(d = m3, h = box.x);
         translate([0, 0, block_x - 1]) rotate([0, 0, 30]) cylinder(d = m3_nut.x / cos(30), h = box.x - nut_face - block_x + 1, $fn = 6);
      }
      // the DC cable: through the end wall (edges rounded), its grooves
      for (dc_y = dc_ys) {
         translate([x_in - 1, dc_y, dc_z]) rotate([0, 90, 0]) cylinder(d = dc_d + 1, h = t + 2);
         for (s = [0, 1]) translate([x_in - 0.6 + s * (t + 0.2), dc_y, dc_z]) rotate([0, 90, 0]) cylinder(d1 = dc_d + 1 + (1 - s) * 2.4, d2 = dc_d + 1 + s * 2.4, h = 1.2);
         translate([clamp_x - 1, dc_y, dc_z]) rotate([0, 90, 0]) cylinder(d = dc_d, h = clamp_l + 2);
         for (s = [-1, 1]) translate([clamp_x + clamp_l / 2, dc_y + s * clamp_dy, floor_t]) cylinder(d = m3_pilot, h = 20);
      }
      // vent slots
      for (x = [vents_side0[0] : vent_pitch : vents_side0[1]]) translate([x - vent_w / 2, -1, vent_z[0]]) cube([vent_w, t + 2, vent_z[1] - vent_z[0]]);
      for (x = [vents_side1[0] : vent_pitch : vents_side1[1]]) translate([x - vent_w / 2, box.y - t - 1, vent_z[0]]) cube([vent_w, t + 2, vent_z[1] - vent_z[0]]);
      for (y = [vents_end[0] : vent_pitch : vents_end[1]]) translate([-1, y - vent_w / 2, vent_z[0]]) cube([t + 2, vent_w, vent_z[1] - vent_z[0]]);
   }
}

// ===== The lid (drawn in place) =====

module lid() {
   translate([0, 0, wall_h]) difference() {
      union() {
         cube([box.x, box.y, lid_t]);
         // the lip inside the walls, off the posts and the inlet's block
         translate([0, 0, -lip.y]) difference() {
            translate([t + lip.z, t + lip.z, 0]) cube([in_l - 2 * lip.z, in_w - 2 * lip.z, lip.y + 0.01]);
            translate([t + lip.z + lip.x, t + lip.z + lip.x, -1]) cube([in_l - 2 * (lip.z + lip.x), in_w - 2 * (lip.z + lip.x), lip.y + 2]);
            for (p = posts) translate([p.x - 0.5, p.y - 0.5, -1]) cube([post + 1, post + 1, lip.y + 2]);
            translate([block_x - 0.5, bay_y - 0.5, -1]) cube([box.x, box.y, lip.y + 2]);
         }
      }
      for (p = posts) translate([post_c(p).x, post_c(p).y, -lip.y - 1]) cylinder(d = m3, h = lid_t + lip.y + 2);
      // the grille over the fan
      translate([fan_c.x, fan_c.y, -1]) linear_extrude(lid_t + 2) intersection() {
         circle(d = grille.x);
         for (x = [-grille.x / 2 : grille.z : grille.x / 2]) translate([x - grille.y / 2, -grille.x / 2]) square([grille.y, grille.x]);
      }
   }
}

// ===== The DC cable's clamp (drawn in place) =====

module dc_clamp(dc_y = dc_ys[0]) {
   z0 = dc_z + clamp_gap / 2;
   difference() {
      translate([clamp_x, dc_y - clamp_w / 2, z0]) cube([clamp_l, clamp_w, dc_d / 2 - 1 + clamp_top]);
      translate([clamp_x - 1, dc_y, dc_z]) rotate([0, 90, 0]) cylinder(d = dc_d, h = clamp_l + 2);
      for (s = [-1, 1]) translate([clamp_x + clamp_l / 2, dc_y + s * clamp_dy, z0 - 1]) cylinder(d = m3, h = 20);
   }
}

// A blank for an output not used: a stub like the cable's end in the
// clamp and the wall's hole, a head outside (drawn in place, at dc_y)
blank_head = [dc_d + 1 + 2 * 2.4 + 2, 1.5];
module dc_blank(dc_y = dc_ys[0]) {
   translate([clamp_x, dc_y, dc_z]) rotate([0, 90, 0]) {
      cylinder(d = dc_d, h = x_in + t - clamp_x);
      translate([0, 0, x_in + t - clamp_x]) cylinder(d = blank_head.x, h = blank_head.y);
   }
}

// ===== Bought parts (views) =====

module wire(pts, d = 2.2) {
   for (i = [0 : len(pts) - 2]) hull() { translate(pts[i]) sphere(d = d, $fn = 10); translate(pts[i + 1]) sphere(d = d, $fn = 10); }
}

module psu_part() {
   translate(psu_o) {
      color(c_steel) difference() {
         cube([psu.x - term_block.x, psu.y, psu.z]);
         // the perforated sides
         for (x = [20 : 8 : psu.x - term_block.x - 20], y = [-1, psu.y - 0.5]) translate([x, y, 10]) cube([4, 1.5, psu.z - 20]);
      }
      // the fan
      translate([psu_fan.x, psu_fan.y, psu.z - 0.5]) {
         color(c_black) difference() { cylinder(d = psu_fan_d, h = 1); translate([0, 0, -1]) cylinder(d = psu_fan_d - 4, h = 3); }
         color(c_black) cylinder(d = 20, h = 1);
      }
      // the terminal block, its screws
      translate([psu.x - term_block.x, 0, 0]) {
         color(c_steel) cube([term_block.x, psu.y, psu.z - term_block.y]);
         color(c_black) translate([0, 0, psu.z - term_block.y]) cube([term_block.x, psu.y, term_block.y - 2]);
      }
      for (i = [0 : len(psu_terms) - 1]) translate(term_at(i) - psu_o) color(c_steel) cylinder(d = 5, h = 1.5);
   }
}

module inlet_part() {
   translate([box.x, inlet_y, inlet_z]) {
      // flange: six sided, the ears either side
      color(c_black) rotate([0, 90, 0]) linear_extrude(inlet_flange[3]) rotate([0, 0, 90]) difference() {
         polygon([[-inlet_flange[2] / 2, -inlet_flange.y / 2], [inlet_flange[2] / 2, -inlet_flange.y / 2], [inlet_flange.x / 2, -6],
                  [inlet_flange.x / 2, 6], [inlet_flange[2] / 2, inlet_flange.y / 2], [-inlet_flange[2] / 2, inlet_flange.y / 2],
                  [-inlet_flange.x / 2, 6], [-inlet_flange.x / 2, -6]]);
         for (s = [-1, 1]) translate([s * inlet_hole_dy / 2, 0]) circle(d = m3);
         translate([-12, 4]) square([24, 18]);
      }
      // the socket's opening (C14), the switch
      color(c_black) translate([-12, -12, 4]) cube([12.5, 24, 18]);
      color(c_switch) translate([inlet_flange[3], -9, -22]) cube([3, 18, 13]);
      // the body behind the panel
      color(c_black) translate([-inlet_depth + 8, -inlet_cut.x / 2, -inlet_cut.y / 2]) cube([inlet_depth - 8, inlet_cut.x, inlet_cut.y]);
      color(c_steel) for (y = [-7, 7], z = [-12, 12]) translate([-inlet_depth, y - 3.2, z - 0.4]) cube([8, 6.3, 0.8]);
   }
}

// the mains wires: inlet L, N, PE to the PSU's L, N, FG
module mains_wires_part() {
   tabs = [[inlet_back, inlet_y - 7, inlet_z + 12], [inlet_back, inlet_y + 7, inlet_z + 12], [inlet_back, inlet_y, inlet_z - 12]];
   cols = [c_brown, c_blue, c_pe];
   for (i = [0 : 2]) color(cols[i]) wire([tabs[i], tabs[i] - [8, 0, 0], [term_at(i).x + 10, bay_y + 4, term_at(i).z + 6],
      [term_at(i).x + 8, term_at(i).y, term_at(i).z + 4], term_at(i) + [0, 0, 1]]);
}

// the DC cables: out through their clamps and the end wall, each one's
// wires to a -V, +V pair (the first output, the force feedback base's,
// drawn; the others may stay blank, dc_blank)
module dc_cable_part(n = dc_n) {
   strip = clamp_x - 6;
   for (i = [0 : n - 1]) let(y = dc_ys[i]) {
      color(c_dc) wire([[strip, y, dc_z], [box.x + 60, y, dc_z]], dc_d);
      color(c_dc) wire([[strip, y - 1.5, dc_z], [strip - 6, y - 1.5, dc_z + 10], term_at(3 + i) + [8, 0, 4], term_at(3 + i) + [0, 0, 1]], 2.6);
      color("#c22") wire([[strip, y + 1.5, dc_z], [strip - 6, y + 1.5, dc_z + 14], term_at(6 + i) + [8, 0, 4], term_at(6 + i) + [0, 0, 1]], 2.6);
   }
}

// ===== Views =====

module base_part() { color(c_print) base(); }
// the flanges' bolts and washers (view only)
module bolts_part() {
   color(c_steel) for (x = bolt_xs, y = bolt_ys) translate([x, y, flange.y]) {
      cylinder(d = m5_washer, h = 1);
      translate([0, 0, 1]) cylinder(d = 9.5, h = 2.75);
   }
}
// pieces of the frame's two bars under it and of its rear rail (view only)
module bars_part() {
   color(c_alu) {
      for (y = bars) translate([-30, y, -ext]) cube([box.x - ext + 30, ext, ext]);
      translate([box.x - ext, bars[0] - 30, -ext]) cube([ext, bars[1] - bars[0] + ext + 60, ext]);
   }
}
module lid_part() { color(c_print2) lid(); }
module clamp_part() { color(c_print2) for (y = dc_ys) dc_clamp(y); }

module assembled_view(lid = true) {
   base_part();
   psu_part();
   inlet_part();
   mains_wires_part();
   dc_cable_part();
   clamp_part();
   if (lid) lid_part();
}

// The frame's cockpit view (frame/frame.scad) takes the box from here, in
// these coordinates (the frame turns it, its fan end to the pilot, the
// flanges on the bars), with its bolts
module cockpit_psu() {
   assembled_view();
   bolts_part();
}

// on the frame: pieces of the bars and the rear rail
module mounted_view() {
   assembled_view();
   bolts_part();
   bars_part();
}

// the inlet's backing block from inside, the PSU out
module inlet_view() {
   base_part();
   inlet_part();
   mains_wires_part();
}

module exploded_view(e = 50) {
   base_part();
   translate([0, 0, e]) psu_part();
   translate([e, 0, 0]) inlet_part();
   translate([0, 0, e]) mains_wires_part();
   translate([0, 0, e / 2]) clamp_part();
   translate([e / 2, 0, e / 2]) dc_cable_part();
   translate([0, 0, 2.5 * e]) lid_part();
}

// --- Printed parts, on the bed ---
base(); // Make module base petg
translate([0, 0, box.z]) mirror([0, 0, 1]) lid(); // Make module lid petg
translate([0, 0, dc_z + clamp_gap / 2 + dc_d / 2 - 1 + clamp_top]) mirror([0, 0, 1]) dc_clamp(); // Make module dc_clamp petg
translate([0, 0, x_in + t + blank_head.y]) rotate([0, 90, 0]) translate([0, -dc_ys[0], -dc_z]) dc_blank(); // Make module dc_blank petg

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view()
//base_part(); // Make part base 0,0,0
//psu_part(); // Make part psu 0,0,60
//inlet_part(); // Make part iec_inlet 60,0,0
//mains_wires_part(); // Make part mains_wires 0,0,60
//clamp_part(); // Make part dc_clamps 0,0,30
//dc_cable_part(); // Make part dc_cables 30,0,30
//lid_part(); // Make part lid 0,0,130
//bolts_part(); // Make part bolts 0,0,30
//bars_part(); // Make part bars 0,0,-60

//assembled_view(); // Make view main 62,0,125
//assembled_view(false); // Make view open 40,0,140
//assembled_view(false); // Make view top 0,0,0
//assembled_view(); // Make view fan_end 70,0,300
//inlet_view(); // Make view inlet 50,0,250
//mounted_view(); // Make view mounted 55,0,30
//exploded_view(); // Make view exploded 60,0,125
