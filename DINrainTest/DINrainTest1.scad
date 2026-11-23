//
// DINrailTest1.scad
//
/*
  BoardX variant:
    - Remove the separate 1st-stage plate.
    - Expand ONLY the base body in Y to 56mm.
    - Keep the clamp mechanism (slides/springs/hooks) at original size (w=30 region).
    - Remove holes (do not subtract holes()).
*/

/* =========================
   [base widths]
   ========================= */
// Mechanism width (original)
w_mech = 30;     // this is the "functional" region for slides/springs/hooks
// Expanded base width (target Y)
w_base = 56;     // this becomes the outer width of the base body only

// height of clamp base (Z thickness of mechanism base)
h = 4.5; //6;           // unchanged (original)
// min frame width
wm = 3;

/* [hooks] */
hl = 35;
hp = 2;
hh = 4.2;
hc = 0.9;
ht = 6;
htm = 4.2;
hsl = 15;
hox = -12;
hsc = 1;

/* [springs] */
sm = "both";     // keep as-is
sms = 2;
st = 2.4;

/* [hole dimensions] */
hss = 0;
hs  = 4.4;
hsz = 5.5;
hszh = 2.4;

/* [hole placement] */
hop = 0;
hd  = 75;
hw  = 2.2;
hdx = 15;
hdxc = [5, 12, 19, 26];

/* [quality] */
$fs = 0.2;
$fa = 2;
c = 0.3;
r = 2;
t = 0.2;

/* =========================
   calculations (mechanism)
   ========================= */
hdmax = hss==0 ? hs : hsz;

// total len (X)
l  = hd + hdmax + 2*hw;
// cut start (X)
cs = l/2 - hl/2 + hox;
// cut len (X usable length around hooks)
cl = l - cs - hdmax - 2*hw;

// max len of spring
sml = hl - hp;
// 50/50 spring len candidate
smf = (cl - hsl)/2;

// guide size
gw = h/4;

// IMPORTANT: cw/sw are computed from MECHANISM WIDTH (w_mech), not from expanded base width.
cw = hsc>1
     ? (w_mech - (max(1,hsc)+1)*wm - ((max(1,hsc)*2)-1)*gw)/max(1,hsc)
     :  w_mech - 2*wm - 2*gw;

sw = cw - 2*t;

/* =========================
   Modules (mostly original)
   ========================= */
//
// Creates an integral flexure spring for the slide mechanism.
// Generates a serpentine spring that provides elastic force along X direction.
// スライド機構用の一体成形フレクシャスプリングを生成する。
// X方向に弾性力を与える蛇腹形状のスプリングを作成する。
// Parameters:
//   l : effective spring length in X direction
//   w : total spring width in Y direction
//   h : spring height (Z thickness), same as base thickness
//   s : minimum spacing between spring elements
//   t : thickness (width) of each spring element
//   c : chamfer size applied to top and bottom edges
module spring(l,w,h,s,t,c=0.3){
    n= floor((l+s)/(t+s));
    as = (l-(n*t))/(n-1);
    ro = t+as/2;
    ri = as/2;
    assert(2*ro < w, "Error: impossible to create spring! make t smaller or w larger");

    echo("actial spring spacing: ",as);
    ls = w-2*ro;
    yofs = ls/2;
    p = [[ri+c,0],[ro-c,0],[ro,c],[ro,h-c],[ro-c,h],[ri+c,h],[ri,h-c],[ri,c]];
    for(x=[ro:2*ro+as:l+ro]){
        translate([x,yofs,0])rotate_extrude(angle=180){polygon(p);}
    }
    for(x=[-ro+t:2*ro+as:l+ro]){
        translate([x,-yofs,0])rotate_extrude(angle=-180){polygon(p);}
    }
    for(x=[0:t+as:l]){
        translate([x,0,0])hull(){
            for(x=[c,t-c], y=[-yofs,yofs]){
                translate([x,y,0])cylinder(c,r1=0,r2=c);
                translate([x,y,h-c])cylinder(c,r1=c,r2=0);
            }
        }
    }
    // connection to body
    linear_extrude(h){
        ymax = ls/2+ri+c;
        ymin = ls/2;
        difference(){
            polygon([[-c*1.5,-ymax],[c,-ymax],[t-c,ymin+c],[-c*1.5,ymin+c]]);
            translate([0,ymin+c])circle(c);
        }
        if (n % 2 == 0){
            difference(){
                polygon([[l-t/2,-ymax],[l+c,-ymax],[l+c,ymin+c],[l-t+c,ymin+c]]);
                translate([l,ymin+c])circle(c);
            }
        } else {
            difference(){
                polygon([[l-t+c,-ymin-c],[l+c,-ymin-c],[l+c,ymax],[l-t/2,ymax]]);
                translate([l,-ymin-c])circle(c);
            }
        }
    }
}

