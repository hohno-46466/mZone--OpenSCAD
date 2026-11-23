// Docking Station Holder for iDsonix 15-in-1 Thunderbolt 3 Multifunctional docking station
//
// First version: 2026-11-08(Sun) 15:33 JST / 2026-11-08(Sun) 06:33 UTC by @hohno_at_@monkKB
//

// Parameters
base_width   =  75.0;
base_depth   = 120.0;
base_height  =   3.0;

holder_width  =  58.0;
holder_depth  = 107.0;
holder_height =  20.0;

base_holder_overlap = 1.0;

dock_width    =  53.0;
dock_depth    = 102.0;

cut_margin    =   1.0;

openingArea_width = 25.0;

// Model
difference() {
    union() {
        // Base plate
     cube([base_width, base_depth, base_height], center = true);

        // Dock holder
        translate([0, 0, (base_height + holder_height) / 2 - base_holder_overlap])
        cube([holder_width, holder_depth, holder_height + 2 * base_holder_overlap ], center = true);
    }

    // Dock opening
    translate([0, 0, (base_height + holder_height) / 2 + 1*cut_margin ])
    cube([dock_width, dock_depth, holder_height + 2 * cut_margin], center = true);
    
    translate([0, 0, (base_height + holder_height) / 2 + 1*cut_margin])
    cube([openingArea_width, dock_depth + 10.0, holder_height + 2 * cut_margin], center = true);
}
