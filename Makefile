# Export STLs to out/. Override the lift per panel, e.g.:
#   make LIFT=2.0          (center panel)
#   make ladder            (L-bracket toppers at several lifts to compare)
LIFT ?= 3.0
CLEARANCE ?= 1.0
LADDER ?= 2.6 3.0 4.0
D = -D panel_lift=$(LIFT) -D corner_clearance=$(CLEARANCE)

all:
	mkdir -p out
	openscad -q $(D) -o out/l_bracket_topper_$(LIFT)mm.stl l_bracket_topper.scad
	openscad -q $(D) -o out/corner_bracket_topper_for_$(LIFT)mm.stl corner_bracket_topper.scad
	openscad -q -o out/test_spacer.stl test_spacers.scad
	openscad -q -o out/test_spacer_corner.stl test_spacers_corner.scad

ladder:
	for l in $(LADDER); do $(MAKE) all LIFT=$$l; done

clean:
	rm -rf out

.PHONY: all ladder clean