//
// Generates the negative volume (cutout) inside the base for the sliding mechanism.
// Forms the internal cavity, guide rails, and chamfers for smooth slide movement.
// ベース内部にスライド機構を収めるための負の形状（切り欠き）を生成する。
// スライド空間、ガイド、面取りを含む内部キャビティを形成する。
// Parameters:
//   l  : length of the cutout in X direction
//   w  : width of the cutout in Y direction (mechanism width)
//   h  : depth of the cutout in Z direction (base thickness)
//   r  : corner radius of the cutout
//   gw : guide rail size (height of slide guides)
//   el : extra length used to ensure clean boolean subtraction
//   c  : chamfer size on top and bottom edges
module bodyCut(l,w,h,r,gw,el=0.01, c=0.3){
    assert(gw < h/3, "guide to big");
    difference(){
        translate([0,-w/2])union(){
            translate([0,0,-el])linear_extrude(h+2*el)
                hull()for(x=[r,l-r], y=[r,w-r])translate([x,y])circle(r);

            translate([0,0,-el])
                hull()for(x=[r,l-r], y=[r,w-r])translate([x,y])cylinder(c+el,r1=r+c+el,r2=r);

            translate([0,0,h-c])
                hull()for(x=[r,l-r], y=[r,w-r])translate([x,y])cylinder(c+el,r2=r+c+el,r1=r);

            hull(){
                translate([r,0,h/2-1.5*gw])cube([l-2*r,el,3*gw]);
                for(x=[r+gw,l-r-gw])translate([x,0,h/2-gw/2])cylinder(gw,r=gw);
            }
            hull(){
                translate([r,w-el,h/2-1.5*gw])cube([l-2*r,el,3*gw]);
                for(x=[r+gw,l-r-gw])translate([x,w,h/2-gw/2])cylinder(gw,r=gw);
            }
        }
        translate([-1.5*c,-w,c])cube([1.5*c,2*w,h]);
    }
}

//
// Creates the movable slide block that fits into the bodyCut cavity.
// Includes guide features to constrain motion to the X direction.
// bodyCut で作られたキャビティ内を移動するスライド部品を生成する。
// ガイド構造を持ち、X方向のみに移動が制限される。
// Parameters:
//   l  : slide length in X direction
//   w  : slide width in Y direction
//   h  : slide height (Z thickness)
//   r  : corner radius of the slide
//   gw : guide rail size, must match bodyCut guides
//   el : extra length for robust boolean operations
//   c  : chamfer size on top and bottom edges
module slide(l,w,h,r,gw,el=0.0, c=0.3){
    assert(gw < h/3, "guide to big");
    translate([0,-w/2])union(){
        translate([0,0,-el])hull(){
            for(x=[r,l-r], y=[r,w-r])
                translate([x,y])rotate_extrude()
                    polygon([[0,-el],[r-c-el,-el],[r,c],[r,h-c],[r-c-el,h+el],[0,h+el]]);
        }
        hull(){
            translate([r,0,h/2-1.5*gw])cube([l-2*r,max(el,0.01),3*gw]);
            for(x=[r+gw,l-r-gw])translate([x,0,h/2-gw/2])cylinder(gw,r=gw);
        }
        hull(){
            translate([r,w-el,h/2-1.5*gw])cube([l-2*r,max(el,0.01),3*gw]);
            for(x=[r+gw,l-r-gw])translate([x,w,h/2-gw/2])cylinder(gw,r=gw);
        }
    }
}

