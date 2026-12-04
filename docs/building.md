[Cockpit](../README.md) › Building

# Building

## Rendering

The OpenSCAD binary comes from the `OPENSCAD` environment variable; the
designs use an OpenSCAD development snapshot (the AppImage pinned in the
[Build](../.github/workflows/build.yml) workflow, from
[files.openscad.org/snapshots](https://files.openscad.org/snapshots/)) for
its much faster Manifold backend. Run `make` in a component directory:

```sh
cd switchpanel
make                       # render every .scad that changed (STLs + views)
make models                # only the STLs
make views                 # only the PNG views
make parts                 # only the 3D view's parts
make target/switches       # render a single file
make clean                 # remove target/
```

Output goes to `target/`. Views need a display (use
`OPENSCAD="xvfb-run -a openscad"` on a headless machine). Every view is
rendered twice, on the light and the dark ground (`<file>_<view>.png` and
`<file>_<view>_dark.png`, each with its own colour scheme from
`viewer/colorschemes/`, which the Makefile copies into OpenSCAD's user
config directory); if ImageMagick is installed they are trimmed, and the
main view also makes the page's hero (`<file>_hero.png`) and the grids'
thumbnail (`<file>_thumb.png`), both themes too.

## Markers

A scad file can hold several printable parts. Marker comments on the line
that instantiates a part tell the Makefile what to render:

```openscad
box_lid(); // Make module lid                        -> target/<file>_lid.stl
//#big_pots(); // Ignore module                      -> never rendered
//exploded_view(); // Make view main 62,0,32         -> target/<file>_main.png
card_print(); // Make print card                     -> target/<file>_card.pdf
face_print(); // Make print face black,#1f9e3a,white -> target/<file>_face.pdf, in colour
```

A leading `//` only hides a line from the OpenSCAD preview; the build still
renders it. A print is a 2D drawing for paper: exported
1:1 to an A4 PDF, filled black, with OpenSCAD's scale bar to check it. With
a list of colours it is a colour print (an instrument's face): rendered
once per colour, the file drawing only that colour's shapes
(`print_color`), and the layers laid over each other in that order with
[qpdf](https://qpdf.sourceforge.io/), which has to be installed for it. `{{gitrev}}` in the source is replaced with the short git hash,
so the version is embossed into the parts.

## Shared files

Values and modules shared by several files of a component go into a
`*.inc.scad` file that the others `include`. It is not rendered itself, and
changing it renders the whole component again. Bought parts that every
component uses are in [`lib/`](../lib/): [`lib/nano.inc.scad`](../lib/nano.inc.scad)
has the Arduino Nano (its sizes, pinout and a view model) and the holder
every component holds it in: the board drops into a pocket (walls with
ledges clear of the pin rows' solder, stops beside the plug and at the
far end) and a printed keeper clamps its far end over the unsoldered
ICSP pads with one M3 screw, so plugging the cable in or pulling it out
does not move it. Each component keeps the holder's footprint free and
prints its keeper (`<file>_nano_keeper.stl`). The Makefile copies `lib/*.inc.scad` into every component's
`target/` with its own includes, and changing one renders every
component again. The pocket is snug (0.15 mm a side): measure your Nano's
width (`nano_board`) before printing, clones differ.
[`lib/stepper.inc.scad`](../lib/stepper.inc.scad) has the stepper drive of
the compass and the instruments: the 28BYJ-48, the ULN2003 board (with
the places of its standoffs), the A3144 hall sensor and the homing
magnet, their sizes and view models.
[`lib/usb.inc.scad`](../lib/usb.inc.scad) has the USB cable (plug and cable
sizes).

## Printer and measurements

The printer is an Anycubic Kobra 3 V2 (255 x 255 mm bed). Large parts must
fit on it, and the files check it. Values that depend on bought parts
are marked MEASURE in the source; `assert()`s check that the derived
geometry still fits, so a wrong measurement fails the build instead of
printing a bad part.

## Pictures and the 3D view

The pictures are rendered from the current `master` by the
[Build](../.github/workflows/build.yml) workflow and published, together with
all printable STLs, on the
[project page](https://robertbraeutigam.github.io/cessna172/). The
[complete cockpit](https://robertbraeutigam.github.io/cessna172/viewer/?m=frame/frame)
can also be explored in 3D in the browser: turned, zoomed, exploded, a
click on a component links to its page and its own 3D view (every
component has one, linked from its page, e.g. the
[throttle box](https://robertbraeutigam.github.io/cessna172/viewer/?m=throttle/throttle_box)).

---

↑ [Cockpit](../README.md)
