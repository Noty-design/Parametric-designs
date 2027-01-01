/* ==========================================================================
   Modular center Pull Roll Dispenser
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   All measurements in mm.
   ========================================================================== */

/* [Roll and Wall Dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_roll_and_wall_dimensions = false;
// Outer diameter of the largest paper roll
roll_maximum_diameter = 115; 

// Maximum height of the paper roll
roll_maximum_height = 160; 

// Thickness of the dispenser walls
wall_thickness = 2.5; 

/* [Tearing Hole Parameters] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_tearing_hole_parameters = false;
// Average diameter of the central dispensing hole
hole_diameter = 25; 

// Depth of the jagged teeth (difference between inner and outer radius of the hole)
dispenser_tooth_depth = 7;

// Number of teeth for tearing the paper
dispenser_tooth_count = 16;

/* [Decorative Support-Free Patterns (Base)] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_decorative_support_free_patterns_base = false;
// Enable or disable the decorative FDM-safe hole pattern on the main base container
enable_base_pattern = true;

// Type of pattern: "diamond", "hexagon", or "slot"
base_pattern_shape = "hexagon";

// Width of the base cutout
base_pattern_width = 15;

// Height of the base cutout (keep taller than width for safe overhangs)
base_pattern_height = 25;

// Number of vertical rows for the pattern on the base
base_pattern_rows = 3;

// Number of columns (shapes around the perimeter) for the base
base_pattern_columns = 12;

/* [Decorative Support-Free Patterns (Lid)] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_decorative_support_free_patterns_lid = false;
// Enable or disable the decorative FDM-safe hole pattern on the lid lip
enable_lid_pattern = true;

// Type of pattern for the lid: "diamond", "hexagon", or "slot"
lid_pattern_shape = "hexagon";

// Width of the lid cutout
lid_pattern_width = 12.2;

// Height of the lid cutout (must fit within the lid lip height)
lid_pattern_height = 20;

// Number of vertical rows for the pattern on the lid
lid_pattern_rows = 1.76;

// Number of columns around the lid
lid_pattern_columns = 23; 

/* [3D Printer Frame Mounting] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_3d_printer_frame_mounting = false;
// Add a flat bracket and slots for mounting on FDM extrusions (e.g., Ender, Prusa, 2020 profiles)
enable_printer_mount = true; 

// Width of the flat mounting face (enough to sit flush on standard extrusions)
mount_face_width = 32; 

// Thickness of the external mounting bracket flange
mount_thickness = 4; 

// Diameter of the mounting slots (5.2 clearance fits common M5 bolts and T-nuts perfectly)
mount_bolt_diameter = 9; 

// Length of the vertical mounting slots (makes it easy to adjust on different machine frames)
mount_slot_length = 30; 

// Depth of the internal flat area so screw heads don't bite into a curved internal surface
mount_inner_flat_depth = 4;

/* [Lid Fit] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_lid_fit = false;
// Tolerance gap between the lid and base for a smooth sliding fit
fit_clearance = 0.5;

/* [Visual Output] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_visual_output = false;
// Color of the base container
dispenser_base_color = "SteelBlue";

// Color of the removable lid
dispenser_lid_color = "LightGray";
$fn = 120;


/* [Hidden] */
inner_radius = roll_maximum_diameter / 2 + 2; 
outer_radius = inner_radius + wall_thickness;
body_height = roll_maximum_height + 5; 

lid_inner_radius = outer_radius + fit_clearance;
lid_outer_radius = lid_inner_radius + wall_thickness;
lid_lip_height = 39.5;

// Limit height for external bracket so lid slides over fully without hitting it
mount_bracket_height = body_height - lid_lip_height - 3;

// Z positioning for top and bottom mount slots
z_slot_top = mount_bracket_height - 10 - mount_slot_length/2;
z_slot_bottom = wall_thickness + 10 + mount_slot_length/2;

// Math for the jagged dispensing hole
tooth_outer_radius = hole_diameter / 2 + dispenser_tooth_depth / 2;
tooth_inner_radius = hole_diameter / 2 - dispenser_tooth_depth / 2;


