# Cessna 172 Home Cockpit

Hardware project to build a Cessna 172 cockpit for the X-Plane flight simulator.
Parts are designed in OpenSCAD and 3D printed. Each cockpit component lives in
its own top-level directory; new components should follow the same layout.

## Projects

- `throttle/` — throttle quadrant: throttle, mixture and carb heat controls.
  - `throttle_box.scad` — the main box. Linear potentiometers sit on stands
    inside, 6 mm rods (one per control) exit the front. The pots are read
    by MobiFlight on an Arduino Nano of its own in `lib/`'s holder on the
    floor (A0 throttle, A1 mixture, A2 carb heat), its USB jack behind a
    window in the back wall (`usb_plug`), the cable plugged in from outside. It is printed in one piece and has no lid: it goes
    through a cut-out in the frame's sheet (below the desk top), its front wall is the face with
    a flange (top and sides, `flange_w`) screwed onto the sheet, and two M5
    bolts through the floor go into the frame's bottom bar; `frame/frame.inc.scad`
    repeats these sizes.
    Its views show the pots, rods with knobs, clamps, pins, Nano, cable and wiring
    as view-only parts; the knob, clamp and pin shapes there are copies of
    the other files, keep them in sync.
  - `carb_heat_knob.scad`, `clamp.scad`, `pin.scad` — small parts (knob,
    rod clamps, pot hold-down pins).
