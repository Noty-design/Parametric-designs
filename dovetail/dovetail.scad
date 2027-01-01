/* ========================================================================== 
   Dovetail Model for 3D Printing
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs
   
   Description: Dovetail from the box/bin model, extracted and parameterized. 
   The dovetail can be screwed or glued to the back of what is mounted. 
   Designed by Notydesign.  
   Comments and documentation added for easier maintenance.  

    This file is intentionally heavily commented so future parameter and geometry
   changes are easier to make safely.
   ========================================================================== */ 

// All dimensions in this file are millimeters. 
// X is width, Y is depth/thickness, and Z is height. 

/* [Display options] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_display_options = false;
// Shows the male dovetail part.
show_dovetail = true;
// Shows the female bracket part.
show_bracket = true;
// Rotates the preview 180 degrees around the Y axis so the stop is mirrored.
mirror_backstop = false;
// Offset the socket along Y in mm to separate the parts in the preview.
distance_between_brackets = -5.0; // 0.1

/* [Rail dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_rail_dimensions = false;
// Outer width in mm. Use a larger value than the neck width.
dovetail_width_wide = 22; // 0.01
// Neck width in mm where the rail meets the plate.
dovetail_width_narrow = 15; // 0.01
// Sets how far the dovetail profile projects in the Y direction (mm).
dovetail_depth = 4.5; // 0.01
// Fit allowance in mm. Increase if the rail is difficult to insert.
dovetail_tolerance = 0.25; // 0.01
// Width of the male mounting plate (mm).
dovetail_plate_width = 24; // 0.01
// Thickness of the male mounting plate (mm).
dovetail_plate_thickness = 2.4; // 0.01
// Total height of the male dovetail part (mm).
dovetail_plate_height = 70; // 0.1

/* [Rail screw holes] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_rail_screw_holes = false;
// Enables through screw holes in the male part.
show_dovetail_screw_holes = true;
// Number of screw holes per row in the X direction.
dovetail_screw_count = 2;
// Number of screw rows in the Z direction.
dovetail_screw_row_count = 1;
// Center-to-center spacing between screw rows (mm).
dovetail_screw_row_spacing = 20; // 0.1
// Margin from each side edge to the outermost screw hole (mm).
dovetail_screw_edge_margin = 6; // 0.01
// Diameter of the male screw holes (mm).
mount_screw_hole_diameter = 4; // 0.01

/* [Rail recesses] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_rail_recesses = false;
// Choose a flat head, cylindrical head or captured hex nut on the rail.
male_screw_countersink_style = "none"; // [none:None, cone:Conical, cylinder:Cylindrical, nut:Hex nut]
// Face of the rail to recess around each screw hole.
male_screw_countersink_side = "back"; // [front:Front, back:Back, both:Both faces]
// Outer diameter of the male countersink (mm).
male_screw_countersink_diameter = 8; // 0.01
// Sets how deep the male countersink cuts into the part (mm).
male_screw_countersink_depth = 1.6; // 0.01
// Nominal metric thread for a hexagonal nut pocket in the rail.
male_screw_nut_size = "M4"; // [M2, M3, M4, M5, M6, M7, M8, M9, M10, M11, M12, M13, M14]

/* [Socket dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_socket_dimensions = false;
// Adds extra height above the nominal male-part height (mm).
dovetail_female_extra_height = 5; // 0.1
// Adds extra side material to the female block (mm).
dovetail_female_extra_width = 0; // 0.01
// Adds outside 45-degree strengthening ribs when greater than zero (mm).
dovetail_female_rail_rib_depth = 0; // 0.01
// Keeps a small solid bridge above the stop so the bracket remains one connected body (mm).
dovetail_female_backstop_bridge_height = 0.6; // 0.1
// Stop height below the slot so the male part cannot slide through (mm).
female_backstop = 5.0; // 0.1

/* [Socket screw holes] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_socket_screw_holes = false;
// Enables through screw holes in the female part.
show_female_screw_holes = true;
// Number of female screw holes per row in the X direction.
dovetail_female_screw_count = 2;
// Number of female screw rows in the Z direction.
dovetail_female_screw_row_count = 1;
// Center-to-center spacing between female screw rows (mm).
dovetail_female_screw_row_spacing = 20; // 0.1
// Margin from each female side edge to the outermost screw hole (mm).
dovetail_female_screw_edge_margin = 6; // 0.01
// Diameter of the female screw holes (mm).
dovetail_female_mount_screw_hole_diameter = 4; // 0.01

/* [Nut fit] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_nut_fit = false;
// Extra space across the flats of the nut in mm. Increase for a looser fit.
metric_nut_countersink_clearance = 0.25; // 0.01

/* [Socket recesses] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_socket_recesses = false;
// Choose a flat head, cylindrical head or captured hex nut on the socket.
female_screw_countersink_style = "none"; // [none:None, cone:Conical, cylinder:Cylindrical, nut:Hex nut]
// Face of the socket to recess around each screw hole.
female_screw_countersink_side = "front"; // [front:Front, back:Back, both:Both faces]
// Outer diameter of the female countersink (mm).
female_screw_countersink_diameter = 8; // 0.01
// Sets how deep the female countersink cuts into the part (mm).
female_screw_countersink_depth = 1.6; // 0.01
// Nominal metric thread for a hexagonal nut pocket in the socket.
female_screw_nut_size = "M4"; // [M2, M3, M4, M5, M6, M7, M8, M9, M10, M11, M12, M13, M14]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Main colour for the rail and bracket.
color = "#4682B4";
// Change to override the main colour on the bracket.
bracket_color = "#4682B4";

/* [Resolution] */
// Reference facets for circular details. Smaller features use proportionally fewer segments.
resolution = 64; // [32:8:128]

