//
// Docking Station Holder for iDsonix 15-in-1 Thunderbolt 3 Multifunctional docking station
//
// First version: 2026-11-08(Sun) 15:33 JST / 2026-11-08(Sun) 06:33 UTC by @hohno_at_@monkKB
// Last update: 2026-11-16(Mon) 07:37 JST / 2026-11-15(Sun) 22:37 UTC

// Parameters

model_id = "iDsonix15in1-2-20261116A";

// Base plate
base_width   =  90.0; // ← 75.0;
base_depth   = 120.0;
base_height  =   5.0; // ← 3.0;

// Size of the target (iDsonix 15-in-1)
dock_width    =  52.0; // ← 53.0;
dock_depth    = 102.0;

// Holder
holder_thickness = 2.5;
holder_width  = dock_width + holder_thickness * 2; // ← 58.0;
holder_depth  = dock_depth + holder_thickness * 2; // ← 107.0;
holder_height = 25.0; // ← 20.0;
holder_opening_area = 25.0;

// Margins
base_holder_overlap = 1.0;
cut_margin    =   1.0;

// Mounting holes
screw_hole_diameter = 3.5;
screw_hole_offset   = 4.0;

// Engraving
text_size  = 5.0;
text_depth = 2.0;

$fn = 180;

// Model
difference() {
    union() {
        // Base plate
        cube([base_width, base_depth, base_height], center = true);

        // Dock holder
        translate([0, 0, (base_height + holder_height) / 2 - base_holder_overlap])
        cube([holder_width, holder_depth, holder_height + 2 * base_holder_overlap],
             center = true);
    }

    // Dock opening
    translate([0, 0, (base_height + holder_height) / 2 + cut_margin])
    cube([dock_width, dock_depth, holder_height + 2 * cut_margin],
         center = true);

    // Front and rear openings
    translate([0, 0, (base_height + holder_height) / 2 + cut_margin])
    cube([holder_opening_area, dock_depth + 10.0,
          holder_height + 2 * cut_margin], center = true);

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

    // Engraving on the top surface of the base plate
    translate([0, 0, base_height / 2 - text_depth])
    rotate([0, 0, 90])
    linear_extrude(height = text_depth + cut_margin)
    text(model_id, size = text_size,
         halign = "center", valign = "center");
}