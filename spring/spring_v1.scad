/* ========================================================================== 

   Standalone flex spring / zig-zag body
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs
   DESCRIPTION
   -----------
   Version 1 of a standalone flexible zig-zag wall spring.  It can be clipped to
   a horizontal, flattened cylindrical envelope or generated in its original
   flat-wall form.

   COORDINATES AND UNITS
   ---------------------
   All dimensions are millimetres.  The spring runs from X=0 to X=spring_length,
   alternates across Y, and is extruded along positive Z.  Cylindrical mode uses
   a round envelope whose axis lies along X.

   CONSTRUCTION
   ------------
   Each link is a hull between overlapping vertical endpoint cylinders.  The
   resulting continuous wall is intersected with either a flattened horizontal
   cylinder or a positive-Z build-plate clipping volume.

   This file is intentionally heavily commented so future parameter and geometry
   changes are easier to understand and make safely.
   ========================================================================== */ 

// Cylindrical mode uses a constant round body lying along X, with the same thin
// zig-zag wall pattern clipped inside it.

/* [Spring shape] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_spring_shape = false;
// Selects the lying-cylinder envelope when true or original flat wall when false.
cylindrical_shape = true;

/* [Wall spring] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_wall_spring = false;
// Number of folds along the spring. More folds reduce the gaps between links.
zig_zags = 45; // [2:1:400]
// Width of the zigzag wall in mm. A thicker wall resists bending.
wall_thickness = 0.8; // [0.05:0.05:5]
// Extra length in mm at each end of a link to join neighbouring folds.
link_overlap = 0.15; // 0.01

/* [Spring size] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_spring_size = false;
// End to end length in mm for straight springs.
spring_length = 100; // 0.1
// Width in mm of the flat strip or diameter of the straight cylinder.
spring_max_width = 26; // 0.01

/* [Spring section] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_spring_section = false;
// Height of the flat strip in mm.
spring_height = 11.5; // 0.1
// Depth removed from the cylinder underside to create a printable flat contact.
flat_bottom_depth = 0.45; // 0.01
// Inset in mm from each side of the cylinder to the zigzag path.
side_margin = 1.0; // [-5:0.01:5]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Preview colour assigned to the selected spring mode.
spring_color = "YellowGreen";

/* [Resolution] */
// Segment count for curved surfaces. Increase for a smoother final export.
preview_fn = 16; // [8:1:192]

/* [Hidden] */
// Legacy taper parameters retained for compatibility with older presets.
// The current path calculations do not consume either value.
spring_start_width = 14.5;
spring_end_width = 8;

// Legacy diameter retained for preset compatibility; current geometry uses
// wall_thickness instead.
spring_diameter = 1.6;

$fn = preview_fn;

// Restricts v to the inclusive interval lo..hi.
function clamp(v, lo, hi) = min(max(v, lo), hi);

// Converts the configured cylinder diameter to a safely positive radius.
function cylinder_radius() = max(0.1, spring_max_width / 2);

// Returns the alternating Y coordinate at normalized length position t.
function spring_y(t, thickness) =
    let(
        // Assign t to the nearest zig-zag node.
        i = round(t * zig_zags),
        // Keep each wall centreline inside the cylinder after subtracting margin
        // and half wall thickness; never use less than one full thickness.
        center_offset = max(thickness, cylinder_radius() - max(0, side_margin) - thickness / 2)
    )
    // Alternate between positive and negative Y at successive nodes.
    ((i % 2 == 0) ? 1 : -1) * center_offset;

// Creates a large positive-Z clipping box whose lower face is the build plane.
module build_plate_cut(width = spring_max_width) {
    translate([spring_length / 2, 0, 500])
        cube([spring_length * 3, width * 3, 1000], center = true);
}

// Builds the flattened horizontal cylindrical envelope used in cylindrical mode.
module lying_cylinder_envelope() {
    // Lower the cylinder axis by the safely clamped flattening depth.
    r = cylinder_radius();
    z_center = r - clamp(flat_bottom_depth, 0, r * 1.8);