/* [Hidden] */
/* Main preview */ // Starts the top-level rendering logic.
if (mirror_backstop) { // Uses a rotated render group when the mirrored view is enabled.
    translate([0, 0, dovetail_plate_height]) // Moves the model upward before rotation so it stays near the work plane.
    rotate([0, 180, 0]) { // Rotates the selected preview geometry 180 degrees around the Y axis.
        if (show_dovetail) { // Checks whether the male part should be displayed.
            dovetail_male(); // Renders the male dovetail part.
        } // Ends the mirrored male-part visibility check.
        if (show_bracket) { // Checks whether the female bracket should be displayed.
            dovetail_female(); // Renders the female bracket part.
        } // Ends the mirrored female-part visibility check.
    } // Ends the rotated preview group.
} else { // Uses the normal orientation when mirroring is disabled.
    if (show_dovetail) { // Checks whether the male part should be displayed.
        dovetail_male(); // Renders the male dovetail part.
    } // Ends the male-part visibility check.
    if (show_bracket) { // Checks whether the female bracket should be displayed.
        dovetail_female(); // Renders the female bracket part.
    } // Ends the female-part visibility check.
} // Ends the top-level rendering logic.

module dovetail_male() { // Defines the male part with plate, dovetail profile, and optional screw holes.
    color(color) // Applies the preview color to the male part.
    difference() { // Creates the final shape by subtracting holes from the solid geometry.
        union() { // Combines the mounting plate and dovetail profile into one body.
            translate([-dovetail_plate_width / 2, 0, 0]) // Centers the mounting plate in the X direction.
            cube([dovetail_plate_width, dovetail_plate_thickness, dovetail_plate_height]); // Creates the flat mounting plate.

            translate([0, 0, dovetail_plate_height / 2]) // Moves the profile so it is centered over the part height.
            hull() { // Builds a trapezoid-like dovetail profile between two thin rectangles.
                translate([0, -0.01, 0]) // Places the narrow profile line near the plate face.
                cube([dovetail_width_narrow, 0.01, dovetail_plate_height], center = true); // Creates the narrow side of the dovetail profile.

                translate([0, -dovetail_depth, 0]) // Places the wide profile line at the outer Y position.
                cube([dovetail_width_wide, 0.01, dovetail_plate_height], center = true); // Creates the wide side of the dovetail profile.
            } // Ends the hull used for the male profile.
        } // Ends the male solid geometry.

        if (show_dovetail_screw_holes) { // Cuts screw holes only when the setting is enabled.
            hole_positions = (dovetail_screw_count == 1) ? [0] // Uses the center position when only one screw hole is requested.
                : [for (i = [0 : dovetail_screw_count - 1]) // Calculates multiple screw holes evenly across the plate width.
                    -dovetail_plate_width / 2 + dovetail_screw_edge_margin + i * (dovetail_plate_width - 2 * dovetail_screw_edge_margin) / max(1, dovetail_screw_count - 1)]; // Returns X positions with edge margins.
            row_count = max(1, dovetail_screw_row_count); // Ensures at least one screw row is used.
            row_positions = (row_count == 1) ? [dovetail_plate_height / 2] // Centers a single row on the part height.
                : [for (r = [0 : row_count - 1]) // Calculates multiple rows in the Z direction.
                    dovetail_plate_height / 2 - ((row_count - 1) * dovetail_screw_row_spacing) / 2 + r * dovetail_screw_row_spacing]; // Returns Z positions centered around the part midpoint.
            for (x_pos = hole_positions) { // Iterates over every calculated X position.
                for (z_pos = row_positions) { // Iterates over every calculated Z position.
                    screw_hole_with_countersink( // Cuts one through hole and any requested countersink.
                        x_pos = x_pos, // Passes the screw-hole X position.
                        y_pos = dovetail_plate_thickness / 2, // Places the cutter through the plate in the Y direction.
                        z_pos = z_pos, // Passes the screw-hole Z position.
                        hole_length = dovetail_depth + dovetail_plate_thickness + 5, // Makes the cutter longer than the part so it fully clears the geometry.
                        hole_diameter = mount_screw_hole_diameter, // Passes the male screw-hole diameter.
                        countersink_style = male_screw_countersink_style, // Passes the selected countersink style.
                        countersink_side = male_screw_countersink_side, // Passes the selected countersink side.
                        countersink_diameter = male_screw_countersink_diameter, // Passes the countersink diameter.
                        countersink_depth = male_screw_countersink_depth, // Passes the countersink depth.
                        nut_size = male_screw_nut_size, // Passes the selected male nut-pocket size.
                        front_surface_y = -dovetail_depth, // Defines the front surface at the dovetail side.
                        back_surface_y = dovetail_plate_thickness // Defines the back surface at the plate side.
                    ); // Ends the hole-and-countersink cutter call.
                } // Ends the Z-position loop.
            } // Ends the X-position loop.
        } // Ends the male screw-hole condition.
    } // Ends the male difference operation.
} // Ends the male dovetail module.

