/* ==========================================================================

   Parametric Print-in-Place Rotational Hinge (A)
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   DESCRIPTION
   -----------
   A parametric articulated link system with a vertical-axis pin-and-ring
   hinge. The individual links are printed in place.

   COORDINATES AND UNITS
   ---------------------
   All dimensions are millimetres.

   This file is intentionally heavily commented so future parameter and geometry
   changes are easier to understand and make safely.
   ========================================================================== */

/* [Chain and body] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_chain_and_body = false;
// Number of links. Start with three to test the fit before printing a chain.
segments = 3; // [2:1:100]
// Cross section of each link. The hinge remains the same.
body_shape = "rounded"; // [rounded:Rounded rectangle, tapered:Tapered, hex:Hexagon]
// Length of an individual link body along X, excluding the hinge.
body_length = 12; // 0.1
// Maximum link-body width in Y.
body_width = 13.5; // 0.01
// Z extrusion height of each link body (mm).
body_height = 6.2; // 0.1
// Centre distance in mm from one link to the next along X.
segment_pitch = 20; // 0.01

/* [Print-in-place clearances] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_print_in_place_clearances = false;
// Radial gap in mm. Keep the pin and gap inside the retainer radius.
clearance_xy = 0.35; // [0.21:0.01:0.6]
// Vertical gap in mm. Leave more than 0.7 mm above the ring and gap for the bridge.
clearance_z = 0.40; // [0.1:0.01:0.7]

/* [Hinge and bearing dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_hinge_and_bearing_dimensions = false;
// Radius of the rotating centre pin.
pin_radius = 1.70; // 0.01
// Radius of the retaining flange that prevents the pin pulling out.
retainer_radius = 2.60; // 0.01
// Outside radius of the stationary female bearing.
ring_outer_radius = 4.25; // 0.01
// Height of the female bearing ring from the build plate.
ring_height = 4.75; // 0.1
// Height of the lower flange at the build plate.
retainer_base_height = 0.85; // 0.1
// Z height where the female bearing's internal taper begins.
bevel_start_z = 1.00; // 0.01
// Z height where the taper finishes at the narrow pin bore.
bevel_end_z = 1.90; // 0.01
// Width of the neck joining the male hinge assembly to the link body.
neck_width = 2.7; // 0.01

/* [Pivot placement] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_pivot_placement = false;
// Pivot distance in mm to the right of the link centre.
male_offset = 10.8; // 0.01
// Corner rounding radius used by the rounded body option.
corner_radius = 1.6; // 0.01

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
link_color = "#4682B4";
alternate_link_color = "#F4A640";

/* [Resolution] */
// Segments per circle. Lower for faster previews or raise for smoother curves.
$fn = 72; // [12:1:256]

/* [Hidden] */
// Calculated thickness above the bearing; derived from other dimensions.
bridge_thickness = body_height - ring_height - clearance_z;

// Derived offset from the next body's centre to the matching female bearing.
female_offset = segment_pitch - male_offset;

// Parameter safety checks. Clearances protect the captive moving parts.
assert(segments >= 2, "At least two links are required.");
assert(clearance_xy > 0.20, "The clearance should be tested, preferably >=0.3 mm.");
assert(bridge_thickness > 0.70, "The top retaining bridge is too thin.");
assert(pin_radius+clearance_xy < retainer_radius,
       "The retaining flanges would not catch the bearing.");
assert(retainer_radius+clearance_xy < ring_outer_radius-0.9,
       "The bearing wall below the inner shoulder is too thin.");

// Builds the selected two-dimensional body outline before Z extrusion.
module segment_outline(index=0) {
    if (body_shape == "rounded") {
        offset(r=corner_radius)
            square([body_length-2*corner_radius,
                    body_width-2*corner_radius], center=true);
    } else if (body_shape == "tapered") {
        polygon(points=[
            [-body_length/2, -body_width*0.36],
            [-body_length/2,  body_width*0.36],
            [ body_length/2,  body_width*0.50],
            [ body_length/2, -body_width*0.50]
        ]);
    } else {
        // Match the hex length to body_length while preserving body_width.
        scale([body_length/body_width, 1])
            circle(d=body_width, $fn=6);
    }
}

