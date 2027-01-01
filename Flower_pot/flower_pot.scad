/* ==========================================================================
   Modular Flower Pot for 3D Printing
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   Build each level as a ring. Insert the split keys from inside across the
   upright seams. Stand the dowels in the top sockets, lower the next ring
   onto them and fit the remaining keys across the horizontal joints.
   A continuous lower ring keeps seams out of the floor. For large prints
   the floor can also be divided. Use a liner for fine soil and a saucer.
   The joints are removable, not a water seal. Lift under the base.

   All measurements in mm. Level and sector indices start at zero.
   Equal sectors on a level are copies of one master, including the last seam.
   ========================================================================== */

/* [Quick setup] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_quick_setup = false;
// Hybrid uses upright dowels between levels and removable keys in both directions.
joint_system = "hybrid"; // [hybrid:Hybrid, clips:Press clips, dowels:Loose dowels, both:Dowels and clips on all seams, classic:Integral round pegs, plain:Plain sections, custom:Custom connectors]
// Base and side thickness are independent of socket size.
profile = "balanced"; // [light:Light 1.8 / 2.4 mm, balanced:Balanced 2.4 / 3.2 mm, strong:Strong 3.2 / 4.8 mm, custom:Custom thickness]
// Number of sectors per level. One gives full rings.
radial_pieces = 4; // [1:1:16]
// Number of stacked levels. Set both counts to one for a single solid part.
height_pieces = 3; // [1:1:10]
// Keep level 0 in one piece when two or more levels are used.
continuous_base = true;
// Outside radius below the projecting rim.
pot_top_radius = 100; // [30:1:300]
pot_bottom_radius = 70; // [20:1:250]
pot_height = 150; // [50:1:400]
// Central drain radius. Zero closes the floor.
drain_hole_radius = 15; // [0:0.5:60]

/* [View and export] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_view_and_export = false;
// Single piece exports one sector at Z=0. One per level exports the unique shapes.
display_mode = "assembled"; // [assembled:Assembly, single_piece:Single piece, unique:One per level, print_layout:All parts, pegs_only:All dowels, press_clips_only:All clips, peg:One dowel, clip:One clip, press_recesses_only:Inspect recesses, section:Cutaway]
explode_distance = 8; // [0:1:80]
single_piece_height_index = 0; // [0:1:9]
single_piece_radial_index = 0; // [0:1:15]
// Display loose hardware next to the assembly. It is always included in All parts.
show_loose_pegs = false;
show_press_clips = false;

/* [Custom thickness and rim] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_custom_thickness_and_rim = false;
// Select Custom thickness to use these two dimensions. Wall is measured radially.
wall_thickness = 2.4; // [1.2:0.1:20]
bottom_thickness = 3.2; // [1.6:0.2:30]
// Projection beyond the top radius. Zero removes the rim.
lip_width = 8; // [0:0.5:40]
lip_height = 10; // [0:0.5:50]
lip_transition_height = 14; // [0:0.5:60]
// The internal bevel only affects the top edge.
inner_rim_bevel = 3; // [0:0.5:12]

/* [Custom connectors] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_custom_connectors = false;
// These five switches apply to the Custom connectors system.
use_socket_pegs = true;
use_side_pegs = false;
use_inner_press_clips = true;
use_vertical_seam_press_clips = true;
use_horizontal_seam_press_clips = true;

/* [Dowels and integral pegs] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_dowels_and_integral_pegs = false;
// Radius for both loose and integral pegs. Integral pegs are limited by wall size.
connector_radius = 2; // [0.8:0.1:6]
// Overall length including the tapered ends.
connector_length = 14; // [6:1:40]
// Radial fit allowance for sockets.
connector_clearance = 0.25; // [0.05:0.05:0.8]
// Extra depth at each end of a dowel.
end_clearance = 0.3; // [0.1:0.1:1]
vertical_pegs_per_section = 2; // [1:1:5]
side_pegs_per_section = 2; // [1:1:5]
// Minimum material on either side of a socket before facet compensation.
socket_outer_skin = 1.2; // [0.8:0.1:3]
socket_inner_skin = 1.2; // [0.8:0.1:3]

/* [Press clips] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_press_clips = false;
// A narrow waist locks the joint against separation along the surface.
press_clip_style = "dogbone"; // [dogbone:Dog bone, rounded_bar:Rounded bar]
// Distance between the two end centres.
press_clip_length = 18; // [8:1:40]
press_clip_end_radius = 3.6; // [2:0.1:8]
press_clip_neck_width = 4; // [2:0.1:10]
press_clip_depth = 2; // [1:0.1:5]
// Lateral play per side. Increase to loosen the fit.
press_clip_clearance = 0.15; // [0:0.05:0.6]
// Split ends flex as the key is pressed into the recess. Zero gives solid ends.
press_clip_split_gap = 0.8; // [0:0.1:2]
// Extra width per side at each split end. Reduce if insertion is difficult.
spring_preload = 0.10; // [0:0.05:0.3]
vertical_press_clips_per_seam = 1; // [1:1:4]
horizontal_press_clips_per_section = 1; // [1:1:4]

/* [Inspection] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_inspection = false;
show_radius_report = true;
// Preview guides are excluded from all STL exports.
show_radius_report_in_model = false;
show_radius_guide_rings = false;
show_press_clip_recess_debug = false;
// Show seated hardware in the assembled preview at zero separation.
show_installed = true;
include_bosses_in_radius_report = true;
radius_report_text_size = 6; // [3:0.5:16]
radius_report_panel_offset = 30; // [5:1:150]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
piece_color_1 = "#477B77"; // 7
piece_color_2 = "#D79269"; // 7
piece_color_3 = "#739B8C"; // 7
piece_color_4 = "#E8BF88"; // 7
peg_color = "#E0BB73"; // 7
press_clip_color = "#FFF2C8"; // 7
radius_guide_ring_color = "#FFC163";
radius_report_color = "#555555";
press_recess_debug_color = "#E15D32";

/* [Resolution] */
// Circumferential resolution, rounded up to a multiple of the sector count.
$fn = 120; // [48:1:256]

