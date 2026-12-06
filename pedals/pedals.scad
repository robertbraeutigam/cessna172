// Rudder pedals: toe brakes on master cylinders, linked by a rocker
//
// The 172's pilot rudder pedals on the floor under the desk: two pedal
// arms standing up from a lateral axle near the floor, leaning forward,
// each with a toe brake pad hinged at its bottom on the arm's top and a
// brake master cylinder in front of the arm, like the airplane's. Pushing
// a pedal forward pulls the other one back; pressing a pad's top brakes
// that wheel only.
//
// Mechanism:
// - Axle: an 8 mm steel rod in three printed blocks on a 2040 bar (flat)
//   of the base. Each arm turns on it on two 608 bearings in its hub,
//   printed spacers on the axle keep the hubs in place.
// - Coupling: an M5 rod end on a bolt through each arm (rod_h up the arm,
//   inboard), an M5 threaded rod forward to a second rod end on the
//   rocker, a 2020 bar turning on a vertical M8 bolt (two 608 in its hub)
//   on a printed post in the middle. Left pedal forward = the rocker's
//   left end forward = its right end back = the right pedal back. The
//   threaded rods set the pedals level (both rod ends' lock nuts).
// - Stops: a lug on each hub, forward and down, comes down onto the 2040
//   (a rubber bumper on its tip) at full travel forward; full travel back
//   is the other pedal at its stop. The pilot's push goes lug, bar: not
//   through the rods and the rocker.
// - Centring (the rudder's feel): two extension springs pull the rocker's
//   ends forward, from M5 eye bolts in its front slot (spring_r from the
//   middle) to eye bolts through two posts on the base's front bar. The
//   eye bolts' nuts set the preload (no slack in the middle); sliding the
//   rocker's eye bolts out along the slot makes it stiffer (the force
//   grows with spring_r squared). The echo gives the pedal force.
// - Rudder sensor: a gear sector under the rocker's hub turns a 10k
//   rotary pot on the post (gear_ratio up), the rocker's few degrees
//   become most of the pot's turn.
// - Toe brakes: each pad turns on a 4 mm pin at its bottom (the hinge on
//   the arm's top), its outboard lug reaches forward of the hinge to the
//   master cylinder's top eye; pressing the pad's top pulls the eye down
//   and pushes the cylinder's rod in. The cylinder (its bottom eye on a
//   horn of the hub) is a printed tube: a compression spring under a
//   piston (the brake's feel; it also holds the pad back against the
//   cap), and a slide pot in a box on its front whose lever reaches
//   through a slot into a notch in the piston: the brake's position. Fully
//   pressed, the pad lies on the arm (a rubber pad there): the arm takes
//   the stomp, not the cylinder.
// - Board: an Arduino Pro Micro (ATmega32U4) in a box on the right rail,
//   a USB game controller (pedals.ino): rudder, left brake, right brake as
//   three axes, which X-Plane takes as yaw and the toe brakes directly. It
//   is not a MobiFlight board (README.md says why).
// - Base: a ladder of 2020 on the floor (two rails, the heel bar, the
//   2040 pivot bar, the rocker bar, the spring bar), rubber pads under the
//   rails, a 6 mm plywood heel board on the rails behind the axle for the
//   heels.
//
// Coordinates: x to the pilot's right, y forward (away from the pilot), z
// up; 0 on the floor, under the axle, in the middle between the pedals.
// An arm's own frame (arm()): x as above, u up the arm from the axle,
// v across it, forward (pedal_frame turns it into place).
// Angles: a pedal's travel theta, positive forward (its top away from the
// pilot); a pad's psi, positive forward (pressed), 0 lying on the arm.
//
// Prints (PETG): the arms on their sides (left and right are mirror
// images), the pads face up, the cylinders' tubes standing, the rest on
// their flat sides.
//
// Parts to buy (README.md): 2020 and 2040 extrusion, 8 mm rod (axle_len),
// 6x 608 bearings, M8 x 60 bolt and nut, 4x M5 rod ends with M5 threaded
// rod, 2x extension springs (rspring_*), 2x compression springs
// (bspring_*), 2x 30 mm slide pots, a 10k rotary pot, a Pro Micro, M5
// eye bolts, M3/M4/M5 screws and T-nuts.

$fn = 48;

// Preview: the left pedal's travel (the right one follows), the brakes 0..1
view_theta = 0;
view_brake = [0, 0];
explode = 40;

// --- Pilot and pedals, MEASURE (the frame places them: pedals_y) ---
pedal_dx = 150;              // a pedal's middle from the middle (frame: pedals_dx)
alpha0 = 38;                 // the arms' lean forward from vertical, centred (the pads' at rest: alpha0 - brake)
travel = 18;                 // a pedal's travel forward to its stop (degrees)
design_load = 300;           // N: a stomp on a pad's middle at the stop

// --- Base: 2020 and one 2040 flat, M5 T-nuts ---
ext = 20;
feet_h = 4;                  // rubber pads under the rails
base_w = 500;                // outside the rails
y_heel = -260;               // the heel bar's middle
y_rocker = 230;              // the rocker bar's middle, the rocker's axis
y_spring = 360;              // the spring bar's middle
heel_t = 6;                  // plywood heel board
m5_d = 5.3;
m5_head = [9.5, 2.8];        // button head
m5_nut = 8.1;                // across flats (+ play)
bar_top = feet_h + ext;
rail_x = base_w / 2 - ext / 2;                // the rails' middles
bar_len = base_w - 2 * ext;                   // the bars between the rails
rail_y = [y_heel - ext / 2, y_spring + ext / 2];

// --- Axle and bearings ---
axle_d = 8;
axle_hole = 8.2;
bearing = [22, 8, 7];        // 608: OD, bore, width
bearing_seat = 22.1;
block_h = 26;                // the axle over the pivot bar's top
block_t = 16;                // a block's tower, along x
block_d = 24;                // its tower, along y
block_foot = [44, 40, 6];    // its foot on the bar
z_p = bar_top + block_h;     // the axle
spacer_d = 12;               // on the bearings' inner races only
collar = [16, 8];            // 8 mm shaft collar: OD, width (at the axle's ends)

// --- Arm (right pedal; the left is its mirror) ---
arm_w = 34;                  // across x, at pedal_dx
hub_x = [pedal_dx - arm_w / 2, pedal_dx + 27];   // the hub along x, flush with the arm inboard (it prints on that side): bearing, bearing (the outboard end is the cylinder's horn)
hub_r = 18;
arm_t = 26;                  // along v
u_hinge = 125;               // the pad's hinge up the arm
v_hinge = -arm_t / 2 - 5;    // ... behind the arm's pilot face
hinge_d = 4;                 // the pin
hinge_hole = 4.2;
hinge_boss = 7;
u_post = 190;                // the arm on up behind the pad (its brake stop)
rubber = 1.5;                // the brake stop's rubber, the stop lug's bumper 3
rod_h = 80;                  // the rod end's bolt up the arm
stop_r = 27;                 // the stop lug's tip from the axle
stop_bumper = 3;
stop_w = 20;
horn_t = 9;                  // the hub's and the pad's horns (the cylinder's eyes beside them)

