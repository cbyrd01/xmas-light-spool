// Spool modules from "Pebble Light Strand Spool" by Steve Pomeroy,
// https://github.com/xxv/led-strand-spool, licensed CC BY-SA 4.0.
// Modified for the Christmas light spool: tapered sides and hub, a settable
// hub and thread diameter, cord keyholes and rim notches, and thread changes
// for printing. See README.md.

// TODO break this out parametrically so that there can be spool_10m.scad and similar
// id 70, od 120 width 20 is 10m
include <BOSL/constants.scad>
use <BOSL/threading.scad>
use <BOSL/transforms.scad>

// Spool inner diameter (mm)
id = 90;
// 10m id = 70;
// 40m id = 90;

// Spool outer diameter (mm)
od = 180;
// 10m od = 140;
// 40m od = 180;

// Space between the two sides (mm)
width = 30;
// 10m width = 20;
// 40m width = 30;

// Thickness of the sides (mm)
wall_thickness = 3;
// LED hole diameter (mm)
led_hole_d = 6;
// The arc size of the opening in the sides (degrees)
opening_arc = 30;

// Blank area before the threading starts (mm)
thread_margin = 5;

/* [Hidden] */

thread_depth = 1;
thread_angle = 45;
thread_pitch = 10;
thread_slop = 0.25;

$fs=0.5;
$fa=0.5;

*side();
*preview_splode();
preview();
*cutaway();

module preview_ch(id=id, od=od, wall_thickness=wall_thickness, width=width) {
    zrot(180)
      color("orange")
        children(0);

    up(width + wall_thickness * 2)
      color("green")
      xrot(180)
        children(1);
}

module preview(id=id, od=od, width=width) {
    zrot(180)
      color("red")
        a_side(id=id, od=od, width=width);

    up(width + wall_thickness * 2)
      xrot(180)
        b_side(id=id, od=od, width=width);
}


module preview_splode() {
    zrot(180)
      color("red")
        a_side();

    up((width + wall_thickness * 2) * 2)
      xrot(180)
        b_side();
}

module cutaway() {
  intersection() {
    union() {
    zrot(180)
      color("red")
        a_side();

    up(width + wall_thickness * 2)
      xrot(180)
        b_side();
    }
    cube([200, 200, 200]);
  }
}

module cutaway_ch(id=id, od=od, width=width, wall_thickness=wall_thickness) {
  intersection() {
    union() {
    zrot(0)
      color("red")
        children(0);

    up(width + wall_thickness * 2)
      xrot(180)
        children(1);
    }
    cube([200, 200, 200]);
  }
}

smidge = 0.01;

// Optional arguments shared by a_side(), b_side() and side(). The defaults
// give the original straight hub and flat sides.
//   hub_od        = outer diameter of the hub where it meets the sides (default id + 10)
//   thread_od     = outer diameter of the thread (default id + 5)
//   thread_margin = height of the unthreaded collar on the A side; half of
//                   width puts the joint in the middle of the hub
//   hub_taper     = how much smaller the hub diameter is at the joint than at the sides
//   flange_taper  = extra side thickness at the hub, tapering to nothing at
//                   the rim, so the gap between the sides widens outwards.
//                   width is the gap at the rim.
//   opening_arc   = arc size of each side opening (degrees)
//   cord_keyholes = number of hub holes turned into keyholes for anchoring the
//                   start of the cord: pass the plug out through a side
//                   opening, then slide the cord down the slot to the hub
//   rim_clips     = number of notches in the rim for holding the end of the
//                   cord: a narrow entry that opens into a round pocket
//   cord_d        = cord diameter the keyholes and notches are sized for (mm)
//   cord_neck     = width of the narrow entry of the keyholes and notches
//                   (default 0.7 * cord_d). Smaller holds the cord better
//                   but makes it harder to press in.
function thread_od_or_default(id, thread_od) = is_undef(thread_od) ? id + 5 : thread_od;
function hub_od_or_default(id, thread_od, hub_od) =
  is_undef(hub_od) ? thread_od_or_default(id, thread_od) + 5 : hub_od;

