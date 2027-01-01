/* ========================================================================== 

   Standalone flex spring / zig-zag body
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs
   DESCRIPTION
   -----------
   A flexible zig-zag wall spring that can be clipped into a horizontal cylinder,
   generated as a flat wall, or closed into a donut-shaped ring.  Donut mode can
   use either a flat extrusion or a round toroidal envelope.

   COORDINATES AND UNITS
   ---------------------
   All dimensions are millimetres.  Linear spring modes run from X=0 to
   X=spring_length and alternate across Y.  Z is the extrusion/build direction.
   Donut mode is centred on global X/Y and closes around the Z axis.

   CONSTRUCTION
   ------------
   Every zig-zag link is a hull between overlapping endpoint cylinders.  The
   complete wall core is optionally intersected with a flattened cylindrical or
   toroidal envelope.  Intentional overlap helps neighbouring links become one
   robust exported mesh.

   This file is intentionally heavily commented so future parameter and geometry
   changes are easier to understand and make safely.
   ========================================================================== */ 

// The cylindrical mode uses a constant round envelope lying along X, with the
// same thin zig-zag wall pattern clipped inside it.

/* [Spring shape] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_spring_shape = false;
// Choose a straight cylinder, a flat strip or a closed ring.
spring_shape = "cylinder"; // [cylinder:Horizontal cylinder, flat:Flat strip, donut:Closed ring]
// Ring only. Choose a flat strip or a rounded tube.
donut_profile = "flat"; // [flat:Flat, round:Round]

/* [Wall spring] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_wall_spring = false;
// Number of folds. A closed ring rounds odd counts up to the next even number.
zig_zags = 46; // [2:1:400]
// Width of the zigzag wall in mm. A thicker wall resists bending.
wall_thickness = 1.1; // [0.05:0.05:5]
// Extra length in mm at each end of a link to join neighbouring folds.
link_overlap = 0.25; // 0.01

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
// Height in mm for a flat spring or a flat ring.
spring_height = 11.5; // 0.1
// Amount removed from the lower round envelope to create build-plate contact.
flat_bottom_depth = 0.45; // 0.01
// Inset in mm at each edge. For rings, twice this value plus the wall must fit inside the ring width.
side_margin = -1.1; // [-5:0.01:5]

/* [Round donut spring] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_round_donut_spring = false;
// Outside diameter of the closed ring in mm.
donut_outer_diameter = 100; // 0.01
// Radial band width in mm. Keep it below half the outer diameter.
donut_ring_thickness = 10.1; // 0.01
// Debug round rings only. Turn off for the normal clipped spring.
show_donut_intersektion = false;

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Preview colour of the complete selected spring.
spring_color = "YellowGreen";

/* [Resolution] */
// Segment count for curved surfaces. Increase for a smoother final export.
preview_fn = 16; // [8:1:192]

/* [Hidden] */
// Legacy taper values retained for compatibility with older Customizer presets.
// The current wall-path functions do not use either value.
spring_start_width = 14.5;
spring_end_width = 8;

// Legacy section diameter retained for preset compatibility; current geometry
// uses wall_thickness instead.
spring_diameter = 1.6;

$fn = preview_fn;

// Restricts v to the inclusive numeric interval lo..hi.
function clamp(v, lo, hi) = min(max(v, lo), hi);

// Returns n unchanged when even or advances it by one when odd.
function make_even(n) = n + (n % 2);

// Converts cylinder diameter to radius while retaining a small positive minimum.
function cylinder_radius() = max(0.1, spring_max_width / 2);

// Radius of the round donut tube, constrained to exceed half wall thickness.
function donut_tube_radius() =
    max(wall_thickness / 2 + 0.01, donut_ring_thickness / 2);

// Outside radius of the complete donut.
function donut_outer_radius() =
    donut_outer_diameter / 2;

// Inside ring radius after subtracting radial ring thickness.
function donut_inner_radius() =
    max(0.01, donut_outer_radius() - donut_ring_thickness);

// Mid-radius followed by the donut's alternating zig-zag path.
function donut_center_radius() =
    (donut_outer_radius() + donut_inner_radius()) / 2;

// Maximum inward/outward path displacement that fits the requested ring width
// after accounting for side margin and half the generated wall thickness.
function donut_zigzag_amplitude(thickness) =
    max(
        0,
        donut_ring_thickness / 2 -  side_margin - thickness / 2
    );

// Returns the alternating radial offset at normalized loop position t.
// round() assigns each half-step boundary to its nearest zig-zag node.
function donut_zigzag_y(t, thickness, zags = make_even(zig_zags)) =
    let(
        i = round(t * zags),
        center_offset = donut_zigzag_amplitude(thickness)
    )
    // Alternating sign moves successive nodes outside and inside the centre radius.
    ((i % 2 == 0) ? 1 : -1) * center_offset;

// Returns the alternating Y coordinate at normalized linear position t.
function spring_y(t, thickness) =
    // Convert the normalized position t into a zig-zag index.
    let(
        i = round(t * zig_zags),
        // Compute how far from the cylinder center the zig-zag line should be.
        center_offset = max(thickness, cylinder_radius() - side_margin - thickness / 2)
    )
    // Alternate direction for each zig-zag segment and apply the computed offset.
    ((i % 2 == 0) ? 1 : -1) * center_offset;


