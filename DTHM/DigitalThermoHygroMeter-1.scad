// Type 1

// DigitalThermoHygroMeter-4.scad

// メモ：参考のために残すが、この形状であれば、Type 2 を参考にした方がよい

$fn = 100;

x1=60.0; y1=60.0; z1=3.0;
r2=21.0; z2=3.0;
x3=3.0;  y3=60.0; z3=20.0;

tdepth = 2.0;    // 文字を掘る深さ（mm）
text = "1x1";

// 穴あき板
module plate_with_hole() {
    translate([0, 0, z1/2])
    difference() {
        cube([x1, y1, z1], center=true);
        cylinder(r=r2, h=z2 + 1, center=true);
    }
}


//module side_block1() {
//    translate([x1/2, 0, z3/2])      // x方向に x1/2 だけ平行移動
//        cube([x3, y3, z3], center=true);
//}

// side_block1：Xの大きい側の側面（Y-Z 面）に「01」を彫る

module side_block1() {
    difference() {
        // 元のブロック
        translate([x1/2 + x3/2, 0, z3/2])
            cube([x3, y3, z3], center=true);

        // 文字でくり抜くボリューム
        #translate([x1/2 + x3 - tdepth, 0, z3/2])  // 側面の少し内側
            // ★ここで 90度回転を追加（X軸まわり）
            rotate([-90, 0, 0])         // Y-Z 平面内で 90度回転
                rotate([0, 90, 0])      // XY -> YZ 面へ
                    linear_extrude(height = tdepth + 0.5)
                        text(text, size   = 10, halign = "center", valign = "center");                            
    }
}


module side_block2() {
    translate([-x1/2 - x3/2, 0, z3/2])      // x方向に -x1/2 だけ平行移動
        cube([x3, y3, z3], center=true);
}

union() {
    plate_with_hole();
    side_block1();
    #side_block2();
}