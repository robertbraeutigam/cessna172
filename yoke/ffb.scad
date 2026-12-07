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
// - Direct drive: each motor pulley sits on its motor's shaft (dv_*),
//   the belt's pull on the motor's bearings, as in the market's force
//   feedback bases. The pulley's hub is towards the motor and lies in a
//   bore through the housing it is screwed onto, 1 mm in front of the
//   motor's centring boss, so the pulley is as close to the motor as its
//   shaft allows (dv_sigma, the shaft's bending at its front bearing,
//   checked); a window in the housing's top reaches the hub's grub screw.
//   The bore is wider than the pulley's flanges: the motor goes in from
//   behind with its pulley on, into the belt laid into the mount
//   first. The motor is screwed to its mount: four M4 from the front through the
//   housing into its flange (roll: through holes in the front arm, past
//   the pulley; the roll drive is put together before its mount goes on
//   the carriage, whose front bridge covers the arm). The roll belt is
//   tensioned by moving the whole mount, motor and all: it slides on the
//   right beam (a screw in a post on the front bridge pushes it). The
//   pitch belt, an open one, is tensioned at its front clamp on the
//   carriage, which slides and a screw pulls towards the rear clamp; the
//   pitch mount is fixed.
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
// 2 pin; the Rhino's fans start at 50 C motor temperature), each on its
// motor's mount, blowing onto the motor: the pitch fan under a plate over
// the pitch motor (pf_*), the roll fan on the motor's right side (rf_*),
// riding with it, its lead in the drag chain with the motor's cables. The
// hoods carry nothing: they lift off with nothing to unplug. The air comes
// in through the top's grille and slots in the case's right side and
// leaves through slots in the bay's panel and the front hood's sides. Fan
// values MEASURE.
//
// Electronics and cables, all inside the case, all at the back right, so
// no cable crosses the base: the VPforce board on a printed shelf (shelf)
// on the right bar's top behind the rail's end, behind the roll motor's
// reach and right of the pitch motor's plugs; a printed bay (bay) between
// the bars on the right bar's inner side: its back panel is the case's
// back wall there, with the three cables that come in (the board's USB
// through a USB isolator, whose USB-B socket is in the panel, the PSU's
// cable, the yoke's USB cable, each tied to an anchor), its front holds
// the drag chain's fixed end. The moving
// cables (the roll motor's power and data, the roll fan's lead, the
// yoke's USB) go through a drag chain lying on its side on the desk
// under the carriage, bending in
// a U in the desk's plane (chain_*, MEASURE; its bend chain_usb_k times
// the USB cable), the moving run under the tube's axis, the fixed run
// right of it, its fixed end on the bay's front; from there the fixed
// cables run back under the carrier and up to the shelf (cable_up). A
// printed carrier (carrier) on the rear bridge's
// back takes the USB cable out of the tube's end over a saddle (usb_r)
// down into the chain's moving end and the roll motor's cables from its
// back; it stays within the gap (cable_gap) between the carriage, all in,
// and the pitch motor, its underside sloping up over the chain's fixed
// run. A printed bushing (cable_bush) in the tube's back end keeps the
// USB cable on the axis there; the 60T is held by screws in the tube's
// wall, so nothing crosses the bore and the tube turns round the cable.
// The pitch motor's cables go from its back straight to the board, the
// pitch fan's lead from its plate's end.
//
// Everything stays under the instruments: the case (two printed hoods,
// open at the bottom) is case_h high, as wide as the bed and as deep as
// the pitch motor behind the roll motor's reach needs (the frame's desk
// part is as long as that), the tube at the frame's column height
// (shaft_z). Stops: the idler block and the pitch motor mount on the left
// bar (rubber pads, bump; only the left: the carriage's blocks take the
// twist), the roll stops
// an M6's head on the 60T pulley against two lugs on the carriage (+-95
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
//   brackets 2020, M5 screws and T-nuts, a DIN 125 washer under each M5
//   into the bars (m5_slip); M3 T-nuts for the rails
// - aluminium round tube 25 x 5 (tube_len; any 6060/6063, the wheel's
//   control tube)
// - 2x 6805-2RS bearing (25 x 37 x 7), 2x 608-2RS, 8 mm steel rod 85 mm,
//   8 mm shaft collar
// - 8x M4 x mot_screw (the motors onto their housings)
// - HTD 5M pulleys for 15 mm belts, bore 8: 1x 14T, 2x 15T; a closed
//   HTD 5M belt roll_belt long (15 mm), 1 m open HTD 5M belt (15 mm)
// - 4x M5 x 16 (the 60T, into threads in the tube's wall), M6 x 20 and a
//   thin M6 nut (the roll stop), M3, M4 and M5 screws (ffb.md), 3 mm
//   rubber pads
// - 2x 60 mm 12 V fan (fan), JST XH 2 pin plug, 8x M3 x 20 button head
//   (the fans, self tapping into their plates)
// - USB isolator (iso: ADuM3160 / ADuM4160, USB-B in, USB-A out), a USB-A
//   plug angled to the left on a short cable, a JST PH 4 pin housing and
//   crimps (its lead to the board)
// - drag chain 7 x 7 mm inside (chain_*), chain_links links with its end
//   links; M3 screws (carrier, chain ends), M2.5 (board), cable ties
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
f_plug = 30;                 // N pressing a plug onto the board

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
roll_belt = 350;             // closed belt (70 teeth), sets the motor's place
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
bar_len = 500;               // the frame's crossbar_len
bar_i = 46000;               // 2040's moment of inertia on edge, mm^4
alu_e = 70000;
print_allow = 15;            // MPa, printed PETG (4 walls, 40 %) in bending, short loads
// the printed blocks on the bars (the idler block, the pitch motor
// mount, the bay) hold by friction, M5 into T-nuts: an
// M5 keeps only the clamp the PETG under its washer carries for good
petg_hold = 10;              // MPa, PETG under a washer for good (the clamp creeps down to it), MEASURE: tighten again after a week
mu_bar = 0.25;               // PETG on the bars' aluminium, MEASURE
mu_petg = 0.25;              // PETG on PETG, MEASURE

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
// the motor drives (dv_*, see the header), along the motor's axis from
// its pulley's middle, + towards the motor (a); the same for roll and
// pitch: (roll: the front arm,) the pulley, its hub in the housing's
// bore, the motor on the housing's back
mot_brg = [6, 80];           // the motor's front bearing's middle behind its face, the span to the rear one, MEASURE
mot_brg_c0 = 1370;           // the front bearing's static rating (a 608, the usual one on an 8 mm NEMA23 shaft), MEASURE
shaft_allow = 150;           // MPa, the motor's shaft in bending, turning (a flat for the grub screws)
pul_grub = pul_w / 2 + pul_hub.y / 2;            // the pulley's grub screws (in its hub's middle), MEASURE
dv_gap = [1, 2.5];           // the pulley's flanges to the front arm, to the housing
dv_front = pul_w / 2 + dv_gap[1];                // the housing's front
mot_a = pul_w / 2 + pul_hub.y + 1 + mot_boss[1];   // the motor's face: the hub 1 mm in front of its boss
fa_t = 9;                    // the roll mount's front arm, thick
dv_arm_out = -(pul_w / 2 + dv_gap[0] + fa_t);    // the front arm's front face
mot_thread = 6;              // the motor's flange holes' M4 thread, deep, MEASURE
mot_screw = 10;              // M4 from the housing's front, its head in a pocket, into the flange
dv_floor = 6;                // the housing under the screw heads
dv_hr = 6;                   // the housing's corners round the screws
dv_hw = mot_holes / 2 + dv_hr;                   // its half width
dv_win = 7;                  // the window over the pulley's grub screws: wide
// the 60T on the tube: four M5 screws, 90° apart, each in a thread
// tapped in the tube's near wall (4.2 mm drill, M5 tap), their ends just
// short of the bore, so nothing crosses it (the wheel's USB cable)
tube_screws = 4;             // round the tube, 90° apart
tube_screw = [5, 16];        // M5 x 16: long, so the hub's PETG round it takes the stop's torque (seat_bear)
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
// the USB isolator (ADuM3160 / ADuM4160 type, full speed, an isolated
// 5 V for the board's side; VPforce: "strongly recommended"): a module
// or a small case, a USB-B socket in at its back end, a USB-A socket out
// at its front, lying on the bay's floor, its USB-B socket in the panel
// (it replaces the kit's USB-B socket, whose cable ends in the board's
// JST PH plug); a short lead from its USB-A to the board's USB (a USB-A
// plug angled up, a JST PH 4 pin crimped on)
iso = [30, 50, 16];          // its outline: width, length (the sockets' ends), height
iso_sz = 3;                  // its USB-B socket's underside over its own
usbb = [12.2, 11, 16.5];     // its USB-B socket: width, height, length
usbb_plug = [16, 15];        // a USB-B plug's moulding: width, height (the panel thinned round it)
usba_plug = [16, 8, 13, 22]; // the angled USB-A plug: width, thickness, out of the socket, its cable to the left (-x) from the socket's middle
iso_a_z = 8;                 // the USB-A socket's middle over the isolator's underside
iso_ledge = [1.5, 3];        // it rests on two ledges along its long edges (the solder under a bare module free): wide, high
tie = [4.5, 2];              // slots for 3.6 mm cable ties: long, wide
tie_t = 1.3;                 // a tie's strap: thickness
tie_anchor_h = 7;            // a printed tie anchor's height