// --- Pad: the toe brake ---
pad_w = [90, 100];           // bottom, top (x)
pad_u = [-6, 118];           // along the pad from the hinge
pad_t = 10;
pad_r = 10;                  // corners
rib = [4, 2.5, 10];          // ribs across its face: width, height, pitch
brake = 20;                  // its travel (degrees): rest at -brake, pressed at 0
brake_r = 55;                // its horn's eye forward of the hinge
pad_lug_t = 9;               // inboard hinge lug

// --- Brake cylinder: a printed tube, piston, spring, slide pot ---
cyl_od = 24;
cyl_bore = 16;
cyl_eye = [12, 10];          // the eyes: diameter, width
m4_hole = 4.3;
rod_m6 = 6;                  // M6 threaded rod: piston to top eye
rod_out = 32;                // the rod out of the cap to the top eye, at rest
cap_t = 6;
piston_len = 12;
anchor_u = 12;               // the hub's horn's eye, up the arm
// Compression spring, MEASURE
bspring_od = 14;
bspring_wire = 1.5;
bspring_free = 45;
bspring_solid = 16;
bspring_rest = 38;           // its length at rest (preload: free - rest)
bspring_rate = 3.2;          // N/mm (about: wire 1.5, mean diameter 12.5, 8 coils)
// Slide pot (30 mm travel, e.g. Bourns PTA30 or the like), MEASURE
spot_body = [45, 9, 7];      // length (along the axis), width (x), height (v)
spot_travel = 30;
spot_lever = [1.2, 4];       // the lever's section: across (x), along the axis
spot_lever_cut = 9;          // the lever cut to this over the body

// --- Rocker ---
rocker_len = 300;            // 2020
rocker_r = 128;              // its rod ends from its axis
rocker_bolt = [8, 60];       // M8 hex head: diameter, length
rocker_hub = [70, 40];       // along x, along y
re_w = 8;                    // rod end: the ball's width
re_d = [5, 16];              // its bolt, the eye's diameter
re_up = 5;                   // the ball's middle over the rocker's top (washer, half ball)
// Extension springs, MEASURE
spring_r = 120;              // their eye bolts from the middle (60..140)
rspring_rate = 5;            // N/mm
rspring_od = 14;
rspring_len = 45;            // free, hook to hook
rspring_preload = 22;        // stretch at the middle (more than the stroke)
eye_bolt = [5, 12, 50];      // M5 eye bolt: thread, eye OD, thread length
spring_post_t = 12;          // along y

// --- Gear sector and pot ---
gear_m = 1;
gear_play = 0.15;
sector_z = 165;              // the sector's teeth (a whole gear)
pinion_z = 15;
gear_t = 6;
pot_d = 17;                  // 16 mm rotary pot (10k linear): body, MEASURE
pot_bush = [7, 7];           // its bushing: thread, length
pot_shaft = [6, 15];         // its D shaft over the bushing
pot_turn = 270;
bracket_t = 5;

// --- Pro Micro and its box ---
pm_board = [18, 33, 1.6];    // MEASURE
pm_usb = [8, 3];             // micro USB jack at the -y end, width, height
box_in = [24, 48, 14];
box_wall = 2;
pilot_d = 2.8;               // M3 self tapping

print_allow = 15;            // MPa: printed PETG, bending (as yoke/ffb.scad)
bed = [255, 255];
gitrev_depth = 0.4;

// --- Derived ---
gear_ratio = sector_z / pinion_z;
gear_a = gear_m * (sector_z + pinion_z) / 2;  // pinion axis from the rocker's
pinion_y = y_rocker - gear_a;
alpha_f = alpha0 + travel;
// The rods are along y: the rocker turns phi (its left end forward)
function phi_of(a) = asin(rod_h * (sin(a) - sin(alpha0)) / rocker_r);
// the other pedal's lean, from this one's
function other(a) = asin(2 * sin(alpha0) - sin(a));
alpha_b = other(alpha_f);                     // the other pedal at the stop
phi_max = phi_of(alpha_f);
pot_max = phi_max * gear_ratio;
// pad: its lug (the cylinder's top eye) in the arm frame [v, u] at psi
function lug(psi) = [v_hinge + brake_r * cos(psi), u_hinge - brake_r * sin(psi)];
anchor = [v_hinge + brake_r * cos(brake / 2), anchor_u];
function cyl_len(psi) = norm(lug(psi) - anchor);
cyl_rest = cyl_len(-brake);
cyl_full = cyl_len(0);
stroke = cyl_rest - cyl_full;
cyl_top = cyl_rest - rod_out;                 // the tube's top (the cap's face), from the bottom eye
bore_top = cyl_top - cap_t;
piston0 = bore_top - piston_len;              // the piston's bottom at rest
bore_bottom = piston0 - bspring_rest;
notch_s = piston0 + piston_len / 2;           // the lever at rest
spot_s = notch_s - spot_travel / 2 + 1;       // the pot's middle: the rest 1 mm short of its end
cyl_x = hub_x[1] + 0.5 + cyl_eye[1] / 2;      // the cylinder's axis
pad_horn_x = [hub_x[1] - horn_t, hub_x[1]];
v_post = v_hinge - rubber;                    // the arm's face behind the pad (its stop)
stop_g = asin((z_p - bar_top - stop_bumper) / stop_r) - travel;   // the lug under forward, centred
H = u_hinge + (pad_u[0] + pad_u[1]) / 2;      // the pad's middle up the arm
// rudder: the pedal force at full travel (springs at spring_r)
spring_dy = spring_r * sin(phi_max);
f_rod = 2 * rspring_rate * spring_dy * spring_r * cos(phi_max) / (rocker_r * cos(phi_max));
f_pedal = f_rod * rod_h * cos(alpha_f) / H;
f_brake = bspring_rate * (bspring_free - bspring_rest + stroke) * brake_r / (H - u_hinge);
// the arm at the hub: the stomp's moment over its section (v thick, x wide)
arm_stress = design_load * H / (arm_w * arm_t * arm_t / 6);
axle_len = 2 * (pedal_dx + 27 + 21 + block_t + collar[1] + 3);
rod_len = y_rocker - rod_h * sin(alpha0) - 2 * 14;   // the M5 rod between the rod ends (14: each one's eye to its thread's end)
z_rocker = z_p + rod_h * cos(alpha0) - re_up - ext;  // the rocker's underside
hub_h = 2 * bearing[2] + 2 + 7;               // its hub: two 608, a shoulder between, the M8 nut over them
z_hub = z_rocker - hub_h;                     // its underside
post_top = z_hub - 1;                         // a washer between
z_bracket = z_hub - 3 - bracket_t;            // the pot's bracket's underside
z_spring = z_rocker + ext / 2;                // the springs, at the rocker's front slot
spring_eye_y = y_rocker + ext / 2 + eye_bolt[1] / 2 + 6;
post_y0 = y_spring - ext / 2 - spring_post_t; // the spring posts' back face
spring_len0 = post_y0 - 6 - spring_eye_y;     // hook to hook, centred (eye bolt nut 6)
pm_box_at = [rail_x, 120, bar_top];
rod_m6_len = round(cyl_rest - cyl_eye[0] / 2 - piston0);   // M6: from the piston's nut to the top eye's