module dovetail_female() { // Defines the female bracket with receiving slot, stop, ribs, and screw holes.
    dovetail_female_width = dovetail_plate_width + dovetail_female_extra_width; // Calculates the total female block width.
    dovetail_female_bridge_height = min(dovetail_female_backstop_bridge_height, max(0, dovetail_female_extra_height)); // Limits the bridge height to the available extra height.
    dovetail_female_slot_height = dovetail_plate_height + dovetail_female_extra_height - dovetail_female_bridge_height + 0.1; // Calculates the slot cutter height with a small overlap.

    color(bracket_color=="#4682B4" ? color : bracket_color)
    translate([0, distance_between_brackets, 0]) // Moves the female bracket in Y for a clearer preview.
    difference() { // Creates the female bracket by subtracting slot and holes from the block.
        union() { // Combines the solid block and optional ribs.
            translate([-dovetail_female_width / 2, -dovetail_depth - dovetail_plate_thickness - dovetail_tolerance, -female_backstop]) // Places the block with the stop below the zero plane.
            cube([dovetail_female_width, dovetail_depth + dovetail_plate_thickness + dovetail_tolerance, dovetail_plate_height + dovetail_female_extra_height + female_backstop]); // Creates the solid receiving block.

            if (dovetail_female_rail_rib_depth > 0) { // Adds ribs only when rib depth is enabled.
                female_rail_ribs(dovetail_female_width, dovetail_female_rail_rib_depth); // Creates strengthening ribs along the outside of the slot rails.
            } // Ends the rib condition.
        } // Ends the female solid geometry.

        translate([0, 0, dovetail_female_bridge_height + dovetail_female_slot_height / 2]) // Positions the slot cutter above the stop and bridge.
        hull() { // Builds a trapezoid-like negative volume matching the male profile.
            translate([0, 0, 0]) // Places the narrow negative profile line at the slot front.
            cube([dovetail_width_narrow + dovetail_tolerance, 0.01, dovetail_female_slot_height], center = true); // Cuts the narrow slot side with tolerance.

            translate([0, -dovetail_depth, 0]) // Places the wide negative profile line farther back in the slot.
            cube([dovetail_width_wide + dovetail_tolerance, 0.01, dovetail_female_slot_height], center = true); // Cuts the wide slot side with tolerance.
        } // Ends the hull used to cut the female slot.

        if (show_female_screw_holes) { // Cuts female screw holes only when the setting is enabled.
            female_front_screw_surface_y = -dovetail_depth; // Defines the slot-bottom/front surface Y position for countersinks.
            female_back_screw_surface_y = -dovetail_depth - dovetail_plate_thickness - dovetail_tolerance; // Defines the back surface Y position for countersinks.

            hole_positions = (dovetail_female_screw_count == 1) ? [0] // Uses the center position when only one female screw hole is requested.
                : [for (i = [0 : dovetail_female_screw_count - 1]) // Calculates multiple female screw holes evenly across the width.
                    -dovetail_female_width / 2 + dovetail_female_screw_edge_margin + i * (dovetail_female_width - 2 * dovetail_female_screw_edge_margin) / max(1, dovetail_female_screw_count - 1)]; // Returns X positions with female edge margins.

            row_count = max(1, dovetail_female_screw_row_count); // Ensures at least one female screw row is used.
            row_positions = (row_count == 1) ? [dovetail_plate_height / 2 + dovetail_female_extra_height / 2] // Centers a single row over the active female height.
                : [for (r = [0 : row_count - 1]) // Calculates multiple female rows in the Z direction.
                    dovetail_plate_height / 2 + dovetail_female_extra_height / 2 - ((row_count - 1) * dovetail_female_screw_row_spacing) / 2 + r * dovetail_female_screw_row_spacing]; // Returns Z positions centered around the female bracket.

            for (x_pos = hole_positions) { // Iterates over every calculated female X position.
                for (z_pos = row_positions) { // Iterates over every calculated female Z position.
                    screw_hole_with_countersink( // Cuts one female through hole and any requested countersink.
                        x_pos = x_pos, // Passes the screw-hole X position.
                        y_pos = -dovetail_plate_thickness / 2, // Places the cutter through the female block wall.
                        z_pos = z_pos, // Passes the screw-hole Z position.
                        hole_length = dovetail_depth + dovetail_plate_thickness + 6, // Makes the cutter long enough to fully clear the female wall.
                        hole_diameter = dovetail_female_mount_screw_hole_diameter, // Passes the female screw-hole diameter.
                        countersink_style = female_screw_countersink_style, // Passes the female countersink style.
                        countersink_side = female_screw_countersink_side, // Passes the female countersink side.
                        countersink_diameter = female_screw_countersink_diameter, // Passes the female countersink diameter.
                        countersink_depth = female_screw_countersink_depth, // Passes the female countersink depth.
                        nut_size = female_screw_nut_size, // Passes the selected female nut-pocket size.
                        front_surface_y = female_front_screw_surface_y, // Defines the female front surface for countersinking.
                        back_surface_y = female_back_screw_surface_y // Defines the female back surface for countersinking.
                    ); // Ends the female hole-and-countersink cutter call.
                } // Ends the female Z-position loop.
            } // Ends the female X-position loop.
        } // Ends the female screw-hole condition.
    } // Ends the female difference operation.
} // Ends the female bracket module.

