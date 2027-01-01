/* ========================================================================== 

   Minecraft Money Box Model for 3D Printing
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs
   
   DESCRIPTION
   -----------
   A block-shaped, Minecraft-inspired money box with a removable coin-slot lid,
   optional arms and legs, and independently selectable pixel patterns on all
   four vertical walls.  Patterns may be raised or recessed.

   COORDINATES AND UNITS
   ---------------------
   All dimensions are millimetres.  In the model's construction coordinates the
   body occupies X=0..body_width, Y=0..body_depth, and Z=0..body_height.  The
   front wall is at Y=0, the back at positive Y, the left at X=0, and the right
   at positive X.  Assembled mode recentres the body around global X/Y.

   PRINTING STRATEGY
   -----------------
   Raised pixels use 45-degree-style bevels to reduce unsupported overhangs.
   The lid includes a hollow locating plug and is flipped in print-layout mode.
   Colours are preview aids and are not retained by ordinary STL export.

   This file is intentionally heavily commented so future parameter and geometry
   changes are easier to understand and make safely.
   ========================================================================== */ 

/* [View and print layout] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_view_and_print_layout = false;
// Inspect the assembled bank or lay out the parts with the lid upside down.
display_mode = "print_layout"; // [assembled:Assembled, print_layout:Print layout]

/* [Size] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_size = false;
// Outside width along X in mm.
body_width = 120; // [60:5:140]
// Outside depth along Y in mm.
body_depth = 120; // [60:5:140]
// Height of the box in mm before fitting the lid.
body_height = 120; // [70:5:170]
// Thickness of the four vertical body walls.
wall_thickness = 3; // [2.4:0.2:6]
// Thickness retained beneath the hollow money compartment.
bottom_thickness = 3; // [3:0.5:8]

/* [Removable Lid] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_removable_lid = false;
// Thickness of the flat top plate.
lid_thickness = 4; // [3:0.5:7]
// Distance the lid extends beyond each outside body wall.
lid_overhang = 1.5; // [0.5:0.5:4]
// Depth of the locating plug that enters the body opening.
lid_plug_depth = 5; // [2:0.5:8]
// Wall thickness of the hollow locating plug.
lid_plug_wall = 2.4; // [1.6:0.2:4]
// Per-side fit clearance between plug and inside body walls.
lid_clearance = 0.35; // [0.15:0.05:0.7]
// Length and width of the rectangular coin opening through the lid.
coin_slot_length = 50; // [25:1:60]
// Narrow dimension of the slot in mm. Allow room for your thickest coin.
coin_slot_width = 6; // [3:0.5:10]

/* [Minecraft Patterns] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_minecraft_patterns = false;
// Design on the front wall. Choose Plain for a smooth face.
front_pattern = "creeper"; // [plain:Plain, creeper:Creeper, grass:Grass, stone:Stone, diamond_ore:Diamond ore, crafting:Crafting]
// Design on the back wall. Choose Plain for a smooth face.
back_pattern = "creeper"; // [plain:Plain, creeper:Creeper, grass:Grass, stone:Stone, diamond_ore:Diamond ore, crafting:Crafting]
// Design on the left wall. Choose Plain for a smooth face.
left_pattern = "crafting"; // [plain:Plain, creeper:Creeper, grass:Grass, stone:Stone, diamond_ore:Diamond ore, crafting:Crafting]
// Design on the right wall. Choose Plain for a smooth face.
right_pattern = "crafting"; // [plain:Plain, creeper:Creeper, grass:Grass, stone:Stone, diamond_ore:Diamond ore, crafting:Crafting]
// Raise the pixels above the wall or recess them into the surface.
pattern_mode = "raised"; // [raised:Raised, recessed:Recessed]
// Overall square span occupied by each wall's eight-by-eight pattern grid.
pattern_size = 76; // [60:2:76]
// Pixel gap in mm at the original 8 by 8 resolution.
pattern_gap = 3; // [0.5:0.1:3]
// Embed depth inside the wall for raised pixels, ensuring a reliable union.
pattern_depth = 0.7; // [0.3:0.1:2]
// Distance in mm that raised pixels project beyond the wall.
pattern_protrusion = 2; // [0.3:0.1:3]
// Cutter depth used when recessed pattern mode is selected.
pattern_recess_depth = 1.2; // [0.5:0.1:2.4]

/* [Arms and Legs] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_arms_and_legs = false;
// Independently enable block-style arm and leg pairs.
include_arms = false;
// Add a pair of feet under the box.
include_legs = false;
// Arm dimensions: outward width, front-to-back depth, and vertical height.
arm_width = 14; // [8:1:22]
// Front to back arm size in mm.
arm_depth = 20; // [10:1:30]
// Arm height in mm when arms are enabled.
arm_height = 68; // [35:1:95]
// Leg dimensions: side-to-side width, outward depth, and vertical height.
leg_width = 22; // [12:1:32]
// Front to back foot size in mm.
leg_depth = 15; // [8:1:25]
// Height of each foot in mm when legs are enabled.
leg_height = 36; // [20:2:55]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Preview colours assigned to the body, lid, limbs, and pixel details.
body_color = "ForestGreen";
// Lid preview colour.
lid_color = "DarkGreen";
// Preview colour for the arms and legs.
limb_color = "SeaGreen";
// Contrasting colour of the pixel details.
pattern_color = "LimeGreen";

/* [Resolution] */
// Pixels per side. Higher values subdivide each motif cell and scale the gap proportionally.
pattern_resolution = 8; // [8:8:24]