echo(pedals_size = [base_w, rail_y[1] - rail_y[0], z_p + (u_hinge + pad_u[1]) * cos(alpha0) - v_hinge * sin(alpha0)],
     pedals_dx = pedal_dx, pedals_y_axle = -rail_y[0], alpha_back = alpha_b - alpha0,
     rocker_phi = phi_max, pot_turn = 2 * pot_max, brake_stroke = stroke,
     rudder_force_N = f_pedal, brake_force_N = f_brake, arm_stress_MPa = arm_stress,
     axle_len = axle_len, rod_len = rod_len, spring_len_middle = spring_len0, cylinder_rod = rod_m6_len);

// --- Checks ---
assert(z_p - hub_r >= bar_top + 4, "Hub runs into the pivot bar");
assert(stop_g >= 15, "Stop lug too far down: it reaches the bar before the stop");
assert(stop_r * cos(stop_g + travel) <= ext - 4, "Stop lug misses the 2040's top");
assert(arm_stress <= print_allow, "Arm too weak at the hub for the design load");
assert(other(alpha_f) > 0, "The other pedal leans back past vertical");
assert(pot_max <= 0.45 * pot_turn, "The rudder turns the pot past its ends");
assert(pot_max >= 0.3 * pot_turn, "The rudder uses too little of the pot");
assert(stroke >= 0.55 * spot_travel && stroke <= spot_travel - 3, "Brake stroke does not suit the slide pot");
assert(bspring_rest - stroke >= bspring_solid + 1, "Brake spring goes solid before the pad is down");
assert(bspring_free > bspring_rest + 2, "Brake spring without preload: the pad rattles");
assert(bspring_od <= cyl_bore - 1, "Brake spring does not fit the bore");
assert(bore_bottom >= cyl_eye[0] / 2 + 4, "Cylinder's bore runs into its bottom eye");
assert(rod_out - stroke >= cyl_eye[0] / 2 + 3, "Cylinder's top eye runs into its cap");
assert(spot_s + spot_body[0] / 2 + 2 <= cyl_top, "Slide pot's box past the tube's top (it prints on that end)");
assert(cyl_bore / 2 - 2 >= rod_m6 / 2 + 1.5, "Piston's notch runs into the rod");
assert(spot_lever_cut >= (cyl_od - cyl_bore) / 2 + 2 + 1, "Slide pot lever too short for the piston's notch");
// the pad's horn clears the tube's top at full brake
assert(lug(0)[1] - cyl_eye[0] / 2 - 1 >= anchor[1] + cyl_top, "Pad's horn runs into the cylinder's top");
assert(hub_x[0] - spacer_d / 2 >= block_t / 2 + 2, "Hub runs into the middle block");
assert(pedal_dx + 27 + 21 + block_t <= rail_x - ext / 2 + 2, "Outer blocks off the pivot bar");
assert(cyl_x + cyl_od / 2 + 2 <= pedal_dx + 27 + 21, "Cylinder runs into the outer block");
assert(pedal_dx + pad_w[1] / 2 + 10 <= rail_x - ext / 2, "Pad over the rail");
assert(rocker_r <= pedal_dx - arm_w / 2 - re_w / 2 - 1, "Rod end runs into the arm");
assert(spring_r + eye_bolt[1] / 2 + 3 <= rocker_r - re_d[1] / 2 || spring_r >= 60, "Spring eye bolt runs into the rod end");
assert(spring_r <= rocker_len / 2 - 10, "Spring eye bolt off the rocker");
assert(rspring_preload >= spring_dy + 3, "Extension springs go slack: the pedals have play in the middle");
assert(spring_len0 >= rspring_len + rspring_preload - 2 && spring_len0 <= rspring_len + rspring_preload + 15,
       "Extension springs do not reach their preload with the eye bolts' travel");
assert(z_hub - gear_t - 3 - bracket_t - pot_d * 0 >= bar_top + 20, "Pot bracket too low");
assert(pinion_y - pot_d / 2 >= ext / 2 + 20, "Rudder pot runs into the pivot bar");
assert(f_pedal >= 25 && f_pedal <= 90, "Rudder force at full travel out of the usual range (spring_r, rspring_rate)");
assert(f_brake >= 30 && f_brake <= 120, "Brake force out of the usual range (bspring_*)");
assert(box_in.x >= pm_board.x + 2 && box_in.y >= pm_board.y + 6, "Pro Micro does not fit its box");
assert(rail_y[1] - rail_y[0] <= 700, "Base too deep for under the desk");
assert(u_post * cos(alpha0) + hub_r + arm_t <= bed.x && (u_post + 10) * sin(alpha0) + anchor[0] + hub_r + cyl_eye[0] <= bed.y, "Arm does not fit the printer");
// the cylinder's bottom (the hub's horn) clears the pivot bar and the floor at the stop
assert(anchor[1] * sin(alpha_f) + anchor[0] * cos(alpha_f) - cyl_eye[0] / 2 >= ext + 2, "Brake cylinder's bottom eye runs into the pivot bar at the stop");
assert(z_p + anchor[1] * cos(alpha_f) - anchor[0] * sin(alpha_f) - cyl_eye[0] / 2 >= 5, "Brake cylinder runs into the floor at the stop");

// --- Helpers ---

// the pedal turned forward by theta about the axle (neutral: theta = 0)
module pedal_frame(theta = 0) {
   translate([0, 0, z_p]) rotate([-theta, 0, 0]) children();
}

// the arm's frame (x, v, u) in the pedal's
module arm_frame() { rotate([-alpha0, 0, 0]) children(); }

// a point [v, u] of the arm's frame, x along: (x, v, u)
module at(p, x = 0) { translate([x, p[0], p[1]]) children(); }

// the pad's frame, turned forward by psi about the hinge
module pad_frame(psi) { translate([0, v_hinge, u_hinge]) rotate([-psi, 0, 0]) children(); }

// along the cylinder: z from its bottom eye (the anchor) towards the pad's lug at psi
module cyl_frame(psi) {
   d = lug(psi) - anchor;
   translate([cyl_x, anchor[0], anchor[1]]) rotate([-atan2(d[0], d[1]), 0, 0]) children();
}

