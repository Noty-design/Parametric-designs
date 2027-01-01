/* ==========================================================================

   Parametric Modular Snap-Fit Cylindrical Hinge (D)
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   DESCRIPTION
   -----------
   Reusable cylindrical snap-fit hinge with a shaft supported at both ends.
   The cube body is optional. without it the male and female carriers can be 
   used to mount to other models. Just export as STL and assamble with the 
   other model in the slicer. 

   COORDINATES AND UNITS
   ---------------------
   Dimensions in millimetres; angles in degrees. In Array mode, the shaft
   runs along local Y. The Five Sides cube is centred at the origin:
   Front +X, Back -X, Left +Y, Right -Y and Top +Z.
   ========================================================================== */

/* [Layout] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_layout = false;
// Configure individual faces with Five Sides or repeat hinges along an Array.
layout_mode = "Five Sides"; // [Five Sides, Array]
// Choose Custom to set each face independently in Five Sides mode.
all_sides = "Custom"; // [Custom, None, Male, Female]

/* [Connections (Five Sides)] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_connections_five_sides = false;
// Custom only. Choose a shaft, a socket or no connector on the front face.
front = "female"; // [none:None, male:Shaft, female:Socket]
// Custom only. Choose a shaft, a socket or no connector on the back face.
back = "male"; // [none:None, male:Shaft, female:Socket]
// Custom only. Choose a shaft, a socket or no connector on the left face.
left = "male"; // [none:None, male:Shaft, female:Socket]
// Custom only. Choose a shaft, a socket or no connector on the right face.
right = "none"; // [none:None, male:Shaft, female:Socket]
// Custom only. Choose a shaft, a socket or no connector on the top face.
top = "none"; // [none:None, male:Shaft, female:Socket]

/* [Hinge configuration] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_hinge_configuration = false;
// Array view/export choice. Five Sides displays the selected face ports.
view_mode = "Assembly"; // [Male, Female, Assembly, Print Male, Print Female]
// Axis for the array and side connectors. The top axis stays horizontal.
hinge_axis = "Horizontal"; // [Horizontal, Vertical]
// Array only. Use separate pins or a single shaft across the stations.
shaft_mode = "Separate"; // [Separate, Continuous]
// Include a cube on the carrier or export just the mounting features.
include_cube_body = true;

/* [Station distribution] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_station_distribution = false;
// Width in mm along the shaft of each station or face connector.
link_width = 10; // [6:0.5:40]
// Number of stations, in Array mode only.
link_count = 5; // [1:1:30]
// Array only. Outside span in mm across all stations. Leave space between neighbours.
total_width = 200; // [0:1:400]

/* [Joint dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_joint_dimensions = false;
// Pin radius in mm. The socket mouth must be narrower than the pin diameter.
shaft_radius = 2.6; // [1.5:0.1:6]
// Outer bearing radius in mm. Allow the shaft radius, positive clearance and over 1.1 mm of wall.
socket_outer_radius = 4.8; // [3.5:0.1:10]
// Half the opening in mm. Keep more than 0.20 mm below the shaft radius.
mouth_half_width = 2.32; // [1:0.01:5]
// Thickness of each outer male supporting arm along the shaft.
fork_arm_thickness = 1.1; // [0.8:0.1:3]
// Gap between fork inner faces and the female bearing ends.
axial_end_gap = 0.2; // [0.1:0.05:0.6]
// Outer fork boss radius provides axial end retention.
fork_end_radius = 3.6; // [2.5:0.1:8]
// Spacing measured radially between shaft and socket bore.
joint_fit = "Loose"; // [Firm, Loose, Very Loose]

/* [Mount and optional cube] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_mount_and_optional_cube = false;
// Distance in mm from the mount. Allow the outer socket radius plus at least 1.6 mm.
mount_offset = 7.2; // 0.01
// Thickness of the carrier bar in mm.
mount_bar_thickness = 2.4; // 0.01
// Height of the carrier bar in mm.
mount_bar_height = 6.5; // 0.1
// Length of the optional body in mm. Link width sets the other horizontal dimension.
cube_length = 12; // 0.1
// Height of the optional cube in mm.
cube_height = 7; // 0.1
// Used only by the Array Assembly preview. Rotates around the shaft.
assembly_angle = 0; // [-90:5:90]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
male_color = "#4682B4";
female_color = "#F4A640";
body_color = "#9AB8CD";

/* [Resolution] */
// Segment count for circular faces. Reduce for faster editing.
resolution = 64; // [32:16:128]

/* [Hidden] */
$fn = resolution;

/* [Hidden] */
eps = 0.02;
function radial_gap(fit) =
    fit == "Firm" ? -0.02 :
    fit == "Loose" ? 0.16 :
    fit == "Very Loose" ? 0.32 : undef;
