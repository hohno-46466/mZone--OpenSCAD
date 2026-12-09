// Type 451A

// DigitalThermoHygroMeter-451A-20261209A.scad

// First version: 2025-11-27(Thu) 08:07 JST / 2025-11-26(Wed) 23:07 UTC
// Prev update:   2025-11-28(Fri) 00:49 JST / 2025-11-27(Thu) 15:49 UTC (4x1)
// Prev update:   2025-11-29(Sat) 21:40 JST / 2025-11-29(Sat) 12:40 UTC (4x2)
// Prev update:   2025-11-30(Sun) 11:31 JST / 2025-11-30(Sun) 02:31 UTC (4x3)
// Prev update:   2025-11-30(Sun) 14:57 JST / 2025-11-30(Sun) 05:57 UTC (4x4)
// Prev update:   2025-12-02(Tue) 19:42 JST / 2025-12-02(Tue) 10:42 UTC (431) // z1=60.0 (431)
// Prev update:   2025-12-02(Tue) 20:44 JST / 2025-12-02(Tue) 11:44 UTC (411) // z1=30.0 (411)
// Prev update:   2026-12-02(Wed) 09:42 JST / 2026-12-02(Wed) 00:42 UTC (421) // z1=40.0 (421)
// Prev update:   2026-12-05(Sat) 12:48 JST / 2026-12-05(Sat) 03:48 UTC (441) // z1=55.0 (441)
// Last update:   2026-12-09(Wed) 07:51 JST / 2026-12-08(Tue) 22:51 UTC (451) // z1=50.0 (451)
// Last update:   2026-12-09(Wed) 09:57 JST / 2026-12-09(Wed) 00:57 UTC (451A) // No side_block4 & cylinder4

$fn = 100;

x0 = 80.0; y0 = 60.0; z0 = 3.0; r0 = 21.0;
x1 = z0;   y1 = y0;
z1 = 50.0; //55.0; //40.0; //30.0; //60.0; //30.0; //20.0; //40.0;
x2 = 20.0; y2 = y0;   z2 = z0;
x3 = z0;   y3 = y0;   z3 = 15.0; //15.0; //15.0; //20.0;
x4 = z0;   y4 = y0;   z4 = 15.0;

tdepth = 2.0;   // 文字を掘る深さ（mm）
text = "451A-_";   //"411-_"; //"431-_"; //"4x3"; //"4x2"; //"4x1";
// 451A では、side_block4() と cylinder4() が無効

include <common.scad>

// rotate([0, 90, 0])   // Y軸方向に回転
// translate([-x0/2, 0, -z0/2])          // 回転軸を設定
union() {
    plate_with_hole();
    side_block1();
    side_block2();
    side_block3();
    *side_block4();
    #cylinder1();
    #cylinder2();
    #cylinder3();
    *cylinder4();
}