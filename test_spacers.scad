// Test spacer for L-bracket topper
// Stack on top of the L-bracket topper to dial in thickness.
// Thickness is spacer_thickness in params.scad.

include <params.scad>

rounded_rect(bracket_length, bracket_width, spacer_thickness, corner_radius);