// --- Layout (the frame's sizes: frame/frame.inc.scad repeats these) ---
shaft_z = 65;                // the frame's yoke_shaft_z: the column height
case_front = 18;             // the frame's ffb_front_y - 2 * ext
wall = 3;
case_x = [-132.5, 122];      // the case's sides (the bed's width; the pitch pulley and the roll fan's plate inside)
case_h = 130;                // the frame's ffb_h
case_d = 441;                // front to back: the pitch motor behind the roll motor's reach (the frame's crossbars: 500)
case_back = case_front + case_d;
wheel_y = -133;              // the wheel's middle, the tube all in (frame: yoke_reach): its collar (yoke.scad) clear of the lock's (lock.scad wheel_hub)
yoke_hub = 20;               // the wheel's hub front from its middle (yoke.scad yoke_d / 2)
bump = 3;                    // rubber pads on the stops
cable_gap = 16;              // behind the rear stops: room for the carrier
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
// in the roll motor pulley's plane, which is just behind the roll
// mount's front arm on the front bridge's back (dv_*)
rp_y = br_t - dv_arm_out;
rp_teeth = 16;
rp_flange = [2, 2.8];        // thickness, over the OD
rp_hub_d = 58;               // round the screws' heads
rp_hub = [rp_y - rp_teeth / 2 - rp_flange[0], rp_y + 19];   // hub's front (the front flange's face) and back
rp_bolt_y = rp_y + 14.5;     // the four M5 screws into the tube
rp_sleeve = car_l - br_t;    // its sleeve behind the hub reaches bearing B's inner ring (the back spacer)
screw_tip = tube_od / 2 - tube_wall + screw_short;   // their ends from the axis
screw_seat = screw_tip + tube_screw[1];              // their heads' seats
rp_flange_r = od(z_roll[1]) / 2 + rp_flange[1];
// the roll stops: an M6 through the 60T's flanges and teeth from the
// front, a thin nut sunk in its back; its head stands in front of the
// front flange against two lugs on the front bridge's back, blocks wide
// across the force (the carriage prints standing on its front bridge, so
// they bend across their layers)
stop_pin_r = 38;             // the stop screw's radius
stop_bolt = [6, 20];         // M6 x 20 socket head: through the 60T (front flange, teeth, back flange)
stop_head = [10, 6];         // its head: diameter, height
stop_nut = [10, 3.2];        // thin M6 nut (DIN 439): across flats, thickness
m6 = 6.4;
lug = [20, 12, rp_hub[0] - 1 - br_t];   // stop lugs: across the force (tangential), radial, standing out of the bridge
lug_a = roll_max + asin(stop_head[0] / 2 / stop_pin_r) + asin(lug[0] / 2 / stop_pin_r);   // their middles from the bottom
brg_a = br_t - brg.z / 2;    // bearing A's middle
brg_b = car_l - br_t + brg.z / 2;
tube_end = brg_b + brg.z / 2;   // the tube's back end: flush with bearing B's back
// roll motor: on the right, its pulley in the 60T's plane
rm_c = centre(roll_belt, pd(z_roll[1]), pd(z_roll[0]));
rm_z = 96;
rm_x = sqrt(rm_c * rm_c - (rm_z - shaft_z) * (rm_z - shaft_z));
rm_face = rp_y + mot_a;      // the roll motor's face
slot = 3;                    // the roll mount slides +- this (belt tension)
// the roll belt's tensioning screw: an M5 through a post on the front
// bridge into a nut in a pocket in its mount side, a jam nut on it
// against the other side, its end against the mount: the belt's pull
// rests on the screw and presses the nut on the pocket's floor, not on
// the clamping screws' friction (which PETG under the screw heads loses
// as it creeps)
ts = 30;                     // M5 length
ts_pocket = [m5_nut[0] + 0.3, m5_nut[1] + 0.3];   // the nut's pocket: across flats, depth
m5_washer = [10, 1];         // DIN 125: outside diameter, thickness
ts_washer = [m5_washer[0] + 0.4, m5_washer[1] + 0.1];   // its seat under the nut: diameter, depth
ts_jam = m5_nut[1];          // the jam nut
// pitch belt: its plane outside the left bar, the carriage clamped into
// the lower strand
pb_x = -108;
pb_z = 70;                   // motor and idler axes
pb_low = pb_z - pd(z_pitch) / 2;          // lower strand's pitch line
pb_back = pb_low + pld - (belt_t - tooth_h);   // its back face (teeth up)
pm_plate = [pb_x + dv_front, mot_a - dv_front];   // the pitch mount's plate (the housing): its x, thickness
pm_face = pb_x + mot_a;
// the pitch motor's axis: the motor just behind the roll motor's plugs
// with the tube all in (they overlap across), pm_gap between
pm_gap = 2;
pm_y = car_y1 + rm_face + mot_len + mot_plug + pm_gap + mot_sq / 2;
idl_y = case_front + wall + 1 + 15;      // the idler's axis
// fans, MEASURE: 60 mm, 12 V, at most fan_i each (the controller's FAN
// outputs' rating is not published)
fan = [60, 15];              // size, thickness
fan_holes = 50;              // its screw holes, square
fan_i = 0.1;                 // A at 12 V, each
fan_screw = 20;              // M3 button head from the fan's motor side through it, self tapping into its plate
fan_grille = 56;             // the grille's diameter
fan_gap = 5;                 // air between a fan and its motor, at least
// The roll mount (carriage coordinates): its front arm on the front
// bridge's back, the housing (the motor on its back), joined right of
// the pulley and the belt by a block resting on the right beam, which
// carries the roll fan's plate back along the motor; it slides along x
// on the beam (two M4 through the bridge hold the arm on it)
fa = [br_t, br_t + fa_t];               // the front arm (y)
fa_r = 15;                   // round the axis
fa_pad = 10;                 // its foot on the beam: height
fa_bolts = [[rm_x - 4, rm_z + 18], [rm_x + 10, rm_z - 18]];   // M4 from the bridge's front into nuts in the arm's back (x, z)
fa_bolt = 20;                // their length
fa_cb = 6.3;                 // their heads, on a washer, sunk in the bridge's front
fa_bridge_r = 23;            // the front bridge round the roll motor's axis (behind the arm)
fa_push = [rm_x - fa_r, rm_z + 12, br_t + 2.5];   // the tensioning screw's end on the arm (x), its axis (z, y)
fa_post = [fa_push[0] - slot - 17, fa_push[0] - slot - 2];   // the post on the front bridge for it (x)
fa_post_z = [fa_push[1] - 6, fa_push[1] + 6];
fa_post_y = br_t + 13;       // its back
rw_x = rm_x + 16;            // the right block's inner side, outside the belt round the 14T
// the roll fan on the plate (rf_*): on the motor's right side, its
// middle at the motor's, blowing onto it; the plate is the mount's right
// face (printed on it), screws from the fan's inside (button heads in the
// gap) into its plate
rf_gap = 2.5;                // the motor's side to the fan
rf_t = 2.5;                  // the plate
rf_x = rm_x + mot_sq / 2 + rf_gap;              // the fan's inner face
rw_x1 = rf_x + fan.y + rf_t;                    // the mount's right face
rf_y = rm_face + mot_len / 2;                   // the fan's middle (y)
// The pitch mount: the plate (the housing), the motor on its inner
// side; fixed on the left bar (four M5 in its flange); its front is the
// rear stop, a lug reaching in over the bar behind the rail's end
pm_y0 = stop_r;              // its front: the rails' ends
pm_y1 = pm_y + dv_hw + 3;    // its back
pm_lug = 12;                 // the stop lug, along y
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
tongue_z = pb_low + pld;     // its bottom: the clamp's
clamp_bolt_x = arm_x + 4.5;
// the pitch belt's tension: the rear clamp is fixed, the front one slides
// back up to ct (its bolts in slots in the arm), pulled by an M4 over the
// belt from a block on its back end into a nut in a block on the rear
// clamp's front end (pocket open at the back), under the upper strand
ct = 7;                      // the front clamp's travel: a tooth and the belt's stretch
cs = 35;                     // the M4's length
cb = [10, 10];               // the blocks along y: front (the head, on a washer), rear (the nut)
cb_w = 18;                   // their width (x), round the screw over the belt
cs_z = pb_low + pld + clamp_t + (m4_nut[0] + 0.3) / 2 + 1.5;   // the screw's axis
cb_top = cs_z + 6;
// case
case_split = case_front + case_d / 2;
tab = [8, 8];                // seam tabs: out of the wall, along y
// the pitch fan on the pitch motor mount: under a plate reaching from
// the mount's plate over the motor, blowing down onto it
pf = [pm_face + mot_len / 2, pm_y + 2];         // its middle (x, y)
pf_z = pb_z + mot_sq / 2 + fan_gap;             // its underside
pf_t = 3;                                       // the plate over it
pf_knee = pf.x - fan.x / 2 - 2;                 // the knee under the plate, from the mount's plate to here (x)
vent = [3, 6];               // side slots: width, pitch
vent_z = [60, 115];
vent_y = [case_front + wall + 30, case_split - 20];   // the front hood's sides, clear of the seam tabs
vent_yb = [case_split + 20, case_back - 40];          // the back hood's right side (in for the roll fan)
fan_lead_d = 2;              // the roll fan's lead (2 wires) in the chain, MEASURE
// the carrier on the rear bridge's back (carriage coordinates): its plate,
// the USB cable's saddle, the chain's moving end
c_t = 4;                     // plate
c_x = [-12, 62];
c_z0 = 2;                    // its bottom over the desk
rm_ties = [[48, 56], [30, 38], [14, 22]];   // the roll motor's cables' ties (x, z)
rm_cable = [rm_x - mot_sq / 2 - 3.5, rm_z + 14];   // the roll motor's cables (and the roll fan's lead) forward along its left side (x, z)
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
usb_ties = [usb_z1 + 8, usb_c.y - 6];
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
// the bay on the right bar's inner side: a flange along the bar (four M5
// into its lower slot); in front it holds the chain's fixed end (a floor,
// the end link's tab), behind the carrier's reach a floor with a tie
// anchor for the fixed cables and the panel in the back wall with the
// cables
ce_bar = bar_dx - bar.x / 2;                 // the bar's inner side
bay_y0 = stop_r + 20;                        // the floor's front: behind the carrier (the tube all in)
ce_y = [chain_yf - 24, bay_y0];              // the chain end's floor
bay_fl = 4;                                  // the flange's thickness
ce_tie = [chain_xf + 8, stop_r + 27];         // the tie anchor
bay_x = [4, ce_bar - 0.5];                   // the panel: from its left end to the bar
bay_floor_t = 3;
bay_panel_h = 39;
iso_cw = 2;                                  // the isolator's cradle: its side walls
iso_cradle_h = 6;                            // their height over its underside
iso_post = [6, 3];                           // its front posts: in across its front (beside the USB-A socket), high (under the plug)
iso_x = ce_bar - bay_fl - tie.y - 2 - iso_cw - iso.x / 2;   // the isolator's middle (its USB-B socket's), a tie's room right of the cradle
iso_z = bay_floor_t + iso_ledge[1];          // its underside
iso_y = case_back - wall - iso.y;            // its front (the USB-A socket's end), its back on the panel
ub_x = iso_x;                                // the USB-B socket in the panel
ub_z0 = iso_z + iso_sz;                      // its underside
iso_panel = 1;                               // the panel round the socket, thinned for the plug
psu_x = 25.5;                                // the PSU's cable
yu_x = 13;                                   // the yoke's USB cable
// the shelf on the right bar's top behind the rail's end (two M5
// into its top slot, their heads under the board), the board on
// standoffs, turned round: its terminals towards the pitch motor's back
// (the wires in from -x), its USB to the case's side, the fan headers to
// the front; the fixed cables come up through its front left corner
// (cable_up) and run on it round the board
shelf_z = bar.y;                             // its underside: on the bar
shelf_t = 4;
shelf_y = [bay_y0 + 1, case_back - wall - 1];
standoff = m5_head[1] + board_under + 1;     // the screws' heads under the board
board_at = [pm_face + mot_len + mot_plug + 2 + board_wire, shelf_y[1] - board.y];   // its corner (x, y): right of the pitch motor's plugs
board_z = shelf_z + shelf_t + standoff;      // its underside
shelf_x = [board_at.x - board_wire, board_at.x + board.x + 13];
shelf_screws = [shelf_y[0] + 8, shelf_y[1] - 10];   // the M5 (y), at bar_dx
cable_up = [(shelf_x[0] + board_at.x) / 2, (shelf_y[0] + board_at.y) / 2];   // the fixed cables up to the shelf (x, y)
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
screw_force = t_stop / (tube_od / 2000) / tube_screws;     // each of the 60T's screws, in shear
// the stop's torque by hand: the lug bends out of the bridge (across its
// layers) with the head's force where they overlap; the stop screw in the
// 60T, pressed into the PETG round it over its length (the nut's pocket
// not counted), most at the front face (the force e in front of it); the
// screw bends at the face; the 60T's four screws press the hub's PETG
// round them from the tube to their heads' seats
lug_e = rp_hub[0] - (stop_head[1] - 1) / 2 - 1 - br_t;   // the overlap's middle from the bridge's back
lug_sigma = 6 * lug_force * lug_e / (lug[1] * lug[0] * lug[0]);
stop_l = stop_bolt[1] - stop_nut[1] - 0.3;       // the screw in the PETG
stop_e = (stop_head[1] - 1) / 2 + 1;              // the force in front of the front face
stop_bear = lug_force / (stop_bolt[0] * stop_l) * (1 + 6 * stop_e / stop_l);
stop_sigma = 32 * lug_force * stop_e / (PI * pow(0.8 * stop_bolt[0], 3));   // at its core
seat_bear = screw_force / (tube_screw[0] * (screw_seat - (tube_od + 0.3) / 2));
tube_len = car_y1 + tube_end - (wheel_y + yoke_hub);
pitch_belt_len = 2 * (pm_y - idl_y) + PI * pd(z_pitch) - (cl[1] - cl[0] - ct / 2) + 2 * clamp_l;   // the front clamp in its middle
// the motor pulleys' bearings: a pulley's pull on its shaft (the two
// strands, pretension +- half the pull, the slack one at least 0): along u
// it is the same at any torque (while the slack strand is taut), across
// it grows with the torque (roll only: its strands are not parallel)
roll_f = t_peak / (r_rm / 1000);                 // the belt's pull at the motor, at the peak
pitch_f = t_peak / (r_pp / 1000);
function pulls(f, wrap) = let(t2 = max(0, belt_t0 - f / 2), t1 = t2 + f, h = (180 - wrap) / 2)
   [(t1 + t2) * cos(h), (t1 - t2) * sin(h)];   // along u, across
