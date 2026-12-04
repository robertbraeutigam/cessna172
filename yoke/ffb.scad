// Force feedback base: the yoke's base (VPforce, two 57BLF03)
//
// The base the control tube of the wheel (yoke.scad) goes into: it turns
// the tube (roll, +-90 degrees) and slides it (pitch, 160 mm), each with a
// VPforce 57BLF03 brushless motor on the VPforce controller, through HTD 5M
// timing belts, 15 mm wide:
// - Roll: the motor rides on the carriage, a 14T pulley on it drives a
//   printed 60T pulley on the tube (4.3:1; a 12T would give 5:1 with only
//   3.9 teeth in mesh, a 70T does not fit over the desk).
// - Pitch: the motor is fixed at the back, its 15T pulley drives a belt
//   loop over a 15T idler at the front; the carriage is clamped into the
//   loop's lower strand (direct drive, effective radius pd(15) / 2).
// - Floating motors: each motor pulley runs between two 688s in its mount
//   (fb_*), and the motor hangs on its own shaft: the belt's whole pull,
//   at rest and at the peak, goes into the 688s, none into the motor's
//   bearings. The outer 688 sits on an 8 mm stub, slid into the free half
//   of the pulley's bore against the motor's shaft end (it carries only
//   the radial load, no torque), in a seat closed on its far side with a
//   nub on the axis just off the stub's end (the stub cannot walk out; if
//   it touches, it touches on the axis). The inner 688 sits on the motor's
//   shaft between the pulley's hub (a printed ring, fb_ring, on its inner
//   ring) and the motor, in the mount's plate. The motor is not screwed to
//   the mount: a printed torque arm (ta_*) on its face reaches out beside
//   it, and a short rod with a ball link at each end (tr_*), tangential,
//   ties it to the mount. That holds the motor's turning only; it can move
//   sideways and tilt freely, so the motor finds the shaft's line and its
//   bearings carry only its weight and the rod's reaction (t / ta_r,
//   checked against mot_rad). The belts are tensioned by moving the 688s,
//   the motor follows: the roll mount slides on the right beam (a screw
//   in a post on the front bridge pushes it), the pitch mount slides on
//   the left bar (a screw in a block on the bar pushes it).
// The numbers (forces, currents, loads, checks) are echoed and in the
// ffb.md.
//
// The moving platform: a printed carriage on four MGN12C blocks on two
// 300 mm MGN12 rails, the rails screwed onto two 2040 bars standing on
// edge, which are bars of the frame's desk part (yoke bars: from the
// front rail to the rear rail, bolted to both with corner brackets, lying
// on the desk). The carriage holds the tube in two 6805 bearings (the
// tube's own size, 25 x 37 x 7) and the roll motor on a printed mount.
// The pilot leaning on the wheel loads the bearings, blocks and bars; the
// bars take it into the desk and the frame (ffb.md).
//
// Cooling: two 60 mm 12 V fans on the controller's FAN1 and FAN2 (JST XH
// 2 pin; the Rhino's fans start at 50 C motor temperature), both in the
// back hood: one under its top over the pitch motor, blowing down onto
// it, one on its back wall behind the roll motor, blowing forward along
// it; the air leaves through slots in the bay's panel and in the front
// hood's sides. Fan values MEASURE.
//
// Electronics and cables, all inside the case: the VPforce board on a
// printed shelf (shelf) at the back left, over the pitch belt and clear
// of everything that moves; a printed bay (bay) between the bars at the
// back, on the left bar: its back panel is the case's back wall there,
// with the three cables that come in (the kit's USB-B socket for the
// board, the PSU's cable, the yoke's USB cable, each tied to an anchor),
// and a riser up to the shelf in front of the pitch motor. The moving
// cables (the roll motor's power and data, the yoke's USB) go through a
// drag chain lying on its side on the desk under the carriage, bending in
// a U in the desk's plane (chain_*, MEASURE; its bend chain_usb_k times
// the USB cable), the moving run under the tube's axis, the fixed run
// right of it, its fixed end on a printed mount (chain_end) on the right
// bar; from there the fixed cables run back under the carrier and across
// under the pitch motor. A printed carrier (carrier) on the rear bridge's
// back takes the USB cable out of the tube's end over a saddle (usb_r)
// down into the chain's moving end and the roll motor's cables from its
// back; it stays within the gap (cable_gap) between the carriage, all in,
// and the pitch motor, its underside sloping up over the chain's fixed
// run. A printed bushing (cable_bush) in the tube's back end keeps the
// USB cable on the axis there; the 60T is held by two screws in the
// tube's wall, so nothing crosses the bore and the tube turns round the
// cable. The pitch motor's cables go over its top (a tie round it) to the
// shelf; the fans' leads hang on tie anchors under the back hood's top
// (fan_ties), clear of the roll motor. The fans stay on the back hood:
// unplug them before lifting it.
//
// Everything stays under the instruments: the case (two printed hoods,
// open at the bottom) is case_h high, the tube at the frame's column height
// (shaft_z). Stops: the idler block and the pitch motor mount on the left
// bar, two stop blocks on the right one (rubber pads, bump), the roll stops
// a screw in the 60T pulley against two lugs on the carriage (+-95
// degrees; VPforce's software range +-90).
//
// Coordinates: x to the pilot's right (0 the tube's axis, the frame's
// col_x), y away from the pilot (along the tube, towards the panel; 0 the
// front rail's back face, where the bars begin: the frame's y = 2 * ext),
// z up from the desk top. Carriage parts are drawn at the carriage's front
// at y = 0 (car_y places it).
//
// Parts to buy (see ffb.md for links and the reasons):
// - 2x VPforce 57BLF03 motor, the VPforce controller, 24 V PSU (15 A)
// - 2x MGN12 rail 300 mm with 2x MGN12C block each (4 blocks)
// - 2x 2040 extrusion (bar_len, the frame's crossbar length), 4 corner
//   brackets 2020, M5 screws and T-nuts; M3 T-nuts for the rails
// - aluminium round tube 25 x 5 (tube_len; any 6060/6063, the wheel's
//   control tube)
// - 2x 6805-2RS bearing (25 x 37 x 7), 2x 608-2RS, 8 mm steel rod 85 mm,
//   8 mm shaft collar
// - the motor pulleys' bearings: 4x 688-2RS, 8 mm steel rod fb_stub long
//   (2 stubs); the torque rods: 4x M3 ball link (RC, steel ball) with its
//   ball stud, 2x M3 threaded rod (tr_rod)
// - HTD 5M pulleys for 15 mm belts, bore 8: 1x 14T, 2x 15T; a closed
//   HTD 5M belt roll_belt long (15 mm), 1 m open HTD 5M belt (15 mm)
// - 2x M5 x 10 (the 60T, into threads in the tube's wall), M5 x 16 (stop
//   pin), M3, M4 and M5 screws (ffb.md), 3 mm rubber pads
// - 2x 60 mm 12 V fan (fan), JST XH 2 pin plug, 8x M3 x 25 + nut
// - drag chain 7 x 7 mm inside (chain_*), chain_links links with its end
//   links; M3 screws (carrier, shelf, chain ends), M2.5 (board), cable ties
// - a high-flex mini USB cable for the wheel (it bends in the chain)

include <usb.inc.scad>

$fn = 64;

bed = [255, 255];

// --- Motor (VPforce 57BLF03, docs.vpforce.eu DIY kits), MEASURE ---
kt = 0.066;                  // torque constant, N.m/A
i_max = 30;                  // the controller's phase current limit, A
t_peak = kt * i_max;         // peak torque, 1.98 N.m
mot_sq = 57;                 // NEMA23 frame
mot_len = 101;               // body behind the face
mot_holes = 47.14;           // flange holes, square
mot_boss = [38.1, 1.6];      // centring boss: diameter, height
mot_shaft = [8, 21];         // diameter, length out of the face
mot_mass = 1.27;             // kg (VPforce)
eta = 0.9;                   // a belt stage's efficiency (estimate)

// --- Targets (ffb.md: the market's yokes, the 172) ---
roll_target = 6;             // N.m peak at the wheel (Brunner CLS-E Mk II)
pitch_target = 110;          // N peak (Brunner CLS-E Mk II)
roll_hold = 2;               // N.m held long (out of trim), for the current
pitch_hold = 50;             // N held long
grip_r = 150;                // the wheel's grips from the axis (yoke.scad's heads)
travel = 160;                // pitch travel
roll_max = 95;               // mechanical roll stops, +- degrees (software +-90)
// abuse loads it takes without damage
f_lean = 300;                // N down on the wheel, the tube all out
t_stop = 20;                 // N.m by hand against the roll stops
f_stop = 300;                // N by hand against the pitch stops

// --- HTD 5M belts and pulleys, 15 mm belts, MEASURE the bought pulleys ---
htd = 5;                     // pitch
pld = 0.5715;                // pitch line to the tooth roots (OD = PD - 2 pld)
tooth_h = 2.06;
belt_w = 15;
belt_t = 3.6;                // over the teeth
function pd(z) = z * htd / PI;
function od(z) = pd(z) - 2 * pld;
pul_w = 21;                  // bought pulley: flange to flange
pul_flange_d = [26, 28];     // its flanges: 14T, 15T
pul_hub = [16, 8];           // its hub: diameter, length
z_roll = [14, 60];           // roll: motor, tube
z_pitch = 15;                // pitch: motor and idler
roll_belt = 355;             // closed belt (71 teeth), sets the motor's place
belt_ta = 400;               // allowable working tension, MEASURE (supplier's table)
belt_t0 = 90;                // pretension per strand
tim_min = 4.5;               // teeth in mesh on the motor pulley, at least (6 for the belt's full rating)
// centre distance of two pulleys (pitch diameters a, b) on a closed belt l long
function centre(l, a, b) = let(k = l - PI * (a + b) / 2) (k + sqrt(k * k - 2 * (a - b) * (a - b))) / 4;

// --- MGN12 rails and MGN12C blocks, 2040 bars, MEASURE ---
rail = [12, 8];              // width, height
rail_len = 300;
rail_pitch = 25;             // its M3 holes
rail_e = 10;                 // first hole from the end
blk = [27, 34.7, 13];        // block: width, length, top over the rail's bottom
blk_holes = [20, 15];        // M3: across, along
blk_c0 = 3920;               // static load rating, N
bar = [20, 40];              // 2040 on edge: width, height
bar_dx = 85;                 // the bars' middles from the axis
bar_len = 450;               // the frame's crossbar_len
bar_i = 46000;               // 2040's moment of inertia on edge, mm^4
alu_e = 70000;
print_allow = 15;            // MPa, printed PETG (4 walls, 40 %) in bending, short loads

// --- Tube (the wheel's control tube, yoke.scad), bearings, MEASURE ---
tube_od = 25;
tube_wall = 5;
tube_yield = 120;            // aluminium of an unknown alloy: 6060 T5's, the weakest likely, MPa
tube_e = alu_e;
brg = [25, 37, 7];           // 6805-2RS
brg_c0 = 3250;               // its static load rating, N
brg_ring = 29;               // inner ring's shoulder diameter (the hub and spacer press on it)
b608 = [8, 22, 7];           // 608-2RS
b608_c0 = 1370;              // its static load rating, N
rod_d = 8;
collar = [16, 8];            // 8 mm shaft collar: diameter, width
// the motor pulleys' bearings (fb_*, see the header), along the motor's
// axis from its pulley's middle, + towards the motor (a); the same for
// roll and pitch
b688 = [8, 16, 5];           // 688-2RS
b688_c0 = 590;               // its static load rating, N, MEASURE (supplier)
mot_rad = 75;                // the motor's allowed radial load, N, MEASURE (datasheet), at its front bearing
mot_brg = [6, 80];           // the motor's front bearing's middle behind its face, the span to the rear one, MEASURE
fb_gap = 1;                  // the pulley's flange to the outer 688
fb_end = 0.3;                // the outer seat: behind the bearing, its inner ring free
fb_cap = 0.7;                // the seat's closed far side, at least
fb_short = 0.5;              // the stub's end inside the 688's far face
fb_nub = [3, 0.5];           // the nub on the axis, into the 688's bore: diameter, height
fb_lip_d = 12;               // the recesses behind the bearings: their inner rings free
fb_ring = [8.3, 11, 1];      // printed ring between the hub and the inner 688's inner ring: bore, outside, length
fb_lip = 2.5;                // the plate behind the inner 688: its outer ring rests on it
fb_out = [-(pul_w / 2 + fb_gap + b688[2]), -(pul_w / 2 + fb_gap)];   // the outer 688
fb_arm_out = fb_out[0] - fb_end - fb_cap;                           // the outer seat's far face
fb_in = [pul_w / 2 + pul_hub.y + fb_ring[2], pul_w / 2 + pul_hub.y + fb_ring[2] + b688[2]];   // the inner 688
fp = [fb_in[0], fb_in[1] + fb_lip];   // the plate
// the torque arm on the motor's face (four M4 into its flange holes, their
// heads in pockets in the plate's back), the rod: two M3 ball links on an
// M3 rod, their ball studs in the arm's lug and the plate's anchor, MEASURE
// the links
ta_gap = 0.5;                // the plate to the arm
ta = [fp[1] + ta_gap, fp[1] + ta_gap + 5];   // the arm
mot_a = ta[1];               // the motor's face
fb_shaft = mot_a - mot_shaft[1];                 // the motor shaft's end
fb_stub = fb_shaft - (fb_out[0] + fb_short);     // the stub: from the shaft's end to just inside the outer 688's far face
ta_r = 36;                   // the rod's ball on the arm from the motor's axis
ta_screw = 10;               // M4 x, into the motor's flange holes
ta_head = [9, 4.5];          // room for their heads in the plate's back: diameter, depth
tr_l = 22;                   // the rod: its balls' centres apart
tr_ball = [4.8, 5];          // a ball: diameter, its centre from the face its stud is screwed into
tr_w = 8;                    // a link's body, across
tr_rod = 16;                 // the M3 rod between the links
// the 60T on the tube: two M5 screws from opposite sides, each in a thread
// tapped in the tube's near wall (4.2 mm drill, M5 tap), their ends just
// short of the bore, so nothing crosses it (the wheel's USB cable)
tube_screw = [5, 10];        // M5 x 10
screw_short = 0.3;           // its end short of the bore
// the bushing pressed into the tube's back end: the USB cable on the axis
bush_l = 12;                 // in the tube
bush_flange = 1;             // behind its end

// --- Screws ---
m3 = 3.3; m3_pilot = 2.8; m3_head = [5.5, 3];
m4 = 4.4; m4_nut = [7, 3.2]; m4_head = [7, 4]; m4_washer = [9, 0.8];   // DIN 125
m5 = 5.3; m5_pilot = 4.2; m5_head = [9.5, 5]; m5_nut = [8, 4];

// --- Electronics and cables, MEASURE ---
// The VPforce FFB mainboard: VPforce publishes no drawing; its holes are
// those of the DIY Rhino base's PCB holder (Printables,
// "VPforce Rhino DIY", Electrics/pcb-holder.stl: four M2.5 on 34 x 54),
// its outline a guess (the holes 4 mm in), so MEASURE it. Parts on its
// top only (the solder under it); the highest are the screw terminal
// block and the JST plugs, standing up, their wires leaving upwards. Its
// own axes: x across (the screw terminal block, MOT1, MOT2, PWR from the
// top, on the +x edge, the wires in from +x), y up (FAN1, FAN2 on the +y
// edge; USB, a JST PH 4 pin, on the -x edge's lower half).
board = [42, 62, 1.6];       // width, length, thickness
board_hole_pitch = [34, 54]; // its four M2.5 holes, centred on it
m25 = 2.7; m25_pilot = 2.2;  // their clearance, the standoffs' pilot
board_plug_h = 12;           // the terminal block and the plugged JST plugs over it
board_plug_wire = 15;        // room over the plugs for their wires to bend away
board_up = board_plug_h + board_plug_wire;   // parts, plugs and wires over it
board_under = 3;             // solder under it
board_wire = 13;             // room for the wires in front of the terminals
// the drag chain: plastic, 7 x 7 mm inside, lying on its side
chain_in = [7, 7];           // inside
chain_out = [11.5, 10.5];    // outside: width (across its side plates, up when lying), height (in the bend's plane)
chain_r = 28;                // bend radius, centre line
chain_usb_k = 7;             // the bend at least this times the USB cable (a high-flex one; 10 for an ordinary one)
chain_fill = 0.6;            // the cables' cross section at most this much of the inside
// the roll motor's cables in it (two 2 wire cables): power 0.75 mm^2 or
// more, fine stranded (silicone), data a twisted pair; outside diameters
mot_wire_d = [2.4, 1.4];
chain_pitch = 13.5;          // link length
chain_end_l = 16;            // an end link's length
chain_end_holes = [5, 11];   // its two M3 holes (through its mounting face) from its outer end
// the yoke's USB cable (cable_d, lib/usb.inc.scad): its static bends
// behind the tube, out of the tube and into the chain
usb_r = [16, 12];
psu_d = 6.5;                 // the PSU's DC cable
usbb = [12.2, 11, 16.5];     // the kit's USB-B socket: width, height, length
tie = [4.5, 2];              // slots for 3.6 mm cable ties: long, wide
tie_t = 1.3;                 // a tie's strap: thickness
tie_anchor_h = 7;            // a printed tie anchor's height

