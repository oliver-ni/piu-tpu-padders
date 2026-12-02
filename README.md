# PIU TPU Padders

3D printable TPU spacers for Pump It Up LX dance pads. They replace the usual tape mod (masking tape + foam tape + Gorilla tape on the L brackets) with reusable parts that raise the panels flush with the frame and stop them rocking.

Status: thicknesses are starting values and still being tuned.

## How it works

Each panel rests on four metal L brackets, one over each sensor. The four plastic corner brackets hold the screws, which only stop the panel lifting out; they do not clamp it. A stock LX panel sits about 2.5mm below the frame, so nothing touches the screw heads and the panel rocks.

Two rules drive the dimensions:

- **L-bracket toppers set the height.** `panel_lift` is how far they raise the panel.
- **Corner toppers must sit lower than the L-bracket toppers** (`corner_clearance`, 1mm). If the corners are level with or above them, the panel rests on the corners and the sensors stop triggering.

Raising the panel does not by itself make the sensors sensitive. That is tuned per sensor, see [Tuning](#tuning).

## Parts

| File | What it is | Per panel |
|---|---|---|
| `l_bracket_topper.scad` | Cap for the metal L bracket and its stock foam. Top is `panel_lift` thick. Print upside down, flat top on the bed. | 4 |
| `corner_bracket_topper.scad` | Sits on the plastic corner bracket under the screw. Base is `panel_lift - corner_clearance` thick, with a lip that keeps the panel from sliding. Print right-side up. | 4 |
| `test_spacers.scad` | 0.4mm shim to stack on an L-bracket topper while tuning. | as needed |
| `test_spacers_corner.scad` | 0.4mm shim for a corner topper. | as needed |

All dimensions are in `params.scad`.

## Starting values

| | `panel_lift` | Corner base |
|---|---|---|
| Outer panels | 3.0mm | 2.0mm |
| Center panel | 2.0mm | 1.0mm |

More than a few millimetres of lift needs longer screws. Stock is M6x14; M6x18 is the usual choice for about 4mm.

## Building

Open a `.scad` file in [OpenSCAD](https://openscad.org/), or export from the command line:

```sh
make              # outer-panel set in out/
make LIFT=2.0     # center panel
make ladder       # L-bracket toppers at 2.6, 3.0 and 4.0mm to compare
```

## Printing

- **Material:** TPU 95A (HF is easier to print)
- **Infill:** 100% rectilinear
- **Layer height:** 0.2mm, including the first layer

## Tuning

Work on one outer panel, all four screws in, one change at a time:

1. **Height.** Fit L-bracket toppers only. Pick the lift where the panel is flush and no sensor is stuck on.
2. **Rocking.** Add the matching corner toppers. If sensitivity drops, the corners are too tall.
3. **Sensitivity.** Shim each weak sensor with strips of masking tape or cardstock under the sensor in its rubber holder, a layer at a time. A common target: a 10 lb weight resting over the sensor does not trigger it, a light tap on the weight does.
4. Repeat on the other outer panels, then the center panel with about 1mm less lift.

Recheck after a week or so of play.

## References

- [4199's PIU Pad Setup and Maintenance Guide](https://docs.google.com/document/d/1115Gp0QeN0R4hdZg17H6LyZ5zVGMHoCK7C26e9VMhcI): the tape mod these parts replace
- [Jaekim's silicone mod guide](https://docs.google.com/document/d/1dEg1W-wbQYKM1JLN4KW5PflF27qAbCQDj-3U_YO1SAk)
- [esi's 3D printed sensor channel mod](https://www.printables.com/model/1812688-pump-it-up-3d-printed-sensor-channel-mod)
