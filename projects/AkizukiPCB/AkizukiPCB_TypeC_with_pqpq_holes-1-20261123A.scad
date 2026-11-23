//
// AkizukiPCB_TypeC_with_pqpq_holes-1-20261123A.scad
//
// Akizuki Type-C PCB shaped plate with PQPQ holes

//

// First version: 2026-11-23(Mon) 00:26 JST / 2026-11-22(Sun) 15:26 UTC

// Parameters

model_id = "TypeC_PQPQ-1-20261123A";

// Base plate (Akizuki C-board)
base_width  = 48.0;
base_depth  = 72.0;
base_height =  2.5;

// Mounting holes (M3)
screw_hole_diameter = 3.2;
screw_hole_offset   = 3.0;

// Rectangular holes
hole_width     =  5.0; // ← 3.0;
hole_depth     =  6.0;
hole_spacing_x = 18.0;
hole_spacing_y = 30.0;
hole_offset_y  =  6.0;

// P/Q-shaped extensions
extension_width  = 3.0;
extension_length = 7.5;

// Engraving
text_size  = 3.5;
text_depth = 1.5;

// Margins
cut_margin = 1.0;

$fn = 180;

// Model
difference() {
    // Base plate
    cube([base_width, base_depth, base_height], center = true);

    // Mounting holes (M3)
    for (x = [-1, 1], y = [-1, 1]) {
        translate([
            x * (base_width / 2 - screw_hole_offset),
            y * (base_depth / 2 - screw_hole_offset),
            0
        ])
        cylinder(d = screw_hole_diameter,
                 h = base_height + 2 * cut_margin,
                 center = true);
    }

    // Rectangular holes (P/Q-shaped)
    for (x = [-1, 1], y = [-1, 1]) {
        translate([
            x * hole_spacing_x / 2,
            y * hole_spacing_y / 2 + hole_offset_y,
            0
        ])
        union() {
            // Main rectangular hole
            cube([hole_width, hole_depth,
                  base_height + 2 * cut_margin],
                 center = true);

            // Extension (P on left, Q on right)
            translate([
                x * (hole_width - extension_width) / 2,
                -(hole_depth + extension_length) / 2,
                0
            ])
            cube([extension_width, extension_length,
                  base_height + 2 * cut_margin],
                 center = true);
        }
    }

    // Engraving on the top surface of the base plate
    translate([0, 0, base_height / 2 - text_depth])
    rotate([0, 0, 90])
    linear_extrude(height = text_depth + cut_margin)
    text(model_id, size = text_size,
         halign = "center", valign = "center");
}