- `flaps/` — `flaps.scad`: the flaps panel right of the throttle box,
  like the 172N's placard (WING FLAPS down the left, 0/10/20/30/40, 0 to
  10 twice as long as the others (`scale_at`), indicator slot, stepped
  lever slot). No housing: front plate with a
  flange left, right and bottom (none at the top), the face
  (`face_t`, a print of its own on the plate's front, raised white
  lettering, `face_white`), a foot on the frame's bottom bar (two
  M5, `foot_bolt_xs`), everything else on the plate's back within `body`;
  `frame/frame.inc.scad` repeats `flaps_plate`, `flaps_body`,
  `flaps_face_t`, `flaps_bolt_xs`. Lever: continuous, no detents; the
  slot (`lever_slot`) steps right (`jog`) at 10 and 20, the stem rests on
  the steps. The lever is an arm swinging on a fixed 6 mm rod (`y_p`
  behind the face, at the 0 mark's height, so the paddle is level at 0
  and leans down `theta(d)`) between two walls on the foot; one print
  (hub turning and sliding on the rod, arm, square stem, gear sector),
  the paddle separate on the stem in front of the face (it swings back
  towards the face: `r_pb`). A spring on the rod (`lev_spring`) pushes it
  left (against the steps, and its friction). The sector turns a wide
  pinion (`ratio` 5:1, `pin_a`) on a 16 mm rotary pot (`pot_*`, MEASURE)
  in the left wall; wiper on A0, `lever_table` (echoed, on its page)
  maps it to `flap_ratio`. `gear_2d` is a copy of
  `instruments/instrument.inc.scad`'s, keep them the same. Indicator: a
  carrier in its own channel under a screwed `strip`, a `yoke` screwed
  onto its post behind the strip, its horizontal slot driven by a pin on
  an SG90's arm (scotch yoke, D9, `arm_r`), the servo's shaft along y, on
  a rib off the left wall; the servo's interpolation table is echoed
  (`indicator_table`) and on its page. Nano in `lib/`'s holder on the foot
  at the left behind the servo and its rib, jack back, the plug and cable
  out behind the body. `sv_*` MEASURE (the NAV indicator's).
- `pedestal/` — `pedestal.scad`: the top of the pedestal under the
  throttle, the elevator trim wheel and the trim indicator, hanging
  under the frame's bottom bar like the parking brake (on no sheet): a
  box open at the back (`body`), the face (`face_t`, a print of its own
  glued onto the front plate, raised white lettering, `face_white`) in
  the sheet's front plane, two
  M5 (`bolt_dx`) up through its top plate (`top_t`) into the bar's
  bottom slot, a `lip` on the plate behind the bar, everything else on
  the front plate's back and the bottom; `frame/frame.inc.scad` repeats
  its sizes: `pedestal_size`, `pedestal_top_t`, `pedestal_lip`,
  `pedestal_bolt_dx`, `pedestal_wheel`, `pedestal_ind`. Printed on its face. The wheel (rim out of the face's slot)
  is glued on a 6 mm rod turning in the left cheek; a printed `coupler`
  on its right end turns in the right cheek and takes the D shaft of an
  EC11 encoder with detents (D2, D3; MobiFlight sends the pitch trim
  up/down commands, so the yoke's rocker still trims), its bushing
  clamped in a plate right of the cheek. The bearings and the plate's
  slot are open to the back (wheel, rod, coupler and encoder go in as
  one), closed by screwed keepers (`keeper_left`, `keeper_right`) whose
  tongues press a felt pad (`pad_*`) for resistance. The indicator: a
  rack in a channel on the front plate's back, its pointer through the
  slot, driven by an SG90 (D9) on a `bracket` through a pinion
  (`sv_sweep` for the travel). The Nano in `lib/`'s holder on the
  plate's back right of the encoder, its jack up, its keeper's screw
  over the foot, reached from behind. The `enc_*`
  (the heading indicator's) and `sv_*` (the NAV indicator's) values are
  MEASURE; `gear_2d` is a
  copy of `instruments/instrument.inc.scad`'s, keep them the same.
- `switchpanel/` — the Cessna 172N lower-left switch panel (master, light
  switches, ...; the ignition key is its own component, `ignition/`).
  Similar in function to the Saitek Switch Panel, but it should look as close to the real 172N panel as possible, and every
  switch position is a raw output wire for MobiFlight (active low, like a switch
  to GND). It is two panels printed separately and mounted side by side,
  ignition (`ignition/`) on the left, level with the switches (the frame's
  `switch_ign_rise`, computed, now 0) with the primer left of it; each has its own hole
  in the sheet and a flange all round. All of it hangs below the desk top
  in the frame's lower panel.
  - `panel.inc.scad` — included by both (`ignition/` has an identical
    copy, keep them the same): back height (`panel_h`, the same
    for both), thickness, rim, face flange (`flange_w`) with the mount
    holes, the separate face (`face_t`, printed front side up, its
    lettering white letters standing `label_raise` out of it,
    `face_white`; the panel behind it `panel_t - face_t` at the front)
    and the
    `panel_blank` plate (flange all round; `round0`/`round1` = false
    would leave it off an end). The back goes through a hole in the
    frame's sheet, the flange is screwed onto it; `frame/frame.inc.scad`
    repeats these sizes.
  - `primer.scad` — the primer: a small panel of its own left of the
    ignition at its key's height (not under the key like the X-Plane
    172N's: there it set the lower panel's bottom over the knees; own
    cut-out in the sheet, the ignition panel is not changed, its bracket
    behind the ignition's back), a push-pull knob with a twist lock (lug in a keyway
    in a tube on the panel back, quarter turn pocket at its end) and a
    bracket behind it with the 75 mm linear pot (the carb heat type),
    driven like the throttle's (rod, carrier over the slider ear, the
    throttle's plain clamps as collars) and a spring on the rod that pops the
    knob out when it is unlocked. The pot's wiper is on the switch
    panel Nano's A7. `panel.inc.scad` takes the back's height (`h`) for it.
  - `switches.scad` — a separate panel with the switch row: a red double
    rocker for MASTER (ALT, BAT), M12 toggles in the middle (PITOT HEAT
    and the LIGHTS group) and a black double rocker for
    AVIONICS (BUS 1, BUS 2), with the labels on its face; printed caps
    glued onto the rocker paddles (`rk_cap_*`, red and white, a V top
    with ribs) give them the Carling
    look, the paddle values (`rk_paddle_*`, `rk_top_r`, `rk_pivot_d`)
    are guesses; the layout
    copies the X-Plane 172N panel (rockers raised half way to the breakers,
    OFF under the toggles, ON beside the rockers). Above the
    toggles is a row of printed dummy circuit breakers (`breakers`, for
    show only, glued into hex pockets in the panel front; three colour prints:
    silver nut, black button, white rating). An Arduino Nano reads
    all switches (`switch_pins`, D2..), the ignition (`ignition_pins`,
    A0..A4), the primer (A7) and the parking brake (`park_brake_pin`,
    D12, `parkbrake/`), each on a pin of its own. The Nano sits
    in `lib/`'s holder on a separate printed carrier (`nano_carrier`)
    screwed onto two bosses on the panel back (one beyond the holder's
    far end, one beyond the plug), so it can be wired and tested
    before the panel exists. The switch list
    (`groups`) drives the layout. The `rk_*` values come from the rocker
    listing; `tg_*` are guesses until the switches are measured.

- `ignition/` — the left half of the switch panel, a component of its own.
  - `panel.inc.scad` — a copy of `switchpanel/panel.inc.scad`, keep them
    identical.
  - `ignition.scad` — its panel and face (the panel screws' heads in
    holes in the face) and the
    OFF/R/L/BOTH/START key switch built around a cheap
    mailbox cam lock (its 90° stop removed). It has a ball detent, end stops
    on a rotor lug, a spring-return START (pin + shoe + spring in an arc slot),
    and one magnet with a digital hall sensor per position; the wires are
    soldered to small prototype board pieces on the sensor legs, held on a
    printed arc (`holder`) under the cap. The header comment
    has the parts list and assembly order. The `lock_*` values are measured
    (the lock's stop tab is filed off, so it turns past 90°).
  - `ignition.lua` — FlyWithLua script for X-Plane that holds the starter
    while START is pressed (MobiFlight writes its dataref; it cannot hold
    a command itself).

- `parkbrake/` — `parkbrake.scad`: the parking brake handle, not in the
  panel: like the real one it hangs under the lower panel at the yoke
  column, between the knees (the frame checks `knee_gap`). Stowed it points left; pulled out
  (`pull`) against a spring, turned 90 degrees down and let go, it drops
  back `notch` into the set notch and stays out `set_out`. A 6 mm rod: the
  printed handle on its front (M3 onto the rod; its side view traced
  from a photo, `handle_px` scaled to `handle_len`: round hub, curved horn), a collar on its back
  whose lug (an M3 screw, also clamping it on the rod) runs in an h shaped
  gate slot in the body's tube; a compression spring (`spring_*`, MEASURE)
  between the front wall and the collar. The body hangs under the frame's
  bottom bar (a top plate, two M5 up into the bar's bottom slot), open at
  the bottom and the tube's back; its front wall, in the sheet's front
  plane, has the face glued on (PARK BRAKE, white, raised, `face_white`). A magnet in the collar over an
  A3144 in the tube wall when set; no Nano of its own: the sensor goes to
  the switch panel's Nano (D12). Its sensor and magnet are
  `lib/stepper.inc.scad`'s; `frame/frame.inc.scad` repeats its sizes
  (`park_*`).

- `yoke/` — `yoke.scad`: the hollow Cessna control wheel (trapezoid hub,
  bar with a sagging bottom, arms leaning inwards with block heads square
  on their ends; `arm_frame` places things on an arm end), its outline a
  point list rounded with offsets and extruded with stepped rounded edges
  (`body`). A 2.5 mm shell cut in its middle plane into front (`fwd`,
  panel side) and back (`aft`, pilot side) halves, and each half across
  the bar into a center and two horn pieces, at different places
  (`xs_fwd`, `xs_aft`) so the pieces overlap like bricks; M3 screws from
  the front into bosses in the back pieces, a lip on the back pieces' rim.
  The heads are separate prints on spigots (they stand out towards the
  pilot): top pad with the PTT, a 45 degree pad (left: trim rocker); a
  separate thumb rest (only on the head's side: a shelf tilted 30 degrees
  towards the pilot, concave round top, angled underside) is screwed onto
  each head's inner side. A printed collar bolted
  onto the hub front holds the bought aluminium control tube (short screws
  in threads in its wall: nothing crosses the bore); the USB cable runs
  through the tube. Inside: an Arduino Nano
  in `lib/`'s holder (on a 0.3 mm pad on the back center piece) in the
  hub (D2..D5), its jack up, the plug's end just under the tube's hole.
  `ffb.scad`: the force feedback base the tube goes into (VPforce
  controller, two 57BLF03, HTD 5M 15 mm belts). A printed carriage (its
  bridges deep under the beams, `z_web`, joined by keels) on
  four MGN12C blocks on two 300 mm MGN12 rails on two 2040 bars on edge
  (bars of the frame's desk part, front rail to rear rail) holds the
  25 x 5 aluminium tube in two 6805 bearings. Roll: the motor rides on the
  carriage, 14T to a printed 60T on the tube (4.3:1, two M5 in threads
  in the tube's wall, nothing crosses the bore; spacers to the bearings;
  stop screw against two lugs, +-95). Pitch:
  the motor fixed at the left bar's back, its 15T over a 15T idler at
  the front, the carriage clamped into the lower strand (direct). Stops:
  idler block, pitch motor mount, `stop` blocks (rubber, `bump`). A case
  of two printed hoods (`case_*`, open at the bottom, tabs onto the
  bars); two 60 mm fans (`fan_*`, MEASURE) in the back hood, `pf` under
  its top over the pitch motor, `rf` on its back wall behind the roll
  motor, vents in the front hood's sides. Electronics inside the case:
  the VPforce board on a printed `shelf` over the pitch belt (`board`,
  MEASURE), a printed `bay` between the bars at the back (its panel in
  the back wall takes the three cables in: USB-B, PSU, the yoke's USB; a
  riser up to the shelf in front of the pitch motor, `cable_gap`), the
  moving cables (roll motor, the yoke's USB) in a drag chain on its side
  on the desk under the carriage (`chain_*`, MEASURE, its bend
  `chain_usb_k` times the USB cable), from a printed `carrier` on the
  rear bridge (the USB cable's saddle out of the tube, `usb_r`; a
  `cable_bush` in the tube's end) to a `chain_end` on the right bar; the
  fixed cables back under the carrier and across under the pitch motor,
  the fans' leads on tie anchors under the back hood (`fan_ties`), the
  cables' ways point lists (`*_pts`) that draw them and echo their
  lengths. The forces, currents and strength (300 N leaning, `f_lean`)
  are computed, echoed, asserted and on its page; motor, pulley, belt,
  rail, bearing and tube values MEASURE. Coordinates: x from the tube's
  axis, y from the front rail's back face, z from the desk.
  `cockpit_ffb` (without the bars) is the frame's; `frame/frame.inc.scad`
  repeats the case's and bars' sizes (`yoke_housing`, `ffb_x0`,
  `ffb_bar*`, `yoke_shaft_*`).
  `psu.scad`: the force feedback base's 24 V supply, an open frame
  360 W PSU (S-360-24 type, `psu_*` MEASURE, a fan in its top) in a
  closed printed box (base and lid, PETG) in the desk part's right bay
  under the radio stack (the frame's `psu_*`, `psu_at`), fan end to the
  pilot, inlet end at the back over the rear rail, flush with the
  frame's back; its floor runs on as a `flange` on both long sides,
  lying on the right end crossbar and the frame's PSU bar, a row of M5
  holes in each (`hole_xs`), two bolted into each bar's top slot
  (`bolt_xs`, the frame's `psu_bolt_ys`); `cockpit_psu` is the
  frame's. The PSU on four pads (`pad`) at its bottom's
  M4 holes (`psu_holes`), L and N towards a mains bay (`bay_w`) with a
  fused IEC C14 inlet with switch (`inlet_*`, MEASURE) in the end wall,
  held by a backing block (`block_d`, the M3 nuts in it, one piece with
  floor, end and side wall, a `gusset`) against the plug's push and pull.
  Air in through a grille in the lid over the fan (`top_gap`), out
  through 2.5 mm slots (`vent_*`) in the walls beside the PSU, none over
  the terminals or in the bay. Three DC outputs (`dc_n`, `dc_ys`, the
  PSU's three -V, +V pairs; `dc_d`, `ffb.scad`'s `psu_d`, keep them the
  same), each out of a hole of its own in the end wall on the PSU's
  side, clamped (`dc_clamp`) on a saddle of its own in the floor; the
  first feeds the base, an unused one is closed by a `dc_blank`.

- `radio/` — the radio stack: the KMA 26 audio panel, two KX155 NAV/COMs
  and the KT 76C transponder (top to bottom) stacked without gaps in one
  cut-out of the sheet; every unit has its own Arduino Nano running
  MobiFlight (USB out through its back panel). The KX155's Nano is in `lib/`'s
  holder on the floor (`unit_nano_holder` in `radio.inc.scad`, on a pad
  `unit_nano_pad` where the floor is thinner than `nano_holder_surface`);
  the KT 76C's and KMA 26's sit on female headers on a logic board in
  floor rails. The driver and logic boards slide into rails on the floor
  from the back (`board_rails`, `board_slots` in `radio.inc.scad`, a
  group `g` = first rail's x, pitch, boards, the boards' front and back
  edge: the slot cut into a rail's side, closed outside); every unit's
  back is closed by a back panel (`back_panel`, `<unit>_back`, a print
  of its own): four M3 into bosses (`back_corners`, `rail_screw`), vents,
  the USB plug's slot, stop bars (`rail_stops`) up to the boards' back
  edges so they cannot slide out. `radio.inc.scad` also has the mux
  board's size.
  - `radio.inc.scad` — the stack's standard, included by every unit:
    unit width (`unit_w`, the KX155's, which checks it; every unit is as
    wide), the KX155's height (`unit_h`, 2.00"; each unit has its real
    height), the face (`face_t`, a print of its own in front of the
    body's plate, its lettering white letters standing `label_raise` out
    of it: `face_labels`, `*_face_white`; the button caps' labels flush,
    at least `btn_text_min` high)
    and plate, flanges on the left and right ends only with two M3 mount
    holes each, the 7 segment digit sizes (`dig_*`, MEASURE), and the
    parts and shapes the units share (tactile switch, MAX7219 board,
    rotary switch `rot_*`, the 16 mm volume pot's tab and bent
    pins `pot_*` (the tab in a pocket through the plate, `pot_tab_pocket`,
    the lettering off it, `pot_tab_box`), 3 mm LED `led`, bosses, knob body, crush bore, 7 segment drawing,
    the 7 segment module's pins `dig_rows`, `dig_pinout`, MEASURE), and the
    perfboard machinery every unit's boards use (`pb_*`, see Perfboards:
    grids, parts on holes with nets (`tact_on`, `led_on`, `dig_on`,
    `dip_on`, `nano_on`, `mux_on`, `pin_on`), checks, the drawing
    `pb_drawing` with `cut` for L shaped boards and `clip` for long ones,
    `pb_parts_3d`). Installed
    coordinates (x right, y back, z up).
  - `kx155.scad` — the KX155: COM USE/STBY with 6 digits (8.33 kHz,
    three decimals), NAV with 5, red 0.28" digits (two 3 digit modules per
    frequency, a MAX7219 kit board each, 4 chained), so it is wider than
    the real one; dual concentric frequency knobs (outer MHz, inner kHz,
    printed outer, inner and volume knobs), volume pots with switch,
    flip buttons on tactile switches. `groups` drives the display layout,
    `row` the bottom row. The digit boards' modules are on their grid (a
    frequency's two 9 holes apart, the board's two frequencies 20;
    `gap_half` takes what is left of `unit_w`), the boards are lists
    (`dg_parts`, `fl_parts`) drawn in views `com_board`, `nav_board`,
    `flip_boards`, M2 screws through grid holes. Its Nano is in `lib/`'s holder on the
    floor right of the driver boards (clear of the last rail's groove), every line on a pin of its own
    (`nano_pins`: 17 digital, the pots on A6/A7). The `enc_*`, `pot_*`,
    `tact`, `drv_*` values are MEASURE.
  - `kt76c.scad` — the KT 76C transponder, 1.65" high: IDT, display
    (flight level from X-Plane's pressure altitude, 3 digits; code, 4
    digits of two 3 digit modules; one MAX7219), annunciators R, FL, ALT,
    ON, GND, SBY as stencil words cut through a printed black display
    mask with a 3 mm LED cell each, code buttons 0..7, CLR, VFR (printed
    caps on tactile switches), function selector on a 12 way rotary switch
    limited to 5 positions. One L shaped front board carries the digits,
    LEDs and switches. A logic board in floor rails (like the KMA 26's)
    carries its Nano and a CD74HC4067 mux for the 16 buttons and selector
    positions (`nano_pins`, `mux_inputs`) and a 1 kOhm network for the
    annunciator LEDs. The face is laid out on the front board's grid
    (buttons 7 holes apart, the selector over VFR: `knob_x`, the digits,
    the LED columns); the boards are lists (`kt_front`, `kt_logic`)
    drawn in views `front_board_left`, `front_board_right`,
    `logic_board`, M2 screws through grid holes. The `rot_*` values are MEASURE
    (body and shaft the bought RS26 type's, the rest guesses); its locating
    peg goes in a slot in the plate's back (`rot_peg_pocket`), the walls
    give way to its body (`rot_clearance`).
  - `kma26.scad` — the KMA 26 audio panel, 1.30" high (`ap_h`): marker
    lamps O, M, I (lenses printed in their windows with the face in
    translucent filament, black letters in the face's black:
    `face_natural`; a
    3 mm LED in a cell each), MKR MUTE,
    two mini toggles (HI SENS/LO SENS/TEST, PILOT/CREW/ALL), INTERCOM
    volume pot, 10 audio select buttons in two rows (printed caps on
    tactile switches, the annunciator bar a slot lit by a 2 x 5 mm LED in
    a channel in the cap), MIC selector on the KT 76C's rotary switch (5
    positions); the concentric knob pairs are one stepped knob each.
    Marker board and button board on bosses (the face is laid out on
    their 2.54 mm grid, `pb`); a logic board in floor rails
    with an Arduino Nano running MobiFlight, a CD74HC4067 mux
    (inputs) and two 74HC595 (lamps) with a 1 kOhm network each, USB out
    the back; jumper wires soldered on at the front boards plug onto its
    header pins. The boards are lists (`bt_parts`, `mk_parts`, `lg_parts`:
    parts on holes, pins with nets) that the model, the checks (holes,
    overlaps, nets in one piece, jumpers matched to headers) and the
    drawings (views `button_board`, `marker_board`, `logic_board`, like
    the old hub's shield) all use. `labels` drives
    the face lettering (asserts keep it off everything else). The `tg_*`,
    `vol_*`, `bar_led`, `nano_high` values are MEASURE (guesses).
    The frame cuts the stack's one cut-out (`stack_units_h` in
    `frame/frame.inc.scad`).

- `compass/` — `compass.scad`: the 172's magnetic compass (Airpath C2300
  size), standing over the panel on a printed stand bolted into the frame's
  top bar (`frame/frame.inc.scad` repeats its sizes). The card is a
  drum (inverted cup) pressed onto a 28BYJ-48 stepper's shaft, over the
  motor, printed in black, its ticks and numbers standing out of the band
  (`mark_h`, painted white), numbers falling to the right like the real
  card. A magnet in the drum and an A3144 hall sensor on a post home it;
  an offset in MobiFlight's transform puts N under the lubber line. The
  case is printed (it was made for a paper card): its sizes stay
  (`bz_back`), the band fits inside them. Two colours: the white parts
  (drum marks, bezel lettering, lubber line) are `*_white` modules in the
  same print place, filling pockets in the black parts. MobiFlight on an
  Arduino Nano of its own (USB to the powered USB hub) drives the ULN2003 board;
  the base alone holds the Nano (the shell only clears it) in `lib/`'s
  holder (on a pad where the floor is too thin for its screw, `z_hold`),
  the jack stops in pockets in the back wall's foot; the keeper's screw
  is reached from above past the drum (`nano_reach`), which sets how far
  back the Nano lies and the case's depth. The coils stay on, so the floor (under the drum) and the
  shell's top have vent slots; a wall under the drum's front half (the
  wire shield, the sensor post in it) hides the wires from the window. Parts: base (everything is
  mounted on it), shell, bezel (window, dummy compensator screws, the
  glass in a pocket in its back), bezel back (holds the glass, lubber
  line), drum, stand. The motor, ULN2003, sensor and magnet values are
  `lib/stepper.inc.scad`'s (MEASURE).

- `instruments/` — the analogue instruments (holes in the frame's
  yoke sheet, `inst_c`).
  - `instrument.inc.scad` — the standard instrument, included by each:
    a 3 1/8" case put into the sheet's hole from behind (four screws from
    the front on the diagonals, like the real panel), lip, glass, dial (a
    cup holding the glass, the face glued in), needle on a 3 mm steel
    axle, a 1:1 pair of printed gears to a 28BYJ-48, a magnet in the motor gear over an
    A3144 hall sensor for homing, and a carrier with the ULN2003 board
    and an Arduino Nano of its own (MobiFlight, USB to the powered USB
    hub; in `lib/`'s holder like every instrument's, `nano_holder_fits`
    checks its footprint and the plug's zone on a carrier, `nano_holder_pad`
    thickens the 2.5 mm plate under its screw where the plate's other side
    is inside the instrument). The face is a colour `Make print`: drawn in `ink(colour)`,
    `print_page()` adds the glass template and the registration dots.
    The motor, board, sensor and magnet values are `lib/stepper.inc.scad`'s
    (MEASURE), the compass's too; `frame/frame.inc.scad` repeats the case's sizes and depth.
    Small gears, the motor behind the case over the axis, the carrier
    on posts behind it, all within the case's outline, 54 mm deep
    (`inst_depth` in the frame, which sets the force feedback yoke back
    for it). It also holds what the instruments with their own
    mechanisms share (gear radii, motor placement and clearance
    functions `m_body`, `m_ears`, `clear_cover`, `cover_pts`,
    `motor_at`, `along_xz`, `ring_gear_2d`, `sensor_pocket`; do not copy
    them into a file), and the carriers' places side by side
    (`carrier_slots`, x from each axis, by `inst_rows` and
    `inst_col_x`, the frame's layout): neighbours' places are checked
    against each other, each instrument checks its carrier is in its
    place (`carrier_in_slot`); a new instrument gets a place there.
  - `twin_drive.inc.scad` — the two motor drive of `hi.scad` and
    `tc.scad`, included after the instrument defines `y_bd` (the disc's
    paper), `y_ax` (the axle), `twin_nano_x` and `twin_posts`: motor A to
    the axle 1:1 (the standard's gears), a disc on the dial's hub turned
    by motor B's pinion in its internal ring gear (5:1), homed by a magnet
    in the disc over a sensor in the dial's front; the dial
    (`twin_dial`), the back plate with both motors slanted side by side,
    the carrier (two ULN2003s, the Nano, USB up, its holder's keeper end
    on the carrier's bottom edge, an angled plug bent back), their checks and view
    parts (`twin_drive_parts`). The instrument draws its case, the axle's
    part and the papers.
  - `rpm.scad` — the RPM indicator (tachometer): 0-35 hundred RPM over
    240 degrees, the 172N's stepped green arc and red line at 2700, a
    dummy hour meter.
  - `asi.scad` — the airspeed indicator (the six-pack's top left):
    KNOTS 40-200 on a non-linear scale (`asi_cal`, also the MobiFlight
    interpolation table on its page), MPH inside, the 172N's white,
    green and yellow arcs and red line at 160.
  - `vsi.scad` — the vertical speed indicator (the six-pack's bottom
    right, under the altimeter): 0 at 9 o'clock, UP over the top and DOWN
    under it to 2000 ft/min, the 20s either side of 3 o'clock, on a
    non-linear scale (`vsi_cal`, also the MobiFlight interpolation table
    on its page); white on black. The standard, 54 mm deep.
  - `ai.scad` — the attitude indicator (the six-pack's top middle,
    modelled on the RC Allen 172 instrument: its dial and bowl markings,
    the yellow airplane on a pedestal, the index): the standard's case front, then its
    own mechanism. A roll frame (a thin roll dial ring ending at the long
    bank marks, two arms, a back disc with the roll gear) turns in a
    printed sleeve (front ring with the bank index, a triangle hanging
    from the top with a slit for the dial's zero line, and the glued-in
    airplane on its pedestal with the bottom mask; legs to the back
    plate). A square front bezel (`bezel`, the frame's `ai_bezel`) in
    front of the sheet, the case's 4 screws through its corners, a dummy
    knob on its bottom edge. The horizon is a bowl (part of a
    sphere, `bowl_r`, two halves in sky and ground filament glued at the
    horizon, raised ribs a white second colour, `ai_bowl_ribs`; the index
    and airplane yellow and the pedestal brown are flush inlays) on pivot pins in the arms, 1:1
    with the pitch, ±`pitch_max`. The pitch motor rides on the roll frame
    inside the bowl (bracket on the back disc, rack-cut pinion to a gear
    sector on the bowl's hex hub, 3:1), homed by a magnet in the bowl's
    side over a sensor in the right arm (`home_pitch`); its 7 wires cross
    the roll axis through an MSM-12-08A capsule slip ring (`sr_*`, the
    hole circle MEASURE) screwed onto the back plate. The roll motor is
    alone on the back plate, its body beside its shaft, 1:1 to the roll
    gear; two ULN2003s and a Nano on a carrier behind it. Print `face`
    (roll dial). 131 mm deep (`ai_depth` in the frame: it stays over the
    force feedback yoke's housing).
  - `alt.scad` — the altimeter (the six-pack's top right): the standard's
    case front with three screws (the lower left place is the knob's),
    then its own mechanism. Two needles on concentric shafts (100 ft on
    the 3 mm axle, 1000 ft on a 4 mm brass tube, `tube` MEASURE; no
    10000 ft needle, the airplane stays under 10000 ft), each with a
    28BYJ-48 of its own and its own home: motor C on a rear plate drives
    the axle directly (a coupler with the magnet), motor B on the back
    plate turns the tube's gear (layer `y_l2`) through 28:14 gears, so
    the motor's one home a turn is the needle's (the magnet in the motor
    gear). The Kollsman windows: a disc
    behind the dial (a printed paper ring: inHg 28.1-31.0 inside, shown
    at 3 o'clock, hPa 952-1049 outside, shown at 9 o'clock) turned by the
    knob through an idler and an internal ring gear (`z_k`, its gears in
    layer `y_l1`), a 10 turn
    pot on the knob's shaft (`pot_*`, MEASURE) gives MobiFlight the
    setting absolutely (A7). The keeper holds the disc on the dial's hub
    and its legs press and key the dial. Boards on a carrier behind
    motor C. Print `face` (face and Kollsman ring). 114 mm deep
    (`alt_depth` in the frame: top row, over the housing).
  - `hi.scad` — the heading indicator (the six-pack's bottom middle):
    the standard's case front with two screws (top diagonals), the lower
    corners are the knobs': EC11 rotary encoders with push switches in
    brackets of the case (`enc_*`, MEASURE; left: gyro set, right: bug),
    nut behind the sheet. A white printed airplane glued on the glass,
    the mask (fixed ring: index, 45 degree marks) behind it, the card
    (on the 3 mm axle, 1:1 to motor A like the standard's needle) in the
    mask's opening, the bug disc behind the card (its edge shows the
    orange bug) turning on the dial's hub, an internal ring gear on its
    back turned by motor B's pinion (5:1), its magnet in the disc and the
    sensor in the dial's front. The motors side by side on the back
    plate, slanted so their covers pass; the carrier (two ULN2003s, the
    Nano, USB up) behind them, facing back (the drive is
    `twin_drive.inc.scad`). 77 mm deep (`hi_depth`) only
    above `hi_deep_z`, 19 mm under it (`hi_low_depth`): the frame checks
    both against the housing. Print `face` (card, bug ring, fixed ring).
  - `tc.scad` — the turn coordinator (the six-pack's bottom left): the
    standard's case front with four screws, no knob, and the heading
    indicator's two motor drive. The white airplane on the 3 mm axle in
    front of the face (1:1 to motor A, the standard's), the face plate
    (a cup holding the glass, the face glued on) with the inclinometer's
    tube as a slot round the axis under it (`ball_r`, ±`slot_a`) and two
    bridges for the wires; behind it the ball disc (the black ball on a
    paper ring) on the dial's hub, an internal ring gear turned by motor
    B's pinion (5:1), its magnet in the disc, the sensor in the dial's
    front. The carrier behind the motors, shifted left of the HI's
    (`carrier_slots`). 80 mm deep (`tc_depth`) only above `tc_deep_z`,
    22 mm under it (`tc_low_depth`), checked by the frame. Print `face`
    (face and ball ring).
  - `cdi.scad` — the NAV indicators (NAV 1 and NAV 2 are the same print,
    a Nano each): a VOR course deviation indicator, no glideslope. The
    standard's case front with three screws, the OBS knob at the lower
    left. The azimuth card is a ring in front of the needle (toothed
    band behind it, riding on a guide ring glued on the dial), turned
    mechanically by the knob's pinion (`z_card` / `z_kp`, 3.33 knob
    turns a card turn); a gear pair on the knob's shaft behind the dial
    turns a sensor gear 1:1 with the card (`z_sg` / `z_kg` must equal
    it), its diametric magnet over an AS5600 board (`as_*`, MEASURE)
    whose analog output (A7) gives X-Plane the OBS absolutely, endless.
    The needle hangs from a pivot at the top (`pivot`, behind the card),
    5 dots each side; a gear sector on its axle is turned 4:1 by a
    28BYJ-48's pinion, homed by a magnet in the sector. The TO/OFF/FROM
    flag is a printed sector on an SG90 servo (`sv_*`, MEASURE) behind a
    window in the face, OFF in the middle. Layers: card, needle, dial,
    layer 1 (flag, knob gear, sensor gear), layer 2 (sector, pinion,
    AS5600), back plate (motor, servo), carrier (ULN2003, Nano). 81 mm
    deep (`nav_depth`) only right of `nav_deep_x` (the force feedback
    housing ends just right of NAV 1's left edge), 20 mm left of it
    (`nav_low_depth`), checked by the frame. Print `face` (card, face,
    flag fields; black, red, white).

- `lib/` — not a component (no Makefile, no README): bought parts that
  every component uses, as `*.inc.scad` files the Makefiles copy into each
  component's `target/` (a component's own include must not take one of
  their names).
  - `nano.inc.scad` — the Arduino Nano: its sizes (`nano_*`, MEASURE),
    pinout (`nano_digital_row`, `nano_analog_row`, `nano_pin(name, row)`),
    a view model (`nano_part`) and the shallow rails it slides into
    (`nano_rails`: walls with a groove whose ledge and lip reach only
    `nano_rail_reach` over the board, clear of the pin rows' solder;
    `far_stop`, `jack_stop`, `lips = false` to drop it in from above),
    fitted to a real board, and the holder built on them, the one way
    every component holds its Nano (`nano_holder`): the board drops into a
    pocket (walls and ledges, stops beside the plug at the jack end and at
    the far end, the walls `nano_holder_over` above the board), a printed
    keeper (`nano_holder_keeper`, `// Make module nano_keeper` in each
    component) clamps its far end over the unsoldered ICSP pads with one
    screw past the far stop, preloaded (`nano_holder_preload`) so the
    screw sets the grip. A component keeps `nano_holder_box` free
    (`nano_holder_h` high) and `nano_holder_plug_box` for the plug, the
    surface at least `nano_holder_surface` thick (a pad where it is
    thinner), and room above to drop it in and drive the screw. In its own
    coordinates (middle at the origin, on z=0, component side up, the
    jack at +y); each component places it with a proper rotation (a
    mirror swaps the pin rows). Every component with a Nano includes it:
    throttle, yoke, switch panel, compass, radio, instruments, pedestal, flaps. Its names
    are global: do not reuse them in a component.
  - `stepper.inc.scad` — the stepper drive of the compass and the
    instruments: the 28BYJ-48 (`motor_*`, `shaft_*`, view model
    `motor_local`: flange top at z=0, shaft up, body towards +y), the
    ULN2003 board (`uln_*`, its standoffs `uln_standoff`,
    `uln_standoff_d`, its holes `uln_hole_xy` from its middle, the room in
    front of it for the female Dupont plugs on its pins `uln_plug_room`,
    which every board's clearance and depth counts, view model
    `uln_part` on a plate at z=0), the A3144 (`sensor`) and the magnet
    (`magnet`), all MEASURE (the parking brake takes the last two). The holders (motor posts and plates,
    carriers, sensor pockets) stay in the components.
  - `usb.inc.scad` — the USB cable: plug (`usb_plug`) and cable
    (`cable_d`) sizes (MEASURE).
    The throttle and the compass take `usb_plug` for their back wall
    windows; the instruments do not include it (their `usb_plug` is a
    length).

- `viewer/` — not a component (no Makefile, no README): the interactive
  3D view, a static page (`index.html`, `viewer.js`, `viewer.css`,
  three.js 0.187 from jsDelivr), deployed as it is, and `glb.py`, which
  every Makefile runs on the parts (see Parts below). It shows a file's
  `Make part` parts, in OpenSCAD's coordinates turned z up, from its
  `main` view's camera; the frame's (`?m=frame/frame`) is the complete
  cockpit, its components linked to their own views.

- `frame/` — the aluminium extrusion frame on the desk and the 3 mm
  plywood or HDF panel sheets over it, all 2020 profile (but the yoke's
  two 2040 bars), planned for the
  finished cockpit only (physical instruments, DIY radio stack, force
  feedback yoke; the Saitek yoke and radio panel are bridged outside the
  model). `frame.inc.scad` holds the
  extrusion/sheet standard, the
  sizes of the components it carries (copies of the other components'
  values and the yoke's reach, keep them in sync), the layout
  and its checks; `frame.scad` has the
  views and the cut list (echo), no printed parts. Its `main`, `front`,
  `back` and `behind` views are the complete cockpit: it `use`s
  every component's file and places its own model (a `cockpit_*` module
  in each component, in that component's coordinates, the instruments'
  `*_parts`); keep those modules when a component's views change, and
  give a new component one. The other views show blocks. Every
  component brings its own front face and is screwed onto a cut-out in the
  sheet; heavy or pulled ones also stand on the frame. The layout follows
  the X-Plane 172N panel (`n172_*`) around the yoke column (its height
  the Saitek yoke's, its shaft through a round hole in the sheet): above
  it the instruments (`inst_c`: six-pack,
  NAV 1 and 2 right of it, RPM beside the column), right of them the radio
  stack (`stack_cut`, in the middle of the radio sheet); below the desk top the lower panel (primer, ignition,
  switch row, throttle box and flaps (`flaps/`) on the bottom bar),
  its backs under the desk's underside, its bottom
  over the pilot's knees (`knee_z`, the chair lowered), the parking brake
  (`parkbrake/`) hanging under it between the knees (`knee_gap`). The
  force feedback base's case (`yoke/ffb.scad`) stands set back
  (`ffb_back`), behind the front rail, so the instruments' deep cases fit
  in front of it, on two 2040 yoke bars of the desk part (`ffb_bar*`,
  as long as the crossbars, checked); its power supply's box
  (`yoke/psu.scad`) sits in the right bay on the right end crossbar and
  a PSU bar of the desk part, its flanges bolted on (`psu_*`, checked). The
  width is computed (`frame_w`). The frame
  is two parts bolted together: the vertical front part in front of the
  desk edge (a bottom bar, three uprights on it: left end, the post
  (`x_p`) between the switch panel and the throttle box and between the
  NAV indicators and the radios, right end; a top bar on them; both bars
  continuous over the whole width; the pedestal (`pedestal/`) hanging under the bottom bar under
  the throttle; bars cut to length; four separate rectangular sheets,
  one per group, each mounted and taken off on its own: switches
  (primer, ignition, switch row), throttle (throttle, flaps), yoke (the
  column, the instruments), radio; each held on three sides
  (`sides_held`, checked): they meet at the desk top (`z_seam`, loose, no
  bar at the yoke column) and at the post's left side
  (`x_seam`): the right sheets cover the post and are screwed onto it,
  the left ones onto corner brackets on its left side slot
  (`post_bracket`, `post_brackets`), their free legs flush with its
  front), and the
  desk part (a ladder on the desk, stock lengths, both rails continuous
  (`rail`)), with 45 degree braces between them (stock bars cut square,
  bought 45 degree connectors). The front rail runs past the sheet at both
  ends (`ear_len`), where two bought screw clamps clamp it onto the desk
  (no printed parts in the load path: they creep under constant load).
  The powered USB hub stands on the desk right of the yoke (not bolted
  down); the crossbars are as long as the force feedback base's case
  needs.

## Documentation

The look of the documentation (the Markdown pages, the rendered images and
the 3D viewer) follows the design system "Cessna 172 home cockpit"
(https://claude.ai/artifact/7FBo2gwqgWy6nVszukZM5a): its Pages, Renders
and 3D viewer sections are the rules, the repo keeps no copy of them.
Check every change to the pages, renders and viewer against it. The status
badges it draws are `docs/status/<status>.svg` and `<status>-dark.svg`.

Every model with views and 3D parts has one page (the design system's
inventory): `<dir>/README.md` in a directory with one such model,
`<dir>/<file>.md` beside its `.scad` in a directory with several
(`yoke/`, `instruments/`, `radio/`, `switchpanel/`), whose `README.md` is
then the family page (what the members share, a grid of them). A page
describes its model (working principle, hardware with shop links, wiring,
assembly) in the template's fixed order: breadcrumb, H1, hero, links line,
summary, fact table (Status, Board, USB, Prints), the sections, Views,
the previous/next footer (the inventory's reading order). The model's
Name is the first line of its `.scad` (`// <Name>: <description>`), and
only there. The top-level `README.md` is the overview: two sentences,
the cockpit's hero and the component grids by group, then, for people
who build it, short sections: Building (rendering, printer, MEASURE),
Connections (every MobiFlight component has its own Arduino Nano, each
radio unit too; the parking brake's one sensor is on the switch
panel's, with one USB cable to a powered USB hub on the desk right of
the yoke, so each one stands and is tested on its own; switches go to
GND on the Nano's internal pull-ups; the MobiFlight Connector), Powered
USB hub (port count, the current table: MobiFlight cannot switch a
stepper's coils off, so every 28BYJ-48 draws about 0.25 A all the time)
and Power (later). Keep them short; the pages link there
(`../README.md#connections`) instead of repeating it. What a
component takes from the hub (ports, current, its peculiarities) is in
its own page, in a *USB* paragraph, and in short in its fact table.
Links between pages are relative. Keep them in sync when a design, part
list or wiring changes: the component's page (its *USB* paragraph and
fact table too when its board or its current changes), its status badge
(`docs/status/`) when it is built, and the top-level README's
Powered USB hub table when the hub's totals change. (The old hub, a Mega
with RJ45 ports and Cat5 cables, is retired; its `hub/` directory is in
the git history.) A new model gets its own page, a place in the reading
order (the neighbours' footers) and a cell in the top-level grid; do not
add other docs files. The scad header comments stay as the in-source
summary.

The pages' images are not committed. The `Build` workflow
(`.github/workflows/build.yml`) runs `make` in every component on each push
and, on `master`, deploys the STLs, PNGs, PDFs and the 3D view's parts
(`.glb.gz`, `_parts.json`) to GitHub Pages at
`https://robertbraeutigam.github.io/cessna172/<component>/<file>`, and
`viewer/` (the 3D view, three.js from a CDN) beside them; the
pages link there. It caches each component's `target/` together with
`target/.sources.sha256` (hashes of the sources it was made from), so only
changed `.scad` files are rendered again; a changed Makefile or include
(the component's own or `lib/`'s) or view colour scheme re-renders the
whole component. Unchanged parts therefore keep the `{{gitrev}}` of the
build that last rendered them. The build also publishes `docs/status/` as
`status/`.

## Building

Run `make` inside a component directory (e.g. `throttle/`). The OpenSCAD binary
comes from the `OPENSCAD` environment variable (set in the user's environment
to an OpenSCAD development snapshot AppImage, the one pinned in
`.github/workflows/build.yml` (`OPENSCAD_APPIMAGE`), for the Manifold backend;
the Makefile does not define it):

```sh
cd throttle
make                       # render every .scad that changed (STLs + views)
make models                # only the STLs
make views                 # only the PNG views
make parts                 # only the 3D view's parts (3MF)
make target/throttle_box   # render a single file
make clean                 # remove target/
```

All projects share the same Makefile; keep the copies identical.

`*.inc.scad` files hold values and modules shared by the files of a
component, which `include <name.inc.scad>` them. They are not rendered, the
Makefile copies them into `target/` (models are rendered from there) and
every model depends on them, and the build workflow renders the whole
component again when one changes. A model may also `use` another
component's file (`use <../../<dir>/<file>.scad>`, from `target/`; only
the frame does): the Makefile makes it depend on that file and its
directory's includes and puts `lib/` on `OPENSCADPATH` for their
includes, and the build workflow keeps their hashes
(`target/.uses.sha256`) to render it again when one changes. The shared ones in `lib/` are copied
the same way (included as `<nano.inc.scad>`), and a change to one renders
every component again. Do not assign a variable again that the
include already defines: OpenSCAD silently takes the last value.

Output goes to `target/` (not committed). `target/<file>`,
`target/<file>.views` and `target/<file>.parts` are empty markers used by make to skip up-to-date files;
the STLs and PNGs sit next to them. Old STLs are not
removed when a module is renamed or deleted, so `make clean` if in doubt.

### Modules: one scad file, several printable STLs

A "module" here means one unit of 3D printing, not an OpenSCAD `module`. A file
declares them with marker comments on the line that instantiates the geometry:

```openscad
box_lid(); // Make module lid
//#big_pots(); // Ignore module
```

- `// Make module <name>` — the Makefile renders a separate
  `target/<file>_<name>.stl` containing only that line. It first comments out
  every marker line, then uncomments one at a time. **A leading `//` on a Make
  module line does not disable it in the build**; it only hides it from the
  OpenSCAD GUI preview. To stop building a module, remove the marker.
- `// Ignore module` — never rendered. Used for reference geometry (pots, rods)
  that is shown with `#` in the preview while designing.
- `// Make print <name>` — a 2D statement exported to
  `target/<file>_<name>.pdf`, 1:1 on an A4 page, filled black (paper
  parts; the PDFs are deployed with the STLs). Prints are
  made with the models, also from files with modules.
  `// Make print <name> <colour>,<colour>,...` (no spaces in the list) is
  a colour print: the statement is rendered once per colour with
  `print_color` set to it, the file drawing only that colour's shapes
  (`ink()` in `instruments/instrument.inc.scad`), each layer filled with
  its colour, and `qpdf` overlays them in the list's order (later covers
  earlier; white covers, it is the paper). The PDF export centers every
  layer on its own outline, so the file must draw the same registration
  marks in every layer.
- Files without any `Make module` marker are rendered whole to
  `target/<file>.stl`, unless they have `Make view` markers: then they
  only make views (their asserts are still checked), like `frame.scad`.

Marker format is strict: the name is a single word, separated by single
spaces, and it must be the last thing on the line (trailing spaces are OK).
The whole statement must fit on that one line, e.g.
`translate([0, 0, z]) rotor(); // Make module rotor`, because the Makefile
comments out and uncomments whole lines.

### Views: PNG pictures of the design

```openscad
//exploded_view(pos = 0); // Make view main 62,0,32
```

`// Make view <name> <rx>,<ry>,<rz>` renders that line alone to
`target/<file>_<name>.png`, with the camera rotated as given (`0,0,0` looks
from +z) and automatically framed. Views use the colored OpenSCAD preview
renderer (OpenCSG), so they need a display, and they are rendered at twice
the size and then trimmed, scaled and padded with ImageMagick (`convert`) if it
is installed. Every view is rendered twice, in the light and the dark
theme (`target/<file>_<name>_dark.png`), each with its own colour scheme
(`viewer/colorschemes/`, Tomorrow with the theme's ground; the Makefile
copies them into OpenSCAD's user config directory,
`~/.config/OpenSCAD/color-schemes/render/`). With ImageMagick the `main`
view (or the first view if there is no `main`) also makes the hero
(`<file>_hero.png`, 1600x900) and the thumbnail (`<file>_thumb.png`,
640x480), in both themes. View names `hero`, `thumb` and `*_dark` are
reserved. There is no montage.
View lines are usually commented out in the source so the GUI
preview shows the parts; as with modules, that does not stop them from being
built. Keep view-only geometry and colors (bought parts, labels, exploded
layouts) in `*_view` / `*_part` modules so they never end up in an STL.

### Parts: the interactive 3D view

```openscad
//pot_part(true, rod_x(1), ear_y(1)); // Make part throttle_pot 0,0,35
```

`// Make part <name> <x>,<y>,<z> [<component>/<file>]` renders that line
alone to `target/<file>_<name>.3mf`, with its `color()`s (the 3MF export
keeps them), and `viewer/glb.py` (Python, standard library only) makes
that the gzipped binary glTF the viewer loads,
`target/<file>_<name>.glb.gz` (one mesh per colour and its feature edges;
the browser parses a 3MF's XML far too slowly for the cockpit's million
triangles). `target/<file>_parts.json` lists the file's parts in their
order, each with its offset (mm, the file's coordinates) when the view is
exploded (required) and the file it comes from, if given (the frame's
parts: the viewer links that model's page and, if it has parts, its own
3D view), the model's `name` (the first line of the `.scad`, up to its
colon), its `page` (`<dir>/README.md` in a directory with one model with
parts, else `<dir>/<file>.md`), the camera of every named view (`views`)
and of the file's `main` view (or its first view's), which the viewer
starts from. They make the interactive 3D view in the browser
(`viewer/`, deployed with the renders: `viewer/?m=<component>/<file>`;
`&v=<view>` opens it at a view's camera, `exploded` exploded, `&p=<name>`
selects a part, `&theme=light|dark` forces a theme, else it follows the
system's): it turns, zooms, explodes, picks parts out, lists them by name
(`_` as spaces), has a button per view (a menu over six) and links the
model's page. Parts are view-only like the
views (the `*_part` modules), the whole of the assembled design, each
piece someone would want to pick out (a pot, a rod with its knob) a part
of its own; the offsets usually follow the file's exploded view. Part
lines are commented out in the source like the view lines. Every
component's file has parts (a new one gets them too), its page links
its view; `frame.scad`'s are the complete cockpit, a part per component
(`*_at()` modules placing each like `complete_view()`), which the
top-level README links.

The Makefile also replaces `{{gitrev}}` in the source with the short git hash,
so a version can be embossed into a part. Files are rendered from the copy in
`target/`, so any `use`/`include` paths would resolve relative to `target/`.

## Design conventions

- Units are millimetres. `$fn` is set at the top of each file.
- Dimensions go in named variables at the top of the file, with derived values
  computed from them; reuse the same names across files (e.g. `pin.scad`
  repeats the `big_pot_*` values from `throttle_box.scad`).
- Hole clearances used so far: 3.2–3.3 mm for M3 screws, 2.8 mm for M3 self
  tapping pilot holes, 2.1 mm for M2 pilot holes (the ignition, built,
  and perfboards' screws, see Perfboards; use M3 for other new parts; M2 does not go through the Nano's 1.8 mm
  mounting holes, it goes in rails), 4.2 mm for M4 / the USB cable, 5.3 mm for M5 (frame), 6.2 mm for the 6 mm rods, 11.2 mm for
  the rod nuts.
- The printer is an Anycubic Kobra 3 V2 with a 255 x 255 mm bed. Pieces must
  fit it; files with big parts check it with a `bed = [255, 255]` parameter.
- Lettering is a white second colour, never on the bed: a face with
  lettering is a print of its own, front side up, its letters standing
  0.6 mm (`label_raise`) out of its front (`face` and `face_white` STLs),
  clamped by the mount screws or glued onto the body. Flush inlays
  printed front side down only on small parts (button caps, knobs), their
  letters at least 2.6 mm high (the KMA 26's button labels).
- Values that depend on bought parts are grouped as parameters marked
  MEASURE, and `assert()`s check that derived geometry still fits, so a
  wrong measurement fails the build instead of printing a bad part.

### Perfboards

How a perfboard (2.54 mm grid) and what holds it are designed, as the
radio units' boards are (the machinery, `pb_*`, in
`radio/radio.inc.scad`; a component outside the radio copies what it
needs):

- Everything on a board sits in its grid holes. Where parts on a board
  must line up with the face (switches under caps, LEDs behind windows),
  the face is laid out on the board's grid, not the other way round, and
  asserts check every part lands on its holes.
- A board is a list of parts on holes, each pin on a named net. The model,
  the checks (on the grid, no hole used twice, parts apart, every net in
  one piece, jumpers matched to the header pins they plug onto) and its
  drawing (a `Make view` of the board as built, the back's wiring drawn
  through it, like the old hub's shield) all come from that list.
- Screws holding a board are M2 pan head self tapping (`pb_*` in
  `radio/radio.inc.scad`: a 2.4 mm hole, a 3.8 mm head, a 4.5 mm boss, a
  2.1 mm pilot), each through an existing grid hole drilled out, never
  between holes, so it is easy to drill. The four holes beside it stay
  free (the head and the boss cover them), and it stays at least 1.5 mm
  plus the hole's radius from the edge. The exception: a standard size
  board used uncut keeps its own mounting holes (usually 3 mm, in the
  corners), with M3 through them.
- A board in rails (the radios' logic and driver boards) needs no screws;
  its edge columns are under the rails, keep them free.

## Verifying changes

After editing a `.scad` file, run `make` (or the single-file target) in the
component directory and check it finishes without OpenSCAD errors/warnings.

## Git

Commit messages are short imperative summaries, e.g. `Add reverse pin`,
`Modify slider clamp`.
