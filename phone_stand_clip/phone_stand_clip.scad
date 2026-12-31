/* ==========================================================================
   Modular Phone stand clip | Slim Dome
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   Dimensions in mm. 
   Print separately. Assemble the prop into the frame first. Spread the frame gently at the inner sockets. Then pinch the open ends of the frame and insert the outward domes into the base with the frame upright.
   ========================================================================== */
   
/* [View] */
View = "Assembly"; // [Assembly,Portrait,Landscape,Print plate,Base,Frame,Prop,Crossbar test,Fit test,Exploded,Tape template]
Position = 2; // [0:Folded,1:First,2:Second,3:Third,4:Fourth]
// Preview only. Use F5 in Portrait and Landscape for the case and desk.
Show_reference = true;

/* [Phone and placement] */
Phone_length = 160; // [135:1:185]
Phone_width = 76; // [64:1:92]
Phone_thickness = 11; // [7:0.5:18]
// Total adhesive thickness under fixed parts. Do not stack strips.
Tape = 0.20; // [0.15:0.05:0.20]
// From bottom edge of case to the hinge centreline.
From_bottom = 71; // [70:0.5:76]
// From the long edge used in landscape to the middle of the hinge.
From_side = 38; // [33:0.5:45]

/* [V spring] */
// Free offset per side at each contact. Print the free parts flat.
// Assembly views show nominal seated geometry, not an FEA solution.
Arm_V = 1.25; // [1.00:0.05:1.50]
Fork_V = 1.00; // [1.00:0.05:1.50]

/* [Main arm] */
// Extra projection in mm on EACH main arm pin. 0 keeps the original fit.
// Try 0.05 first. Only the frame needs to be reprinted.
Arm_pin_extra = 0.00; // [0.00:0.01:0.10]

/* [Fork crossbar] */
// Orange bar width in mm, excluding the two domes. Wider holds more firmly.
// 16.60 restores the original width. Change in steps of 0.05 to 0.10 mm.
Crossbar_width = 16.80; // [16.60:0.05:17.00]
// Extra length of EACH orange pivot only. Start at zero and tune width first.
Crossbar_pin_extra = 0.00; // [0.00:0.01:0.05]

/* [Print fit] */
// Seat clearance. Smaller is tighter. Increasing this loosens both hinges.
Dome_gap = 0.06; // [0.04:0.02:0.14]
// How far each dome enters the cup beyond the 0.20 mm side clearance.
Dome_engagement = 0.65; // [0.50:0.05:0.70]
// Stud projection into the two side walls.
Engagement = 1.00; // [0.65:0.05:1.00]
// Locking hole clearance. Smaller is tighter.
Socket_gap = 0.10; // [0.08:0.02:0.20]
// Latch depth for the folded position.
Park_snap = 0.60; // [0.35:0.05:0.65]
// Lateral deflection at each frame spring when releasing the folded frame.
Frame_snap = 0.45; // [0.30:0.05:0.45]

/* [Colors] */
Base_color = "#253949"; // color
Frame_color = "#339C99"; // color
Prop_color = "#F3A54C"; // color


/* [Resolution] */
Facets = 48; // [32,48,64,96]