// --- Layout (the frame's sizes: frame/frame.inc.scad repeats these) ---
shaft_z = 65;                // the frame's yoke_shaft_z: the column height
case_front = 18;             // the frame's ffb_front_y - 2 * ext
wall = 3;
case_x = [-136, 107];        // the case's sides
case_h = 130;                // the frame's ffb_h
case_d = 412;                // front to back (the frame's crossbars allow no more)
case_back = case_front + case_d;
wheel_y = -95.5;             // the wheel's middle, the tube all in (frame: yoke_reach)
yoke_hub = 20;               // the wheel's hub front from its middle (yoke.scad yoke_d / 2)
bump = 3;                    // rubber pads on the stops
cable_gap = 16;              // the rear stops to the pitch motor: room for the carrier and the riser
mot_plug = 15;               // a motor's plugs and its wires' bend behind its back, MEASURE
// bars and rails
z_rail = bar.y;
z_blk = bar.y + blk.z;       // the blocks' tops: the carriage's bottom
blk_front = 2;               // the blocks' fronts behind the carriage's front
// carriage
beam_h = 13;
z_beam = z_blk + beam_h;     // the beams' tops
car_l = rail_len - travel - 2 * bump;   // 134: the rails just cover the travel
br_t = 16;                   // bridges, along y
br_wall = 5;                 // round the bearing
br_top = 90;
// under the beams the bridges go down to z_web and out to x_web (clear of
// the blocks); side walls (keels, kw thick) join them and the beams, so the
// bearings' load reaches the blocks through a deep section
z_web = 25;
x_web = bar_dx - blk.x / 2 - 1.5;
kw = 6;
keel_notch = 5;              // the right keel's top cut down under the roll belt
blk_ys = [blk_front, car_l - blk_front - blk.y];   // the blocks' fronts
// the stops: the front blocks on the bars, the rails, the rear stops
stop_f = case_front + wall + 1 + 30;    // front stop faces (the rails' fronts)
car_y0 = stop_f + bump;                 // the carriage's front, the tube all out
car_y1 = car_y0 + travel;               // the tube all in
stop_r = car_y1 + car_l + bump;         // rear stop faces (the rails' ends)
function car_y(pos) = car_y1 - pos * travel;   // pos 0 in, 1 out
// roll pulley (printed 60T) and its parts, along the carriage; its middle
// in the roll motor pulley's plane, whose outer 688 sits in the roll
// mount's front arm on the front bridge's back (fb_*)
rp_y = br_t - fb_arm_out;
rp_teeth = 16;
rp_flange = [2, 2.8];        // thickness, over the OD
rp_hub_d = 45;
rp_hub = [rp_y - rp_teeth / 2 - rp_flange[0], rp_y + 19];   // hub's front (the front flange's face) and back
rp_bolt_y = rp_y + 14.5;     // the two M5 screws into the tube
screw_tip = tube_od / 2 - tube_wall + screw_short;   // their ends from the axis
screw_seat = screw_tip + tube_screw[1];              // their heads' seats
rp_flange_r = od(z_roll[1]) / 2 + rp_flange[1];
stop_pin_r = 38;             // the stop screw's radius
lug = [10, rp_hub[0] - 1 - br_t];   // stop lugs: diameter, standing out of the bridge (under the stop screw's head)
lug_a = roll_max + asin(m5_head[0] / 2 / stop_pin_r) + asin(lug[0] / 2 / stop_pin_r);   // from the bottom
brg_a = br_t - brg.z / 2;    // bearing A's middle
brg_b = car_l - br_t + brg.z / 2;
tube_end = brg_b + brg.z / 2;   // the tube's back end: flush with bearing B's back
// roll motor: on the right, its pulley in the 60T's plane
rm_c = centre(roll_belt, pd(z_roll[1]), pd(z_roll[0]));
rm_z = 96;
rm_x = sqrt(rm_c * rm_c - (rm_z - shaft_z) * (rm_z - shaft_z));
rm_face = rp_y + mot_a;      // the roll motor's face
slot = 3;                    // the mounts slide +- this (belt tension)
// belt tensioning screws: an M5 through a post (roll: on the front bridge)
// or a block (pitch: on the left bar) into a nut in a pocket in its mount
// side, a jam nut on it against the other side, its end against the mount:
// the belt's pull rests on the screw and presses the nut on the pocket's
// floor, not on the clamping screws' friction (which PETG under the screw
// heads loses as it creeps)
ts = [30, 35];               // M5 lengths: roll, pitch
ts_pocket = [m5_nut[0] + 0.3, m5_nut[1] + 0.3];   // the nut's pocket: across flats, depth
m5_washer = [10, 1];         // DIN 125: outside diameter, thickness
ts_washer = [m5_washer[0] + 0.4, m5_washer[1] + 0.1];   // its seat under the nut: diameter, depth
ts_jam = m5_nut[1];          // the jam nut
// pitch belt: its plane outside the left bar, the carriage clamped into
// the lower strand
pb_x = -111;
pb_z = 70;                   // motor and idler axes
pb_low = pb_z - pd(z_pitch) / 2;          // lower strand's pitch line
pb_back = pb_low + pld - (belt_t - tooth_h);   // its back face (teeth up)
pm_plate = [pb_x + fp[0], fp[1] - fp[0]];   // the pitch mount's plate: its x, thickness
pm_face = pb_x + mot_a;
pm_y = stop_r + cable_gap + mot_sq / 2;  // the pitch motor's axis
idl_y = case_front + wall + 1 + 15;      // the idler's axis
// The roll mount (carriage coordinates): its front arm on the front
// bridge's back (the outer 688), its plate (the inner 688), joined by a
// strip on the right beam outside the belt; it slides along x on the beam
// (two M4 through the bridge hold the arm on it, one the strip on the beam)
fa = [br_t, rp_y + fb_out[1]];          // the front arm (y)
fa_r = 13;                   // round the axis
fa_pad = 10;                 // its foot on the beam: height
fa_bolts = [[rm_x - 4, rm_z + 18], [rm_x + 20, rm_z - 14]];   // M4 from the bridge's front into nuts in the arm's back (x, z)
fa_bolt = 18;                // their length
fa_cb = 4.5;                 // their heads sunk in the bridge's front
fa_bridge_r = 23;            // the front bridge round the roll motor's axis (behind the arm)
fa_push = [rm_x - fa_r, rm_z + 12, br_t + 2.5];   // the tensioning screw's end on the arm (x), its axis (z, y)
fa_post = [35, 50];          // the post on the front bridge for it (x)
fa_post_z = [fa_push[1] - 6, fa_push[1] + 6];
fa_post_y = br_t + 13;       // its back
rs_x = [85.5, bar_dx + blk.x / 2];        // the strip (x), outside the belt
rs_floor = 6;                // under the bolt's head
rs_h = 28;                   // its height over the beam (the plate's share of the pull, along x, bends it)
rpl = [rp_y + fp[0], rp_y + fp[1]];     // the plate (y)
rpl_x = [28, bar_dx + blk.x / 2];
rpl_top = rm_z + 18;
rs_foot = 75;                // its foot on the beam under the belt (x), rs_floor high
rm_bolt = [85, rp_y + 10.5];  // the foot's M4 into the beam (x, y): slotted in the beam
rm_anchor = [rm_x - ta_r, rm_z - tr_l]; // the torque rod's anchor on the plate (x, z)
// The pitch mount: the outer wall (the outer 688), the plate (the inner
// 688); it slides along y on the left bar (four M5 in its flange)
pm_y0 = stop_r + slot;       // its front (the left rear stop) in the middle of its travel: never over the rail
pw = [case_x[0] + wall + 0.5, pb_x + fb_out[1]];   // the outer wall (x)
pw_r = 14;                   // the wall round the axis
pm_top = pb_z + ta_r + 6;    // the plate's top (over the rod's anchor)
pm_anchor = [pm_y - tr_l, pb_z + ta_r];   // the torque rod's anchor on the plate (y, z)
// its tensioning block on the bar's outer side in front of it (two M5
// into the bar's slots), the screw against a pad on the mount's front
pt = [-bar_dx - bar.x / 2 - 12.5, -bar_dx - bar.x / 2];   // x
pt_y = [stop_r - 21, stop_r - 1];
pt_z = [5, 38];
pts = [-bar_dx - bar.x / 2 - 6, 20];    // the screw's axis (x, z)
// the idler block reaches in over the free space between the bars, so its
// two 608s are far apart and the rod's overhang to the pulley short
idl_xo = pb_x + pul_w / 2 + 2;           // its outer face, 2 mm from the pulley
idl_xi = -55;                            // its inner face
idl_top = pb_z + b608[1] / 2 + 5;
idl_rod = [pb_x - pul_w / 2 - pul_hub.y, idl_xi + collar.y];   // the rod's ends (x)
// clamp arm on the carriage's left
arm_x = -127;                // its outer side
arm_z = z_rail + 1;          // its bottom, just over the bar
arm_in = -bar_dx - rail.x / 2 - 1;   // its full depth outside the rail
arm_over = z_rail + rail.y + 1;      // its bottom over the rail
cl = [40, 92];               // along the carriage: the clamps' front and back
clamp_l = 20;
clamp_t = 6;
tongue = [2.5, 2.8];         // the clamp's inner edge into the beam: depth, height
tongue_z = pb_low + pld + 0.5;   // its bottom
clamp_bolt_x = arm_x + 4.5;
// case
case_split = case_front + case_d / 2;
// fans, MEASURE: 60 mm, 12 V, at most fan_i each (the controller's FAN
// outputs' rating is not published)
fan = [60, 15];              // size, thickness
fan_holes = 50;              // its screw holes, square
fan_i = 0.1;                 // A at 12 V, each
fan_screw = 25;              // M3 through the wall and the fan, nut inside
fan_grille = 56;             // the grille's diameter
fan_gap = 5;                 // air between a fan and its motor, at least
pf = [pm_face + mot_len / 2, pm_y];             // pitch fan's middle (x, y), under the top
pf_z = case_h - wall - fan.y;                   // its underside
rf = [rm_x, rm_z];                              // roll fan's middle (x, z), on the back wall
rf_y = case_back - wall - fan.y;                // its front
vent = [3, 6];               // side slots: width, pitch
vent_z = [60, 115];
vent_y = [case_front + wall + 30, case_split - 20];   // clear of the seam tabs
// the fans' leads: tie anchors under the back hood's top (x, y, the tie's
// tunnel along x: 0, along y: 90), the roll fan's lead behind the roll
// motor (tube all in), right of the pitch motor's back end, in front of
// the pitch fan to the board; the pitch fan's joins it in front of its fan
fan_ties = [[40, 404, 90], [14, 380, 0], [-30, 359, 90], [-62, 359, 90]];
fan_lead_z = case_h - wall - 3;              // the leads under the top
// the carrier on the rear bridge's back (carriage coordinates): its plate,
// the USB cable's saddle, the chain's moving end
c_t = 4;                     // plate
c_x = [-12, 62];
c_z0 = 2;                    // its bottom over the desk
rm_ties = [[48, 56], [30, 38], [14, 22]];   // the roll motor's cables' ties (x, z)
usb_y0 = tube_end + 4;                       // the cable's bend begins, out of the tube on the axis
usb_c = [usb_y0, shaft_z - usb_r[0]];        // the bend's centre (y, z)
usb_v = usb_y0 + usb_r[0];                   // the cable going down
c_back = usb_v + cable_d / 2 + 2.5;          // the carrier's back
bore_b = shaft_z - (brg.y - 6) / 2;          // the bridge's bore's bottom
carrier_holes = [[-8, 33], [24, 33], [52, 59]];   // M3 into the rear bridge's back (x, z)
// the drag chain on its side: the moving run under the tube's axis, the
// fixed run right of it; the end links side by side with the tube all in
chain_z = chain_out.x / 2;                   // its middle over the desk
usb_z1 = chain_z + usb_r[1];                 // the USB cable's lower bend begins
// the ties round the USB cable on the saddle, the upper one under the
// pitch motor (3.5 mm behind the saddle with the tube all in)
usb_ties = [usb_z1 + 8, min(usb_c.y - 6, pb_z - mot_sq / 2 - 3 - tie.x / 2)];
chain_xm = 0;
chain_xf = chain_xm + 2 * chain_r;
// the carrier's underside: flat at c_z0 under the moving end, then up at
// 45 degrees over the fixed run (x, z)
c_slope_x = chain_xm + chain_out.y / 2 + 3.7;
function c_bottom(x) = c_z0 + max(0, x - c_slope_x);
mov_end = car_l - chain_end_l;               // the moving end link's inner end; its outer end (the cables) at car_l
chain_yf = car_y1 + mov_end;                 // the fixed end link's inner end
chain_len = travel + PI * chain_r;           // between the end links
chain_links = ceil(chain_len / chain_pitch);
function chain_ym(pos) = car_y(pos) + mov_end;
function chain_yc(pos) = (chain_yf + chain_ym(pos) - travel) / 2;   // the bend's centre
// the fixed end's mount (chain_end) on the right bar's inner side, in
// front of the rear stop block: a flange on the bar (two M5 into its lower
// slot), a floor, the end link's tab, a tongue back under the carrier with
// a tie anchor for the fixed cables (x, y)
ce_bar = bar_dx - bar.x / 2;                 // the bar's inner side
ce_y = [chain_yf - 24, stop_r - 1];
ce_tongue = [[chain_xf - 9, ce_bar - 7], [ce_y[1], stop_r + 34]];   // x, y: left of the stop block's flange
ce_tie = [chain_xf + 8, stop_r + 27];         // the tie anchor// the bay: floor, a flange on the left bar, the riser up to the shelf (a
// channel open at the back, in front of the pitch motor), the chain's
// fixed end and the panel in the back wall with the cables
bay_x = [-bar_dx + bar.x / 2 + 0.5, -20];    // from the left bar to the panel's right end
bay_floor_t = 3;
bay_panel_h = 39;
riser = [[-73, -50], [stop_r, stop_r + cable_gap - 3]];   // x, y
riser_t = 5;                                 // its side walls
riser_groove = 1.5;                          // the tie straps' grooves in its front (3 mm in front of the carriage, all in)
riser_ties = [25, 55];                       // the ties up its front (z)
riser_tie_w = riser[0][1] - riser[0][0] - 2 * riser_t - 2;   // round the cables in it
ub_x = -62;                                  // the USB-B socket
ub_z0 = bay_floor_t + 3;                     // its underside
psu_x = -42;                                 // the PSU's cable
yu_x = -29;                                  // the yoke's USB cable
fixed_y = stop_r + 30;                       // the fixed cables run across under the pitch motor here
// the shelf over the pitch belt, in front of the pitch motor mount
shelf_z = 88;                                // its underside
shelf_t = 3;
shelf_wall = [3, 15];                        // its walls: thickness, height over the floor
shelf_x = [case_x[0] + wall + 2, -55];
shelf_y = [268, stop_r - 1];
shelf_tab = [pm_plate[0] + 0.5, pm_plate[0] + pm_plate[1] - 0.5];   // its tab up the pitch motor plate's front (x)
shelf_pin = [20, 8];                         // M3 grub screw into the plate's front, through the tab (the mount slides): length, in the plate
shelf_screw_z = shelf_z + shelf_t + 5;
standoff = 4;
board_at = [shelf_x[1] - shelf_wall[0] - board_wire - board.x, shelf_y[1] - 3 - board.y];   // its corner (x, y)
board_z = shelf_z + shelf_t + standoff;      // its underside