// a cylinder along x, from x0 to x1, at [v, u]
module xcyl(p, x0, x1, d) { translate([x0, p[0], p[1]]) rotate([0, 90, 0]) cylinder(d = d, h = x1 - x0); }

module m5_cb(h = 30) {   // M5 down from z = 0, its head sunk from above
   translate([0, 0, -h]) cylinder(d = m5_d, h = h + 1, $fn = 20);
   cylinder(d = m5_head[0] + 0.8, h = 40, $fn = 24);
}

// 2D gear (as instruments/instrument.inc.scad's gear_2d)
module gear_2d(z, m = gear_m, play = gear_play) {
   rp = m * z / 2;
   rb = rp * cos(20);
   ra = rp + m;
   rf = rp - 1.25 * m;
   tmax = sqrt(ra * ra / (rb * rb) - 1);
   hb = 90 / z + (tan(20) - 20 * PI / 180) * 180 / PI - play / 2 / rp * 180 / PI;
   flank = [for (i = [0 : 12]) let(t = tmax * i / 12) [rb * sqrt(1 + t * t), hb - (t - atan(t) * PI / 180) * 180 / PI]];
   circle(r = max(rf, rb - 0.01), $fn = 4 * z);
   for (k = [0 : z - 1]) rotate(k * 360 / z)
      polygon(concat([[0, 0]],
                     [for (p = flank) p[0] * [cos(-p[1]), sin(-p[1])]],
                     [for (i = [len(flank) - 1 : -1 : 0]) flank[i][0] * [cos(flank[i][1]), sin(flank[i][1])]]));
}

// --- Parts ---

// The arm (right pedal), in the pedal's frame: hub on the axle, the arm
// up (alpha0 forward) to the hinge and on behind the pad, the horn to the
// cylinder's bottom eye, the stop lug, the rod end's bolt hole
module arm() {
   difference() {
      union() {
         // hub
         translate([hub_x[0], 0, 0]) rotate([0, 90, 0]) cylinder(r = hub_r, h = hub_x[1] - hub_x[0], $fn = 64);
         arm_frame() {
            // the arm: from the hub to the top of the post
            hull() {
               translate([pedal_dx - arm_w / 2, -arm_t / 2, 0]) cube([arm_w, arm_t, 1]);
               translate([pedal_dx - arm_w / 2, v_post, u_hinge + 10]) cube([arm_w, arm_t / 2 - v_post, u_post - u_hinge - 10]);
               translate([pedal_dx - arm_w / 2, -arm_t / 2, u_hinge]) cube([arm_w, arm_t, 1]);
            }
            // the hinge boss
            hull() {
               xcyl([v_hinge, u_hinge], pedal_dx - arm_w / 2, pedal_dx + arm_w / 2, 2 * hinge_boss);
               translate([pedal_dx - arm_w / 2, -arm_t / 2, u_hinge - 20]) cube([arm_w, 1, 20]);
            }
            // the horn to the cylinder's bottom eye (the hub's outboard end)
            hull() {
               xcyl([0, 0], hub_x[1] - horn_t, hub_x[1], 2 * hub_r);
               xcyl(anchor, hub_x[1] - horn_t, hub_x[1], cyl_eye[0]);
            }
            // the rod end's boss
            hull() {
               xcyl([0, rod_h], pedal_dx - arm_w / 2, pedal_dx, 14);
               translate([pedal_dx - arm_w / 2, -arm_t / 2, rod_h - 14]) cube([1, arm_t, 28]);
            }
         }
         // the stop lug: forward and down, stop_g under forward
         hull() {
            translate([pedal_dx - stop_w / 2, 0, 0]) rotate([0, 90, 0]) cylinder(r = hub_r - 2, h = stop_w);
            rotate([-stop_g, 0, 0]) translate([pedal_dx - stop_w / 2, stop_r - stop_bumper - 5, -5]) cube([stop_w, 5, 10]);
         }
      }
      // axle, bearings
      translate([hub_x[0] - 1, 0, 0]) rotate([0, 90, 0]) cylinder(d = axle_d + 2, h = hub_x[1] - hub_x[0] + 2);
      for (x = [hub_x[0] - 1, hub_x[1] - bearing[2]])
         translate([x, 0, 0]) rotate([0, 90, 0]) cylinder(d = bearing_seat, h = bearing[2] + 1, $fn = 64);
      arm_frame() {
         xcyl([v_hinge, u_hinge], pedal_dx - arm_w, pedal_dx + arm_w, hinge_hole);
         xcyl(anchor, hub_x[1] - horn_t - 1, hub_x[1] + 1, m4_hole);
         xcyl([0, rod_h], pedal_dx - arm_w, pedal_dx + arm_w, m5_d);
         // the rod end's bolt: its nut sunk in the outboard side
         xcyl([0, rod_h], pedal_dx + arm_w / 2 - 5, pedal_dx + arm_w, m5_nut / cos(30), $fn = 6);
         // the brake cylinder's pot wires: a groove down the arm's front
         translate([pedal_dx + 6, arm_t / 2 - 3, anchor_u + 10]) cube([5, 4, u_post]);
         // version, on the post's front
         translate([pedal_dx, arm_t / 2 - gitrev_depth, u_post - 25]) rotate([-90, 0, 0]) rotate(90)
            linear_extrude(1) text("{{gitrev}}", size = 4, halign = "center", valign = "center");
      }
   }
}

// The pad's outline (x, u) in its frame, the face's middle at x = pedal_dx
module pad_2d() {
   hull() {
      for (s = [-1, 1]) {
         translate([pedal_dx + s * (pad_w[0] / 2 - pad_r), pad_u[0] + pad_r]) circle(r = pad_r);
         translate([pedal_dx + s * (pad_w[1] / 2 - pad_r), pad_u[1] - pad_r]) circle(r = pad_r);
      }
   }
}

