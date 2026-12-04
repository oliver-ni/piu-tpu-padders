// PIU LX Pad — Sensor Shim
// Flat strip that sits in the bottom of the rubber sensor holder,
// under the sensor. Raising the sensor makes it trigger with less force.
// Stack or swap thicknesses per sensor; go thinner if a sensor stays lit.
//
// Print in TPU, flat. Trim with scissors if it is too long or wide.
// Size is set by sensor_shim_* in params.scad.

include <params.scad>

rounded_rect(sensor_shim_length, sensor_shim_width, sensor_shim_thickness, 1);
