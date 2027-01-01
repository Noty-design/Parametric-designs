include <BOSL2/std.scad>
include <BOSL2/skin.scad>

/* ========================================================================== */ 
/* 
   Key Ring Model for 3D Printing
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs
   Description: This OpenSCAD script generates a customizable key ring model suitable for 3D printing. 
                The parameters allow for adjustments in size, wire diameter, loop count, and other features.
                The model includes a flat base for better print stability and can be customized for different aesthetics.

    This file is intentionally heavily commented so future parameter and geometry
   changes are easier to make safely.
/* ========================================================================== */ 

/* [Ringens mått] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_ringens_matt = false;
// Önskad ytterdiameter i mm. Ringen växer om tråden och varven kräver mer plats.
ring_outer_diameter = 5; // [2:1:100]
// Trådens diameter i mm. Tjockare tråd ökar ringens minsta mått.
wire_diameter = 1.5; // [0.4:0.05:10]
// Antal varv. En tiondel motsvarar 36 grader.
loop_count = 1.4; // [1:0.1:5]
// Vinkel i grader som tas bort från spiralens sista varv.
end_gap_angle = 5; // [5:1:90]
// Extra avstånd mellan varven som andel av tråddiametern.
loop_clearance_factor = 2.6; // [0:0.02:5]

/* [Utskrift och detaljnivå] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_utskrift_och_detaljniva = false;
// Plana av undersidan för större kontaktyta mot byggplattan.
flat_print_base = true;
// Justerar snittplanet som en andel av tråddiametern när plan botten är aktiv.
base_flatten_amount = 0.1; // [0:0.02:0.45]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Ringens färg i förhandsvisningen.
ring_color = "DarkSlateGray"; // 24
// Färg på spiralens ändar i förhandsvisningen.
end_cap_color = "SlateGray"; // 24

/* [Resolution] */
// Antal punkter per varv längs spiralen.
segments_per_loop = 96; // [32:8:192]
// Upplösning på trådens runda tvärsnitt.
cross_section_segments = 16; // [12:4:48]

/* [Hidden] */
$fn = 64;
minimum_center_radius = max(0.01, wire_diameter / 2);
loop_pitch = wire_diameter * (1 + loop_clearance_factor);
required_radial_width = wire_diameter + max(0, loop_count - 1) * loop_pitch;
usable_outer_radius = max(ring_outer_diameter / 2 - wire_diameter / 2, minimum_center_radius + required_radial_width);
inner_center_radius = max(minimum_center_radius, usable_outer_radius - max(0, loop_count - 1) * loop_pitch);
actual_outer_diameter = 2 * (usable_outer_radius + wire_diameter / 2);
spiral_degrees = max(90, loop_count * 360 - end_gap_angle);
spiral_steps = max(16, ceil(segments_per_loop * spiral_degrees / 360));

keyring_model();

module keyring_model() {
    if (flat_print_base) {
        difference() {
            keyring_body();
            translate([0, 0, -wire_diameter / 2 - wire_diameter * base_flatten_amount - 0.5])
                cube([actual_outer_diameter + wire_diameter * 4, actual_outer_diameter + wire_diameter * 4, wire_diameter], center=true);
        }
    } else {
        keyring_body();
    }
}

module keyring_body() {
    union() {
        color(ring_color)
            path_sweep(circle_points(d=wire_diameter, n=cross_section_segments), spiral_path_points(), closed=false, method="natural");
        color(end_cap_color) {
            translate(spiral_point(0)) sphere(d=wire_diameter, $fn=cross_section_segments);
            translate(spiral_point(spiral_steps)) sphere(d=wire_diameter, $fn=cross_section_segments);
        }
    }
}

function spiral_radius(step_index) =
    inner_center_radius + (usable_outer_radius - inner_center_radius) * step_index / spiral_steps;

function spiral_angle(step_index) =
    -spiral_degrees / 2 + spiral_degrees * step_index / spiral_steps;

function spiral_point(step_index) =
    let(angle_value = spiral_angle(step_index), radius_value = spiral_radius(step_index))
    [radius_value * cos(angle_value), radius_value * sin(angle_value), 0];

function spiral_path_points() =
    [for (step_index = [0:spiral_steps]) spiral_point(step_index)];

function circle_points(d=1, n=24) =
    [for (point_index = [0:n-1])
        let(angle_value = 360 * point_index / n)
        [d / 2 * cos(angle_value), d / 2 * sin(angle_value)]
    ];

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
    _r=actual_outer_diameter/2;
    _pg_loc0=spiral_point(round(spiral_steps/2));
    _pg_loc1=spiral_point(spiral_steps);
    _pg_cards=[
        if(Labels_ringens_matt) [_pg_loc0,"Loop",[
            _pg_line("ring_outer_diameter",ring_outer_diameter),
            _pg_line("wire_diameter",wire_diameter),
            _pg_line("loop_count",loop_count),
            _pg_line("loop_clearance_factor",loop_clearance_factor)],0],
        if(Labels_ringens_matt) [_pg_loc1,"Ends",[
            _pg_line("end_gap_angle",end_gap_angle)],0],
        if(Labels_utskrift_och_detaljniva) [_pg_loc0,"Utskrift och detaljnivå",[
            _pg_line("flat_print_base",flat_print_base),
            _pg_line("base_flatten_amount",base_flatten_amount)],1],
        if(Labels_color) [_pg_loc0,"Loop",[
            _pg_line("ring_color",ring_color)],2],
        if(Labels_color) [_pg_loc1,"Ends",[
            _pg_line("end_cap_color",end_cap_color)],2]
    ];
    _pg_layout(_pg_cards,[-_r,-_r,-wire_diameter/2],[_r,_r,wire_diameter/2]);
}
if($preview && (Labels_ringens_matt ||
    Labels_utskrift_och_detaljniva ||
    Labels_color)) _pg_annotations();