// --- Built Container Base ---
color(dispenser_base_color)
difference() {
    union() {
        // Solid exterior cylinder form
        cylinder(h=body_height, r=outer_radius);
        
        if (enable_printer_mount) {
            // Flat external bracket that sits flush against the 3D printer frame extrusions
            translate([-mount_face_width/2, outer_radius - 0.5, 0])
            cube([mount_face_width, mount_thickness + 0.5, mount_bracket_height]);
            
            // Internal flat boss ensuring smooth seating for securing screw heads
            translate([-mount_face_width/2, inner_radius - mount_inner_flat_depth, wall_thickness])
            cube([mount_face_width, mount_inner_flat_depth + 1, body_height - wall_thickness]);
        }
    }
    
    // Hollow interior for holding the roll
    difference() {
        translate([0, 0, wall_thickness])
        cylinder(h=body_height + 1, r=inner_radius);
        
        // Prevent hollowing operation from removing the internal flat boss
        if (enable_printer_mount) {
            translate([-mount_face_width/2 - 0.1, inner_radius - mount_inner_flat_depth - 0.1, wall_thickness - 0.1])
            cube([mount_face_width + 0.2, mount_inner_flat_depth + 0.2, body_height + 0.2]);
        }
    }
    
    if (enable_printer_mount) {
        // Cut the top adjustable mounting slot
        translate([0, outer_radius + mount_thickness + 1, z_slot_top])
        rotate([90, 0, 0])
        linear_extrude(height=mount_thickness + (outer_radius - inner_radius) + mount_inner_flat_depth + 5)
        hull() {
            translate([0, mount_slot_length/2]) circle(d=mount_bolt_diameter);
            translate([0, -mount_slot_length/2]) circle(d=mount_bolt_diameter);
        }
        
        // Cut the bottom adjustable mounting slot
        translate([0, outer_radius + mount_thickness + 1, z_slot_bottom])
        rotate([90, 0, 0])
        linear_extrude(height=mount_thickness + (outer_radius - inner_radius) + mount_inner_flat_depth + 5)
        hull() {
            translate([0, mount_slot_length/2]) circle(d=mount_bolt_diameter);
            translate([0, -mount_slot_length/2]) circle(d=mount_bolt_diameter);
        }
    }

    // Cut Decorative Patterns on the Base
    if (enable_base_pattern) {
        let (z_start = wall_thickness + base_pattern_height / 2 + 5,
             z_end = body_height - lid_lip_height - base_pattern_height / 2 - 5,
             z_step = (base_pattern_rows > 1) ? (z_end - z_start) / (base_pattern_rows - 1) : 0,
             angle_step = 360 / base_pattern_columns)
        for (r = [0 : base_pattern_rows - 1]) {
            let (z = z_start + r * z_step)
            let (angle_offset = (r % 2 == 0) ? 0 : angle_step / 2)
            
            for (c = [0 : base_pattern_columns - 1]) {
                let (angle = c * angle_step + angle_offset)
                // Safety zone: avoid cutting through the printer mounting hardware area
                let (is_mount_zone = enable_printer_mount && (angle > 60 && angle < 120))
                
                if (!is_mount_zone) {
                    translate([cos(angle) * outer_radius, sin(angle) * outer_radius, z])
                    rotate([0, 0, angle])
                    pattern_cutout(base_pattern_shape, base_pattern_width, base_pattern_height, wall_thickness * 4);
                }
            }
        }
    }
}


// --- Removable Lid ---
// Located to the side to ensure one-click support-free FDM arrangement
color(dispenser_lid_color)
translate([outer_radius + lid_outer_radius + 15, 0, 0])
difference() {
    union() {
        // Flat top surface of the lid (sits flawlessly flush on the print bed)
        cylinder(h=wall_thickness, r=lid_outer_radius);
        
        // Circular lip that seamlessly slides downward over the main base container
        translate([0, 0, wall_thickness])
        difference() {
            cylinder(h=lid_lip_height, r=lid_outer_radius);
            
            translate([0, 0, -0.1])
            cylinder(h=lid_lip_height + 0.2, r=lid_inner_radius);
        }
    }
    
    // Central jagged hole crafted for swift dispensing and effortless wiping paper tears
    translate([0, 0, -1])
    linear_extrude(height = wall_thickness + 2)
    polygon([
        for(i = [0 : dispenser_tooth_count * 2 - 1])
        let(angle = i * 360 / (dispenser_tooth_count * 2))
        let(r = (i % 2 == 0) ? tooth_outer_radius : tooth_inner_radius)
        [r * cos(angle), r * sin(angle)]
    ]);
    
    // FDM-printable 45-degree internal chamfer structure guides paper straight toward extraction hole
    translate([0, 0, wall_thickness * 0.4])
    cylinder(h=wall_thickness * 0.6 + 0.1, r1=tooth_inner_radius - 0.5, r2=tooth_inner_radius - 0.5 + (wall_thickness * 0.6 + 0.1));

    // Cut Decorative Patterns on the Lid Lip
    if (enable_lid_pattern) {
        let (z_start = wall_thickness + lid_pattern_height / 2 + 4,
             z_end = wall_thickness + lid_lip_height - lid_pattern_height / 2 - 4,
             z_step = (lid_pattern_rows > 1) ? (z_end - z_start) / (lid_pattern_rows - 1) : 0,
             angle_step = 360 / lid_pattern_columns)
        for (r = [0 : lid_pattern_rows - 1]) {
            let (z = (lid_pattern_rows == 1) ? wall_thickness + lid_lip_height/2 : z_start + r * z_step)
            let (angle_offset = (r % 2 == 0) ? 0 : angle_step / 2)
            
            for (c = [0 : lid_pattern_columns - 1]) {
                let (angle = c * angle_step + angle_offset)
                translate([cos(angle) * lid_outer_radius, sin(angle) * lid_outer_radius, z])
                rotate([0, 0, angle])
                pattern_cutout(lid_pattern_shape, lid_pattern_width, lid_pattern_height, wall_thickness * 4);
            }
        }
    }
}