module female_rail_ribs(female_width, rib_depth) { // Defines optional outside strengthening ribs for the female bracket.
    rib_height = dovetail_plate_height + dovetail_female_extra_height + female_backstop; // Calculates the full rib height including the stop.
    rib_y_back = -dovetail_depth - dovetail_plate_thickness - dovetail_tolerance; // Defines the back Y position of each rib.
    rib_y_front = -dovetail_depth; // Defines the front Y position of each rib near the slot.
    rib_width = min(rib_depth, max(0.01, dovetail_female_extra_width / 2 + (dovetail_plate_width - dovetail_width_wide - dovetail_tolerance) / 2)); // Limits rib width so it fits beside the slot.

    for (side = [-1, 1]) { // Creates one rib on the left side and one on the right side.
        hull() { // Builds a tapered rib between a wider rear edge and a narrow front edge.
            translate([side * (female_width / 2 - rib_width / 2), rib_y_back, rib_height / 2 - female_backstop]) // Places the wide rear edge of the rib.
            cube([rib_width, 0.01, rib_height], center = true); // Creates the wide rear rib face.

            translate([side * (female_width / 2 - rib_width / 2), rib_y_front, rib_height / 2 - female_backstop]) // Places the narrow front edge of the rib.
            cube([0.01, 0.01, rib_height], center = true); // Creates the rib tip near the slot.
        } // Ends the hull for one rib.
    } // Ends the side loop for the ribs.
} // Ends the rib module.

