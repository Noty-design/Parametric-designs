/* ==========================================================================
   Modular Nail clipping catcher
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   All measurements in mm.
   ========================================================================== */


/* [Internal dimensions (mm)] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_internal_dimensions_mm = false;
// Clear length from the open end to the inside face of the closed end.
inside_length = 57; // [25:0.5:130]
// Clear width between the side walls.
inside_width = 11.2; // [6:0.1:30]
// Clear height between the two broad faces when the catcher is in use.
inside_height = 8; // [4:0.1:20]

/* [Wall thickness and corners (mm)] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_wall_thickness_and_corners_mm = false;
// Thickness of the four walls along the length of the catcher.
wall_thickness = 1.4; // [0.8:0.1:4]
// Thickness of the closed end, which rests on the build plate during printing.
end_wall_thickness = 1.4; // [0.8:0.1:4]
// Radius of the corners inside the cavity; set to zero for square corners.
inside_corner_radius = 0.35; // [0:0.05:2]

/* [Opening notch (mm)] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_opening_notch_mm = false;
// Requested notch width; limited by the available width and notch depth.
notch_width = 9.5; // [3:0.1:26]
// Distance from the open end to the deepest point of the notch.
notch_depth = 8; // [3:0.5:24]

/* [Appearance] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_appearance = false;
// Preview color only; does not change the geometry.
collector_color = "#197AAA";
// Number of segments used for circular features.
$fn = 72;

/* [Hidden] */
// Small overlap that avoids coincident faces in Boolean and hull operations.
epsilon = 0.04;

// Derive the exterior from the clear interior and the specified wall thicknesses.
body_length = inside_length + end_wall_thickness;
inner_radius = min(inside_corner_radius, inside_width/2-epsilon, inside_height/2-epsilon);
outer_radius = min(inner_radius + wall_thickness, 1.15);
outer_width = inside_width + 2*wall_thickness;
outer_height = inside_height + 2*wall_thickness;

// Keep material on both sides of the notch and leave room for its straight entry.
notch_radius = min(notch_width/2, (inside_width - 0.8)/2, notch_depth - 0.4);
notch_center = body_length - notch_depth + notch_radius;
// Limit the base bevel so it remains within the closed end.
base_bevel = min(0.35, end_wall_thickness/3);

// Print orientation: closed end on the build plate, open end facing up.
color(collector_color) collector();

// Cut the cavity and the access notch from the solid outer body.
module collector() {
    difference() {
        outer_shell();
        // Start above the closed end and cut past the rim to leave it fully open.
        translate([0,0,end_wall_thickness])
            linear_extrude(height=inside_length+epsilon, convexity=4)
                rounded_section(inside_width, inside_height, inner_radius);
        thumb_notch();
    }
}

// Form the outer body with a small bevel at the build-plate end.
module outer_shell() {
    union() {
        // Join a slightly inset footprint to the full cross-section.
        hull() {
            linear_extrude(height=epsilon)
                offset(delta=-base_bevel)
                    rounded_section(outer_width, outer_height, outer_radius);
            translate([0,0,base_bevel])
                linear_extrude(height=epsilon)
                    rounded_section(outer_width, outer_height, outer_radius);
        }
        // Continue the full cross-section to the open end.
        translate([0,0,base_bevel])
            linear_extrude(height=body_length-base_bevel, convexity=4)
                rounded_section(outer_width, outer_height, outer_radius);
    }
}

// Cut through only one broad face, leaving the opposite face intact.
module thumb_notch() {
    // Rotate the 2D cutter into the wall plane and extrude it through the wall.
    translate([0,-inside_height/2+max(inner_radius,epsilon),0])
        rotate([90,0,0])
            linear_extrude(height=wall_thickness+max(inner_radius,epsilon)+epsilon, convexity=4)
                union() {
                    // The circle forms the rounded bottom of the U.
                    translate([0,notch_center]) circle(r=notch_radius);
                    // The rectangle carries the notch past the open rim.
                    translate([-notch_radius,notch_center-epsilon])
                        square([2*notch_radius,body_length-notch_center+2*epsilon]);
                }
}

// Draw a centered cross-section with the requested overall width and height.
module rounded_section(section_width, section_height, radius) {
    if (radius > 0)
        // Inset the rectangle first so rounding keeps the specified dimensions.
        offset(r=radius)
            square([section_width-2*radius, section_height-2*radius], center=true);
    else
        square([section_width, section_height], center=true);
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
    _w=outer_width/2; _d=outer_height/2;
    _pg_loc0=[inside_width/2,0,body_length];
    _pg_loc1=[0,inside_height/2,body_length];
    _pg_loc2=[-_w,0,body_length/2];
    _pg_loc3=[0,0,0];
    _pg_loc4=[0,-_d,notch_center-notch_radius];
    _pg_cards=[
        if(Labels_internal_dimensions_mm) [_pg_loc0,"Rim",[
            _pg_line("inside_length",inside_length),
            _pg_line("inside_width",inside_width)],0],
        if(Labels_internal_dimensions_mm) [_pg_loc1,"Inside",[
            _pg_line("inside_height",inside_height)],0],
        if(Labels_wall_thickness_and_corners_mm) [_pg_loc2,"Wall",[
            _pg_line("wall_thickness",wall_thickness)],1],
        if(Labels_wall_thickness_and_corners_mm) [_pg_loc3,"End",[
            _pg_line("end_wall_thickness",end_wall_thickness)],1],
        if(Labels_wall_thickness_and_corners_mm) [_pg_loc0,"Rim",[
            _pg_line("inside_corner_radius",inside_corner_radius)],1],
        if(Labels_opening_notch_mm) [_pg_loc4,"Opening notch (mm)",[
            _pg_line("notch_width",notch_width),
            _pg_line("notch_depth",notch_depth)],2],
        if(Labels_appearance) [_pg_loc2,"Appearance",[
            _pg_line("collector_color",collector_color)],3]
    ];
    _pg_layout(_pg_cards,[-_w,-_d,0],[_w,_d,body_length]);
}
if($preview && (Labels_internal_dimensions_mm ||
    Labels_wall_thickness_and_corners_mm ||
    Labels_opening_notch_mm ||
    Labels_appearance)) _pg_annotations();
