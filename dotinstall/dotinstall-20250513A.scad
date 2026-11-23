//
// * 該当するブロックを実行しない（コメントアウトしたのと同じ）
// ! 該当するブロックだけを実行する
// # オブジェクトを赤くハイライトする
// % 薄いグレーで表示
//

// #03, #04 translate(), rotate(), scale(), resize(), mirror()
// https://dotinstall.com/lessons/basic_openscad/48803
// https://dotinstall.com/lessons/basic_openscad/48804

// scale([ 0.5, 1.2, 0.75]) {
//    cube(10);
// }

// resize([ 15, 20, 30]) {
//     cube(10);
// }

// resize([ 0, 25, 10], auto = true) {
//     cube(10);
// }

*mirror([1, 0, 1]) {
    cube([10, 20, 30]);
}


*translate([10, 0, 0]){
    cube(10);
    rotate([45, 0, 0]) cube(10);
    translate([15, 15, 0]) {
        cube(10);
        rotate([45, 0, 0]) cube(5);
    }
}

*translate([-30, 0, 0]) {rotate([45, 0, 0]) cube(10);}


// #05 * ! # %
// https://dotinstall.com/lessons/basic_openscad/48805

// #06 cube
// https://dotinstall.com/lessons/basic_openscad/48806
*cube(10);
cube([10, 20, 30], true);
*cube(size = [20, 20, 10], center = true);


// #07 sphere
// https://dotinstall.com/lessons/basic_openscad/48807
*sphere(r = 10, $fn = 5);
*scale([2, 2, 1]) {
    sphere(r = 10, $fn = 6);
}


// #08 cylinder
// https://dotinstall.com/lessons/basic_openscad/48808
*cylinder(h = 30, r = 20, $fn = 36);
*translate([20, 0, 0]){
    %cylinder(h = 30, r1 = 10, r2 = 5, $fn = 36);
    cylinder(h = 30, d1 = 10, d2 = 5, $fn = 36);
}
*%cylinder(h = 30, r1 = 10, r2 = 5, $fn = 36, center = true);


// #09 polyhedron
// https://dotinstall.com/lessons/basic_openscad/48809
*polyhedron(
    points = [
        [0, 0, 1],
        [0, 0, 0],
        [1, 0, 0],
        [0, 1, 0]
    ],
    faces = [
        [0, 2, 1],
        [0, 3, 2],
        [0, 1, 3],
        [1, 2, 3] 
    ]
); 


// #10 平面図形
// https://dotinstall.com/lessons/basic_openscad/48810
// 画面上は厚さ「１」の立体として描かれるが、実際の厚さはゼロであることに注意
*translate([0, 20, 0]) {
    // 四角形
    square([5, 10], center = true);
    // 円
    translate([10, 0, 0]) {
        circle(5);
    }
    // テキスト
    translate([20, 0, 0]) {
        text("dx");
    }
    // 多角形
    translate([40, 0, 0]) {
        polygon(points = [
            [0, 0],
            [10, 0],
            [10, 10]
        ]);
    }
}


// #11 linear_extrude
// https://dotinstall.com/lessons/basic_openscad/48811
*linear_extrude(height = 20) {
    square(5,10);
}

*linear_extrude(height = 20, scale = 2) {
    square(5,10);
}

*linear_extrude(height = 20, scale = 1, twist = 180) {
    square(5,10);
    translate([30, 0, 0]) {
        *circle(8);
        scale([0.6, 1.2, 1]) circle(5);
    }
}


// #12 rotate_extrude
// https://dotinstall.com/lessons/basic_openscad/48812
*rotate(30) {
rotate_extrude(angle = 300) {
    translate([10, 0, 0]) {
        square([5, 10]);
    }
}
}


// #13 オブジェクトの論理演算
// https://dotinstall.com/lessons/basic_openscad/48813
*translate([0, 10, 0]){
translate([30, 0, 0]) {
    cube([8,2,1], true);
    cube([2,8,1], true);
}

translate([20, 0, 0]) {
    %cube([8,2,1], true);
    %cube([2,8,1], true);
    intersection(){
        cube([8,2,1], true);
        cube([2,8,1], true);
    }
}

translate([10, 0, 0]) {
    %cube([8,2,1], true);
    %cube([2,8,1], true);
    difference(){
        cube([8,2,1], true);
        cube([2,8,1], true);
    }
}

translate([0, 0, 0]) {
    %cube([8,2,1], true);
    %cube([2,8,1], true);
    difference(){
        cube([2,8,1], true);
        cube([8,2,1], true);
    }
}
}


// #14 図形の合成
// https://dotinstall.com/lessons/basic_openscad/48814
*difference() {
    union() {
        cube([8,2,1], true);
        cube([2,8,1], true);
    }
    sphere(2, $fn = 36);
}


// #15 ループ処理
// https://dotinstall.com/lessons/basic_openscad/48815
*for (n = [-20:5:20]) {
    translate([n, n, 0]) {
        cube(1);
    }
}

*for (n = [-20, -8, -5, 5, 8, 20]) {
    translate([n, n, 0]) {
        cube(1);
    }
}


// #16 条件分岐
// https://dotinstall.com/lessons/basic_openscad/48816
*for (n = [-20:5:20]) {
    translate([n, n, 0]) {
        if (n % 10 == 0) {
            cube(2);
        } else {
            cube(1);
        }
    }
}

*for (n = [-20:5:20]) {
    translate([n, n, 0]) {
        cube((n % 10 == 0) ? 1 : 2);
    }
}


// #17 モジュール
// https://dotinstall.com/lessons/basic_openscad/48817
module cross(sizeX = 2, sizeY = 1, sizeZ = 1) {
    cube([sizeX, sizeY, sizeZ], true);
    rotate([0, 0, 90]) {
        cube([sizeX, sizeY, sizeZ], true);
    }
}

*cross(4,2,1);
*translate([10, 0, 0]) cross(8,1,1);


// #18 関数
// https://dotinstall.com/lessons/basic_openscad/48818
function f(x) = 0.05 * x * (x - 10);
//
*for (x = [-20:5:30]) {
    translate([x, f(x), 0]) {
        cross(4, 1, 0.5);
    }
}


// #19, #20
// https://dotinstall.com/lessons/basic_openscad/48819
// https://dotinstall.com/lessons/basic_openscad/48820
difference() {
    cylinder(h = 3, r = 10);
    translate([4, 2, 0]) { cylinder(h = 3, r = 2, $fn = 36);}
    translate([-4, 2, 0]) { cylinder(h = 3, r = 2, $fn = 36);}
    translate([0, 2, 0]) {
        difference() {
            cylinder(h = 3, r = 8);
            translate([-10, -5, 0]) {
                cube([20, 20, 3]);
            }
        }
    }
} 