module screw_hole_with_countersink( // Defines a through hole with an optional countersink.
    x_pos, // Receives the hole X position.
    y_pos, // Receives the hole Y position.
    z_pos, // Receives the hole Z position.
    hole_length, // Receives the cutting length of the hole.
    hole_diameter, // Receives the hole diameter.
    countersink_style, // Receives the countersink style.
    countersink_side, // Receives which side should be countersunk.
    countersink_diameter, // Receives the countersink diameter.
    countersink_depth, // Receives the countersink depth.
    nut_size, // Receives the selected metric nut-pocket size.
    front_surface_y, // Receives the front surface Y position.
    back_surface_y // Receives the back surface Y position.
) { // Starts the hole module body.
    translate([x_pos, y_pos, z_pos]) // Places the cylinder where the hole should be cut.
    rotate([90, 0, 0]) // Rotates the cylinder so the hole runs along the Y axis.
    cylinder(h = hole_length, d = hole_diameter, center = true, $fn = round(48*resolution/64)); // Creates the negative cylinder for the round through hole.

    if (countersink_style != "none" && countersink_depth > 0) { // Creates countersinks only when a style and positive depth are set.
        if (countersink_side == "front" || countersink_side == "both") { // Checks whether the front side should be countersunk.
            screw_countersink_at( // Cuts one countersink at the front surface.
                x_pos = x_pos, // Passes the hole X position.
                surface_y = front_surface_y, // Passes the front surface Y position.
                z_pos = z_pos, // Passes the hole Z position.
                hole_diameter = hole_diameter, // Passes the through-hole diameter.
                countersink_style = countersink_style, // Passes the countersink style.
                countersink_diameter = countersink_diameter, // Passes the countersink diameter.
                countersink_depth = countersink_depth, // Passes the countersink depth.
                nut_size = nut_size, // Passes the selected metric nut-pocket size.
                inward_direction_y = (front_surface_y < back_surface_y) ? 1 : -1 // Calculates the inward cutting direction from the front surface.
            ); // Ends the front countersink call.
        } // Ends the front countersink condition.

        if (countersink_side == "back" || countersink_side == "both") { // Checks whether the back side should be countersunk.
            screw_countersink_at( // Cuts one countersink at the back surface.
                x_pos = x_pos, // Passes the hole X position.
                surface_y = back_surface_y, // Passes the back surface Y position.
                z_pos = z_pos, // Passes the hole Z position.
                hole_diameter = hole_diameter, // Passes the through-hole diameter.
                countersink_style = countersink_style, // Passes the countersink style.
                countersink_diameter = countersink_diameter, // Passes the countersink diameter.
                countersink_depth = countersink_depth, // Passes the countersink depth.
                nut_size = nut_size, // Passes the selected metric nut-pocket size.
                inward_direction_y = (back_surface_y < front_surface_y) ? 1 : -1 // Calculates the inward cutting direction from the back surface.
            ); // Ends the back countersink call.
        } // Ends the back countersink condition.
    } // Ends the countersink logic.
} // Ends the hole-with-countersink module.

function nut_corner_to_corner_diameter(nut_size, hole_diameter) = // Converts the selected nut size to a hex corner-to-corner diameter.
    max((metric_nut_across_flats(nut_size) + metric_nut_countersink_clearance) / cos(30), hole_diameter / cos(30)); // Keeps the hex pocket at least as wide as the round hole.

function metric_nut_across_flats(nut_size) = // Returns common ISO metric hex nut flat-to-flat width in millimeters.
    nut_size == "M2" ? 4 :
    nut_size == "M3" ? 5.5 :
    nut_size == "M4" ? 7 :
    nut_size == "M5" ? 8 :
    nut_size == "M6" ? 10 :
    nut_size == "M7" ? 11 :
    nut_size == "M8" ? 13 :
    nut_size == "M9" ? 15 :
    nut_size == "M10" ? 17 :
    nut_size == "M11" ? 18 :
    nut_size == "M12" ? 19 :
    nut_size == "M13" ? 21 :
    nut_size == "M14" ? 22 :
    4; // Falls back to an M2-sized flat width if an unknown value is used.