// --- Derived numbers, echoed (ffb.md) ---
r_rm = pd(z_roll[0]) / 2;
r_pp = pd(z_pitch) / 2;
roll_ratio = z_roll[1] / z_roll[0];
roll_peak = eta * roll_ratio * t_peak;            // N.m at the wheel
pitch_peak = eta * t_peak / (r_pp / 1000);        // N
i_roll_hold = roll_hold / (eta * roll_ratio * kt);
i_pitch_hold = pitch_hold * r_pp / 1000 / (eta * kt);
roll_belt_peak = t_peak / (r_rm / 1000) + belt_t0;
pitch_belt_peak = pitch_peak + belt_t0;
wrap_m = 180 - 2 * asin((pd(z_roll[1]) - pd(z_roll[0])) / 2 / rm_c);
teeth_m = z_roll[0] * wrap_m / 360;
// the pilot leaning on the wheel, the tube all out
lean_l = car_y0 + brg_a - (wheel_y - travel);     // wheel to bearing A
tube_w = PI * (pow(tube_od, 4) - pow(tube_od - 2 * tube_wall, 4)) / (32 * tube_od);
tube_i = tube_w * tube_od / 2;
tube_sigma = f_lean * lean_l / tube_w;
tube_defl = f_lean * pow(lean_l, 3) / (3 * tube_e * tube_i);
brg_s = brg_b - brg_a;
brg_load = f_lean * (lean_l + brg_s) / brg_s;     // bearing A, the larger
blk_l = car_y0 + blk_ys[0] + blk.y / 2 - (wheel_y - travel);
blk_s = blk_ys[1] - blk_ys[0];
blk_up = f_lean * blk_l / blk_s / 2;              // per rear block, pulled off
blk_down = f_lean * (blk_l + blk_s) / blk_s / 2;  // per front block
bar_defl = blk_up * pow(bar_len, 3) / (48 * alu_e * bar_i);
// a bridge where its web ends (x_web), a block's load at bar_dx (the keels
// and beams not counted)
bridge_sigma = 6 * max(blk_down, blk_up) * (bar_dx - x_web) / (br_t * pow(z_beam - z_web, 2));
// the idler, the pilot pulling: both its strands are the tight side (2 t0 + F);
// the rod is a lever on the two 608s, the outer one takes the most; it
// pushes the wall behind its seat out, sheared along the seat's three sides
idl_load = 2 * belt_t0 + pitch_peak;
idl_bo = idl_xo + b608[2] / 2;
idl_bi = idl_xi - b608[2] / 2;
idl_out = idl_load * (idl_bi - pb_x) / (idl_bi - idl_bo);
idl_in = idl_out - idl_load;
idl_wall = (stop_f - (case_front + wall + 1) - b608[1] - 0.1) / 2;
idl_tear = idl_out / (idl_wall * (2 * b608[2] + b608[1]));
lug_force = t_stop / (stop_pin_r / 1000);
screw_force = t_stop / (tube_od / 2000) / 2;     // each of the 60T's two screws, in shear
tube_len = car_y1 + tube_end - (wheel_y + yoke_hub);
pitch_belt_len = 2 * (pm_y - idl_y) + PI * pd(z_pitch) - (cl[1] - cl[0]) + 2 * clamp_l;
// the motor pulleys' bearings: a pulley's pull on its shaft (the two
// strands, pretension +- half the pull, the slack one at least 0): along u
// it is the same at any torque (while the slack strand is taut), across
// it grows with the torque (roll only: its strands are not parallel)
roll_f = t_peak / (r_rm / 1000);                 // the belt's pull at the motor, at the peak
pitch_f = t_peak / (r_pp / 1000);
function pulls(f, wrap) = let(t2 = max(0, belt_t0 - f / 2), t1 = t2 + f, h = (180 - wrap) / 2)
   [(t1 + t2) * cos(h), (t1 - t2) * sin(h)];   // along u, across
// the shaft (motor shaft and stub, one through the pulley) on the two 688s
// carries the belt's pull (a = 0), the motor's weight (its middle) and the
// torque rod's reaction (at the ball, through the motor's bearings); the
// worst case adds them all
mot_w = mot_mass * 9.81;
tr_a = ta[1] + tr_ball[1];                       // the rod's plane (a)
fb_a = [(fb_out[0] + fb_out[1]) / 2, (fb_in[0] + fb_in[1]) / 2];   // the 688s' middles
mot_cg = mot_a + mot_len / 2;
function fb_loads(p, r) = let(s = fb_a[1] - fb_a[0])
   [(p * fb_a[1] + mot_w * (mot_cg - fb_a[1]) + r * (tr_a - fb_a[1])) / s,
    (p * -fb_a[0] + mot_w * (mot_cg - fb_a[0]) + r * (tr_a - fb_a[0])) / s];   // outer, inner
tr_force = t_peak / (ta_r / 1000);               // the rod at the peak
fb_roll = fb_loads(norm(pulls(roll_f, wrap_m)), tr_force);
fb_pitch = fb_loads(norm(pulls(pitch_f, 180)), tr_force);
fb_rest = fb_loads(norm(pulls(0, wrap_m)), 0);
// the motor's front bearing: its share of the weight and the rod's reaction
mot_b = [mot_a + mot_brg[0], mot_a + mot_brg[0] + mot_brg[1]];
mot_front = [for (t = [0, roll_hold / (eta * roll_ratio), t_peak]) let(r = t / (ta_r / 1000))
   r * (mot_b[1] - tr_a) / mot_brg[1] + mot_w * (mot_b[1] - mot_cg) / mot_brg[1]];   // at rest, holding roll, at the peak
mot_without = norm(pulls(roll_f, wrap_m)) * (mot_b[1] - 0) / mot_brg[1];   // a pulley on the shaft alone, the peak
fb_stub_sigma = 32 * max(fb_roll[0], fb_pitch[0]) * (pul_w / 2 + fb_gap + b688[2] / 2 - pul_w / 2) / (PI * pow(b688[0], 3));
// the tensioning screws carry the belt's whole pull along their mount's
// slide (pitch: both strands, along y; roll: at most all of it, along x)
ts_area = PI / 4 * (m5_washer[0] * m5_washer[0] - m5 * m5);   // under the washer
ts_force = [pulls(pitch_f, 180)[0], norm(pulls(roll_f, wrap_m))];
ts_bear = ts_force / ts_area;
// the plate's share of the pull at rest, along x, carried to the front
// arm by the strip, bent about z (the foot bolt's friction not counted)
rm_strip_sigma = fb_rest[1] * (rpl[1] - fa[1]) / (rs_h * pow(rs_x[1] - rs_x[0], 2) / 6);
fa_post_tau = ts_force[1] / ((fa_post[1] - fa_post[0]) * (fa_post_z[1] - fa_post_z[0]));   // the post on the bridge's face, in shear
echo(roll = [str("ratio ", roll_ratio, ":1"), str("peak ", roll_peak, " N.m"), str(roll_peak / grip_r * 1000, " N at the grips"),
             str("hold ", roll_hold, " N.m: ", i_roll_hold, " A"), str("motor turns ", 2 * 90 * roll_ratio / 360),
             str("belt centres ", rm_c), str(z_roll[0], "T wrap ", wrap_m, " deg, ", teeth_m, " teeth"), str("belt peak ", roll_belt_peak, " N")]);
echo(pitch = [str("radius ", r_pp, " mm"), str("peak ", pitch_peak, " N"), str("hold ", pitch_hold, " N: ", i_pitch_hold, " A"),
              str("motor turns ", travel / (z_pitch * htd)), str("belt peak ", pitch_belt_peak, " N"), str("belt ", pitch_belt_len, " mm")]);
echo(lean = [str(f_lean, " N at ", lean_l, " mm"), str("tube ", tube_sigma, " MPa, SF ", tube_yield / tube_sigma, ", deflection ", tube_defl),
             str("bearing ", brg_load, " N"), str("rear block up ", blk_up, " N, front block down ", blk_down, " N"),
             str("bar up ", bar_defl, " mm"), str("bridge ", bridge_sigma, " MPa")]);
echo(idler = [str(idl_load, " N on the idler"), str("608s ", idl_out, " / ", idl_in, " N"), str("wall behind the outer seat ", idl_tear, " MPa in shear")],
     idler_rod = idl_rod[1] - idl_rod[0]);
echo(tensioning_screws = [str("pitch ", ts_force[0], " N, ", ts_bear[0], " MPa"), str("roll ", ts_force[1], " N, ", ts_bear[1], " MPa, its post ", fa_post_tau, " MPa in shear")]);
echo(stops = [str("roll lug ", lug_force, " N"), str("60T screws ", screw_force, " N each")]);
echo(motor_bearings = [str("688s outer/inner: at rest ", fb_rest, " N, roll's peak ", fb_roll, " N, pitch's peak ", fb_pitch, " N"),
                       str("motor's front bearing at rest, holding roll, the peak: ", mot_front, " N (without the 688s ", mot_without, " N)"),
                       str("torque rod ", tr_force, " N at the peak"), str("stubs ", fb_stub, " mm, ", fb_stub_sigma, " MPa")]);
echo(fans = [str("2 x ", fan.x, " mm, 12 V, ", 2 * fan_i, " A")]);
echo(cables = [str("drag chain ", chain_links, " links (", chain_len, " mm) and two end links"),
               str("bend centre ", chain_yc(1), " to ", chain_yc(0)), str("riser ", riser), str("board ", board_at, " z ", board_z)]);
echo(cable_lengths = [str("roll motor's, motor to board ", round(path_len(roll_cable_pts()) + chain_links * chain_pitch + 2 * chain_end_l + path_len(roll_fixed_pts())), " mm"),
                      str("roll fan's lead ", round(path_len(roll_fan_pts())), " mm"), str("pitch fan's lead ", round(path_len(pitch_fan_pts())), " mm")]);
echo(tube_len = tube_len, car_y = [car_y0, car_y1], rails = [stop_f, stop_r], pm_y = pm_y, roll_motor = [rm_x, rm_z]);

// --- Checks ---
assert(roll_peak >= roll_target, "Roll too weak");
assert(pitch_peak >= pitch_target, "Pitch too weak");
assert(roll_belt_peak <= belt_ta && pitch_belt_peak <= belt_ta, "Belt overloaded");
assert(teeth_m >= tim_min, "Too few teeth in mesh on the roll motor's pulley");
assert(belt_t0 >= max(roll_f, pitch_f) / 2, "A belt's slack strand goes slack: more pretension");
// the motor pulleys' bearings and the floating motors
assert(max(concat(fb_roll, fb_pitch)) <= b688_c0 / 2, "Motor pulley's 688s overloaded");
assert(max(mot_front) <= mot_rad, "Motor's front bearing overloaded by its weight and the torque rod");
assert(fb_stub_sigma <= 150, "Stub bends too much");
assert(fb_shaft <= pul_w / 2 + pul_hub.y / 2 - 3, "Motor shaft does not reach under the pulley hub's grub screw");
assert(fb_shaft >= pul_w / 2 - 1 && fb_out[0] + fb_short >= -(pul_w / 2) - fb_gap - b688[2], "Stub not in the pulley or not in its 688");
assert(fb_short + fb_end - fb_nub.y >= 0.3 && fb_short <= 1 && fb_nub.x < b688[0] - 2, "Outer seat's nub: the stub's end not free, the 688 not on the stub, or the nub not on its flat end");
assert(fb_cap >= 0.7 && fb_lip >= 2 && fb_lip_d < b688[1] - 3 && fb_lip_d > b688[0] + 2, "688 seats: their far sides too thin, or their recesses wrong");
assert(ta[1] - mot_boss[1] >= fp[1] + 0.3, "Torque arm's boss hole: the motor's boss on the plate");
assert(ta_screw - (ta[1] - ta[0]) >= 4 && ta_screw - (ta[1] - ta[0]) <= 6, "Torque arm's screws: too little or too much in the motor's flange");   // MEASURE the thread's depth
assert(m4_head[1] + ta_gap <= ta_head[1] + 0.5 && ta_head[1] <= fp[1] - fb_in[1] + b688[2] - 1, "Torque arm's screw heads do not fit their pockets");
assert(ta_r - tr_w / 2 >= mot_sq / 2 + 2, "Torque rod's links rub on the motor");
assert(tr_rod + 2 * 3 <= tr_l, "Torque rod too long between its links");
// the roll mount: on the bridge, clear of the 60T, the stop screw and the belt
assert(rp_y + fb_arm_out == br_t, "Roll's front arm not on the front bridge");
assert(rpl[0] >= rp_hub[1] + 0.5, "Roll motor plate runs into the 60T's hub");
assert(rpl_x[0] - slot >= brg_ring / 2 + 3, "Roll motor plate runs into the back spacer");
assert(rm_z + fa_bridge_r <= case_h - wall - 2, "Roll's bridge hits the case's top");
assert(fa_push[0] - slot >= fa_post[1] + 2, "Roll's push lug runs into its post");
assert(ts[0] >= fa_push[0] + slot - fa_post[0] + ts_jam + 1, "Roll tensioning screw too short");
// the screw's head: in front of the 60T's front flange, out of the stop screw's sweep
assert(fa_push[2] + m5_head[0] / 2 <= rp_y - rp_teeth / 2 - rp_flange[0] - 0.2, "Roll tensioning screw's head hits the 60T");
assert(atan2(fa_push[0] - ts[0] - slot, -(fa_push[1] - shaft_z)) >= lug_a + 15 || norm([fa_push[0] - ts[0] - slot, fa_push[1] - shaft_z]) - m5_head[0] / 2 >= stop_pin_r + m5_head[0] / 2 + 1, "Roll tensioning screw's head in the stop screw's way");
assert(fa_post[1] - fa_post[0] - ts_pocket[1] - ts_washer[1] >= 8, "Roll tensioning post too thin behind the nut");
assert(fa_post_y >= fa_push[2] + ts_pocket[0] / cos(30) / 2 + 1, "Roll tensioning nut's pocket off its post");
assert(rs_x[0] >= rm_x + r_rm + belt_t + 1, "Roll mount's strip rubs on the belt");
assert(fa_cb + fa_bolt >= fa[1] - 0.5 && fa_cb + fa_bolt <= fa[1] + 1 && fa_cb <= br_t - 8, "Roll front arm's bolts: through their nuts, or too long");
for (b = fa_bolts) assert(norm(b - [rm_x, rm_z]) >= pul_flange_d[0] / 2 + m4_nut[0] / cos(30) / 2 + 1, "Roll front arm's bolts hit the pulley");
assert(rm_bolt.y - m4_nut[0] / cos(30) / 2 >= blk_ys[0] + blk.y + 1 && rm_bolt.y + m4_nut[0] / cos(30) / 2 <= blk_ys[1] - 1, "Roll mount's foot bolt over a block");
assert(rm_bolt.x - (m4_head[0] + 1) / 2 >= rs_foot + 1.5, "Roll mount's foot bolt off its foot");
assert(rm_bolt.x - slot - m4_nut[0] / cos(30) / 2 >= bar_dx - blk.x / 2 + 1 && rm_bolt.x + slot + m4_nut[0] / cos(30) / 2 <= bar_dx + blk.x / 2 - 0.3, "Roll mount's foot bolt's slot off the beam");
assert(rm_strip_sigma <= print_allow / 3, "Roll mount's strip bends too much under the plate's pull");   // the pretension, all the time
// the pitch mount: off the rail, clear of the case and the riser
assert(pm_y + pw_r + slot <= case_back - wall - 1, "Pitch's outer wall hits the case's back");
assert(pb_x + fb_arm_out - pw[0] >= 3, "Pitch's outer wall too thin");
assert(pm_anchor[0] - tr_w / 2 - slot >= riser[1][1] + 1 || pm_anchor[1] - tr_w / 2 >= shelf_z + shelf_t + 2, "Pitch torque rod runs into the riser");
assert(pm_top + 2 <= pf_z || pb_x + tr_a + tr_w / 2 + 2 <= pf.x - fan.x / 2, "Pitch mount's plate or its torque rod hits the pitch fan");
assert(ts[1] >= pm_y0 + slot - pt_y[0] + ts_jam + 1, "Pitch tensioning screw too short");
assert(pt_y[1] - pt_y[0] - ts_pocket[1] - ts_washer[1] >= 8, "Pitch tensioning block too thin behind the nut");
assert(pts[0] + ts_pocket[0] / cos(30) / 2 + 0.5 <= -bar_dx - bar.x / 2 && pts[0] - ts_pocket[0] / cos(30) / 2 - 1 >= pt[0], "Pitch tensioning nut's pocket off its block");
assert(shelf_pin[0] - shelf_pin[1] - 2 * slot - 0.2 >= 4.8 / 2, "Shelf's pin out of its tab");assert(tube_yield / tube_sigma >= 1.5, "Tube bends when the pilot leans on the wheel");
assert(brg_load <= brg_c0 / 1.5, "Tube bearings overloaded");
assert(blk_down <= blk_c0 / 2 && blk_up <= blk_c0 / 2, "Rail blocks overloaded");
assert(bridge_sigma <= print_allow, "Carriage bridges too weak where they reach the blocks");
assert(idl_out <= b608_c0 / 1.5, "Idler bearings overloaded");
assert(idl_tear <= print_allow / 3, "Idler block's bearing seats too weak");   // shear, along the layers
assert(max(ts_bear) <= print_allow, "Tensioning nuts press too hard on their pockets");   // compression
assert(idl_xo <= -bar_dx - bar.x / 2 && idl_xi - b608[2] >= -bar_dx + bar.x / 2, "Idler block does not span the bar");
assert(idl_xi + collar.y <= -(tube_od + 9) / 2 - 10, "Idler rod's collar near the tube");
assert(z_web >= 10, "Bridge webs too close to the desk");
assert(x_web - kw >= rp_flange_r + 3, "Keels run into the roll pulley");
assert(stop_r - stop_f == rail_len, "Rails do not match the travel and the carriage");
assert(blk_ys[0] + blk.y < cl[0] && cl[1] < blk_ys[1], "Clamp arm runs into the blocks over the rail");
// the 60T pulley between the bars and over the desk
assert(shaft_z - rp_flange_r >= 10, "Roll pulley too close to the desk");
assert(rp_flange_r + 3 <= bar_dx - blk.x / 2, "Roll pulley runs into the beams");
// the roll motor: over the right beam, clear of the bridge's bearing
// housing, the pitch motor and the case
assert(rm_z - mot_sq / 2 >= z_beam + 1, "Roll motor sits on the right beam");
assert(rm_x - mot_sq / 2 - slot >= brg.y / 2 + br_wall + 3, "Roll motor runs into the rear bridge");
assert(rm_x + mot_sq / 2 + slot + 2 <= case_x[1] - wall && bar_dx + blk.x / 2 + slot + 1 <= case_x[1] - wall, "Roll motor or its mount runs into the case");
assert(rm_z + mot_sq / 2 + 2 <= case_h - wall, "Roll motor runs into the case's top");
assert(pm_face + mot_len + mot_plug <= rm_x - mot_sq / 2 - 2, "The pitch motor's plugs are in the roll motor's way");
assert(car_y1 + rm_face + mot_len + mot_plug <= rf_y - 2, "The roll motor's plugs hit the roll fan");
// the roll belt's lower strand passes over the right beam
let(th = atan2(rm_z - shaft_z, rm_x), b = asin((pd(z_roll[1]) - pd(z_roll[0])) / 2 / rm_c), ph = th - (90 - b),
    p1 = [pd(z_roll[1]) / 2 * cos(ph), shaft_z + pd(z_roll[1]) / 2 * sin(ph)],
    p2 = [rm_x + r_rm * cos(ph), rm_z + r_rm * sin(ph)])
   for (x = [[x_web - kw, z_beam - keel_notch], [bar_dx - blk.x / 2, z_beam], [rs_foot, z_beam + rs_floor]]) assert(p1.y + (x[0] - p1.x) / (p2.x - p1.x) * (p2.y - p1.y) - belt_t >= x[1] + 3, "Roll belt rubs on the right beam, the keel or the roll mount's foot");