/* [Hidden] */
$fn=Facets;
eps=0.02;
thick=2.6;
pivot=1.3;
r=1.2;
run=64;
joint=24;
lift=0.1;
link=30;
seat=1.40;
half=14;
inside=8.5;
prop_half=4.4;
cheek=4.7;
outer=8.2;
ear=18;
stud_end=cheek+Engagement;
nose=joint+link;
park_y=stud_end-Park_snap;
angles=[0,35,44,55,69];
a=angles[Position];
function slope(t)=asin((joint*sin(t)+lift*cos(t)+pivot-seat)/link);
function station(t)=joint*cos(t)-lift*sin(t)+link*cos(slope(t));
function h(t)=From_bottom-run*cos(t);
function reach(t)=Tape+pivot+run*sin(t);
function portrait(t)=atan2(reach(t),h(t))+asin(r/sqrt(pow(h(t),2)+pow(reach(t),2)));
function landscape(t)=atan2(reach(t)+r,From_side-half);
assert(Tape>=0.15 && Tape<=0.20 && thick+Tape<=3,"Use one layer of 0.15 to 0.20 mm tape.");
cap_r=0.90;
side_gap=0.20;
// Keep the sockets fixed on the printed frame when changing the fork.
bar_end=inside-side_gap;
bar_growth=Crossbar_width/2-bar_end+Crossbar_pin_extra;
assert(Crossbar_width>=16.60 && Crossbar_width<=17.00 && Crossbar_pin_extra>=0 && Crossbar_pin_extra<=0.05,"Check fork crossbar settings.");
echo("Bar body, over domes, added reach per side (mm)", Crossbar_width, Crossbar_width+2*(side_gap+Dome_engagement+Crossbar_pin_extra),bar_growth);
assert(Arm_pin_extra>=0 && Arm_pin_extra<=0.10,"Check Arm_pin_extra.");
arm_pin_length=side_gap+Dome_engagement+Arm_pin_extra;
echo("Main arm projection per pin, free span across tips (mm)",arm_pin_length,2*(half+Arm_V+arm_pin_length));
cap_offset=cap_r-Dome_engagement-side_gap;
cup_r=cap_r+Dome_gap;
mouth=sqrt(cup_r*cup_r-pow(cap_offset+side_gap,2));
assert(Dome_gap>=0.04 && Dome_gap<=0.14 && Dome_engagement>=0.50 && Dome_engagement<=0.70,"Check dome fit.");
assert(pivot-mouth>0.27,"Socket rim too thin.");
echo("Dome diameter at root, entry into cup, min rim at mouth",2*sqrt(cap_r*cap_r-cap_offset*cap_offset),Dome_engagement,pivot-mouth);
assert(From_side>=ear && Phone_width-From_side>=ear && From_bottom>=run+r,"Placement outside case.");
assert(park_y>=prop_half+0.2 && Socket_gap<=0.26,"Check latch settings.");
echo("Folded nominal thickness with adhesive",thick+Tape,"mm");
if(Position>0) echo("Screen above horizontal, portrait / landscape",portrait(a),landscape(a));

