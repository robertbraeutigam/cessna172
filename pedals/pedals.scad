// Rudder pedals: sliding pedals with toe brakes, linked by a rocker
//
// The 172's pilot rudder pedals on the floor under the desk. Each pedal
// slides straight forward and back (the airplane's pedals move fore and aft,
// keeping their angle), pushing one forward pulls the other back. The pad
// is the airplane's, measured off photos of a real one: straight sided, 4 x 3
// pockets in a raised lattice on its upper face, a grooved ledge bent out
// nearly level toward the pilot at its bottom between the side plates
// (cheeks). Each cheek is a rim along the face and over the ledge (on past
// the ledge's front edge, which it hides from the side), a foot down from
// there, a web standing out of the rim behind and
// under it (a notch at the face's back edge) round the hinge, its back
// straight from the notch down to its bottom behind the hinge (the
// airplane's lug round the brake's eye is left off: it carries nothing
// here, the horn takes the brake), its bottom straight from there to the
// foot. It turns on a pin near the cheeks' bottom, behind the face. A push on the
// ledge (the ball of the foot) only moves the rudder; pressing the top with
// the toes pitches the pad forward onto its master cylinder: that wheel's
// toe brake.
//
// Mechanism:
// - Slides: each pedal's carriage runs on two 10 mm rods (rod_dx either
//   side of the pedal's middle) on four LM10UU linear bearings pressed into
//   its bores. The rods sit in bought SK10 supports on two bars of the base
//   (y = 0 and y_front). The carriage's ends come against rubber washers on
//   the supports at full travel: the stops, so the pilot's stomp goes into
//   the base, not into the linkage.
// - Pedal: a 2020 post stands in a socket on the carriage (an M5 up into
//   its tapped end), the printed hinge bracket on its top (an M5 down into
//   the other end). The bracket's two ears carry the pad's hinge, an M5
//   bolt through the pad's cheeks, the ears and the pad's horn. The ears
//   reach out to the cheeks (ear_play): they hold the pad sideways, not
//   the cylinder's eyes.
// - Toe brakes: the pad's horn reaches forward from the hinge to the master
//   cylinder's top eye; pitching the pad forward pushes the eye down and the
//   cylinder's rod in. The cylinder stands in front of the carriage (its
//   bottom eye in a clevis there) and moves with it. It is a printed tube:
//   a compression spring under a piston (the brake's feel; it also holds the
//   pad back, the piston against the cap) and a slide pot in a box on its
//   front whose lever reaches through a slot into a notch in the piston:
//   the brake's position. Fully pressed, the pad's back lies on the ears'
//   tops (rubber there): the bracket takes the stomp, not the cylinder.
//   The hinge is low and behind the face, so a push on the ledge has little
//   lever about it: a push square onto the ledge's top turns the pad back,
//   and the spring's preload holds it against one tilted forward by the
//   sole's friction (echo ledge_force_N: such a push on the ledge's middle
//   that starts to brake; negative: it turns the pad back too).
// - Coupling: an M5 rod end on a boss on each carriage (outboard), an M5
//   threaded rod forward to a rod end on the rocker, a 2020 bar turning on
//   a vertical M8 bolt (two 608 in its hub) on a printed post on the
//   rocker bar, ahead of the cylinders (the pedals are too close for the
//   rocker between them). Left pedal forward = the rocker's left end
//   forward = its right end back = the right pedal back. The threaded rods
//   set the pedals level (both rod ends' lock nuts).
// - Centring (the rudder's feel): a bungee, as the airplane's steering
//   bungees: a printed tube across the base's front bar, centred, a
//   compression spring in each half, each pressing a washer inward onto
//   two stop screws in the middle. An M8's head between the washers rides
//   in the tube, its shank up through a slot in the tube's top into a fork
//   on a lever forward on the rocker's middle: turning the rocker pushes
//   one washer out, the other stays on its stops. The springs' preload is
//   the breakout, the pedals do not move under it. So a toe press, whose forward push the slides pass on to the
//   rudder, stays under the breakout and does not move the rudder
//   (echo toe_push_N against breakout_N); a push on the ledge does.
// - Rudder sensor: a gear sector under the rocker's hub turns a 10k rotary
//   pot on the post (gear_ratio up), the rocker's turn becomes most of the
//   pot's.
// - Board: an ESP32 DevKit in a box on the right rail, a Bluetooth (BLE)
//   game controller (pedals.ino): rudder, left brake, right brake as three
//   axes, which X-Plane takes as yaw and the toe brakes directly. It is not
//   a MobiFlight board (README.md says why). USB only powers it.
// - Base: a ladder of 2020 on the floor (two rails, the heel bar, the rear
//   and front slide bars, the rocker bar, the bungee's bar), rubber pads
//   under the rails, a 12 mm plywood heel board for the heels on printed
//   risers on the rails, over the rear rod supports and the carriages'
//   back ends at their stop (car_under: their tower and boss sloped down
//   there): with the pedal fully forward the heel comes up to the rear
//   bar, where those stand (echo heel_y: a small foot's heel then,
//   heel_ball).
//
// Coordinates: x to the pilot's right, y forward (away from the pilot), z
// up; 0 on the floor, on the rear slide bar's middle, in the middle between
// the pedals. A pedal's own frame (carriage, post, bracket, cylinder): x
// from the pedal's middle (inboard is -x on the right pedal; the left one
// is its mirror image), y from the carriage's middle, z as above. The pad's
// frame (pad()): x as the pedal's, y = v out of its back (forward), z = u
// up the pad, both from the hinge.
// Travel: a pedal's s forward from the middle (mm); the pad's lean lam from
// vertical, its top forward: lean0 at rest, lean0 + brake pressed.
//
// Prints (PETG): the pads standing on their bottoms, the carriages on their
// back ends, the brackets on their skirts, the cylinders' tubes standing,
// the rest on their flat sides.
//
// Parts to buy (README.md): 2020 extrusion, 10 mm rod (rod_len), 8x SK10,
// 8x LM10UU, 2x M5 hinge bolts (hinge_bolt), 2x 608 bearings, M8 x 60 bolt
// and nut, 4x M5 rod ends with M5 threaded rod, the bungee's 2x compression
// springs (bungee_*), 2x brake compression springs (bspring_*), 2x 75 mm
// slide pots (60 mm travel), a 10k rotary pot, an ESP32 DevKit, M3/M4/M5 screws and T-nuts.

$fn = 48;

// Preview: the left pedal's travel (the right one follows), the brakes 0..1
view_s = 0;
view_brake = [0, 0];
explode = 40;

// --- Pilot and pedals, MEASURE (the frame places them: pedals_y) ---
pedal_dx = 75;               // a pedal's middle from the middle: 150 mm centres, as the airplane's
travel = 60;                 // a pedal's travel forward (and back) from the middle
lean0 = 30;                  // the pad's lean, its top forward, at rest (the ledge nearly level)
brake = 16;                  // the toe brake's travel (degrees)
design_load = 300;           // N: a stomp on a pad's middle at the stop

// --- Base: 2020, M5 T-nuts ---
ext = 20;
feet_h = 4;                  // rubber pads under the rails
base_w = 340;                // outside the rails (the pads and the rod supports inside them)
y_heel = -260;               // the heel bar's middle
heel_t = 12;                 // plywood heel board
riser = [20, 40, 36];        // printed blocks on the rails under it: across, along, height (it clears the rear supports)
riser_y = [-215, -125, -45]; // their middles along each rail (clear of the bars' joints)
riser_floor = 6;             // under the M5's head
heel_ball = 185;             // a small foot, heel to ball (MEASURE yours): its heel stays on the board
m5_d = 5.3;
m5_head = [9.5, 2.8];        // button head
m5_nut = 8.1;                // across flats (+ play)
bar_top = feet_h + ext;
rail_x = base_w / 2 - ext / 2;                // the rails' middles
bar_len = base_w - 2 * ext;                   // the bars between the rails

// --- Slides: 10 mm rods in SK10 supports, LM10UU bearings, MEASURE ---
rod_d = 10;
rod_dx = 38;                 // the rods either side of the pedal's middle
sk = [42, 14, 32.8, 20];     // SK10: width (x), thickness (y), height, the rod's axis over its foot
sk_holes = 32;               // its two M5 holes apart (x)
lm = [19, 29];               // LM10UU: OD, length
lm_seat = 19.1;
lm_c0 = 549;                 // N: its static load rating
bumper = 3;                  // rubber washer on the rod at each support (the stops)

// --- Carriage ---
car_len = 110;               // along y
boss_r = lm[0] / 2 + 4;      // round the bearings
tower = [32, 74];            // the post's socket: across x and y, its top
car_sock = 32;               // the socket's depth
car_under = 20;              // its back end slides under the heel board at its stop (the tower and boss sloped down there)
link_dx = 35;                // the rod end's boss outboard of the pedal's middle (a spare one as far inboard)
clevis_t = 6;                // the cylinder's clevis plates

