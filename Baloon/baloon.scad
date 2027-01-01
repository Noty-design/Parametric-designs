/* Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs */

include <BOSL2/std.scad>

/* [View and print layout] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_view_and_print_layout = false;
// Use Section to inspect the lip, socket and crown before printing.
layout = "print"; // [print:Print, assembled:Assembled, exploded:Exploded, section:Section]
// Gap between parts in the print layout in mm.
part_spacing = 14; // [5:1:35]

/* [Balloon] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_balloon = false;
// Overall height in mm. Changing it also scales the neck and closure vertically.
total_height = 250; // [100:1:350]
// Radius in mm at the widest point. Double it for the diameter.
balloon_radius = 100; // [35:1:140]
// Shell thickness in mm. Leave room inside the neck for the stick.
wall_thickness = 1.2; // [0.8:0.2:2.4]
// Radial gap in mm between the halves. Increase it if the lid binds.
fit_clearance = 0.3; // [0.1:0.05:0.6]
// Length of the mating lip in mm before height scaling.
closure_length = 8; // [4:1:9]
// Increase to give the upper half more of the total height.
upper_height_ratio = 1.05; // [1.05:0.01:1.4]

/* [Crown printing transition] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_crown_printing_transition = false;
// Roof angle in degrees. Check the crown in Section view.
roof_overhang_angle = 49; // [45:1:65]
// Smooth the transition into the crown over this distance in mm.
transition_blend = 3; // [1:0.5:6]
// Thickness at the closed top in mm.
crown_thickness = 1.6; // [1.2:0.2:3]

/* [Stick socket] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_stick_socket = false;
// Measured diameter of the support stick in mm.
stick_diameter = 5.5; // [3:0.5:12]
// Added to the stick diameter in mm. Increase for a looser fit.
socket_clearance = 0.2; // [0:0.1:0.8]
// Outside radius in mm. Keep it larger than the socket radius plus the wall.
neck_radius = 10; // [8:1:15]
// Neck height in mm before the total height is applied.
neck_height = 14; // [10:1:24]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Lower shell preview colour. Use a colour name or #RRGGBB.
body_color = "#DD0000";
// Upper shell preview colour. Use a colour name or #RRGGBB.
lid_color = "#DD0000";

/* [Resolution] */
// More profile samples give a smoother outline and a slower preview.
curve_steps = 160; // [80:16:240]
// Segments per circle. Lower for faster previews or raise for smoother curves.
$fn = 128; // [12:1:256]

/* [Hidden] */
reference_upper_height = max(upper_height_ratio*balloon_radius,closure_length+fit_clearance+balloon_radius);
reference_lower_height = neck_height+1.12*balloon_radius;
height_scale = total_height/(reference_lower_height+reference_upper_height);
upper_height = reference_upper_height*height_scale;
lower_height = reference_lower_height*height_scale;
actual_neck_height = neck_height*height_scale;
lower_body_height = lower_height-actual_neck_height;
neck_start_angle = asin(neck_radius/balloon_radius);
lower_ellipse_height = lower_body_height/cos(neck_start_angle);
socket_radius = (stick_diameter+socket_clearance)/2;
lip_outer_radius = balloon_radius-wall_thickness-fit_clearance;
lip_inner_radius = lip_outer_radius-wall_thickness;
actual_closure_length = closure_length*height_scale;
roof_slope = tan(roof_overhang_angle);
upper_roof_height = upper_height-max(wall_thickness,crown_thickness);
lower_roof_start = actual_neck_height-wall_thickness;

function unit_vector(vector) = vector/norm(vector);
function smooth_minimum(first,second,blend) = min(first,second)-pow(max(blend-abs(first-second),0),2)/(4*blend);
function upper_point(angle) = [balloon_radius*cos(angle),upper_height*sin(angle)];
function upper_normal(angle) = unit_vector([cos(angle)/balloon_radius,sin(angle)/upper_height]);
function lower_point(angle) = [balloon_radius*sin(angle),lower_height-lower_ellipse_height*cos(angle)];
function lower_normal(angle) = unit_vector([sin(angle)/balloon_radius,-cos(angle)/lower_ellipse_height]);
function upper_inner_point(angle) = let(
    parallel_point=upper_point(angle)-wall_thickness*upper_normal(angle),
    roof_radius=roof_slope*(upper_roof_height-parallel_point[1]))
    [max(0,smooth_minimum(parallel_point[0],roof_radius,transition_blend)),parallel_point[1]];
function lower_inner_point(angle) = let(
    parallel_point=lower_point(angle)-wall_thickness*lower_normal(angle),
    roof_radius=socket_radius+roof_slope*(parallel_point[1]-lower_roof_start))
    [max(socket_radius,smooth_minimum(parallel_point[0],roof_radius,transition_blend)),parallel_point[1]];