// X towards charging port, Y across the case, Z out from the back.
module slab(x0,x1,y0,y1,z0,z1) {
    translate([x0,y0,z0]) cube([x1-x0,y1-y0,z1-z0]);
}
module both() { children(); mirror([0,1,0]) children(); }
module axle(x,z,y0,y1,rad) {
    translate([x,y0,z]) rotate([-90,0,0]) cylinder(r=rad,h=y1-y0);
}
// Each dome merges directly into the solid side of the part.
// The sphere centre is just inside the face. The root has no thin neck.
module dome(x,face,z){
    translate([x,face-cap_offset,z]) sphere(r=cap_r,$fn=min(Facets,48));
}
module cup(x,face,z){
    translate([x,face-cap_offset,z]) sphere(r=cup_r,$fn=min(Facets,48));
}
module rounded(x0,x1,y0,y1,rad,height) {
    linear_extrude(height=height) hull()
        for(x=[x0+rad,x1-rad],y=[y0+rad,y1-rad]) translate([x,y]) circle(r=rad);
}
// The small asymmetric keys are flat at the bed. The corresponding
// apertures rotate individually so each setting has a closed roof and floor.
module key_shape() {
    polygon([[-0.65,-0.9],[-0.12,-0.9],[0.55,-0.56],[0.55,0.10],[-0.48,0.10],[-0.65,-0.10]]);
}
module socket(i) {
    t=angles[i];
    translate([station(t),outer+eps,seat]) rotate([90,0,0])
        linear_extrude(height=outer-cheek+2*eps)
        rotate(-slope(t)) hull() for(dx=[0,.05])
           translate([dx,0]) offset(r=Socket_gap,$fn=24) key_shape();
}
module rail() {
    difference() {
        union(){
            // The bonded web leaves room for the wide prop hinge when closed.
            slab(18,28,cheek,outer,0,0.3);
            slab(26.5,50.5,cheek,outer,0,thick);
            slab(50.4,57.5,5.95,outer,0,thick);
        }
        for(i=[1:4]) socket(i);
    }
}
// The ramp releases upwards. Squeeze to unlock the working holes instead.
module park() {
    difference(){
        hull(){
            slab(nose-2.7,nose+1.6,park_y,outer,0,2.0);
            slab(nose-2.3,nose+1.4,park_y+0.55,outer,2.0,thick);
        }
        hull(){
            slab(nose-0.95,nose+0.95,stud_end+0.16,stud_end+0.20,-eps,1.60);
            slab(nose-1.85,nose+1.30,park_y-0.4,park_y,-eps,2.22);
        }
    }
}
// Independent frame catches keep the foot flat even with play in the pivots.
module groove(){
    translate([51.1,0,pivot]) rotate([0,90,0]) linear_extrude(height=3.8)
        polygon([[-0.86,8.48],[-0.08,7.70],[0.08,7.70],[0.86,8.48]]);
}
module catch_tip(){
    translate([51.6,0,0]) rotate([0,90,0]) linear_extrude(height=2.8)
        polygon([[-0.86,9.1],[-0.86,8.59],[-0.08,outer-Frame_snap],
                 [0.08,outer-Frame_snap],[0.86,8.59],[0.86,9.1]]);
}
module base(){
    difference(){
        union(){
            rounded(-10,-2.1,-ear,ear,1.5,thick);
            // The narrowed waist lets the two frame tips move inward for assembly.
            slab(-5,19,-7.2,7.2,0,thick);
            hull(){
                slab(7,8,-7.2,7.2,0,thick);
                slab(17,19,-outer,outer,0,thick);
            }
            both() rounded(-5,4.6,half+side_gap,ear,0.9,thick);
            both() rail();
            both() park();
            slab(56.1,58,-outer,outer,0,thick);
        }
        both() groove();
        both() cup(0,half,pivot);
    }
}
// Side offsets approximate the cantilever deflection curve with
// a more flexible section alongside the folded latch. Units are mm.
assert(Arm_V>=1 && Arm_V<=1.5 && Fork_V>=1 && Fork_V<=1.5);
// Assembly approximation for the small lateral bow imposed by the bar.
// With d > 0 the frame is always printed in its original free shape.
function spread(x,d)=d>0 ? 0 : bar_growth*lookup(x,[[0,0],[4,.26],[8,.51],[12,.72],[16,.88],[20,.96],[24,1],[28,1],[32,.97],[35,.93],[40,.77],[44,.59],[48,.39],[52,.21],[56,0],[64,0]]);
// The seated pin centre stays on the base axis. Only the assembly
// preview bends the tips inward. The printed arm retains its free V.
function arm_seat(x,d)=d>0 ? 0 : Arm_pin_extra*pow(max(0,1-x/joint),2);
function fv(x,d)=spread(x,d)-arm_seat(x,d)+d*lookup(x,[[0,1],[4,.90],[8,.80],[12,.70],[16,.60],[20,.51],[24,.42],[28,.35],[32,.28],[35,.225],[40,.14],[44,.085],[48,.04],[52,.013],[56,0],[64,0]]);
function soften(t) = (1-cos(180*min(1,max(0,t))))/2;
function waist(x)=1.0*soften((x-2)/6)*soften((22-x)/6);
module rail_arm(d){
    // Rounded transitions into a 3.5 mm web and into the foot.
    translate([0,0,-r]) linear_extrude(2*r)
        polygon(concat([for(i=[0:122]) let(x=i/2) [x,half-waist(x)+fv(x,d)]],
                       [[61,inside-1.6]],
                       [for(a=[0:5:90]) [58.6+1.6*cos(a),inside-1.6+1.6*sin(a)]],
                       [for(i=[116:-1:0]) let(x=i/2) [x,inside+waist(x)+fv(x,d)]]));
    tip=fv(0,d);
    axle(0,0,inside+tip,half+tip,r);
    // Keep a full-width root when the dome centre passes the side face.
    if(Arm_pin_extra<=cap_offset+0.000001)
        dome(.068*d,half+tip+Arm_pin_extra,0);
    else hull(){
        dome(.068*d,half+tip,0);
        dome(.068*d,half+tip+Arm_pin_extra,0);
    }
    translate([0,fv(joint,d),0]) hull(){
        slab(joint-2.7,joint+2.7,inside+.14,half-.16,1.10,1.19);
        slab(joint-2.0,joint+2.0,inside+.14,half-.16,1.15,1.30);
    }
    // Catch follows the root rotation, independent from the main rail.
    translate([35-.08*d,9.3+fv(35,d),0]) rotate([0,0,-1.03*d-.40*spread(35,d)]) translate([-35,-9.3,0]) catch_tip();
}
module arm_slit(d){
    translate([0,0,-1.3]) linear_extrude(2.6)
        polygon(concat([for(i=[0:41]) let(x=35+i*.5) [x,10.95+fv(x,d)]],
                        [for(a=[90:-6:0]) [55.5+.5*cos(a),10.45+.5*sin(a)]],
                       [[56,8],[55,8],[55,10.2+fv(35,d)-.36*d-.14*spread(35,d)],[35,10.2+fv(35,d)]]));
    translate([35,10.575+fv(35,d),-1.3]) cylinder(r=.375,h=2.6);
}
// Both main and fork hinge centres compensate for rotation under preload.
module frame(d=0){
    difference(){
        union(){
            both() rail_arm(d);
            hull() for(x=[60.2,run]) axle(x,0,-half,half,r);
        }
        both() arm_slit(d);
        both() cup(joint-.056*d,bar_end+fv(joint,d),lift);
    }
}
// Tapered flexible limbs. Move only the key end. The crossbar stays straight.
function tv(x,d)=let(t=min(1,max(0,(x-4.8)/(link-4.8)))) d*t*t*(3-t)/2;
function fy(x)=prop_half+.15*soften((x-24)/4);
function fi(x)=2.4+.42*soften((x-5)/21);
module tine(d){
    translate([0,0,-.9]) linear_extrude(1.6)
       polygon(concat([[.2,0],[.2,5.25],[1.55,5.25]],
              [for(a=[180:5:270]) [2.4+.85*cos(a),5.25+.85*sin(a)]],
              [for(i=[5:61]) let(x=i/2) [x,fy(x)+tv(x,d)]],
              [[30.55,4.55+d],[30.55,fi(30)+d]],
              [for(i=[61:-1:10]) let(x=i/2) [x,fi(x)+tv(x,d)]],
              [[4.8,2.4],[2.5,0]]));
    // Position the outer end of the key slightly back along the tine
    // so the key runs nearly square when the tine is squeezed.
    translate([link-.128*d,stud_end+d,0])
        multmatrix([[1,-.05*d,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]) rotate([90,0,0])
        linear_extrude(height=stud_end-prop_half+0.35) key_shape();
    for(x=[21:1.6:27.5]) translate([0,tv(x+.35,d),0])
        slab(x,x+.7,2.98,4.32,.62,.9);
}
module prop(d=0,width=Crossbar_width){
    end_y=width/2;
    difference(){
        union(){
            hull(){
                axle(-0.65,0,-end_y,end_y,0.90);
                slab(-0.8,1.55,-end_y,end_y,-0.9,1);
            }
            // Full-diameter root for longer pivots, with a spherical end.
            both() if (Crossbar_pin_extra<=cap_offset)
                dome(0,end_y+Crossbar_pin_extra,0);
            else hull() {
                dome(0,end_y,0);
                dome(0,end_y+Crossbar_pin_extra,0);
            }
            slab(0,4.8,-prop_half,prop_half,-0.9,.7);
            both() tine(d);
        }
        translate([4.8,0,-2]) cylinder(h=4,r=2.4);
    }
}
// Trim narrow strips to these zones. Do not bridge into the moving parts.
module tape_pattern(){
    translate([-9,-16]) square([6,32]);
    translate([-3,-7]) square([21,14]);
    both() translate([18,6.1]) square([39,1.9]);
}
module assembly(t){
    color(Base_color) base();
    translate([0,0,pivot]) rotate([0,-t,0]){
        color(Frame_color) frame();
        translate([joint,0,lift]) rotate([0,t==0?0:t+slope(t),0]) color(Prop_color) prop();
    }