/* [Hidden] */
R = radial_pieces;
N = height_pieces;
H = pot_height;
dz = H/N;
da = 360/R;
facets = ceil(max(48,$fn)/R)*R;
k = (pot_top_radius-pot_bottom_radius)/H;
tilt = atan(k);
T = profile=="custom" ? wall_thickness : profile=="strong" ? 3.2 : profile=="light" ? 1.8 : 2.4;
B = profile=="custom" ? bottom_thickness : profile=="strong" ? 4.8 : profile=="light" ? 2.4 : 3.2;
base = continuous_base && N>1 && R>1;
custom = joint_system=="custom";
classic = joint_system=="classic";
dowels = custom ? use_socket_pegs : joint_system=="hybrid" || joint_system=="dowels" || joint_system=="both";
sidepins = dowels && (custom ? use_side_pegs : joint_system!="hybrid");
keys = custom ? use_inner_press_clips : joint_system=="hybrid" || joint_system=="clips" || joint_system=="both";
sidekeys = keys && (!custom || use_vertical_seam_press_clips);
stackkeys = keys && (!custom || use_horizontal_seam_press_clips);
nlevels = N-(base?1:0);
parts = R*nlevels+(base?1:0);
function count(i) = base && i==0 ? 1 : R;
function body(z) = pot_bottom_radius+k*z;
function inside(z) = body(z)-T;
function shade(i,j) = [piece_color_1,piece_color_2,piece_color_3,piece_color_4][(i+j)%4];
extent = max(pot_top_radius+lip_width,pot_bottom_radius);
band = lip_width>0 ? min(lip_height,H-B) : 0;
ramp = lip_width>0 ? min(lip_transition_height,H-band-B) : 0;
rim = lip_width>0 && (band+ramp)>0;
bevel = rim ? min(inner_rim_bevel,lip_width,band) : 0;
hole = min(drain_hole_radius, min(inside(0),inside(B))-2);
gap = connector_clearance;
pr = connector_radius;
sr = pr+gap;
half = connector_length/2+end_clearance;
ball = min(pr,(T/2-0.35)*cos(tilt)-gap);
er = press_clip_end_radius;
L = press_clip_length;
depth = press_clip_depth;
play = press_clip_clearance;
slot = press_clip_split_gap;
neck = press_clip_neck_width;
cw = max(er,neck/2)+play;
cl = L/2+cw;
margin = max(socket_inner_skin,1.2);
skin = socket_outer_skin + extent*(1-cos(180/facets))+0.12;
vp = R==1 ? max(3,vertical_pegs_per_section*2) : vertical_pegs_per_section;
vc = R==1 ? max(3,horizontal_press_clips_per_section*3) : horizontal_press_clips_per_section;
sp = side_pegs_per_section;
sc = vertical_press_clips_per_seam;
peg_qty = (dowels ? R*(N-1)*vp : 0)+(sidepins && R>1 ? R*nlevels*sp : 0);
key_qty = (stackkeys ? R*(N-1)*vc : 0)+(sidekeys && R>1 ? R*nlevels*sc : 0);