// --- Utility Modules ---

// Produces various geometric cavity shapes pointing outward along the X-axis for Boolean difference.
// Geometrically structured precisely for clean 3D printing without slicer supports.
module pattern_cutout(shape_type, w, h, depth) {
    rotate([90, 0, 90])
    linear_extrude(height = depth, center = true) {
        if (shape_type == "diamond") {
            polygon([
                [0, h/2],
                [w/2, 0],
                [0, -h/2],
                [-w/2, 0]
            ]);
        } else if (shape_type == "hexagon") {
            // Oriented hexagon prioritizing support-free angles on the top and bottom
            polygon([
                [0, h/2],
                [w/2, h/4],
                [w/2, -h/4],
                [0, -h/2],
                [-w/2, -h/4],
                [-w/2, h/4]
            ]);
        } else if (shape_type == "slot") {
            // Pill shape using hull between two circles
            hull() {
                translate([0, (h - w) / 2]) circle(d = w, $fn = 32);
                translate([0, -(h - w) / 2]) circle(d = w, $fn = 32);
            }
        }
    }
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
    _x=outer_radius+lid_outer_radius+15;
    _pg_loc0=[-outer_radius,0,body_height/2];
    _pg_loc1=[outer_radius,0,body_height];
    _pg_loc2=[_x+hole_diameter/2,0,wall_thickness];
    _pg_loc3=[_x,-lid_outer_radius,lid_lip_height/2];
    _pg_loc4=enable_printer_mount?[0,outer_radius+mount_thickness,z_slot_top]:undef;
    _pg_cards=[
        if(Labels_roll_and_wall_dimensions) [_pg_loc0,"Body",[
            _pg_line("roll_maximum_diameter",roll_maximum_diameter)],0],
        if(Labels_roll_and_wall_dimensions) [_pg_loc1,"Rim",[
            _pg_line("roll_maximum_height",roll_maximum_height),
            _pg_line("wall_thickness",wall_thickness)],0],
        if(Labels_tearing_hole_parameters) [_pg_loc2,"Tearing Hole Parameters",[
            _pg_line("hole_diameter",hole_diameter),
            _pg_line("dispenser_tooth_depth",dispenser_tooth_depth),
            _pg_line("dispenser_tooth_count",dispenser_tooth_count)],1],
        if(Labels_decorative_support_free_patterns_base) [_pg_loc0,"Body",[
            _pg_line("enable_base_pattern",enable_base_pattern),
            _pg_line("base_pattern_shape",base_pattern_shape),
            _pg_line("base_pattern_width",base_pattern_width),
            _pg_line("base_pattern_rows",base_pattern_rows),
            _pg_line("base_pattern_columns",base_pattern_columns)],2],
        if(Labels_decorative_support_free_patterns_base) [_pg_loc1,"Rim",[
            _pg_line("base_pattern_height",base_pattern_height)],2],
        if(Labels_decorative_support_free_patterns_lid) [_pg_loc3,"Decorative Support-Free Patterns (Lid)",[
            _pg_line("enable_lid_pattern",enable_lid_pattern),
            _pg_line("lid_pattern_shape",lid_pattern_shape),
            _pg_line("lid_pattern_width",lid_pattern_width),
            _pg_line("lid_pattern_height",lid_pattern_height),
            _pg_line("lid_pattern_rows",lid_pattern_rows),
            _pg_line("lid_pattern_columns",lid_pattern_columns)],3],
        if(Labels_3d_printer_frame_mounting) [_pg_loc4,"3D Printer Frame Mounting",[
            _pg_line("enable_printer_mount",enable_printer_mount),
            _pg_line("mount_face_width",mount_face_width),
            _pg_line("mount_thickness",mount_thickness),
            _pg_line("mount_bolt_diameter",mount_bolt_diameter),
            _pg_line("mount_slot_length",mount_slot_length),
            _pg_line("mount_inner_flat_depth",mount_inner_flat_depth)],4],
        if(Labels_lid_fit) [_pg_loc3,"Lid Fit",[
            _pg_line("fit_clearance",fit_clearance)],5],
        if(Labels_visual_output) [_pg_loc0,"Body",[
            _pg_line("dispenser_base_color",dispenser_base_color)],6],
        if(Labels_visual_output) [_pg_loc3,"Lid",[
            _pg_line("dispenser_lid_color",dispenser_lid_color)],6]
    ];
    _pg_layout(_pg_cards,[-outer_radius,-lid_outer_radius,0],[_x+lid_outer_radius,lid_outer_radius,body_height]);
}
if($preview && (Labels_roll_and_wall_dimensions ||
    Labels_tearing_hole_parameters ||
    Labels_decorative_support_free_patterns_base ||
    Labels_decorative_support_free_patterns_lid ||
    Labels_3d_printer_frame_mounting ||
    Labels_lid_fit ||
    Labels_visual_output)) _pg_annotations();
