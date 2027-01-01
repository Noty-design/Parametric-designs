/* ========================================================================== 

   Elfa Shelf Bracket Model for 3D Printing
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs
   
   Description: Elfa shelf bracket with customizable parameters for number of columns, 
   teeth, and dimensions.

    This file is intentionally heavily commented so future parameter and geometry
   changes are easier to make safely.
   ========================================================================== */ 



/* [Horizontal Layout] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_horizontal_layout = false;
// Number of vertical uprights spanned by the bracket.
number_of_columns = 1; // [1:1:12]
// Centre distance in mm between adjacent uprights.
column_spacing_x = 85; // 0.1

/* [Elfa Mount Settings] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_elfa_mount_settings = false;
// Number of teeth (vertical hooks) per column.
number_of_teeth = 2; // [1:1:20]
// The base width of the backplate covering one column group (mm).
bracket_width_per_column = 24;
// Thickness of the mounting plate in mm.
backplate_thickness = 3; // 0.01

/* [Elfa Slot Spacing (Horizontal)] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_elfa_slot_spacing_horizontal = false;
// Gap in mm between the inner edges of the two hook columns.
tooth_inner_distance = 8.3; // 0.1
// Outside span in mm. Keep it greater than the inner gap.
tooth_outer_distance = 13.5; // 0.1

/* [Orientation] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_orientation = false;
// Rotate around X in degrees to orient the mounting face.
model_rotation_x = 180; // [-360:1:360]
// Rotate around Y in degrees.
model_rotation_y = 0; // [-360:1:360]
// Rotate on the build plate in degrees.
model_rotation_z = 90; // [-360:1:360]

/* [Information Display] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_information_display = false;
// Show dimensions for inspection. Switch off before exporting the part.
show_measurement_text = false;

/* [Strength Optimization] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_strength_optimization = false;
// How deep the hooks penetrate interiorly (mm).
tooth_embed_depth = 3; // 0.01
// Chamfer/fillet radius at the base of the hook inside the backplate (mm).
tooth_root_chamfer = 2.5; // 0.01

/* [Slicer Layer Overlap Optimization] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_slicer_layer_overlap_optimization = false;
// To prevent the slicer from creating a weak flat layer joint, a 3D foundation taper forces intersecting perimeters (mm).
hook_base_width_fillet = 1; // 0.01
// Taper vertically up/down along the backplate (mm).
hook_base_height_fillet = 0; // 0.01
// Length of taper transitioning outwards into the main hook (mm).
hook_base_fillet_depth = 2; // 0.01

/* [Spacing & Height] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_spacing_height = false;
// Standard Elfa pitch vertically (Center-to-Center distance) (mm).
tooth_pitch_y = 32; // 0.01
// Distance from bottom of bracket to first tooth (mm).
tooth_vertical_offset = 1; // 0.01
// Margin above the top tooth (mm).
bracket_top_margin = 21; // 0.01

/* [Hook Profile (Elfa Style)] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_hook_profile_elfa_style = false;
// Depth penetrating the wall standard (mm).
tooth_depth = 12; // 0.01
// Front top height of the hook (mm).
tooth_top_y_front = 15; // 0.1
// Sloped rear top height for insertion (mm).
tooth_top_y_back = 12; // 0.1
// Vertical gap in mm between teeth. Keep below the vertical pitch.
tooth_gap_size = 20; // 0.01
// Clearance for standard wall thickness (mm).
notch_depth = 4.5; // 0.01
// Distance in mm from the hook tip to the bearing notch.
notch_distance_from_bottom = 7; // 0.1
// Bottom angle thickness matching notch (mm).
base_bottom_y = 8.8; // 0.1
// Angled tip for smoother insertion (mm).
hook_tip_chamfer = 2.5; // 0.01

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Bracket preview colour.
bracket_color = "#4682B4";
// Colour of the measurement labels.
text_color = "#FFFFFF";

/* [Resolution] */
// Curves in dimension text only. Zero uses automatic detail. The bracket has straight edges.
label_resolution = 0; // [0:4:96]

/* [Hidden] */
// --- Calculations ---
tooth_width = (tooth_outer_distance - tooth_inner_distance) / 2;
calculated_tooth_pitch_x = tooth_inner_distance + tooth_width;

// Räkna ut totala höjden på tanden baserat på pitch och gap
calculated_tooth_total_height = tooth_pitch_y - tooth_gap_size;

