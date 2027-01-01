/* ==========================================================================
   Modular Phone stand clip | Slim Dome
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   Dimensions in mm. Thickness is measured across the folded printed parts.
   Print the fit test before combining high preload and wide spring sections.
   Print separately. Assemble the prop into the frame first. Spread the frame gently at the inner sockets. Then pinch the open ends of the frame and insert the outward domes into the base with the frame upright.
   ========================================================================== */
   
/* [View] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_view = false;
View = "Assembly"; // [Assembly,Portrait,Landscape,Print plate,Base,Frame,Prop,Crossbar test,Fit test,Exploded]
Position = 2; // [0:Folded,1:First,2:Second,3:Third,4:Fourth]
// Preview only. Use F5 in Portrait and Landscape for the case and desk.
Show_reference = true;

/* [Phone and placement] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_phone = false;
Phone_length = 160; // [135:1:185]
Phone_width = 76; // [64:1:92]
Phone_thickness = 9.5; // [7:0.5:18]
// From bottom edge of case to the hinge centreline.
From_bottom = 71; // [70:0.5:76]
// From the long edge used in landscape to the middle of the hinge.
From_side = 38; // [33:0.5:45]

/* [Body dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_dimensions = false;
// Overall folded height of the three nested parts in mm.
Thickness = 4.0; // [3.0:0.1:5.0]
// Width of EACH main arm at the pivot. The base follows the frame.
Arm_width = 5.5; // [4.8:0.1:9.0]
// Effective width of each arm at its narrow flexible section.
Arm_web = 3.5; // [2.4:0.1:4.6]
// Width at the root of EACH locking tine. The base guides follow.
Fork_width = 2.0; // [1.6:0.1:3.4]
// Spring strip at each folded frame catch.
Catch_width = 1.7; // [1.3:0.1:2.2]
// Width of the fixed cheeks holding the two main pivots.
Base_cheek = 3.8; // [2.6:0.1:6.0]

/* [V spring] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_springs = false;
// Free offset per side at each contact. Print the free parts flat.
// Assembly views show nominal seated geometry. Tune one dimension at a time.
Arm_V = 1.50; // [0.50:0.05:2.50]
Fork_V = 1.50; // [0.50:0.05:2.20]

/* [Main arm] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_arm = false;
// Extra projection in mm on EACH main arm pin. Reprint only the frame.
Arm_pin_extra = 0.10; // [0.00:0.01:0.35]

/* [Fork crossbar] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_crossbar = false;
// Actual orange bar width excluding domes. Up to 17 mm changes only the fork.
// Above 17 mm the frame opening and base grow with the bar. Reprint all three.
Crossbar_width = 16.95; // [16.40:0.05:26.00]
// Extra length of EACH orange pivot only. Affects only the fork.
Crossbar_pin_extra = 0.05; // [0.00:0.01:0.30]

/* [Print fit] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_fit = false;
// Radial clearance in both hinges. Smaller is tighter.
Dome_gap = 0.06; // [0.02:0.01:0.20]
// Depth in both cups beyond the 0.20 mm side clearance.
Dome_engagement = 0.70; // [0.45:0.05:1.10]
// Projection of each locking key into the rail.
Engagement = 1.00; // [0.60:0.05:1.45]
// Locking hole clearance. Smaller is tighter.
Socket_gap = 0.12; // [0.04:0.01:0.24]
// Retention at the folded fork. Must leave space for the tine.
Park_snap = 0.65; // [0.20:0.05:1.00]
// Release travel of each folded frame catch.
Frame_snap = 0.45; // [0.20:0.05:0.75]

/* [Colors] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_colors = false;
Base_color = "#253949"; // color
Frame_color = "#339C99"; // color
Prop_color = "#F3A54C"; // color


/* [Resolution] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_resolution = false;
Facets = 48; // [32,48,64,96]

/* [Hidden] */
$fn=Facets;
eps=0.02;
thick=Thickness;
pivot=thick/2;
r=pivot-.10;
pr=pivot-.40;
run=64;
joint=24;
lift=.10;
link=30;
seat=pivot+lift;
side_gap=.20;
inside=max(8.5,Crossbar_width/2);
half=inside+Arm_width;
ear=half+side_gap+Base_cheek;
outer=inside-.30;
prop_half=4.4+max(0,Fork_width-2.25);
inner=prop_half-Fork_width;
cheek=prop_half+.3;
stud_end=cheek+Engagement;
nose=joint+link;
park_y=stud_end-Park_snap;
waist_y=inside-max(1.3,Dome_engagement+.65);
strip=inside+Catch_width;
slot=max(.75,Frame_snap+.24);
cutout=strip+slot;
angles=[0,35,44,55,69];
a=angles[Position];
function slope(t)=asin((joint*sin(t)+lift*cos(t)+pivot-seat)/link);
function station(t)=joint*cos(t)-lift*sin(t)+link*cos(slope(t));
function h(t)=From_bottom-run*cos(t);
function reach(t)=pivot+run*sin(t);
function portrait(t)=atan2(reach(t),h(t))+asin(r/sqrt(pow(h(t),2)+pow(reach(t),2)));
function landscape(t)=atan2(reach(t)+r,From_side-half);
assert(thick>=3 && thick<=5,"Choose 3 to 5 mm folded height.");
cap_r=.98+.22*(thick-3);
bar_end=inside-side_gap;
bar_growth=Crossbar_width/2-bar_end+Crossbar_pin_extra;
arm_pin_length=side_gap+Dome_engagement+Arm_pin_extra;
bar_pin_length=side_gap+Dome_engagement+Crossbar_pin_extra;
cap_offset=cap_r-Dome_engagement-side_gap;
cup_r=cap_r+Dome_gap;
mouth=sqrt(cup_r*cup_r-pow(max(0,cap_offset+side_gap),2));
frame_span=half+Arm_V+arm_pin_length;
fork_span=max(Crossbar_width/2+bar_pin_length,stud_end+Fork_V);
row2=ear+frame_span+5;
row3=row2+frame_span+fork_span+5;
assert(Arm_web<=Arm_width && half-cutout>=1.5,"Increase Arm_width or reduce Catch_width.");
assert(pivot-lift-mouth>=.20,"Reduce hinge clearance or increase thickness.");
assert(From_side>=ear && Phone_width-From_side>=ear && From_bottom>=run+r,"Placement outside case.");
assert(park_y>=prop_half+.20-1e-6,"Reduce Park_snap to Engagement + 0.10 mm or less.");
assert(outer-stud_end>=.7,"Increase crossbar width or reduce fork width.");
echo("Folded height, base width, arm width, fork tine width (mm)",thick,2*ear,Arm_width,Fork_width);
echo("Arm and fork projection per pin (mm)",arm_pin_length,bar_pin_length);
echo("Free tip spans, frame and crossbar (mm)",2*frame_span,Crossbar_width+2*bar_pin_length);
echo("Minimum socket rim at mouth (mm)",pivot-lift-mouth);
if(Fork_V+Engagement>2.55 || Arm_V+arm_pin_length>2.6 || Fork_width>2.2 || Arm_web>3.7)
    echo("High spring load possible. Test a single change before increasing preload.");