// One list of joint datums drives the pads, female cuts and preview.
// Each entry holds [angle, height, type]. Even spacing interleaves keys and pins.
// Keys occupy distinct slots. Pins take the remaining slots, including on full rings.
function slots(n,m) = [for(j=[1:n+m]) j];
function keyslots(n,m) = m==0 ? [] : [for(j=[1:m]) round(j*(n+m+1)/(m+1))];
function pegpos(j,n,m) = [for(v=slots(n,m)) if(len(search(v,keyslots(n,m)))==0) v][j-1]/(n+m+1);
function keypos(j,n,m) = keyslots(n,m)[j-1]/(n+m+1);
function stacks(i) = [
    for(b=[i,i+1]) if(b>0 && b<N)
    for(a=[0:(base && i==0 ? R : 1)-1])
    let(p=dowels?vp:0,c=stackkeys?vc:0)
    each concat(
        p>0 ? [for(j=[1:p]) [(a+pegpos(j,p,c))*da,b*dz,"pin"]] : [],
        c>0 ? [for(j=[1:c]) [(a+keypos(j,p,c))*da,b*dz,"key"]] : [])
];
function side_z(i,f) = i==0 ? B+f*(dz-B) : (i+f)*dz;
function sides(i) = count(i)==1 ? [] : [
    for(a=[0,da]) let(p=sidepins?sp:0,c=sidekeys?sc:0)
    each concat(
        p>0 ? [for(j=[1:p]) [a,side_z(i,pegpos(j,p,c)),"side"]] : [],
        c>0 ? [for(j=[1:c]) [a,side_z(i,keypos(j,p,c)),"cross"]] : [])
];
function joints(i) = concat(stacks(i),sides(i));

// The inner and outer slopes are parallel. Floor thickness never shifts the taper.
module shell() {
    rotate_extrude($fn=facets,convexity=6)
        polygon(concat([[hole,0],[body(0),0]],
            rim ? [[body(H-band-ramp),H-band-ramp]] : [],
            band>0 ? [[body(H)+lip_width,H-band]] : [],
            [[body(H)+(rim?lip_width:0),H],[inside(H)+bevel,H]],
            bevel>0 ? [[inside(H-bevel),H-bevel]] : [],
            [[inside(B),B],[hole,B]]));
}

// Clip every pad back to the same smooth outer envelope and exact mating planes.
module envelope(i) {
    a = 360/count(i);
    big = extent*3;
    translate([0,0,i*dz]) linear_extrude(height=dz)
        if(count(i)==1) square(2*big,center=true);
        else polygon(concat([[0,0]],[for(j=[0:12]) [big*cos(a*j/12),big*sin(a*j/12)]]));
}

// The lower return tapers into the wall to avoid a flat ledge below each boss.
module pad(x0,x1,y,h) {
    d = x1-x0;
    rotate([90,0,0]) linear_extrude(height=2*y,center=true)
        polygon([[x0,-h],[x1,-h-d],[x1,h],[x0,h]]);
}
function sag(r,y) = r-sqrt(max(0,r*r-y*y));
function pin_x(z,side) = min(body(z)-T/2,
    body(z)-skin-(side ? sag(body(z)-skin,half)+sr/cos(tilt) : sr+abs(k)*half));
function face_x(z,cross) = min(inside(z)-0.6,
    body(z)-skin-(depth+0.20)/cos(tilt)-sag(body(z)-skin-abs(k)*(cross?cw:cl),cross?cl:cw));

// Print on a flat end. A short chamfer guides the dowel into either socket.
module dowel() {
    c = min(0.55,pr*0.3);
    rotate_extrude($fn=28)
        polygon([[0,0],[pr-c,0],[pr,c],[pr,connector_length-c],
                 [pr-c,connector_length],[0,connector_length]]);
}

module key_outline(cut=false) {
    p = cut ? play : 0;
    flex = !cut && slot>0 ? play+spring_preload : 0;
    r = press_clip_style=="rounded_bar" ? max(neck/2,er*0.8) : er;
    difference() {
        union() {
            square([L,2*p+(press_clip_style=="rounded_bar"?2*r:neck)],center=true);
            for(s=[-1,1]) translate([s*L/2,0]) scale([1,(r+p+flex)/(r+p)])
                circle(r=r+p,$fn=32);
        }
        if(!cut && slot>0)
            for(s=[-1,1]) translate([s*(L/2+0.5),0])
                square([2*r+1.5,slot],center=true);
    }
}
module key() { linear_extrude(height=depth) key_outline(); }