/* [Hidden] */
// Tiny overlap/overcut distance used to avoid coincident boolean surfaces.
preview_epsilon = 0.05;

// Derived inside opening dimensions after subtracting both wall thicknesses.
inner_width = body_width - 2 * wall_thickness;
inner_depth = body_depth - 2 * wall_thickness;

// Derived plug dimensions after applying fit clearance on both sides.
plug_outer_width = inner_width - 2 * lid_clearance;
plug_outer_depth = inner_depth - 2 * lid_clearance;

// Returns the occupied [column,row] coordinates for a named eight-by-eight motif.
// Each coordinate list is data only; wall_pattern() turns it into geometry.
tiles = pattern_resolution / 8;
pixel_gap = pattern_gap / tiles;
function pattern_cells(style) = tiles==1 ? motif(style) :
    [for (cell=motif(style), x=[0:tiles-1], y=[0:tiles-1]) cell*tiles+[x,y]];
function motif(style) =
    style == "creeper" ? [
        [1,1],[2,1],[5,1],[6,1],[1,2],[2,2],[5,2],[6,2],
        [3,3],[4,3],[3,4],[4,4],
        [2,5],[3,5],[4,5],[5,5],[2,6],[5,6],[2,7],[5,7]
    ] :
    style == "grass" ? [
        [0,0],[1,0],[2,0],[3,0],[4,0],[5,0],[6,0],[7,0],
        [0,1],[2,1],[3,1],[5,1],[7,1],[1,2],[2,2],[5,2],[6,2],
        [0,4],[3,3],[7,4],[1,6],[4,5],[6,7]
    ] :
    style == "stone" ? [
        [1,0],[1,1],[2,1],[2,2],[3,2],[5,0],[5,1],
        [6,3],[5,3],[5,4],[4,4],[2,5],[3,5],[2,6],[1,6],[1,7]
    ] :
    style == "diamond_ore" ? [
        [1,1],[2,0],[2,1],[2,2],[3,1],
        [5,3],[6,2],[6,3],[6,4],[7,3],
        [2,6],[3,5],[3,6],[3,7],[4,6]
    ] :
    style == "crafting" ? [
        [0,0],[1,0],[2,0],[5,0],[6,0],[7,0],
        [0,1],[2,1],[5,1],[7,1],[0,2],[1,2],[2,2],[5,2],[6,2],[7,2],
        [3,4],[4,4],[3,5],[4,5],[2,6],[5,6],[1,7],[6,7]
    ] : [];

// Calculates one pixel's common grid dimensions and wall-relative position,
// then forwards them to child geometry.  This utility centralizes the eight-cell
// grid math for extensions that choose to use child modules.
module pixel_coordinates(column, row, wall_name) {
    // Grid pitch includes both the solid pixel size and its surrounding gap.
    pixel_pitch = pattern_size / pattern_resolution;
    pixel_size = pixel_pitch - pixel_gap;

    // Front/back span along X; left/right span along Y.
    wall_span = (wall_name == "front" || wall_name == "back") ? body_width : body_depth;

    // Column zero starts at the wall-relative left edge of the centred pattern.
    horizontal_position = wall_span/2 - pattern_size/2 + column*pixel_pitch + pixel_gap/2;

    // Rows are numbered from the top of the pattern downward.
    vertical_position = body_height/2 + pattern_size/2 - (row+1)*pixel_pitch + pixel_gap/2;

    // Expose calculated values to the first child module as special arguments.
    children(0, pixel_size, horizontal_position, vertical_position);
}

