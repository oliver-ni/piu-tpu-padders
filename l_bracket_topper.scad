// PIU LX Pad — L-Bracket Topper (TPU Tape Mod Replacement)
// Caps onto the L bracket with a pocket that grips the metal.
// The top surface sits between the bracket and the acrylic panel.
//
// Print in TPU, UPSIDE DOWN (flat top face on the bed).
// One per L bracket: 4 per panel, 20 per pad.

include <params.scad>

// ============================================================
// PARAMETERS
// ============================================================

// Cross-section of the cap on the bracket:
//
//    +--+--------------+--+
//    |  | top_thickness |  |  ← top (contacts acrylic panel)
//    +--+--------------+--+
//    |  |bracket pocket|  |
//    |  |(brkt_thick)  |  |
//    |  +--------------+  |
//    +--+              +--+
//    wall              wall

// Top thickness (above the bracket, contacts the acrylic panel).
// This is what raises the panel. Set panel_lift in params.scad.
top_thickness = panel_lift; // mm

// Wall thickness on each side of the pocket
wall_thickness = 1.5; // mm

// Clearance added to the pocket so it slides on.
// TPU is flexible so this can be small.
pocket_clearance = 0; // mm per side

// ============================================================
// DERIVED
// ============================================================

total_height = top_thickness + bracket_thickness;
wall_and_clearance = wall_thickness + pocket_clearance;
outer_length = bracket_length + 2 * wall_and_clearance;
outer_width = bracket_width + 2 * wall_and_clearance;
pocket_length = bracket_length + 2 * pocket_clearance;
pocket_width = bracket_width + 2 * pocket_clearance;

// ============================================================
// MODEL
// ============================================================

module l_bracket_topper() {
    difference() {
        // Outer shell
        rounded_rect(outer_length, outer_width, total_height, corner_radius);

        // Pocket: carved from the bottom for the metal bracket + foam
        translate([-pocket_length/2, -pocket_width/2, -0.01])
            cube([pocket_length, pocket_width, bracket_thickness + 0.01]);
    }
}

l_bracket_topper();