// the pulley on the motor's shaft (a = 0): the shaft on the motor's two
// bearings, the front one mot_brg[0] behind its face, the rear one
// mot_brg[1] further; the shaft bends most at the front bearing
dv_l = mot_a + mot_brg[0];                       // the pull's lever to the front bearing
function dv_loads(p) = [p * (dv_l + mot_brg[1]) / mot_brg[1], p * dv_l / mot_brg[1]];   // front, rear
dv_pull = [norm(pulls(roll_f, wrap_m)), norm(pulls(pitch_f, 180)), norm(pulls(0, wrap_m)), norm(pulls(0, 180))];   // at the peak: roll, pitch; at rest
dv_roll = dv_loads(dv_pull[0]);
dv_pitch = dv_loads(dv_pull[1]);
dv_rest = dv_loads(max(dv_pull[2], dv_pull[3]));
dv_sigma = 32 * max(dv_pull) * dv_l / (PI * pow(mot_shaft[0], 3));   // the shaft at its front bearing
// an M4's head on a washer, its nut on its face, on PETG
m4_head_area = PI / 4 * (m4_washer[0] * m4_washer[0] - m4 * m4);
m4_nut_area = sqrt(3) / 2 * m4_nut[0] * m4_nut[0] - PI / 4 * m4 * m4;
// the roll tensioning screw carries the belt's whole pull along the
// mount's slide (at most all of it, along x)
ts_area = PI / 4 * (m5_washer[0] * m5_washer[0] - m5 * m5);   // under the washer
ts_force = norm(pulls(roll_f, wrap_m));
ts_bear = ts_force / ts_area;
// the pitch clamps' screw carries the front strand: the pretension all
// the time, the belt's peak at most; its head (on a washer) and nut press
// on their blocks, which it bends off their clamps across the layers
cs_bear = [belt_t0, pitch_belt_peak] / min(m4_head_area, m4_nut_area);   // all the time, the peak
cs_e = cs_z - (pb_low + pld + clamp_t);
cs_sigma = 6 * pitch_belt_peak * cs_e / (cb_w * min(cb) * min(cb));
// the belt's whole pull at rest, on the housing, along x, carried to the
// front arm by the right block, bent about z
rm_block_sigma = dv_pull[2] * ((dv_front + mot_a) / 2 - (fa[0] - rp_y)) / ((rm_z + dv_hw - z_beam) * pow(rw_x1 - rw_x, 2) / 6);
// the motor's torque reaction, in the way that lifts the right block off
// the beam, held by the front arm's two M4 alone (their clamp crept down
// to petg_hold under the nut, the smaller face; the tensioning screw and
// the motor's weight not counted): a couple of the bolts' friction
fa_slip = mu_petg * petg_hold * min(m4_head_area, m4_nut_area);
fa_hold = fa_slip * norm(fa_bolts[0] - fa_bolts[1]) / 1000;
fa_post_tau = ts_force / ((fa_post[1] - fa_post[0]) * (fa_post_z[1] - fa_post_z[0]));   // the post on the bridge's face, in shear
// the parts on the bars hold by friction, m5_slip an M5's (its clamp
// crept down to petg_hold under its washer)
m5_slip = mu_bar * petg_hold * PI / 4 * (m5_washer[0] * m5_washer[0] - m5 * m5);
// [load, M5s] for the pitch motor mount (the belt's pull for good, or the
// stop by hand, which pushes against it) and the idler block (the belt's
// pull with the pilot's, or the stop by hand)
pm_pull = pulls(pitch_f, 180)[0];
bar_holds = [[max(pm_pull, f_stop), 4], [max(idl_load, f_stop), 4]];
// the stops are on the left bar only: the carriage, stopped there, twists;
// its front and rear blocks take the twist across the rails
blk_yaw = f_stop * bar_dx / blk_s / 2;            // per block, sideways
// the pitch mount's stop lug: out of its plate over the bar, the stop's
// force at its middle
pm_lug_e = (-bar_dx + bar.x / 2 - (pm_plate[0] + pm_plate[1])) / 2;
pm_lug_sigma = 6 * f_stop * pm_lug_e / ((z_beam - z_rail) * pm_lug * pm_lug);
// the 60T's sleeve and the front spacer: the tube's thrust, the stop by hand
sleeve_sigma = f_stop / (PI / 4 * (brg_ring * brg_ring - pow(tube_od + 0.4, 2)));
// the shelf, a plug pressed at its edge left of the bar
shelf_sigma = 6 * f_plug * (ce_bar - shelf_x[0]) / ((shelf_y[1] - shelf_y[0]) * shelf_t * shelf_t);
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
echo(tensioning_screws = [str("roll ", ts_force, " N, ", ts_bear, " MPa, its post ", fa_post_tau, " MPa in shear"),
                         str("pitch clamps' M4 ", belt_t0, " / ", pitch_belt_peak, " N: ", cs_bear[0], " / ", cs_bear[1], " MPa, its blocks ", cs_sigma, " MPa"),
                             str("roll mount's front arm holds ", fa_hold, " N.m of the motor's ", t_peak)]);
echo(bar_blocks = [str("an M5 holds ", m5_slip, " N"), str("pitch motor mount ", bar_holds[0][0], " of ", bar_holds[0][1] * m5_slip, " N"),
                   str("idler block ", bar_holds[1][0], " of ", bar_holds[1][1] * m5_slip, " N")]);
echo(stops_left = [str("each rail block ", blk_yaw, " N sideways"), str("the pitch mount's lug ", pm_lug_sigma, " MPa")]);
echo(printed = [str("the 60T's sleeve ", sleeve_sigma, " MPa"), str("shelf ", shelf_sigma, " MPa")]);
echo(stops = [str("roll stop ", lug_force, " N: lug ", lug_sigma, " MPa, the screw in the 60T ", stop_bear, " MPa, bending ", stop_sigma, " MPa"),
              str("60T screws ", screw_force, " N each, ", seat_bear, " MPa on the hub")]);
echo(motor_drives = [str("pull on a motor's shaft: at rest ", dv_pull[2], " / ", dv_pull[3], " N (roll / pitch), at the peak ", dv_pull[0], " / ", dv_pull[1], " N"),
                     str("motor's bearings front/rear: at rest ", dv_rest, " N, roll's peak ", dv_roll, " N, pitch's peak ", dv_pitch, " N"),
                     str("shaft at its front bearing ", dv_sigma, " MPa (lever ", dv_l, " mm)"),
                     str("motor face from the pulley's middle ", mot_a, " mm")]);
echo(fans = [str("2 x ", fan.x, " mm, 12 V, ", 2 * fan_i, " A")]);
echo(cables = [str("drag chain ", chain_links, " links (", chain_len, " mm) and two end links"),
               str("bend centre ", chain_yc(1), " to ", chain_yc(0)), str("shelf ", shelf_x, " ", shelf_y), str("board ", board_at, " z ", board_z)]);
chain_way = chain_links * chain_pitch + 2 * chain_end_l + path_len(roll_fixed_pts());   // into the chain's moving end to the board
echo(cable_lengths = [str("roll motor's, motor to board ", round(path_len(roll_cable_pts()) + chain_way), " mm"),
                      str("pitch motor's ", round(path_len(pitch_cable_pts())), " mm"),
                      str("roll fan's lead ", round(path_len(roll_fan_pts()) + chain_way), " mm"), str("pitch fan's lead ", round(path_len(pitch_fan_pts())), " mm"),
                      str("the isolator's lead to the board ", round(path_len(iso_pts())), " mm")]);
echo(tube_len = tube_len, car_y = [car_y0, car_y1], rails = [stop_f, stop_r], pm_y = pm_y, roll_motor = [rm_x, rm_z]);

// --- Checks ---
assert(roll_peak >= roll_target, "Roll too weak");
assert(pitch_peak >= pitch_target, "Pitch too weak");
assert(roll_belt_peak <= belt_ta && pitch_belt_peak <= belt_ta, "Belt overloaded");
assert(teeth_m >= tim_min, "Too few teeth in mesh on the roll motor's pulley");
assert(belt_t0 >= max(roll_f, pitch_f) / 2, "A belt's slack strand goes slack: more pretension");
// the motor drives: the motor's shaft and bearings, the pulley on it, the housing
assert(max(concat(dv_roll, dv_pitch)) <= mot_brg_c0 / 2, "Motor's front bearing overloaded");
assert(dv_sigma <= shaft_allow, "Motor's shaft bends too much");
assert(mot_shaft[1] >= mot_a - pul_grub + 3 && mot_shaft[1] <= mot_a + pul_w / 2, "Motor's shaft does not reach past the pulley's grub screws, or sticks out of the pulley");
assert(mot_a - dv_front >= dv_floor + 2, "Housing too thin for the motor's screws");
assert(dv_win / 2 <= mot_holes / 2 - (m4_head[0] + 1) / 2 - 1 && pul_grub + 2 <= pul_grub + dv_win / 2, "Grub screws' window runs into the motor screws' pockets");
assert(mot_screw <= dv_floor + mot_thread - 0.5 && mot_screw >= dv_floor + 3, "Motor screws: too long for the flange's thread, or too short");
assert(dv_hr - (m4_head[0] + 1) / 2 >= 1.5, "Housing too thin round the motor screws' pockets");
assert(max(pul_flange_d) / 2 + (m4_head[0] + 1) / 2 + 1 <= mot_holes / sqrt(2), "Motor screws can't pass the pulley into their pockets");
assert(mot_holes / sqrt(2) - (m4_head[0] + 1) / 2 >= mot_boss[0] / 2 + 1.5, "Motor screws' pockets run into the boss's recess");
// the housing's bore: the pulley through it, inside the boss's recess (the motor's face seats round it)
assert(max(pul_flange_d) + 2 <= mot_boss[0] - 2, "Housing's bore wider than the motor's boss");
// the roll mount: on the bridge, clear of the 60T, the stop screw and the belt
assert(abs(rp_y + dv_arm_out - br_t) < 0.01, "Roll's front arm not on the front bridge");
assert(rp_y + dv_front >= rp_hub[1] + 0.5 || rm_x - dv_hw - slot >= rp_hub_d / 2 + 2, "Roll motor housing runs into the 60T's hub");
assert(rm_x - dv_hw - slot >= brg_ring / 2 + 3, "Roll motor housing runs into the 60T's sleeve");
assert(rp_y + dv_front - 0.5 >= rp_hub[0] + rp_teeth + 2 * rp_flange[0] || rm_x - dv_hw >= rp_flange_r + 2, "Roll motor housing runs into the 60T");
assert(rm_z + dv_hw <= case_h - wall - 1, "Roll motor housing hits the case's top");
assert(rm_z - dv_hw >= z_beam, "Roll motor housing in the right beam");
assert(rm_z + fa_bridge_r <= case_h - wall - 2, "Roll's bridge hits the case's top");
assert(rm_x + fa_bridge_r - arm_x <= bed.x && max([for (b = fa_bolts) b.x]) + 7 - arm_x <= bed.x, "Carriage's front bridge too wide for the bed");
assert(fa_push[0] - slot >= fa_post[1] + 2, "Roll's push lug runs into its post");
assert(ts >= fa_push[0] + slot - fa_post[0] + ts_jam + 1, "Roll tensioning screw too short");
// the screw's head: in front of the 60T's front flange, out of the stop screw's sweep
assert(fa_push[2] + m5_head[0] / 2 <= rp_y - rp_teeth / 2 - rp_flange[0] - 0.2, "Roll tensioning screw's head hits the 60T");
assert(let(h = [fa_push[0] - ts - slot, fa_push[1] - shaft_z]) atan2(h.x, -h.y) - asin(m5_head[0] / 2 / norm(h)) >= lug_a + asin(lug[0] / 2 / stop_pin_r) + 2
       || norm(h) - m5_head[0] / 2 >= stop_pin_r + max(lug[1], stop_head[0]) / 2 + 1, "Roll tensioning screw's head on a stop lug or in the stop screw's way");
