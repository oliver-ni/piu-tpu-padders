// Shared parameters for PIU LX Pad TPU spacers
// Include this file in other .scad files with:
//   include <params.scad>

// ============================================================
// L-BRACKET DIMENSIONS
// ============================================================

bracket_length = 69.7; // mm
bracket_width = 26.5; // mm
bracket_thickness = 3.6; // mm (metal + foam)

// ============================================================
// CORNER BRACKET DIMENSIONS
// ============================================================

arm_length_x = 56.2; // mm
arm_length_y = 56.2; // mm
arm_width = 25.4; // mm

// ============================================================
// PANEL
// ============================================================

panel_thickness = 10.2; // mm — acrylic panel

// ============================================================
// TUNING (not final: still being tested)
// ============================================================

// How far the L-bracket toppers raise the panel. A stock LX panel
// sits ~2.5mm below the frame.
panel_lift = 2.6; // mm

// Thickness of the corner topper base. It should end up below
// panel_lift so the panel rests on the sensors, not on the corners.
corner_thickness = 4; // mm

// ============================================================
// SCREW HOLE
// ============================================================

screw_hole_diameter = 8.5; // mm
screw_hole_x = 5; // mm — from inner corner of L
screw_hole_y = 5; // mm — from inner corner of L

// ============================================================
// SHARED
// ============================================================

corner_radius = 2; // mm

// ============================================================
// SENSOR SHIM
// ============================================================

// From community guides, not measured on a pad: strips about the width
// of a sensor and a little shorter than the sensor holder.
sensor_shim_length = 150; // mm
sensor_shim_width = 16; // mm
sensor_shim_thickness = 0.4; // mm — 0.2 per printed layer

spacer_thickness = 0.4; // mm — corner test spacer

// ============================================================
// WASHER
// ============================================================

washer_outer_diameter = 16; // mm
washer_inner_diameter = 11; // mm
washer_thickness = 0.2; // mm — one printed layer

// ============================================================
// SHARED MODULES
// ============================================================

module rounded_rect(l, w, h, r) {
    linear_extrude(height = h)
        offset(r = r)
            square([l - 2*r, w - 2*r], center = true);
}

module l_shape(lx, ly, w) {
    union() {
        square([lx, w]);
        square([w, ly]);
    }
}

module l_shape_rounded(lx, ly, w, r) {
    offset(r = r)
    offset(delta = -r)
        l_shape(lx, ly, w);
}