module feature(e,op) {
    z=e[1]; kind=e[2];
    side=kind=="side"; cross=kind=="cross";
    rotate([0,0,e[0]]) translate([0,0,z])
        if(kind=="pin" || side) {
            x=pin_x(z,side);
            h=(side?sr:half)+margin;
            if(op=="pad" && x-sr-socket_inner_skin<inside(z)+abs(k)*h)
                pad(x-sr-socket_inner_skin,inside(z)+abs(k)*h+0.75,(side?half:sr)+margin,h);
            if(op=="part")
                color(peg_color) translate([x,0,0]) rotate([side?90:0,0,0])
                    translate([0,0,-connector_length/2]) dowel();
            if(op=="cut")
                translate([x,0,0]) rotate([side?90:0,0,0])
                    cylinder(r=sr,h=2*half,center=true,$fn=28);
        } else {
            x=face_x(z,cross);
            translate([x,0,0]) rotate([0,tilt,0])
                if(op=="pad")
                    pad(0,(inside(z)-x)*cos(tilt)+0.75,(cross?cl:cw)+margin,(cross?cw:cl)+margin);
                else rotate([0,90,0]) rotate([0,0,cross?90:0])
                    if(op=="part") color(press_clip_color) key();
                    else translate([0,0,-1]) linear_extrude(height=depth+1.2) key_outline(true);
        }
}

// Integral alignment balls belong to the outgoing side and upper face only.
module spheres(i,receive) {
    if(count(i)>1)
        for(j=[1:sp]) let(z=(i+j/(sp+1))*dz)
            rotate([0,0,receive?0:da]) translate([body(z)-T/2,0,z])
                sphere(r=ball+(receive?gap:0),$fn=24);
    b=i+(receive?0:1);
    if(b>0 && b<N)
        for(a=[0:(base && i==0?R:1)-1], j=[1:vp])
            rotate([0,0,(a+j/(vp+1))*da]) translate([body(b*dz)-T/2,0,b*dz])
                sphere(r=ball+(receive?gap:0),$fn=24);
}

module master(i) {
    events=joints(i);
    difference() {
        union() {
            intersection() { shell(); envelope(i); }
            if(len(events)>0)
                intersection() {
                    union() { for(e=events) feature(e,"pad"); }
                    envelope(i);
                    cylinder(r1=body(0)-0.25,r2=body(H)-0.25,h=H,$fn=facets);
                }
            if(classic) spheres(i,false);
        }
        for(e=events) feature(e,"cut");
        if(classic) spheres(i,true);
    }
}

module section(i,j,spread=0) {
    a=360/count(i);
    r=count(i)>1?spread:0;
    translate([r*cos((j+0.5)*a),r*sin((j+0.5)*a),i*spread])
        rotate([0,0,j*a]) color(shade(i,j)) master(i);
}
module printable(i,j) {
    translate([0,0,-i*dz]) rotate([0,0,-(j+0.5)*360/count(i)]) section(i,j);
}
module set_of(n,pins) {
    cols=ceil(sqrt(n));
    if(n>0) for(j=[0:n-1])
        translate([(j%cols)*(pins?2*pr+5:2*cl+5),floor(j/cols)*(pins?2*pr+5:2*cw+6),0])
            if(pins) color(peg_color) dowel();
            else color(press_clip_color) key();
}
module hardware(all=false) {
    if(all || show_loose_pegs) set_of(peg_qty,true);
    if(all || show_press_clips)
        translate([cl,ceil(sqrt(peg_qty))*(2*pr+5)+cw+8,0]) set_of(key_qty,false);
}
module layout(unique) {
    pitch=2*(extent+pr+5);
    cols=ceil(sqrt(unique?N:parts));
    for(i=[0:N-1], j=[0:(unique?1:count(i))-1])
        let(id=unique?i:i*R+j-(base && i>0?R-1:0))
            translate([(id%cols)*pitch,floor(id/cols)*pitch,0]) printable(i,j);
    if(!unique) translate([0,ceil(parts/cols)*pitch,0]) hardware(true);
}
module installed() {
    // Each joint is emitted once, from its upper or counterclockwise neighbour.
    for(i=[0:N-1],j=[0:count(i)-1]) rotate([0,0,j*da]) {
        for(e=stacks(i)) if(e[1]==i*dz) feature(e,"part");
        for(e=sides(i)) if(e[0]==0) feature(e,"part");
    }
}
module recesses() {
    for(i=[0:N-1],j=[0:count(i)-1]) rotate([0,0,j*da])
        for(e=joints(i)) if(e[2]=="key" || e[2]=="cross") feature(e,"cut");
}