// --- Pad: the toe brake (in its frame) ---
// The airplane's pad, measured off photos of a real one (its side plate
// against its face's length), MEASURE: [v, u] points from the hinge pin.
pad_top = 120;               // its top over the hinge
pad_w = 120;                 // across (straight sides)
pad_r = 6;                   // the top corners
face_v = [-29, -23];         // the face plate behind the hinge (toward the pilot)
grid = [4, 3];               // the pockets in the face: columns, rows
grid_u = [12, 114];          // ... from, to up the pad
grid_rib = 4;                // the lattice between the pockets
grid_raise = 2.5;            // the lattice stands out of the face (the pockets' depth)
ledge_u = 9;                 // where the ledge's top leaves the face
ledge_len = 51;              // its top, out toward the pilot
ledge_ahead = 11;            // the side plates reach on past its front edge (along it)
ledge_ang = 53;              // its top from straight down the face (the pad's bend: 180 - this)
flange = 7;                  // the side plates stand out of the ledge
groove = 1.4;                // three round grooves across the ledge's front (radius)
pad_flat = 37;               // its bottom is level at this lean (it stands on it)
pad_low = 7;                 // its bottom under the hinge
foot_u = -56;                // the side plates' feet under the ledge's front: their bottom
cheek_t = 5;                 // the side plates' thickness
cheek_top = [-21, 117];      // their top's back corner (just behind the face's)
notch = [1, 51];             // the notch at the face's back edge
cheek_back = 12;             // the side plates' back on their bottom: past the hinge (along the bottom)
rim_in = [[-46, -24], [-18, -3.5], [-5, 60]];   // the web's edge: the rim round the face and the ledge in front of it
web_proud = 1.2;             // the web (round the hinge) stands out of the rim
lug_p = [40, 33];            // the horn's eye (the cylinder's top eye's M4)
rib = [4, 10];               // two ribs up the plate's back: thickness, depth
rib_x = 25;
horn_x = 5.5;                // the horn's two plates from the middle (the cylinder's top eye between)
horn_t = 6;
horn_r = 8;
hinge_r = 8;                 // the boss round the hinge bolt
rubber = 1.5;                // on the ears' tops (the brake's stop)

// --- Hinge bracket ---
ear_play = 0.5;              // each ear to its cheek: the ears hold the pad sideways
ear_x = [38, pad_w / 2 - cheek_t - ear_play];   // its ears, out to the cheeks
ear_top = 27;                // the ears' tops (the stop) over the hinge
bp_t = 6;                    // its plate under the ears
bp_drop = 21;                // the plate's top under the hinge (clear of the pad)
skirt = [26, 29];            // round the post's top: across, height (50 degrees out to the plate)
brk_sock = 32;               // the socket's depth

// --- Brake cylinder: a printed tube, piston, spring, slide pot ---
cyl_od = 24;
cyl_bore = 16;
cyl_eye = [12, 10];          // the eyes: diameter, width
m4_hole = 4.3;
rod_m6 = 6;                  // M6 threaded rod: piston to top eye
rod_out = 26;                // the rod out of the cap to the top eye, at rest
cap_t = 6;
piston_len = 12;
anchor_z = 36;               // the clevis's eye on the carriage's front
// Compression spring, MEASURE: light, so a toe press stays under the
// rudder's breakout
bspring_od = 14;
bspring_wire = 1.4;
bspring_free = 61;
bspring_solid = 14;
bspring_rest = 49;           // its length at rest (preload: free - rest)
bspring_rate = 2.5;          // N/mm (about: wire 1.4, mean diameter 12.6, 8 coils)
// Slide pot: the 75 mm one with 60 mm travel, as the carb heat's and the
// primer's (small_pot_* in throttle/throttle_box.scad, pot_* in
// switchpanel/primer.scad), MEASURE. The brake uses the top of its travel,
// so the box stays inside the tube's top and hangs below its bottom eye.
spot_body = [75, 10, 6];     // length (along the axis), width (x), height (forward)
spot_travel = 60;            // centred on the body
spot_tabs = 5;               // its solder tabs past its bottom end, wires bent along
spot_lever = [1, 5];         // the lever (ear) section: across (x), along the axis
spot_lever_cut = 9;          // the lever cut to this over the body
spot_wall = 2;               // the pot's box's walls

// --- Rocker ---
rocker_bolt = [8, 60];       // M8 hex head: diameter, length
rocker_hub = [70, 28];       // along x, along y
re_w = 8;                    // rod end: the ball's width
re_d = [5, 16];              // its bolt, the eye's diameter
re_up = 5;                   // the ball's middle over the rocker's top (washer, half ball)
rocker_ahead = 60;           // the rocker bar ahead of the front slide bar (clear of the cylinders)

// --- Centring: the bungee, a centred double spring tube ---
bungee_r = 60;               // the lever's fork ahead of the rocker's pivot
// Compression springs (two), MEASURE
bungee_od = 19;
bungee_wire = 2.2;
bungee_free = 107;
bungee_solid = 40;
bungee_rest = 80;            // its length in the tube (the preload: free - rest)
bungee_rate = 3;             // N/mm (about: wire 2.2, mean diameter 17, 16 coils)
bungee_bore = 21;
bungee_wall = 3;
washer = [20, 1.6];          // M5 fender washer: OD, thickness
pin_head = [13, 5.3, 15];    // M8 hex head: across flats, thickness, across corners
pin_d = 8;
stop_in = 2;                 // the stop screws (M3 x 5) into the bore
cap_in = 10;                 // an end cap's spigot in the tube
cap_end = 4;                 // its end wall
fork_t = 8;                  // the lever's fork plate

// --- Gear sector and pot ---
gear_m = 1;
gear_play = 0.15;
sector_z = 48;               // the sector's teeth (a whole gear)
pinion_z = 20;
gear_t = 6;
pot_d = 17;                  // 16 mm rotary pot (10k linear): body, MEASURE
pot_bush = [7, 7];           // its bushing: thread, length
pot_shaft = [6, 15];         // its D shaft over the bushing
pot_turn = 270;
bracket_t = 5;

// --- ESP32 and its box ---
// ESP32 DevKit (ESP32-WROOM-32, 30 pins), MEASURE: the board along y, its
// micro USB jack at the -y end, the module's antenna at the +y end, the
// header pins down (the wires soldered onto them)
esp_board = [28.3, 51.5, 1.6];
esp_usb = [8, 3];            // micro USB jack: width, height over the board
esp_under = 11;              // the header pins under the board, with the wires on them
esp_over = 5;                // the module, the jack and the buttons over it
esp_ledge = 3;               // the board rests on ledges under its two ends (no pins there)
box_wall = 2;
box_in = [esp_board.x + 0.6, esp_board.y + 0.6, esp_under + esp_board.z + esp_over];
pilot_d = 2.8;               // M3 self tapping

print_allow = 15;            // MPa: printed PETG, bending and bearing (as yoke/ffb.scad)
bed = [255, 255];
gitrev_depth = 0.4;

// --- Derived ---
rod_z = bar_top + sk[3];
y_front = 2 * (travel + car_len / 2 + bumper + sk[1] / 2);   // the front slide bar: the stops at +-travel
y_c0 = y_front / 2;                           // the carriages' middles, centred
heel_z = bar_top + riser[2];                  // the heel board's underside
heel_front = y_c0 - travel - car_len / 2 + car_under;   // its front edge: over the rear supports and the carriage's back at its stop
rod_len = y_front + sk[1];
y_rocker = y_front + rocker_ahead;            // the rocker's post on the rocker bar
y_bungee = y_rocker + bungee_r;               // the bungee's tube across, centred under the lever's fork
y_bbar = y_bungee + 22;                       // its bar, ahead of it (the tube's foot's screws clear it)
rail_y = [y_heel - ext / 2, y_bbar + ext / 2];
lean_f = lean0 + brake;
// the cylinder's bottom eye, on the carriage's front (pedal frame [y, z])
anchor = [car_len / 2 + cyl_od / 2 + 2, anchor_z];
// the cylinder at rest: bottom eye to top eye
cyl_rest = cyl_eye[0] / 2 + 4 + bspring_rest + piston_len + cap_t + rod_out;
// the hinge (pedal frame [y, z]): the horn's eye straight over the bottom eye at rest
// a point [v, u] of the pad's frame turned to lean lam (from the hinge)
function pad_rot(p, lam) = [p[0] * cos(lam) + p[1] * sin(lam), -p[0] * sin(lam) + p[1] * cos(lam)];
hinge = [anchor[0], anchor_z + cyl_rest] - pad_rot(lug_p, lean0);
// a point [v, u] of the pad's frame at lean lam, in the pedal's [y, z]
function pad_pt(p, lam) = hinge + pad_rot(p, lam);
function lug(lam) = pad_pt(lug_p, lam);
function cyl_len(lam) = norm(lug(lam) - anchor);
cyl_full = cyl_len(lean_f);
stroke = cyl_rest - cyl_full;
cyl_top = cyl_rest - rod_out;                 // the tube's top (the cap's face), from the bottom eye
bore_top = cyl_top - cap_t;
piston0 = bore_top - piston_len;              // the piston's bottom at rest
bore_bottom = piston0 - bspring_rest;
notch_s = piston0 + piston_len / 2;           // the lever at rest
spot_s = cyl_top - spot_wall - 0.2 - spot_body[0] / 2;   // the pot's middle: its box flush with the tube's top
spot_box = [spot_s - spot_body[0] / 2 - 0.2 - spot_tabs - spot_wall, cyl_top];   // the box along the axis
spot_back = cyl_od / 2 - 0.5 - spot_wall;     // the box's back, clear of the clevis below the tube
// the box's lowest point over the floor at lean lam (the cylinder tilts about its bottom eye)
function cyl_tilt(lam) = let(d = lug(lam) - anchor) atan2(d[0], d[1]);
function spot_low(lam) = anchor_z + min([for (y = [spot_back, cyl_od / 2 + spot_body[2] + spot_wall + 1.6])
   -y * sin(cyl_tilt(lam)) + spot_box[0] * cos(cyl_tilt(lam))]);
