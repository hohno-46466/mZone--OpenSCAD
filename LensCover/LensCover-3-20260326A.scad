//
// LensCover-3-20260326A.scad
//
// Last update: 2026-03-26(Thu) 06:11 JST / 2026-03-25(Wed) 21:11 UTC
// Last update: 2026-03-26(Thu) 12:22 JST / 2026-03-26(Thu) 03:22 UTC
//

// U-shaped body with small inward hooks
// Outer size: 116mm (W) x 17.5mm (D) x 35mm (H)
// Thickness: 3mm

T = 3.0;    // 厚さ
Win = 110.0;
W = Win + 2 * T;   // 幅
D = 17.5; // 25.0;   // 奥行き
H = 35.0;   // 高さ

gap = 13.5;

EPS = 1.0; // 安全マージン

// hook parameters
hook_in = 4.0;   // 爪の内向き長さ
hook_h  = 2.0;   // 爪の高さ（縦方向）
hook_z  = D;     // 爪の奥行き（ここでは全奥行き）

translate([0, H/2, D/2])
rotate([90, 0, 0])
union() {
    // ---- main U body ----
    difference() {
        // 外形
        cube([W, D, H], center = true);
        // 内側をくり抜く
        translate([0, 0, T/2 + EPS])
            cube([W - 2*T, D + EPS, H - T + EPS], center = true);
    }

    // ---- inward hooks at both tips ----
    // 左側の先端の爪（右向き）
    translate([ -W/2 + T + hook_in/2, 0, H/2 - hook_h/2 ])
    cube([hook_in, hook_z, hook_h], center = true);

    // 右側の先端の爪（左向き）
    translate([ W/2 - T - hook_in/2, 0, H/2 - hook_h/2 ])
    cube([hook_in, hook_z, hook_h], center = true);
    
    #translate([  Win/2-T/2,  0, (T-hook_h-gap)/2]) cube([T, D, H-T-hook_h-gap], center = true);
    #translate([-(Win/2-T/2), 0, (T-hook_h-gap)/2]) cube([T, D, H-T-hook_h-gap], center = true);
}