// Auto-calculate structural dimensions
bracket_height = tooth_vertical_offset + ((number_of_teeth - 1) * tooth_pitch_y) + bracket_top_margin;
total_bracket_width = (number_of_columns - 1) * column_spacing_x + bracket_width_per_column;

rotate([model_rotation_x, model_rotation_y, model_rotation_z]) {
    if (show_measurement_text) {
        color(text_color)
        translate([0, 0, bracket_height + 5])
        rotate([90, 0, 0])
        linear_extrude(1)
        union() {
            text($fn=label_resolution, text=str("Tandens Bredd: ", tooth_width, " mm"), size = 2.5, halign = "center", valign = "bottom");
            translate([0, -4, 0])
                text($fn=label_resolution, text=str("Beraknad Tandhojd: ", calculated_tooth_total_height, " mm"), size = 2.5, halign = "center", valign = "bottom");
        }
    }

    color(bracket_color)
    union() {
        // Main solid support backplate spanning across all columns
        translate([-total_bracket_width/2, -backplate_thickness, 0])
            cube([total_bracket_width, backplate_thickness, bracket_height]);

        // Generate hook groups for each column
        for (col = [0 : number_of_columns - 1]) {
            x_col_offset = (col - (number_of_columns - 1) / 2) * column_spacing_x;
            
            translate([x_col_offset, 0, 0]) {
                // Left reinforced tooth column
                translate([-calculated_tooth_pitch_x/2, 0, 0])
                    tooth_column();

                // Right reinforced tooth column
                translate([calculated_tooth_pitch_x/2, 0, 0])
                    tooth_column();
            }
        }
    }
}

module tooth_column() {
    // Lägsta punkten på kroken i förhållande till toppkanten i Y (Depth)
    hook_bottom_z = tooth_top_y_back - calculated_tooth_total_height;
    // Uträknat Z-värde för hacket baserat på avståndet från krokens botten
    actual_notch_z = hook_bottom_z + notch_distance_from_bottom;
    
