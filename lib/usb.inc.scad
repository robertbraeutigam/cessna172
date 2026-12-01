// The USB cable from a component's Arduino Nano to the powered USB hub:
// its plug and cable. Shared by the components. The
// Makefiles copy lib/*.inc.scad into each component's target/, so a file
// includes it as <usb.inc.scad>.

// --- The cable, MEASURE ---
usb_plug = [12, 9, 28];      // mini USB plug: width, height, length with its strain relief
cable_d = 4;