// the stop lugs: under the post, left of the front arm (the right one)
let(c = -cos(lug_a), sn = sin(lug_a)) {
   assert(shaft_z + (stop_pin_r + lug[1] / 2) * c + lug[0] / 2 * sn <= fa_post_z[0] - 2, "Stop lug runs into the roll tensioning post");
   assert((stop_pin_r + lug[1] / 2) * sn + lug[0] / 2 * abs(c) <= rm_x - fa_r - slot - 2, "Stop lug runs into the roll mount's front arm");
}
// the stops, the stop's torque by hand
assert(lug_sigma <= print_allow / 3, "Stop lugs bend too much (across their layers)");
assert(stop_bear <= print_allow && stop_sigma <= 400, "Stop screw too weak in the 60T");
assert(seat_bear <= print_allow, "The 60T's screws press its hub too hard");
assert(tube_screws % 4 == 0, "The 60T's screws: one must sit at the bottom, under the stop screw");
assert(30 <= stop_pin_r - (stop_nut[0] + 0.3) / cos(30) / 2 - 1
       || rp_bolt_y - (m5_head[0] + 0.5) / 2 >= rp_y + rp_teeth / 2 + rp_flange[0] + 1.7, "The bottom 60T screw's head hole runs into the stop nut's pocket");
assert(abs(stop_bolt[1] - (rp_teeth + 2 * rp_flange[0])) <= 0.5, "Stop screw not as long as the 60T");
assert(stop_pin_r + stop_head[0] / 2 <= od(z_roll[1]) / 2 - tooth_h - 1 && stop_pin_r - stop_head[0] / 2 >= brg_ring / 2 + 2, "Stop screw's head off the 60T's front flange");
assert(fa_post[1] - fa_post[0] - ts_pocket[1] - ts_washer[1] >= 8, "Roll tensioning post too thin behind the nut");
assert(fa_post_y >= fa_push[2] + ts_pocket[0] / cos(30) / 2 + 1, "Roll tensioning nut's pocket off its post");
assert(rw_x >= rm_x + r_rm + belt_t - pld + 1 && rw_x >= rm_x + pul_flange_d[0] / 2 + 1.5, "Roll mount's right block rubs on the belt or the pulley");
assert(fa_cb - m4_washer[1] + fa_bolt >= fa[1] - 0.5 && fa_cb - m4_washer[1] + fa_bolt <= fa[1] + 1 && fa_cb <= br_t - 8, "Roll front arm's bolts: through their nuts, or too long");
assert(fa_hold >= t_peak, "Roll mount's front arm turns under the motor's torque");
for (b = fa_bolts) assert(norm(b - [rm_x, rm_z]) >= pul_flange_d[0] / 2 + m4_nut[0] / cos(30) / 2 + 1 && b.x + m4_nut[0] / cos(30) / 2 + 0.5 <= rw_x, "Roll front arm's bolts hit the pulley, or their nuts' pockets are in the right block");
assert(rm_block_sigma <= print_allow / 3, "Roll mount's right block bends too much under the housing's pull");   // the pretension, all the time
// the roll fan on the mount: beside the motor, under the top, in the case
assert(rf_y - fan.x / 2 >= rm_face && rf_y + fan.x / 2 <= rm_face + mot_len, "Roll fan not beside its motor");
assert(rm_z + fan.x / 2 <= case_h - wall - 1, "Roll fan hits the case's top");
assert(rw_x1 + slot + 1 <= case_x[1] - wall, "Roll fan's plate runs into the case's side");
assert(rf_gap >= 1.65 + 0.5, "No room for the roll fan's screw heads");
// the pitch mount: off the rail, clear of the case
assert(pm_y1 <= case_back - wall - 1, "Pitch mount hits the case's back");
assert(pb_x - pul_w / 2 - 1 >= case_x[0] + wall + 3, "Pitch pulley runs into the case's side");
assert(pb_z - dv_hw >= z_rail, "Pitch motor housing under the bar's top");
// the pitch clamps' screw: through the rear clamp's nut with the front
// clamp all forward, over the rear clamp with it all back; the clamps
// apart; the blocks under the upper strand, clear of the clamp bolts
assert(cl[0] + clamp_l - cb[0] - m4_washer[1] + cs >= cl[1] - clamp_l + cb[1] + 1 && cl[0] + ct + clamp_l - cb[0] - m4_washer[1] + cs <= cl[1], "Pitch clamps' screw too short or too long");
assert(cl[1] - clamp_l - (cl[0] + ct + clamp_l) >= 2, "Pitch clamps run into each other");
assert(ct >= htd + 1.5, "Pitch clamp's travel shorter than a tooth");
assert(cb_top <= pb_z + r_pp - pld - tooth_h - 2, "Pitch clamps' blocks rub on the upper strand");
assert(clamp_bolt_x + m4_washer[0] / 2 + 1 <= pb_x - cb_w / 2 && pb_x + cb_w / 2 <= -bar_dx - blk.x / 2, "Pitch clamps' blocks run into their bolts or the beam");
assert(cb[1] - m4_nut[1] - 0.3 >= 5, "Pitch clamp's nut block too thin");
assert(cs_bear[0] <= print_allow / 3 && cs_bear[1] <= print_allow, "Pitch clamps' screw presses its blocks too hard");
assert(cs_sigma <= print_allow / 3, "Pitch clamps' blocks too weak (across their layers)");
assert(tube_yield / tube_sigma >= 1.4, "Tube bends when the pilot leans on the wheel");   // 1.4: the lock's collar (lock.scad) takes a share of a harder lean (ffb.md)
assert(brg_load <= brg_c0 / 1.5, "Tube bearings overloaded");
assert(blk_down <= blk_c0 / 2 && blk_up <= blk_c0 / 2, "Rail blocks overloaded");
assert(bridge_sigma <= print_allow, "Carriage bridges too weak where they reach the blocks");
assert(idl_out <= b608_c0 / 1.5, "Idler bearings overloaded");
assert(idl_tear <= print_allow / 3, "Idler block's bearing seats too weak");   // shear, along the layers
assert(ts_bear <= print_allow / 3, "Roll tensioning nut presses too hard on its pocket");   // compression, the pretension, all the time
assert(fa_post_tau <= print_allow / 3, "Roll tensioning post too weak");   // shear, all the time
for (h = bar_holds) assert(h[0] <= h[1] * m5_slip, "A block on the bars slips");
assert(blk_yaw <= blk_c0 / 2, "Rail blocks overloaded by the one-sided stops");
assert(pm_lug_sigma <= print_allow, "Pitch mount's stop lug too weak");
assert(sleeve_sigma <= print_allow, "The 60T's sleeve or the front spacer too thin for the tube's thrust");
assert(shelf_sigma <= print_allow, "Shelf too thin for a plug pressed on");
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
// the roll motor (all in, with its plugs) and the pitch motor overlap
// across: the pitch motor stays behind it
assert(pm_face + mot_len + mot_plug <= rm_x - mot_sq / 2 - slot - 2 || car_y1 + rm_face + mot_len + mot_plug + pm_gap <= pm_y - mot_sq / 2, "The pitch motor is in the roll motor's way");
assert(pm_gap >= 2, "The roll motor's plugs touch the pitch motor");
// the roll belt's lower strand passes over the right beam
let(th = atan2(rm_z - shaft_z, rm_x), b = asin((pd(z_roll[1]) - pd(z_roll[0])) / 2 / rm_c), ph = th - (90 - b),
    p1 = [pd(z_roll[1]) / 2 * cos(ph), shaft_z + pd(z_roll[1]) / 2 * sin(ph)],
    p2 = [rm_x + r_rm * cos(ph), rm_z + r_rm * sin(ph)])
   for (x = [[x_web - kw, z_beam - keel_notch], [bar_dx - blk.x / 2, z_beam]]) assert(p1.y + (x[0] - p1.x) / (p2.x - p1.x) * (p2.y - p1.y) - belt_t >= x[1] + 3, "Roll belt rubs on the right beam or the keel");
// pitch belt: outside the left beam, the clamp between idler and motor
assert(pb_x + belt_w / 2 + 1 <= -(bar_dx + blk.x / 2), "Pitch belt rubs on the left beam");
assert(car_y0 + cl[0] >= idl_y + pul_flange_d[1] / 2 + 3, "Clamp runs into the idler");
assert(car_y1 + cl[1] <= pm_y - pul_flange_d[1] / 2 - 3, "Clamp runs into the pitch motor's pulley");
assert(car_y1 + car_l <= pm_y - mot_sq / 2 - 2, "Carriage runs into the pitch motor");
assert(pm_plate[0] >= -bar_dx - bar.x / 2 && pm_plate[0] + pm_plate[1] <= -bar_dx + bar.x / 2, "Pitch motor plate off the left bar");
assert(pb_x - pul_w / 2 - pul_hub.y - 3 >= case_x[0] + wall, "Idler runs into the case");
assert(case_tabs_side[1][1][1] + tab.x < arm_z, "Left seam tab hits the clamp arm");
assert(pb_back - arm_over >= 6, "Clamp arm too thin over the rail");
assert(clamp_bolt_x + m4 / 2 + 1 <= pb_x - belt_w / 2 && clamp_bolt_x - m4_head[0] / 2 >= arm_x, "Clamp bolts hit the belt");
assert(case_x[1] - wall - tab.x >= bar_dx + bar.x / 2 + 1, "Right seam tab runs into the bar");
assert(shaft_z + rp_flange_r + 2 <= case_h - wall - 10, "Roll pulley hits the case's top seam tabs");
assert(pm_y + dv_hw + 2 <= case_back - wall, "Pitch motor runs into the case's back");
assert(case_back + 12 <= bar_len, "Case's back tabs off the bars");
// fans: the pitch fan under its plate over its motor, clear of the roll
// motor (all in, with its cables) and the carriage, its plate under the
// case's top; the screws self tap into the plates, their heads in the gap
assert(pf_z - fan_gap >= pb_z + mot_sq / 2, "Pitch fan sits on its motor");
assert(pf.y - fan.x / 2 >= pm_y0 && pf.y + fan.x / 2 <= pm_y1, "Pitch fan's plate off its mount");
assert(pf_knee >= pm_plate[0] + pm_plate[1] + 5, "Pitch fan's plate has no knee");
assert(pf_z + fan_screw <= case_h - wall - 1 && pf_z + fan.y + pf_t <= case_h - wall - 2, "Pitch fan's plate or screws hit the case's top");
assert(pf.x + fan.x / 2 + 2 <= rm_cable.x - 2.5 - slot || pf.y - fan.x / 2 >= car_y1 + rm_face + mot_len + mot_plug + 1, "Pitch fan runs into the roll motor");
assert(pf.y - fan.x / 2 >= car_y1 + car_l + 2, "Pitch fan runs into the carriage");
assert(fan_screw >= fan.y + min(pf_t, rf_t) && fan_screw <= fan.y + max(pf_t, rf_t) + 3 && min(fan_gap, rf_gap) >= 1.65 + 0.5, "Fan screws: too short or too long, or no room for their heads");
assert(vent_y[0] < vent_y[1] && vent_yb[0] < vent_yb[1] && vent_z[1] <= case_h - wall - 10, "Side vents do not fit");
// the roll motor's cables up its left side, over the pitch motor
assert(rm_cable.y - 2.5 >= pb_z + mot_sq / 2 + 2 && rm_cable.y + 2.5 <= case_h - wall - 2, "Roll motor's cables run into the pitch motor or the case's top");
// electronics and cables: the carrier between the carriage (all in) and
// the pitch motor, within the gap behind the rear stop, clear of the
// bay's flange and the chain's fixed end
assert(car_y1 + c_back <= pm_y - mot_sq / 2 - 3 && car_y1 + c_back <= stop_r + cable_gap, "Carrier runs into the pitch motor, or out of its gap");
assert(c_x[1] <= ce_bar - bay_fl - 3, "Carrier runs into the bay's flange");
assert(c_bottom(chain_xf - chain_out.y / 2) >= chain_out.x + 3, "Carrier runs over the chain's fixed run and its cables");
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
assert(PI / 4 * (cable_d * cable_d + 2 * mot_wire_d[0] * mot_wire_d[0] + 2 * mot_wire_d[1] * mot_wire_d[1] + fan_lead_d * fan_lead_d) <= chain_fill * chain_in.x * chain_in.y
       && cable_d + mot_wire_d[0] + 0.5 <= min(chain_in), "Cables do not fit the drag chain");