// pitch belt: outside the left beam, the clamp between idler and motor
assert(pb_x + belt_w / 2 + 1 <= -(bar_dx + blk.x / 2), "Pitch belt rubs on the left beam");
assert(car_y0 + cl[0] >= idl_y + pul_flange_d[1] / 2 + 3, "Clamp runs into the idler");
assert(car_y1 + cl[1] <= pm_y - pul_flange_d[1] / 2 - 3, "Clamp runs into the pitch motor's pulley");
assert(car_y1 + car_l <= pm_y - mot_sq / 2 - 2, "Carriage runs into the pitch motor");
assert(pm_plate[0] >= -bar_dx - bar.x / 2 && pm_face <= -bar_dx + bar.x / 2, "Pitch motor plate off the left bar");
assert(pb_x - pul_w / 2 - pul_hub.y - 3 >= case_x[0] + wall, "Idler runs into the case");
assert(case_tabs_side[1][1][1] + tab.x < arm_z, "Left seam tab hits the clamp arm");
assert(pb_back - arm_over >= 6, "Clamp arm too thin over the rail");
assert(clamp_bolt_x + m4 / 2 + 1 <= pb_x - belt_w / 2 && clamp_bolt_x - m4_head[0] / 2 >= arm_x, "Clamp bolts hit the belt");
assert(case_x[1] - wall - tab.x >= bar_dx + bar.x / 2 + 1, "Right seam tab runs into the bar");
assert(shaft_z + rp_flange_r + 2 <= case_h - wall - 10, "Roll pulley hits the case's top seam tabs");
assert(pm_y + mot_sq / 2 + 2 <= case_back - wall, "Pitch motor runs into the case's back");
assert(case_back + 12 <= bar_len, "Case's back tabs off the bars");
// fans: the pitch fan over its motor, in the back hood, clear of the roll
// motor; the roll fan behind the roll motor (tube all in), in the case,
// clear of the pitch motor and the pitch fan
assert(pf_z - fan_gap >= pb_z + mot_sq / 2, "Pitch fan sits on its motor");
assert(pf.y - fan.x / 2 >= case_split && pf.y + fan.x / 2 <= case_back - wall, "Pitch fan off the back hood's top");
assert(pf.x + fan.x / 2 + 2 <= rm_x - mot_sq / 2, "Pitch fan runs into the roll motor");
assert(pf.y - fan.x / 2 >= car_y1 + car_l + 2, "Pitch fan runs into the carriage");
assert(rf_y - fan_gap >= car_y1 + rm_face + mot_len, "Roll motor runs into its fan");
assert(rf.y + fan.x / 2 <= case_h - wall && rf.x + fan.x / 2 <= case_x[1] - wall, "Roll fan off the back wall");
assert(rf.x - fan.x / 2 >= pm_face + mot_len + 2 && rf.x - fan.x / 2 >= pf.x + fan.x / 2 + 2, "Roll fan runs into the pitch motor or fan");
assert(rf.x - fan.x / 2 >= bay_x[1] + 3 || rf.y - fan.x / 2 >= bay_panel_h + 3, "Roll fan over the bay's panel");
assert(fan_screw >= wall + fan.y + 3, "Fan screws too short");
// the fans' tie anchors: in the back hood, clear of the roll motor (all
// in, with its plugs and cables), the pitch fan, the board and the shelf
for (t = fan_ties) let(hx = t[2] == 0 ? 3 : 4, hy = t[2] == 0 ? 4 : 3) {
   assert(t.y - hy >= case_split + tab.y + 2, "Fan lead's tie anchor off the back hood");
   assert(t.x + hx + 3 <= rm_x - mot_sq / 2 || t.y - hy >= car_y1 + rm_face + mot_len + mot_plug + 3, "Fan lead's tie anchor in the roll motor's way");
   assert(t.y + hy + 2 <= pf.y - fan.x / 2 || t.x - hx >= pf.x + fan.x / 2 + 2 || t.x + hx <= pf.x - fan.x / 2 - 2, "Fan lead's tie anchor runs into the pitch fan");
   assert(t.y + hy + 2 <= rf_y, "Fan lead's tie anchor runs into the roll fan");
   assert(t.x - hx >= board_at.x + board.x + board_wire || t.y - hy >= board_at.y + board.y + 2 || case_h - wall - tie_anchor_h >= board_z + board.z + board_up + 2,
          "Fan lead's tie anchor over the board");
}
assert(vent_y[0] < vent_y[1] && vent_z[1] <= case_h - wall - 10, "Side vents do not fit");
// electronics and cables: the carrier between the carriage (all in) and
// the pitch motor, clear of the rear stop block, the riser and the
// chain's fixed end
assert(car_y1 + c_back <= pm_y - mot_sq / 2 - 3, "Carrier runs into the pitch motor");
assert(c_x[1] <= bar_dx - bar.x / 2 - 6 - 3, "Carrier runs into the rear stop block");
assert(c_x[0] >= riser[0][1] + 3, "Carrier runs into the riser");
assert(c_bottom(chain_xf - chain_out.y / 2) >= chain_out.x + 3, "Carrier runs over the chain's fixed run and its cables");
assert(c_bottom(ce_tongue[0][0]) >= tie_anchor_h + 3, "Carrier runs over the chain end's tongue");
assert(usb_ties[0] + tie.x / 2 + 3 <= usb_ties[1] - tie.x / 2 && usb_ties[1] + tie.x / 2 <= usb_c.y, "USB cable's ties off the saddle");
for (t = rm_ties) assert(t.y - tie.x / 2 - 3 >= c_bottom(t.x + 1 + tie.y + 5), "Roll motor cables' ties off the carrier");
assert(c_x[1] >= rm_x - mot_sq / 2 + 10, "The roll motor's cables do not reach the carrier");
assert(usb_r[0] >= 3.5 * cable_d && usb_r[1] >= 3 * cable_d, "USB cable bent too tight");
assert(usb_z1 + 10 <= usb_c.y && usb_v - usb_r[1] >= car_l - 2, "The USB cable's bends do not fit the carrier");
assert(usb_c.y + usb_r[0] - cable_d / 2 - 0.3 + cable_d + 1 <= shaft_z + (brg.y - 6) / 2 - 3, "Saddle's cheeks hit the bore");
// the chain under the carriage: under the roll belt, beside the carrier;
// its bend wide enough for the USB cable, the cables fit in it
assert(chain_out.x <= shaft_z - (pd(z_roll[1]) / 2 + belt_t - pld) - 2, "Drag chain rubs on the roll belt");
assert(chain_out.x <= z_web - 3, "Drag chain rubs on the carriage's webs");
assert(chain_xm + chain_out.y / 2 + 3.2 <= c_x[1] && chain_xm - chain_out.y / 2 >= c_x[0] + 2, "Chain's moving end off the carrier");
assert(chain_yc(0) >= car_y(1) + mov_end - 0.01 && chain_yc(1) <= chain_yf, "Drag chain too short");
assert(chain_r >= chain_usb_k * cable_d, "Drag chain bends the USB cable too tightly");
assert(PI / 4 * (cable_d * cable_d + 2 * mot_wire_d[0] * mot_wire_d[0] + 2 * mot_wire_d[1] * mot_wire_d[1]) <= chain_fill * chain_in.x * chain_in.y
       && cable_d + mot_wire_d[0] + 0.5 <= min(chain_in), "Cables do not fit the drag chain");
// its fixed run right of the moving one, under the carriage (the keels'
// and webs' bottoms over it), its end's mount on the right bar
assert(chain_xf + chain_out.y / 2 + 0.2 + 3 + 2 <= ce_bar - 3, "Chain's fixed end off its mount");
assert(ce_tongue[0][1] <= bar_dx - bar.x / 2 - 6 - 1 && ce_tie.x + 3 <= ce_tongue[0][1] && ce_tie.y + 4 <= ce_tongue[1][1], "Chain end's tongue runs into the rear stop block");
assert(ce_y[1] <= stop_r - 1, "Chain end's flange runs into the rear stop block");
assert(fixed_y - 6 >= car_y1 + c_back && fixed_y + 6 <= case_back - wall - 15, "The fixed cables' way across under the pitch motor");
// the bay and the riser: behind the carriage, in front of the pitch motor,
// under it at the back
assert(riser[1][0] >= car_y1 + car_l + 2, "Riser in the carriage's way");
assert(riser_groove >= tie_t + 0.2 && riser_groove <= 3 - 1.2, "Riser's tie grooves do not take the straps");
assert(riser[1][1] <= pm_y - mot_sq / 2 - 1, "Riser runs into the pitch motor");
assert(riser[0][0] >= bay_x[0] + 1 && riser[0][1] - riser[0][0] - 2 * riser_t >= 10, "Riser does not fit");
assert(bay_panel_h <= pb_z - mot_sq / 2 - 2, "Bay's panel runs into the pitch motor");
assert(ub_x - usbb.x / 2 - 2 >= bay_x[0] + 3 && yu_x + cable_d / 2 + 6.5 <= bay_x[1], "Cables off the bay's panel");
assert(ub_z0 + usbb.y + 2 <= bay_panel_h, "USB-B socket off the panel");
// the shelf: over the pitch belt, clear of the roll pulley and the
// bridges (45: their tops' half width), in the case, under its top
assert(shelf_z >= pb_z + r_pp + belt_t - pld + 2 && shelf_z >= pb_z + pul_flange_d[1] / 2 + 2, "Shelf sits on the pitch belt");
assert(-shelf_x[1] >= rp_flange_r + 3 && -shelf_x[1] >= 45 + 3, "Shelf runs into the roll pulley or the bridges");
assert(shelf_x[0] >= case_x[0] + wall + 1 && shelf_y[0] >= case_split + tab.y + 3, "Shelf runs into the case or its seam tabs");
assert(shelf_tab[0] >= pm_plate[0] && shelf_tab[1] <= pm_plate[0] + pm_plate[1], "Shelf's tab off the pitch motor plate");
assert(board_at.x >= shelf_x[0] + shelf_wall[0] + 1 && board_at.y >= shelf_y[0] + shelf_wall[0] + 1, "Board off the shelf");
assert(standoff >= board_under + 1, "Board's solder on the shelf");
assert(board_z + board.z + board_up <= case_h - wall - 3, "Board's parts hit the case's top");
assert(pf.y - fan.x / 2 >= riser[1][1] + 0.5, "Pitch fan over the shelf");
// tube and wheel
assert(shaft_z + rp_hub_d / 2 < br_top, "Hub over the bridge");
assert(car_y0 - (case_front + wall) >= 30, "Front blocks do not fit");
// the 60T's screws: their heads' seats in the hub, their ends in the tube's
// wall (none in the bore); the bushing's flange in front of the saddle
assert(screw_short > 0 && screw_short <= tube_wall - 1.2, "The 60T's screws: too little thread in the tube's wall, or in the bore");
assert(screw_seat >= tube_od / 2 + 4 && screw_seat <= rp_hub_d / 2 - 1, "The 60T's screws' heads do not seat in the hub");
assert(tube_end + bush_flange + 1 <= usb_y0, "Cable bushing runs into the saddle");
// bed
assert(case_x[1] - case_x[0] <= bed.x && case_d / 2 <= bed.y && case_h <= 255, "Case piece too big for the bed");
assert(bar_dx + blk.x / 2 - arm_x <= bed.x && car_l <= bed.y, "Carriage too big for the bed");
assert(shelf_x[1] - shelf_x[0] <= bed.x && riser[1][1] - shelf_y[0] <= bed.y, "Shelf too big for the bed");
assert(bay_x[1] - bay_x[0] <= bed.x && case_back - riser[1][0] + 1 <= bed.y, "Bay too big for the bed");

// --- Colours (views) ---
c_print = "#e07b39";
c_print2 = "#4f7cac";
c_case = [0.75, 0.77, 0.8, 0.35];
c_steel = "#b9c0c8";
c_alu = "#c3c9d0";
c_motor = "#2b2e33";
c_belt = "#1a1a1a";
c_rubber = "#222";

// ===== Helpers =====

// HTD 5M teeth of a pulley (2D): the grooves cut out of a disc
module htd_pulley_2d(z) {
   r = od(z) / 2;
   rg = 1.53;                // the groove's round bottom
   difference() {
      circle(r = r, $fn = 4 * z);
      for (i = [0 : z - 1]) rotate(i * 360 / z) {
         translate([r - tooth_h + rg, 0]) circle(r = rg, $fn = 16);
         translate([r - tooth_h + rg, -rg]) square([tooth_h, 2 * rg]);
      }
   }
}

// a cylinder along y from y0 to y1, its axis at x, z
module along_y(d, y0, y1, x = 0, z = shaft_z, fn = $fn) {
   translate([x, y0, z]) rotate([-90, 0, 0]) cylinder(d = d, h = y1 - y0, $fn = fn);
}
module along_x(d, x0, x1, y, z, fn = $fn) {
   translate([x0, y, z]) rotate([0, 90, 0]) cylinder(d = d, h = x1 - x0, $fn = fn);
}
// a hole along y with a hexagon nut trap at its far end
module nut_trap_z(af, h) { cylinder(d = af / cos(30), h = h, $fn = 6); }

// NEMA23 face holes, slotted along dir (2D, around the axis)
module nema_holes_2d(dir) {
   for (sx = [-1, 1], sz = [-1, 1])
      hull() for (s = [-slot, slot]) translate([sx, sz] * mot_holes / 2 + s * dir) circle(d = m5);
}
module nema_boss_2d(dir) {
   hull() for (s = [-slot, slot]) translate(s * dir) circle(d = mot_boss[0] + 1);
}