    if(Show_reference) %color([0.6,0.67,0.72,0.6])
        translate([0,0,-Tape]) linear_extrude(height=Tape) tape_pattern();
}
module installed(side) {
    alpha=side?landscape(a):portrait(a);
    assert(Position>0,"Select a deployed position (1-4) for a desk view.");
    // World Y points behind the screen. The back edge of the case touches Z=0.
    s=sin(alpha); c=cos(alpha);
    multmatrix(side?[[1,0,0,0],[0,c,s,From_side*c+Tape*s],[0,s,-c,From_side*s-Tape*c],[0,0,0,1]]:
        [[0,-1,0,0],[-c,0,s,From_bottom*c+Tape*s],[-s,0,-c,From_bottom*s-Tape*c],[0,0,0,1]]) {
        assembly(a);
        if(Show_reference) %color([0.48,0.61,0.74,0.5])
            slab(From_bottom-Phone_length,From_bottom,-From_side,Phone_width-From_side,-Tape-Phone_thickness,-Tape);
    }
    if(Show_reference) %color([0.76,0.79,0.82,0.4]) slab(-115,115,-20,115,-1,0);
}
module print_frame() { translate([0,0,r]) frame(Arm_V); }
module print_prop(width=Crossbar_width) { translate([0,0,0.9]) prop(Fork_V,width); }
// Reusable complete forks. Order from left to right with domes at the top.
module crossbar_test(){
    for(i=[0:2]) translate([23*i,0,0]) rotate([0,0,-90])
        print_prop([16.70,16.80,17.00][i]);
}
module sample(){
    // Reusable full frame and fork with a short sacrificial base for a true fit test.
    intersection(){ base(); slab(-10.2,6,-19,19,-1,4); }
    translate([12,0,0]) print_frame();
    translate([15,27,0]) print_prop();
    translate([32,27,0]) union(){
        intersection(){ base(); slab(26.1,33,-9,9,-1,4); }
        slab(31,33,-8.2,8.2,0,1.2);
    }
}
module exploded(){
    color(Base_color) base();
    translate([0,0,12]) color(Frame_color) frame(Arm_V);
    translate([joint,0,23]) color(Prop_color) prop(Fork_V);
}
if(View=="Assembly") assembly(a);
else if(View=="Portrait" || View=="Landscape") installed(View=="Landscape");
else if(View=="Print plate"){
    color(Base_color) base();
    translate([0,38,0]) color(Frame_color) print_frame();
    translate([0,68,0]) color(Prop_color) print_prop();
}
else if(View=="Exploded") exploded();
else if(View=="Base") base();
else if(View=="Frame") print_frame();
else if(View=="Prop") print_prop();
else if(View=="Crossbar test") color(Prop_color) crossbar_test();
else if(View=="Fit test") sample();
else if(View=="Tape template") tape_pattern();