// its fixed run right of the moving one, under the carriage (the keels'
// and webs' bottoms over it), its end on the bay's front on the right bar
assert(chain_xf + chain_out.y / 2 + 0.2 + 3 + 2 <= ce_bar - 3, "Chain's fixed end off its mount");
assert(ce_tie.x + 3 <= ce_bar - bay_fl && ce_tie.y - 4 >= bay_y0, "Chain end's tie anchor off the bay's floor");
// the bay: behind the carrier (all in), its panel under the pitch motor's plugs, the cables and the socket on it
assert(bay_y0 >= car_y1 + c_back + 2, "Bay in the carrier's way");
assert(bay_panel_h <= pb_z - mot_sq / 2 - 2, "Bay's panel runs into the pitch motor's plugs");
assert(yu_x - cable_d / 2 - 6.5 >= bay_x[0] && psu_x - psu_d / 2 - 6.5 >= yu_x + cable_d / 2 + 0.5
       && iso_x - iso.x / 2 - iso_cw - tie.y - 1 >= psu_x + psu_d / 2 + 1, "Cables off the bay's panel");
// the isolator: in its cradle on the floor, under the shelf, a tie's room
// beside the cradle; its USB-B socket in the panel, the plug's moulding
// in the thinned panel; its front posts under its angled plug, which
// clears the cables on the floor
assert(iso_x + iso.x / 2 + iso_cw + tie.y + 1 <= ce_bar - bay_fl, "Isolator's cradle runs into the bay's flange");
assert(yu_x + 6 + cable_d / 2 + 1 <= iso_x - iso.x / 2 - iso_cw - tie.y, "The wheel's USB cable runs into the isolator's cradle");
assert(iso_y - usba_plug.z - 2 >= bay_y0 + 10, "Isolator's plug off the bay's floor");
assert(iso_z + iso.z <= shelf_z - 1 && iso_plug().z + usba_plug.y / 2 <= shelf_z - 3, "Isolator or its plug under the shelf");
assert(ub_z0 + usbb.y / 2 + usbb_plug.y / 2 + 2 <= bay_panel_h && ub_x + usbb_plug.x / 2 + 1 <= bay_x[1] - bay_fl, "USB-B plug's moulding off the panel");
assert(iso_z + iso_post.y <= iso_plug().z - usba_plug.y / 2 - 0.5 && iso_post.x <= (iso.x - usba_plug.x) / 2, "Isolator's front posts in its plug's way");
assert(iso_plug().z - usba_plug.y / 2 >= bay_floor_t + cable_d + 1 && iso_plug().z - 3.5 / 2 >= bay_floor_t + psu_d + 1, "Isolator's plug or lead on the cables on the floor");
assert(iso_panel >= 1 && wall - iso_panel + usbb.z >= 15, "USB-B plug reaches too little into the socket");
// the shelf: behind the rail's end, in the case; the board on it
// clear of the roll motor's reach (all in, with its plugs), its wires
// clear of the pitch motor's plugs; the cables' way up between the
// carrier (all in) and the shelf, left of the bay's flange
assert(shelf_y[0] >= stop_r + 0.5 && shelf_y[1] <= case_back - wall - 0.5 && shelf_x[1] <= case_x[1] - wall - 1, "Shelf runs over the rail or into the case");
assert(board_at.y >= car_y1 + rm_face + mot_len + mot_plug + 2, "Board in the roll motor's reach");
assert(board_at.x - board_wire >= pm_face + mot_len + mot_plug + 2, "Board's wires in the pitch motor's plugs");
assert(board_at.x + board.x + 7 <= shelf_x[1] && board_at.y >= shelf_y[0] + 10, "Board off the shelf, or no room for the cables round it");
assert(standoff >= m5_head[1] + board_under, "Board's solder on the shelf's screws");
for (y = shelf_screws) assert(y - m5_head[0] / 2 >= shelf_y[0] + 1 && y + m5_head[0] / 2 <= shelf_y[1] - 1, "Shelf's screws off it");
assert(board_z + board.z + board_up <= case_h - wall - 3, "Board's parts hit the case's top");
assert(cable_up.x - 6 >= pm_face + mot_len + mot_plug + 1 && cable_up.y - 7 >= car_y1 + c_back + 2 && cable_up.x + 6 <= ce_bar - bay_fl, "The cables' way up to the shelf");
// tube and wheel
assert(rp_hub_d / 2 + 2 <= od(z_roll[1]) / 2 - tooth_h, "Hub wider than the 60T's teeth' roots");
assert(rp_sleeve > rp_hub[1] && abs(rp_sleeve - (brg_b - brg.z / 2)) < 0.01, "The 60T's sleeve does not reach bearing B");
assert(car_y0 - (case_front + wall) >= 30, "Front blocks do not fit");
// the 60T's screws: their heads' seats in the hub, their ends in the tube's
// wall (none in the bore); the bushing's flange in front of the saddle
assert(screw_short > 0 && screw_short <= tube_wall - 1.2, "The 60T's screws: too little thread in the tube's wall, or in the bore");
assert(screw_seat >= tube_od / 2 + 4 && screw_seat <= rp_hub_d / 2 - 1, "The 60T's screws' heads do not seat in the hub");
assert(tube_end + bush_flange + 1 <= usb_y0, "Cable bushing runs into the saddle");
// bed
assert(case_x[1] - case_x[0] <= bed.x && case_d / 2 <= bed.y && case_h <= 255, "Case piece too big for the bed");
assert(bar_dx + blk.x / 2 - arm_x <= bed.x && car_l <= bed.y, "Carriage too big for the bed");
assert(shelf_x[1] - shelf_x[0] <= bed.x && shelf_y[1] - shelf_y[0] <= bed.y, "Shelf too big for the bed");
assert(ce_bar - bay_x[0] <= bed.x && case_back - ce_y[0] <= bed.y, "Bay too big for the bed");
assert(rp_sleeve - rp_hub[0] <= 255, "The 60T too tall for the printer");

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
         for (s = [-1, 1]) translate([0, 0, shaft_z]) rotate([0, -s * lug_a, 0])
            translate([-lug[0] / 2, br_t - 1, -stop_pin_r - lug[1] / 2]) cube([lug[0], lug[2] + 1, lug[1]]);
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
      // clamp bolts: M4, nut traps from below; the front clamp's in slots
      // (it slides back ct)
      for (y = [cl[0] + 4, cl[0] + clamp_l - 4, cl[1] - clamp_l + 4, cl[1] - 4]) let(t = y < cl[1] - clamp_l ? ct : 0) {
         hull() for (d = [0, t]) translate([clamp_bolt_x, y + d, arm_z - 1]) cylinder(d = m4, h = 30);
         hull() for (d = [0, t]) translate([clamp_bolt_x, y + d, arm_z - 1]) nut_trap_z(m4_nut[0], m4_nut[1] + 1);
      }
      // the roll mount: its front arm's two M4 through the front bridge
      // (heads on washers, sunk in its front)
      for (b = fa_bolts) {
         along_y(m4, -1, br_t + 1, b.x, b.y);
         along_y(m4_washer[0] + 1, -1, fa_cb, b.x, b.y);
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
         along_y(brg_ring, rp_hub[1] - 0.01, rp_sleeve);   // the sleeve to bearing B's inner ring
      }
      along_y(tube_od + 0.3, rp_hub[0] - 1, rp_sleeve + 1);
      // four M5 x 16 90° apart, into threads in the tube's wall, heads
      // sunk (each hole guides the 4.2 mm drill through both walls);
      // nothing crosses the bore; the stop screw passes in front of the
      // bottom one
      for (i = [0 : tube_screws / 2 - 1]) translate([0, 0, shaft_z]) rotate([0, i * 360 / tube_screws, 0]) translate([0, 0, -shaft_z]) {
         along_x(m5, -30, 30, rp_bolt_y, shaft_z);
         for (m = [0, 1]) mirror([m, 0, 0]) along_x(m5_head[0] + 0.5, screw_seat, 30, rp_bolt_y, shaft_z);
      }
      // the stop screw: M6 from the front through it, at the bottom, the
      // thin nut's pocket in its back
      along_y(m6, rp_hub[0] - 1, rp_y + rp_teeth / 2 + rp_flange[0] + 1, 0, shaft_z - stop_pin_r);
      translate([0, rp_y + rp_teeth / 2 + rp_flange[0] - stop_nut[1] - 0.3, shaft_z - stop_pin_r]) rotate([-90, 0, 0]) rotate(30) nut_trap_z(stop_nut[0] + 0.3, stop_nut[1] + 1);
      // lightening
      for (a = [45 : 90 : 359]) translate([0, 0, shaft_z]) rotate([0, a, 0])
         along_y(12, rp_y - 20, rp_y + 20, 37, 0);   // clear of the hub and the stop screw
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

// between bearing A's inner ring and the 60T's hub (its sleeve reaches
// bearing B's): the tube's axial load both ways
spacers = [[br_t, rp_hub[0]]];
module spacer(s) {
   difference() {
      along_y(brg_ring, s[0], s[1]);
      along_y(tube_od + 0.4, s[0] - 1, s[1] + 1);
   }
}

// ===== Motor drives (dv_*) =====

// a drive's frame: its pulley's middle at the origin, the axis along +z
// (a, towards the motor), local y up, local x across
module dv_roll() { translate([rm_x, rp_y, rm_z]) rotate([-90, 0, 0]) mirror([0, 1, 0]) children(); }   // x, z
module dv_pitch() { translate([pb_x, pm_y, pb_z]) rotate([90, 0, 90]) children(); }                  // y, z