radial_clearance = radial_gap(joint_fit);
function bearing_start() = fork_arm_thickness + axial_end_gap;
function bearing_width() = link_width-2*bearing_start();

assert(!is_undef(radial_clearance), "Joint fit must be Firm/Loose/Very Loose.");
assert(hinge_axis=="Horizontal" || hinge_axis=="Vertical");
assert(layout_mode=="Array" || layout_mode=="Five Sides", "Choose Array or Five Sides.");
assert(all_sides=="Custom" || all_sides=="None" || all_sides=="Male" || all_sides=="Female");
function valid_side(v) = v=="none" || v=="male" || v=="female";
assert(valid_side(front) && valid_side(back) && valid_side(left) && valid_side(right) && valid_side(top));
assert(shaft_mode=="Separate" || shaft_mode=="Continuous");
assert(link_count>=1 && link_count<=30 && floor(link_count)==link_count);
assert(link_width>=6 && bearing_width()>=3, "Increase link_width for the bearing.");
assert(total_width>=0);
assert(layout_mode!="Array" || link_count==1 ||
  total_width>=link_count*link_width+(link_count-1)*0.5,
  "Total Width must fit all stations plus >= 0.5 mm between neighbours.");
assert(shaft_radius>1);
assert(socket_outer_radius>shaft_radius + max(radial_clearance,0) + 1.1);
assert(mouth_half_width<shaft_radius-0.20 && mouth_half_width>0,
  "C-mouth must be narrower than shaft radius.");
assert(fork_end_radius > shaft_radius+max(radial_clearance,0)+0.4);
assert(fork_end_radius < socket_outer_radius-0.5);
assert(fork_arm_thickness>=0.8 && axial_end_gap>=0.1);
assert(mount_offset>=socket_outer_radius+1.6,
  "Mount bar must clear the C-bearing.");
assert(cube_length>2 && cube_height>=4 && mount_bar_height>=4);
assert(abs(assembly_angle)<=90);

// Orient Y shaft along Z when the vertical variant is selected.
module assembled_pose() {
  if(hinge_axis=="Vertical") rotate([90,0,0]) children();
  else children();
}

// Centred cylinders oriented along the hinge (Y) axis.
module y_cylinder(r,length,cy=0) {
  translate([0,cy,0]) rotate([90,0,0]) cylinder(r=r,h=length,center=true);
}

// A stand-alone male mounting rail; always connects both end supports.
module male_rail(cy) {
  translate([-mount_offset,cy,0])
    cube([mount_bar_thickness,link_width,mount_bar_height],center=true);
}

// End support at each station endpoint: the arc-shaped end boss and
// short radial arm are joined by a solid hull; no central neck exists.
module male_fork_arm(cy) {
  hull() {
    translate([-mount_offset,cy,0])
      cube([mount_bar_thickness, fork_arm_thickness, mount_bar_height],center=true);
    y_cylinder(fork_end_radius,fork_arm_thickness,cy);
  }
}

module male_fork_station(cy, with_cube=include_cube_body) {
  male_rail(cy);
  male_fork_arm(cy-link_width/2+fork_arm_thickness/2);
  male_fork_arm(cy+link_width/2-fork_arm_thickness/2);
  if(shaft_mode=="Separate")
    y_cylinder(shaft_radius,link_width,cy);
  if(with_cube)
    translate([-mount_offset-mount_bar_thickness/2-cube_length/2+0.1,cy,0])
      cube([cube_length,link_width,cube_height],center=true);
}

// Continuous spindle covers Y=0 through Y=total_width for multiple
// stations. For a single station it spans just link_width (Y=0..link_width).
// n=1 is also used to create one independent port on a selected face.
module D_male_array(with_cube=include_cube_body, n=link_count, span=total_width) {
  len_y = n==1 ? link_width : span;
  color(male_color) union() {
    if(shaft_mode=="Continuous")
      y_cylinder(shaft_radius,len_y,len_y/2);
    for(i=[0:n-1])
      male_fork_station(link_width/2 + (n==1 ? 0 : i*(span-link_width)/(n-1)),with_cube);
  }
}