//
// Creates a single hook used to latch onto the DIN rail.
// The hook geometry defines the clamping and engagement profile.
// DINレールに引っ掛けるための単一フック形状を生成する。
// フックの形状はクランプおよび保持特性を決定する。
// Parameters:
//   l  : total hook length in X direction
//   w  : hook width in Y direction
//   h  : hook height (Z direction)
//   lm : minimum straight length before the sloped clamping surface
//   hc : clamping height (vertical engagement depth with the DIN rail)
//   el : extra length for boolean stability
module hook (l,w,h,lm,hc, el=0.01){
    assert(l-lm <= h-hc);
    intersection(){
        translate([0,w/2])rotate([90,0,0])
            linear_extrude(w)
                polygon([[0,-el],[lm,-el],[lm,hc],[l,hc+l-lm],[l,h],[0,h]]);
        hull()for(y=[-w/2+l/2,w/2-l/2])
            translate([l/2,y,-el])cylinder(h+el,d=l);
    }
}

/*
  Expanded base body: uses w_base instead of w_mech
*/
//
// Creates the main base body with expanded Y dimension.
// This is the structural body that supports the clamp mechanism.
// Y方向に拡張されたメインのベース本体を生成する。
// クランプ機構全体を支持する構造部材となる。
// Parameters:
//   (none)
//   Uses global parameters:
//     l        : base length in X direction
//     w_base   : expanded base width in Y direction
//     h        : base thickness in Z direction
//     r, c     : corner radius and chamfer size
module baseBdy_expanded(){
    hull()for(x=[r,l-r], y=[-w_base/2+r, w_base/2-r])
        translate([x,y])rotate_extrude()
            polygon([[0,0],[r-c,0],[r,c],[r,h-c],[r-c,h],[0,h]]);
}

/*
  This module multiplies components if hsc>1.
  Here it must follow MECHANISM width, but since hsc=1 it just passes children().
*/
//
// Positions slide-related components.
// Allows replication of the mechanism in Y direction when multiple slides are used.
// スライド関連コンポーネントの配置を制御する。
// 複数スライド構成時に、Y方向へ機構を複製配置するための補助モジュール。
// Parameters:
//   (none)
//   Uses global parameter:
//     hsc : number of slide mechanisms to place
module alignSlides(){
    if (hsc>1){
        for(y=[-w_mech/2+wm+1*gw+cw/2:cw+wm+gw:w_mech/2])
            translate([0,y,0]) children();
    } else {
        children();
    }
}

/* =========================
   dblSpring without holes, with expanded base
   ========================= */
//
// Assembles the complete DIN-rail clamp with dual springs (push-pull configuration).
// Uses an expanded base in Y direction and omits all mounting holes.
// デュアルスプリング（押し・引き）構成のDINレール用クランプを組み立てる。
// Y方向に拡張されたベースを用い、取り付け穴を持たない構成となっている。
// Parameters:
//   (none)
//   Uses global parameters to define geometry:
//     l, w_mech, w_base : base and mechanism dimensions
//     h, r, c           : base thickness, corner radius, chamfer
//     hl, hp, hox       : hook spacing and offset
//     st, sms           : spring geometry
//     hsc               : number of slide mechanisms
module dblSpring_expandedBase_noholes(){
    sl = smf >= sml ? sml : (smf + hsl > hl-hp+htm ? smf : cl-sml-htm);
    sll = cl - 2*sl;

    union(){
        // Base (expanded in Y) minus the mechanism cavity (still original mech width)
        difference(){
            baseBdy_expanded();
            alignSlides() translate([cs,0,0])
                bodyCut(l=cl, w=cw, h=h, r=r+t, gw=gw, c=c);  // cavity stays as original mech size
        }

        // Slide, hooks, springs: all stay original
        alignSlides() translate([cs+sl,0,0])
            slide(l=sll, w=sw, h=h, r=r, gw=gw, c=c, el=0.0);

        alignSlides() translate([cs-htm,0,h])
            hook(l=ht, w=cw-2*r*2*t, h=hh, lm=htm, hc=hc);

        alignSlides() translate([cs+htm+hl-hp,0,h]) rotate([0,0,180])
            hook(l=ht, w=sw-2*c-t, h=hh, lm=htm, hc=hc, el=c*2);

        alignSlides() translate([cs,0,0])
            spring(l=sl, w=sw-2*r-2*t, h=h, s=sms, t=st, c=c);

        alignSlides() translate([cs+sl+sll,0,0])
            spring(l=sl, w=sw-2*r-2*t, h=h, s=sms, t=st, c=c);
    }
}

/* =========================
   Entry
   ========================= */
if (sm == "both") dblSpring_expandedBase_noholes();
// (pull/push は今回は省略。必要なら同様に expanded base にできます)