function setback(e) = e[2]=="pin" || e[2]=="side" ?
    body(e[1])-pin_x(e[1],e[2]=="side")+sr+socket_inner_skin+abs(k)*((e[2]=="side"?sr:half)+margin)
    : body(e[1])-face_x(e[1],e[2]=="cross");
allowance = include_bosses_in_radius_report ?
    max(concat([T],[for(i=[0:N-1],e=joints(i)) setback(e)])) : T;
function usable(z) = floor((body(z)*cos(180/facets)-allowance)*10)/10;
module guides() {
    if(show_radius_guide_rings) for(z=[B,H])
        color(radius_guide_ring_color) translate([0,0,z])
            rotate_extrude($fn=facets) translate([usable(z),0]) square([0.45,0.5]);
    if(show_radius_report_in_model)
        color(radius_report_color) translate([extent+radius_report_panel_offset,0,H/2])
            rotate([90,0,90]) linear_extrude(0.5)
                text(str("Clear R  ",usable(B)," / ",usable(H)," mm"),size=radius_report_text_size);
    if(show_press_clip_recess_debug) color(press_recess_debug_color) recesses();
}

assert(B<dz && T+3<min(body(0),body(H)), "Reduce floor or wall thickness, or use fewer levels.");
assert(!classic || ball>0.3, "Integral pegs require a thicker wall or less clearance.");
assert(!dowels || N==1 || half+margin < min(dz-B,dz/2), "Dowel sockets require taller levels or shorter dowels.");
assert(key_qty==0 || (L>2*er+2 && neck>slot+1 && slot<er && (slot==0 || slot>2*spring_preload)),
    "Check clip length, split and neck width.");
assert(!stackkeys || N<2 || cl+margin<dz/2, "Use shorter clips or fewer levels.");
// Fail before producing holes that break through an edge or another socket.
min_r = min(inside(0),inside(H))-max(0,allowance-T);
side_count = (sidekeys?sc:0)+(sidepins?sp:0);
stack_count = (stackkeys?vc:0)+(dowels?vp:0);
side_pitch = (dz-(base?0:B))/(side_count+1);
stack_pitch = 2*(min(body(dz),body(H-dz))-allowance)*sin(da/(stack_count+1)/2);
assert(key_qty+peg_qty==0 || min_r>0, "Reduce connector size or increase pot radius.");
assert(R==1 || !sidekeys || cl+margin<min_r*sin(da/2), "Use fewer sectors or shorter side clips.");
assert(R==1 || !sidepins || half+margin<min_r*sin(da/2), "Use fewer sectors or shorter dowels.");
assert(R==1 || side_count==0 || side_pitch > max(sidekeys?cw:0,sidepins?sr:0)+margin+
       (side_count>1 ? max(sidekeys?cw:0,sidepins?sr:0):0),
       "Use fewer side connectors or taller levels.");
assert(N==1 || stack_count==0 || stack_pitch > 2*(max(stackkeys?cw:0,dowels?sr:0)+margin),
       "Use fewer sectors or fewer connectors per sector.");
assert(N==1 || R==1 || stack_count==0 || side_count==0 ||
       stack_pitch > max(sidepins?half:0,sidekeys?cl:0)+max(stackkeys?cw:0,dowels?sr:0)+2*margin ||
       side_pitch > max(stackkeys?cl:0,dowels?half:0)+max(sidekeys?cw:0,sidepins?sr:0)+2*margin,
       "Corner joints are too close. Reduce connector counts or use taller levels.");
