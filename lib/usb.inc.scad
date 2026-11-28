// The USB cable from a component's Arduino Nano to the powered USB hub:
// its plug and cable, the cable tie, and the printed post the cable is
// tied onto where the Nano is not in lib/nano.inc.scad's holder (the radio
// units' logic boards). Shared by the components. The
// Makefiles copy lib/*.inc.scad into each component's target/, so a file
// includes it as <usb.inc.scad>.

// --- The cable, MEASURE ---
usb_plug = [12, 9, 28];      // mini USB plug: width, height, length with its strain relief
cable_d = 4;
tie = [3.6, 1.3];            // cable tie, width x thickness
tie_clear = 0.6;             // added to the tie's width and thickness in a slot
tie_slot = tie + [tie_clear, tie_clear];

// --- Tie post: beside the cable where there is no room behind the plug
// (the radio units' open backs), the tie goes through a tunnel along it
// and around the cable beside it ---
tie_post = [10, 6, 6];       // along the cable (x) x across (y) x height
tie_tunnel = [4, 2];         // across x height, through the post along x
tie_tunnel_z = 1.5;          // its bottom over the post's foot

// The post, its foot on z=0, its middle over the origin
module tie_post() {
   difference() {
      translate([-tie_post.x / 2, -tie_post.y / 2, -0.01])
         cube(tie_post + [0, 0, 0.01]);
      translate([-tie_post.x / 2 - 1, -tie_tunnel.x / 2, tie_tunnel_z])
         cube([tie_post.x + 2, tie_tunnel.x, tie_tunnel.y]);
   }
}