// the housing's outline (local, 2D): round the motor's four screws
module dv_housing_2d() {
   hull() for (i = [-1, 1], j = [-1, 1]) translate([i, j] * mot_holes / 2) circle(r = dv_hr);
}
// the housing (local): from its front to the motor's face
module dv_housing() {
   translate([0, 0, dv_front]) linear_extrude(mot_a - dv_front) dv_housing_2d();
}
// the roll mount's front arm (local): the way in for the motor's screws
// and the key, past the pulley, to their pockets (through whatever joins
// the arm and the housing)
module dv_outer_cut() {
   for (i = [-1, 1], j = [-1, 1]) translate([i * mot_holes / 2, j * mot_holes / 2, dv_arm_out - 1])
      cylinder(d = m4_head[0] + 1, h = dv_front - dv_arm_out + 1.02);
}
// the housing's insides (local): the bore (the pulley, its flanges fd
// across, goes through it on the motor's shaft), the window over its grub
// screws (up), the motor's boss, the screws' pockets (from the front, open
// in front of it for the heads) and holes
module dv_inner_cut(fd) {
   translate([0, 0, dv_front - 1]) cylinder(d = fd + 2, h = mot_a - dv_front + 2);
   translate([-dv_win / 2, 0, dv_front - 1]) cube([dv_win, dv_hw + 1, pul_grub + dv_win / 2 - dv_front + 1]);
   translate([0, 0, mot_a - mot_boss[1] - 0.5]) cylinder(d = mot_boss[0] + 1, h = mot_boss[1] + 1.5);
   for (i = [-1, 1], j = [-1, 1]) translate([i, j] * mot_holes / 2) {
      translate([0, 0, dv_front - m4_head[1] - 1]) cylinder(d = m4_head[0] + 1, h = mot_a - dv_floor - dv_front + m4_head[1] + 1);
      translate([0, 0, mot_a - dv_floor - 1]) cylinder(d = m4, h = dv_floor + 2);
   }
}
// the room for the pulley between the arm and the housing (local)
module dv_pulley_cut(fd) {
   translate([0, 0, -pul_w / 2 - dv_gap[0] - 0.01]) cylinder(d = fd + 2, h = pul_w + dv_gap[0] + dv_gap[1] + 0.02);
}

// ===== Roll motor mount, on the right beam =====

// the front arm's outline (local, x and z offsets from the motor's axis):
// round the motor's axis, its foot on the beam, the push lug, the bolts, out
// to the right block
module fa_2d() {
   hull() {
      circle(r = fa_r);
      translate([bar_dx - blk.x / 2 - rm_x, z_beam - rm_z]) square([blk.x, fa_pad]);
      translate([fa_push[0] - rm_x, fa_push[1] - rm_z - 5]) square([fa_r, 10]);
      for (b = fa_bolts) translate(b - [rm_x, rm_z]) circle(r = 6 + slot);
      translate([rw_x - rm_x, z_beam - rm_z]) square([rw_x1 - rw_x, rm_z + dv_hw - z_beam]);
   }
}
// The roll motor mount: the front arm on the front bridge's back (two M4
// through the bridge into nuts in its back, slotted along x), the housing
// (the pulley's hub in its bore, the motor on its back), the right block
// resting on the beam, joining them right of the pulley and the belt, and
// the roll fan's plate along the motor. It slides along x (the belt's
// tension): the screw in the bridge's post pushes its lug, the bolts clamp
// it. Printed lying on its right side (the plate)
module roll_motor_mount() {
   difference() {
      union() {
         dv_roll() translate([0, 0, dv_arm_out]) linear_extrude(fa_t) fa_2d();
         dv_roll() dv_housing();
         translate([rw_x, fa[0], z_beam]) cube([rw_x1 - rw_x, rm_face - fa[0], rm_z + dv_hw - z_beam]);
         translate([rw_x1 - rf_t, rm_face - 0.01, rm_z - fan.x / 2]) cube([rf_t, rf_y + fan.x / 2 - rm_face + 0.01, fan.x]);
      }
      dv_roll() {
         dv_outer_cut();
         dv_inner_cut(pul_flange_d[0]);
         dv_pulley_cut(pul_flange_d[0]);
      }
      // the front arm's bolts: slots along x, the nuts' pockets in its back
      for (b = fa_bolts) {
         hull() for (s = [-slot, slot]) along_y(m4, fa[0] - 1, fa[1] + 1, b.x + s, b.y);
         hull() for (s = [-slot, slot]) along_y(m4_nut[0] / cos(30) + 0.3, fa[1] - m4_nut[1] - 0.3, fa[1] + 1, b.x + s, b.y, 6);
      }
      // the blocks' screw heads on the beam under it (it slides)
      for (y = blk_ys, i = [-1, 1], j = [-1, 1])
         hull() for (s = [-slot, slot]) translate([bar_dx + i * blk_holes.x / 2 + s, y + blk.y / 2 + j * blk_holes.y / 2, z_beam - 1])
            cylinder(d = m3_head[0] + 1, h = m3_head[1] + 1.5);
      // the roll fan's grille and its screws' pilots in the plate
      translate([rw_x1 + 1, rf_y, rm_z]) rotate([0, -90, 0]) linear_extrude(rf_t + 2) fan_grille_2d(m3_pilot);
   }
}

// ===== Fixed parts on the bars =====

