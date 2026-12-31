/* ==========================================================================
   Modular Nail clipping catcher
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   All measurements in mm.
   ========================================================================== */


/* [Internal dimensions (mm)] */
// Clear length from the open end to the inside face of the closed end.
inside_length = 57; // [25:0.5:130]
// Clear width between the side walls.
inside_width = 11.2; // [6:0.1:30]
// Clear height between the two broad faces when the catcher is in use.
inside_height = 8; // [4:0.1:20]

/* [Wall thickness and corners (mm)] */
// Thickness of the four walls along the length of the catcher.
wall_thickness = 1.4; // [0.8:0.1:4]
// Thickness of the closed end, which rests on the build plate during printing.
end_wall_thickness = 1.4; // [0.8:0.1:4]
// Radius of the corners inside the cavity; set to zero for square corners.
inside_corner_radius = 0.35; // [0:0.05:2]

/* [Opening notch (mm)] */
// Requested notch width; limited by the available width and notch depth.
notch_width = 9.5; // [3:0.1:26]
// Distance from the open end to the deepest point of the notch.
notch_depth = 8; // [3:0.5:24]

/* [Appearance] */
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