// The pad (right pedal) in its frame: the plate behind the hinge's pilot
// side, ribs across its face, the hinge lugs and the horn to the cylinder
module pad() {
   difference() {
      union() {
         // plate: v from -rubber - pad_t to -rubber (lying on the arm's stop at psi = 0)
         translate([0, -rubber, 0]) rotate([90, 0, 0]) linear_extrude(pad_t) pad_2d();
         // ribs
         intersection() {
            translate([0, -rubber - pad_t + 0.01, 0]) rotate([90, 0, 0]) linear_extrude(rib[1]) offset(-4) pad_2d();
            for (u = [pad_u[0] + 14 : rib[2] : pad_u[1] - 8])
               translate([0, -50, u]) cube([400, 100, rib[0]]);
         }
         // the inboard hinge lug, behind the plate
         hull() {
            xcyl([0, 0], pedal_dx - arm_w / 2 - 1 - pad_lug_t, pedal_dx - arm_w / 2 - 1, 2 * hinge_boss);
            translate([pedal_dx - arm_w / 2 - 1 - pad_lug_t, -rubber - 1, -hinge_boss]) cube([pad_lug_t, 1, 3 * hinge_boss]);
         }
         // the outboard lug, on forward to the cylinder's top eye
         hull() {
            xcyl([0, 0], pad_horn_x[0], pad_horn_x[1], 2 * hinge_boss);
            xcyl([brake_r, 0], pad_horn_x[0], pad_horn_x[1], cyl_eye[0]);
         }
         hull() {
            xcyl([0, 0], pad_horn_x[0], pad_horn_x[1], 2 * hinge_boss);
            translate([pad_horn_x[0], -rubber - 1, -hinge_boss]) cube([horn_t, 1, 3 * hinge_boss]);
         }
      }
      xcyl([0, 0], pedal_dx - 100, pedal_dx + 100, hinge_hole);
      xcyl([brake_r, 0], pad_horn_x[0] - 1, pad_horn_x[1] + 1, m4_hole);
   }
}

// The cylinder's tube in its frame (z up the axis from the bottom eye; y
// towards the pot, which is forward): bottom eye, barrel, the bore, the
// pot's box on its front with the lever's slot, cap screws' holes
module cyl_tube() {
   wall = 2;
   box = [spot_body[1] + 2 * wall + 0.4, cyl_od / 2 + spot_body[2] + wall];
   difference() {
      union() {
         hull() {
            rotate([0, 90, 0]) translate([0, 0, -cyl_eye[1] / 2]) cylinder(d = cyl_eye[0], h = cyl_eye[1]);
            translate([0, 0, cyl_eye[0] / 2 + 2]) cylinder(d = cyl_od, h = 1, $fn = 64);
         }
         translate([0, 0, cyl_eye[0] / 2 + 2]) cylinder(d = cyl_od, h = cyl_top - cyl_eye[0] / 2 - 2, $fn = 64);
         // the pot's box
         translate([-box[0] / 2, 0, spot_s - spot_body[0] / 2 - wall]) cube([box[0], box[1], spot_body[0] + 2 * wall]);
      }
      rotate([0, 90, 0]) translate([0, 0, -cyl_eye[1]]) cylinder(d = m4_hole, h = 2 * cyl_eye[1]);
      translate([0, 0, bore_bottom]) cylinder(d = cyl_bore + 0.3, h = cyl_top, $fn = 64);
      // the pot's pocket, open at the front (its cover), the lever's slot into the bore
      translate([-(spot_body[1] + 0.4) / 2, cyl_od / 2 - 0.5, spot_s - spot_body[0] / 2 - 0.2])
         cube([spot_body[1] + 0.4, spot_body[2] + 10, spot_body[0] + 0.4]);
      translate([-(spot_lever[0] + 1.2) / 2, 0, notch_s - stroke - spot_lever[1] / 2 - 1.5])
         cube([spot_lever[0] + 1.2, cyl_od, stroke + spot_lever[1] + 3]);
      // the pot's wires out at its bottom end
      translate([-2, cyl_od / 2, spot_s - spot_body[0] / 2 - wall - 1]) cube([4, spot_body[2], wall + 2]);
      // the cap's two screws, radial (sideways, clear of the box)
      for (s = [-1, 1]) translate([0, 0, cyl_top - cap_t / 2]) rotate([0, s * 90, 0]) cylinder(d = pilot_d, h = cyl_od);
   }
}

// the pot's cover, on the box's front (in the tube's frame)
module cyl_cover() {
   wall = 2;
   box = [spot_body[1] + 2 * wall + 0.4, cyl_od / 2 + spot_body[2] + wall];
   translate([-box[0] / 2, box[1], spot_s - spot_body[0] / 2 - wall]) cube([box[0], 1.6, spot_body[0] + 2 * wall]);
}

module cyl_cover_print() {
   rotate([90, 0, 0]) translate([0, -cyl_od / 2 - spot_body[2] - 2, 0]) cyl_cover();
}

module cyl_cap() {
   difference() {
      cylinder(d = cyl_bore, h = cap_t, $fn = 64);
      translate([0, 0, -1]) cylinder(d = rod_m6 + 0.6, h = cap_t + 2);
      for (s = [-1, 1]) translate([0, 0, cap_t / 2]) rotate([0, s * 90, 0]) cylinder(d = 2.4, h = cyl_bore);
   }
}

// the piston: an M6 nut captured in it, the lever's notch in its front
module piston() {
   difference() {
      cylinder(d = cyl_bore - 0.4, h = piston_len, $fn = 64);
      translate([0, 0, 2]) cylinder(d = rod_m6, h = piston_len);
      translate([0, 0, 2]) cylinder(d = 10.2 / cos(30), h = 5.2, $fn = 6);   // M6 nut, pushed in from its side
      translate([-5.1, 0, 2]) cube([10.2, cyl_bore, 5.2]);
      translate([-(spot_lever[0] + 0.6) / 2, cyl_bore / 2 - 2.5, piston_len / 2 - (spot_lever[1] + 0.3) / 2])
         cube([spot_lever[0] + 0.6, 5, spot_lever[1] + 0.3]);
   }
}

// the top eye on the rod, an M6 nut captured in it
module top_eye() {
   difference() {
      intersection() {
         hull() {
            rotate([0, 90, 0]) translate([0, 0, -cyl_eye[1] / 2]) cylinder(d = cyl_eye[0], h = cyl_eye[1]);
            translate([0, 0, -cyl_eye[0] / 2 - 10]) cylinder(d = cyl_eye[0], h = 1);
         }
         translate([-cyl_eye[1] / 2, -50, -50]) cube([cyl_eye[1], 100, 100]);
      }
      rotate([0, 90, 0]) translate([0, 0, -cyl_eye[1]]) cylinder(d = m4_hole, h = 2 * cyl_eye[1]);
      translate([0, 0, -cyl_eye[0] / 2 - 11]) cylinder(d = rod_m6, h = 10);
      translate([0, 0, -cyl_eye[0] / 2 - 8]) cylinder(d = 10.2 / cos(30), h = 5.2, $fn = 6);
   }
}

// A bearing block on the pivot bar (its middle at x = 0, the axle at z_p)
module block() {
   difference() {
      union() {
         translate([-block_foot.x / 2, -block_foot.y / 2, bar_top]) cube([block_foot.x, block_foot.y, block_foot.z]);
         hull() {
            translate([-block_t / 2, -block_d / 2, bar_top]) cube([block_t, block_d, 1]);
            translate([0, 0, z_p]) rotate([0, 90, 0]) translate([0, 0, -block_t / 2]) cylinder(d = block_d, h = block_t);
         }
      }
      translate([0, 0, z_p]) rotate([0, 90, 0]) translate([0, 0, -block_t]) cylinder(d = axle_hole, h = 2 * block_t);
      for (s = [-1, 1]) translate([s * (block_foot.x / 2 - 7), s * ext / 2, bar_top + block_foot.z]) m5_cb(block_foot.z + 2);
   }
}