// Builds one raised pixel on the requested wall.
// Every raised pixel has a support-conscious bevel between its embedded wall
// block and its smaller outside face.  Bevel depth is capped so a non-zero flat
// outer face always remains.
module raised_pixel(column, row, wall_name) {
    // Repeat the grid-position calculations locally because this module emits
    // differently oriented primitives for each wall.
    pixel_pitch = pattern_size / pattern_resolution;
    pixel_size = pixel_pitch - pixel_gap;
    horizontal_position = ((wall_name == "front" || wall_name == "back") ? body_width : body_depth)/2
                          - pattern_size/2 + column*pixel_pitch + pixel_gap/2;
    vertical_position = body_height/2 + pattern_size/2 - (row+1)*pixel_pitch + pixel_gap/2;
    bevel = min(pattern_protrusion, pixel_size/2-0.25);
    outer_size = pixel_size - 2*bevel;

    // Thin hull slices define the inner and outer boundaries of the bevel.
    skin = 0.04;

    if (wall_name == "front") {
        // Embedded front-wall block extends along positive Y.
        translate([horizontal_position, -preview_epsilon, vertical_position])
            cube([pixel_size, pattern_depth+preview_epsilon, pixel_size]);
        hull() {
            // Hull the full-size wall face to a smaller face at negative Y.
            translate([horizontal_position, -skin, vertical_position]) cube([pixel_size, skin, pixel_size]);
            translate([horizontal_position+bevel, -pattern_protrusion, vertical_position+bevel])
                cube([outer_size, skin, outer_size]);
        }
    } else if (wall_name == "back") {
        // Mirror placement to the back wall and project toward positive Y.
        translate([body_width-horizontal_position-pixel_size, body_depth-pattern_depth, vertical_position])
            cube([pixel_size, pattern_depth+preview_epsilon, pixel_size]);
        hull() {
            translate([body_width-horizontal_position-pixel_size, body_depth, vertical_position])
                cube([pixel_size, skin, pixel_size]);
            translate([body_width-horizontal_position-pixel_size+bevel,
                       body_depth+pattern_protrusion-skin, vertical_position+bevel])
                cube([outer_size, skin, outer_size]);
        }
    } else if (wall_name == "left") {
        // Rotate the conceptual pixel so depth runs along positive X, with the
        // visible bevel projecting toward negative X.
        translate([-preview_epsilon, body_depth-horizontal_position-pixel_size, vertical_position])
            cube([pattern_depth+preview_epsilon, pixel_size, pixel_size]);
        hull() {
            translate([-skin, body_depth-horizontal_position-pixel_size, vertical_position])
                cube([skin, pixel_size, pixel_size]);
            translate([-pattern_protrusion, body_depth-horizontal_position-pixel_size+bevel,
                       vertical_position+bevel]) cube([skin, outer_size, outer_size]);
        }
    } else if (wall_name == "right") {
        // Mirror the left-wall construction and project toward positive X.
        translate([body_width-pattern_depth, horizontal_position, vertical_position])
            cube([pattern_depth+preview_epsilon, pixel_size, pixel_size]);
        hull() {
            translate([body_width, horizontal_position, vertical_position])
                cube([skin, pixel_size, pixel_size]);
            translate([body_width+pattern_protrusion-skin, horizontal_position+bevel,
                       vertical_position+bevel]) cube([skin, outer_size, outer_size]);
        }
    }
}

// Creates either a full-depth recess cutter or a thin floor insert for one cell.
// floor=false emits the cutter used by hollow_bank_body(); floor=true emits the
// visible backing geometry added later in pattern_color.
module recessed_pixel(column, row, wall_name, floor=false) {
    pixel_pitch = pattern_size / pattern_resolution;
    pixel_size = pixel_pitch - pixel_gap;
    horizontal_position = ((wall_name == "front" || wall_name == "back") ? body_width : body_depth)/2
                          - pattern_size/2 + column*pixel_pitch + pixel_gap/2;
    vertical_position = body_height/2 + pattern_size/2 - (row+1)*pixel_pitch + pixel_gap/2;

    // The floor is intentionally thin and slightly overlapped to prevent gaps.
    floor_thickness = 0.2;
    used_depth = floor ? floor_thickness+0.1 : pattern_recess_depth+preview_epsilon;