// the ears' tops' back corner (the stop), from the hinge [y, z]: the plate's back on it at full brake
ear_e = [(face_v[1] + rubber + ear_top * sin(lean_f)) / cos(lean_f), ear_top];
bp_top = hinge[1] - bp_drop;
brk_z0 = bp_top - bp_t - skirt[1];            // the bracket's bottom
brk_y = [-skirt[0] / 2, hinge[0] + hinge_r];  // its plate along y
post_z = [tower[1] - car_sock, brk_z0 + brk_sock];   // the 2020 post: bottom, top
post_len = post_z[1] - post_z[0];
hinge_bolt = pad_w + 2 * web_proud + 16;   // M5 through both cheeks, washer and nut
// the coupling: the rocker's ends over the carriages' rod ends (along y)
rocker_r = pedal_dx + link_dx;
rocker_len = 2 * (rocker_r + 12);
link0 = y_rocker - y_c0;                      // the link between its rod ends' middles
z_rocker = bar_top + sk[2] + 3;               // the rocker's underside, over the front supports
z_link = z_rocker + ext + re_up;              // the rod ends' balls
function lc(phi) = link0 - sqrt(link0 * link0 - pow(rocker_r * (1 - cos(phi)), 2));
// the rocker's turn (its left end forward) with the left pedal at s
function phi_of(s, n = 6, p = undef) =
   n == 0 ? p : phi_of(s, n - 1, asin((s - (p == undef ? 0 : lc(p))) / rocker_r));
// the right pedal's travel at the rocker's turn phi
function s_right(phi) = -rocker_r * sin(phi) + lc(phi);
phi_max = phi_of(travel);
s_back = s_right(phi_max);                    // the other pedal, the left one at its stop
gear_ratio = sector_z / pinion_z;
gear_a = gear_m * (sector_z + pinion_z) / 2;  // pinion axis from the rocker's
pinion_y = y_rocker - gear_a;
pot_max = phi_max * gear_ratio;
hub_h = 2 * 7 + 2 + 7;                        // the rocker's hub: two 608, a shoulder between, the M8 nut over them
z_hub = z_rocker - hub_h;
post_top = z_hub - 1;                         // a washer between
z_bracket = z_hub - 3 - bracket_t;            // the pot's bracket's underside
// the bungee (along x from its middle): under the rocker, on its bar.
// The pin keeps its y, so it slides out along the fork's slot (to
// bungee_r / cos) and travels bungee_r * tan across
z_bungee = bar_top + 20;
bungee_stroke = bungee_r * tan(phi_max);
bungee_d = bungee_bore + 2 * bungee_wall;
wash_x = pin_head[0] / 2 + 0.3;               // the washers' inner faces at rest (on the stops)
stop_x = wash_x - 1.6;                        // the stop screws (M3) just inside them
spring_x = wash_x + washer[1];
tube_half = spring_x + bungee_rest + cap_in;  // the tube from its middle to an end
fork_z = z_bungee + bungee_d / 2 + 1;         // the fork's underside
fork_slide = bungee_r * (1 / cos(phi_max) - 1);
pin_len = ceil(fork_z + fork_t + 1.6 + 8 - (z_bungee + pin_head[1] / 2));
lever_t = 20;                                 // the lever's arm, square
esp_box_at = [rail_x, 120, bar_top];
rod_m6_len = round(cyl_rest - cyl_eye[0] / 2 - piston0);   // M6: from the piston's nut to the top eye's
// forces
// the rudder: the bungee's force on the lever over the rocker (the cosines cancel)
f_breakout = bungee_rate * (bungee_free - bungee_rest) * bungee_r / rocker_r;
f_pedal = bungee_rate * (bungee_free - bungee_rest + bungee_stroke) * bungee_r / rocker_r;
lever_sig = 6 * bungee_rate * (bungee_free - bungee_rest + bungee_stroke) * (bungee_r - ext / 2) / pow(lever_t, 3);
// the M8's shank: the full force from the head to the fork's middle (its core 6.5 mm)
pin_sig = bungee_rate * (bungee_free - bungee_rest + bungee_stroke) * (fork_z + fork_t / 2 - z_bungee) / (PI * pow(6.5, 3) / 32);
u_toe = pad_top - 35;                                  // the toes on the pad
// the toes' push to hold the pad at lean lam, square onto the face; its
// forward part goes through the slides into the rudder
function f_toe(lam) = bspring_rate * (bspring_free - bspring_rest + cyl_rest - cyl_len(lam)) * (lug(lam)[0] - hinge[0]) / u_toe;
f_brake = f_toe(lean_f);
f_toe_fwd = max([for (b = [0 : 0.1 : 1]) let(lam = lean0 + b * brake) f_toe(lam) * cos(lam)]);
// the cylinder's front (its pot's cover, room for its lean pressed) ahead of the carriage's middle
cyl_front = anchor[0] + cyl_od / 2 + spot_body[2] + 2 + 1.6 + 6;
// the ledge's top [v, u] at t (0: at the face, 1: its front edge), its outward normal
ledge_a = [face_v[0], ledge_u];
ledge_b = ledge_a + ledge_len * [-sin(ledge_ang), -cos(ledge_ang)];
ledge_v = ledge_b[0];                         // its front edge
function ledge_pt(t) = ledge_a + t * (ledge_b - ledge_a);
ledge_n = [(ledge_b - ledge_a)[1], -(ledge_b - ledge_a)[0]] / norm(ledge_b - ledge_a);
// a push on the ledge's middle: its moment about the hinge per N (positive
// brakes) square onto it, and pushing forward with the sole's friction
// (mu, the push tilted up the ledge toward the face): the force that starts
// to brake against the spring's preload
mu = 0.5;
ledge_mid = ledge_pt(0.5);
function ledge_t(f) = ledge_mid[1] * f[0] - ledge_mid[0] * f[1];
ledge_sq = ledge_t(-ledge_n);
f_ledge = bspring_rate * (bspring_free - bspring_rest) * (lug(lean0)[0] - hinge[0])
        / ledge_t(-ledge_n + mu * (ledge_a - ledge_b) / norm(ledge_a - ledge_b));
// the pad's outline (its frame): the side plates' front top (past the ledge's
// front edge) and where they meet the face's front (the lattice), the foot's
// front and back on its bottom, the side plates' back on it (the bottom
// level at pad_flat, pad_low under the hinge)
face_f = face_v[0] - grid_raise;
pad_a = ledge_b + ledge_ahead * (ledge_b - ledge_a) / ledge_len + flange * ledge_n;
pad_b = let(d = (ledge_b - ledge_a) / ledge_len, o = ledge_a + flange * ledge_n) o + (face_f - o[0]) / d[0] * d;
pad_g = [pad_a[0], foot_u];
function bot_v(u) = (u * cos(pad_flat) + pad_low) / sin(pad_flat);   // the bottom at u
pad_f = [bot_v(foot_u), foot_u];
cheek_b = pad_rot([cheek_back, -pad_low], -pad_flat);
pad_bottom = [pad_g, pad_f, cheek_b];
// the pad's lowest point over the floor at lean lam
function pad_low_z(lam) = min(concat([for (p = pad_bottom) pad_pt(p, lam)[1]], [lug(lam)[1] - horn_r]));
// the side plates' back at u (straight from the notch to their bottom: less than they are)
function lerp_v(a, b, u) = a[0] + (b[0] - a[0]) * (u - a[1]) / (b[1] - a[1]);
function back_v(u) = u >= notch[1] ? lerp_v(notch, cheek_top, u) : u >= cheek_b[1] ? lerp_v(notch, cheek_b, u) : bot_v(u);
u_mid = (ledge_u + pad_top) / 2;
z_mid = pad_pt([face_v[0], u_mid], lean0)[1];   // the pad's middle over the floor
// the stomp: the bearings (the moment over the carriage's two bearing pairs), the post in its sockets
lm_load = design_load * (z_mid - rod_z) / (car_len - lm[1]) / 2;
sock_p = [6 * design_load * (z_mid - tower[1]) / (ext * car_sock * car_sock),
          6 * design_load * (z_mid - brk_z0) / (ext * brk_sock * brk_sock)];
// the pad's plate across at u, its section with the cheeks and the ribs (v
// from the face): at the ears (the stop) and at the notch (the cheeks least deep)
stop_u = ear_e[0] * sin(lean_f) + ear_e[1] * cos(lean_f);
function pad_sig(u) = let(
   cv = back_v(u),
   sec = [[pad_w - 2 * cheek_t, face_v[1] - face_v[0], 0],
          [2 * cheek_t, cv - face_v[0], 0],
          [2 * rib[0], rib[1], face_v[1] - face_v[0]]],      // [width, depth, from the face]
   a = [for (r = sec) r[0] * r[1]],
   c = (a[0] * (sec[0][1] / 2) + a[1] * (sec[1][1] / 2) + a[2] * (sec[2][2] + sec[2][1] / 2)) / (a[0] + a[1] + a[2]),
   i = sec[0][0] * pow(sec[0][1], 3) / 12 + a[0] * pow(sec[0][1] / 2 - c, 2)
     + sec[1][0] * pow(sec[1][1], 3) / 12 + a[1] * pow(sec[1][1] / 2 - c, 2)
     + sec[2][0] * pow(sec[2][1], 3) / 12 + a[2] * pow(sec[2][2] + sec[2][1] / 2 - c, 2))
   design_load * (u_mid - u) * max(c, cv - face_v[0] - c) / i;