// The rocker's post on the rocker bar, the pot's bracket out behind it
module rocker_post() {
   difference() {
      union() {
         translate([-30, y_rocker - ext / 2, bar_top]) cube([60, ext, 6]);
         hull() {
            translate([-15, y_rocker - ext / 2, bar_top]) cube([30, ext, 1]);
            translate([0, y_rocker, post_top - 1]) cylinder(d = 26, h = 1);
         }
         // bracket
         hull() {
            translate([-10, y_rocker - 6, z_bracket]) cube([20, 6, bracket_t]);
            translate([0, pinion_y, z_bracket]) cylinder(d = pot_d + 6, h = bracket_t);
         }
         hull() {
            translate([-4, y_rocker - ext / 2, bar_top + 6]) cube([8, 1, 1]);
            translate([-4, y_rocker - 12, z_bracket]) cube([8, 6, bracket_t]);
         }
      }
      // the M8 up through it, its head in a pocket in the foot's underside (it goes in before the post goes onto the bar), its nut in the hub's top
      translate([0, y_rocker, bar_top - 1]) cylinder(d = 8.4, h = post_top);
      translate([0, y_rocker, bar_top - 1]) cylinder(d = 13.4 / cos(30), h = 5.3 + 1, $fn = 6);
      for (s = [-1, 1]) translate([s * 22, y_rocker, bar_top + 6]) m5_cb(8);
      translate([0, pinion_y, z_bracket - 1]) cylinder(d = pot_bush[0] + 0.4, h = bracket_t + 2);
      // the pot's anti-turn tab
      translate([0, pinion_y + 7.8, z_bracket - 1]) cylinder(d = 1.6, h = bracket_t + 2, $fn = 12);
   }
}

// The rocker's hub under the rocker (on the M8, two 608 and the bolt's
// nut over them), the sector at its bottom (a plate under all of it, so
// it prints on it)
module rocker_hub() {
   wedge = [for (a = [-phi_max - 8 : 2 : phi_max + 8]) [cos(a - 90), sin(a - 90)]];
   difference() {
      union() {
         translate([-rocker_hub.x / 2, y_rocker - rocker_hub.y / 2, z_hub]) cube([rocker_hub.x, rocker_hub.y, hub_h]);
         translate([0, y_rocker, z_hub]) linear_extrude(gear_t) {
            intersection() {
               gear_2d(sector_z, gear_m, gear_play);
               polygon(concat([[0, 0]], [for (w = wedge) (gear_m * sector_z / 2 + 3) * w]));
            }
            polygon(concat([[0, 0]], [for (w = wedge) (gear_m * sector_z / 2 - 2 * gear_m) * w]));
         }
      }
      for (z = [z_hub - 1, z_hub + bearing[2] + 2])
         translate([0, y_rocker, z]) cylinder(d = bearing_seat, h = bearing[2] + (z < z_hub ? 1 : 0), $fn = 64);
      translate([0, y_rocker, z_hub - 1]) cylinder(d = 12, h = hub_h + 2);
      translate([0, y_rocker, z_hub + 2 * bearing[2] + 2]) cylinder(d = 17, h = hub_h);
      // two M5 up into the rocker's bottom slot, their heads from below beside the bearings (6 mm under the rocker)
      for (s = [-1, 1]) translate([s * 25, y_rocker, z_hub - 1]) {
         cylinder(d = m5_d, h = hub_h + 2, $fn = 20);
         cylinder(d = m5_head[0] + 0.8, h = hub_h - 6 + 1, $fn = 24);
      }
   }
}

module pinion() {
   difference() {
      linear_extrude(gear_t) gear_2d(pinion_z, gear_m, gear_play);
      translate([0, 0, -1]) intersection() {
         cylinder(d = pot_shaft[0] + 0.2, h = gear_t + 2);
         translate([-5, -3.1, 0]) cube([10, 4.6 + 0.2, gear_t + 2]);    // D shaft
      }
   }
}

// A spring post on the spring bar at x: its eye bolt along y at the springs' height
module spring_post(x) {
   difference() {
      union() {
         translate([x - 20, y_spring - ext / 2, bar_top]) cube([40, ext, 6]);
         hull() {
            translate([x - 10, post_y0, bar_top]) cube([20, spring_post_t + ext / 2, 1]);
            translate([x - 10, post_y0, z_spring - 9]) cube([20, spring_post_t, 18]);
         }
      }
      translate([x, post_y0 - 1, z_spring]) rotate([-90, 0, 0]) cylinder(d = m5_d, h = 40);
      for (s = [-1, 1]) translate([x + s * 15, y_spring, bar_top + 6]) m5_cb(8);
   }
}

// The Pro Micro's box: the board on edge rails, its jack at the back (-y)
module pm_box() {
   o = box_in + 2 * [box_wall, box_wall, 0] + [0, 0, box_wall];
   difference() {
      union() {
         translate([-o.x / 2, -o.y / 2, 0]) cube(o);
         translate([-o.x / 2 - 8, -10, 0]) cube([o.x + 16, 20, 4]);
      }
      translate([-box_in.x / 2, -box_in.y / 2, box_wall]) cube(box_in + [0, 0, 1]);
      // the board's rails
      for (s = [-1, 1]) translate([s * (pm_board.x / 2 + 0.1) - (s > 0 ? 0 : 1.2), -box_in.y / 2 - 1, box_wall + 3]) cube([1.2, pm_board.y + 1, pm_board.z + 0.3]);
      // the USB jack and plug, the wires in at the front
      translate([0, -o.y / 2 - 1, box_wall + 3 + pm_board.z + pm_usb[1] / 2]) rotate([-90, 0, 0]) hull()
         for (s = [-1, 1]) translate([s * 3, 0, 0]) cylinder(d = 7, h = box_wall + 2);
      translate([-4, o.y / 2 - box_wall - 1, o.z - 6]) cube([8, box_wall + 2, 7]);
      for (s = [-1, 1]) translate([s * (o.x / 2 + 4), 0, 4]) m5_cb(5);
      for (s = [-1, 1]) translate([s * (box_in.x / 2 + box_wall / 2), s * (box_in.y / 2 - 3), o.z - 8]) cylinder(d = pilot_d, h = 9);
   }
}

module pm_lid() {
   o = box_in + 2 * [box_wall, box_wall, 0];
   difference() {
      translate([-o.x / 2, -o.y / 2, 0]) cube([o.x, o.y, 1.6]);
      for (s = [-1, 1]) translate([s * (box_in.x / 2 + box_wall / 2), s * (box_in.y / 2 - 3), -1]) cylinder(d = 3.3, h = 4);
   }
}

