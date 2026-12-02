# Export STLs to out/. Override the sizes on the command line, e.g.:
#   make LIFT=3.0 CORNER=2.0
#   make ladder            (L-bracket toppers at each test lift)
LIFT ?= 2.6
CORNER ?= 4
LADDER ?= 2.6 3.0 4.0

all:
	mkdir -p out
	openscad -q -D panel_lift=$(LIFT) -o out/l_bracket_topper_$(LIFT)mm.stl l_bracket_topper.scad
	openscad -q -D corner_thickness=$(CORNER) -o out/corner_bracket_topper_$(CORNER)mm.stl corner_bracket_topper.scad
	openscad -q -o out/test_spacer.stl test_spacers.scad
	openscad -q -o out/test_spacer_corner.stl test_spacers_corner.scad

ladder:
	mkdir -p out
	for l in $(LADDER); do openscad -q -D panel_lift=$$l -o out/l_bracket_topper_$${l}mm.stl l_bracket_topper.scad; done

clean:
	rm -rf out

.PHONY: all ladder clean