// Pitch motor mount on the left bar's back end: a plate standing on the
// bar, the housing (the pulley's hub in its bore, the motor on its inner
// side, screwed on from outside), a flange down the bar's side (4 M5 into
// its side slots); its front is the rear stop, the plate and a lug out of
// it over the bar behind the rail's end. The pitch fan hangs under a
// plate from its top over the motor (a knee under it beside the fan).
// Printed on its front
module pitch_motor_mount() {
   bx = -bar_dx - bar.x / 2;              // the bar's outer side
   y0 = pm_y0;
   y1 = pm_y1;
   difference() {
      union() {
         translate([pm_plate[0], y0, z_rail]) cube([pm_plate[1], y1 - y0, pb_z + dv_hw - z_rail]);
         dv_pitch() dv_housing();
         translate([bx - 6, y0, 5]) cube([6, y1 - y0, z_rail + 6 - 5]);
         translate([bx - 6, y0, z_rail]) cube([pm_plate[0] - bx + 6, y1 - y0, 6]);
         // the stop lug over the bar, behind the rail's end
         translate([pm_plate[0] + pm_plate[1] - 0.01, y0, z_rail]) cube([-bar_dx + bar.x / 2 - (pm_plate[0] + pm_plate[1]) + 0.01, pm_lug, z_beam - z_rail]);
         // gussets outside, clear of the pulley
         for (y = [y0, y1 - 6]) translate([bx - 6, y, z_rail + 6])
            rotate([90, 0, 0]) translate([0, 0, -6]) linear_extrude(6)
               polygon([[0, 0], [pm_plate[0] - bx + 6, 0], [pm_plate[0] - bx + 6, 45]]);
         // the pitch fan's plate over the motor, up from the plate, a knee
         // under it beside the fan (over the motor's top); from the front,
         // so they print on it
         fy = pf.y + fan.x / 2 - y0;
         translate([pm_plate[0], y0, pb_z]) cube([pm_plate[1], fy, pf_z + fan.y + pf_t - pb_z]);
         translate([pm_plate[0], y0, pf_z + fan.y]) cube([pf.x + fan.x / 2 - pm_plate[0], fy, pf_t]);
         translate([pm_plate[0], y0, pb_z + mot_sq / 2 + 2]) cube([pf_knee - pm_plate[0], fy, pf_z + fan.y - pb_z - mot_sq / 2 - 1.99]);
      }
      translate([pf.x, pf.y, pf_z + fan.y - 1]) linear_extrude(pf_t + 2) fan_grille_2d(m3_pilot);
      dv_pitch() {
         dv_inner_cut(pul_flange_d[1]);
         dv_pulley_cut(pul_flange_d[1]);
      }
      for (y = [y0 + 18, y1 - 12], z = [10, 30])
         translate([bx - 7, y, z]) rotate([0, 90, 0]) cylinder(d = m5, h = 10);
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

// Belt clamp plate: on the lower strand, teeth into the belt's teeth,
// two M4 on the outside, its tongue into the left beam's slot; a block on
// it over the belt for the tensioning M4: the front clamp's on its back
// end (the screw's head), the rear clamp's on its front end (the nut, its
// pocket open at the back). Printed on its underside
module clamp(front) {
   bx = -bar_dx - blk.x / 2;
   z0 = pb_low + pld;                      // on the belt's tooth roots
   by = front ? clamp_l - cb[0] : 0;       // the block
   difference() {
      union() {
         translate([arm_x, 0, z0]) cube([bx - arm_x, clamp_l, clamp_t]);
         translate([bx - 0.01, 0, tongue_z]) cube([tongue[0], clamp_l, tongue[1]]);
         translate([pb_x - cb_w / 2, by, z0 + clamp_t - 0.01]) cube([cb_w, cb[front ? 0 : 1], cb_top - z0 - clamp_t + 0.01]);
      }
      // grooves for the belt's teeth
      for (i = [0 : 2]) translate([pb_x - belt_w / 2 - 0.5, 2.5 + i * htd + 2.5 - 1.6, z0 - 1]) cube([belt_w + 1, 3.2, tooth_h + 1.2]);
      for (y = [4, clamp_l - 4]) translate([clamp_bolt_x, y, z0 - 1]) cylinder(d = m4, h = 30);
      // the tensioning M4, the rear one's nut
      along_y(m4, by - 1, by + max(cb) + 1, pb_x, cs_z);
      if (!front) along_y(m4_nut[0] / cos(30) + 0.3, cb[1] - m4_nut[1] - 0.3, cb[1] + 1, pb_x, cs_z, 6);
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

// --- Bay: between the bars at the back, on the right bar ---

module bay() {
   yb = case_back - wall;                          // the panel's inside
   fx = ce_bar - bay_fl;                           // the flange's inner side
   tx = chain_xf + chain_out.y / 2 + 0.2;          // the chain's fixed run's outer side, the tab
   difference() {
      union() {
         // the flange on the bar's inner side, from the chain's end to the panel
         translate([fx, ce_y[0], 0]) cube([bay_fl, yb - ce_y[0], bar.y / 2]);
         // the chain's end: floor, the end link's tab
         translate([tx, ce_y[0], 0]) cube([fx - tx + 0.01, ce_y[1] - ce_y[0] + 0.01, 3]);
         translate([tx, chain_yf - 1, 0]) cube([3, chain_end_l + 2, chain_out.x - 0.5]);
         // behind the carrier: the floor, the tie anchor
         translate([bay_x[0], bay_y0, 0]) cube([fx - bay_x[0] + 0.01, yb - bay_y0, bay_floor_t]);
         translate([ce_tie.x, ce_tie.y, 0]) tie_anchor();
         // panel, the isolator's cradle, tie anchors
         translate([bay_x[0], yb, 0]) cube([bay_x[1] - bay_x[0], wall, bay_panel_h]);
         iso_cradle();
         translate([psu_x - psu_d / 2 - 3.5, yb - 12, 0]) tie_anchor();
         translate([yu_x - cable_d / 2 - 3.5, yb - 12, 0]) tie_anchor();
      }
      // the isolator's USB-B socket: its opening in the panel, the panel
      // thinned round it from outside to iso_panel for the plug's moulding
      translate([ub_x - usbb.x / 2 - 0.3, yb - 1, ub_z0 - 0.3]) cube([usbb.x + 0.6, wall + 2, usbb.y + 0.6]);
      translate([ub_x - usbb_plug.x / 2 - 0.5, yb + iso_panel, ub_z0 + usbb.y / 2 - usbb_plug.y / 2 - 0.5]) cube([usbb_plug.x + 1, wall, usbb_plug.y + 1]);
      // the isolator's tie under it, through the floor's top
      translate([iso_x - iso.x / 2 - iso_cw - 1, iso_y + iso.y / 2 - tie.x / 2, bay_floor_t - 1.5]) cube([iso.x + 2 * iso_cw + 2, tie.x, tie.y]);
      // the cables' slots, open at the bottom (laid in from below)
      translate([psu_x - psu_d / 2 - 0.3, yb - 1, -1]) cube([psu_d + 0.6, wall + 2, bay_floor_t + psu_d + 1.5]);
      translate([yu_x - cable_d / 2 - 0.3, yb - 1, -1]) cube([cable_d + 0.6, wall + 2, bay_floor_t + cable_d + 1.5]);
      // air out over the cables and the socket
      for (x = [yu_x - 4 : 6 : ub_x + 4]) translate([x - 1.5, yb - 1, 20]) cube([3, wall + 2, bay_panel_h - 24]);
      // M5 into T-nuts in the bar's lower inner slot
      for (y = [ce_y[0] + 7, ce_y[1] - 7, bay_y0 + 20, yb - 26]) translate([fx - 1, y, bar.y / 4]) rotate([0, 90, 0]) cylinder(d = m5, h = 10);
      // the end link's screws
      for (h = chain_end_holes) translate([tx - 1, chain_yf + chain_end_l - h, chain_z]) rotate([0, 90, 0]) cylinder(d = m3, h = 10);
   }
}

// the isolator's cradle on the bay's floor: two side walls with the
// ledges it rests on, posts at its front corners (beside its USB-A
// socket) that take a plug pushed in; the panel takes it pulled out. A
// tie goes round it and under it, through the walls and the ledges
module iso_cradle() {
   x0 = iso_x - iso.x / 2;
   for (s = [0, 1]) {
      // side wall and ledge
      translate([s == 0 ? x0 - iso_cw : x0 + iso.x, iso_y - 0.3, 0]) cube([iso_cw, iso.y + 0.31, iso_z + iso_cradle_h]);
      translate([s == 0 ? x0 - 0.01 : x0 + iso.x - iso_ledge[0], iso_y, 0]) cube([iso_ledge[0] + 0.01, iso.y + 0.01, iso_z]);
      // front post beside the USB-A socket
      translate([s == 0 ? x0 - iso_cw : x0 + iso.x - iso_post.x, iso_y - 0.3 - iso_cw, 0]) cube([iso_cw + iso_post.x, iso_cw + 0.01, iso_z + iso_post.y]);
   }
}

// --- Shelf: the board, on the right bar's top behind the rear stop ---

module shelf() {
   z1 = shelf_z + shelf_t;
   difference() {
      union() {
         translate([shelf_x[0], shelf_y[0], shelf_z]) cube([shelf_x[1] - shelf_x[0], shelf_y[1] - shelf_y[0], shelf_t]);
         // standoffs
         for (p = board_holes()) translate([p.x, p.y, z1 - 0.01]) cylinder(d = 7, h = standoff + 0.01);
      }
      for (p = board_holes()) translate([p.x, p.y, z1 + 1]) cylinder(d = m25_pilot, h = standoff);
      // the cables' way up: its front left corner cut away
      translate([shelf_x[0] - 1, shelf_y[0] - 1, shelf_z - 1]) cube([board_at.x - shelf_x[0], board_at.y - shelf_y[0] - 1, shelf_t + 2]);
      // M5 into T-nuts in the bar's top slot
      for (y = shelf_screws) translate([bar_dx, y, shelf_z - 1]) cylinder(d = m5, h = shelf_t + 2);
      // ties: the cables along its left edge and its front and right edges
      for (y = [board_at.y + 12, board_at.y + 40]) translate([shelf_x[0] + 2, y, shelf_z - 1]) for (dx = [0, 8]) translate([dx, 0, 0]) cube([tie.y, tie.x, shelf_t + 2]);
      for (x = [board_at.x + 10, board_at.x + 32]) translate([x, shelf_y[0] + 1.5, shelf_z - 1]) for (dy = [0, 7]) translate([0, dy, 0]) cube([tie.x, tie.y, shelf_t + 2]);
      for (y = [board_at.y + 12, board_at.y + 40]) translate([shelf_x[1] - 11, y, shelf_z - 1]) for (dx = [0, 7]) translate([dx, 0, 0]) cube([tie.y, tie.x, shelf_t + 2]);
   }
}
// the board's holes on the shelf (x, y)
function board_holes() = [for (i = [-1, 1], j = [-1, 1])
   [board_at.x + (board.x + i * board_hole_pitch.x) / 2, board_at.y + (board.y + j * board_hole_pitch.y) / 2]];

// ===== Case: two hoods, front and back, open at the bottom =====

// a fan's grille and screw holes (2D, its middle at the origin): slots
// along the local y
module fan_grille_2d(holes = 0) {
   intersection() {
      circle(d = fan_grille);
      for (x = [-fan_grille / 2 : 5 : fan_grille / 2]) translate([x - 1.5, -fan_grille / 2]) square([3, fan_grille]);
   }
   if (holes > 0) for (i = [-1, 1], j = [-1, 1]) translate([i, j] * fan_holes / 2) circle(d = holes);
}
// the side slots (2D in y, z)
module vents_2d(yr = vent_y) {
   for (y = [yr[0] : vent.y : yr[1]]) translate([y, vent_z[0]]) square([vent.x, vent_z[1] - vent_z[0]]);
}

case_tabs_side = [[case_x[0] + wall, [95, 120]], [case_x[0] + wall, [10, 30]], [case_x[1] - wall, [10, 40]]];
case_tabs_top = [-90, -10];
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
         case_bar_tabs(case_back, 1);
      }
      case_notches(case_back - wall, case_back);
      // the bay's panel (the cables in)
      translate([bay_x[0] - 0.5, case_back - wall - 1, -1]) cube([bay_x[1] - bay_x[0] + 1, wall + 2, bay_panel_h + 1.5]);
      // the grille in the top over the pitch fan; air in for the roll fan
      // through the right side (slots along z: printed upright)
      translate([pf.x, pf.y, case_h - wall - 1]) linear_extrude(wall + 2) fan_grille_2d();   // over the pitch fan
      translate([case_x[1] - wall - 1, 0, 0]) rotate([90, 0, 90]) linear_extrude(wall + 2) vents_2d(vent_yb);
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

// the VPforce board on the shelf, turned round: its terminal block on
// its +x edge (to -x), the fan headers on its +y edge (to -y), its USB
// on its -x edge (to +x)
module board_part() {
   translate([board_at.x + board.x, board_at.y + board.y, board_z]) rotate(180) {
      color("#2f4a2c") difference() {
         cube(board);
         for (i = [-1, 1], j = [-1, 1]) translate([(board.x + i * board_hole_pitch.x) / 2, (board.y + j * board_hole_pitch.y) / 2, -1]) cylinder(d = m25, h = 5);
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
// coordinates), from the chain's fixed end back under the carrier past
// the bay's tie anchor, up through the shelf's corner (cable_up) to the
// terminals; the wheel's USB cable from the fixed end to its slot, over
// the frame's rear rail
function terminals() = [board_at.x - 6, board_at.y + 30, board_z + 6];
function board_usb() = [board_at.x + board.x - 4, board_at.y + board.y - 16.5, board_z + board.z + 8];
function roll_cable_pts() = [[rm_x - 12, rm_face + mot_len + 4, rm_z + 8], [rm_cable.x, rm_face + mot_len + 4, rm_cable.y],
   [rm_cable.x, car_l + c_t + 8, rm_cable.y], [rm_ties[0].x, car_l + c_t + 3, rm_ties[0].y], [rm_ties[1].x, car_l + c_t + 3, rm_ties[1].y], [rm_ties[2].x, car_l + c_t + 3, rm_ties[2].y],
   [3, car_l + c_t + 3, usb_z1], [2, car_l - 2, chain_z], [2, mov_end, chain_z]];
function up_pts(dx) = [[cable_up.x + dx, cable_up.y + 2, 5], [cable_up.x + dx, cable_up.y, 10], [cable_up.x + dx, cable_up.y, shelf_z + shelf_t + 3]];
function roll_fixed_pts() = concat([[chain_xf - 1, chain_yf + chain_end_l - 2, chain_z], [chain_xf - 3, stop_r + 12, 4], [ce_tie.x - 5, ce_tie.y, 4]],
   up_pts(2), [[cable_up.x + 2, terminals().y - 12, board_z + 4], terminals()]);
function usb_fixed_pts() = [[chain_xf + 1, chain_yf + chain_end_l - 2, chain_z], [chain_xf + 1, stop_r + 12, cable_d / 2],
   [ce_tie.x - 9, ce_tie.y + 8, bay_floor_t + cable_d / 2], [iso_x - iso.x / 2 - iso_cw - tie.y - cable_d, iso_y - 6, bay_floor_t + cable_d / 2], [yu_x + 6, case_back - wall - 40, bay_floor_t + cable_d / 2],
   [yu_x, case_back - wall - 25, bay_floor_t + cable_d / 2], [yu_x, case_back - wall - 12, bay_floor_t + cable_d / 2], each over_rail(yu_x, cable_d)];
// the isolator's lead: out of its angled USB-A plug to the left, forward
// under the shelf to its corner, up, along its front and right edges to
// the board's USB
function iso_plug() = [iso_x, iso_y - usba_plug.z / 2, iso_z + iso_a_z];   // the plug's middle over the socket
function iso_pts() = let(yf = (shelf_y[0] + board_at.y) / 2, z = shelf_z + shelf_t + 2, p = iso_plug())
   [[p.x - usba_plug[3], p.y, p.z], [cable_up.x - 2, cable_up.y + 4, p.z], [cable_up.x - 2, cable_up.y, p.z + 6], [cable_up.x - 2, cable_up.y, shelf_z + shelf_t + 3],
      [cable_up.x + 4, yf, z], [shelf_x[1] - 6, yf, z], [shelf_x[1] - 6, board_usb().y, z], board_usb()];
// the PSU's cable: from its slot forward past the isolator, up through
// the shelf's corner to PWR
function psu_pts() = let(yb = case_back - wall)
   concat([[psu_x, yb - 20, bay_floor_t + psu_d / 2], [psu_x, cable_up.y + 8, bay_floor_t + psu_d / 2], [cable_up.x, cable_up.y + 4, 5]], up_pts(0), [[cable_up.x, terminals().y - 25, board_z + 4], terminals() + [0, -18, 0]]);
// out of the back wall at the floor, up over the frame's rear rail (a 2020
// across behind the bars' ends)
function over_rail(x, d) = [[x, case_back + 6, d / 2], [x, bar_len - 3, bar.x + d / 2 + 1], [x, bar_len + bar.x + 20, bar.x + d / 2 + 1]];
// the fans' leads to FAN1 and FAN2 on the board
function fan_header(i) = [board_at.x + board.x - [18, 30][i], board_at.y + 4, board_z + board.z + board_plug_h];
// (the roll fan's from the fan over the motor's back, with its cables
// into the chain: carriage coordinates)
function roll_fan_pts() = concat([[rf_x + fan.y / 2, rf_y + fan.x / 2 - 4, rm_z + fan.x / 2 - 4], [rf_x - 2, rm_face + mot_len + 4, rm_z + fan.x / 2 - 4]],
   [for (i = [1 : len(roll_cable_pts()) - 1]) roll_cable_pts()[i]]);
// the pitch fan's from its corner past the pitch motor's plugs, behind the
// roll motor's reach
function pitch_fan_pts() = [[pf.x + fan.x / 2 - 4, pf.y - fan.x / 2 + 8, pf_z + fan.y - 3], [pf.x + fan.x / 2 + 3, pf.y - fan.x / 2 + 8, pf_z + fan.y - 3],
   [pm_face + mot_len + mot_plug + 4, fan_header(0).y + 8, pf_z + 2], [fan_header(0).x, fan_header(0).y + 3, fan_header(0).z + 12], fan_header(0)];
// the pitch motor's from its back straight to the terminals
function pitch_cable_pts() = [[pm_face + mot_len + 4, pm_y, pb_z], [pm_face + mot_len + mot_plug, pm_y, pb_z - 6],
   [terminals().x - 6, terminals().y + 6, terminals().z], terminals() + [0, 6, 0]];

// the yoke's USB cable out of the tube's end over the saddle into the
// chain, and the roll motor's cables from its back (carriage coordinates)
module moving_cables_part() {
   cu = [usb_v - usb_r[1], usb_z1];
   color("#8a8f96") cable(concat([[0, tube_end - 10, shaft_z]],
      [for (a = [0 : 10 : 90]) [0, usb_c.x + usb_r[0] * sin(a), usb_c.y + usb_r[0] * cos(a)]],
      [for (a = [0 : 10 : 90]) [0, cu.x + usb_r[1] * cos(a), cu.y - usb_r[1] * sin(a)]],
      [[0, mov_end, chain_z]]));
   color("#b03a2e") cable(roll_cable_pts(), 5);
   color("#c22") cable(roll_fan_pts(), fan_lead_d);
}
// the fixed cables: out of the chain's fixed end back under the carrier
// and up to the shelf, the wheel's USB cable back to its slot in the
// panel, the pitch motor's straight to the board, the panel's in, up to
// the board; the three cables outside the back wall, over the rear rail
module fixed_cables_part() {
   color("#8a8f96") cable(usb_fixed_pts());
   color("#b03a2e") {
      cable(roll_fixed_pts(), 5);
      cable(pitch_cable_pts(), 5);
   }
   color("#222") {
      cable(concat([[psu_x, case_back - wall - 20, bay_floor_t + psu_d / 2]], over_rail(psu_x, psu_d)), psu_d);
      cable(psu_pts(), psu_d);
      cable(iso_pts(), 3.5);
      // the USB cable's plug in the panel, the cable up over the rear rail
      translate([ub_x - usbb_plug.x / 2, case_back - wall + iso_panel, ub_z0 + usbb.y / 2 - usbb_plug.y / 2]) cube([usbb_plug.x, 30, usbb_plug.y]);
      cable(concat([[ub_x, case_back + 30, ub_z0 + usbb.y / 2]], [for (p = over_rail(ub_x, 4)) if (p.y > case_back + 30) p]), 4);
   }
   iso_part();
}
// the USB isolator in its cradle, its angled USB-A plug
module iso_part() {
   p = iso_plug();
   color("#2f6f4f") translate([iso_x - iso.x / 2, iso_y, iso_z]) cube(iso);
   color(c_steel) translate([ub_x - usbb.x / 2, case_back - wall - usbb.z, ub_z0]) cube(usbb);
   color("#222") {
      translate([p.x - usba_plug.x / 2, iso_y - usba_plug.z, p.z - usba_plug.y / 2]) cube([usba_plug.x, usba_plug.z, usba_plug.y]);
      translate([p.x - usba_plug[3], iso_y - usba_plug.z, p.z - usba_plug.y / 2]) cube([usba_plug[3] - usba_plug.x / 2 + 0.01, usba_plug.z, usba_plug.y]);
   }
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
// the clamps, the front one in the middle of its travel, and their M4
module clamps_part(cy) {
   translate([0, cy, 0]) {
      color(c_print2) {
         translate([0, cl[0] + ct / 2, 0]) clamp(true);
         translate([0, cl[1] - clamp_l, 0]) clamp(false);
      }
      color(c_steel) let(y = cl[0] + ct / 2 + clamp_l - cb[0] - m4_washer[1]) {
         along_y(4, y, y + cs, pb_x, cs_z);
         along_y(m4_head[0], y - m4_head[1], y, pb_x, cs_z);
         along_y(m4_washer[0], y, y + m4_washer[1], pb_x, cs_z);
         along_y(m4_nut[0] / cos(30), cl[1] - clamp_l + cb[1] - m4_nut[1], cl[1] - clamp_l + cb[1], pb_x, cs_z, 6);
      }
   }
}
module carrier_part(cy) { translate([0, cy, 0]) color(c_print) carrier(); }
// what a drive holds (local): the motor's screws in their pockets
module dv_part() {
   color(c_steel) for (i = [-1, 1], j = [-1, 1]) translate([i * mot_holes / 2, j * mot_holes / 2, mot_a - dv_floor - m4_head[1]]) {
      cylinder(d = m4_head[0], h = m4_head[1]);
      cylinder(d = 4, h = mot_screw + m4_head[1]);
   }
}
// roll motor, its pulley, drive, fan and tensioning screw
module roll_motor_part(cy) {
   translate([0, cy, 0]) {
      dv_roll() {
         translate([0, 0, mot_a]) motor_part();
         pulley_part(z_roll[0], pul_flange_d[0], 1);
         dv_part();
      }
      translate([rf_x + fan.y, rf_y, rm_z]) rotate([0, -90, 0]) fan_part();
      translate([fa_push[0], fa_push[2], fa_push[1]]) rotate([0, 90, 0]) ts_part([fa_push[0] - fa_post[1], fa_push[0] - fa_post[0]]);
   }
}
module roll_belt_part(cy) {
   translate([0, cy, 0])
      color(c_belt) translate([0, rp_y - belt_w / 2, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(belt_w)
         belt_loop_2d([0, shaft_z], pd(z_roll[1]) / 2, [rm_x, rm_z], r_rm);
}
// what turns with the tube: the 60T with its stop screw, the spacer, the bush
module rolled(cy, a) {
   translate([0, cy, 0]) translate([0, 0, shaft_z]) rotate([0, a, 0]) translate([0, 0, -shaft_z]) children();
}
module roll_pulley_part(cy, a = 0) {
   rolled(cy, a) {
      color(c_print2) roll_pulley();
      color(c_steel) along_y(stop_head[0], rp_hub[0] - stop_head[1], rp_hub[0], 0, shaft_z - stop_pin_r);
   }
}
module spacers_part(cy, a = 0) { rolled(cy, a) color(c_print2) for (s = spacers) spacer(s); }
module cable_bush_part(cy, a = 0) { rolled(cy, a) color(c_print) cable_bush(); }

module fixed_part(bars = true) {
   if (bars) bars_part();
   rails_part();
   pitch_motor_mount_part();
   idler_block_part();
   stop_pads_part();
   pitch_motor_part();
   pitch_fan_part();
   idler_part();
   // electronics
   bay_part();
   shelf_part();
   board_part();
   fixed_cables_part();
}
module pitch_motor_mount_part() { color(c_print2) pitch_motor_mount(); }
module idler_block_part() { color(c_print2) idler_block(); }
module bay_part() { color(c_print) bay(); }
module shelf_part() { color(c_print2) shelf(); }
// the rubber pads on the stops: the idler block's back, the pitch motor
// mount's front
module stop_pads_part() {
   color(c_rubber) for (y = [stop_f, stop_r - bump]) translate([-bar_dx - bar.x / 2, y, z_blk]) cube([bar.x, bump, beam_h]);
}
// a tensioning screw: its end at the origin, along -z; the lug's faces
// (motor side, other side) from it: the nut in its pocket on its washer,
// the jam nut
module ts_part(lug) {
   color(c_steel) {
      translate([0, 0, -ts]) cylinder(d = 5, h = ts);
      translate([0, 0, -lug[0] - ts_pocket[1] - m5_washer[1]]) difference() {
         cylinder(d = m5_washer[0], h = m5_washer[1]);
         translate([0, 0, -1]) cylinder(d = m5, h = 3);
      }
      translate([0, 0, -ts - m5_head[1]]) cylinder(d = m5_head[0], h = m5_head[1]);
      for (z = [-lug[0] - m5_nut[1], -lug[1] - m5_nut[1]])
         translate([0, 0, z]) cylinder(d = m5_nut[0] / cos(30), h = m5_nut[1], $fn = 6);
   }
}
// pitch motor, its pulley and drive
module pitch_motor_part() {
   dv_pitch() {
      translate([0, 0, mot_a]) motor_part();
      pulley_part(z_pitch, pul_flange_d[1], 1);
      dv_part();
   }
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
module pitch_fan_part() {
   translate([pf.x, pf.y, pf_z]) fan_part();
   color("#c22") cable(pitch_fan_pts(), 2);
}

module case_part() {
   case_front_part();
   case_back_part();
}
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
rotate([90, 0, 0]) carriage(); // Make module carriage petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, -rp_hub[0]]) rotate([90, 0, 0]) translate([0, 0, -shaft_z]) roll_pulley(); // Make module roll_pulley petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, -spacers[0][0]]) rotate([90, 0, 0]) translate([0, 0, -shaft_z]) spacer(spacers[0]); // Make module spacer petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, rw_x1]) rotate([0, 90, 0]) roll_motor_mount(); // Make module roll_motor_mount petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, -pm_y0]) rotate([90, 0, 0]) pitch_motor_mount(); // Make module pitch_motor_mount petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, idl_top]) mirror([0, 0, 1]) idler_block(); // Make module idler_block petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, -(pb_low + pld)]) clamp(true); // Make module clamp_front petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, -(pb_low + pld)]) clamp(false); // Make module clamp_rear petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, case_h]) mirror([0, 0, 1]) case_front_hood(); // Make module case_front petg
translate([0, 0, case_h]) mirror([0, 0, 1]) case_back_hood(); // Make module case_back petg
translate([0, 0, -c_z0]) carrier(); // Make module carrier petg
bay(); // Make module bay petg
translate([0, 0, -shelf_z]) shelf(); // Make module shelf petg wall_loops=4 sparse_infill_density=40%
translate([0, 0, tube_end + bush_flange]) rotate([-90, 0, 0]) translate([0, 0, -shaft_z]) cable_bush(); // Make module cable_bush petg

// The interactive 3D view's parts (viewer/), each moved by its offset when
// exploded, like exploded_view() (e = 40: the carriage and what rides on
// it up 2 e, the case 5 e; spread further here), the tube half out
// (car_y(0.5), the main view's), and the case
//bars_part(); // Make part bars 0,0,0
//rails_part(); // Make part rails 0,0,20
//stop_pads_part(); // Make part stop_pads 0,0,0
//pitch_motor_mount_part(); // Make part pitch_motor_mount 0,0,0
//pitch_motor_part(); // Make part pitch_motor -60,0,0
//idler_block_part(); // Make part idler_block 0,0,0
//idler_part(); // Make part idler -60,0,0
//pitch_belt_part(); // Make part pitch_belt -30,0,0
//bay_part(); // Make part bay 0,60,0
//shelf_part(); // Make part shelf 0,0,40
//board_part(); // Make part vpforce_board 0,0,60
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
//spacers_part(car_y(0.5)); // Make part spacer 0,-30,80
//cable_bush_part(car_y(0.5)); // Make part cable_bush 0,40,80
//carrier_part(car_y(0.5)); // Make part carrier 0,30,110
//translate([0, car_y(0.5), 0]) moving_cables_part(); // Make part moving_cables 0,0,80
//case_front_part(); // Make part case_front 0,-40,200
//case_back_part(); // Make part case_back 0,40,200
//pitch_fan_part(); // Make part pitch_fan 0,0,40

//assembled_view(0.5, 0); // Make view main 62,0,-35
//assembled_view(0.5, 0, case = true); // Make view case 62,0,-35
//assembled_view(1, 60); // Make view out 70,0,-60
//assembled_view(0, 0); // Make view top 0,0,0
//assembled_view(0.5, 0); // Make view side 90,0,90
//carriage_view(); // Make view carriage 60,0,150
//assembled_view(0, 0); // Make view cables 50,0,215
//exploded_view(); // Make view exploded 55,0,-35