    intersection() {
        // Rotate the cylinder axis from Z onto X and extend it slightly beyond
        // both spring ends for dependable clipping.
        translate([spring_length / 2, 0, z_center])
            rotate([0, 90, 0])
                cylinder(r = r, h = spring_length + wall_thickness + link_overlap * 4, center = true);
        build_plate_cut(spring_max_width);
    }
}

// Builds the complete untrimmed zig-zag wall at the requested height/elevation.
module full_height_wall_core(height, bottom_z) {
    // Negative overlap is disallowed because it would separate adjacent links.
    overlap = max(0, link_overlap);

    union() {
        // Construct each link from its two normalized endpoint positions.
        for (i = [0 : zig_zags - 1]) {
            // Convert link indices into X/Y endpoints.
            t1 = i / zig_zags;
            t2 = (i + 1) / zig_zags;
            x1 = t1 * spring_length;
            y1 = spring_y(t1, wall_thickness);
            x2 = t2 * spring_length;
            y2 = spring_y(t2, wall_thickness);
            dx = x2 - x1;
            dy = y2 - y1;
            len = max(0.001, sqrt(dx * dx + dy * dy));
            ux = dx / len;
            uy = dy / len;

            // Extend endpoints along the normalized direction before hulling the
            // two cylinders into one overlapping, smoothly connected link.
            hull() {
                translate([x1 - ux * overlap, y1 - uy * overlap, bottom_z])
                    cylinder(r = wall_thickness / 2, h = height);
                translate([x2 + ux * overlap, y2 + uy * overlap, bottom_z])
                    cylinder(r = wall_thickness / 2, h = height);
            }
        }
    }
}

// Clips an oversized wall core to the flattened cylindrical envelope.
module cylindrical_wall_spring() {
    r = cylinder_radius();

    intersection() {
        full_height_wall_core(r * 2 + 2, -1);
        lying_cylinder_envelope();
    }
}

// Builds the legacy flat spring by clipping its wall only at the build plane.
module original_wall_spring() {
    intersection() {
        full_height_wall_core(spring_height, 0);
        build_plate_cut(spring_max_width);
    }
}

// Top-level mode dispatcher and preview colour assignment.
color(spring_color)
if (cylindrical_shape) {
    cylindrical_wall_spring();
} else {
    original_wall_spring();
}
        // Retain only the part at or above the build plane.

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
    _donut=false; _r=spring_max_width/2;
    _pg_loc0=_donut?[-_r,0,spring_height/2]:[spring_length/3,0,spring_height/2];
    _pg_loc1=_donut?undef:[spring_length,0,spring_height/2];
    _pg_loc2=_donut?[0,-_r,spring_height/2]:[spring_length/2,0,spring_height];
    _pg_cards=[
        if(Labels_spring_shape) [undef,"Spring shape",[
            _pg_line("cylindrical_shape",cylindrical_shape)],0],
        if(Labels_wall_spring) [_pg_loc0,"Wall spring",[
            _pg_line("zig_zags",zig_zags),
            _pg_line("wall_thickness",wall_thickness),
            _pg_line("link_overlap",link_overlap)],1],
        if(Labels_spring_size) [_pg_loc1,"End",[
            _pg_line("spring_length",spring_length)],2],
        if(Labels_spring_size) [_pg_loc0,"Spring",[
            _pg_line("spring_max_width",spring_max_width)],2],
        if(Labels_spring_section) [_pg_loc2,"Spring section",[
            _pg_line("spring_height",spring_height),
            _pg_line("flat_bottom_depth",flat_bottom_depth),
            _pg_line("side_margin",side_margin)],3],
        if(Labels_color) [_pg_loc0,"Color",[
            _pg_line("spring_color",spring_color)],4]
    ];
    _pg_layout(_pg_cards,[_donut?-_r:0,-_r,0],[_donut?_r:spring_length,_r,spring_height]);
}
if($preview && (Labels_spring_shape ||
    Labels_wall_spring ||
    Labels_spring_size ||
    Labels_spring_section ||
    Labels_color)) _pg_annotations();