    // Each branch maps the common pixel grid onto the corresponding wall plane.
    if (wall_name == "front")
        translate([horizontal_position,
                   floor ? pattern_recess_depth-floor_thickness : -preview_epsilon,
                   vertical_position]) cube([pixel_size, used_depth, pixel_size]);
    else if (wall_name == "back")
        translate([body_width-horizontal_position-pixel_size,
                   floor ? body_depth-pattern_recess_depth-0.1 : body_depth-pattern_recess_depth,
                   vertical_position]) cube([pixel_size, used_depth, pixel_size]);
    else if (wall_name == "left")
        translate([floor ? pattern_recess_depth-floor_thickness : -preview_epsilon,
                   body_depth-horizontal_position-pixel_size, vertical_position])
            cube([used_depth, pixel_size, pixel_size]);
    else if (wall_name == "right")
        translate([floor ? body_width-pattern_recess_depth-0.1 : body_width-pattern_recess_depth,
                   horizontal_position, vertical_position]) cube([used_depth, pixel_size, pixel_size]);
}

// Expands one named motif into individual pixel solids on one wall.
// operation selects raised relief, recess cutters, or recess-floor inserts.
module wall_pattern(style, wall_name, operation="raised") {
    if (style != "plain")
        for (cell = pattern_cells(style))
            if (operation == "raised") raised_pixel(cell[0], cell[1], wall_name);
            else if (operation == "cut") recessed_pixel(cell[0], cell[1], wall_name, false);
            else recessed_pixel(cell[0], cell[1], wall_name, true);
}

// Applies the chosen operation to all four independently configured walls.
module all_patterns(operation="raised") {
    wall_pattern(front_pattern, "front", operation);
    wall_pattern(back_pattern, "back", operation);
    wall_pattern(left_pattern, "left", operation);
    wall_pattern(right_pattern, "right", operation);
}

// Builds the hollow body and optionally subtracts recessed pattern cells.
module hollow_bank_body() {
    difference() {
        // Start with the complete outside block.
        cube([body_width, body_depth, body_height]);

        // Remove the money compartment from above the retained bottom thickness
        // through the open top of the body.
        translate([wall_thickness, wall_thickness, bottom_thickness])
            cube([inner_width, inner_depth, body_height-bottom_thickness+preview_epsilon]);
        if (pattern_mode == "recessed") all_patterns("cut");
    }
}

// Adds a matched pair of rectangular arms when enabled.
// Each arm overlaps its adjacent body wall by preview_epsilon for a sound union.
module arms() {
    if (include_arms) {
        translate([-arm_width, (body_depth-arm_depth)/2, 0])
            cube([arm_width+preview_epsilon, arm_depth, arm_height]);
        translate([body_width-preview_epsilon, (body_depth-arm_depth)/2, 0])
            cube([arm_width+preview_epsilon, arm_depth, arm_height]);
    }
}

// Adds two forward-projecting rectangular legs when enabled.
module legs() {
    if (include_legs) {
        // Keep a fixed central gap and mirror leg placement around body_width/2.
        leg_gap = 8;
        translate([body_width/2-leg_gap/2-leg_width, -leg_depth, 0])
            cube([leg_width, leg_depth+preview_epsilon, leg_height]);
        translate([body_width/2+leg_gap/2, -leg_depth, 0])
            cube([leg_width, leg_depth+preview_epsilon, leg_height]);
    }
}

// Combines the body, selected pattern treatment, and optional limbs.
// Recessed pattern floors are added after the body has had matching cavities cut.
module bank_body_complete() {
    union() {
        color(body_color) hollow_bank_body();
        color(pattern_color)
            if (pattern_mode == "raised") all_patterns("raised");
            else all_patterns("floor");
        color(limb_color) arms();
        color(limb_color) legs();
    }
}

// Creates the removable lid, hollow locating plug, and through coin slot.
module removable_lid() {
    difference() {
        union() {
            // Flat lid plate overhangs the body equally on all four sides.
            translate([-lid_overhang, -lid_overhang, 0])
                cube([body_width+2*lid_overhang, body_depth+2*lid_overhang, lid_thickness]);
            difference() {
                // Outer plug enters the body opening below the lid plate.
                translate([wall_thickness+lid_clearance, wall_thickness+lid_clearance, -lid_plug_depth])
                    cube([plug_outer_width, plug_outer_depth, lid_plug_depth+preview_epsilon]);
                // Remove the plug interior, leaving lid_plug_wall on every side.
                translate([wall_thickness+lid_clearance+lid_plug_wall,
                           wall_thickness+lid_clearance+lid_plug_wall,
                           -lid_plug_depth-preview_epsilon])
                    cube([plug_outer_width-2*lid_plug_wall,
                          plug_outer_depth-2*lid_plug_wall,
                          lid_plug_depth+2*preview_epsilon]);
            }
        }

        // Cut the centred coin slot fully through the lid plate.
        translate([body_width/2-coin_slot_length/2,
                   body_depth/2-coin_slot_width/2, -preview_epsilon])
            cube([coin_slot_length, coin_slot_width, lid_thickness+2*preview_epsilon]);
    }
}

