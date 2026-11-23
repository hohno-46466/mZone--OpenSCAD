//
// PYNQ-Z2
//
// PYNQ_Z2-1-20250530A.scad
//
// https://makezine.jp/blog/2011/01/nice_drawings_of_the_arduino_uno_an.html
//
// Last update: 2025-05-30(Fri) 12:31 JST / 2025-05-30(Fri) 03:31 UTC
//

Px = 140.0; Py = 89.0; Pz = 3.0;   // パネルの 横・縦・厚さ （P は "Panel" の P）
Cd = 4.0;  Cz = 3.0;            // 円柱の直径、位置、厚さ （Cは "Cylinder" の C）
H1d = 3.2; H2d = 2.8;              // 穴1,穴2の直径 （H は "Hole" の H）

// 穴1の位置リスト
hole1_pos = [
    [ 5.0,    5.0],
    [ 5.0,   84.0 ],
    [ 133.0,  3.0 ],
    [ 133.0, 84.0 ]
];

// 穴2の位置リスト
hole2_pos = [
  [ Px/2 + 12.7, Py/2 + 12.7 ],
  [ Px/2 + 12.7, Py/2 - 12.7 ],
  [ Px/2 - 12.7, Py/2 + 12.7 ],
  [ Px/2 - 12.7, Py/2 - 12.7 ],
];

difference() {
    // (1) まず、4本の円柱を持つ直方体のパネルを作る
    union() {
        // パネルを用意
        cube([Px, Py, Pz]); // 第1章限で造形する場合
        // 円柱を4本立てる
        *for (pos = hole1_pos) {
            x = pos[0]; y = pos[1];
            translate([x, y, Pz]) cylinder(h = Cz, d = Cd, $fn = 36);
        }
    }
    // (2) 次に、それぞれの円柱に穴1を貫通させる
    for (pos = hole1_pos) {
        x = pos[0]; y = pos[1];
        translate([x, y, -1.0]) cylinder(h = Pz + Cz + 2.0, d = H1d, $fn = 36);
        // 確実に穴をあけるため、パネル厚+円柱厚より2mm長い円柱をパネル底面より1mm沈めて配置
    }
    // (3) 最後に、パネルに穴2を貫通させる
    for (pos = hole2_pos) {
        x = pos[0]; y = pos[1];
        translate([x, y, -1.0]) cylinder(h = Pz + 2.0, d = H2d, $fn = 36);
        // 確実に穴をあけるため、パネル厚+円柱厚より2mm長い円柱をパネル底面より1mm沈めて配置
    }
}