// Creates a large positive-Z clipping box whose lower face is the build plane.
// Intersecting with this volume removes all geometry below Z=0.
module build_plate_cut(width = spring_max_width) {
    translate([spring_length / 2, 0, 500])
        cube([spring_length * 3, width * 3, 1000], center = true);
}

// Builds the horizontal cylindrical envelope used by cylindrical spring mode.
module lying_cylinder_envelope() {
    // Lower the cylinder axis by the clamped flattening depth.
    r = cylinder_radius();
    z_center = r - clamp(flat_bottom_depth, 0, r * 1.8);

    intersection() {
        // Rotate the cylinder axis from Z to X and extend its length slightly
        // beyond both spring ends for reliable clipping.
        translate([spring_length / 2, 0, z_center])
            rotate([0, 90, 0])
                cylinder(r = r, h = spring_length + wall_thickness + link_overlap * 4, center = true);
        // Remove the lower circular segment for build-plate contact.
        build_plate_cut(spring_max_width);
    }
}

// Creates the large positive-Z clipping box used by the donut envelope.
module donut_build_plate_cut() {
    // Include wall and overlap allowances beyond the nominal outside radius.
    outer_r = donut_outer_diameter / 2 + wall_thickness + link_overlap * 4;

    translate([0, 0, 500])
        cube([outer_r * 2.5, outer_r * 2.5, 1000], center = true);
}

// Builds a toroidal envelope with a flattened underside for round donut mode.
module donut_envelope() {
    intersection() {
        // Revolve a circular tube section around the donut centre radius and
        // lower it by flat_bottom_depth relative to the build plane.
        translate([0, 0, donut_tube_radius() - flat_bottom_depth])
            rotate_extrude($fn = preview_fn)
                translate([donut_center_radius(), 0, 0])
                    circle(r = donut_tube_radius(), $fn = preview_fn);

        // Keep only geometry at or above Z=0.
        donut_build_plate_cut();
    }
}

// Builds the complete untrimmed linear zig-zag wall.
// height is the Z extrusion and bottom_z is its starting elevation.
module full_height_wall_core(height, bottom_z) {
    // Ensure overlap is non-negative so adjacent links merge cleanly.
    overlap = max(0, link_overlap);

    // Union all zig-zag segment hulls into a single continuous wall core.
    union() {
        // Iterate over every segment of the zig-zag spring.
        for (i = [0 : zig_zags - 1]) {
            // Normalized position along the spring for the segment start.
            t1 = i / zig_zags;
            // Normalized position along the spring for the segment end.
            t2 = (i + 1) / zig_zags;
            // X coordinate of the segment start.
            x1 = t1 * spring_length;
            // Y coordinate of the segment start from the zig-zag function.
            y1 = spring_y(t1, wall_thickness);
            // X coordinate of the segment end.
            x2 = t2 * spring_length;
            // Y coordinate of the segment end from the zig-zag function.
            y2 = spring_y(t2, wall_thickness);
            // Delta in X between segment endpoints.
            dx = x2 - x1;
            // Delta in Y between segment endpoints.
            dy = y2 - y1;
            // Length of the segment, clamped to avoid division by zero.
            len = max(0.001, sqrt(dx * dx + dy * dy));
            // X component of the normalized segment direction.
            ux = dx / len;
            // Y component of the normalized segment direction.
            uy = dy / len;

            // Hull two cylinders at the segment endpoints to create a smooth link.
            hull() {
                translate([x1 - ux * overlap, y1 - uy * overlap, bottom_z])
                    cylinder(r = wall_thickness / 2, h = height);
                translate([x2 + ux * overlap, y2 + uy * overlap, bottom_z])
                    cylinder(r = wall_thickness / 2, h = height);
            }
        }
    }
}

// Produces the finished cylindrical spring by clipping an oversized wall core to
// the flattened lying-cylinder envelope.
module cylindrical_wall_spring() {
    r = cylinder_radius();

    intersection() {
        full_height_wall_core(r * 2 + 2, -1);
        lying_cylinder_envelope();
    }
}

// Builds a closed, untrimmed donut zig-zag wall around the Z axis.
module donut_wall_core(height, bottom_z) {
    // Enforce an even path count and sufficient overlap at every node.
    zz = make_even(zig_zags);
    overlap = max(0, link_overlap, wall_thickness * 0.25);
    joint_radius = wall_thickness / 2 + overlap;

    assert(
    donut_ring_thickness > wall_thickness + 2 * max(0, side_margin),
    "donut_ring_thickness is too small for wall_thickness and side_margin.");

    // Report automatic odd-to-even correction without altering the parameter.
    if (zig_zags != zz)
        echo(str("Warning: zig_zags must be even for donut_wall_core(); using ", zz, " instead of ", zig_zags, "."));