// ===== Carriage =====

// a bridge's profile (x, z): round the bearing, arms over the beams
module bridge_2d(front) {
   hull() {
      translate([0, shaft_z]) circle(d = brg.y + 2 * br_wall);
      translate([-45, z_blk]) square([front ? 90 : 75, br_top - z_blk]);
   }
   translate([-(bar_dx + blk.x / 2), z_blk]) square([2 * (bar_dx + blk.x / 2), beam_h]);
   // the front one reaches out behind the roll mount's front arm and its
   // tensioning post
   if (front) hull() {
      translate([rm_x, rm_z]) circle(r = fa_bridge_r);
      for (b = fa_bolts) translate(b) circle(r = 7);
      translate([bar_dx - blk.x / 2, z_blk]) square([blk.x, beam_h]);
      translate([35, z_blk]) square([10, br_top - z_blk]);
      translate([fa_post[0], fa_post_z[0]]) square([fa_post[1] - fa_post[0], fa_post_z[1] - fa_post_z[0]]);
   }
   // the web under the beams
   translate([-x_web, z_web]) square([2 * x_web, z_blk - z_web + 0.01]);
}

module carriage() {
   bx = bar_dx + blk.x / 2;
   difference() {
      union() {
         // beams over the blocks
         for (s = [-1, 1]) translate([s * bar_dx - blk.x / 2, 0, z_blk]) cube([blk.x, car_l, beam_h]);
         // bridges
         rotate([90, 0, 0]) translate([0, 0, -br_t]) linear_extrude(br_t) bridge_2d(true);
         translate([0, car_l, 0]) rotate([90, 0, 0]) linear_extrude(br_t) bridge_2d(false);
         // keels between the bridges inside the blocks, joined to the beams
         for (m = [0, 1]) mirror([m, 0, 0]) {
            translate([x_web - kw, 0, z_web]) cube([kw, car_l, z_blk - z_web + 0.01]);
            translate([x_web - kw, 0, z_blk]) cube([bar_dx - blk.x / 2 + 0.5 - (x_web - kw), car_l, beam_h]);
         }
         // the roll mount's tensioning post on the front bridge's back
         translate([fa_post[0], br_t - 0.01, fa_post_z[0]]) cube([fa_post[1] - fa_post[0], fa_post_y - br_t + 0.01, fa_post_z[1] - fa_post_z[0]]);
         // roll stop lugs on the front bridge's back, either side
         for (s = [-1, 1]) along_y(lug[0], br_t - 1, br_t + lug[1], s * stop_pin_r * sin(lug_a), shaft_z - stop_pin_r * cos(lug_a));
         // clamp arm on the left, under the beam to the rail
         // (between the blocks; over the rail it stays clear of it)
         translate([arm_x, cl[0], arm_z]) cube([arm_in - arm_x, cl[1] - cl[0], pb_back - arm_z]);
         translate([arm_x, cl[0], arm_over]) cube([-bar_dx + blk.x / 2 - arm_x, cl[1] - cl[0], pb_back - arm_over]);
         // the rear clamp's lug for the bolt heads is the arm itself
      }
      // tube and bearings
      along_y(brg.y - 6, -1, car_l + 1);
      along_y(brg.y + 0.1, br_t - brg.z, br_t + 1);
      along_y(brg.y + 0.1, car_l - br_t - 1, car_l - br_t + brg.z);
      // blocks' screws (M3 into the blocks), heads on the beams
      for (s = [-1, 1], y = blk_ys, i = [-1, 1], j = [-1, 1])
         translate([s * bar_dx + i * blk_holes.x / 2, y + blk.y / 2 + j * blk_holes.y / 2, z_blk - 1]) {
            cylinder(d = m3, h = 30);
            translate([0, 0, beam_h + 1 - 0.01]) cylinder(d = m3_head[0] + 1, h = 30);
         }
      // under the roll belt's lower strand: the right keel's top cut down
      translate([x_web - kw - 1, rp_y - belt_w / 2 - 2, z_beam - keel_notch]) cube([bar_dx - blk.x / 2 - (x_web - kw) + 1, belt_w + 4, keel_notch + 1]);
      // the clamps' tongues: a slot in the left beam's side
      translate([-bx - 0.3, cl[0] - 1, tongue_z - 0.3]) cube([tongue[0] + 0.6, cl[1] - cl[0] + 2, tongue[1] + 0.6]);
      // clamp bolts: M4, nut traps from below
      for (y = [cl[0] + 4, cl[0] + clamp_l - 4, cl[1] - clamp_l + 4, cl[1] - 4])
         translate([clamp_bolt_x, y, arm_z - 1]) {
            cylinder(d = m4, h = 30);
            nut_trap_z(m4_nut[0], m4_nut[1] + 1);
         }
      // the roll mount: its strip's M4 through the right beam (a nut trap
      // from below), its front arm's two M4 through the front bridge (heads
      // sunk in its front)
      hull() for (s = [-slot, slot]) translate([rm_bolt.x + s, rm_bolt.y, z_blk - 1]) cylinder(d = m4, h = 30);
      hull() for (s = [-slot, slot]) translate([rm_bolt.x + s, rm_bolt.y, z_blk - 1]) nut_trap_z(m4_nut[0], m4_nut[1] + 1);
      for (b = fa_bolts) {
         along_y(m4, -1, br_t + 1, b.x, b.y);
         along_y(m4_head[0] + 1, -1, fa_cb, b.x, b.y);
      }
      // the tensioning screw through the post, its nut's pocket in the
      // post's right side, the washer's seat under it
      along_x(m5, fa_post[0] - 1, fa_post[1] + 1, fa_push[2], fa_push[1]);
      along_x(ts_pocket[0] / cos(30), fa_post[1] - ts_pocket[1], fa_post[1] + 1, fa_push[2], fa_push[1], 6);
      along_x(ts_washer[0], fa_post[1] - ts_pocket[1] - ts_washer[1], fa_post[1] - ts_pocket[1] + 0.01, fa_push[2], fa_push[1]);
      // the cable carrier: M3 into the rear bridge's back
      for (h = carrier_holes) translate([h.x, car_l - 12, h.y]) rotate([-90, 0, 0]) cylinder(d = m3_pilot, h = 13);
   }
}

// ===== Roll pulley: printed 60T on the tube =====

module roll_pulley() {
   difference() {
      union() {
         along_y(rp_flange_r * 2, rp_y - rp_teeth / 2 - rp_flange[0], rp_y - rp_teeth / 2, fn = 120);
         translate([0, rp_y + rp_teeth / 2, shaft_z]) rotate([-90, 0, 0])
            cylinder(r1 = od(z_roll[1]) / 2 - tooth_h, r2 = rp_flange_r, h = rp_flange[0], $fn = 120);
         translate([0, rp_y - rp_teeth / 2, shaft_z]) rotate([-90, 0, 0]) linear_extrude(rp_teeth) htd_pulley_2d(z_roll[1]);
         along_y(rp_hub_d, rp_hub[0], rp_hub[1]);
      }
      along_y(tube_od + 0.3, rp_hub[0] - 1, rp_hub[1] + 1);
      // two M5 x 10 along x from either side, into threads in the tube's
      // wall, heads sunk (the hole guides the 4.2 mm drill through both
      // walls); nothing crosses the bore
      along_x(m5, -30, 30, rp_bolt_y, shaft_z);
      for (m = [0, 1]) mirror([m, 0, 0]) along_x(m5_head[0] + 0.5, screw_seat, 30, rp_bolt_y, shaft_z);
      // stop pin: M5 x 16 into the front flange, at the bottom
      along_y(m5_pilot, rp_y - rp_teeth / 2 - rp_flange[0] - 1, rp_y + 4, 0, shaft_z - stop_pin_r);
      // lightening
      for (a = [45 : 90 : 359]) translate([0, 0, shaft_z]) rotate([0, a, 0])
         along_y(12, rp_y - 20, rp_y + 20, 33, 0);
   }
}

// the bushing pressed into the tube's back end (turns with it): the USB
// cable on the axis in a round hole, a funnel in front, a slot to lay the
// cable in (the tube's wall closes it); its flange behind the tube's end
module cable_bush() {
   id = tube_od - 2 * tube_wall;
   hole = cable_d + 0.8;
   difference() {
      union() {
         along_y(id - 0.1, tube_end - bush_l, tube_end);
         along_y(tube_od - 1, tube_end, tube_end + bush_flange);
      }
      along_y(hole, tube_end - bush_l - 1, tube_end + bush_flange + 1, fn = 32);
      translate([0, tube_end - bush_l - 0.01, shaft_z]) rotate([-90, 0, 0]) cylinder(d1 = id - 3, d2 = hole, h = bush_l / 2, $fn = 32);
      translate([0, tube_end + bush_flange - 0.8, shaft_z]) rotate([-90, 0, 0]) cylinder(d1 = hole, d2 = hole + 1.6, h = 0.81, $fn = 32);
      translate([-(cable_d - 0.6) / 2, tube_end - bush_l - 1, shaft_z]) cube([cable_d - 0.6, bush_l + bush_flange + 2, tube_od]);
   }
}

// between the 60T's hub and the bearings' inner rings: the tube's axial
// load both ways
spacers = [[br_t, rp_hub[0]], [rp_hub[1], car_l - br_t]];
module spacer(s) {
   difference() {
      along_y(brg_ring, s[0], s[1]);
      along_y(tube_od + 0.4, s[0] - 1, s[1] + 1);
   }
}

// ===== Floating motors (fb_*, ta_*, tr_*) =====

// a motor's frame: its pulley's middle at the origin, the axis along +z
// (a, towards the motor), local x and y across it
module fb_roll() { translate([rm_x, rp_y, rm_z]) rotate([-90, 0, 0]) mirror([0, 1, 0]) children(); }   // x, z
module fb_pitch() { translate([pb_x, pm_y, pb_z]) rotate([90, 0, 90]) children(); }                  // y, z
// the torque rod's ends (local): on the arm, on the plate
fb_lug = [[-ta_r, 0], [0, ta_r]];                // roll, pitch
fb_anchor = [[-ta_r, -tr_l], [-tr_l, ta_r]];

// the outer 688's seat (local), open towards the pulley, closed behind
// with the recess for its inner ring and the nub on the axis
module fb_outer_cut() {
   translate([0, 0, fb_out[0]]) cylinder(d = b688[1] + 0.1, h = fb_out[1] - fb_out[0] + 5);
   difference() {
      translate([0, 0, fb_out[0] - fb_end]) cylinder(d = fb_lip_d, h = fb_end + 0.01);
      translate([0, 0, fb_out[0] - fb_end - 0.01]) cylinder(d = fb_nub.x, h = fb_nub.y + 0.01);
   }
}
// the inner 688's seat in the plate (local), its lip behind it, the torque
// arm's screw heads' pockets in the plate's back, the rod's anchor's stud
module fb_inner_cut(anchor) {
   translate([0, 0, fp[0] - 1]) cylinder(d = b688[1] + 0.1, h = fb_in[1] - fp[0] + 1);
   translate([0, 0, fb_in[1] - 0.01]) cylinder(d = fb_lip_d, h = fp[1] - fb_in[1] + 1);
   for (i = [-1, 1], j = [-1, 1]) translate([i * mot_holes / 2, j * mot_holes / 2, fp[1] - ta_head[1]]) cylinder(d = ta_head[0], h = ta_head[1] + 1);
   translate([each anchor, ta[1] - 8]) cylinder(d = m3_pilot, h = 9);
}
// the anchor's boss on the plate's back (local)
module fb_anchor_boss(anchor) { translate([each anchor, fp[1] - 0.01]) cylinder(d = 10, h = ta[1] - fp[1] + 0.01); }

// the torque arm (local, the roll's lug: the pitch's is the same part
// turned): a plate on the motor's face round its boss, four M4 into the
// flange's holes, heads to the front; the lug beside the motor, the ball
// stud from behind
module torque_arm_2d() {
   hull() {
      offset(r = 4) square(mot_sq - 2 - 8, center = true);
      translate([-ta_r, 0]) circle(r = tr_w / 2 + 1);
   }
}
module torque_arm() {
   difference() {
      translate([0, 0, ta[0]]) linear_extrude(ta[1] - ta[0]) torque_arm_2d();
      translate([0, 0, ta[0] - 1]) cylinder(d = mot_boss[0] + 1, h = ta[1] - ta[0] + 2);
      for (i = [-1, 1], j = [-1, 1]) translate([i * mot_holes / 2, j * mot_holes / 2, ta[0] - 1]) cylinder(d = m4, h = ta[1] - ta[0] + 2);
      translate([-ta_r, 0, ta[0] - 1]) cylinder(d = m3_pilot, h = ta[1] - ta[0] + 2);
   }
}
// the printed ring between the pulley's hub and the inner 688
module fb_ring() {
   difference() {
      translate([0, 0, fb_in[0] - fb_ring[2]]) cylinder(d = fb_ring[1], h = fb_ring[2]);
      translate([0, 0, fb_in[0] - fb_ring[2] - 1]) cylinder(d = fb_ring[0], h = fb_ring[2] + 2);
   }
}

// ===== Roll motor mount, on the right beam =====

// the front arm's outline (local, x and z offsets from the motor's axis):
// round the outer 688, its foot on the beam, the push lug, the bolts
module fa_2d() {
   hull() {
      circle(r = fa_r);
      translate([bar_dx - blk.x / 2 - rm_x, z_beam - rm_z]) square([blk.x, fa_pad]);
      translate([fa_push[0] - rm_x, fa_push[1] - rm_z - 5]) square([fa_r, 10]);
      for (b = fa_bolts) translate(b - [rm_x, rm_z]) circle(r = 6 + slot);
   }
}
// The roll motor mount: the front arm on the front bridge's back (two M4
// through the bridge into nuts in its back, slotted along x), the plate
// with the inner 688, the strip on the beam joining them (one M4 into a
// nut in the beam, slotted). It slides along x (the belt's tension): the
// screw in the bridge's post pushes its lug, the bolts clamp it.
// Printed lying on its right side
module roll_motor_mount() {
   difference() {
      union() {
         fb_roll() translate([0, 0, fb_arm_out]) linear_extrude(fb_out[1] - fb_arm_out) fa_2d();
         translate([rs_x[0], fa[0], z_beam]) cube([rs_x[1] - rs_x[0], rpl[1] - fa[0], rs_h]);
         translate([rs_foot, fa[0], z_beam]) cube([rs_x[1] - rs_foot, rpl[1] - fa[0], rs_floor]);
         translate([rpl_x[0], rpl[0], z_beam]) cube([rpl_x[1] - rpl_x[0], rpl[1] - rpl[0], rpl_top - z_beam]);
         fb_roll() fb_anchor_boss(fb_anchor[0]);
      }
      fb_roll() {
         fb_outer_cut();
         fb_inner_cut(fb_anchor[0]);
         // room for the pulley's hub and the ring in front of the plate
         translate([0, 0, fb_out[1] - 0.01]) cylinder(d = pul_flange_d[0] + 2, h = fp[0] - fb_out[1]);
      }
      // the front arm's bolts: slots along x, the nuts' pockets in its back
      for (b = fa_bolts) {
         hull() for (s = [-slot, slot]) along_y(m4, fa[0] - 1, fa[1] + 1, b.x + s, b.y);
         hull() for (s = [-slot, slot]) along_y(m4_nut[0] / cos(30) + 0.3, fa[1] - m4_nut[1] - 0.3, fa[1] + 1, b.x + s, b.y, 6);
      }
      // the strip's bolt into the beam, its head sunk in the strip
      translate([rm_bolt.x, rm_bolt.y, z_beam - 1]) cylinder(d = m4, h = rs_h + 2);
      translate([rm_bolt.x, rm_bolt.y, z_beam + rs_floor]) cylinder(d = m4_head[0] + 1, h = rs_h);
   }
}

// the pitch tensioning block on the left bar's outer side (two M5 into
// its slots), the screw along y in it against the pitch mount's pad
module pitch_tension_block() {
   difference() {
      translate([pt[0], pt_y[0], pt_z[0]]) cube([pt[1] - pt[0], pt_y[1] - pt_y[0], pt_z[1] - pt_z[0]]);
      translate([pts[0], pt_y[0] - 1, pts[1]]) rotate([-90, 0, 0]) cylinder(d = m5, h = pt_y[1] - pt_y[0] + 2);
      // the nut's pocket in its back, the washer's seat under it
      translate([pts[0], pt_y[1] - ts_pocket[1], pts[1]]) rotate([-90, 0, 0]) rotate(30)
         cylinder(d = ts_pocket[0] / cos(30), h = ts_pocket[1] + 1, $fn = 6);
      translate([pts[0], pt_y[1] - ts_pocket[1] - ts_washer[1], pts[1]]) rotate([-90, 0, 0])
         cylinder(d = ts_washer[0], h = ts_washer[1] + 0.01);
      for (z = [10, 30]) {
         along_x(m5, pt[0] - 1, pt[1] + 1, pt_y[0] + 6, z);
         along_x(m5_head[0] + 0.5, pt[0] - 1, pt[1] - 6, pt_y[0] + 6, z);
      }
   }
}