module a_side(id=id, od=od, width=width, wall_thickness=wall_thickness, side_holes=true,
              hub_od=undef, thread_od=undef, thread_margin=thread_margin,
              hub_taper=0, flange_taper=0, opening_arc=opening_arc,
              cord_keyholes=0, rim_clips=0, cord_d=6, cord_neck=undef) {
  t_od = thread_od_or_default(id, thread_od);
  h_od = hub_od_or_default(id, thread_od, hub_od);

  difference() {
    union() {
      up(wall_thickness) {
        // start a smidge inside the collar so the two always fuse
        up(thread_margin - smidge)
          trapezoidal_threaded_rod(d=t_od, l=width - thread_margin + smidge, pitch=thread_pitch, thread_depth=thread_depth, thread_angle=thread_angle, bevel2=true, align=V_TOP);
        cylinder(d1=h_od, d2=h_od - hub_taper, h=thread_margin);
      }
      side(id=id, od=od, wall_thickness=wall_thickness, side_holes=side_holes, hub_od=h_od, flange_taper=flange_taper, opening_arc=opening_arc,
           cord_keyholes=cord_keyholes, rim_clips=rim_clips, cord_d=cord_d, cord_neck=cord_neck);
    }
    translate([0, 0, -smidge])
      cylinder(d=id, h=width + wall_thickness * 2);
    }
}

module b_side(id=id, od=od, width=width, wall_thickness=wall_thickness, side_holes=true,
              hub_od=undef, thread_od=undef, thread_margin=thread_margin,
              hub_taper=0, flange_taper=0, opening_arc=opening_arc,
              cord_keyholes=0, rim_clips=0, cord_d=6, cord_neck=undef) {
  t_od = thread_od_or_default(id, thread_od);
  h_od = hub_od_or_default(id, thread_od, hub_od);
  nut_h = width - thread_margin;

  difference() {
    union() {
      up(wall_thickness) {
          intersection() {
            trapezoidal_threaded_nut(od=h_od, id=t_od, h=nut_h, pitch=thread_pitch, slop=thread_slop, thread_depth=thread_depth, thread_angle=thread_angle, align=V_TOP);
            cylinder(d1=h_od, d2=h_od - hub_taper, h=nut_h);
          }
      }
      side(id=id, od=od, wall_thickness=wall_thickness, side_holes=side_holes, hub_od=h_od, flange_taper=flange_taper, opening_arc=opening_arc,
           cord_keyholes=cord_keyholes, rim_clips=rim_clips, cord_d=cord_d, cord_neck=cord_neck);
    }
    translate([0, 0, -smidge])
      cylinder(d=id, h=width + wall_thickness * 2);
    }
}

// A short threaded pair with small flanges, for checking the thread fit
// before printing the full-size sides. Both halves print side by side.
module thread_test(id=id, width=20, flange=3, hub_od=undef, thread_od=undef) {
  t_od = thread_od_or_default(id, thread_od);
  h_od = hub_od_or_default(id, thread_od, hub_od);
  test_od = h_od + flange * 2;

  a_side(id=id, od=test_od, width=width, side_holes=false, hub_od=h_od, thread_od=t_od);
  right(test_od + 5)
    b_side(id=id, od=test_od, width=width, side_holes=false, hub_od=h_od, thread_od=t_od);
}

// The solid side before any holes are cut: a disc, plus the taper if any.
module side_blank(od, wall_thickness, hub_od, flange_taper) {
  cylinder(d=od, h=wall_thickness);
  // thicker towards the hub, so the inner face slopes down to the rim
  if (flange_taper > 0)
    up(wall_thickness)
      rotate_extrude()
        polygon([[hub_od/2 - 1, -smidge], [hub_od/2 - 1, flange_taper], [hub_od/2, flange_taper], [od/2, 0], [od/2, -smidge]]);
}