    for (i = [0 : number_of_teeth - 1]) {
        z_pos = tooth_vertical_offset + (i * tooth_pitch_y);
        
        translate([0, 0, z_pos]) {
            // 1. The core constant-thickness hook profile
            // Polygon X -> Depth (Y), Polygon Y -> Height (Z)
            rotate([90, 0, 90])
            linear_extrude(height=tooth_width, center=true)
            polygon([
                [-tooth_embed_depth, base_bottom_y - tooth_root_chamfer], 
                [0, base_bottom_y],                                       
                [notch_depth, actual_notch_z],                              
                [notch_depth, hook_bottom_z],                               
                [tooth_depth - hook_tip_chamfer, hook_bottom_z],            
                [tooth_depth, hook_bottom_z + hook_tip_chamfer],            
                [tooth_depth, tooth_top_y_back],                          
                [0, tooth_top_y_front],                                   
                [-tooth_embed_depth, tooth_top_y_front + tooth_root_chamfer] 
            ]);
            
            // 2. The 3D Tapered Foundation for Slicer Adhesion
            // Gradually slopes from a widened base footprint down to the bare hook shape.
            if (hook_base_fillet_depth > 0) {
                y_target = hook_base_fillet_depth;
                
                // Interpolate matching heights to follow the exact slopes of the hook profile
                t_bottom = y_target / notch_depth;
                z_bottom_taper = base_bottom_y * (1 - t_bottom) + actual_notch_z * t_bottom;
                
                t_top = y_target / tooth_depth;
                z_top_taper = tooth_top_y_front * (1 - t_top) + tooth_top_y_back * t_top;
                
                hull() {
                    // Wide foundation base deeply bonded with the backplate surface
                    rotate([90, 0, 90])
                    linear_extrude(height=tooth_width + hook_base_width_fillet*2, center=true)
                    polygon([
                        [-0.1, base_bottom_y - hook_base_height_fillet],
                        [0.1, base_bottom_y - hook_base_height_fillet],
                        [0.1, tooth_top_y_front + hook_base_height_fillet],
                        [-0.1, tooth_top_y_front + hook_base_height_fillet]
                    ]);
                    
                    // Merging smoothly into the exact hook dimensions at 'y_target'
                    rotate([90, 0, 90])
                    linear_extrude(height=tooth_width, center=true)
                    polygon([
                        [y_target - 0.1, z_bottom_taper],
                        [y_target, z_bottom_taper],
                        [y_target, z_top_taper],
                        [y_target - 0.1, z_top_taper]
                    ]);
                }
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
    _b=max(total_bracket_width/2,bracket_height+5); _x=-(number_of_columns-1)*column_spacing_x/2;
        function _br(p)=_pg_rot(p,[model_rotation_x,model_rotation_y,model_rotation_z]);
    _pg_loc0=_br([_x,-backplate_thickness,bracket_height*.5]);
    _pg_loc1=_br([_x+calculated_tooth_pitch_x/2,tooth_depth,tooth_vertical_offset+tooth_top_y_back]);
    _pg_cards=[
        if(Labels_horizontal_layout) [_pg_loc0,"Horizontal Layout",[
            _pg_line("number_of_columns",number_of_columns),
            _pg_line("column_spacing_x",column_spacing_x)],0],
        if(Labels_elfa_mount_settings) [_pg_loc0,"Elfa Mount Settings",[
            _pg_line("number_of_teeth",number_of_teeth),
            _pg_line("bracket_width_per_column",bracket_width_per_column),
            _pg_line("backplate_thickness",backplate_thickness)],1],
        if(Labels_elfa_slot_spacing_horizontal) [_pg_loc1,"Elfa Slot Spacing (Horizontal)",[
            _pg_line("tooth_inner_distance",tooth_inner_distance),
            _pg_line("tooth_outer_distance",tooth_outer_distance)],2],
        if(Labels_orientation) [undef,"Orientation",[
            _pg_line("model_rotation_x",model_rotation_x),
            _pg_line("model_rotation_y",model_rotation_y),
            _pg_line("model_rotation_z",model_rotation_z)],3],
        if(Labels_information_display) [undef,"Information Display",[
            _pg_line("show_measurement_text",show_measurement_text)],4],
        if(Labels_strength_optimization) [_pg_loc1,"Strength Optimization",[
            _pg_line("tooth_embed_depth",tooth_embed_depth),
            _pg_line("tooth_root_chamfer",tooth_root_chamfer)],5],
        if(Labels_slicer_layer_overlap_optimization) [_pg_loc1,"Slicer Layer Overlap Optimization",[
            _pg_line("hook_base_width_fillet",hook_base_width_fillet),
            _pg_line("hook_base_height_fillet",hook_base_height_fillet),
            _pg_line("hook_base_fillet_depth",hook_base_fillet_depth)],6],
        if(Labels_spacing_height) [_pg_loc1,"Profile",[
            _pg_line("tooth_pitch_y",tooth_pitch_y),
            _pg_line("tooth_vertical_offset",tooth_vertical_offset)],7],
        if(Labels_spacing_height) [_pg_loc0,"Back",[
            _pg_line("bracket_top_margin",bracket_top_margin)],7],
        if(Labels_hook_profile_elfa_style) [_pg_loc1,"Hook Profile (Elfa Style)",[
            _pg_line("tooth_depth",tooth_depth),
            _pg_line("tooth_top_y_front",tooth_top_y_front),
            _pg_line("tooth_top_y_back",tooth_top_y_back),
            _pg_line("tooth_gap_size",tooth_gap_size),
            _pg_line("notch_depth",notch_depth),
            _pg_line("notch_distance_from_bottom",notch_distance_from_bottom),
            _pg_line("base_bottom_y",base_bottom_y)],8],
        if(Labels_hook_profile_elfa_style) [undef,"Hook Profile (Elfa Style) +",[
            _pg_line("hook_tip_chamfer",hook_tip_chamfer)],8],
        if(Labels_color) [_pg_loc0,"Back",[
            _pg_line("bracket_color",bracket_color)],9],
        if(Labels_color) [undef,"Color",[
            _pg_line("text_color",text_color)],9]
    ];
    _pg_layout(_pg_cards,[-_b,-_b,-_b],[_b,_b,_b]);
}
if($preview && (Labels_horizontal_layout ||
    Labels_elfa_mount_settings ||
    Labels_elfa_slot_spacing_horizontal ||
    Labels_orientation ||
    Labels_information_display ||
    Labels_strength_optimization ||
    Labels_slicer_layer_overlap_optimization ||
    Labels_spacing_height ||
    Labels_hook_profile_elfa_style ||
    Labels_color)) _pg_annotations();