// Female slit goes to X<0, toward the male mounting rail.
module female_bearing(cy) {
  translate([0,cy,0])
    difference() {
      y_cylinder(socket_outer_radius,bearing_width());
      y_cylinder(shaft_radius+radial_clearance,bearing_width()+2*eps);
      // Open C-shaped throat, flared toward -X. A uniform mouth between
      // the two lips avoids a central male neck cutting into rotation.
      rotate([90,0,0])
        linear_extrude(height=bearing_width()+2*eps,center=true)
          polygon(points=[
            [-socket_outer_radius-2.0,-socket_outer_radius-0.8],
            [-socket_outer_radius+0.3,-socket_outer_radius-0.3],
            [-shaft_radius*0.65,-mouth_half_width],
            [0.30,-mouth_half_width],
            [0.30,mouth_half_width],
            [-shaft_radius*0.65,mouth_half_width],
            [-socket_outer_radius+0.3,socket_outer_radius+0.3],
            [-socket_outer_radius-2.0,socket_outer_radius+0.8]
          ]);
    }
}

module female_mount(cy, with_cube=include_cube_body) {
  // The full-width mounting rail makes the socket usable without a cube.
  translate([mount_offset,cy,0])
    cube([mount_bar_thickness,link_width,mount_bar_height],center=true);
  // One centred web supports the open socket behind its bore. The web
  // is separated from the running surface of the cylindrical axle.
  hull() {
    translate([mount_offset,cy,0])
      cube([mount_bar_thickness,bearing_width(),mount_bar_height],center=true);
    translate([socket_outer_radius-0.35,cy,0])
      cube([0.9,bearing_width(),3.0],center=true);
  }
  if(with_cube)
    translate([mount_offset+mount_bar_thickness/2+cube_length/2-0.1,cy,0])
      cube([cube_length,link_width,cube_height],center=true);
}

module D_female_array(with_cube=include_cube_body, n=link_count, span=total_width) {
  color(female_color) union() {
    for(i=[0:n-1]) {
      cy=link_width/2 + (n==1 ? 0 : i*(span-link_width)/(n-1));
      female_bearing(cy);
      female_mount(cy,with_cube);
    }
  }
}

// For assemblies the two separately printable parts are OVERLAID around
// the same shaft and must not be exported as a single fused STL.
module D_assembly() {
  D_male_array();
  rotate([0,assembly_angle,0]) D_female_array();
}

// Print pose: station/shaft Y=0 maps to build-plate Z=0;
// the far outer face maps to Z=total_width (or link_width for one station).
module upright_print_pose() {
  rotate([90,0,0]) children();
}

// Face index order: Front (+X), Back (-X), Left (+Y), Right (-Y), Top (+Z).
function selected_side(i) =
  all_sides == "Male" ? "male" :
  all_sides == "Female" ? "female" :
  all_sides == "None" ? "none" :
  [front,back,left,right,top][i];

// Each canonical connector shaft runs along local +Y. For a female port
// we turn its mounting rail (originally on +X) toward the cube (-X);
// this also turns the female snap mouth outward (+X).
module port_geometry(kind, vertical=false) {
  if (kind=="male") {
    if(vertical)
      rotate([90,0,0]) translate([0,-link_width/2,0])
        D_male_array(with_cube=false,n=1,span=link_width);
    else
      translate([0,-link_width/2,0])
        D_male_array(with_cube=false,n=1,span=link_width);
  } else if(kind=="female") {
    if(vertical)
      rotate([90,0,0]) rotate([0,0,180]) translate([0,-link_width/2,0])
        D_female_array(with_cube=false,n=1,span=link_width);
    else
      rotate([0,0,180]) translate([0,-link_width/2,0])
        D_female_array(with_cube=false,n=1,span=link_width);
  }
}

// Horizontal placement yaw makes local +X point outward from each side.
// Local Y is the tangential hinge axis. The 0.60 overlap into the host
// body avoids coplanar-only contact between mounting rails and cube.
module placed_side_port(i,kind) {
  yaw = [0,180,90,-90][i];
  face = i < 2 ? cube_length/2 : link_width/2;
  rotate([0,0,yaw])
    translate([face+mount_offset-0.60,0,0])
      port_geometry(kind,hinge_axis=="Vertical");
}

// Top: +X maps to +Z. Use a horizontal shaft even when lateral ports use
// vertical axes: a +Z-oriented pin would act as a swivel, not a bend hinge.
module placed_top_port(kind) {
  rotate([0,-90,0])
    translate([cube_height/2+mount_offset-0.60,0,0])
      port_geometry(kind,false);
}

// Build one optional central cube and whichever of the five ports are on.
// Without the cube, ports remain separate mounting features. Fuse them to
// another solid before exporting a single combined printable body.
module D_five_side() {
  union() {
    if(include_cube_body)
      color(body_color) cube([cube_length,link_width,cube_height],center=true);
    for(i=[0:3])
      if(selected_side(i)!="none") placed_side_port(i,selected_side(i));
    if(selected_side(4)!="none") placed_top_port(selected_side(4));
  }
}

if(layout_mode=="Five Sides")
  D_five_side();
else if(view_mode=="Male")
  assembled_pose() D_male_array();
