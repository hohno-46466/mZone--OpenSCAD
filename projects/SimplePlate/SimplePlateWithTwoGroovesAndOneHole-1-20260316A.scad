//
// A simple plate with two grooves and one hole
//
// SimplePlateWithTwoGroovesAndOneHole-1-20260316A.scad
//
// Prev update: 2026-03-16(Mon) 06:23 JST / 2026-03-15(Sun) 21:23 UTC
// Last update: 2026-03-16(Mon) 07:48 JST / 2026-03-15(Sun) 22:48 UTC
//
// Plate: 70.0mm x 35.0mm x 6.0mm
// Two vertical grooves: width 2.0mm, depth 4.0mm, spacing 45.0mm

W = 70.0;   // 横
H = 35.0;   // 縦
T = 6.0;    // 厚さ
HD = 7.0;   // 5.2;   // 下穴径

groove_w = 2.0;     // 溝の幅
groove_d = 4.0;     // 溝の深さ
groove_gap = 42.5;  // 溝中心間距離


groove2_w = 3.0;     // 溝2の幅
groove2_d = 2.0;     // 溝2の深さ
groove2_gap = 6.0;   // 溝2と溝1の距離

$fn = 64;

difference() {
    // 板本体
    cube([W, H, T], center = true);

    // 溝2本（縦方向 = Y方向に伸ばす）
    for (x = [-groove_gap/2, groove_gap/2]) {
        #translate([x, 0, T/2 - groove_d/2])
            cube([groove_w, H + 1, groove_d + 1.0], center = true);
    }
    #cylinder(h = T + 2.0, d = HD, center = true);
    // translate([0, 0, -T/2-1.0]) cylinder(h = 4.0, r = 10.0);
    
    // Option: The third groove
    #translate([groove_gap/2 - groove2_gap, 0, T/2 - groove2_d/2])
            cube([groove2_w, H + 1, groove2_d + 1.0], center = true);
}