module screw_countersink_at( // Defines one countersink at a specified surface.
    x_pos, // Receives the countersink X position.
    surface_y, // Receives the Y position of the surface where the countersink starts.
    z_pos, // Receives the countersink Z position.
    hole_diameter, // Receives the base through-hole diameter.
    countersink_style, // Receives the countersink style.
    countersink_diameter, // Receives the requested countersink diameter.
    countersink_depth, // Receives the requested countersink depth.
    nut_size, // Receives the selected metric nut-pocket size.
    inward_direction_y // Receives the inward cutting direction along the Y axis.
) { // Starts the countersink module body.
    safe_countersink_diameter = max(countersink_diameter, hole_diameter); // Ensures the countersink is never smaller than the through hole.
    translate([x_pos, surface_y - inward_direction_y * 0.01, z_pos]) // Places the countersink with a tiny overlap against the surface.
    rotate([inward_direction_y > 0 ? -90 : 90, 0, 0]) { // Rotates the countersink so it cuts into the material.
        if (countersink_style == "cone") { // Selects a conical countersink.
            cylinder( // Creates the conical negative volume.
                h = countersink_depth + 0.02, // Adds a small extra depth for reliable boolean subtraction.
                d1 = safe_countersink_diameter, // Sets the outer diameter at the surface.
                d2 = hole_diameter, // Sets the inner diameter at the through hole.
                center = false, // Starts the cylinder at the surface instead of centering it.
                $fn = resolution // Uses more facets for a smoother countersink.
            ); // Ends the conical cylinder.
        } else if (countersink_style == "cylinder") { // Selects a cylindrical counterbore.
            cylinder( // Creates the cylindrical negative volume.
                h = countersink_depth + 0.02, // Adds a small extra depth for reliable boolean subtraction.
                d = safe_countersink_diameter, // Sets the counterbore diameter.
                center = false, // Starts the cylinder at the surface instead of centering it.
                $fn = resolution // Uses more facets for a smoother counterbore.
            ); // Ends the cylindrical counterbore.
        } else if (countersink_style == "nut") { // Selects a hexagonal metric nut pocket.
            rotate([0, 0, 30]) // Aligns the hex with flat sides across the visible pocket profile.
            cylinder( // Creates the hexagonal negative pocket for a metric nut.
                h = countersink_depth + 0.02, // Adds a small extra depth for reliable boolean subtraction.
                d = nut_corner_to_corner_diameter(nut_size, hole_diameter), // Uses the selected nut size plus clearance.
                center = false, // Starts the pocket at the surface instead of centering it.
                $fn = 6 // Uses six facets to match a hex nut.
            ); // Ends the hexagonal nut pocket.
        } // Ends the countersink-style selection.
    } // Ends the countersink rotation block.
} // Ends the single-countersink module.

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
    _w=dovetail_plate_width/2; _h=dovetail_plate_height; _fy=distance_between_brackets-dovetail_depth-dovetail_plate_thickness;
        function _flip(x,y,z)=mirror_backstop?[-x,y,_h-z]:[x,y,z];
    _pg_loc0=show_dovetail?_flip(_w,0,_h*.75):undef;
    _pg_loc1=show_bracket?_flip(0,_fy,_h*.75):undef;
    _pg_loc2=show_dovetail && show_dovetail_screw_holes?_flip(0,dovetail_plate_thickness,_h/2):undef;
    _pg_loc3=show_bracket && show_female_screw_holes?_flip(0,_fy,_h/2):undef;
    _pg_cards=[
        if(Labels_display_options) [_pg_loc0,"Rail",[
            _pg_line("show_dovetail",show_dovetail)],0],
        if(Labels_display_options) [_pg_loc1,"Socket",[
            _pg_line("show_bracket",show_bracket),
            _pg_line("distance_between_brackets",distance_between_brackets)],0],
        if(Labels_display_options) [undef,"Display options",[
            _pg_line("mirror_backstop",mirror_backstop)],0],
        if(Labels_rail_dimensions) [_pg_loc0,"Rail",[
            _pg_line("dovetail_width_wide",dovetail_width_wide),
            _pg_line("dovetail_width_narrow",dovetail_width_narrow),
            _pg_line("dovetail_depth",dovetail_depth),
            _pg_line("dovetail_plate_width",dovetail_plate_width),
            _pg_line("dovetail_plate_thickness",dovetail_plate_thickness),
            _pg_line("dovetail_plate_height",dovetail_plate_height)],1],
        if(Labels_rail_dimensions) [_pg_loc1,"Socket",[
            _pg_line("dovetail_tolerance",dovetail_tolerance)],1],
        if(Labels_rail_screw_holes) [_pg_loc2,"Rail screw holes",[
            _pg_line("show_dovetail_screw_holes",show_dovetail_screw_holes),
            _pg_line("dovetail_screw_count",dovetail_screw_count),
            _pg_line("dovetail_screw_row_count",dovetail_screw_row_count),
            _pg_line("dovetail_screw_row_spacing",dovetail_screw_row_spacing),
            _pg_line("dovetail_screw_edge_margin",dovetail_screw_edge_margin),
            _pg_line("mount_screw_hole_diameter",mount_screw_hole_diameter)],2],
        if(Labels_rail_recesses) [_pg_loc2,"Rail recesses",[
            _pg_line("male_screw_countersink_style",male_screw_countersink_style),
            _pg_line("male_screw_countersink_side",male_screw_countersink_side),
            _pg_line("male_screw_countersink_diameter",male_screw_countersink_diameter),
            _pg_line("male_screw_countersink_depth",male_screw_countersink_depth),
            _pg_line("male_screw_nut_size",male_screw_nut_size)],3],
        if(Labels_socket_dimensions) [_pg_loc1,"Socket dimensions",[
            _pg_line("dovetail_female_extra_height",dovetail_female_extra_height),
            _pg_line("dovetail_female_extra_width",dovetail_female_extra_width),
            _pg_line("dovetail_female_rail_rib_depth",dovetail_female_rail_rib_depth),
            _pg_line("dovetail_female_backstop_bridge_height",dovetail_female_backstop_bridge_height),
            _pg_line("female_backstop",female_backstop)],4],
        if(Labels_socket_screw_holes) [_pg_loc3,"Socket screw holes",[
            _pg_line("show_female_screw_holes",show_female_screw_holes),
            _pg_line("dovetail_female_screw_count",dovetail_female_screw_count),
            _pg_line("dovetail_female_screw_row_count",dovetail_female_screw_row_count),
            _pg_line("dovetail_female_screw_row_spacing",dovetail_female_screw_row_spacing),
            _pg_line("dovetail_female_screw_edge_margin",dovetail_female_screw_edge_margin),
            _pg_line("dovetail_female_mount_screw_hole_diameter",dovetail_female_mount_screw_hole_diameter)],5],
        if(Labels_nut_fit) [_pg_loc2,"Nut fit",[
            _pg_line("metric_nut_countersink_clearance",metric_nut_countersink_clearance)],6],
        if(Labels_socket_recesses) [_pg_loc3,"Socket recesses",[
            _pg_line("female_screw_countersink_style",female_screw_countersink_style),
            _pg_line("female_screw_countersink_side",female_screw_countersink_side),
            _pg_line("female_screw_countersink_diameter",female_screw_countersink_diameter),
            _pg_line("female_screw_countersink_depth",female_screw_countersink_depth),
            _pg_line("female_screw_nut_size",female_screw_nut_size)],7],
        if(Labels_color) [_pg_loc0,"Rail",[
            _pg_line("color",color)],8],
        if(Labels_color) [_pg_loc1,"Socket",[
            _pg_line("bracket_color",bracket_color)],8]
    ];
    _pg_layout(_pg_cards,[-_w,distance_between_brackets-dovetail_depth-5,-female_backstop],[_w,dovetail_plate_thickness,_h+dovetail_female_extra_height]);
}
if($preview && (Labels_display_options ||
    Labels_rail_dimensions ||
    Labels_rail_screw_holes ||
    Labels_rail_recesses ||
    Labels_socket_dimensions ||
    Labels_socket_screw_holes ||
    Labels_nut_fit ||
    Labels_socket_recesses ||
    Labels_color)) _pg_annotations();
