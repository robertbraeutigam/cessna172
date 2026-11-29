// Arduino Nano: the bought board (sizes, pinout, a view model) and the
// shallow rails it slides into and the holder built on them (the one way
// every component holds it),
// shared by every component with a Nano.
// The Makefiles copy lib/*.inc.scad into each component's target/, so a
// file includes it as <nano.inc.scad> (or through its component's include).
//
// Its own coordinates: the board's middle at x=y=0, lying on the surface
// the rails stand on (z=0, its underside at nano_under), component side
// up (+z), the mini USB jack at the +y end. Seen from the component side
// with the jack up, the digital row is on the right (+x). Each component
// turns and places it (with a proper rotation, not a mirror, or the rows
// swap sides).

// --- The board, MEASURE ---
nano_board = [18, 45];       // width (x) x length (y), the jack at +y
nano_t = 1.6;
nano_under = 2.5;            // parts and solder stubs under the board
nano_usb = [8, 4];           // jack: width, height over the board
nano_usb_len = 9;            // jack: length, it stands nano_usb_out over the board's end
nano_usb_out = 1;
nano_row = 15.24;            // between the two pin rows
nano_pin_pitch = 2.54;
nano_row_pins = 15;              // per row
nano_pad_d = 1.8;            // pin pads (and their solder) on both sides of the board
// The rows, each from the USB end (the Nano's pinout)
nano_digital_row = ["D12", "D11", "D10", "D9", "D8", "D7", "D6", "D5", "D4", "D3", "D2", "GND", "RST", "RX0", "TX1"];
nano_analog_row = ["D13", "3V3", "REF", "A0", "A1", "A2", "A3", "A4", "A5", "A6", "A7", "5V", "RST", "GND", "VIN"];
// Its 4 mounting holes (the official Nano: in line with the pin rows, one
// pitch beyond their ends, 40.64 x 15.24 mm). M2 does not go through
// them (1.8 mm), so the Nano goes in rails; they are only drawn.
nano_holes = [for (sx = [-1, 1], sy = [-1, 1]) [sx * nano_row / 2, sy * (nano_row_pins + 1) / 2 * nano_pin_pitch]];
nano_hole_d = 1.8;

// --- Its rails: a wall along each long edge with a shallow groove for the
// board's edge (a ledge under it, a lip over it). The ledges and lips only
// reach nano_rail_reach over the board, short of the pin rows' pads and
// solder, so the board slides in along y with its wires soldered on. Fitted
// to a real board: snug, it does not fall out. ---
nano_rail_w = 1.5;           // walls, beyond the groove
nano_rail_clear = 0.15;      // the board's long edges to the groove bottoms
nano_rail_reach = 0.35;      // ledges and lips over the board's edges
nano_rail_gap = 0.15;        // the board's top to the lips
nano_rail_lip_t = 0.8;
nano_rail_stop = 1.5;        // the stops at the ends, along y
nano_rail_end_clear = 0.2;   // the board's ends to the stops
// Derived
nano_rail_in = nano_board.x / 2 + nano_rail_clear;        // the groove bottoms, |x|
nano_rail_hw = nano_rail_in + nano_rail_w;                // the walls' outer faces, |x|
nano_rail_tip = nano_board.x / 2 - nano_rail_reach;       // the ledges' and lips' edges, |x|
nano_rail_h = nano_under + nano_t + nano_rail_gap + nano_rail_lip_t;   // the walls' height
nano_rail_end = nano_board.y / 2 + nano_rail_end_clear + nano_rail_stop;   // a stop's outer face, |y|
nano_top_h = nano_under + nano_t;                           // the component side, over the rails' surface

assert(nano_rail_tip >= nano_row / 2 + nano_pad_d / 2 + 0.1, "The Nano's rails reach onto the pin rows' solder, make nano_rail_reach smaller");
assert(nano_rail_reach - nano_rail_clear >= 0.15, "The Nano can slip out of its rails sideways, make nano_rail_clear smaller");

// A pin's place on the board, [x, y]. GND and RST are on both rows: the
// digital row's unless row = "analog".
function nano_pin_digital(name, row) = row == "analog" ? false : search([name], nano_digital_row)[0] != [];
function nano_pin_k(name, row) = let(d = search([name], nano_digital_row)[0], a = search([name], nano_analog_row)[0])
   assert(nano_pin_digital(name, row) ? d != [] : a != [], str("No Nano pin ", name))
   nano_pin_digital(name, row) ? d : a;
function nano_pin(name, row) = [(nano_pin_digital(name, row) ? 1 : -1) * nano_row / 2,
                                (nano_row_pins - 1) / 2 * nano_pin_pitch - nano_pin_k(name, row) * nano_pin_pitch];