// Top-level display dispatcher.
if (display_mode == "assembled") {
    // Recentre the body around global X/Y, then place the lid at body_height.
    translate([-body_width/2, -body_depth/2, 0]) bank_body_complete();
    color(lid_color) translate([-body_width/2, -body_depth/2, body_height]) removable_lid();
} else {
    // Keep the body at its construction origin and place the inverted lid beside
    // it.  The offset includes possible arm width plus additional clearance.
    bank_body_complete();
    color(lid_color)
        translate([body_width+arm_width+24, body_depth, lid_thickness])
            rotate([180,0,0]) removable_lid();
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
    _p=display_mode!="assembled"; _w=body_width; _d=body_depth; _h=body_height;
        _x=_p?_w/2:0; _y=_p?_d/2:0; _lid=_p?[1.5*_w+arm_width+24,_y,lid_thickness]:[0,0,_h+lid_thickness];
    _pg_loc0=[_x+_w/2,_y,_h];
    _pg_loc1=_lid+[-_w*.4,0,0];
    _pg_loc2=_lid+[coin_slot_length/2,0,0];
    _pg_loc3=[_x,_y-_d/2,_h/2];
    _pg_loc4=include_arms?[_x-_w/2-arm_width/2,_y,arm_height/2]:undef;
    _pg_loc5=include_legs?[_x+4+leg_width/2,_y-_d/2-leg_depth/2,leg_height/2]:undef;
    _pg_cards=[
        if(Labels_view_and_print_layout) [undef,"View and print layout",[
            _pg_line("display_mode",display_mode)],0],
        if(Labels_size) [_pg_loc0,"Size",[
            _pg_line("body_width",body_width),
            _pg_line("body_depth",body_depth),
            _pg_line("body_height",body_height),
            _pg_line("wall_thickness",wall_thickness),
            _pg_line("bottom_thickness",bottom_thickness)],1],
        if(Labels_removable_lid) [_pg_loc1,"Lid",[
            _pg_line("lid_thickness",lid_thickness),
            _pg_line("lid_overhang",lid_overhang),
            _pg_line("lid_plug_depth",lid_plug_depth),
            _pg_line("lid_plug_wall",lid_plug_wall),
            _pg_line("lid_clearance",lid_clearance)],2],
        if(Labels_removable_lid) [_pg_loc2,"Slot",[
            _pg_line("coin_slot_length",coin_slot_length),
            _pg_line("coin_slot_width",coin_slot_width)],2],
        if(Labels_minecraft_patterns) [_pg_loc3,"Minecraft Patterns",[
            _pg_line("front_pattern",front_pattern),
            _pg_line("back_pattern",back_pattern),
            _pg_line("left_pattern",left_pattern),
            _pg_line("right_pattern",right_pattern),
            _pg_line("pattern_mode",pattern_mode),
            _pg_line("pattern_size",pattern_size),
            _pg_line("pattern_gap",pattern_gap)],3],
        if(Labels_minecraft_patterns) [undef,"Minecraft Patterns +",[
            _pg_line("pattern_depth",pattern_depth),
            _pg_line("pattern_protrusion",pattern_protrusion),
            _pg_line("pattern_recess_depth",pattern_recess_depth)],3],
        if(Labels_arms_and_legs) [_pg_loc4,"Arm",[
            _pg_line("include_arms",include_arms),
            _pg_line("arm_width",arm_width),
            _pg_line("arm_depth",arm_depth),
            _pg_line("arm_height",arm_height)],4],
        if(Labels_arms_and_legs) [_pg_loc5,"Leg",[
            _pg_line("include_legs",include_legs),
            _pg_line("leg_width",leg_width),
            _pg_line("leg_depth",leg_depth),
            _pg_line("leg_height",leg_height)],4],
        if(Labels_color) [_pg_loc0,"Box",[
            _pg_line("body_color",body_color)],5],
        if(Labels_color) [_pg_loc1,"Lid",[
            _pg_line("lid_color",lid_color)],5],
        if(Labels_color) [_pg_loc4,"Arm",[
            _pg_line("limb_color",limb_color)],5],
        if(Labels_color) [_pg_loc3,"Front",[
            _pg_line("pattern_color",pattern_color)],5]
    ];
    _pg_layout(_pg_cards,[-_w/2,-_d/2,0],[_p?2*_w+arm_width+24:_w,_d,_h+lid_thickness]);
}
if($preview && (Labels_view_and_print_layout ||
    Labels_size ||
    Labels_removable_lid ||
    Labels_minecraft_patterns ||
    Labels_arms_and_legs ||
    Labels_color)) _pg_annotations();
