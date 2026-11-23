
// TapeLEDHolderForC920-1-20260320A.scad

// Prev update: 2026-03-19(Thu) 22:18 JST / 2026-03-19(Thu) 13:18 UTC
// Prev update: 2026-03-19(Thu) 23:58 JST / 2026-03-19(Thu) 14:58 UTC
// Prev update: 2026-03-20(Fri) 18:08 JST / 2026-03-20(Fri) 09:08 UTC
// Last update: 2026-03-21(Sat) 06:13 JST / 2026-03-20(Fri) 21:13 UTC

T = 5.0;

// 枠1 （中央下部の「コ」の字のフレーム）
F1W = 110.0; F1x = 0.0; // X軸方向のサイズと位置
F1D = 45.0;  F1y = 0.0; // Y軸方向のサイズと位置
F1H = 12.5;  F1z = 0.0; // Z軸方向のサイズと位置

// 枠2 （テープLED貼りつけ用フレームその１（上側））
F2W = F1W;  F2x = 0.0;                      // X軸方向のサイズと位置               
F2D = F1H;  F2y = (F2D + F1D)/2;            // Y軸方向のサイズと位置
F2H = 25.0; F2z = 0.0 + (F2H-F1H)/2 + T;    // Z軸方向のサイズと位置

// 枠3 （テープLED貼りつけ用フレームその２（下側））
F3W = F2W;  F3x = F2x;  // X軸方向のサイズと位置
F3D = F2D;  F3y = -F2y; // Y軸方向のサイズと位置
F3H = F2H;  F3z = F2z;  // Z軸方向のサイズと位置

// TRY1(); // show differance
TRY2();    // show in parallel

module TRY1() {
    difference() {
        module1();
        module2();
    }
}
 
module TRY2() {
    union(){
        translate([0, 100, 0]) 
        module1();
        module2();
    }
}

module module1() {
    //translate([0, 0, F2H/2-T])
    translate([0, 0, F1H/2])
    union() {
        // 枠1 （中央下部の「コ」の字のフレーム）
        difference() {
            cube([F1W, F1D, F1H], center = true);
            translate([F1x, F1y+T, F1z]) cube([F1W-T*2, F1D, F1H+4.0], center = true);
        }

        // 枠2 （テープLED貼りつけ用フレームその１（上側））
        difference() {
            translate([F2x, F2y, F2z-T]) cube([F2W, F2D, F2H], center = true);    
            translate([F2x, F2y, F2z-T*2]) cube([F2W-T*2, F2D+4.0, F2H], center = true);
        }
        
        // 枠3 （テープLED貼りつけ用フレームその２（下側））
        difference() {
            #translate([F3x, F3y, F3z-T]) cube([F3W, F3D, F3H], center = true);    
            translate([F3x, F3y, F3z-T*2]) cube([F3W-T*2, F3D+4.0, F3H], center = true);
        }
    }
}

module module2() {
    eps2 = 2.0;
    eps1 = 2.0;
    translate([0, 0, F2H/2])
    union() {
        difference() {
            // (1) 枠1~3を包括する直方体
            translate([0, 0, 0]) cube([F1W, F2D+F1D+F3D, F2H/*F2H==F3H は大前提*/], center = true);
            // (2) 新たな直方体で　（１）で作った直方体の下(-T)に大きな穴をあける（Y軸方向）
            translate([0, 0, -T/2-eps2/2]) cube([F1W-T*2, F2D+F1D+F3D+eps2, F2H-T+eps2], center = true);
            // (3) 新たな直方体で (1)で作った直方体の上部を削る（Z軸方向）
            translate([0, 0, F1H/2/*note1*/+eps2/2]) cube([F1W+eps2, F1D, F3H-F1H+eps2], center = true);
            // F3H/2(包括直方体の上面) - (F3H-F1H)/2（くり抜く直方体の高さの半分） = F1H/2（この高さに直方体を置いて削る）
        }
        // cube の移動量に注意（Y：枠2と枠3が接する位置（-F1D/2）から T2/2 だけ内側. Z：式のとおり）
        #translate([0, -F1D/2+T/2, -(F2H-F1H)/2]) cube([F1W-eps1, T, F1H], center = true);
    }
}