if(show_radius_report) {
    echo("Radial wall, normal wall and floor (mm)",T,T*cos(tilt),B);
    echo("Outside diameter at foot, top and lip (mm)",2*body(0),2*body(H),2*(body(H)+(rim?lip_width:0)));
    echo("Clear radii at floor and top (conservative, mm)",usable(B),usable(H));
    echo("Sections per level, bottom first",[for(i=[0:N-1]) count(i)]);
    echo("Sections, loose dowels, clips",parts,peg_qty,key_qty);
    if(hole<drain_hole_radius) echo("Drain limited to radius (mm)",hole);
    if(classic) echo("Integral ball diameter (mm)",2*ball);
}
if(display_mode=="print_layout") layout(false);
else if(display_mode=="unique") layout(true);
else if(display_mode=="single_piece") {
    i=max(0,min(single_piece_height_index,N-1));
    printable(i,max(0,min(single_piece_radial_index,count(i)-1)));
}
else if(display_mode=="pegs_only") set_of(peg_qty,true);
else if(display_mode=="press_clips_only") set_of(key_qty,false);
else if(display_mode=="peg") dowel();
else if(display_mode=="clip") key();
else if(display_mode=="press_recesses_only") recesses();
else if(display_mode=="section") {
    difference() {
        union() { for(i=[0:N-1],j=[0:count(i)-1]) section(i,j); }
        translate([-2*extent,-2*extent,-1]) cube([4*extent,2*extent,H+2]);
    }
} else {
    for(i=[0:N-1],j=[0:count(i)-1]) section(i,j,explode_distance);
    translate([extent+explode_distance+15,0,0]) hardware();
    if($preview && show_installed && explode_distance==0) installed();
    if($preview) %guides();
}