// The rails, from y0 to y1 (the board's ends by default). far_stop: a wall
// across the far end (-y), the board slides in jack end last; jack_stop: a
// stop at each side of the jack end, clear of a plug plug_w wide, the board
// slides in from the far end, jack first. The rails run on to the stops.
// lips = false: ledges and walls only, the board drops in from above (where
// something else keeps it down).
module nano_rails(y0 = -nano_board.y / 2, y1 = nano_board.y / 2, far_stop = false, jack_stop = false, plug_w = 12, lips = true) {
   ya = far_stop ? min(y0, -nano_rail_end) : y0;
   yb = jack_stop ? max(y1, nano_rail_end) : y1;
   stop_x = plug_w / 2 + 0.5;
   assert(!jack_stop || nano_rail_in - stop_x >= 1.5, "The Nano's stops too narrow beside the plug");
   h = lips ? nano_rail_h : nano_top_h;
   for (s = [-1, 1]) mirror([s > 0 ? 0 : 1, 0, 0]) {
      translate([nano_rail_in, ya, -0.01])
         cube([nano_rail_w, yb - ya, h + 0.01]);
      translate([nano_rail_tip, ya, -0.01])
         cube([nano_rail_in - nano_rail_tip + 0.01, yb - ya, nano_under + 0.01]);
      if (lips)
         translate([nano_rail_tip, ya, nano_top_h + nano_rail_gap])
            cube([nano_rail_in - nano_rail_tip + 0.01, yb - ya, nano_rail_lip_t]);
      if (jack_stop)
         translate([stop_x, nano_rail_end - nano_rail_stop, -0.01])
            cube([nano_rail_in - stop_x + 0.01, nano_rail_stop, h + 0.01]);
   }
   if (far_stop)
      translate([-nano_rail_in, -nano_rail_end, -0.01])
         cube([2 * nano_rail_in, nano_rail_stop, nano_top_h + 0.01]);
}

// --- The holder: the one way every component holds its Nano. No wider
// than the rails, nothing to slide past: the board drops straight down
// into a pocket. Walls with ledges along its long edges (no lips), two
// stops beside the plug at the jack end (a plug pulled out pulls the board
// against them), a stop at the far end (a plug pushed in pushes against
// it). The walls and the jack stops stand nano_holder_over above the
// board, so a jack end levered up
// round the clamp stays in them. A printed keeper (nano_holder_keeper) clamps the far end down
// across its full width (the ICSP header there is not soldered); it lies
// on the board between the walls (so it cannot turn) and is screwed down
// past the far end with one M3 x 8 button head self tapping screw. It
// stands nano_holder_preload over its seat: the screw bends it down onto
// the board, so the screw sets how hard it holds. Clamped at its far end,
// the board does not lift at either end (a plug pulled out would lift the
// far end, one pushed in the jack end, both round the stops). A component
// keeps nano_holder_box free for it (nano_holder_h high),
// nano_holder_plug_box for the plug, and room above to drop it in and
// drive the screw. ---
nano_holder_plug = [12, 9, 28];   // the plug: width, height, length with its strain relief (MEASURE, lib/usb.inc.scad's usb_plug)
nano_holder_reach = 3;       // the keeper over the board, from its far end (short of the pin rows)
nano_holder_keeper_t = 2.2;
nano_holder_over = 2.2;      // the walls and the jack stops over the board's top
nano_holder_keeper_clear = 0.2;   // to the walls, each side
nano_holder_preload = 0.3;   // the keeper's seat under the board's top
nano_holder_boss = 6.6;      // round the screw (the seat behind it, a pad under it)
nano_holder_hole_wall = 1.2; // the pilot hole to the board's end
nano_holder_hole = 6;        // pilot hole depth, from the seat
nano_holder_head = [5.7, 1.65];   // button head: diameter, height
nano_holder_pilot_d = 2.8;   // M3 self tapping
nano_holder_clear_d = 3.3;
// Derived
nano_holder_seat = nano_top_h - nano_holder_preload;        // the far stop's and the seat's top
nano_holder_wall_h = nano_top_h + max(nano_holder_over, nano_holder_keeper_t);   // the walls (beside the keeper too) and the jack stops
nano_holder_stop_x = nano_holder_plug.x / 2 + 0.5;           // the jack stops' inner faces
nano_holder_screw = [0, -nano_board.y / 2 - nano_rail_end_clear - nano_holder_hole_wall - nano_holder_pilot_d / 2];   // as near the board as the far stop lets it
nano_holder_y0 = nano_holder_screw.y - nano_holder_boss / 2;  // its far end
nano_holder_keeper_y1 = -nano_board.y / 2 + nano_holder_reach;   // the keeper's edge over the board
nano_holder_keeper_hw = nano_rail_in - nano_holder_keeper_clear;
nano_holder_box = [-nano_rail_hw, nano_holder_y0, nano_rail_hw, nano_rail_end];   // [x0, y0, x1, y1] on the surface
nano_holder_h = max(nano_top_h + nano_usb[1],               // the jack, or the keeper's screw head
                    nano_top_h + nano_holder_keeper_t + nano_holder_head[1]);
