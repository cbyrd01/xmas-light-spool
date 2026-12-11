Christmas Light Spool
=====================

A large 3D-printable spool for storing strings of Christmas lights, written in
OpenSCAD. It is sized to replace a store-bought 10 3/4" light-storage reel.

The spool is two printed halves that screw together through the hub. The sides
get thicker towards the hub, so the gap between them widens towards the rim
and the cord feeds in easily. The hub narrows towards its middle, which keeps
the cord centred.

Status: rendered and checked in OpenSCAD, not test-printed yet.

### Dimensions

| | |
|---|---|
| Outer diameter | 10 3/4" (273 mm) |
| Hub diameter | 4 1/2" (114 mm) at the sides, 106 mm in the middle |
| Gap between the sides | 2 3/4" (70 mm) at the rim, 64 mm at the hub |
| Hole through the hub | 92 mm |
| Side thickness | 3 mm at the rim, 6 mm at the hub |

### Files

- `xmas_lights_spool_large.scad`: the dimensions, and a preview of the assembled spool.
- `xmas_lights_spool_large_a.scad`: the side with the threaded hub. Print one.
- `xmas_lights_spool_large_b.scad`: the side with the threaded collar. Print one.
- `xmas_lights_spool_large_thread_test.scad`: a short version of the two threaded
  halves with no sides, for checking the thread fit.
- `spool.scad`: the shared spool modules.

### Requirements

- [OpenSCAD][openscad] (tested with 2021.01).
- The [BOSL][bosl] library (the original BOSL, not BOSL2), cloned into your
  OpenSCAD library folder. On Linux:

      git clone https://github.com/revarbat/BOSL ~/.local/share/OpenSCAD/libraries/BOSL

To export a part for printing:

    openscad -o xmas_lights_spool_large_a.stl xmas_lights_spool_large_a.scad

### Printing

- The sides are 273 mm across, so they need a bed of at least 275 mm.
- Print each half with its flat side on the bed. No supports are needed.
- Use 4 perimeters so the hub walls print solid.
- Print the thread test first, in the material you plan to use. If the threads
  are too tight or too loose, adjust `thread_slop` in `spool.scad`.

### Holding the cord

Each side has six keyholes next to the hub and six notches around the rim.

- To start, pass the plug out through a side opening and slide the cord down
  the slot into the keyhole below it, then wind.
- To finish, press the end of the cord through the narrow entry of the nearest
  rim notch into its pocket.

Set `cord_d` in `xmas_lights_spool_large.scad` to the diameter of your cord, and
`cord_neck` to how tight the entries should be. A smaller `cord_neck` holds
the cord better but makes it harder to press in.

### Customizing

The values at the top of `xmas_lights_spool_large.scad` set the size, the two tapers
(`flange_taper` and `hub_taper`), the number of openings (`opening_arc`) and
the cord features.

Credit
======

This is based on [Pebble Light Strand Spool][original] by Steve Pomeroy.
`spool.scad` comes from that project, and the two-part threaded design and the
look of the sides are his.

Changes made here:

- A large size with its own hub and thread diameters.
- Tapered sides and a tapered hub that joins in the middle.
- Keyholes at the hub and notches at the rim for holding the cord.
- Thread changes for printing: a tighter fit, 45 degree flanks, and a lead-in
  on the hub thread.
- A thread test piece.

License
=======

The original work is copyright 2025 Steve Pomeroy. The modifications are
copyright 2026 Christopher Byrd. Both are licensed under
[CC BY-SA 4.0][cc-by-sa]; the full text is in [LICENSE](LICENSE).

[original]: https://github.com/xxv/led-strand-spool
[openscad]: https://openscad.org
[bosl]: https://github.com/revarbat/BOSL
[cc-by-sa]: https://creativecommons.org/licenses/by-sa/4.0/
