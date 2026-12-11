use <spool.scad>

// A large spool for strings of Christmas lights, with tapered sides and a
// tapered hub, sized to replace a 10 3/4" light-storage reel.

inch = 25.4;

// Outer diameter of the sides (mm)
od = 10.75 * inch;
// Hub outer diameter where it meets the sides (mm)
hub_od = 4.5 * inch;
// Space between the two sides at the rim (mm)
width = 2.75 * inch;
// Diameter of the hole through the hub (mm)
id = 92;
// Outer diameter of the thread (mm)
thread_od = 100;

// Thickness of the sides at the rim (mm)
wall_thickness = 3;
// Extra thickness of the sides at the hub (mm). Each side tapers from
// wall_thickness + flange_taper at the hub to wall_thickness at the rim,
// so the gap is 2 * flange_taper narrower at the hub than at the rim.
flange_taper = 3;
// How much smaller the hub diameter is in the middle than at the sides (mm)
hub_taper = 8;
// The arc size of each opening in the sides (degrees)
opening_arc = 20;

// Diameter of the light cord (mm). Sizes the keyhole and the rim notches.
cord_d = 6;
// Width of the narrow entry of the keyholes and rim notches (mm). Smaller
// holds the cord better but makes it harder to press in.
cord_neck = 4.2;
// Keyholes next to the hub on each side, for anchoring the start of the cord
cord_keyholes = 6;
// Notches around the rim of each side, for holding the end of the cord
rim_clips = 6;

$fs=0.5;
$fa=0.5;

*large_a();
*large_b();
large_preview();
*large_cutaway();

module large_a() {
    a_side(id=id, od=od, width=width, wall_thickness=wall_thickness,
           hub_od=hub_od, thread_od=thread_od, thread_margin=width/2,
           hub_taper=hub_taper, flange_taper=flange_taper, opening_arc=opening_arc,
           cord_keyholes=cord_keyholes, rim_clips=rim_clips, cord_d=cord_d, cord_neck=cord_neck);
}

module large_b() {
    b_side(id=id, od=od, width=width, wall_thickness=wall_thickness,
           hub_od=hub_od, thread_od=thread_od, thread_margin=width/2,
           hub_taper=hub_taper, flange_taper=flange_taper, opening_arc=opening_arc,
           cord_keyholes=cord_keyholes, rim_clips=rim_clips, cord_d=cord_d, cord_neck=cord_neck);
}

module large_preview() {
    preview_ch(id=id, od=od, wall_thickness=wall_thickness, width=width) {
        large_a();
        large_b();
    }
}

module large_cutaway() {
    cutaway_ch(id=id, od=od, width=width, wall_thickness=wall_thickness) {
        large_a();
        large_b();
    }
}

module large_thread_test() {
    thread_test(id=id, hub_od=hub_od, thread_od=thread_od);
}