    union() {
        // Construct every ring segment from two alternating radial endpoints.
        for (i = [0 : zz - 1]) {
            // Convert normalized path positions to polar angles.
            t1 = i / zz;
            t2 = (i + 1) / zz;
            phi1 = t1 * 360;
            phi2 = t2 * 360;
            r1 = donut_center_radius() + donut_zigzag_y(t1, wall_thickness, zz);
            r2 = donut_center_radius() + donut_zigzag_y(t2, wall_thickness, zz);
            x1 = r1 * cos(phi1);
            y1 = r1 * sin(phi1);
            x2 = r2 * cos(phi2);
            y2 = r2 * sin(phi2);
            dx = x2 - x1;
            dy = y2 - y1;
            len = max(0.001, sqrt(dx * dx + dy * dy));
            ux = dx / len;
            uy = dy / len;

            // Extend both endpoint cylinders along the segment direction before
            // hulling them into an overlapping link.
            hull() {
                translate([x1 - ux * overlap, y1 - uy * overlap, bottom_z])
                    cylinder(r = wall_thickness / 2, h = height);
                translate([x2 + ux * overlap, y2 + uy * overlap, bottom_z])
                    cylinder(r = wall_thickness / 2, h = height);
            }
        }

        // Add enlarged cylinders at every node so all neighbouring link hulls
        // merge reliably, including the final-to-first loop closure.
        for (i = [0 : zz - 1]) {
            t = i / zz;
            phi = t * 360;
            r = donut_center_radius() + donut_zigzag_y(t, wall_thickness, zz);

            translate([r * cos(phi), r * sin(phi), bottom_z])
                cylinder(r = joint_radius, h = height);
        }
    }
}

// Selects the requested donut profile and debug boolean behaviour.
module donut_wall_spring() {
    if (donut_profile == "round") {
        if (show_donut_intersektion == false) {
            // Normal round mode clips the wall core to the toroidal envelope.
            intersection() {
                donut_wall_core(
                    height = donut_tube_radius() * 2 + 2,
                    bottom_z = -2
                );

                donut_envelope();
            }
        }
        else if (show_donut_intersektion) {
            // Debug mode preserves both complete solids as a union.
            union() {
                donut_wall_core(
                    height = donut_tube_radius() * 2 + 2,
                    bottom_z = -2
                );

                donut_envelope();
            }
        }
    } else {
        // Flat mode uses the untrimmed vertical extrusion directly.
        donut_wall_core(spring_height, 0);
    }
}

// Produces the legacy flat spring by clipping its wall core only at the build
// plane; no cylindrical side envelope is applied.
module original_wall_spring() {
    intersection() {
        full_height_wall_core(spring_height, 0);
        build_plate_cut(spring_max_width);
    }
}

// Top-level shape dispatcher and preview colour assignment.
color(spring_color)
if (spring_shape == "donut") {
    donut_wall_spring();
} else if (spring_shape == "cylinder") {
    cylindrical_wall_spring();
} else {
    original_wall_spring();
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
    _donut=spring_shape=="donut"; _r=_donut?donut_outer_diameter/2:spring_max_width/2;
    _pg_loc0=_donut?[_r,0,spring_height/2]:undef;
    _pg_loc1=_donut?[-_r,0,spring_height/2]:[spring_length/3,0,spring_height/2];
    _pg_loc2=_donut?undef:[spring_length,0,spring_height/2];
    _pg_loc3=_donut?[0,-_r,spring_height/2]:[spring_length/2,0,spring_height];
    _pg_cards=[
        if(Labels_spring_shape) [undef,"Spring shape",[
            _pg_line("spring_shape",spring_shape)],0],
        if(Labels_spring_shape) [_pg_loc0,"Ring",[
            _pg_line("donut_profile",donut_profile)],0],
        if(Labels_wall_spring) [_pg_loc1,"Wall spring",[
            _pg_line("zig_zags",zig_zags),
            _pg_line("wall_thickness",wall_thickness),
            _pg_line("link_overlap",link_overlap)],1],
        if(Labels_spring_size) [_pg_loc2,"End",[
            _pg_line("spring_length",spring_length)],2],
        if(Labels_spring_size) [_pg_loc1,"Spring",[
            _pg_line("spring_max_width",spring_max_width)],2],
        if(Labels_spring_section) [_pg_loc3,"Spring section",[
            _pg_line("spring_height",spring_height),
            _pg_line("flat_bottom_depth",flat_bottom_depth),
            _pg_line("side_margin",side_margin)],3],
        if(Labels_round_donut_spring) [_pg_loc0,"Round donut spring",[
            _pg_line("donut_outer_diameter",donut_outer_diameter),
            _pg_line("donut_ring_thickness",donut_ring_thickness),
            _pg_line("show_donut_intersektion",show_donut_intersektion)],4],
        if(Labels_color) [_pg_loc1,"Color",[
            _pg_line("spring_color",spring_color)],5]
    ];
    _pg_layout(_pg_cards,[_donut?-_r:0,-_r,0],[_donut?_r:spring_length,_r,spring_height]);
}
if($preview && (Labels_spring_shape ||
    Labels_wall_spring ||
    Labels_spring_size ||
    Labels_spring_section ||
    Labels_round_donut_spring ||
    Labels_color)) _pg_annotations();