// ===== Fixed parts on the bars =====

// Pitch motor mount on the left bar's back end: a plate standing on the
// bar with the inner 688, an outer wall with the outer 688, a flange down
// the bar's side (4 M5 into its side slots, slotted along y: the mount
// slides along the bar, pushed back by the tensioning screw on its pad);
// its front is the left rear stop
module pitch_motor_mount() {
   bx = -bar_dx - bar.x / 2;              // the bar's outer side
   y0 = pm_y0;
   y1 = case_back - wall - 1 - slot;
   difference() {
      union() {
         translate([pm_plate[0], y0, z_rail]) cube([pm_plate[1], y1 - y0, pb_z + mot_sq / 2 + 3 - z_rail]);
         // the plate up over the rod's anchor
         translate([pm_plate[0], pm_anchor[0] - 8, z_rail]) cube([pm_plate[1], y1 - pm_anchor[0] + 8, pm_top - z_rail]);
         translate([bx - 6, y0, 5]) cube([6, y1 - y0, z_rail + 6 - 5]);
         translate([bx - 6, y0, z_rail]) cube([pm_plate[0] - bx + 6, y1 - y0, 6]);
         // the tensioning screw's pad on its front
         translate([pts[0] - 5, y0, pts[1] - 8]) cube([bx - pts[0] + 5, 10, 16]);
         // gussets outside, clear of the pulley
         for (y = [y0, y1 - 6]) translate([bx - 6, y, z_rail + 6])
            rotate([90, 0, 0]) translate([0, 0, -6]) linear_extrude(6)
               polygon([[0, 0], [pm_plate[0] - bx + 6, 0], [pm_plate[0] - bx + 6, 45]]);
         // the outer wall outside the pulley on the base reaching out under it
         translate([pw[0], y0, z_rail]) cube([bx - 6 - pw[0] + 0.01, y1 - y0, 6]);
         translate([pw[0], 0, 0]) rotate([90, 0, 90]) linear_extrude(pw[1] - pw[0]) hull() {
            translate([pm_y, pb_z]) circle(r = pw_r);
            translate([y0, pb_z - 9]) square([pm_y - y0, 18]);
            translate([y0, z_rail]) square([y1 - y0, 6]);
         }
         fb_pitch() fb_anchor_boss(fb_anchor[1]);
      }
      fb_pitch() {
         fb_outer_cut();
         fb_inner_cut(fb_anchor[1]);
         translate([0, 0, fb_out[1] - 0.01]) cylinder(d = pul_flange_d[1] + 2, h = fp[0] - fb_out[1]);
      }
      for (y = [y0 + 18, y1 - 12], z = [10, 30])
         hull() for (s = [-slot, slot]) translate([bx - 7, y + s, z]) rotate([0, 90, 0]) cylinder(d = m5, h = 10);
      // the shelf's pin: an M3 grub screw into the plate's front
      translate([(shelf_tab[0] + shelf_tab[1]) / 2, y0 - 1, shelf_screw_z]) rotate([-90, 0, 0]) cylinder(d = m3_pilot, h = shelf_pin[1] + 1);
   }
}

// Idler block on the left bar's front end, reaching in over the free
// space between the bars: a 608 in each end, the 8 mm rod out to the idler
// pulley; flanges down both sides of the bar (M5 into the side slots); its
// back is the left front stop. Printed upside down: the belt's pull runs
// along the layers
module idler_block() {
   bx = -bar_dx;
   y0 = case_front + wall + 1;
   difference() {
      union() {
         translate([idl_xo, y0, z_rail]) cube([idl_xi - idl_xo, stop_f - y0, idl_top - z_rail]);
         for (s = [-1, 1]) translate([bx + s * (bar.x / 2 + 3) - 3, y0, 5]) cube([6, stop_f - y0, z_rail + 10 - 5]);
      }
      along_x(rod_d + 0.5, idl_xo - 1, idl_xi + 1, idl_y, pb_z);
      along_x(b608[1] + 0.1, idl_xo - 1, idl_xo + b608[2], idl_y, pb_z);
      along_x(b608[1] + 0.1, idl_xi - b608[2], idl_xi + 1, idl_y, pb_z);
      for (s = [-1, 1], y = [y0 + 7, stop_f - 7])
         translate([bx + s * (bar.x / 2 + 3), y, 10]) rotate([0, 90, 0]) cylinder(d = m5, h = 12, center = true);
   }
}

// Stop block on the right bar (front and back): flanges down both sides
module stop_block() {
   difference() {
      union() {
         translate([-bar.x / 2, 0, z_rail]) cube([bar.x, 20, z_beam - z_rail]);
         for (s = [-1, 1]) translate([s * (bar.x / 2 + 3) - 3, 0, 5]) cube([6, 20, z_beam - 5]);
      }
      for (s = [-1, 1]) translate([s * (bar.x / 2 + 3), 10, 20]) rotate([0, 90, 0]) cylinder(d = m5, h = 12, center = true);
   }
}

// Belt clamp plate: on the lower strand, teeth into the belt's teeth,
// two M4 on the outside, its tongue into the left beam's slot
module clamp() {
   bx = -bar_dx - blk.x / 2;
   z0 = pb_low + pld;                      // on the belt's tooth roots
   difference() {
      union() {
         translate([arm_x, 0, z0]) cube([bx - arm_x, clamp_l, clamp_t]);
         translate([bx - 0.01, 0, tongue_z]) cube([tongue[0], clamp_l, tongue[1]]);
      }
      // grooves for the belt's teeth
      for (i = [0 : 2]) translate([pb_x - belt_w / 2 - 0.5, 2.5 + i * htd + 2.5 - 1.6, z0 - 1]) cube([belt_w + 1, 3.2, tooth_h + 1.2]);
      for (y = [4, clamp_l - 4]) translate([clamp_bolt_x, y, z0 - 1]) cylinder(d = m4, h = 30);
   }
}

// ===== Electronics and cables =====

// a cable tie anchor on a floor: the tie goes through its tunnel (along x)
// and round the cable lying beside it
module tie_anchor() {
   difference() {
      translate([-3, -4, 0]) cube([6, 8, tie_anchor_h]);
      translate([-4, -tie.x / 2, 1.5]) cube([8, tie.x, tie.y]);
   }
}
// a pair of tie slots (2D) either side of a cable w wide at x, z
module tie_slots_2d(x, z, w = cable_d) {
   for (s = [-1, 1]) translate([x + s * (w / 2 + 1 + tie.y / 2) - tie.y / 2, z - tie.x / 2]) square([tie.y, tie.x]);
}

// --- Carrier: on the rear bridge's back, moves with the carriage ---

