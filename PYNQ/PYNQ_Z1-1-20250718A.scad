//
// PYNQ-Z1
//
// PYNQ_Z1-1-20250718A.scad
//
// First version: 2025-07-18(Fri) 15:00 JST / 2025-07-18(Fri) 06:00 UTC
//

Px = 220.0; Py = 150.0; Pz = 3.0;   // パネルの 横・縦・厚さ （P は "Panel" の P）
R = 15.0;                           // 角丸の半径　
Cd = 8.0;  Cz = 15.0;               // 円柱の直径、厚さ （Cは "Cylinder" の C）
H1d = 3.2; H2d = 2.8; H3d = H1d;    // 穴1,穴2,穴3 の直径 （H は "Hole" の H）
offsetX = 5.0; offsetY = 5.0;
Z1x = 122.0; Z1y = 87.0; Z1h = 4.0; xx = (Cd - H1d);

// 穴1の位置リスト
hole1_pos = [
    [ (offsetX + 5.0) + Cd,  (offsetY + 5.0) + Z1y/2,       Z1h ],
    [ (offsetX + 5.0) + Z1x, (offsetY + 5.0) + Z1y/2 + 9.0, Z1h ],
    [ (offsetX + 5.0),       (offsetY + 5.0),             Cz ],
    [ (offsetX + 5.0),       (offsetY + 5.0) + Z1y,       Cz ],
    [ (offsetX + 5.0) + Z1x + xx, (offsetY + 5.0),        Cz ],
    [ (offsetX + 5.0) + Z1x + xx, (offsetY + 5.0) + Z1y,  Cz ]
];

// 穴2の位置リスト
hole2_pos = [
  [ Px/2 + 12.7, Py/2 + 12.7 ],
  [ Px/2 + 12.7, Py/2 - 12.7 ],
  [ Px/2 - 12.7, Py/2 + 12.7 ],
  [ Px/2 - 12.7, Py/2 - 12.7 ]
];
  
// 穴3の位置リスト
hole3_pos = [
    [ Px - (offsetX + 5.0),   offsetY +  5.0],
    [ Px - (offsetX + 5.0),   Py - (offsetY +  5.0)],
    [ offsetX + 5.0,          Py - (offsetY +  5.0)]
];
  
difference() {
    // (1) まず、4本の円柱を持つ直方体のパネルを作る
    union() {
        // パネルを用意
        linear_extrude(height = Pz) // 厚みを3D方向に押し出して立体にする
            offset(r = R)           // 縮めた形を丸めながらRだけ戻す＝角丸になる
                offset(delta = -R)  // 四角形を内側にRだけ縮める
                    square([Px, Py], center = false);   // 元になる四角形
        // 円柱を4本立てる
        for (pos = hole1_pos) {
            x = pos[0]; y = pos[1]; z = pos[2];
            translate([x, y, Pz]) cylinder(h = z, d = Cd, $fn = 36);
        }
        *translate([(offsetX + 5.0), (offsetY + 5.0), 5.0 + Pz]) cube([Z1x + xx, Z1y, 4.0]);
    }
    // (2) 次に、それぞれの円柱に穴1を貫通させる
    for (pos = hole1_pos) {
        x = pos[0]; y = pos[1];
        translate([x, y, -1.0]) cylinder(h = Pz + Cz + 2.0, d = H1d, $fn = 36);
        // 確実に穴をあけるため、パネル厚+円柱厚より2mm長い円柱をパネル底面より1mm沈めて配置
    }
    // (3) パネルに穴2を貫通させる
    for (pos = hole2_pos) {
        x = pos[0]; y = pos[1];
        translate([x, y, -1.0]) cylinder(h = Pz + 2.0, d = H2d, $fn = 36);
        // 確実に穴をあけるため、パネル厚+円柱厚より2mm長い円柱をパネル底面より1mm沈めて配置
    }
    // (4) パネルに穴3を貫通させる
    for (pos = hole3_pos) {
        x = pos[0]; y = pos[1];
        translate([x, y, -1.0]) cylinder(h = Pz + 2.0, d = H3d, $fn = 36);
        // 確実に穴をあけるため、パネル厚+円柱厚より2mm長い円柱をパネル底面より1mm沈めて配置
    }
    
    *translate([offsetX + 5.0 + (Cd - H1d)/2, offsetY + 5.0, 5.0]) cube([Z1x, Z1y, 5.0]);
    *translate([offsetX + 5.0 + (Cd - H1d)/2, offsetY + 5.0, 5.0 + Pz]) cube([Z1x, Z1y, 5.0]);
    translate([(offsetX + 5.0), (offsetY + 5.0), Z1h + Pz]) cube([Z1x + xx, Z1y, 4.0]);
}