pad_stress = max(pad_sig(stop_u), pad_sig(notch[1]));
pad_hi = max([for (p = [[face_f, pad_top], cheek_top]) pad_pt(p, lean0)[1]]);
// the pad standing on its bottom (as it prints): its length, height
pad_flat_size = [pad_rot(lug_p, pad_flat)[0] + horn_r - pad_rot(pad_g, pad_flat)[0],
                 pad_rot([face_f, pad_top], pad_flat)[1] + pad_low];

// a small foot fully forward: its ball on the ledge's middle, its heel on the board
ball = (pad_pt(ledge_a, lean0) + pad_pt(ledge_b, lean0)) / 2 + [y_c0 + travel, 0];
heel_y = ball[0] - sqrt(heel_ball * heel_ball - pow(ball[1] - heel_z - heel_t, 2));

echo(heel_y = heel_y, heel_rise = ball[1] - heel_z - heel_t);
echo(pedals_size = [base_w, rail_y[1] - rail_y[0], pad_hi], pedals_dx = pedal_dx,
     pedals_back = -rail_y[0], pedals_pad_y = y_c0 + hinge[0], other_pedal = s_back,
     rocker_phi = phi_max, pot_turn = 2 * pot_max, brake_stroke = stroke,
     breakout_N = f_breakout, rudder_force_N = f_pedal, brake_force_N = f_brake, toe_push_N = f_toe_fwd,
     ledge_force_N = f_ledge, ledge_square_Nmm_per_N = ledge_sq, lever_MPa = lever_sig,
     bearing_load_N = lm_load, socket_MPa = sock_p, pad_MPa = pad_stress,
     rod_len = rod_len, post_len = post_len, link_rod = link0 - 2 * 14, hinge_bolt = hinge_bolt,
     bungee_tube = 2 * tube_half, bungee_pin = pin_len, cylinder_rod = rod_m6_len,
     brake_pot_pct = stroke / spot_travel * 100);

// --- Checks ---
assert(lm_load <= lm_c0, "Linear bearings overloaded by the stomp (car_len, rod height)");
assert(max(sock_p) <= print_allow, "Post's sockets too shallow for the stomp");
assert(pad_stress <= print_allow, "Pad's plate too weak at its stop");
assert(post_z[1] - brk_sock >= tower[1], "Hinge bracket runs into the carriage's tower");
assert(post_z[0] - (rod_z - boss_r) >= 10, "Carriage's floor under the post too thin");
assert(car_len - 2 * lm[1] >= 10, "Carriage too short for its bearings");
assert(tower[0] / 2 + 2 <= rod_dx - lm[0] / 2, "Post's socket runs into the bearings");
// the cylinder (and its pot's box) between the front supports at the stop
assert(cyl_od / 2 + 2 <= rod_dx - sk[0] / 2 && spot_body[1] / 2 + 3 <= rod_dx - sk[0] / 2, "Brake cylinder runs into the front rod supports at the stop");
assert(anchor_z - 7 >= bar_top + 3, "Cylinder's clevis runs into the front bar at the stop");
// (negative: such a push turns the pad back, it never brakes)
assert(f_ledge < 0 || f_ledge >= 150, "A push on the ledge brakes: hinge too low or preload too small");
assert(ledge_sq <= 0, "A push square onto the ledge brakes");
// the brake in the pot's travel (1 mm short of its ends), at least 200 of its 1023 steps
assert(notch_s <= spot_s + spot_travel / 2 - 1 && notch_s - stroke >= spot_s - spot_travel / 2 + 1, "Brake stroke out of the slide pot's travel");
assert(stroke / spot_travel * 1023 >= 200, "Brake stroke too short for the slide pot: too few steps");
assert(spot_back >= 7 + 2, "Slide pot's box runs into the cylinder's clevis");
assert(min(spot_low(lean0), spot_low(lean_f)) >= bar_top + 3, "Slide pot's box runs into the front bar at the stop");
assert(bspring_rest - stroke >= bspring_solid + 1, "Brake spring goes solid before the pad is down");
assert(bspring_free > bspring_rest + 2, "Brake spring without preload: the pad rattles");
assert(bspring_od <= cyl_bore - 1, "Brake spring does not fit the bore");
assert(bore_bottom >= cyl_eye[0] / 2 + 4, "Cylinder's bore runs into its bottom eye");
assert(rod_out - stroke >= cyl_eye[0] / 2 + 3, "Cylinder's top eye runs into its cap");
// the horn's flat bottom under the eye clears the tube's top at full brake
assert(rod_out - stroke >= horn_r + 3, "Pad's horn runs into the cylinder's top");
assert(spot_s + spot_body[0] / 2 + 0.2 + spot_wall <= cyl_top, "Slide pot's box past the tube's top (it prints on that end)");
assert(cyl_bore / 2 - 2 >= rod_m6 / 2 + 1.5, "Piston's notch runs into the rod");
assert(spot_lever_cut >= (cyl_od - cyl_bore) / 2 + 2 + 1, "Slide pot lever too short for the piston's notch");
// the bracket's plate under the pad (its side plates, the horn, the ledge), rest and pressed
assert(bp_top <= min(pad_low_z(lean0), pad_low_z(lean_f)) - 2, "Hinge bracket's plate runs into the pad");
// the ears behind the ledge's block (v < face_v[1]): their front edge, rest and pressed
for (lam = [lean0, lean_f], q = [[brk_y[0], bp_top], hinge + ear_e])
   assert(pad_rot(q - hinge, -lam)[0] >= face_v[1] + 1, "Hinge bracket's ears run into the ledge");
assert(ear_e[0] * cos(lean0) - ear_e[1] * sin(lean0) >= face_v[1] + rubber + 2,
       "Pad lies on the ears at rest");
assert(ear_play >= 0.3 && ear_play <= 0.8, "Ears too tight or too loose in the cheeks: the pad binds or slides sideways");
assert(rib_x + rib[0] / 2 + 2 <= ear_x[0] && rib_x - rib[0] / 2 >= horn_x + horn_t + 2, "Pad's ribs run into the ears or the horn");
assert(pedal_dx + pad_w / 2 + 10 <= rail_x - ext / 2, "Pad over the rail");
assert(2 * (pedal_dx - pad_w / 2) >= 25, "Pads too close together");
assert(pedal_dx - rod_dx - sk[0] / 2 >= 8, "Inner rod supports of the two pedals run into each other");
assert(link_dx - re_d[1] / 2 >= tower[0] / 2 + 2 && link_dx + 8 <= rod_dx + boss_r, "Rod end's boss off the carriage or into the post's tower");
assert(2 * (pedal_dx - link_dx - 8) >= 20, "The carriages' spare inboard bosses run into each other");
assert(z_rocker >= bar_top + sk[2] + 2, "Rocker runs into the front rod supports");
assert(pot_max <= 0.45 * pot_turn, "The rudder turns the pot past its ends");
assert(pot_max >= 0.25 * pot_turn, "The rudder uses too little of the pot");
assert(z_bracket - 10 >= 5, "Rudder pot runs into the floor");
assert(pinion_y - pot_d / 2 - 2 >= y_front + ext / 2 && pinion_y + pot_d / 2 + 2 <= y_rocker - ext / 2,
       "Rudder pot runs into the front or the rocker bar");
// the rocker (its back edge over the cylinders, inboard to outboard) clears
// the cylinders: the forward pedal's under the end swinging forward, the
// other's under the end swinging back
for (s = [0 : travel / 6 : travel]) let(phi = phi_of(s)) {
   assert(y_c0 + s + cyl_front + 3 <= y_rocker + (pedal_dx - cyl_od / 2) * tan(phi) - ext / 2 / cos(phi),
          "Rocker runs into the forward pedal's brake cylinder (rocker_ahead)");
   assert(y_c0 + s_right(phi) + cyl_front + 3 <= y_rocker - (pedal_dx + cyl_od / 2) * tan(phi) - ext / 2 / cos(phi),
          "Rocker runs into the back pedal's brake cylinder (rocker_ahead)");
}
assert(link0 - re_d[1] / 2 - 3 >= cyl_front, "Link's rod end on the rocker runs into the brake cylinder");
assert(pedal_dx + link_dx - re_d[1] / 2 - 2 >= pedal_dx + cyl_od / 2 && link_dx + re_d[1] / 2 + 2 <= pad_w / 2 + rod_dx,
       "Link runs into the brake cylinder");