nano_holder_plug_box = [-nano_holder_plug.x / 2, nano_board.y / 2 + nano_usb_out,   // the plug, beyond the jack end
                        nano_holder_plug.x / 2, nano_board.y / 2 + nano_usb_out + nano_holder_plug.z];
nano_holder_surface = nano_holder_hole - nano_holder_seat + 0.6;   // the surface under it at least this thick (the pilot hole)

assert(nano_board.y / 2 - (nano_row_pins - 1) / 2 * nano_pin_pitch - nano_pad_d / 2 >= nano_holder_reach + 0.3, "Nano holder's keeper reaches onto the pin rows");
assert(nano_holder_stop_x <= nano_rail_in - 1.5, "Nano holder's jack stops too narrow beside the plug");
assert(nano_holder_seat >= nano_under + nano_t / 2, "Nano holder's far stop too low for the board's edge");
assert(nano_holder_wall_h <= nano_holder_h, "Nano holder's walls higher than the jack");
assert(nano_holder_boss / 2 >= nano_holder_head[0] / 2 + nano_holder_keeper_clear + 0.2 && nano_holder_keeper_hw >= nano_holder_head[0] / 2 + 1, "Nano holder's screw head off the keeper");
assert(nano_holder_y0 <= -nano_rail_end, "Nano holder's seat shorter than the far stop");
assert(nano_holder_keeper_t + nano_holder_preload + nano_holder_hole >= 8, "Nano holder's pilot hole too short for an 8 mm screw");

// The holder on the surface (z=0, the jack towards +y). Its pilot hole goes
// into the surface: nano_holder_holes() in the part's difference.
module nano_holder() {
   nano_rails(jack_stop = true, plug_w = nano_holder_plug.x, lips = false);
   // the far stop and the keeper's seat behind it, walls either side of the keeper
   translate([-nano_rail_in - 0.01, nano_holder_y0, 0])
      cube([2 * nano_rail_in + 0.02, -nano_board.y / 2 - nano_rail_end_clear - nano_holder_y0, nano_holder_seat]);
   for (s = [-1, 1]) mirror([s > 0 ? 0 : 1, 0, 0]) {
      // the walls, their whole length
      translate([nano_rail_in, nano_holder_y0, 0])
         cube([nano_rail_w, nano_rail_end - nano_holder_y0, nano_holder_wall_h]);
      // the jack stop
      translate([nano_holder_stop_x, nano_rail_end - nano_rail_stop, 0])
         cube([nano_rail_in - nano_holder_stop_x + 0.01, nano_rail_stop, nano_holder_wall_h]);
   }
}

module nano_holder_holes() {
   translate([nano_holder_screw.x, nano_holder_screw.y, nano_holder_seat - nano_holder_hole])
      cylinder(d = nano_holder_pilot_d, h = nano_holder_hole + 1);
}

// The keeper: a plate on the board's far end and over its seat
module nano_holder_keeper_2d() {
   difference() {
      translate([-nano_holder_keeper_hw, nano_holder_y0 + nano_holder_keeper_clear])
         square([2 * nano_holder_keeper_hw, nano_holder_keeper_y1 - nano_holder_y0 - nano_holder_keeper_clear]);
      translate(nano_holder_screw) circle(d = nano_holder_clear_d);
   }
}

// in place (on the board, not yet bent down); print = true: flat on z=0
module nano_holder_keeper(print = false) {
   translate([0, 0, print ? 0 : nano_top_h]) linear_extrude(nano_holder_keeper_t) nano_holder_keeper_2d();
}

// The board for the views: pin holes, mounting holes, the chip, the jack
module nano_part(c_board = "#1d4fa0") {
   color(c_board)
      difference() {
         translate([-nano_board.x / 2, -nano_board.y / 2, nano_under])
            cube([nano_board.x, nano_board.y, nano_t]);
         for (n = concat(nano_digital_row, nano_analog_row)) let(p = nano_pin(n))
            translate([p.x, p.y, nano_under - 1])
               cylinder(d = 1, h = nano_t + 2, $fn = 8);
         for (h = nano_holes)
            translate([h.x, h.y, nano_under - 1])
               cylinder(d = nano_hole_d, h = nano_t + 2, $fn = 16);
      }
   color("#202020")
      translate([0, -2, nano_top_h + 0.6])
         rotate([0, 0, 45]) cube([7, 7, 1.2], center = true);
   color("#b9c0c8")
      translate([-nano_usb.x / 2, nano_board.y / 2 + nano_usb_out - nano_usb_len, nano_top_h])
         cube([nano_usb.x, nano_usb_len, nano_usb.y]);
}
