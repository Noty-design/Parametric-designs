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
// Number of vertical uprights spanned by the bracket.
number_of_columns = 1; // [1:1:12]
// Centre distance in mm between adjacent uprights.
column_spacing_x = 85; // 0.1

/* [Elfa Mount Settings] */
// Number of teeth (vertical hooks) per column.
number_of_teeth = 2; // [1:1:20]
// The base width of the backplate covering one column group (mm).
bracket_width_per_column = 24;
// Thickness of the mounting plate in mm.
backplate_thickness = 3; // 0.01

/* [Elfa Slot Spacing (Horizontal)] */
// Gap in mm between the inner edges of the two hook columns.
tooth_inner_distance = 8.3; // 0.1
// Outside span in mm. Keep it greater than the inner gap.
tooth_outer_distance = 13.5; // 0.1

/* [Orientation] */
// Rotate around X in degrees to orient the mounting face.
model_rotation_x = 180; // [-360:1:360]
// Rotate around Y in degrees.
model_rotation_y = 0; // [-360:1:360]
// Rotate on the build plate in degrees.
model_rotation_z = 90; // [-360:1:360]

/* [Information Display] */
// Show dimensions for inspection. Switch off before exporting the part.
show_measurement_text = false;

/* [Strength Optimization] */
// How deep the hooks penetrate interiorly (mm).
tooth_embed_depth = 3; // 0.01
// Chamfer/fillet radius at the base of the hook inside the backplate (mm).
tooth_root_chamfer = 2.5; // 0.01

/* [Slicer Layer Overlap Optimization] */
// To prevent the slicer from creating a weak flat layer joint, a 3D foundation taper forces intersecting perimeters (mm).
hook_base_width_fillet = 1; // 0.01
// Taper vertically up/down along the backplate (mm).
hook_base_height_fillet = 0; // 0.01
// Length of taper transitioning outwards into the main hook (mm).
hook_base_fillet_depth = 2; // 0.01

/* [Spacing & Height] */
// Standard Elfa pitch vertically (Center-to-Center distance) (mm).
tooth_pitch_y = 32; // 0.01
// Distance from bottom of bracket to first tooth (mm).
tooth_vertical_offset = 1; // 0.01
// Margin above the top tooth (mm).
bracket_top_margin = 21; // 0.01

/* [Hook Profile (Elfa Style)] */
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