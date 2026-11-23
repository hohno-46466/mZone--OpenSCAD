// Rounded plate: 150mm x 120mm x 3mm, corner radius 10mm

W = 155;   // 横 (mm)
H = 130;   // 縦 (mm)
T = 2.5;     // 厚さ (mm)
R = 10;    // 角丸半径 (mm)

tdepth = 2.5;                       // 文字を掘る深さ（mm）
text   = "hohno.46466@gmail.com";

$fn = 64;  // 円弧の滑らかさ（必要なら増やす）

difference() {
linear_extrude(height = T)
rounded_rect(W, H, R);

translate([0, 0, 0.5])
  rotate([0, 0, 0])
    // 文字の高さを tdepth + 1.0 に指定しているので、 プレート表面より 1.0 だけ飛び出す
    linear_extrude(height = tdepth + 1.0)
     text(text, size = 8, halign = "center", valign = "center");
}

// ---- modules ----
module rounded_rect(w, h, r) {
  // r が大きすぎると形が破綻するので安全側に制限
  r2 = min(r, min(w, h)/2);

  // 角丸長方形（中心を原点に置く）
  hull() {
    for (x = [-w/2 + r2, w/2 - r2])
      for (y = [-h/2 + r2, h/2 - r2])
        translate([x, y]) circle(r = r2);
  }
}