upper_outer_curve = [for(index=[0:curve_steps]) upper_point(90*index/curve_steps)];
// Sample only below the inner roof apex, then close on the axis.
upper_inner_curve = concat([for(index=[0:curve_steps]) let(inner_point=upper_inner_point(90*index/curve_steps)) if(inner_point[1]<upper_roof_height && inner_point[0]>0) inner_point],[[0,upper_roof_height]]);
lower_outer_curve = [for(index=[0:curve_steps]) lower_point(neck_start_angle+(90-neck_start_angle)*index/curve_steps)];
lower_inner_curve = [for(index=[0:curve_steps]) lower_inner_point(neck_start_angle+(90-neck_start_angle)*index/curve_steps)];

module lower_shell() {
    union() {
        rotate_extrude(convexity=10)
        polygon(concat(
            [[neck_radius,0],[neck_radius,2],[neck_radius-1,4],[neck_radius-1,actual_neck_height-2]],lower_outer_curve,
            [for(index=[len(lower_inner_curve)-1:-1:0]) lower_inner_curve[index]],
            [[socket_radius,lower_roof_start],[socket_radius,0]]));
        translate([0,0,lower_height]) rotate_extrude(convexity=10)
        polygon([
            [lip_inner_radius,-wall_thickness],
            [balloon_radius-0.2,-wall_thickness],
            [balloon_radius-0.2,-0.2],
            [lip_outer_radius,wall_thickness+fit_clearance],
            [lip_outer_radius,actual_closure_length-0.6],
            [lip_outer_radius-0.3,actual_closure_length],
            [lip_inner_radius,actual_closure_length]
        ]);
    }
}
module upper_shell() {
    rotate_extrude(convexity=10)
    polygon(concat(upper_outer_curve,[for(index=[len(upper_inner_curve)-1:-1:0]) upper_inner_curve[index]]));
}
module assembled_balloon() {
    color(body_color) lower_shell();
    translate([0,0,lower_height+(layout=="exploded" ? 24 : 0)]) color(lid_color) upper_shell();
}
if(layout=="print") {
    translate([-balloon_radius-part_spacing/2,0,lower_height+actual_closure_length])
    rotate([180,0,0]) color(body_color) lower_shell();
    translate([balloon_radius+part_spacing/2,0,0]) color(lid_color) upper_shell();
} else if(layout=="section") {
    difference() {
        assembled_balloon();
        translate([-balloon_radius-5,-balloon_radius-5,-1]) cube([2*balloon_radius+10,balloon_radius+5,total_height+30]);
    }
} else assembled_balloon();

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
    _p=layout=="print"; _r=balloon_radius; _x=_p?_r+part_spacing/2:0; _w=_r+_x; _z=_p?0:lower_height;
    _pg_loc0=[_x,0,_z+upper_height];
    _pg_loc1=[-_x-_r,0,_p?actual_closure_length:lower_height];
    _pg_loc2=[-_x,0,_p?actual_closure_length:lower_height];
    _pg_loc3=[-_x,0,_p?lower_height+actual_closure_length:0];
    _pg_cards=[
        if(Labels_view_and_print_layout) [undef,"View and print layout",[
            _pg_line("layout",layout),
            _pg_line("part_spacing",part_spacing)],0],
        if(Labels_balloon) [_pg_loc0,"Crown",[
            _pg_line("total_height",total_height),
            _pg_line("upper_height_ratio",upper_height_ratio)],1],
        if(Labels_balloon) [_pg_loc1,"Shell",[
            _pg_line("balloon_radius",balloon_radius),
            _pg_line("wall_thickness",wall_thickness)],1],
        if(Labels_balloon) [_pg_loc2,"Lip",[
            _pg_line("fit_clearance",fit_clearance),
            _pg_line("closure_length",closure_length)],1],
        if(Labels_crown_printing_transition) [_pg_loc0,"Crown printing transition",[
            _pg_line("roof_overhang_angle",roof_overhang_angle),
            _pg_line("transition_blend",transition_blend),
            _pg_line("crown_thickness",crown_thickness)],2],
        if(Labels_stick_socket) [_pg_loc3,"Stick socket",[
            _pg_line("stick_diameter",stick_diameter),
            _pg_line("socket_clearance",socket_clearance),
            _pg_line("neck_radius",neck_radius),
            _pg_line("neck_height",neck_height)],3],
        if(Labels_color) [_pg_loc1,"Shell",[
            _pg_line("body_color",body_color)],4],
        if(Labels_color) [_pg_loc0,"Crown",[
            _pg_line("lid_color",lid_color)],4]
    ];
    _pg_layout(_pg_cards,[-_w,-_r,0],[_w,_r,_p?max(lower_height+actual_closure_length,upper_height):total_height]);
}
if($preview && (Labels_view_and_print_layout ||
    Labels_balloon ||
    Labels_crown_printing_transition ||
    Labels_stick_socket ||
    Labels_color)) _pg_annotations();