if(Position>0) echo("Screen above horizontal, portrait / landscape",portrait(a),landscape(a));

// X towards charging port, Y across the case, Z out from the back.
module slab(x0,x1,y0,y1,z0,z1) {
    translate([x0,y0,z0]) cube([x1-x0,y1-y0,z1-z0]);
}
module both() { children(); mirror([0,1,0]) children(); }
module axle(x,z,y0,y1,rad) {
    translate([x,y0,z]) rotate([-90,0,0]) cylinder(r=rad,h=y1-y0);
}
// Full-diameter shoulders behind projecting hemispheres.
module dome(x,face,z,extra){
    centre=face+extra-cap_offset;
    translate([x,centre,z]) sphere(r=cap_r,$fn=min(Facets,48));
    if(centre>face) axle(x,z,face-.12,centre,cap_r);
}
module cup(x,face,z){
    centre=face-cap_offset;
    translate([x,centre,z]) sphere(r=cup_r,$fn=min(Facets,48));
    if(centre>face+side_gap) axle(x,z,face,centre,cup_r);
}
module rounded(x0,x1,y0,y1,rad,height) {
    linear_extrude(height=height) hull()
        for(x=[x0+rad,x1-rad],y=[y0+rad,y1-rad]) translate([x,y]) circle(r=rad);
}
// The small asymmetric keys are flat at the bed. The corresponding
// apertures rotate individually so each setting has a closed roof and floor.
module key_shape() {
    polygon([[-0.65,-pr],[-0.12,-pr],[0.55,-pr+.34],[0.55,0.10],[-0.48,0.10],[-0.65,-0.10]]);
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
            // The lower web leaves room for the wide prop hinge when closed.
            slab(18,28,cheek,outer,0,0.3);
            slab(26.5,50.5,cheek,outer,0,thick);
            slab(50.4,57.5,stud_end+.25,outer,0,thick);
        }
        for(i=[1:4]) socket(i);
    }
}
// The ramp releases upwards. Squeeze to unlock the working holes instead.
module park() {
    difference(){
        hull(){
            slab(nose-2.7,nose+1.6,park_y,outer,0,thick-.60);
            slab(nose-2.3,nose+1.4,park_y+max(.55,Park_snap+.06),outer,thick-.60,thick);
        }
        hull(){
            slab(nose-0.95,nose+0.95,stud_end+0.16,stud_end+0.20,-eps,pivot+.30);
            slab(nose-1.85,nose+1.30,park_y-0.4,park_y,-eps,pivot+.92);
        }
    }
}
// Independent frame catches keep the foot flat even with play in the pivots.
module groove(){
    depth=max(.5,Frame_snap+.09);
    translate([51.1,0,pivot]) rotate([0,90,0]) linear_extrude(height=3.8)
        polygon([[-.86,outer+.28],[-.08,outer-depth],[.08,outer-depth],[.86,outer+.28]]);
}
module catch_tip(){
    translate([51.6,0,0]) rotate([0,90,0]) linear_extrude(height=2.8)
        polygon([[-.86,inside+.6],[-.86,inside+.09],[-.08,outer-Frame_snap],
                 [.08,outer-Frame_snap],[.86,inside+.09],[.86,inside+.6]]);
}
module base(){
    difference(){
        union(){
            rounded(-10,-max(2.1,r+.35),-ear,ear,1.5,thick);
            // The narrowed waist lets the two frame tips move inward for assembly.
            slab(-5,19,-waist_y,waist_y,0,thick);
            hull(){
                slab(7,8,-waist_y,waist_y,0,thick);
                slab(17,19,-outer,outer,0,thick);
            }
            both() rounded(-5,4.6,half+side_gap,ear,0.9,thick);
            both() rail();
            both() park();
            slab(56.1,57.5,-outer,outer,0,thick);
        }
        both() groove();
        both() cup(0,half,pivot);
    }
}
// Side offsets approximate the cantilever deflection curve with
// a more flexible section alongside the folded latch. Units are mm.