// Parameter guides for the preview. Each card groups controls for one feature.
// A card without a leader refers to the view or to an unavailable feature.
function _pg_x(p,t)=[p.x,p.y*cos(t)-p.z*sin(t),p.y*sin(t)+p.z*cos(t)];
function _pg_y(p,t)=[p.x*cos(t)+p.z*sin(t),p.y,p.z*cos(t)-p.x*sin(t)];
function _pg_z(p,t)=[p.x*cos(t)-p.y*sin(t),p.x*sin(t)+p.y*cos(t),p.z];
function _pg_screen(p)=_pg_x(_pg_y(_pg_z(p,-$vpr.z),-$vpr.y),-$vpr.x);
function _pg_rot(p,v)=_pg_z(_pg_y(_pg_x(p,v.x),v.y),v.z);
function _pg_clip(s,n=38)=len(s)<=n?s:str(_pg_clip_tail(s,n-3),"...");
function _pg_clip_tail(s,n)=n<1?"":str(_pg_clip_tail(s,n-1),s[n-1]);
function _pg_line(name,v)=str(name,"  ",_pg_clip(str(v),max(9,43-len(name))));
function _pg_h(card)=2.8+1.79*len(card[2]);
function _pg_sum(a,i=0)=i==len(a)?0:a[i]+_pg_sum(a,i+1);
function _pg_yp(c,mid)=is_undef(c[0])?mid:_pg_screen(c[0]).y;
module _pg_draw(c,side,at,sz){
    hue=["#126987","#873E83","#1E7761","#B54425","#39509A","#9C395D","#675028"][c[3]%7];
    lines=c[2];
    w=(max([for(t=concat([c[1]],lines)) len(t)])*.88+2.25)*sz;
    h=(_pg_h(c)-.52)*sz;
    translate(at) {
        color("#F3F7FC") translate([side<0?-w:0,-h/2,0]) cube([w,h,.08*sz]);
        color(hue) translate([side<0?-.3*sz:0,-h/2,.08*sz]) cube([.3*sz,h,.10*sz]);
        for(i=[-1:len(lines)-1])
            color(i<0?hue:"#112D44")
                translate([side*.87*sz,h/2-sz*(1.16+(i+1)*1.79),.13*sz])
                    linear_extrude(.09*sz)
                        text(i<0?c[1]:lines[i],size=sz,font="Liberation Mono:style=Bold",
                            halign=side<0?"right":"left",valign="center",$fn=10);
    }
    if(!is_undef(c[0])){
        p=_pg_screen(c[0]);
        tip=p+[0,0,.62*sz];
        src=at+[0,0,.13*sz]; v=tip-src;
        az=atan2(v.y,v.x); el=atan2(v.z,norm([v.x,v.y]));
        color(hue) translate(p) cylinder(h=.62*sz,r=.09*sz,$fn=8);
        for(edge=[1,0]) color(edge?"#FFFFFF":hue) translate([0,0,-edge*.18*sz]){
            translate(src) rotate([0,90-el,az]) cylinder(h=norm(v),r=(edge?.16:.09)*sz,$fn=8);
            translate(tip) rotate([0,-el,az]) scale(edge?[1.17,1.34,1]:[1,1,1])
                linear_extrude(.14*sz) polygon([[0,0],[-1.45*sz,.54*sz],[-1.45*sz,-.54*sz]]);
        }
    }
}
module _pg_layout(cards,lo,hi){
    pts=concat([for(x=[lo.x,hi.x],y=[lo.y,hi.y],z=[lo.z,hi.z]) _pg_screen([x,y,z])],
               [for(c=cards) if(!is_undef(c[0])) _pg_screen(c[0])]);
    x0=min([for(p=pts)p.x]); x1=max([for(p=pts)p.x]);
    y0=min([for(p=pts)p.y]); y1=max([for(p=pts)p.y]); ym=(y0+y1)/2;
    sz=max(.08,max(x1-x0,y1-y0)*.023);
    front=max([for(p=pts)p.z])+sz;
    for(side=[-1,1]){
        col=[for(i=[0:len(cards)-1]) let(q=cards[i][0])
             if(is_undef(q)?(i%2==0?1:-1)==side:(_pg_screen(q).x<(x0+x1)/2?-1:1)==side) cards[i]];
        total=_pg_sum([for(c=col)_pg_h(c)])*sz;
        space=max(0,y1-y0-total);
        if(len(col)) for(i=[0:len(col)-1]){
            y=_pg_yp(col[i],ym);
            before=_pg_sum([for(j=[0:len(col)-1]) let(yj=_pg_yp(col[j],ym))
                if(yj<y || (yj==y && j<i)) _pg_h(col[j])]);
            cy=ym-total/2+(before+_pg_h(col[i])/2)*sz+space*(y-ym)/max(.001,y1-y0);
            rotate($vpr) _pg_draw(col[i],side,[side<0?x0-3.5*sz:x1+3.5*sz,cy,front],sz);
        }
    }
}
module _pg_annotations(){
    _r=max(pot_bottom_radius,pot_top_radius)+lip_width+explode_distance;
        _show=display_mode=="assembled" || display_mode=="section" || display_mode=="exploded";
        _mid=(pot_top_radius+pot_bottom_radius)/2; _h=pot_height/2;
    _pg_loc0=_show && radial_pieces>1?[_mid,0,_h]:undef;
    _pg_loc1=_show && height_pieces>1?[0,_mid,pot_height/height_pieces]:undef;
    _pg_loc2=_show?[pot_bottom_radius,0,0]:undef;
    _pg_loc3=_show?[-pot_top_radius,0,pot_height]:undef;
    _pg_loc4=_show?[drain_hole_radius,0,bottom_thickness]:undef;
    _pg_loc5=_show?[0,_mid,_h]:undef;
    _pg_loc6=_show && use_inner_press_clips?[_mid-wall_thickness,0,_h]:undef;
    _pg_cards=[
        if(Labels_quick_setup) [undef,"Quick setup",[
            _pg_line("joint_system",joint_system),
            _pg_line("profile",profile)],0],
        if(Labels_quick_setup) [_pg_loc0,"Side seam",[
            _pg_line("radial_pieces",radial_pieces)],0],
        if(Labels_quick_setup) [_pg_loc1,"Horizontal seam",[
            _pg_line("height_pieces",height_pieces)],0],
        if(Labels_quick_setup) [_pg_loc2,"Bottom",[
            _pg_line("continuous_base",continuous_base),
            _pg_line("pot_bottom_radius",pot_bottom_radius)],0],
        if(Labels_quick_setup) [_pg_loc3,"Rim",[
            _pg_line("pot_top_radius",pot_top_radius),
            _pg_line("pot_height",pot_height)],0],
        if(Labels_quick_setup) [_pg_loc4,"Drain",[
            _pg_line("drain_hole_radius",drain_hole_radius)],0],
        if(Labels_view_and_export) [undef,"View and export",[
            _pg_line("display_mode",display_mode),
            _pg_line("explode_distance",explode_distance),
            _pg_line("single_piece_height_index",single_piece_height_index)],1],
        if(Labels_view_and_export) [_pg_loc0,"Side seam",[
            _pg_line("single_piece_radial_index",single_piece_radial_index)],1],
        if(Labels_view_and_export) [_pg_loc1,"Horizontal seam",[
            _pg_line("show_loose_pegs",show_loose_pegs)],1],
        if(Labels_view_and_export) [_pg_loc3,"Rim",[
            _pg_line("show_press_clips",show_press_clips)],1],
        if(Labels_custom_thickness_and_rim) [_pg_loc5,"Wall",[
            _pg_line("wall_thickness",wall_thickness)],2],
        if(Labels_custom_thickness_and_rim) [_pg_loc2,"Bottom",[
            _pg_line("bottom_thickness",bottom_thickness)],2],
        if(Labels_custom_thickness_and_rim) [_pg_loc3,"Rim",[
            _pg_line("lip_width",lip_width),
            _pg_line("lip_height",lip_height),
            _pg_line("lip_transition_height",lip_transition_height),
            _pg_line("inner_rim_bevel",inner_rim_bevel)],2],
        if(Labels_custom_connectors) [_pg_loc1,"Horizontal seam",[
            _pg_line("use_socket_pegs",use_socket_pegs),
            _pg_line("use_side_pegs",use_side_pegs)],3],
        if(Labels_custom_connectors) [_pg_loc3,"Rim",[
            _pg_line("use_inner_press_clips",use_inner_press_clips),
            _pg_line("use_vertical_seam_press_clips",use_vertical_seam_press_clips),
            _pg_line("use_horizontal_seam_press_clips",use_horizontal_seam_press_clips)],3],
        if(Labels_dowels_and_integral_pegs) [_pg_loc1,"Dowels and integral pegs",[
            _pg_line("connector_radius",connector_radius),
            _pg_line("connector_length",connector_length),
            _pg_line("connector_clearance",connector_clearance),
            _pg_line("end_clearance",end_clearance),
            _pg_line("vertical_pegs_per_section",vertical_pegs_per_section),
            _pg_line("side_pegs_per_section",side_pegs_per_section),
            _pg_line("socket_outer_skin",socket_outer_skin)],4],
        if(Labels_dowels_and_integral_pegs) [undef,"Dowels and integral pegs +",[
            _pg_line("socket_inner_skin",socket_inner_skin)],4],
        if(Labels_press_clips) [_pg_loc3,"Rim",[
            _pg_line("press_clip_style",press_clip_style),
            _pg_line("press_clip_length",press_clip_length),
            _pg_line("press_clip_end_radius",press_clip_end_radius),
            _pg_line("press_clip_neck_width",press_clip_neck_width),
            _pg_line("press_clip_depth",press_clip_depth),
            _pg_line("press_clip_clearance",press_clip_clearance),
            _pg_line("press_clip_split_gap",press_clip_split_gap)],5],
        if(Labels_press_clips) [undef,"Rim +",[
            _pg_line("vertical_press_clips_per_seam",vertical_press_clips_per_seam),
            _pg_line("horizontal_press_clips_per_section",horizontal_press_clips_per_section)],5],
        if(Labels_press_clips) [_pg_loc6,"Press clip",[
            _pg_line("spring_preload",spring_preload)],5],
        if(Labels_inspection) [undef,"Inspection",[
            _pg_line("show_radius_report",show_radius_report),
            _pg_line("show_radius_report_in_model",show_radius_report_in_model),
            _pg_line("show_radius_guide_rings",show_radius_guide_rings),
            _pg_line("show_installed",show_installed),
            _pg_line("radius_report_text_size",radius_report_text_size),
            _pg_line("radius_report_panel_offset",radius_report_panel_offset)],6],
        if(Labels_inspection) [_pg_loc3,"Rim",[
            _pg_line("show_press_clip_recess_debug",show_press_clip_recess_debug)],6],
        if(Labels_inspection) [_pg_loc1,"Horizontal seam",[
            _pg_line("include_bosses_in_radius_report",include_bosses_in_radius_report)],6],
        if(Labels_color) [_pg_loc5,"Wall",[
            _pg_line("piece_color_1",piece_color_1),
            _pg_line("piece_color_2",piece_color_2),
            _pg_line("piece_color_3",piece_color_3),
            _pg_line("piece_color_4",piece_color_4)],7],
        if(Labels_color) [_pg_loc1,"Horizontal seam",[
            _pg_line("peg_color",peg_color)],7],
        if(Labels_color) [_pg_loc3,"Rim",[
            _pg_line("press_clip_color",press_clip_color)],7],
        if(Labels_color) [undef,"Color",[
            _pg_line("radius_guide_ring_color",radius_guide_ring_color),
            _pg_line("radius_report_color",radius_report_color)],7],
        if(Labels_color) [_pg_loc6,"Press clip",[
            _pg_line("press_recess_debug_color",press_recess_debug_color)],7]
    ];
    _pg_layout(_pg_cards,[-_r,-_r,0],[_r,_r,pot_height]);
}
if($preview && (Labels_quick_setup ||
    Labels_view_and_export ||
    Labels_custom_thickness_and_rim ||
    Labels_custom_connectors ||
    Labels_dowels_and_integral_pegs ||
    Labels_press_clips ||
    Labels_inspection ||
    Labels_color)) _pg_annotations();