// what the yoke's USB cable lies on (2D, y and z): a quarter circle out
// of the tube's end, then straight down the carrier's back
module usb_saddle_2d() {
   rest = usb_r[0] - cable_d / 2 - 0.3;
   translate(usb_c) intersection() { circle(r = rest, $fn = 96); square(rest); }
   translate([car_l, usb_z1]) square([usb_c.x + rest - car_l, usb_c.y - usb_z1 + 0.01]);
}
// where the carrier may be (2D, y and z): in front of the bridge's back
// only in its bore (the nose's underside at 45 degrees), its bottom at 45
// degrees behind the plate (printed upright)
module carrier_room_2d() {
   polygon([[car_l, usb_z1], [car_l + c_t, usb_z1], [car_l + c_t + 40, usb_z1 + 40], [car_l + c_t + 40, 120],
            [tube_end + 2, 120], [tube_end + 2, bore_b + 2 + car_l - tube_end - 2], [car_l, bore_b + 2]]);
}
// the plate on the bridge's back (2D, x and z), the window the cables go
// through into the chain; its underside c_z0 over the desk, sloping up
// over the chain's fixed run (the fixed cables pass under it)
module carrier_plate_2d() {
   difference() {
      polygon([[c_x[0], c_z0], [c_slope_x, c_z0], [c_x[1], c_bottom(c_x[1])], [c_x[1], 62], [36, 62], [30, 56], [30, usb_c.y], [c_x[0], usb_c.y]]);
      translate([chain_xm - cable_d / 2 - 3, -1]) square([cable_d + 6, usb_z1 + 3]);
   }
}
module carrier() {
   cw = cable_d / 2 + 2.5;                         // the saddle's cheeks
   difference() {
      union() {
         translate([0, car_l, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(c_t) carrier_plate_2d();
         translate([-cw, 0, 0]) rotate([90, 0, 90]) linear_extrude(2 * cw) intersection() {
            offset(r = cable_d + 1) usb_saddle_2d();
            carrier_room_2d();
         }
         // the chain's moving end link is screwed onto this tab
         translate([chain_xm + chain_out.y / 2 + 0.2, mov_end - 1, c_z0]) cube([3, car_l + c_t - mov_end + 1, chain_out.x - 0.5 - c_z0]);
      }
      // the cable's groove
      translate([-(cable_d / 2 + 0.4), 0, 0]) rotate([90, 0, 90]) linear_extrude(cable_d + 0.8) difference() {
         offset(r = cable_d + 2) usb_saddle_2d();
         usb_saddle_2d();
      }
      // screws into the bridge, ties for the USB cable (round the saddle)
      // and the roll motor's cables
      for (h = carrier_holes) translate([h.x, car_l - 1, h.y]) rotate([-90, 0, 0]) cylinder(d = m3, h = c_t + 10);
      translate([0, car_l - 1, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(c_t + 2) {
         for (z = usb_ties) tie_slots_2d(0, z, 2 * cw);
         for (t = rm_ties) tie_slots_2d(t.x, t.y, 10);
      }
      // the chain end link's screws
      for (h = chain_end_holes) translate([chain_xm, car_l - h, chain_z]) rotate([0, 90, 0]) cylinder(d = m3, h = 20);
   }
}

// --- Bay: between the bars at the back, on the left bar ---

module bay() {
   yb = case_back - wall;                          // the panel's inside
   difference() {
      union() {
         // floor: under the riser, along the left bar, along the panel
         translate([bay_x[0], riser[1][0], 0]) cube([riser[0][1] + 4 - bay_x[0], yb - riser[1][0], bay_floor_t]);
         translate([bay_x[0], yb - 24, 0]) cube([bay_x[1] - bay_x[0], 24, bay_floor_t]);
         // flange on the left bar's inner side
         translate([bay_x[0], riser[1][0], 0]) cube([3, yb - 2 - riser[1][0], 24]);
         // riser: a channel open at the back (the pitch motor closes it)
         translate([riser[0][0], riser[1][0], 0]) cube([riser[0][1] - riser[0][0], 3, shelf_z]);
         for (x = [riser[0][0], riser[0][1] - riser_t]) translate([x, riser[1][0], 0]) cube([riser_t, riser[1][1] - riser[1][0], shelf_z]);
         // panel, the USB-B socket's cradle, tie anchors
         translate([bay_x[0], yb, 0]) cube([bay_x[1] - bay_x[0], wall, bay_panel_h]);
         translate([ub_x - usbb.x / 2 - 2, yb - usbb.z - 2, 0]) cube([usbb.x + 4, usbb.z + 2, ub_z0 + usbb.y - 2]);
         translate([psu_x + psu_d / 2 + 3.5, yb - 12, 0]) tie_anchor();
         translate([yu_x + cable_d / 2 + 3.5, yb - 12, 0]) tie_anchor();
         translate([riser[0][1] - riser_t - 4, riser[1][1] + 14, 0]) tie_anchor();
      }
      // the socket: through the panel, its body in the cradle, open at the
      // top, a tie under it round the cradle
      translate([ub_x - usbb.x / 2 - 0.2, yb - usbb.z, ub_z0]) cube([usbb.x + 0.4, usbb.z + wall + 1, usbb.y + 20]);
      translate([ub_x - usbb.x / 2 - 3, yb - usbb.z / 2 - tie.x / 2, ub_z0 - 2.2]) cube([usbb.x + 6, tie.x, tie.y]);
      // the cables' slots, open at the bottom (laid in from below)
      translate([psu_x - psu_d / 2 - 0.3, yb - 1, -1]) cube([psu_d + 0.6, wall + 2, bay_floor_t + psu_d + 1.5]);
      translate([yu_x - cable_d / 2 - 0.3, yb - 1, -1]) cube([cable_d + 0.6, wall + 2, bay_floor_t + cable_d + 1.5]);
      // air out over the cables
      for (x = [psu_x - 8 : 6 : yu_x + 4]) translate([x - 1.5, yb - 1, 20]) cube([3, wall + 2, bay_panel_h - 24]);
      // M5 into T-nuts in the bar's lower inner slot
      for (y = [riser[1][0] + 25, yb - 15]) translate([bay_x[0] - 1, y, 10]) rotate([0, 90, 0]) cylinder(d = m5, h = 10);
      // the shelf's M3 into the riser's walls
      for (x = [riser[0][0], riser[0][1] - riser_t]) translate([x + riser_t / 2, (riser[1][0] + 3 + riser[1][1]) / 2, shelf_z - 12]) cylinder(d = m3_pilot, h = 13);
      // ties up the riser's front: their straps in grooves in its face
      // (the carriage comes within 3 mm of it), their heads inside
      for (z = riser_ties) {
         translate([0, riser[1][0] - 1, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(5)
            tie_slots_2d((riser[0][0] + riser[0][1]) / 2, z, riser_tie_w);
         translate([(riser[0][0] + riser[0][1]) / 2 - riser_tie_w / 2 - 2 - tie.y, riser[1][0] - 1, z - tie.x / 2])
            cube([riser_tie_w + 4 + 2 * tie.y, 1 + riser_groove, tie.x]);
      }
   }
}

// --- Chain end: the drag chain's fixed end on the right bar ---

module chain_end() {
   tx = chain_xf + chain_out.y / 2 + 0.2;          // the fixed run's outer side, the tab
   difference() {
      union() {
         // flange on the bar's inner side, floor, the end link's tab
         translate([ce_bar - 3, ce_y[0], 0]) cube([3, ce_y[1] - ce_y[0], bar.y / 2]);
         translate([tx, ce_y[0], 0]) cube([ce_bar - tx, ce_y[1] - ce_y[0], 3]);
         translate([tx, chain_yf - 1, 0]) cube([3, chain_end_l + 2, chain_out.x - 0.5]);
         // the tongue back under the carrier, the fixed cables' tie anchor
         translate([ce_tongue[0][0], ce_tongue[1][0] - 1, 0]) cube([ce_tongue[0][1] - ce_tongue[0][0], ce_tongue[1][1] - ce_tongue[1][0] + 1, 3]);
         translate([ce_tie.x, ce_tie.y, 0]) tie_anchor();
      }
      // M5 into T-nuts in the bar's lower inner slot
      for (y = [ce_y[0] + 7, ce_y[1] - 7]) translate([ce_bar - 4, y, bar.y / 4]) rotate([0, 90, 0]) cylinder(d = m5, h = 10);
      // the end link's screws
      for (h = chain_end_holes) translate([tx - 1, chain_yf + chain_end_l - h, chain_z]) rotate([0, 90, 0]) cylinder(d = m3, h = 10);
   }
}

// --- Shelf: the board, over the pitch belt, on the riser and the pitch
// motor mount ---

module shelf() {
   z1 = shelf_z + shelf_t;
   difference() {
      union() {
         translate([shelf_x[0], shelf_y[0], shelf_z]) cube([shelf_x[1] - shelf_x[0], shelf_y[1] - shelf_y[0], shelf_t]);
         // over the riser
         translate([riser[0][0], shelf_y[1] - 10, shelf_z]) cube([riser[0][1] - riser[0][0], riser[1][1] - shelf_y[1] + 10, shelf_t]);
         // walls: left, right, front
         translate([shelf_x[0], shelf_y[0], z1]) cube([shelf_wall[0], shelf_y[1] - shelf_y[0], shelf_wall[1]]);
         translate([shelf_x[1] - shelf_wall[0], shelf_y[0], z1]) cube([shelf_wall[0], shelf_y[1] - shelf_y[0], shelf_wall[1]]);
         translate([shelf_x[0], shelf_y[0], z1]) cube([shelf_x[1] - shelf_x[0], shelf_wall[0], shelf_wall[1]]);
         // tab up the pitch motor plate's front
         translate([shelf_tab[0], stop_r - 5, shelf_z]) cube([shelf_tab[1] - shelf_tab[0], 4.8, shelf_screw_z + 5 - shelf_z]);
         // standoffs
         for (p = board_holes()) translate([p.x, p.y, z1 - 0.01]) cylinder(d = 7, h = standoff + 0.01);
      }
      for (p = board_holes()) translate([p.x, p.y, z1 + 1]) cylinder(d = m25_pilot, h = standoff);
      // the cables up out of the riser
      translate([riser[0][0] + riser_t, riser[1][0] + 3, shelf_z - 1]) cube([riser[0][1] - riser[0][0] - 2 * riser_t, 20, shelf_t + 2]);
      for (x = [riser[0][0], riser[0][1] - riser_t]) translate([x + riser_t / 2, (riser[1][0] + 3 + riser[1][1]) / 2, shelf_z - 1]) cylinder(d = m3, h = shelf_t + 2);
      translate([(shelf_tab[0] + shelf_tab[1]) / 2, stop_r - 6, shelf_screw_z]) rotate([-90, 0, 0]) cylinder(d = m3 + 0.1, h = 10);   // the pin
      // ties along the walls
      for (y = [shelf_y[0] + 20, shelf_y[0] + 50]) translate([shelf_x[0] + shelf_wall[0] + 3, y, shelf_z - 1]) {
         cube([tie.y, tie.x, shelf_t + 2]);
         translate([0, 0, 0]) translate([8, 0, 0]) cube([tie.y, tie.x, shelf_t + 2]);
      }
   }
}
// the board's holes on the shelf (x, y)
function board_holes() = [for (i = [-1, 1], j = [-1, 1])
   [board_at.x + (board.x + i * board_hole_pitch.x) / 2, board_at.y + (board.y + j * board_hole_pitch.y) / 2]];

// ===== Case: two hoods, front and back, open at the bottom =====

// a fan's grille and screw holes (2D, its middle at the origin): slots
// along the local y
module fan_grille_2d() {
   intersection() {
      circle(d = fan_grille);
      for (x = [-fan_grille / 2 : 5 : fan_grille / 2]) translate([x - 1.5, -fan_grille / 2]) square([3, fan_grille]);
   }
   for (i = [-1, 1], j = [-1, 1]) translate([i, j] * fan_holes / 2) circle(d = m3);
}
// the side slots (2D in y, z)
module vents_2d() {
   for (y = [vent_y[0] : vent.y : vent_y[1]]) translate([y, vent_z[0]]) square([vent.x, vent_z[1] - vent_z[0]]);
}

case_tabs_side = [[case_x[0] + wall, [95, 120]], [case_x[0] + wall, [10, 30]], [case_x[1] - wall, [10, 40]]];
case_tabs_top = [-90, -10];
tab = [8, 8];                // seam tabs: out of the wall, along y
module case_box(y0, y1) {
   difference() {
      translate([case_x[0], y0, 0]) cube([case_x[1] - case_x[0], y1 - y0, case_h]);
      translate([case_x[0] + wall, y0 - 1, -1]) cube([case_x[1] - case_x[0] - 2 * wall, y1 - y0 + 2, case_h - wall + 1]);
   }
}
// the tabs at the seam (M3 through both), d along y: -1 front hood, 1 back
module case_seam_tabs(d) {
   y = d < 0 ? case_split - tab.y : case_split;
   for (t = case_tabs_side) let(s = t[0] < 0 ? 1 : -1) hull() {
      translate([t[0] + (s > 0 ? 0 : -tab.x), y, t[1][0]]) cube([tab.x, tab.y, t[1][1] - t[1][0]]);
      translate([t[0] + (s > 0 ? 0 : -0.01), y, t[1][1]]) cube([0.01, tab.y, tab.x]);      // chamfer, printed top down
   }
   for (x = case_tabs_top) translate([x - 6, y, case_h - wall - 10]) cube([12, tab.y, 10]);
}
module case_seam_holes() {
   for (t = case_tabs_side) let(s = t[0] < 0 ? 1 : -1)
      translate([t[0] + s * tab.x / 2, case_split - 10, (t[1][0] + t[1][1]) / 2]) rotate([-90, 0, 0]) cylinder(d = m3, h = 20);
   for (x = case_tabs_top) translate([x, case_split - 10, case_h - wall - 5]) rotate([-90, 0, 0]) cylinder(d = m3, h = 20);
}
// a wall's notches over the bars, and outside tabs onto the bars' tops
module case_bar_tabs(yw, d) {
   for (s = [-1, 1]) translate([s * bar_dx - bar.x / 2 - 2, d < 0 ? yw - 12 : yw, z_rail])
      difference() {
         cube([bar.x + 4, 12, 6]);
         translate([bar.x / 2 + 2, 6, -1]) cylinder(d = m5, h = 10);
      }
}
module case_notches(y0, y1) {
   for (s = [-1, 1]) translate([s * bar_dx - bar.x / 2 - 0.5, y0 - 1, -1]) cube([bar.x + 1, y1 - y0 + 2, z_rail + 1.5]);
}

module case_front_hood() {
   difference() {
      union() {
         case_box(case_front, case_split);
         translate([case_x[0], case_front, 0]) cube([case_x[1] - case_x[0], wall, case_h]);
         case_seam_tabs(-1);
         case_bar_tabs(case_front, -1);
      }
      case_notches(case_front, case_front + wall);
      along_y(tube_od + 9, case_front - 1, case_front + wall + 1);
      // air out of the sides (slots along z: printed upright)
      for (x = [case_x[0] - 1, case_x[1] - wall - 1]) translate([x, 0, 0]) rotate([90, 0, 90])
         linear_extrude(wall + 2) vents_2d();
      case_seam_holes();
   }
}

module case_back_hood() {
   difference() {
      union() {
         case_box(case_split, case_back);
         translate([case_x[0], case_back - wall, 0]) cube([case_x[1] - case_x[0], wall, case_h]);
         case_seam_tabs(1);
         // tie anchors for the fans' leads, hanging from the top
         for (t = fan_ties) translate([t.x, t.y, case_h - wall + 0.01]) mirror([0, 0, 1]) rotate(t[2]) tie_anchor();
         case_bar_tabs(case_back, 1);
      }
      case_notches(case_back - wall, case_back);
      // the bay's panel (the cables in)
      translate([bay_x[0] - 0.5, case_back - wall - 1, -1]) cube([bay_x[1] - bay_x[0] + 1, wall + 2, bay_panel_h + 1.5]);
      // the fans' grilles: the pitch fan's in the top, the roll fan's in
      // the back wall (slots along z)
      translate([pf.x, pf.y, case_h - wall - 1]) linear_extrude(wall + 2) fan_grille_2d();
      translate([rf.x, case_back + 1, rf.y]) rotate([90, 0, 0]) linear_extrude(wall + 2) fan_grille_2d();
      case_seam_holes();
   }
}

// ===== Bought parts, view only =====

module motor_part(len = mot_len) {
   // face at the origin, the shaft along -z, the body along +z
   color(c_motor) {
      translate([-mot_sq / 2, -mot_sq / 2, 0]) cube([mot_sq, mot_sq, len]);
   }
   color(c_steel) {
      translate([0, 0, -mot_boss[1]]) cylinder(d = mot_boss[0], h = mot_boss[1]);
      translate([0, 0, -mot_shaft[1]]) cylinder(d = mot_shaft[0], h = mot_shaft[1]);
   }
}
// a bought pulley, its middle at the origin, axis along z, the hub towards +z (hub = 1) or -z
module pulley_part(z, fd, hub = 1) {
   color(c_alu) {
      translate([0, 0, -pul_w / 2 + 1]) linear_extrude(pul_w - 2) htd_pulley_2d(z);
      for (s = [-1, 1]) translate([0, 0, s * (pul_w / 2 - 0.5) - 0.5]) cylinder(d = fd, h = 1);
      translate([0, 0, hub > 0 ? pul_w / 2 : -pul_w / 2 - pul_hub.y]) cylinder(d = pul_hub.x, h = pul_hub.y);
   }
}
// a closed belt round two circles (2D), pitch radii, t thick outside
module belt_loop_2d(c1, r1, c2, r2) {
   difference() {
      hull() { translate(c1) circle(r = r1 + 1.2); translate(c2) circle(r = r2 + 1.2); }
      hull() { translate(c1) circle(r = r1 - 2); translate(c2) circle(r = r2 - 2); }
   }
}

module bars_part() {
   for (s = [-1, 1]) color(c_alu) translate([s * bar_dx - bar.x / 2, 0, 0]) difference() {
      cube([bar.x, bar_len, bar.y]);
      for (z = [10, 30], x = [-1, bar.x - 1]) translate([x, -1, z - 3]) cube([2, bar_len + 2, 6]);
      translate([bar.x / 2 - 3, -1, bar.y - 1]) cube([6, bar_len + 2, 2]);
   }
}
module rails_part() {
   for (s = [-1, 1]) color(c_steel) translate([s * bar_dx - rail.x / 2, stop_f, z_rail]) cube([rail.x, rail_len, rail.y]);
}
module blocks_part(cy) {
   for (s = [-1, 1], y = blk_ys) color("#8a9099")
      translate([s * bar_dx - blk.x / 2, cy + y, z_rail + 3]) cube([blk.x, blk.y, blk.z - 3]);
}
module bearings_part(cy) {
   color(c_steel) for (y = [br_t - brg.z, car_l - br_t]) difference() {
      along_y(brg.y, cy + y, cy + y + brg.z);
      along_y(brg.x, cy + y - 1, cy + y + brg.z + 1);
   }
}
// the tube (the frame shows yoke.scad's wheel on it)
module tube_part(cy) {
   color(c_steel) difference() {
      along_y(tube_od, cy + tube_end - tube_len, cy + tube_end);
      along_y(tube_od - 2 * tube_wall, cy + tube_end - tube_len - 1, cy + tube_end + 1);
   }
}

// the VPforce board on the shelf, its terminal block on the +x edge,
// the fan headers on the +y edge
module board_part() {
   translate([board_at.x, board_at.y, board_z]) {
      color("#2f4a2c") difference() {
         cube(board);
         for (p = board_holes()) translate([p.x - board_at.x, p.y - board_at.y, -1]) cylinder(d = m25, h = 5);
      }
      color("#1f6b3a") translate([board.x - 10, 10, board.z]) cube([9, board.y - 20, board_plug_h]);
      color("#eeeeee") for (x = [14, 26]) translate([x, board.y - 7, board.z]) cube([8, 6, board_plug_h - 2]);
      color("#eeeeee") translate([1, 12, board.z]) cube([6, 9, board_plug_h - 2]);
      color("#222") translate([board.x / 2 - 4, board.y - 22, board.z]) cylinder(d = 12, h = 9);
   }
}
// the drag chain lying on its side, the tube at pos
module chain_part(pos) {
   ym = chain_ym(pos);
   yc = chain_yc(pos);
   h = chain_out.y;
   color("#3b3f45") {
      translate([chain_xf - h / 2, yc, 0]) cube([h, chain_yf + chain_end_l - yc, chain_out.x]);
      translate([chain_xm - h / 2, yc, 0]) cube([h, ym + chain_end_l - yc, chain_out.x]);
      translate([(chain_xm + chain_xf) / 2, yc, 0]) linear_extrude(chain_out.x) intersection() {
         difference() { circle(r = chain_r + h / 2); circle(r = chain_r - h / 2); }
         translate([-50, -50]) square([100, 50]);
      }
   }
}
// a cable along points
module cable(pts, d = cable_d) {
   for (i = [0 : len(pts) - 2]) hull() { translate(pts[i]) sphere(d = d, $fn = 12); translate(pts[i + 1]) sphere(d = d, $fn = 12); }
}
// a path's length
function path_len(p) = len(p) < 2 ? 0 : sum_list([for (i = [0 : len(p) - 2]) norm(p[i + 1] - p[i])]);
function sum_list(v, i = 0) = i >= len(v) ? 0 : v[i] + sum_list(v, i + 1);
// the cables' ways (they draw the views and give the lengths): the roll
// motor's from its back down the carrier into the chain (carriage
// coordinates), from the chain's fixed end back under the carrier, across
// under the pitch motor, up the riser to the terminals; the wheel's USB
// cable from the fixed end to its slot, over the frame's rear rail
function riser_x() = (riser[0][0] + riser[0][1]) / 2;
function riser_y() = (riser[1][0] + 3 + riser[1][1]) / 2;
function terminals() = [board_at.x + board.x + 6, board_at.y + 30, board_z + 6];
function roll_cable_pts() = [[rm_x - 12, rm_face + mot_len + 4, rm_z - 8], [rm_x - 12, rm_face + mot_len + 10, rm_z - 20],
   [rm_ties[0].x, car_l + c_t + 3, rm_ties[0].y], [rm_ties[1].x, car_l + c_t + 3, rm_ties[1].y], [rm_ties[2].x, car_l + c_t + 3, rm_ties[2].y],
   [3, car_l + c_t + 3, usb_z1], [2, car_l - 2, chain_z], [2, mov_end, chain_z]];
function roll_fixed_pts() = [[chain_xf - 1, chain_yf + chain_end_l - 2, chain_z], [chain_xf - 3, fixed_y - 12, 4], [chain_xf - 15, fixed_y, 4],
   [-40, fixed_y, 6], [riser_x(), riser[1][1] + 6, 6], [riser_x(), riser_y(), 10], [riser_x(), riser_y(), shelf_z + 8],
   [riser_x(), shelf_y[1] - 4, board_z + 6], terminals()];
function usb_fixed_pts() = [[chain_xf + 1, chain_yf + chain_end_l - 2, chain_z], [chain_xf + 1, fixed_y - 10, cable_d / 2],
   [chain_xf - 12, fixed_y + 4, cable_d / 2], [yu_x + 12, fixed_y + 6, cable_d / 2], [yu_x, fixed_y + 20, bay_floor_t + cable_d / 2],
   [yu_x, case_back - wall - 12, bay_floor_t + cable_d / 2], each over_rail(yu_x, cable_d)];
// out of the back wall at the floor, up over the frame's rear rail (a 2020
// across behind the bars' ends)
function over_rail(x, d) = [[x, case_back + 6, d / 2], [x, bar_len - 3, bar.x + d / 2 + 1], [x, bar_len + bar.x + 20, bar.x + d / 2 + 1]];
// the fans' leads, past the tie anchors to FAN1 and FAN2 on the board
function fan_header(i) = [board_at.x + [18, 30][i], board_at.y + board.y - 4, board_z + board.z + board_plug_h];
function roll_fan_pts() = [[rf.x - fan.x / 2 + 4, rf_y + fan.y / 2, rf.y + fan.x / 2 - 4], [fan_ties[0].x - 4, fan_ties[0].y - 5, fan_lead_z],
   [fan_ties[1].x - 5, fan_ties[0].y - 5, fan_lead_z], [fan_ties[1].x - 5, fan_ties[2].y - 5, fan_lead_z],
   [fan_ties[3].x, fan_ties[3].y - 5, fan_lead_z], fan_header(1)];
function pitch_fan_pts() = [[pf.x - fan.x / 2 + 4, pf.y - fan.x / 2 + 4, pf_z - 1], [pf.x - fan.x / 2 + 4, fan_ties[3].y - 5, fan_lead_z],
   [fan_ties[3].x, fan_ties[3].y - 5, fan_lead_z], fan_header(0)];

// the yoke's USB cable out of the tube's end over the saddle into the
// chain, and the roll motor's cables from its back (carriage coordinates)
module moving_cables_part() {
   cu = [usb_v - usb_r[1], usb_z1];
   color("#8a8f96") cable(concat([[0, tube_end - 10, shaft_z]],
      [for (a = [0 : 10 : 90]) [0, usb_c.x + usb_r[0] * sin(a), usb_c.y + usb_r[0] * cos(a)]],
      [for (a = [0 : 10 : 90]) [0, cu.x + usb_r[1] * cos(a), cu.y - usb_r[1] * sin(a)]],
      [[0, mov_end, chain_z]]));
   color("#b03a2e") cable(roll_cable_pts(), 5);
}
// the fixed cables: out of the chain's fixed end back under the carrier
// and across under the pitch motor to the panel (USB) and up the riser,
// the pitch motor's over its top (a tie round it), the panel's in, all to
// the board; the three cables outside the back wall, over the rear rail
module fixed_cables_part() {
   yb = case_back - wall;
   rx = riser_x();
   ry = riser_y();
   tb = terminals();
   top = pb_z + mot_sq / 2 + 3;
   color("#8a8f96") cable(usb_fixed_pts());
   color("#b03a2e") {
      cable(roll_fixed_pts(), 5);
      cable([[pm_face + mot_len + 4, pm_y, pb_z], [pm_face + mot_len + 4, pm_y, top], [pm_face + mot_len - 20, pm_y, top],
         [rx, stop_r + 8, top], [rx, shelf_y[1] - 6, board_z + 8], tb], 5);
   }
   // the tie round the pitch motor, near its back
   color("#222") translate([pm_face + mot_len - 12, pm_y, pb_z]) rotate([0, 90, 0]) linear_extrude(3.6, center = true) difference() {
      square([mot_sq + 2 * tie_t + 5.5, mot_sq + 2 * tie_t], center = true);
      square([mot_sq, mot_sq], center = true);
   }
   color("#222") {
      cable(concat([[psu_x, yb - 20, bay_floor_t + psu_d / 2]], over_rail(psu_x, psu_d)), psu_d);
      cable([[psu_x, yb - 20, bay_floor_t + psu_d / 2], [rx + 3, riser[1][1] + 10, 5],
         [rx + 3, ry, 10], [rx + 3, ry, shelf_z + 8], [tb.x, tb.y - 25, tb.z]], psu_d);
      cable([[ub_x, yb - usbb.z, ub_z0 + usbb.y / 2], [ub_x, yb - usbb.z - 10, ub_z0 + usbb.y / 2], [rx - 3, riser[1][1] + 6, 5],
         [rx - 3, ry, 10], [rx - 3, ry, shelf_z + 8], [board_at.x - 3, board_at.y + 20, board_z + 5]], 3.5);
      translate([ub_x, case_back + 15, ub_z0 + usbb.y / 2]) cube([usbb.x - 0.5, 30, usbb.y - 1.5], center = true);
      cable(concat([[ub_x, case_back + 30, ub_z0 + usbb.y / 2]], [for (p = over_rail(ub_x, 4)) if (p.y > case_back + 30) p]), 4);
   }
   color(c_steel) translate([ub_x - usbb.x / 2, yb - usbb.z, ub_z0]) cube([usbb.x, usbb.z + wall, usbb.y]);
}

// ===== Assemblies =====

// the carriage and what rides on it, at its front cy, rolled a degrees
module moving_part(cy, a = 0) {
   carriage_part(cy);
   roll_motor_mount_part(cy);
   clamps_part(cy);
   roll_motor_part(cy);
   roll_belt_part(cy);
   roll_pulley_part(cy, a);
   spacers_part(cy, a);
   cable_bush_part(cy, a);
   translate([0, cy, 0]) bearings_part(0);
   carrier_part(cy);
   translate([0, cy, 0]) moving_cables_part();
   blocks_part(cy);
   translate([0, 0, shaft_z]) rotate([0, a, 0]) translate([0, 0, -shaft_z]) tube_part(cy);
}
module carriage_part(cy) { translate([0, cy, 0]) color(c_print) carriage(); }
module roll_motor_mount_part(cy) { translate([0, cy, 0]) color(c_print2) roll_motor_mount(); }
module clamps_part(cy) { translate([0, cy, 0]) color(c_print2) for (y = [cl[0], cl[1] - clamp_l]) translate([0, y, 0]) clamp(); }
module carrier_part(cy) { translate([0, cy, 0]) color(c_print) carrier(); }
// what a floating motor carries (local): the 688s, the stub, the ring,
// the torque arm, the rod (two ball links on their studs, the M3 rod)
module fb_part(lug, anchor) {
   color(c_steel) {
      for (z = [fb_out[0], fb_in[0]]) translate([0, 0, z]) difference() {
         cylinder(d = b688[1], h = b688[2]);
         translate([0, 0, -1]) cylinder(d = b688[0], h = b688[2] + 2);
      }
      translate([0, 0, fb_out[0] + fb_short]) cylinder(d = b688[0], h = fb_stub);
      for (p = [lug, anchor]) translate([each p, ta[1]]) {
         cylinder(d = 3, h = tr_ball[1]);
         translate([0, 0, tr_ball[1]]) sphere(d = tr_ball[0]);
      }
      hull() for (p = [lug, anchor]) translate([each p, tr_a]) sphere(d = 3, $fn = 12);
   }
   color(c_print2) { fb_ring(); rotate(atan2(lug.y, lug.x) - 180) torque_arm(); }
   color("#303338") for (e = [[lug, anchor], [anchor, lug]]) let(d = (e[1] - e[0]) / norm(e[1] - e[0]))
      hull() for (t = [0, 6]) translate([each e[0] + t * d, tr_a]) sphere(d = tr_w, $fn = 16);
}
// roll motor, its pulley, bearings, torque rod and tensioning screw
module roll_motor_part(cy) {
   translate([0, cy, 0]) {
      fb_roll() {
         translate([0, 0, mot_a]) motor_part();
         pulley_part(z_roll[0], pul_flange_d[0], 1);
         fb_part(fb_lug[0], fb_anchor[0]);
      }
      translate([fa_push[0], fa_push[2], fa_push[1]]) rotate([0, 90, 0]) ts_part([fa_push[0] - fa_post[1], fa_push[0] - fa_post[0]]);
   }
}
module roll_belt_part(cy) {
   translate([0, cy, 0])
      color(c_belt) translate([0, rp_y - belt_w / 2, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(belt_w)
         belt_loop_2d([0, shaft_z], pd(z_roll[1]) / 2, [rm_x, rm_z], r_rm);
}
// what turns with the tube: the 60T with its stop screw, the spacers, the bush
module rolled(cy, a) {
   translate([0, cy, 0]) translate([0, 0, shaft_z]) rotate([0, a, 0]) translate([0, 0, -shaft_z]) children();
}
module roll_pulley_part(cy, a = 0) {
   rolled(cy, a) {
      color(c_print2) roll_pulley();
      color(c_steel) along_y(m5_head[0], rp_hub[0] - 4, rp_hub[0], 0, shaft_z - stop_pin_r);
   }
}
module spacers_part(cy, a = 0) { rolled(cy, a) color(c_print2) for (s = spacers) spacer(s); }
module cable_bush_part(cy, a = 0) { rolled(cy, a) color(c_print) cable_bush(); }

module fixed_part(bars = true) {
   if (bars) bars_part();
   rails_part();
   pitch_motor_mount_part();
   idler_block_part();
   stops_part();
   pitch_motor_part();
   pitch_tension_block_part();
   idler_part();
   // electronics
   bay_part();
   shelf_part();
   chain_end_part();
   board_part();
   fixed_cables_part();
}
module pitch_motor_mount_part() { color(c_print2) pitch_motor_mount(); }
module idler_block_part() { color(c_print2) idler_block(); }
module pitch_tension_block_part() { color(c_print) pitch_tension_block(); }
module bay_part() { color(c_print) bay(); }
module shelf_part() { color(c_print2) shelf(); }
module chain_end_part() { color(c_print) chain_end(); }
// the stop blocks and the rubber bumpers
module stops_part() {
   color(c_print2) for (y = [stop_f - 20, stop_r]) translate([bar_dx, y, 0]) stop_block();
   color(c_rubber) {
      for (s = [-1, 1]) translate([s * bar_dx - bar.x / 2, stop_f, z_blk]) cube([bar.x, bump, beam_h]);
      for (s = [-1, 1]) translate([s * bar_dx - bar.x / 2, stop_r - bump, z_blk]) cube([bar.x, bump, beam_h]);
   }
}
// a tensioning screw: its end at the origin, along -z; the lug's faces
// (motor side, other side) from it: the nut in its pocket on its washer,
// the jam nut
module ts_part(lug) {
   color(c_steel) {
      translate([0, 0, -ts[0]]) cylinder(d = 5, h = ts[0]);
      translate([0, 0, -lug[0] - ts_pocket[1] - m5_washer[1]]) difference() {
         cylinder(d = m5_washer[0], h = m5_washer[1]);
         translate([0, 0, -1]) cylinder(d = m5, h = 3);
      }
      translate([0, 0, -ts[0] - m5_head[1]]) cylinder(d = m5_head[0], h = m5_head[1]);
      for (z = [-lug[0] - m5_nut[1], -lug[1] - m5_nut[1]])
         translate([0, 0, z]) cylinder(d = m5_nut[0] / cos(30), h = m5_nut[1], $fn = 6);
   }
}
// pitch motor, its pulley, bearings, torque rod and tensioning screw
module pitch_motor_part() {
   fb_pitch() {
      translate([0, 0, mot_a]) motor_part();
      pulley_part(z_pitch, pul_flange_d[1], 1);
      fb_part(fb_lug[1], fb_anchor[1]);
   }
   translate([pts[0], pm_y0, pts[1]]) rotate([-90, 0, 0]) ts_part([pm_y0 - pt_y[1], pm_y0 - pt_y[0]]);
}
// the idler pulley on its rod
module idler_part() {
   translate([pb_x, idl_y, pb_z]) rotate([0, 90, 0]) pulley_part(z_pitch, pul_flange_d[1], -1);
   color(c_steel) {
      along_x(rod_d, idl_rod[0], idl_rod[1], idl_y, pb_z);
      along_x(collar.x, idl_xi, idl_xi + collar.y, idl_y, pb_z);
   }
}

// the pitch belt round idler and motor pulley (its clamp gap not drawn)
module pitch_belt_part() {
   color(c_belt) translate([pb_x - belt_w / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(belt_w)
      belt_loop_2d([idl_y, pb_z], r_pp, [pm_y, pb_z], r_pp);
}

// a 60 mm fan, its middle at the origin, the air along +z
module fan_part() {
   color("#303338") difference() {
      translate([-fan.x / 2, -fan.x / 2, 0]) cube([fan.x, fan.x, fan.y]);
      translate([0, 0, -1]) cylinder(d = fan.x - 4, h = fan.y + 2);
      for (i = [-1, 1], j = [-1, 1]) translate([i * fan_holes / 2, j * fan_holes / 2, -1]) cylinder(d = 4.3, h = fan.y + 2);
   }
   color("#505358") cylinder(d = 24, h = fan.y);
}
module fans_part() {
   translate([pf.x, pf.y, pf_z]) fan_part();
   translate([rf.x, rf_y, rf.y]) rotate([-90, 0, 0]) fan_part();
}

module case_part() {
   fans_part();
   fan_leads_part();
   case_front_part();
   case_back_part();
}
module fan_leads_part() { color("#c22") { cable(roll_fan_pts(), 2); cable(pitch_fan_pts(), 2); } }
module case_front_part() { color(c_case) case_front_hood(); }
module case_back_part() { color(c_case) case_back_hood(); }

// pos: 0 the tube all in, 1 all out; a: roll, degrees
module assembled_view(pos = 0.5, a = 0, case = false) {
   cy = car_y(pos);
   fixed_part();
   moving_part(cy, a);
   pitch_belt_part();
   chain_part(pos);
   if (case) case_part();
}

// The frame's cockpit view (frame/frame.scad) takes the base from here, in
// these coordinates (the frame places it at col_x, 2 * ext, the desk top),
// the tube all in, without the bars (the frame draws them)
module cockpit_ffb() {
   cy = car_y(0);
   fixed_part(bars = false);
   moving_part(cy);
   pitch_belt_part();
   chain_part(0);
   case_part();
}

// the carriage with what rides on it, from behind
module carriage_view() {
   moving_part(0, 0);
}

module exploded_view(e = 40) {
   fixed_part();
   chain_part(0.5);
   translate([0, 0, 2 * e]) moving_part(car_y(0.5));
   translate([0, 0, 5 * e]) case_part();
}

// --- Printed parts, on the bed ---
rotate([90, 0, 0]) carriage(); // Make module carriage
translate([0, 0, -rp_hub[0]]) rotate([90, 0, 0]) translate([0, 0, -shaft_z]) roll_pulley(); // Make module roll_pulley
translate([0, 0, -spacers[0][0]]) rotate([90, 0, 0]) translate([0, 0, -shaft_z]) spacer(spacers[0]); // Make module spacer_front
translate([0, 0, -spacers[1][0]]) rotate([90, 0, 0]) translate([0, 0, -shaft_z]) spacer(spacers[1]); // Make module spacer_back
translate([0, 0, rs_x[1]]) rotate([0, 90, 0]) roll_motor_mount(); // Make module roll_motor_mount
translate([0, 0, -pm_y0]) rotate([90, 0, 0]) pitch_motor_mount(); // Make module pitch_motor_mount
translate([0, 0, idl_top]) mirror([0, 0, 1]) idler_block(); // Make module idler_block
rotate([90, 0, 0]) stop_block(); // Make module stop
translate([0, 0, -ta[0]]) torque_arm(); // Make module torque_arm
translate([0, 0, -(fb_in[0] - fb_ring[2])]) fb_ring(); // Make module bearing_ring
translate([0, 0, -pt_z[0]]) pitch_tension_block(); // Make module pitch_tension_block
translate([0, 0, pb_low + pld + clamp_t]) mirror([0, 0, 1]) clamp(); // Make module clamp
translate([0, 0, case_h]) mirror([0, 0, 1]) case_front_hood(); // Make module case_front
translate([0, 0, case_h]) mirror([0, 0, 1]) case_back_hood(); // Make module case_back
translate([0, 0, -c_z0]) carrier(); // Make module carrier
bay(); // Make module bay
translate([0, 0, -shelf_z]) shelf(); // Make module shelf
chain_end(); // Make module chain_end
translate([0, 0, tube_end + bush_flange]) rotate([-90, 0, 0]) translate([0, 0, -shaft_z]) cable_bush(); // Make module cable_bush

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view() (e = 40: the carriage and what rides on
// it up 2 e, the case 5 e; spread further here), the tube half out
// (car_y(0.5), the main view's), and the case
//bars_part(); // Make part bars 0,0,0
//rails_part(); // Make part rails 0,0,20
//stops_part(); // Make part stops 0,0,0
//pitch_motor_mount_part(); // Make part pitch_motor_mount 0,0,0
//pitch_motor_part(); // Make part pitch_motor -60,0,0
//pitch_tension_block_part(); // Make part pitch_tension_block -40,0,0
//idler_block_part(); // Make part idler_block 0,0,0
//idler_part(); // Make part idler -60,0,0
//pitch_belt_part(); // Make part pitch_belt -30,0,0
//bay_part(); // Make part bay 0,60,0
//shelf_part(); // Make part shelf 0,0,40
//board_part(); // Make part vpforce_board 0,0,60
//chain_end_part(); // Make part chain_end 40,0,0
//chain_part(0.5); // Make part drag_chain 40,0,0
//fixed_cables_part(); // Make part fixed_cables 0,0,0
//blocks_part(car_y(0.5)); // Make part rail_blocks 0,0,50
//carriage_part(car_y(0.5)); // Make part carriage 0,0,80
//clamps_part(car_y(0.5)); // Make part belt_clamps 0,0,100
//roll_motor_mount_part(car_y(0.5)); // Make part roll_motor_mount 0,0,110
//roll_motor_part(car_y(0.5)); // Make part roll_motor 40,0,140
//roll_belt_part(car_y(0.5)); // Make part roll_belt 0,0,130
//translate([0, car_y(0.5), 0]) bearings_part(0); // Make part bearings 0,0,80
//tube_part(car_y(0.5)); // Make part tube 0,-80,80
//roll_pulley_part(car_y(0.5)); // Make part roll_pulley 0,0,110
//spacers_part(car_y(0.5)); // Make part spacers 0,-30,80
//cable_bush_part(car_y(0.5)); // Make part cable_bush 0,40,80
//carrier_part(car_y(0.5)); // Make part carrier 0,30,110
//translate([0, car_y(0.5), 0]) moving_cables_part(); // Make part moving_cables 0,0,80
//case_front_part(); // Make part case_front 0,-40,200
//case_back_part(); // Make part case_back 0,40,200
//fans_part(); // Make part fans 0,40,200
//fan_leads_part(); // Make part fan_leads 0,40,200

//assembled_view(0.5, 0); // Make view main 62,0,-35
//assembled_view(0.5, 0, case = true); // Make view case 62,0,-35
//assembled_view(1, 60); // Make view out 70,0,-60
//assembled_view(0, 0); // Make view top 0,0,0
//assembled_view(0.5, 0); // Make view side 90,0,90
//carriage_view(); // Make view carriage 60,0,150
//assembled_view(0, 0); // Make view cables 50,0,215
//exploded_view(); // Make view exploded 55,0,-35