// Assembly approximation for the small lateral bow imposed by the bar.
// With d > 0 the frame is always printed in its original free shape.
function spread(x,d)=d>0 ? 0 : bar_growth*lookup(x,[[0,0],[4,.26],[8,.51],[12,.72],[16,.88],[20,.96],[24,1],[28,1],[32,.97],[35,.93],[40,.77],[44,.59],[48,.39],[52,.21],[56,0],[64,0]]);
// The seated pin centre stays on the base axis. Only the assembly
// preview bends the tips inward. The printed arm retains its free V.
function arm_seat(x,d)=d>0 ? 0 : Arm_pin_extra*pow(max(0,1-x/joint),2);
function fv(x,d)=spread(x,d)-arm_seat(x,d)+d*lookup(x,[[0,1],[4,.90],[8,.80],[12,.70],[16,.60],[20,.51],[24,.42],[28,.35],[32,.28],[35,.225],[40,.14],[44,.085],[48,.04],[52,.013],[56,0],[64,0]]);
function soften(t) = (1-cos(180*min(1,max(0,t))))/2;
function waist(x)=(Arm_width-Arm_web)/2*soften((x-2)/6)*soften((22-x)/6);
module rail_arm(d){
    // Rounded transitions into the flexible web and into the foot.
    translate([0,0,-r]) linear_extrude(2*r)
        polygon(concat([for(i=[0:122]) let(x=i/2) [x,half-waist(x)+fv(x,d)]],
                       [[61,inside-1.6]],
                       [for(a=[0:5:90]) [58.6+1.6*cos(a),inside-1.6+1.6*sin(a)]],
                       [for(i=[116:-1:0]) let(x=i/2) [x,inside+waist(x)+fv(x,d)]]));
    tip=fv(0,d);
    axle(0,0,inside+tip,half+tip,r);
    dome(.068*d,half+tip,0,Arm_pin_extra);
    translate([0,fv(joint,d),0]) hull(){
        slab(joint-2.7,joint+2.7,inside+.14,half-.16,r-.1,r-.01);
        slab(joint-2.0,joint+2.0,inside+.14,half-.16,r-.05,pivot);
    }
    // Catch follows the root rotation, independent from the main rail.
    translate([35-.08*d,inside+.8+fv(35,d),0]) rotate([0,0,-1.03*d-.40*spread(35,d)]) translate([-35,-inside-.8,0]) catch_tip();
}
module arm_slit(d){
    translate([0,0,-thick]) linear_extrude(2*thick)
        polygon(concat([for(i=[0:41]) let(x=35+i*.5) [x,cutout+fv(x,d)]],
                        [for(a=[90:-6:0]) [55.5+.5*cos(a),cutout-.5+.5*sin(a)]],
                       [[56,inside-.5],[55,inside-.5],[55,strip+fv(35,d)-.36*d-.14*spread(35,d)],[35,strip+fv(35,d)]]));
    translate([35,strip+slot/2+fv(35,d),-thick]) cylinder(r=slot/2,h=2*thick);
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
// Flexible limbs. Move only the key end. The crossbar stays straight.
function tv(x,d)=let(t=min(1,max(0,(x-4.8)/(link-4.8)))) d*t*t*(3-t)/2;
function fy(x)=prop_half+.15*soften((x-24)/4);
function fi(x)=inner+.42*soften((x-5)/21);
module tine(d){
    translate([0,0,-pr]) linear_extrude(2*pr-.2)
       polygon(concat([[.2,0],[.2,prop_half+.85],[1.55,prop_half+.85]],
              [for(a=[180:5:270]) [2.4+.85*cos(a),prop_half+.85+.85*sin(a)]],
              [for(i=[5:61]) let(x=i/2) [x,fy(x)+tv(x,d)]],
              [[30.55,prop_half+.15+d],[30.55,fi(30)+d]],
              [for(i=[61:-1:10]) let(x=i/2) [x,fi(x)+tv(x,d)]],
              [[4.8,inner],[4.8-inner,0]]));
    // Position the outer end of the key slightly back along the tine
    // so the key runs nearly square when the tine is squeezed.
    translate([link-.128*d,stud_end+d,0])
        multmatrix([[1,-.05*d,0,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]) rotate([90,0,0])
        linear_extrude(height=stud_end-prop_half+0.35) key_shape();
    for(x=[21:1.6:27.5]) translate([0,tv(x+.35,d),0])
        slab(x,x+.7,fi(x)+.16,prop_half-.08,pr-.28,pr);
}
module prop(d=0,width=Crossbar_width){
    end_y=width/2;
    difference(){
        union(){
            hull(){
                axle(-0.65,0,-end_y,end_y,pr);
                slab(-0.8,1.55,-end_y,end_y,-pr,pr+.1);
            }
            both() dome(0,end_y,0,Crossbar_pin_extra);
            slab(0,4.8,-prop_half,prop_half,-pr,pr-.2);
            both() tine(d);
        }
        translate([4.8,0,-thick]) cylinder(h=2*thick,r=inner);
    }
}
module assembly(t){
    color(Base_color) base();
    translate([0,0,pivot]) rotate([0,-t,0]){
        color(Frame_color) frame();
        translate([joint,0,lift]) rotate([0,t==0?0:t+slope(t),0]) color(Prop_color) prop();
    }

}
module installed(side) {
    alpha=side?landscape(a):portrait(a);
    assert(Position>0,"Select a deployed position (1-4) for a desk view.");
    // World Y points behind the screen. The back edge of the case touches Z=0.
    s=sin(alpha); c=cos(alpha);
    multmatrix(side?[[1,0,0,0],[0,c,s,From_side*c],[0,s,-c,From_side*s],[0,0,0,1]]:
        [[0,-1,0,0],[-c,0,s,From_bottom*c],[-s,0,-c,From_bottom*s],[0,0,0,1]]) {
        assembly(a);
        if(Show_reference) %color([0.48,0.61,0.74,0.5])
            slab(From_bottom-Phone_length,From_bottom,-From_side,Phone_width-From_side,-Phone_thickness,0);
    }
    if(Show_reference) %color([0.76,0.79,0.82,0.4]) slab(-115,115,-20,115,-1,0);
}
module print_frame() { translate([0,0,r]) frame(Arm_V); }
module print_prop(width=Crossbar_width) { translate([0,0,pr]) prop(Fork_V,width); }
// Reusable complete forks. Order from left to right with domes at the top.
module crossbar_test(){
    for(i=[0:2]) translate([(2*fork_span+5)*i,0,0]) rotate([0,0,-90])
        print_prop(Crossbar_width+.10*(i-1));
}
module sample(){
    // Reusable full frame and fork with a short sacrificial base for a true fit test.
    intersection(){ base(); slab(-10.2,6,-ear-1,ear+1,-1,thick+1); }
    translate([12,0,0]) print_frame();
    translate([15,frame_span+fork_span+5,0]) print_prop();
    translate([32,frame_span+fork_span+5,0]) union(){
        intersection(){ base(); slab(26.1,33,-inside,inside,-1,thick+1); }
        slab(31,33,-outer,outer,0,1.2);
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
    translate([0,row2,0]) color(Frame_color) print_frame();
    translate([0,row3,0]) color(Prop_color) print_prop();
}
else if(View=="Exploded") exploded();
else if(View=="Base") base();
else if(View=="Frame") print_frame();
else if(View=="Prop") print_prop();
else if(View=="Crossbar test") color(Prop_color) crossbar_test();
else if(View=="Fit test") sample();

// Preview annotations. All positions start in the component coordinate
// system. No guides are evaluated on a full render or in a printable mesh.
function guide_rx(p,t)=[p.x,p.y*cos(t)-p.z*sin(t),p.y*sin(t)+p.z*cos(t)];
function guide_ry(p,t)=[p.x*cos(t)+p.z*sin(t),p.y,p.z*cos(t)-p.x*sin(t)];
function guide_rz(p,t)=[p.x*cos(t)-p.y*sin(t),p.x*sin(t)+p.y*cos(t),p.z];
function guide_screen(p)=guide_rx(guide_ry(guide_rz(p,-$vpr.z),-$vpr.y),-$vpr.x);

function guide_installed(p)=let(side=View=="Landscape",
    alpha=side?landscape(a):portrait(a), c=cos(alpha),s=sin(alpha),
    d=side?From_side+p.y:From_bottom-p.x)
    [side?p.x:-p.y,d*c+p.z*s,d*s-p.z*c];
function guide_pos(part,p)=
    View=="Crossbar test"?guide_rz(p,-90)+[2*fork_span+5,0,pr]:
    View=="Exploded"?p+[0,0,part=="F"?12:part=="P"?23:0]+[part=="P"?joint:0,0,0]:
    View=="Print plate" || View=="Fit test" || View=="Base" || View=="Frame" || View=="Prop"?
        let(test=View=="Fit test",plate=View=="Print plate")
        part=="F"?p+[test?12:0,plate?row2:0,r]:
        part=="P"?p+[test?15:0,plate?row3:test?frame_span+fork_span+5:0,pr]:
        test && p.x>=26?p+[32,frame_span+fork_span+5,0]:p:
    let(local=part=="P"?[joint,0,lift]+guide_ry(p,a+slope(a)):p,
        q=part=="F" || part=="P"?[0,0,pivot]+guide_ry(local,-a):p)
    View=="Portrait" || View=="Landscape"?guide_installed(q):q;

function guide_box(part,lo,hi)=[for(x=[lo.x,hi.x],y=[lo.y,hi.y],z=[lo.z,hi.z])
    guide_screen(guide_pos(part,[x,y,z]))];
function guide_rank(items,i,k)=len([for(j=[0:len(items)-1])
    if(items[j][0][k]<items[i][0][k] || (items[j][0][k]==items[i][0][k] && j<i)) j]);
function guide_note(part,point,name,value="",unit=" mm",group=0)=
    [guide_screen(guide_pos(part,point)),str(name,value==""?"":"  ",value,value==""?"":unit),group];

// Keep endpoints on the actual parts when the camera moves. Text faces the
// viewer and the label rows are sorted independently on the two sides.
module guide_card(item,side,row,size,ink) {
    target=item[0];
    tip=target+[0,0,min(size*.64,row.z-target.z)];
    label=item[1];
    d=[tip.x-row.x,tip.y-row.y];
    angle=atan2(d.y,d.x);
    start=row+[0,0,.12*size];
    dir=tip-start;
    w=norm(dir);
    slope3=atan2(dir.z,norm(d));
    // Each card grows away from the model. The accent identifies its group.
    width=(len(label)*.87+1.6)*size;
    translate(row) {
        color("#F2F6FB") translate([side<0?-width:0,-1.03*size,0])
            cube([width,2.06*size,.08*size]);
        color(ink) translate([side<0?-.25*size:0,-1.03*size,.08*size])
            cube([.25*size,2.06*size,.06*size]);
        color("#122D43") translate([side*.81*size,0,.12*size])
            linear_extrude(.09*size) text(label,size=size,font="Liberation Mono:style=Bold",
                halign=side<0?"right":"left",valign="center",$fn=12);
    }
    color(ink) translate(target) cylinder(r=.09*size,h=tip.z-target.z,$fn=8);
    for(halo=[1,0]) color(halo?"#FFFDF8":ink) translate([0,0,-halo*.18*size]) {
        translate(start) rotate([0,atan2(norm(d),dir.z),angle])
            cylinder(r=(halo?.155:.092)*size,h=w,$fn=8);
        translate(tip) rotate([0,-slope3,angle]) scale(halo?[1.16,1.34,1]:[1,1,1])
            linear_extrude(.14*size) polygon([[0,0],[-1.42*size,.54*size],[-1.42*size,-.54*size]]);
    }
}

module parameter_guides(){
    test=View=="Fit test";
    trio=View=="Crossbar test";
    installed=View=="Portrait" || View=="Landscape";
    assembled=installed || View=="Assembly";
    b=View!="Frame" && View!="Prop" && !trio;
    f=View!="Base" && View!="Prop" && !trio;
    p=View!="Base" && View!="Frame";
    phone=b && !test && (installed?Show_reference:Labels_phone);
    free=assembled?0:Arm_V;
    open=assembled?0:Fork_V;
    fy0=half+fv(0,free);
    fx=.068*free;
    bar=Crossbar_width/2;
    endkey=[link-.128*open,stud_end+open,.09];
    endpin=[fx,fy0+arm_pin_length,0];
    crosspin=[0,-bar-bar_pin_length,0];
    first=b?"B":f?"F":"P";
    bottom=From_bottom;
    top=bottom-Phone_length;
    left=-From_side;
    right=Phone_width-From_side;
    // Provide the phone outline in the component layout and assembly.
    if(Labels_phone && phone && !installed) {
        color("#8296AB") for(z=[0,-Phone_thickness]){
            for(x=[top,bottom]) translate([x,left,z]) cube([.33,Phone_width,.33]);
            for(y=[left,right]) translate([top,y,z]) cube([Phone_length,.33,.33]);
            if(z==0) for(x=[top,bottom],y=[left,right]) translate([x,y,-Phone_thickness]) cube([.33,.33,Phone_thickness]);
        }
    }
    bounds=concat(
        b?guide_box("B",[-10,-ear,0],[test?6:57.5,ear,thick]):[],
        test?guide_box("B",[26.1,-outer,0],[33,outer,thick]):[],
        f?guide_box("F",[-r,-frame_span,-r],[run+r,frame_span,r]):[],
        p?guide_box("P",[-pr-.65,-fork_span,-pr],[link+.55,fork_span,pr+.1]):[],
        trio?[for(i=[-1,1],q=guide_box("P",[-pr-.65,-fork_span,-pr],[link+.55,fork_span,pr+.1]))
            q+guide_screen([i*(2*fork_span+5),0,0])]:[],
        phone?guide_box("B",[top,left,-Phone_thickness],[bottom,right,0]):[]);
    items=[
        if(Labels_view) guide_note(first,b?[-8,0,thick]:f?[run,0,r]:[0,0,pr],"View",View,"",0),
        if(Labels_view && f) guide_note("F",[run,half*.64,r],"Position",Position,assembled?str(" / ",a," deg"):" (Assembly)",0),
        if(Labels_view) guide_note(phone?"B":first,phone?[bottom,right,0]:[0,0,0],
            "Show_reference",Show_reference?"on":"off",installed?"":" (Portrait)",0),
        if(Labels_phone && phone) each [
            guide_note("B",[top,(right+left)/2,0],"Phone_length",Phone_length," mm",1),
            guide_note("B",[(bottom+top)/2,right,0],"Phone_width",Phone_width," mm",1),
            guide_note("B",[top,left,-Phone_thickness/2],"Phone_thickness",Phone_thickness," mm",1),
            guide_note("B",[bottom,0,0],"From_bottom",From_bottom," mm",1),
            guide_note("B",[0,left,0],"From_side",From_side," mm",1)],
        if(Labels_phone && !phone) guide_note(first,[0,0,0],installed?"Enable Show_reference":"Phone: use Portrait","","",1),
        if(Labels_dimensions && b) each [
            guide_note("B",[-10,ear*.38,pivot],"Thickness",Thickness," mm",2),
            guide_note("B",[1,-ear+Base_cheek/2,thick],"Base_cheek",Base_cheek," mm",2)],
        if(Labels_dimensions && f) each [
            guide_note("F",[2,(inside+half)/2+fv(2,free),r],"Arm_width",Arm_width," mm",2),
            guide_note("F",[12,-(inside+half)/2-fv(12,free),r],"Arm_web",Arm_web," mm",2),
            guide_note("F",[49,inside+Catch_width/2+fv(49,free),r],"Catch_width",Catch_width," mm",2)],
        if(Labels_dimensions && p) guide_note("P",[6,prop_half-Fork_width/2+tv(6,open),pr-.2],"Fork_width",Fork_width," mm",2),
        if(Labels_springs && f) guide_note("F",[0,-fy0,0],"Arm_V",Arm_V," mm",3),
        if(Labels_springs && p) guide_note("P",[link,-fy(link)-open,pr-.2],"Fork_V",Fork_V," mm",3),
        if(Labels_arm && f) guide_note("F",endpin,"Arm_pin_extra",Arm_pin_extra," mm",4),
        if(Labels_crossbar && p) each [
            guide_note("P",[.6,bar,pr+.1],"Crossbar_width",Crossbar_width," mm",5),
            guide_note("P",crosspin,"Crossbar_pin_extra",Crossbar_pin_extra," mm",5)],
        if(Labels_fit && (b || f)) guide_note(b?"B":"F",b?[0,-half-side_gap,pivot]:[joint-.056*free,inside+fv(joint,free),lift],"Dome_gap",Dome_gap," mm",6),
        if(Labels_fit) guide_note(p?"P":f?"F":"B",p?[0,bar+bar_pin_length,0]:f?[fx,-fy0-arm_pin_length,0]:[0,half+side_gap+Dome_engagement,pivot],"Dome_engagement",Dome_engagement," mm",6),
        if(Labels_fit && p) guide_note("P",endkey,"Engagement",Engagement," mm",6),
        if(Labels_fit && b) guide_note("B",[station(angles[test?4:Position==0?2:Position]),outer,seat-.35],"Socket_gap",Socket_gap," mm",6),
        if(Labels_fit && b && !test) guide_note("B",[nose,-park_y,pivot+.7],"Park_snap",Park_snap," mm",6),
        if(Labels_fit && f) guide_note("F",[53,-(outer-Frame_snap+fv(35,free)-18*sin(1.03*free+.40*spread(35,free))),0],"Frame_snap",Frame_snap," mm",6),
        if(Labels_colors && b) guide_note("B",[-5,4,thick],"Base_color",Base_color,"",7),
        if(Labels_colors && f) guide_note("F",[run,0,r],"Frame_color",Frame_color,"",7),
        if(Labels_colors && p) guide_note("P",[16,-prop_half+Fork_width/2-tv(16,open),pr-.2],"Prop_color",Prop_color,"",7),
        if(Labels_resolution) guide_note(first,b?[-9,ear-.5,thick]:f?[run+r,half,0]:[-pr-.65,0,0],"Facets",Facets,"",8)
    ];
    xmin=min([for(q=bounds) q.x]); xmax=max([for(q=bounds) q.x]);
    ymin=min([for(q=bounds) q.y]); ymax=max([for(q=bounds) q.y]);
    size=max(1.28,min(4.0,max(xmax-xmin,ymax-ymin)*.030));
    front=max([for(q=bounds) q.z])+size*.35;
    palette=["#475569","#477890","#4055A0","#8755AA","#B94A19","#B36B05","#C03A54","#327344","#4761B3"];
    if(len(items)==0) rotate($vpr)
        guide_card([bounds[0],"Use Print plate",0],-1,[xmin-5*size,(ymin+ymax)/2,front],size,palette[0]);
    else for(side=[-1,1]){
        list=[for(i=[0:len(items)-1]) if((items[i][0].x<(xmin+xmax)/2)==(side<0)) items[i]];
        if(len(list)>0) for(i=[0:len(list)-1]){
            rank=guide_rank(list,i,1);
            y0=list[i][0].y;
            step=2.55*size;
            track=max(0,ymax-ymin-step*(len(list)-1));
            row_y=(ymin+ymax)/2+(rank-(len(list)-1)/2)*step+track*((y0-ymin)/max(.01,ymax-ymin)-.5);
            row=[side<0?xmin-4*size:xmax+4*size,row_y,front];
            rotate($vpr) guide_card(list[i],side,row,size,palette[list[i][2]]);
        }
    }
}
if($preview && (Labels_view || Labels_phone || Labels_dimensions || Labels_springs ||
    Labels_arm || Labels_crossbar || Labels_fit || Labels_colors || Labels_resolution))
    parameter_guides();