// --- Views ---

c_arm = "#5a6068";
c_pad = "#1d1f22";
c_cyl = "#b9c0c8";
c_print = "#f5a030";
c_alu = "#c3c9d0";
c_steel = "#9aa3ad";
c_wood = "#c8a77a";
c_rubber = "#202020";
c_board = "#1d4fa0";
c_pot = "#2c6e49";

// a pedal (s = 1 right, -1 left) at travel theta, the pad pressed b (0..1)
module pedal_part(s = 1, theta = 0, b = 0, cyl = true) {
   psi = -brake + b * brake;
   mirror([s > 0 ? 0 : 1, 0, 0]) pedal_frame(theta) {
      color(c_arm) arm();
      arm_frame() {
         color(c_pad) pad_frame(psi) pad();
         color(c_steel) xcyl([v_hinge, u_hinge], pedal_dx - arm_w / 2 - 1 - pad_lug_t - 1, pad_horn_x[1] + 1, hinge_d);
         color(c_rubber) translate([pedal_dx - arm_w / 2 + 3, v_post, u_hinge + 30]) cube([arm_w - 6, rubber, u_post - u_hinge - 40]);
         if (cyl) cylinder_part(psi);
         // the rod end's bolt and ball
         color(c_steel) xcyl([0, rod_h], pedal_dx - arm_w / 2 - 0.5 - re_w - 2, pedal_dx + arm_w / 2, re_d[0]);
      }
      color(c_rubber) rotate([-stop_g, 0, 0]) translate([pedal_dx - stop_w / 2 + 2, stop_r - stop_bumper, -4]) cube([stop_w - 4, stop_bumper, 8]);
   }
}

module cylinder_part(psi = -brake) {
   s_rod = cyl_len(psi);                     // the top eye from the bottom one
   cyl_frame(psi) {
      color(c_cyl) cyl_tube();
      color(c_cyl) cyl_cover();
      color(c_cyl) translate([0, 0, bore_top]) cyl_cap();
      // piston, rod, top eye, pot, spring
      p = piston0 - (cyl_rest - s_rod);
      color(c_print) translate([0, 0, p]) piston();
      color(c_steel) translate([0, 0, p + 2]) cylinder(d = rod_m6, h = s_rod - p - 2 - cyl_eye[0] / 2 - 3);
      color(c_print) translate([0, 0, s_rod]) top_eye();
      color(c_pot) translate([-spot_body[1] / 2, cyl_od / 2, spot_s - spot_body[0] / 2]) cube([spot_body[1], spot_body[2], spot_body[0]]);
      color(c_steel) translate([-spot_lever[0] / 2, cyl_bore / 2 - 2, p + piston_len / 2 - spot_lever[1] / 2]) cube([spot_lever[0], cyl_od / 2 - cyl_bore / 2 + 2, spot_lever[1]]);
      color(c_steel) spring_coil(bore_bottom, p - bore_bottom, bspring_od, bspring_wire, 8);
   }
}

module spring_coil(z0, len, od, wire, turns) {
   translate([0, 0, z0]) linear_extrude(height = len, twist = -360 * turns, slices = turns * 16, convexity = 10)
      translate([(od - wire) / 2, 0]) circle(d = wire, $fn = 8);
}

module bar_x(y, len = bar_len, w = ext) { color(c_alu) translate([-len / 2, y - w / 2, feet_h]) cube([len, w, ext]); }

module base_part() {
   for (s = [-1, 1]) color(c_alu) translate([s * rail_x - ext / 2, rail_y[0], feet_h]) cube([ext, rail_y[1] - rail_y[0], ext]);
   bar_x(y_heel);
   bar_x(0, bar_len, 2 * ext);
   bar_x(y_rocker);
   bar_x(y_spring);
   for (s = [-1, 1], y = [rail_y[0] + 15, rail_y[1] - 15]) color(c_rubber) translate([s * rail_x, y, 0]) cylinder(d = 20, h = feet_h);
}

module heel_part() {
   color(c_wood) translate([-base_w / 2, rail_y[0], bar_top]) cube([base_w, -ext - rail_y[0] - 1, heel_t]);
}

module blocks_part() {
   color(c_print) for (x = [-pedal_dx - 27 - 21 - block_t / 2, 0, pedal_dx + 27 + 21 + block_t / 2]) translate([x, 0, 0]) block();
}

// the axle's spacers: middle block to hub (long), hub to outer block (short)
spacer_len = [hub_x[0] - block_t / 2, 21];
module spacer(long = true) {
   difference() {
      cylinder(d = spacer_d, h = spacer_len[long ? 0 : 1]);
      translate([0, 0, -1]) cylinder(d = axle_hole, h = 200);
   }
}

module axle_part() {
   color(c_steel) translate([-axle_len / 2, 0, z_p]) rotate([0, 90, 0]) cylinder(d = axle_d, h = axle_len);
   color(c_print) for (s = [-1, 1]) mirror([s > 0 ? 0 : 1, 0, 0]) {
      translate([block_t / 2, 0, z_p]) rotate([0, 90, 0]) spacer(true);
      translate([hub_x[1], 0, z_p]) rotate([0, 90, 0]) spacer(false);
   }
   color(c_steel) for (s = [-1, 1]) translate([s * (pedal_dx + 27 + 21 + block_t + collar[1] / 2), 0, z_p]) rotate([0, 90, 0])
      translate([0, 0, -collar[1] / 2]) cylinder(d = collar[0], h = collar[1]);
}

// The rocker turned phi (its left end forward), its rod ends and the springs' eye bolts
module rocker_part(phi = 0) {
   color(c_print) rocker_post();
   translate([0, y_rocker, 0]) rotate([0, 0, -phi]) translate([0, -y_rocker, 0]) {
      color(c_print) rocker_hub();
      color(c_alu) translate([-rocker_len / 2, y_rocker - ext / 2, z_rocker]) cube([rocker_len, ext, ext]);
      color(c_steel) for (s = [-1, 1]) {
         translate([s * rocker_r, y_rocker, z_rocker + ext]) cylinder(d = re_d[0], h = re_up + 8);
         translate([s * spring_r, y_rocker + ext / 2, z_spring]) rotate([-90, 0, 0]) {
            cylinder(d = re_d[0], h = 6);
            translate([0, 0, 6 + eye_bolt[1] / 2]) rotate([0, 90, 0]) rotate_extrude($fn = 24) translate([eye_bolt[1] / 2 - 1.2, 0]) circle(r = 1.2, $fn = 8);
         }
      }
   }
   color(c_steel) translate([0, y_rocker, post_top - 2]) cylinder(d = rocker_bolt[0], h = z_rocker + ext - post_top + 10);
   // the pot under its bracket, the pinion on its shaft, turned with the rocker
   color(c_pot) translate([0, pinion_y, z_bracket - 10]) cylinder(d = pot_d, h = 10);
   color(c_print) translate([0, pinion_y, z_hub]) rotate([0, 0, phi * gear_ratio + 180 / pinion_z]) pinion();
}

