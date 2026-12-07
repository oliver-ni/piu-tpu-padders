// PIU LX Pad — Corner Bracket Topper (TPU Tape Mod Replacement)
// Sits on top of the L-shaped plastic corner bracket, held in place
// by the screw. A raised lip on the outer edges prevents the
// acrylic panel from sliding around.
//
// Print in TPU, right-side up (lip grows upward from the flat base).
// One per corner bracket: 4 per panel, 20 per pad.

include <params.scad>

// ============================================================
// PARAMETERS
// ============================================================

// The corner bracket is L-shaped:
//
//       arm_width
//      |<----->|
//      +-------+
//      |       |  ^  arm_length_y
//      |       |  v
//      |   +---+------+
//      |   | O        |  <- screw hole near the corner
//      +---+----------+
//          |<-------->|
//           arm_length_x
//
// Cross-section (viewing from arm end):
//
//    +-+                      lip
//    | |  lip_height           |
//    | +----------------------+
//    |    thickness            |
//    +------------------------+
//    |gap|    arm_width        |

// Thickness of the spacer (sits between bracket and panel).
// Set corner_thickness in params.scad.
thickness = corner_thickness; // mm

// --- Panel Lip ---
// Raised edge along the outer side of both arms to prevent
// the acrylic panel from sliding around.
lip_height = 6; // mm — must stay below panel_thickness
lip_thickness = 1; // mm
panel_gap = 3.5; // mm — gap between bracket outer edge and panel edge
lip_inset = 2; // mm — lip stops this far short of each arm tip

// ============================================================
// DERIVED
// ============================================================

total_height = thickness + lip_height;

// Outer dimensions including the panel gap extension
outer_arm_length_x = arm_length_x + panel_gap;
outer_arm_length_y = arm_length_y + panel_gap;
outer_arm_width = arm_width + panel_gap;

// ============================================================
// MODEL
// ============================================================

assert(thickness > 0, "corner topper thickness must be positive");
assert(lip_height < panel_thickness, "lip would stand above the panel");

module corner_bracket_topper() {
    // The base and lip are shifted by panel_gap so the outer edge
    // (where the lip is) extends to meet the panel edge.
    difference() {
        // Full-height L (extended to panel edge); the inside is carved
        // out below, leaving the base and the outer lip.
        linear_extrude(height = total_height)
            l_shape_rounded(outer_arm_length_x, outer_arm_length_y,
                            outer_arm_width, corner_radius);

        // Carve away inner area above thickness, leaving outer lip
        translate([lip_thickness, lip_thickness, thickness])
            linear_extrude(height = lip_height + 0.01)
                l_shape(outer_arm_length_x, outer_arm_length_y,
                        outer_arm_width);

        // Trim lip at arm tips so walls are shorter than base.
        // The cut starts 0.01 before lip_inset: when lip_inset equals
        // corner_radius, cutting exactly where the tip's arc begins leaves
        // near-duplicate vertices that slicers have to repair.
        translate([outer_arm_length_x - lip_inset - 0.01, -0.01, thickness])
            cube([lip_inset + 0.02, outer_arm_width + 0.02, lip_height + 0.01]);
        translate([-0.01, outer_arm_length_y - lip_inset - 0.01, thickness])
            cube([outer_arm_width + 0.02, lip_inset + 0.02, lip_height + 0.01]);

        // Screw hole (all the way through)
        // screw_hole_x/y measured from the inner (concave) corner of the L
        translate([panel_gap + arm_width - screw_hole_x,
                   panel_gap + arm_width - screw_hole_y, -0.5])
            cylinder(h = total_height + 1, d = screw_hole_diameter, $fn = 32);
    }
}

corner_bracket_topper();