assert(rocker_r + 12 <= rail_x - ext / 2 - 5, "Rocker runs into the rail");
// the bungee: the toe brake under its breakout, the forces, the spring, the cartridge's fit
assert(f_toe_fwd <= 0.8 * f_breakout, "A toe press moves the rudder: its push over the bungee's preload (bungee_*, bspring_*)");
assert(f_breakout >= 30 && f_breakout <= 70, "Rudder breakout out of the usual range (bungee_free, bungee_rest, bungee_rate)");
assert(f_pedal >= 70 && f_pedal <= 150, "Rudder force at full travel out of the usual range (bungee_rate)");
assert(f_brake >= 25 && f_brake <= 120, "Brake force out of the usual range (bspring_*)");
assert(bungee_rest - bungee_stroke >= bungee_solid + 1, "Bungee's spring goes solid before the pedal's stop");
assert(bungee_od <= bungee_bore - 1 && washer[0] <= bungee_bore - 0.5, "Bungee's spring or washers do not fit the tube");
// the stop screws' tips hold the washers but let the M8's head pass
assert(bungee_bore / 2 - stop_in >= pin_head[2] / 2 + 0.7, "Bungee's pin head runs into the stop screws");
assert(bungee_bore / 2 - stop_in <= washer[0] / 2 - 1.5, "Bungee's washers pass the stop screws");
assert(tube_half + cap_end <= rail_x - ext / 2 - 5, "Bungee too long for the base");
assert(pin_sig <= 300, "Bungee's M8 bends");
assert(z_bungee + bungee_d / 2 <= z_rocker - 2, "Bungee runs into the rocker's end swinging forward");
assert(y_bbar - ext / 2 - 3 >= y_bungee + bungee_d / 2 - ext / 2 && y_bbar - m5_head[0] / 2 - 1 >= y_bungee + bungee_d / 2,
       "Bungee's foot screws under its tube");
assert(lever_sig <= print_allow, "Bungee's lever too weak");
assert(esp_box_at.x - box_in.x / 2 - box_wall >= pedal_dx + rod_dx + sk[0] / 2 + 3, "ESP32's box runs into the right pedal's rod supports");
assert(rail_y[1] - rail_y[0] <= 700, "Base too deep for under the desk");
assert(heel_z >= bar_top + sk[2] + 2, "Heel board runs into the rear rod supports");
assert(rod_z + boss_r <= heel_z - 2, "Carriage's body runs into the heel board at its stop");
assert(-car_len / 2 + car_under + 2 + tower[1] - (heel_z - 2) <= -(ext + 0.4) / 2 - 6, "Carriage's back sloped into the post's socket (car_under)");
assert(heel_y <= heel_front - 10, "A small foot's heel comes off the heel board with the pedal fully forward (heel_ball)");
assert(riser_y[2] + riser[1] / 2 <= -ext / 2 - 15 && riser_y[0] - riser[1] / 2 >= y_heel + ext / 2 + 15, "Heel board's risers on the bars' joints");
assert(pad_w + 2 * web_proud <= bed.x && pad_flat_size[0] <= bed.y, "Pad does not fit the printer");
assert(ledge_b[1] >= foot_u + 6, "Ledge's front edge runs into the side plates' feet");
assert(pad_rot(lug_p, pad_flat)[1] - horn_r >= -pad_low - 1, "Pad's horn below its bottom");
assert(pad_low >= m5_d / 2 + 4, "Hinge bolt too near the side plates' bottom");
// the side plates' back (notch to cheek_b) behind the hinge bolt
assert(cross(-notch, cheek_b - notch) / norm(cheek_b - notch) >= m5_d / 2 + 6, "Hinge bolt too near the side plates' back");
// the side plates (outboard over the carriage's bearing bosses) clear them at full brake
assert(pad_low_z(lean_f) >= rod_z + boss_r + 10, "Pad's side plates run into the carriage");
assert(2 * (rod_dx + boss_r) <= bed.x, "Carriage does not fit the printer");

// --- Helpers ---

// a pedal's frame: s (left: -1, right: 1), its travel t
module pedal_at(s, t = 0) {
   translate([s * pedal_dx, y_c0 + t, 0]) mirror([s < 0 ? 1 : 0, 0, 0]) children();
}

// the pad's frame at lean lam, in the pedal's
module pad_frame(lam) { translate([0, hinge[0], hinge[1]]) rotate([-lam, 0, 0]) children(); }

// along the cylinder: z from its bottom eye (the anchor) towards the pad's lug at lam
module cyl_frame(lam) {
   d = lug(lam) - anchor;
   translate([0, anchor[0], anchor[1]]) rotate([-atan2(d[0], d[1]), 0, 0]) children();
}

// a cylinder along x, from x0 to x1, at [y, z]
module xcyl(p, x0, x1, d) { translate([x0, p[0], p[1]]) rotate([0, 90, 0]) cylinder(d = d, h = x1 - x0); }

// a cylinder along y, from y0 to y1, at [x, z]
module ycyl(p, y0, y1, d) { translate([p[0], y0, p[1]]) rotate([-90, 0, 0]) cylinder(d = d, h = y1 - y0); }

// a 2D profile [y, z] extruded along x from x0 to x1
module xprof(x0, x1) { translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(x1 - x0) children(); }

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

// The carriage in the pedal's frame: the bearings' two bosses, the post's
// tower, the rod end's boss outboard and a spare one inboard (so the carriage
// is symmetric and both pedals print the same one), the cylinder's clevis in
// front. The tower and the bosses run to the back end, which it prints on.
module carriage() {
   yb = -car_len / 2;
   difference() {
      union() {
         hull() {
            for (s = [-1, 1]) ycyl([s * rod_dx, rod_z], yb, -yb, 2 * boss_r);
            translate([-rod_dx - boss_r, yb, rod_z]) cube([2 * (rod_dx + boss_r), car_len, boss_r]);
         }
         // the post's tower
         translate([-tower[0] / 2, yb, rod_z]) cube([tower[0], car_len / 2 + tower[0] / 2, tower[1] - rod_z]);
         // the rod end's boss outboard, the spare inboard
         for (s = [-1, 1]) hull() {
            translate([s * link_dx, 0, rod_z]) cylinder(d = 16, h = z_link - re_up - rod_z);
            translate([s * link_dx - 8, yb, rod_z]) cube([16, 1, z_link - re_up - rod_z]);
         }
         // the clevis
         for (s = [-1, 1]) xprof(s > 0 ? cyl_eye[1] / 2 + 0.5 : -cyl_eye[1] / 2 - 0.5 - clevis_t, s > 0 ? cyl_eye[1] / 2 + 0.5 + clevis_t : -cyl_eye[1] / 2 - 0.5)
            hull() {
               translate(anchor) circle(r = 7);
               translate([-yb - 1, anchor[1] - 7]) square([1, 14]);
            }
      }
      // rods, bearings (pressed in from both ends)
      for (s = [-1, 1]) {
         ycyl([s * rod_dx, rod_z], yb - 1, -yb + 1, rod_d + 2);
         ycyl([s * rod_dx, rod_z], yb - 1, yb + lm[1], lm_seat);
         ycyl([s * rod_dx, rod_z], -yb - lm[1], -yb + 1, lm_seat);
      }
      // the post's socket, its M5 up from below
      translate([-(ext + 0.4) / 2, -(ext + 0.4) / 2, post_z[0]]) cube([ext + 0.4, ext + 0.4, tower[1]]);
      translate([0, 0, post_z[0]]) m5_cb_up(post_z[0] - rod_z + boss_r);
      // the rod end's M5 from above, its nut pushed in from the side (both bosses)
      for (s = [-1, 1]) {
         translate([s * link_dx, 0, rod_z + 4]) cylinder(d = m5_d, h = 100, $fn = 20);
         translate([s * link_dx, 0, z_link - re_up - 14]) hull() {
            cylinder(d = m5_nut / cos(30), h = 4.2, $fn = 6);
            translate([s * 20, 0, 0]) cylinder(d = m5_nut / cos(30), h = 4.2, $fn = 6);
         }
      }
      // the clevis's M4
      xcyl(anchor, -20, 20, m4_hole);
      // its back under the heel board at the stop: the tower and the boss sloped down at 45 degrees
      xprof(-100, 100) polygon([[yb - 1, heel_z - 2], [yb + car_under + 2, heel_z - 2], [yb + car_under + 102, heel_z + 98], [yb - 1, heel_z + 98]]);
      // version, on the top inboard, between the tower and the spare boss
      translate([-(tower[0] / 2 + link_dx - 8) / 2, -car_len / 4, rod_z + boss_r - gitrev_depth]) rotate(90)
         linear_extrude(1) text("{{gitrev}}", size = 4, halign = "center", valign = "center");
   }
}

module m5_cb_up(h) {   // M5 up to z = 0, its head sunk from h below
   translate([0, 0, -h - 1]) cylinder(d = m5_d, h = h + 2, $fn = 20);
   translate([0, 0, -h - 1]) cylinder(d = m5_head[0] + 0.8, h = h - 6 + 1, $fn = 24);
}

// The hinge bracket on the post's top (pedal frame): the socket's skirt,
// 45 degrees out to the plate, the two ears with the hinge bolt's holes,
// their tops the brake's stop
module bracket() {
   difference() {
      union() {
         hull() {
            translate([-skirt[0] / 2, -skirt[0] / 2, brk_z0]) cube([skirt[0], skirt[0], 1]);
            translate([-ear_x[1], brk_y[0], bp_top - bp_t]) cube([2 * ear_x[1], brk_y[1] - brk_y[0], bp_t]);
         }
         for (s = [-1, 1]) xprof(s > 0 ? ear_x[0] : -ear_x[1], s > 0 ? ear_x[1] : -ear_x[0]) hull() {
            translate([brk_y[0], bp_top - bp_t]) square([brk_y[1] - brk_y[0], bp_t]);
            translate(hinge) circle(r = hinge_r);
            translate(hinge + ear_e - [0, 4]) square([hinge_r, 4]);
         }
      }
      translate([-(ext + 0.4) / 2, -(ext + 0.4) / 2, brk_z0 - 1]) cube([ext + 0.4, ext + 0.4, brk_sock + 1]);
      translate([0, 0, bp_top]) m5_cb(bp_top - brk_z0 - brk_sock + 1);
      xcyl(hinge, -60, 60, m5_d);
   }
}