else if(view_mode=="Female")
  assembled_pose() D_female_array();
else if(view_mode=="Assembly")
  assembled_pose() D_assembly();
else if(view_mode=="Print Male")
  upright_print_pose() D_male_array();
else if(view_mode=="Print Female")
  upright_print_pose() D_female_array();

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
    _single=layout_mode=="Five Sides"; _r=_single?max(cube_length,link_width)+mount_offset:total_width/2;
        _xc=cube_length/2+mount_offset-.6; _yc=link_width/2+mount_offset-.6; _zc=0; _top=cube_height/2+mount_offset-.6; _z=cube_height/2;
    _pg_loc0=_single && selected_side(0)!="none"?[_xc,0,_zc]:undef;
    _pg_loc1=_single && selected_side(1)!="none"?[-_xc,0,_zc]:undef;
    _pg_loc2=_single && selected_side(2)!="none"?[0,_yc,_zc]:undef;
    _pg_loc3=_single && selected_side(3)!="none"?[0,-_yc,_zc]:undef;
    _pg_loc4=_single && selected_side(4)!="none"?[0,0,_top]:undef;
    _pg_loc5=_single?(front!="none"?[_xc,0,_zc]:left!="none"?[0,_yc,_zc]:back!="none"?[-_xc,0,_zc]:right!="none"?[0,-_yc,_zc]:top!="none"?[0,0,_top]:undef):undef;
    _pg_loc6=_single?[0,0,_z]:undef;
    _pg_cards=[
        if(Labels_layout) [undef,"Layout",[
            _pg_line("layout_mode",layout_mode),
            _pg_line("all_sides",all_sides)],0],
        if(Labels_connections_five_sides) [_pg_loc0,"Front",[
            _pg_line("front",front)],1],
        if(Labels_connections_five_sides) [_pg_loc1,"Back",[
            _pg_line("back",back)],1],
        if(Labels_connections_five_sides) [_pg_loc2,"Left",[
            _pg_line("left",left)],1],
        if(Labels_connections_five_sides) [_pg_loc3,"Right",[
            _pg_line("right",right)],1],
        if(Labels_connections_five_sides) [_pg_loc4,"Top",[
            _pg_line("top",top)],1],
        if(Labels_hinge_configuration) [undef,"Hinge configuration",[
            _pg_line("view_mode",view_mode)],2],
        if(Labels_hinge_configuration) [_pg_loc5,"Connector",[
            _pg_line("hinge_axis",hinge_axis),
            _pg_line("shaft_mode",shaft_mode)],2],
        if(Labels_hinge_configuration) [_pg_loc6,"Body",[
            _pg_line("include_cube_body",include_cube_body)],2],
        if(Labels_station_distribution) [_pg_loc6,"Body",[
            _pg_line("link_width",link_width)],3],
        if(Labels_station_distribution) [undef,"Station distribution",[
            _pg_line("link_count",link_count),
            _pg_line("total_width",total_width)],3],
        if(Labels_joint_dimensions) [_pg_loc5,"Joint dimensions",[
            _pg_line("shaft_radius",shaft_radius),
            _pg_line("socket_outer_radius",socket_outer_radius),
            _pg_line("mouth_half_width",mouth_half_width),
            _pg_line("fork_arm_thickness",fork_arm_thickness),
            _pg_line("axial_end_gap",axial_end_gap),
            _pg_line("fork_end_radius",fork_end_radius),
            _pg_line("joint_fit",joint_fit)],4],
        if(Labels_mount_and_optional_cube) [_pg_loc5,"Connector",[
            _pg_line("mount_offset",mount_offset),
            _pg_line("mount_bar_thickness",mount_bar_thickness),
            _pg_line("mount_bar_height",mount_bar_height)],5],
        if(Labels_mount_and_optional_cube) [_pg_loc6,"Body",[
            _pg_line("cube_length",cube_length),
            _pg_line("cube_height",cube_height)],5],
        if(Labels_mount_and_optional_cube) [undef,"Mount and optional cube",[
            _pg_line("assembly_angle",assembly_angle)],5],
        if(Labels_color) [undef,"Color",[
            _pg_line("male_color",male_color),
            _pg_line("female_color",female_color)],6],
        if(Labels_color) [_pg_loc6,"Body",[
            _pg_line("body_color",body_color)],6]
    ];
    _pg_layout(_pg_cards,[-_r,-_r,-_r/2],[_r,_r,_r]);
}
if($preview && (Labels_layout ||
    Labels_connections_five_sides ||
    Labels_hinge_configuration ||
    Labels_station_distribution ||
    Labels_joint_dimensions ||
    Labels_mount_and_optional_cube ||
    Labels_color)) _pg_annotations();