// The rods between the pedals' and the rocker's rod ends
module rods_part(theta = 0) {
   aL = alpha0 + theta;
   aR = other(aL);
   phi = phi_of(aL);
   for (s = [-1, 1]) {
      a = s < 0 ? aL : aR;
      p = [s * (pedal_dx - arm_w / 2 - 0.5 - re_w / 2), rod_h * sin(a), z_p + rod_h * cos(a)];
      qq = [s * rocker_r * cos(phi), y_rocker + (s < 0 ? 1 : -1) * rocker_r * sin(phi), z_rocker + ext + re_up];
      color(c_steel) {
         hull() { translate(p) sphere(d = 4); translate(qq) sphere(d = 4); }
         translate(p) rotate([0, 90, 0]) translate([0, 0, -re_w / 2]) cylinder(d = re_d[1], h = re_w);
         translate(qq) translate([0, 0, -re_w / 2]) cylinder(d = re_d[1], h = re_w);
      }
   }
}

// The extension springs from the rocker's eye bolts to the posts' eye bolts
module springs_part(phi = 0) {
   color(c_print) for (s = [-1, 1]) spring_post(s * spring_r);
   for (s = [-1, 1]) {
      x = s * spring_r;
      y0 = y_rocker + (s < 0 ? 1 : -1) * spring_r * sin(phi) + ext / 2 + 6 + eye_bolt[1];
      y1 = post_y0 - 6;
      color(c_steel) translate([x, y1, z_spring]) rotate([-90, 0, 0]) cylinder(d = eye_bolt[0], h = y_spring - y1 + 4);
      color(c_steel) translate([x, y0, z_spring]) rotate([-90, 0, 0]) spring_coil(0, y1 - y0, rspring_od, 1.4, 14);
   }
}

module pm_part() {
   translate(pm_box_at) {
      color(c_print) pm_box();
      color(c_board) translate([-pm_board.x / 2, -box_in.y / 2, box_wall + 3]) cube(pm_board);
      color(c_print) translate([0, 0, box_in.z + box_wall]) pm_lid();
   }
}

// the left pedal at theta, both pedals, the linkage, the brakes b
module assembled(theta = view_theta, b = view_brake) {
   aR = other(alpha0 + theta);
   base_part();
   heel_part();
   blocks_part();
   axle_part();
   pedal_part(-1, theta, b[0]);
   pedal_part(1, aR - alpha0, b[1]);
   rocker_part(phi_of(alpha0 + theta));
   rods_part(theta);
   springs_part(phi_of(alpha0 + theta));
   pm_part();
}

// The mechanism alone, from above: the left pedal at its stop
module linkage_view() {
   intersection() {
      assembled(travel, [0, 0]);
      translate([-300, -40, bar_top + 1]) cube([600, 500, 300]);
   }
}

// A pedal from inboard, cut through the cylinder's axis: at rest and
// pressed (the cylinder's spring, piston and pot, the pad on the arm)
module brake_view() {
   for (i = [0 : 1]) translate([0, i * 300, 0]) {
      intersection() {
         pedal_part(1, 0, i, cyl = false);
         translate([pad_horn_x[0] - 0.01, -100, 0]) cube([200, 400, 400]);
      }
      intersection() {
         pedal_frame(0) arm_frame() cylinder_part(-brake + i * brake);
         translate([cyl_x, -100, 0]) cube([200, 400, 400]);
      }
      color(c_alu) translate([cyl_x, -ext, feet_h]) cube([60, 2 * ext, ext]);
   }
}

module exploded_view(e = explode) {
   base_part();
   translate([0, 0, 3 * e]) heel_part();
   translate([0, 0, e]) blocks_part();
   translate([0, 0, 2 * e]) axle_part();
   for (s = [-1, 1]) translate([s * e, 0, 4 * e]) pedal_part(s);
   translate([0, 0, 3 * e]) rocker_part();
   translate([0, 0, 3 * e]) rods_part();
   translate([0, e, 2 * e]) springs_part();
   translate([e, 0, 2 * e]) pm_part();
}

// The frame's complete cockpit (frame/frame.scad) takes the pedals from here
module cockpit_pedals() {
   assembled(0, [0, 0]);
}

// Print layouts
module arm_print(s = 1) {
   mirror([s > 0 ? 0 : 1, 0, 0]) rotate([0, -90, 0]) translate([-hub_x[0], 0, 0]) arm();
}
// face down, on its ribs' tops (the horn and the lugs up)
module pad_print(s = 1) {
   mirror([s > 0 ? 0 : 1, 0, 0]) rotate([90, 0, 0]) translate([0, rubber + pad_t + rib[1], 0]) pad();
}

arm_print(1); // Make module arm_right
arm_print(-1); // Make module arm_left
pad_print(1); // Make module pad_right
pad_print(-1); // Make module pad_left
rotate([180, 0, 0]) translate([0, 0, -cyl_top]) cyl_tube(); // Make module cylinder
cyl_cover_print(); // Make module cylinder_cover
cyl_cap(); // Make module cylinder_cap
piston(); // Make module piston
translate([0, 0, cyl_eye[1] / 2]) rotate([0, 90, 0]) top_eye(); // Make module top_eye
translate([0, 0, -bar_top]) block(); // Make module bearing_block
translate([0, -y_rocker, -bar_top]) rocker_post(); // Make module rocker_post
translate([0, -y_rocker, -z_hub]) rocker_hub(); // Make module rocker_hub
pinion(); // Make module pinion
spacer(true); // Make module spacer_long
spacer(false); // Make module spacer_short
translate([0, -y_spring, -bar_top]) spring_post(0); // Make module spring_post
pm_box(); // Make module board_box
pm_lid(); // Make module board_lid

// The interactive 3D view's parts (viewer/), each moved by its offset when exploded
//base_part(); // Make part base 0,0,0
//heel_part(); // Make part heel_board 0,0,120
//blocks_part(); // Make part bearing_blocks 0,0,40
//axle_part(); // Make part axle 0,0,80
//pedal_part(-1); // Make part left_pedal -60,0,160
//pedal_part(1); // Make part right_pedal 60,0,160
//rocker_part(); // Make part rocker 0,0,120
//rods_part(); // Make part rods 0,0,120
//springs_part(); // Make part springs 0,40,80
//pm_part(); // Make part board 60,0,80

//assembled(); // Make view main 62,0,-35
//assembled(travel, [0, 0]); // Make view rudder 62,0,-35
//linkage_view(); // Make view linkage 0,0,0
//brake_view(); // Make view brake 90,0,-90
//assembled(0, [1, 0]); // Make view left_brake 70,0,-60
//exploded_view(); // Make view exploded 55,0,-35