// The pad's outline [x, u]: the face over the ledge
module pad_2d() {
   hull() {
      for (s = [-1, 1]) {
         translate([s * (pad_w / 2 - 3), ledge_u - 10]) square([6, 1], center = true);
         translate([s * (pad_w / 2 - pad_r), pad_top - pad_r]) circle(r = pad_r, $fn = 64);
      }
   }
}

// the pad's outline extruded along v, from v0 to v1 (its frame)
module pad_slab(v0, v1) { translate([0, v1, 0]) rotate([90, 0, 0]) linear_extrude(v1 - v0) children(); }

// A side plate's outline [v, u]: the rim along the face and over the ledge,
// down the face's back to the notch, straight down behind the hinge to the
// bottom, the bottom straight to the foot under the ledge's front
module cheek_2d() {
   offset(r = 2) offset(delta = -2) offset(r = -4) offset(delta = 4)
      polygon([pad_a, pad_b, [face_f, pad_top], cheek_top, notch, cheek_b, pad_f, pad_g]);
}

// the web: the side plate behind and under its rim (round the hinge, out to the lug)
module web_2d() {
   intersection() {
      cheek_2d();
      polygon(concat([rim_in[0] + [-6, -40]], rim_in, [[lug_p[0] + 50, rim_in[2][1]], [lug_p[0] + 50, foot_u - 20]]));
   }
}

// The pad in its frame (the hinge at 0): the face plate with the lattice
// round its pockets, the ledge at its bottom (solid down to the bottom in
// front of the face's back), the side plates (cheeks: the rim, the web
// standing out of it), two ribs up the plate's back, the horn's two plates
// between the cheeks
module pad() {
   cell = [(pad_w - (grid[0] + 1) * grid_rib) / grid[0], (grid_u[1] - grid_u[0] - (grid[1] - 1) * grid_rib) / grid[1]];
   ledge = [[face_v[1], ledge_u], ledge_a, ledge_b, [ledge_v, foot_u], pad_f, [face_v[1], (face_v[1] * sin(pad_flat) - pad_low) / cos(pad_flat)]];
   difference() {
      union() {
         pad_slab(face_v[0], face_v[1]) pad_2d();
         // the lattice: the face over the ledge, the pockets sunk into it
         pad_slab(face_f, face_v[0] + 0.01) difference() {
            intersection() {
               pad_2d();
               translate([-pad_w / 2, grid_u[0] - grid_rib]) square([pad_w, pad_top]);
            }
            for (i = [0 : grid[0] - 1], j = [0 : grid[1] - 1])
               translate([-pad_w / 2 + grid_rib + i * (cell[0] + grid_rib), grid_u[0] + j * (cell[1] + grid_rib)])
                  offset(r = 3) offset(delta = -3) square(cell);
         }
         // the ledge jutting out of the face's bottom, solid under it
         xprof(-pad_w / 2 + 3, pad_w / 2 - 3) offset(r = 3) offset(delta = -3) polygon(ledge);
         for (s = [-1, 1]) {
            xprof(s > 0 ? pad_w / 2 - cheek_t : -pad_w / 2, s > 0 ? pad_w / 2 : -pad_w / 2 + cheek_t) cheek_2d();
            xprof(s > 0 ? pad_w / 2 - cheek_t : -pad_w / 2 - web_proud, s > 0 ? pad_w / 2 + web_proud : -pad_w / 2 + cheek_t) web_2d();
         }
         // the ribs
         for (s = [-1, 1]) translate([s * rib_x - rib[0] / 2, face_v[1] - 0.01, 0]) cube([rib[0], rib[1], pad_top - 40]);
         // the horn's two plates, over the pad's bottom
         for (s = [-1, 1]) xprof(s > 0 ? horn_x : -horn_x - horn_t, s > 0 ? horn_x + horn_t : -horn_x) intersection() {
            hull() {
               translate([face_v[1] - 1, 0]) square([1, 40]);
               circle(r = hinge_r);
               translate(lug_p) circle(r = horn_r);
            }
            rotate(pad_flat) translate([-200, -pad_low]) square(400);
         }
      }
      // the top corners rounded through the cheeks
      pad_slab(pad_a[0] - 1, lug_p[0] + horn_r + 1) difference() {
         translate([-pad_w, pad_top - 2 * pad_r]) square([2 * pad_w, 3 * pad_r]);
         pad_2d();
      }
      // the ledge's grooves, toward its front
      for (t = [0.6, 0.75, 0.9]) xcyl(ledge_pt(t), -pad_w / 2 + cheek_t, pad_w / 2 - cheek_t, 2 * groove);
      // the hinge bolt; the cylinder's top eye's M4
      xcyl([0, 0], -100, 100, m5_d);
      xcyl(lug_p, -horn_x - horn_t - 1, horn_x + horn_t + 1, m4_hole);
   }
}

// The cylinder's tube in its frame (z up the axis from the bottom eye; y
// towards the pot, which is forward): bottom eye, barrel, the bore, the
// pot's box on its front with the lever's slot, cap screws' holes
module cyl_tube() {
   wall = spot_wall;
   box = [spot_body[1] + 2 * wall + 0.4, cyl_od / 2 + spot_body[2] + wall];
   difference() {
      union() {
         hull() {
            rotate([0, 90, 0]) translate([0, 0, -cyl_eye[1] / 2]) cylinder(d = cyl_eye[0], h = cyl_eye[1]);
            translate([0, 0, cyl_eye[0] / 2 + 2]) cylinder(d = cyl_od, h = 1, $fn = 64);
         }
         translate([0, 0, cyl_eye[0] / 2 + 2]) cylinder(d = cyl_od, h = cyl_top - cyl_eye[0] / 2 - 2, $fn = 64);
         // the pot's box
         translate([-box[0] / 2, spot_back, spot_box[0]]) cube([box[0], box[1] - spot_back, spot_box[1] - spot_box[0]]);
      }
      rotate([0, 90, 0]) translate([0, 0, -cyl_eye[1]]) cylinder(d = m4_hole, h = 2 * cyl_eye[1]);
      translate([0, 0, bore_bottom]) cylinder(d = cyl_bore + 0.3, h = cyl_top, $fn = 64);
      // the pot's pocket, open at the front (its cover), the lever's slot into the bore
      translate([-(spot_body[1] + 0.4) / 2, cyl_od / 2 - 0.5, spot_box[0] + wall])
         cube([spot_body[1] + 0.4, spot_body[2] + 10, spot_box[1] - wall - spot_box[0] - wall]);
      translate([-(spot_lever[0] + 1.2) / 2, 0, notch_s - stroke - spot_lever[1] / 2 - 1.5])
         cube([spot_lever[0] + 1.2, cyl_od, stroke + spot_lever[1] + 3]);
      // the pot's wires out at its bottom end
      translate([-2, cyl_od / 2, spot_box[0] - 1]) cube([4, spot_body[2], wall + 2]);
      // the cap's two screws, radial (sideways, clear of the box)
      for (s = [-1, 1]) translate([0, 0, cyl_top - cap_t / 2]) rotate([0, s * 90, 0]) cylinder(d = pilot_d, h = cyl_od);
   }
}