// 2D notch in the rim for holding a cord: a funnel at the rim edge leads
// through a narrow neck into a round pocket. Drawn along -X to match the
// openings.
module rim_clip_2d(od, cord_d, neck) {
  mouth = cord_d + 2;
  pocket_d = cord_d + 2;
  funnel = 2.5;
  pocket_x = -od/2 + funnel + 1 + pocket_d/2;

  // round off the points where the neck meets the funnel and the pocket
  offset(r=-0.75) offset(r=0.75) {
    hull() {
      translate([-od/2 - 1, -mouth/2])
        square([smidge, mouth]);
      translate([-od/2 + funnel, -neck/2])
        square([smidge, neck]);
    }
    translate([-od/2 + funnel, -neck/2])
      square([pocket_x + od/2 - funnel, neck]);
    translate([pocket_x, 0])
      circle(d=pocket_d);
  }
}

module side(id=id, od=od, wall_thickness=wall_thickness, side_holes=true,
            hub_od=undef, flange_taper=0, opening_arc=opening_arc,
            cord_keyholes=0, rim_clips=0, cord_d=6, cord_neck=undef) {
  nut_od = hub_od_or_default(id, undef, hub_od);

  opening_top = od/2 - 4;
  opening_bottom = nut_od/2 + led_hole_d * 2;
  opening_h = opening_top - opening_bottom;
  opening_w_t = 2 * opening_top * abs(sin((opening_arc - 2)/2));
  opening_w_b = 2 * opening_bottom * abs(sin((opening_arc - 4)/2));
  // keep the rounding small enough that narrow openings survive it
  opening_rounding = min(10, opening_h / 4, opening_w_b / 2.5);
  hole_h = wall_thickness + flange_taper + smidge * 2;
  hole_r = (nut_od + led_hole_d * 2)/2;

  openings = round(360 / opening_arc);
  // spread the keyholes over the openings and the clips over the spokes
  keyhole_rots = [for (i = [0 : 1 : cord_keyholes - 1]) round(i * openings / cord_keyholes) * opening_arc];
  clip_rots = [for (i = [0 : 1 : rim_clips - 1]) (round(i * openings / rim_clips) + 0.5) * opening_arc];
  clip_wall = 4;
  neck = is_undef(cord_neck) ? cord_d * 0.7 : cord_neck;

  difference() {
    union() {
      difference() {
        side_blank(od, wall_thickness, nut_od, flange_taper);
        if (side_holes)
        down(smidge) {
          for (rot = [0: opening_arc : 360]) {
            zrot(rot)
              left(hole_r)
                cylinder(d=led_hole_d, h=hole_h);
            }

          if (opening_h > 5)
          for (rot = [0: opening_arc : 360]) {
            zrot(rot)
              left(nut_od/2 + led_hole_d * 2)
                linear_extrude(height=hole_h)
                  zrot(90)
                    round2d(opening_rounding) {
                      polygon([[-opening_w_b/2, 0], [-opening_w_t/2, opening_h], [opening_w_t/2, opening_h], [opening_w_b/2, 0]]);
                    }
            }
          }
      }
      // solid pads around the rim clips
      intersection() {
        side_blank(od, wall_thickness, nut_od, flange_taper);
        for (rot = clip_rots)
          zrot(rot)
            linear_extrude(height=hole_h)
              offset(r=clip_wall)
                rim_clip_2d(od, cord_d, neck);
      }
    }

    down(smidge) {
      // keyholes: a bigger hub hole with a slot up into the opening above it
      for (rot = keyhole_rots)
        zrot(rot)
          linear_extrude(height=hole_h) {
            left(hole_r)
              circle(d=cord_d + 2);
            translate([-opening_bottom - 2, -neck/2])
              square([opening_bottom + 2 - hole_r, neck]);
          }

      for (rot = clip_rots)
        zrot(rot)
          linear_extrude(height=hole_h)
            rim_clip_2d(od, cord_d, neck);
    }

    // bevel the inner edge for comfort
    down(wall_thickness/2)
      cylinder(d1=id + 5, d2=id, h=wall_thickness + smidge);
  }
}
