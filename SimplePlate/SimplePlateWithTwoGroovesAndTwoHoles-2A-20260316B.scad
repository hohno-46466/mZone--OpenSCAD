//
// A simple plate with two grooves and Two holes
//
// SimplePlateWithTwoGroovesAndTwoHolse-2-20260316B.scad
//
// Prev update: 2026-03-16(Mon) 06:23 JST / 2026-03-15(Sun) 21:23 UTC
// Prev update: 2026-03-16(Mon) 07:48 JST / 2026-03-15(Sun) 22:48 UTC
// Last update: 2026-03-16(Mon) 09:19 JST / 2026-03-16(Mon) 00:19 UTC
//
// Plate: 70.0mm x 35.0mm x 6.0mm
// Two vertical grooves: width 2.0mm, depth 4.0mm, spacing 45.0mm

W = 70.0;   // 横
H = 35.0;   // 縦
T = 6.0;    // 厚さ
HD = 6.8;   // 5.2;   // 下穴径

W2 = 5.0;
H2 = H;
T2 = 20.0;
HD2 = 4.5;

W3 = 6.5; // 5.0;
H3 = H;
G3 = 6.0;
T3 = T2 - G3;

groove_w = 2.0;     // 溝の幅
groove_d = 4.0;     // 溝の深さ
groove_gap = 42.5;  // 溝中心間距離

// Option: The third groove
groove2_w = 3.0;     // 溝2の幅
groove2_d = 2.0;     // 溝2の深さ
groove2_gap = 6.0;   // 溝2と溝1の距離

$fn = 64;

difference() {
    // 板本体
    union() {
            cube([W, H, T], center = true);
            translate([(groove_gap/2 + groove_w/2 + W2/2), 0, T2/2+T/2]) cube([W2, H2, T2], center = true);
            translate([(groove_gap/2 - W3/2 + groove_w/2), 0, T3/2 + T/2 + G3]) cube([W3, H3, T3], center =true);
        }
    

    // 溝2本（縦方向 = Y方向に伸ばす）
    for (x = [-groove_gap/2, groove_gap/2]) {
        #translate([x, 0, T/2 - groove_d/2])
            cube([groove_w, H + 1, groove_d + 1.0], center = true);
    }
    #cylinder(h = T + 2.0, d = HD, center = true);
    #translate([groove_gap/2 + groove_w / 2 - W3 /2 + 2.5, 0, 15]) rotate([90, 0, 90]) cylinder(h = W2 + W3 + 2.0, d = HD2, center = true);
    
    // Option: The third groove
    #translate([groove_gap/2 - groove2_gap, 0, T/2 - groove2_d/2])
            cube([groove2_w, H + 1, groove2_d + 1.0], center = true);
    
}