// the pot's cover, on the box's front (in the tube's frame)
module cyl_cover() {
   box = [spot_body[1] + 2 * spot_wall + 0.4, cyl_od / 2 + spot_body[2] + spot_wall];
   translate([-box[0] / 2, box[1], spot_box[0]]) cube([box[0], 1.6, spot_box[1] - spot_box[0]]);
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

// The rocker's post on the front bar, the pot's bracket out behind it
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
      for (z = [z_hub - 1, z_hub + 7 + 2])
         translate([0, y_rocker, z]) cylinder(d = 22.1, h = 7 + (z < z_hub ? 1 : 0), $fn = 64);
      translate([0, y_rocker, z_hub - 1]) cylinder(d = 12, h = hub_h + 2);
      translate([0, y_rocker, z_hub + 2 * 7 + 2]) cylinder(d = 17, h = hub_h);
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

// The bungee's lever: a plate against the rocker's front face (two M5
// into its front slot), an arm forward and down to the fork over the
// tube, its slot along the lever for the M8's shank. Prints on the
// plate's back.
module bungee_lever() {
   y0 = y_bungee - pin_d / 2 - 1;
   y1 = y_bungee + fork_slide + pin_d / 2 + 1;
   difference() {
      union() {
         translate([-27, y_rocker + ext / 2, z_rocker]) cube([54, 8, ext]);
         hull() {
            translate([-lever_t / 2, y_rocker + ext / 2, z_rocker]) cube([lever_t, 8, lever_t]);
            translate([-lever_t / 2, y1 + 6 - 1, fork_z]) cube([lever_t, 1, fork_t]);
            translate([-lever_t / 2, y0 - 8, fork_z]) cube([lever_t, 1, fork_t]);
         }
      }
      for (s = [-1, 1]) translate([s * 19, y_rocker + ext / 2 + 8, z_rocker + ext / 2]) rotate([-90, 0, 0]) m5_cb(10);
      hull() for (y = [y0 + pin_d / 2, y1 - pin_d / 2]) translate([0, y, fork_z - 1]) cylinder(d = pin_d + 0.6, h = 40, $fn = 24);
   }
}

// The bungee's tube along z from its middle (it prints standing on an
// end, the foot a fin along it): the bore, the M8's slot in its top (+x
// here is up, the foot toward +y), two stop screws each side of the
// middle, the caps' M3, the foot's two M5 down into the bar
module bungee_tube() {
   foot = y_bbar + ext / 2 - y_bungee;
   difference() {
      union() {
         translate([0, 0, -tube_half]) cylinder(d = bungee_d, h = 2 * tube_half, $fn = 64);
         // the foot: down (-x) to the bar's top, forward over it
         translate([-(z_bungee - bar_top), 0, -tube_half]) cube([z_bungee - bar_top, foot, 2 * tube_half]);
      }
      translate([0, 0, -tube_half - 1]) cylinder(d = bungee_bore + 0.3, h = 2 * tube_half + 2, $fn = 64);
      // the slot, up
      hull() for (z = [-1, 1]) translate([0, 0, z * (bungee_stroke + 1)]) rotate([0, 90, 0]) cylinder(d = pin_d + 0.6, h = bungee_d, $fn = 24);
      // stop screws (M3 x 5 self tapping, sideways), the caps' M3
      for (z = [-stop_x, stop_x], s = [-1, 1]) translate([0, 0, z]) rotate([s * 90, 0, 0]) cylinder(d = pilot_d, h = bungee_d);
      for (z = [-1, 1], s = [-1, 1]) translate([0, 0, z * (tube_half - cap_in / 2)]) rotate([s * 90, 0, 0]) cylinder(d = 3.3, h = bungee_d);
      // the foot's M5, down into the bar's top slot
      for (z = [-1, 1]) translate([0, y_bbar - y_bungee, z * (tube_half - 20)]) rotate([0, -90, 0]) translate([0, 0, -1]) {
         cylinder(d = m5_d, h = 60, $fn = 20);
         translate([0, 0, -40]) cylinder(d = m5_head[0] + 0.8, h = 40 + 1 + z_bungee - bar_top - 8, $fn = 24);
      }
   }
}

// An end cap (along z from its inner face, the spring's seat): the spigot,
// its end wall; it prints on that end
module bungee_cap() {
   difference() {
      union() {
         cylinder(d = bungee_bore - 0.4, h = cap_in, $fn = 64);
         translate([0, 0, cap_in]) cylinder(d = bungee_d, h = cap_end, $fn = 64);
      }
      translate([0, 0, -1]) cylinder(d = bungee_bore - 6, h = cap_in - 1);
      translate([0, 0, cap_in / 2]) rotate([90, 0, 0]) cylinder(d = pilot_d, h = bungee_d, center = true);
   }
}

// The ESP32's box: the board on ledges under its ends, the header pins
// down, its USB jack in the back wall (-y), the pots' wires in at the front
// (+y); the lid holds the board down on the ledges, screwed into two lugs
// outside the long walls (the board fills the box, its buttons at its corners)
function esp_lug(s) = [s * (box_in.x / 2 + box_wall + 2.5), s * (box_in.y / 2 + box_wall - 5)];
module esp_box() {
   o = box_in + 2 * [box_wall, box_wall, 0] + [0, 0, box_wall];
   board_z = box_wall + esp_under;           // the board's underside
   difference() {
      union() {
         translate([-o.x / 2, -o.y / 2, 0]) cube(o);
         translate([-o.x / 2 - 8, -10, 0]) cube([o.x + 16, 20, 4]);
         for (s = [-1, 1]) hull() {
            translate([esp_lug(s).x - 2.5, esp_lug(s).y - 2.5, o.z - 8]) cube([5, 5, 8]);
            translate([s > 0 ? o.x / 2 - 1 : -o.x / 2, esp_lug(s).y - 2.5, o.z - 14]) cube([1, 5, 14]);
         }
      }
      translate([-box_in.x / 2, -box_in.y / 2, box_wall]) cube(box_in + [0, 0, 1]);
      // the USB jack and plug, the wires in at the front
      translate([0, -o.y / 2 - 1, board_z + esp_board.z + esp_usb[1] / 2]) rotate([-90, 0, 0]) hull()
         for (s = [-1, 1]) translate([s * 3, 0, 0]) cylinder(d = 7, h = box_wall + 2);
      translate([-4, o.y / 2 - box_wall - 1, o.z - 6]) cube([8, box_wall + 2, 7]);
      for (s = [-1, 1]) translate([s * (o.x / 2 + 4), 0, 4]) m5_cb(5);
      // the lid's screws, into the lugs
      for (s = [-1, 1]) translate([esp_lug(s).x, esp_lug(s).y, o.z - 8]) cylinder(d = pilot_d, h = 9);
   }
   // the ledges under the board's ends
   for (s = [-1, 1]) translate([-box_in.x / 2, s > 0 ? box_in.y / 2 - esp_ledge : -box_in.y / 2, box_wall - 0.01])
      cube([box_in.x, esp_ledge, esp_under + 0.01]);
}

module esp_lid() {
   o = box_in + 2 * [box_wall, box_wall, 0];
   difference() {
      union() {
         translate([-o.x / 2, -o.y / 2, 0]) cube([o.x, o.y, 1.6]);
         for (s = [-1, 1]) hull() {
            translate([esp_lug(s).x - 2.5, esp_lug(s).y - 2.5, 0]) cube([5, 5, 1.6]);
            translate([-1, esp_lug(s).y - 2.5, 0]) cube([2, 5, 1.6]);
         }
         // two ribs press the board's ends onto the ledges (the -y one clear of the jack)
         for (s = [-1, 1]) translate([-box_in.x / 2 + 5, s > 0 ? box_in.y / 2 - esp_ledge : -box_in.y / 2 + 0.5, -esp_over + 0.2])
            cube([box_in.x - 10, esp_ledge - 0.5, esp_over - 0.2]);
      }
      for (s = [-1, 1]) translate([esp_lug(s).x, esp_lug(s).y, -1]) cylinder(d = 3.3, h = 4);
      translate([-esp_usb[0] / 2 - 1, -box_in.y / 2 - 1, -esp_over]) cube([esp_usb[0] + 2, 10, esp_over]);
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

// a pedal (s = 1 right, -1 left) at travel t, the pad pressed b (0..1)
module pedal_part(s = 1, t = 0, b = 0, cyl = true) {
   lam = lean0 + b * brake;
   pedal_at(s, t) {
      color(c_arm) carriage();
      color(c_steel) for (x = [-1, 1], y = [-car_len / 2, car_len / 2 - lm[1]]) ycyl([x * rod_dx, rod_z], y, y + lm[1], lm[0]);
      color(c_alu) translate([-ext / 2, -ext / 2, post_z[0]]) cube([ext, ext, post_len]);
      color(c_arm) bracket();
      color(c_rubber) for (x = [-1, 1]) translate([x > 0 ? ear_x[0] : -ear_x[1], hinge[0] + ear_e[0], hinge[1] + ear_e[1]])
         cube([ear_x[1] - ear_x[0], hinge_r, rubber]);
      color(c_pad) pad_frame(lam) pad();
      color(c_steel) xcyl(hinge, -hinge_bolt / 2, hinge_bolt / 2, 5);
      if (cyl) cylinder_part(lam);
      // the rod end's bolt and ball
      color(c_steel) translate([link_dx, 0, z_link - re_up]) cylinder(d = re_d[0], h = re_up + 8);
   }
}

module cylinder_part(lam = lean0) {
   s_rod = cyl_len(lam);                     // the top eye from the bottom one
   cyl_frame(lam) {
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
   bar_x(0);
   bar_x(y_front);
   bar_x(y_rocker);
   bar_x(y_bbar);
   for (s = [-1, 1], y = [rail_y[0] + 15, rail_y[1] - 15]) color(c_rubber) translate([s * rail_x, y, 0]) cylinder(d = 20, h = feet_h);
}

module heel_part() {
   color(c_wood) translate([-base_w / 2, rail_y[0], heel_z]) cube([base_w, heel_front - rail_y[0], heel_t]);
   color(c_print) for (s = [-1, 1], y = riser_y) translate([s * rail_x, y, bar_top]) riser();
}

// A heel board's riser on a rail (z 0 on the rail): an M5 down into the
// rail's T-nut (its head sunk from the top), the board's M3 screw from above
module riser() {
   difference() {
      translate([-riser[0] / 2, -riser[1] / 2, 0]) cube(riser);
      translate([0, -riser[1] / 4, riser_floor]) m5_cb(riser_floor + 1);
      translate([0, riser[1] / 4, riser[2] - 16]) cylinder(d = 2.8, h = 17, $fn = 16);
   }
}

// an SK10 rod support at x, y (its foot on the bar)
module sk10(x, y) {
   translate([x, y, bar_top]) difference() {
      union() {
         translate([-sk[0] / 2, -sk[1] / 2, 0]) cube([sk[0], sk[1], 6]);
         hull() {
            translate([-11, -sk[1] / 2, 0]) cube([22, sk[1], 1]);
            translate([-11, -sk[1] / 2, sk[2] - 1]) cube([22, sk[1], 1]);
         }
      }
      ycyl([0, sk[3]], -sk[1], sk[1], rod_d);
      for (s = [-1, 1]) ycyl([s * 6, sk[3]], -sk[1], sk[1], 0.6);
   }
}

// the slides: the supports, the rods, the stops' rubber washers
module slides_part() {
   for (p = [-1, 1], r = [-1, 1]) {
      x = p * pedal_dx + r * rod_dx;
      color(c_alu) for (y = [0, y_front]) sk10(x, y);
      color(c_steel) ycyl([x, rod_z], -sk[1] / 2, y_front + sk[1] / 2, rod_d);
      color(c_rubber) for (y = [sk[1] / 2, y_front - sk[1] / 2 - bumper]) ycyl([x, rod_z], y, y + bumper, 20);
   }
}

// The rocker turned phi (its left end forward), its rod ends and the bungee's lever
module rocker_part(phi = 0) {
   color(c_print) rocker_post();
   translate([0, y_rocker, 0]) rotate([0, 0, -phi]) translate([0, -y_rocker, 0]) {
      color(c_print) rocker_hub();
      color(c_alu) translate([-rocker_len / 2, y_rocker - ext / 2, z_rocker]) cube([rocker_len, ext, ext]);
      color(c_steel) for (s = [-1, 1]) translate([s * rocker_r, y_rocker, z_rocker + ext]) cylinder(d = re_d[0], h = re_up + 8);
      color(c_print) bungee_lever();
   }
   color(c_steel) translate([0, y_rocker, post_top - 2]) cylinder(d = rocker_bolt[0], h = z_rocker + ext - post_top + 10);
   // the pot under its bracket, the pinion on its shaft, turned with the rocker
   color(c_pot) translate([0, pinion_y, z_bracket - 10]) cylinder(d = pot_d, h = 10);
   color(c_print) translate([0, pinion_y, z_hub]) rotate([0, 0, phi * gear_ratio + 180 / pinion_z]) pinion();
}

// The links between the carriages' and the rocker's rod ends, the left pedal at s
module rods_part(s = 0) {
   phi = phi_of(s);
   for (k = [-1, 1]) {
      t = k < 0 ? s : s_right(phi);
      p = [k * (pedal_dx + link_dx), y_c0 + t, z_link];
      q = [k * rocker_r * cos(phi), y_rocker + (k < 0 ? 1 : -1) * rocker_r * sin(phi), z_link];
      color(c_steel) {
         hull() { translate(p) sphere(d = 4); translate(q) sphere(d = 4); }
         for (e = [p, q]) translate(e) translate([0, 0, -re_w / 2]) cylinder(d = re_d[1], h = re_w);
      }
   }
}

// The bungee, the rocker turned phi: its tube on its bar, the caps, the
// springs, the washers (the one the pin pushes out), the M8 at the fork
module bungee_part(phi = 0) {
   x = bungee_r * tan(phi);                   // the pin across
   wl = min(-wash_x, x - pin_head[0] / 2 - 0.3);
   wr = max(wash_x, x + pin_head[0] / 2 + 0.3);
   translate([0, y_bungee, z_bungee]) {
      color(c_print) rotate([0, -90, 0]) bungee_tube();
      color(c_print) for (s = [-1, 1]) translate([s * (tube_half - cap_in), 0, 0]) rotate([0, s * 90, 0]) bungee_cap();
      color(c_steel) {
         for (w = [[wl - washer[1], wl], [wr, wr + washer[1]]]) translate([w[0], 0, 0]) rotate([0, 90, 0]) cylinder(d = washer[0], h = washer[1]);
         translate([wl - washer[1], 0, 0]) rotate([0, -90, 0]) spring_coil(0, tube_half - cap_in + wl - washer[1], bungee_od, bungee_wire, 14);
         translate([wr + washer[1], 0, 0]) rotate([0, 90, 0]) spring_coil(0, tube_half - cap_in - wr - washer[1], bungee_od, bungee_wire, 14);
         translate([x, 0, -pin_head[1] / 2]) {
            cylinder(d = pin_head[2], h = pin_head[1], $fn = 6);
            cylinder(d = pin_d, h = pin_head[1] + pin_len);
         }
      }
   }
}

module esp_part() {
   translate(esp_box_at) {
      color(c_print) esp_box();
      color(c_board) translate([-esp_board.x / 2, -esp_board.y / 2, box_wall + esp_under]) cube(esp_board);
      color(c_print) translate([0, 0, box_in.z + box_wall]) esp_lid();
   }
}

// the left pedal at s, both pedals, the linkage, the brakes b
module assembled(s = view_s, b = view_brake) {
   phi = phi_of(s);
   base_part();
   heel_part();
   slides_part();
   pedal_part(-1, s, b[0]);
   pedal_part(1, s_right(phi), b[1]);
   rocker_part(phi);
   rods_part(s);
   bungee_part(phi);
   esp_part();
}

// The mechanism alone, from above (under the pads): the left pedal at its stop
module linkage_view() {
   intersection() {
      assembled(travel, [0, 0]);
      translate([-300, rail_y[0] + 200, bar_top + 1]) cube([600, 600, post_z[1] - bar_top]);
   }
}

// A pedal from inboard, cut through its middle (the cylinder's axis): at
// rest and pressed (the cylinder's spring, piston and pot, the pad on the
// ears)
module brake_view() {
   for (i = [0 : 1]) translate([0, i * (y_front + 80), 0]) intersection() {
      union() {
         pedal_part(1, 0, i);
         slides_part();
         bar_x(0, 2 * rail_x);
         bar_x(y_front, 2 * rail_x);
      }
      translate([pedal_dx, -30, 0]) cube([200, y_front + 60, 400]);
   }
}

module exploded_view(e = explode) {
   base_part();
   translate([0, 0, 3 * e]) heel_part();
   translate([0, 0, e]) slides_part();
   for (s = [-1, 1]) pedal_at(s) {
      translate([0, 0, e]) {
         color(c_arm) carriage();
         color(c_steel) for (x = [-1, 1], y = [-car_len / 2, car_len / 2 - lm[1]]) ycyl([x * rod_dx, rod_z], y, y + lm[1], lm[0]);
      }
      color(c_alu) translate([-ext / 2, -ext / 2, post_z[0] + 2 * e]) cube([ext, ext, post_len]);
      translate([0, 0, 3 * e]) color(c_arm) bracket();
      translate([0, 0, 5 * e]) {
         color(c_pad) pad_frame(lean0) pad();
         color(c_steel) translate([0, 0, 0.5 * e]) xcyl(hinge, -hinge_bolt / 2 - e, hinge_bolt / 2 - e, 5);
      }
      translate([0, 1.5 * e, 2 * e]) cylinder_part();
   }
   translate([0, 0, 2 * e]) rocker_part();
   translate([0, 0, 2 * e]) rods_part();
   translate([0, e, e]) bungee_part();
   translate([e, 0, 2 * e]) esp_part();
}

// The frame's complete cockpit (frame/frame.scad) takes the pedals from here
module cockpit_pedals() {
   assembled(0, [0, 0]);
}

// Print layouts
module carriage_print() {
   translate([0, 0, car_len / 2]) rotate([90, 0, 0]) carriage();
}

carriage_print(); // Make module carriage grey petg wall_loops=5 sparse_infill_density=40%
translate([0, 0, -brk_z0]) bracket(); // Make module bracket grey petg wall_loops=5 sparse_infill_density=50%
translate([0, 0, pad_low]) rotate([-pad_flat, 0, 0]) pad(); // Make module pad black petg wall_loops=5 sparse_infill_density=30%
rotate([180, 0, 0]) translate([0, 0, -cyl_top]) cyl_tube(); // Make module cylinder lightgrey petg wall_loops=4
cyl_cover_print(); // Make module cylinder_cover petg
cyl_cap(); // Make module cylinder_cap petg wall_loops=4
piston(); // Make module piston petg
translate([0, 0, cyl_eye[1] / 2]) rotate([0, 90, 0]) top_eye(); // Make module top_eye petg wall_loops=4
translate([0, -y_rocker, -bar_top]) rocker_post(); // Make module rocker_post petg wall_loops=4 sparse_infill_density=40%
translate([0, -y_rocker, -z_hub]) rocker_hub(); // Make module rocker_hub petg wall_loops=4 sparse_infill_density=40%
pinion(); // Make module pinion petg
translate([0, 0, -(y_rocker + ext / 2)]) rotate([90, 0, 0]) bungee_lever(); // Make module bungee_lever petg wall_loops=5 sparse_infill_density=60%
translate([0, 0, tube_half]) bungee_tube(); // Make module bungee_tube petg wall_loops=4 sparse_infill_density=30%
translate([0, 0, cap_in + cap_end]) rotate([180, 0, 0]) bungee_cap(); // Make module bungee_cap petg wall_loops=4
esp_box(); // Make module board_box petg
riser(); // Make module heel_riser petg
translate([0, 0, 1.6]) rotate([180, 0, 0]) esp_lid(); // Make module board_lid petg

// The interactive 3D view's parts (viewer/), each moved by its offset when exploded
//base_part(); // Make part base 0,0,0
//heel_part(); // Make part heel_board 0,0,120
//slides_part(); // Make part slides 0,0,40
//pedal_part(-1); // Make part left_pedal -60,0,120
//pedal_part(1); // Make part right_pedal 60,0,120
//rocker_part(); // Make part rocker 0,0,80
//rods_part(); // Make part links 0,0,80
//bungee_part(); // Make part bungee 0,40,40
//esp_part(); // Make part board 60,0,80

//assembled(); // Make view main 62,0,-35
//assembled(travel, [0, 0]); // Make view rudder 62,0,-35
//linkage_view(); // Make view linkage 0,0,0
//brake_view(); // Make view brake 90,0,-90
//assembled(0, [1, 0]); // Make view left_brake 70,0,-60
//exploded_view(); // Make view exploded 55,0,-35