// Female half: closed bearing ring with a stepped/tapered internal lip.
// Its bottom opening clears the male lower retainer on the first layer.
// The internal taper steps inward above that lower retainer.
// Generates the captive female ring, including lower entry and tapered throat.
module female_bearing() {
    bore_middle = pin_radius + clearance_xy;
    bore_bottom = retainer_radius + clearance_xy;
    difference() {
        cylinder(h=ring_height, r=ring_outer_radius);
        union() {
            translate([0,0,-0.05])
                cylinder(h=bevel_start_z+0.05, r=bore_bottom);
            translate([0,0,bevel_start_z])
                cylinder(h=bevel_end_z-bevel_start_z,
                         r1=bore_bottom, r2=bore_middle);
            translate([0,0,bevel_end_z])
                cylinder(h=ring_height-bevel_end_z+0.05,
                         r=bore_middle);
        }
    }
}

// Male half: pin + lower retainer on the bed + upper retainer/bridge.
// The upper bridge joins the pin to its owning body ABOVE the bearing.
// Generates the male pivot, retainers, and overhead link-to-pin bridge.
module male_pin_and_bridge() {
    bridge_z = ring_height + clearance_z;
    union() {
        cylinder(h=bridge_z + 0.05, r=pin_radius);
        cylinder(h=retainer_base_height, r=retainer_radius);
        translate([0,0,bridge_z])
            cylinder(h=body_height-bridge_z, r=retainer_radius);
        translate([0,0,bridge_z])
            linear_extrude(height=body_height-bridge_z)
                hull() {
                    circle(d=neck_width);
                    translate([-male_offset + body_length/2 - 0.1, 0])
                        circle(d=neck_width);
                }
    }
}

// Every part is a separate solid while still mechanically interlocked.
// Never union neighboring segments into a rigid chain.
// Positions one link and adds joints only where neighbours exist.
module link(index) {
    translate([index*segment_pitch, 0, 0]) {
        linear_extrude(height=body_height)
            segment_outline(index);
        if (index > 0)
            translate([-female_offset,0,0]) female_bearing();
        if (index < segments-1)
            translate([male_offset,0,0]) male_pin_and_bridge();
    }
}

// Top-level dispatcher: print each link as an independent moving part.
for (i=[0:segments-1]) color(i%2==0 ? link_color : alternate_link_color) link(i);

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
    
    _pg_loc0=[0,body_width/2,body_height/2];
    _pg_loc1=segments>1?[segment_pitch,0,body_height]:undef;
    _pg_loc2=segments>1?[male_offset,0,ring_height]:undef;
    _pg_cards=[
        if(Labels_chain_and_body) [_pg_loc0,"Link",[
            _pg_line("segments",segments),
            _pg_line("body_shape",body_shape),
            _pg_line("body_length",body_length),
            _pg_line("body_width",body_width),
            _pg_line("body_height",body_height)],0],
        if(Labels_chain_and_body) [_pg_loc1,"Second",[
            _pg_line("segment_pitch",segment_pitch)],0],
        if(Labels_print_in_place_clearances) [_pg_loc2,"Print-in-place clearances",[
            _pg_line("clearance_xy",clearance_xy),
            _pg_line("clearance_z",clearance_z)],1],
        if(Labels_hinge_and_bearing_dimensions) [_pg_loc2,"Hinge and bearing dimensions",[
            _pg_line("pin_radius",pin_radius),
            _pg_line("retainer_radius",retainer_radius),
            _pg_line("ring_outer_radius",ring_outer_radius),
            _pg_line("ring_height",ring_height),
            _pg_line("retainer_base_height",retainer_base_height),
            _pg_line("bevel_start_z",bevel_start_z),
            _pg_line("bevel_end_z",bevel_end_z)],2],
        if(Labels_hinge_and_bearing_dimensions) [undef,"Hinge and bearing dimensions +",[
            _pg_line("neck_width",neck_width)],2],
        if(Labels_pivot_placement) [_pg_loc2,"Bearing",[
            _pg_line("male_offset",male_offset)],3],
        if(Labels_pivot_placement) [_pg_loc0,"Link",[
            _pg_line("corner_radius",corner_radius)],3],
        if(Labels_color) [_pg_loc0,"Link",[
            _pg_line("link_color",link_color)],4],
        if(Labels_color) [_pg_loc1,"Second",[
            _pg_line("alternate_link_color",alternate_link_color)],4]
    ];
    _pg_layout(_pg_cards,[-body_length/2,-body_width/2,0],[(segments-1)*segment_pitch+body_length/2,body_width/2,body_height]);
}
if($preview && (Labels_chain_and_body ||
    Labels_print_in_place_clearances ||
    Labels_hinge_and_bearing_dimensions ||
    Labels_pivot_placement ||
    Labels_color)) _pg_annotations();
