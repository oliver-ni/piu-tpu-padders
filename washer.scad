// PIU LX Pad — Washer
// Thin flat ring. Print in TPU, flat.
// Size is set by washer_* in params.scad.

include <params.scad>

difference() {
    cylinder(h = washer_thickness, d = washer_outer_diameter, $fn = 128);
    translate([0, 0, -0.5])
        cylinder(h = washer_thickness + 1, d = washer_inner_diameter, $fn = 128);
}
