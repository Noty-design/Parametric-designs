/* ========================================================================== 

   High-Voltage Insulator Model for 3D Printing
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs
   
   DESCRIPTION
   -----------
   This is a parametric model of a high-voltage suspension-insulator chain.
   It can be configured as a single decorative insulator or as a longer chain
   assembled from repeated ceramic and metal units.  Optional connector styles,
   attachment holes, and dimension annotations make the model useful for display
   pieces, earrings, keychains, scale scenes, and related decorative projects.

   COORDINATE SYSTEM AND UNITS
   ---------------------------
   All dimensions are in millimetres.  The chain runs along the global Z axis,
   with its total body height centred around Z=0 by isolator_chain().  X and Y
   span the circular cross-section.  Positive Z points toward the top fitting.

   MODEL STRUCTURE
   ---------------
   Each repeated unit consists of a central metal rod, two end caps, a stack of
   ceramic plates, and optional connector geometry.  The ceramic plates can use
   either a traditional profile or a support-conscious FDM profile.  Calculated
   dimensions below the Customizer parameters keep all repeated units aligned.

   PRINTING NOTES
   --------------
   The support-friendly plate profile is intended to reduce severe underside
   overhangs, but suitable orientation, layer height, and support settings still
   depend on the selected dimensions and printer.  Preview colours are visual
   aids only; STL export does not retain OpenSCAD colour assignments.

   This file is intentionally heavily commented so that future parameter and
   geometry changes are easier to understand and make safely.
   ========================================================================== */ 


/* [Chain] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_chain = false;
// Number of complete insulators in the chain.
insulator_count = 1; // [1:1:20]
// Number of ceramic plates, or sheds, in each repeated insulator unit.
plates_per_insulator = 4; // [1:1:14]
// Distance in mm between adjacent units. The links sit in this space.
insulator_gap = 26; // [8:1:60]
// Choose full rings, paired half rings or no printed connectors.
link_style = "half_donuts"; // [full_rings:Full rings, half_donuts:Half donuts, none:None]
// Add half rings to the two outer ends of the chain.
show_end_half_links = false;

/* [Dimension Display] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_dimension_display = false;
// Annotate the first unit, every unit or none. Switch off for a clean export.
dimension_display = "first_insulator"; // [off:Off, first_insulator:First insulator, all_insulators:All insulators]
// Clearance between the model envelope and its dimension lines.
dimension_offset = 9; // [3:1:40]
// Character size used for generated height and width labels.
dimension_text_size = 3; // [1.5:0.5:12]
// Radius of the annotation lines in mm.
_dimension_line_radius = 0.18; // [0.08:0.02:1]
// Length of the perpendicular ticks at dimension endpoints.
_dimension_tick_length = 2.5; // [1:0.5:10]
// Number of decimal places shown in measurements.
_dimension_decimals = 1; // [0:1:2]

/* [Holes for Custom Links] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_holes_for_custom_links = false;
// Cut holes in the end caps for separate connectors or cord.
custom_link_holes_enabled = true;
// Drill just the chain ends or both ends of each unit.
custom_link_hole_placement = "chain_ends"; // [chain_ends:Chain ends, every_insulator_end:Every insulator end]
// Radius of each custom-link hole. The finished diameter is twice this value.
custom_link_hole_radius = 1.8; // [0.8:0.1:8]
// Rotates the horizontal hole axis around Z when viewed from above.
custom_link_hole_rotation_z = 0; // [0:5:175]
// Height within the cap as a fraction. Use 0.5 for the centre.
custom_link_hole_cap_position = 0.5; // [0.15:0.05:0.85]
// Extend the drill cut in mm to pass fully through the cap.
custom_link_hole_extra_cut = 6; // [1:1:20]

/* [Half-Link Rotation] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_half_link_rotation = false;
// Tilt the half rings about X in degrees.
half_link_rotation_x = 0; // [-90:5:90]
// Global Y rotation applied to every half link, providing a sideways tilt.
half_link_rotation_y = 0; // [-90:5:90]
// Global rotation around the chain's Z axis.
half_link_rotation_z = 0; // [0:5:355]
// Add this many degrees of rotation for each successive unit.
half_link_rotation_step_per_insulator = 0; // [-90:5:90]

/* [Individual end rotations] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_individual_end_rotations = false;
// Lower-link-only X adjustment, added after the global X rotation.
lower_half_link_extra_rotation_x = 0; // [-90:5:90]
// Lower-link-only Y adjustment, added after the global Y rotation.
lower_half_link_extra_rotation_y = 0; // [-90:5:90]
// Lower-link-only Z adjustment, added to the global and per-unit rotations.
lower_half_link_extra_rotation_z = 0; // [-180:5:180]
// Upper-link-only X adjustment, added after the global X rotation.
upper_half_link_extra_rotation_x = 0; // [-90:5:90]
// Upper-link-only Y adjustment, added after the global Y rotation.
upper_half_link_extra_rotation_y = 0; // [-90:5:90]
// Upper-link-only Z adjustment, added to the global and per-unit rotations.
upper_half_link_extra_rotation_z = 0; // [-180:5:180]

/* [Ceramic Insulator Plates] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_ceramic_insulator_plates = false;
// Maximum outside radius of each ceramic plate or shed.
plate_outer_radius = 4; // [4:1:70]
// Radius of the central ceramic neck running through the plate stack.
plate_neck_radius = 2; // [2:1:28]
// Axial thickness of the outer rim in the classic plate profile.
plate_rim_thickness = 1; // [1:0.5:9]
// Overall axial height allocated to one ceramic plate profile.
plate_height = 2; // [2:1:24]
// Centre-to-centre axial spacing of neighbouring plates in one stack.
plate_spacing = 3; // [3:1:28]
// Rounded edge radius in mm for the classic plate profile.
edge_bead_radius = 0.5; // [0.4:0.1:4]

/* [Plate profile] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_plate_profile = false;
// Use sloped undersides in place of the classic beaded profile.
support_friendly_plates = true;
// Adjust the underside curve together with Plate bowl curve.
plate_underside_slope = 1.0; // [0.4:0.1:1.4]
// Adjust the curvature of the raised plate edge.
plate_upward_rounding = 1.45; // [0.8:0.05:2.5]
// Vertical depth of the bowl/cone from the upper rim toward the central neck.
plate_cone_depth = 1.65; // [0.4:0.05:12]
// Small blending distance used around the neck, cone, and outer rim corners.
plate_cone_rounding = 0.22; // [0:0.02:2]
// Axial thickness of the nearly vertical outer rim in support-friendly mode.
plate_support_rim_thickness = 0.55; // [0.1:0.05:4]
// Increase to make the bowl profile steeper.
plate_bowl_curve = 1.65; // [0.7:0.05:3]
// Adjust the amount of material filling the bowl.
plate_bowl_fill = 0.12; // [0:0.02:1]

/* [Metal Hardware] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_metal_hardware = false;
// Radius of the continuous metal rod passing through each insulator unit.
center_rod_radius = 2; // [1.5:0.1:10]
// Main radius of the cylindrical metal fitting at each end of a unit.
end_cap_radius = 3; // [3:1:30]
// Axial height of each end cap.
end_cap_height = 4; // [3:1:22]
// Radius of the terminal pin projecting beyond each end cap.
end_terminal_radius = 2.7; // [0.8:0.1:20]
// Visible length of the terminal pin outside its end cap.
end_terminal_height = 2; // [0.2:0.1:30]
// Embed adjoining parts by this distance in mm for a solid union.
connection_overlap = 1; // [0.2:0.1:5]

/* [Links] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_links = false;
// Major radius from a link's centre to the centreline of its round section.
link_ring_radius = 3; // [3:1:40]
// Minor radius, or material thickness, of full and partial torus links.
link_ring_thickness = 2; // [1:0.2:10]
// Extend each half ring beyond a semicircle by this angle in degrees.
half_link_overlap_angle = 8; // [0:1:24]
// Radius of the reinforcing lug joining each half link to an end fitting.
link_lug_radius = 2; // [2:0.2:12]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Preview colour shared by all dimension lines, ticks, and labels.
dimension_color = "DeepSkyBlue"; // 24
// Preview colour of the ceramic plates.
ceramic_color = "Ivory"; // 24
// Preview colour of caps and hardware.
metal_color = "DimGray"; // 24
// Preview colour of the connector rings.
link_color = "SlateGray"; // 24

/* [Resolution] */
// More samples give a smoother plate cross section.
plate_profile_steps = 10; // [5:1:24]
// Increase the segment count to smooth round parts.
curve_resolution = 72; // [24:12:144]

/* [Hidden] */
// Apply the selected circular resolution globally to subsequent primitives.
$fn = curve_resolution;

// ---------------------------------------------------------------------------
// Derived dimensions
// ---------------------------------------------------------------------------
// These values are calculated from the Customizer settings and should normally
// not be edited directly.  Keeping the relationships in one place ensures that
// repeated units, connectors, cutters, and annotations share the same layout.

// Axial extent from the bottom of the first ceramic plate to the top of the
// final plate.  Adjacent plate centres are separated by plate_spacing.
ceramic_stack_height = (plates_per_insulator - 1) * plate_spacing + plate_height;

// Total solid body height of one unit: ceramic stack plus two metal end caps.
unit_height = ceramic_stack_height + 2 * end_cap_height;

// Repetition pitch from the bottom of one unit to the bottom of the next.
unit_pitch = unit_height + insulator_gap;

// Combined height occupied by all unit bodies and all gaps between them.
// Optional terminal links and dimension annotations are deliberately excluded.
body_chain_height = insulator_count * unit_height + (insulator_count - 1) * insulator_gap;

// Conservative radial envelope used to position width annotations outside the
// widest relevant part.  The third candidate vanishes when links are disabled.
insulator_visual_radius = max(plate_outer_radius + edge_bead_radius, end_cap_radius * 1.08, link_style == "none" ? 0 : link_ring_radius + link_ring_thickness);

// Full annotated width is twice the radial envelope.
insulator_visual_width = insulator_visual_radius * 2;

// Prepare human-readable labels once so every repeated annotation uses the same
// rounding rules and exact text.  H means height and B means breadth/width.
dimension_text_height_string = str("H ", rounded_value(unit_height), " mm");
dimension_text_width_string = str("B ", rounded_value(insulator_visual_width), " mm");

// ---------------------------------------------------------------------------
// Top-level assembly
// ---------------------------------------------------------------------------
// The physical chain is always generated.  Dimension geometry is added as a
// separate union member only when requested by dimension_display.
union() {
    isolator_chain();
    if (dimension_display != "off")
        dimension_annotations();
}

// Rounds a numeric dimension to the configured display precision.
// Multiplication before round(), followed by matching division, preserves one
// or two decimal places without changing any actual model dimensions.
function rounded_value(value) =
    _dimension_decimals == 0 ? round(value) :
    _dimension_decimals == 1 ? round(value * 10) / 10 :
    round(value * 100) / 100;

// Builds, centres, and perforates the complete repeated insulator chain.
//
// The local construction starts at Z=0.  The outer translation moves the body
// midpoint to the global origin.  A difference() then subtracts optional custom
// link holes from the union of all unit bodies and full-ring connectors.
module isolator_chain() {
    // Centre the total body span around global Z=0.
    translate([0, 0, -body_chain_height / 2])
    difference() {
        union() {
            // Place one complete unit at each unit-pitch interval.
            for (insulator_index = [0 : insulator_count - 1]) {
                translate([0, 0, insulator_index * unit_pitch])
                    single_insulator(insulator_index);
            }

            // Full rings are chain-level parts because each ring belongs to the
            // gap between two units rather than to either individual unit.
            if (link_style == "full_rings" && insulator_count > 1) {
                for (link_index = [0 : insulator_count - 2]) {
                    // Centre the connector halfway through its corresponding gap.
                    link_center_z = (link_index + 1) * unit_pitch - insulator_gap / 2;
                    translate([0, 0, link_center_z])
                        // Apply global tilt plus any progressive per-gap twist.
                        rotate([half_link_rotation_x, half_link_rotation_y, half_link_rotation_z + link_index * half_link_rotation_step_per_insulator])
                            full_connector_link();
                }
            }
        }

        // Cut holes after unioning all selected solids so one cutter pass handles
        // every requested end cap consistently.
        if (custom_link_holes_enabled)
            custom_link_holes();
    }
}

// Generates the complete optional dimension overlay in the same local frame as
// the uncentred chain, then applies the chain's centring translation and colour.
module dimension_annotations() {
    translate([0, 0, -body_chain_height / 2])
    color(dimension_color)
    union() {
        if (dimension_display == "all_insulators") {
            // Repeat dimensions at each unit's local origin.
            for (dimension_index = [0 : insulator_count - 1]) {
                translate([0, 0, dimension_index * unit_pitch])
                    single_insulator_dimensions(dimension_index);
            }
        } else {
            // The first unit begins at local Z=0, so no translation is needed.
            single_insulator_dimensions(0);
        }
    }
}

// Creates height and width dimensions for one unit whose bottom is at local Z=0.
// dimension_index is retained in the interface for clarity and future extension;
// unit placement is currently handled by the caller's translate().
module single_insulator_dimensions(dimension_index) {
    // Position the height line beyond the unit's maximum radial envelope.
    height_line_x = insulator_visual_radius + dimension_offset;

    // Place the width line below the unit's lower end.
    width_line_z = -dimension_offset;

    // Shift all annotations toward the viewer-facing side to avoid the model.
    dimension_front_y = -insulator_visual_radius - dimension_offset * 0.8;

    // Give the labels additional clearance from their dimension lines.
    label_side_x = height_line_x + dimension_text_size * 2.1;
    label_bottom_z = width_line_z - dimension_text_size * 1.6;

    // Height dimension: a vertical line spanning the complete unit, including
    // both end caps, with endpoint ticks and a shorter centre reference tick.
    translate([height_line_x, dimension_front_y, unit_height / 2])
        cylinder(h=unit_height, r=_dimension_line_radius, center=true);
    translate([height_line_x, dimension_front_y, 0])
        x_dimension_tick(_dimension_tick_length);
    translate([height_line_x, dimension_front_y, unit_height])
        x_dimension_tick(_dimension_tick_length);
    translate([height_line_x, dimension_front_y, unit_height / 2])
        x_dimension_tick(_dimension_tick_length * 0.65);
    dimension_label([label_side_x, dimension_front_y, unit_height / 2], dimension_text_height_string, 90);

    // Width dimension: rotate a cylinder onto X so it spans the largest expected
    // diameter, including plates, fittings, and the selected link profile.
    translate([0, dimension_front_y, width_line_z])
        rotate([0, 90, 0])
            cylinder(h=insulator_visual_width, r=_dimension_line_radius, center=true);

    // Vertical ticks mark both width endpoints.
    translate([-insulator_visual_radius, dimension_front_y, width_line_z])
        z_dimension_tick(_dimension_tick_length);
    translate([insulator_visual_radius, dimension_front_y, width_line_z])
        z_dimension_tick(_dimension_tick_length);

    // Keep the width label centred beneath its dimension line.
    dimension_label([0, dimension_front_y, label_bottom_z], dimension_text_width_string, 0);
}

// Produces a tick aligned with X by rotating a centred Z-axis cylinder.
module x_dimension_tick(tick_length) {
    rotate([0, 90, 0])
        cylinder(h=tick_length, r=_dimension_line_radius, center=true);
}

// Produces a centred tick along Z; no rotation is required.
module z_dimension_tick(tick_length) {
    cylinder(h=tick_length, r=_dimension_line_radius, center=true);
}

// Converts a text string into thin 3D geometry at the requested position.
// The first rotation places the text plane vertically.  label_angle then rotates
// it within that plane so height and width labels remain readable.
module dimension_label(label_position, label_text, label_angle) {
    translate(label_position)
        rotate([90, 0, label_angle])
            // A shallow centred extrusion gives labels visible thickness on both
            // sides of their placement plane.
            linear_extrude(height=0.45, center=true)
                text(label_text, size=dimension_text_size, halign="center", valign="center");
}

// Places the negative cutter solids used by isolator_chain() to create custom
// attachment holes.  Coordinates in this module use the chain's uncentred local
// frame because the parent difference() applies centring afterward.
module custom_link_holes() {
    if (custom_link_hole_placement == "every_insulator_end") {
        // Generate one lower and one upper cap hole for each repeated unit.
        for (insulator_index = [0 : insulator_count - 1]) {
            // The lower position is measured upward from the unit's bottom.
            bottom_hole_z = insulator_index * unit_pitch + end_cap_height * custom_link_hole_cap_position;

            // The upper position mirrors the normalized cap offset downward from
            // the unit's top surface.
            top_hole_z = insulator_index * unit_pitch + unit_height - end_cap_height * custom_link_hole_cap_position;

            translate([0, 0, bottom_hole_z])
                horizontal_link_hole();
            translate([0, 0, top_hole_z])
                horizontal_link_hole();
        }
    } else {
        // In chain_ends mode, cut only the bottom of the first unit and the top
        // of the last unit, regardless of the number of intermediate units.
        bottom_hole_z = end_cap_height * custom_link_hole_cap_position;
        top_hole_z = (insulator_count - 1) * unit_pitch + unit_height - end_cap_height * custom_link_hole_cap_position;

        translate([0, 0, bottom_hole_z])
            horizontal_link_hole();
        translate([0, 0, top_hole_z])
            horizontal_link_hole();
    }
}

// Builds one horizontal cylindrical cutter through an end cap.
// The inner Y rotation changes the cylinder axis from Z to X.  The outer Z
// rotation then selects any desired direction in the global XY plane.
module horizontal_link_hole() {
    rotate([0, 0, custom_link_hole_rotation_z])
        rotate([0, 90, 0])
            // The added cutter length guarantees that both cap walls are crossed.
            cylinder(h=end_cap_radius * 2 + custom_link_hole_extra_cut, r=custom_link_hole_radius, center=true);
}

// Assembles one complete insulator body at a local base elevation of Z=0.
// insulator_index controls the progressive Z rotation and determines whether
// this unit is at a chain boundary when outer half links are hidden.
module single_insulator(insulator_index) {
    // Accumulate any requested twist as the chain index increases.
    base_half_link_rotation_z = half_link_rotation_z + insulator_index * half_link_rotation_step_per_insulator;

    union() {
        // The central rod and its internal overlap collars span the whole unit.
        color(metal_color)
            center_hardware(unit_height);

        // Ceramic geometry begins directly above the lower end cap.
        color(ceramic_color)
            translate([0, 0, end_cap_height])
                ceramic_stack();

        // Build lower and upper end caps in the same orientation-aware module.
        color(metal_color) {
            translate([0, 0, 0])
                end_cap(false);
            translate([0, 0, unit_height - end_cap_height])
                end_cap(true);
        }

        // Half-donut connectors belong to individual unit ends.  Adjacent units
        // contribute complementary halves that meet inside each chain gap.
        if (link_style == "half_donuts") {
            // Suppress the very bottom half unless exposed end links are enabled.
            if (show_end_half_links || insulator_index > 0) {
                translate([0, 0, -insulator_gap / 2])
                    // Combine global orientation, lower-only correction, and the
                    // unit's accumulated twist before creating the lower half.
                    rotate([
                        half_link_rotation_x + lower_half_link_extra_rotation_x,
                        half_link_rotation_y + lower_half_link_extra_rotation_y,
                        base_half_link_rotation_z + lower_half_link_extra_rotation_z
                    ])
                        half_donut_link("lower_half");
            }

            // Suppress the very top half unless exposed end links are enabled.
            if (show_end_half_links || insulator_index < insulator_count - 1) {
                translate([0, 0, unit_height + insulator_gap / 2])
                    // Apply the corresponding upper-only correction values.
                    rotate([
                        half_link_rotation_x + upper_half_link_extra_rotation_x,
                        half_link_rotation_y + upper_half_link_extra_rotation_y,
                        base_half_link_rotation_z + upper_half_link_extra_rotation_z
                    ])
                        half_donut_link("upper_half");
            }
        }
    }
}

// Builds the ceramic portion of one unit around a continuous central neck.
module ceramic_stack() {
    union() {
        // The slightly reduced radius avoids unwanted coplanar surfaces where the
        // individual plate hubs overlap the common ceramic core.
        cylinder(h=ceramic_stack_height, r=plate_neck_radius * 0.86);

        // Centre each plate within its allocated plate_height at regular spacing.
        for (plate_index = [0 : plates_per_insulator - 1]) {
            translate([0, 0, plate_index * plate_spacing + plate_height / 2])
                ceramic_plate();
        }
    }
}

// Dispatches to the requested ceramic plate construction.  Both variants are
// centred around their local Z=0 so ceramic_stack() can position them uniformly.
module ceramic_plate() {
    if (support_friendly_plates)
        support_friendly_ceramic_plate();
    else
        classic_ceramic_plate();
}

// Builds the traditional plate profile from a revolved six-point cross-section,
// a rounded outer bead, and a central reinforcing cylinder.
module classic_ceramic_plate() {
    union() {
        // Revolve the radial/Z profile around Z.  The points travel from the
        // lower axis outward, up around the rim, and back to the upper axis.
        rotate_extrude(convexity=10)
            polygon(points=[
                [0, -plate_height / 2],
                [plate_neck_radius * 0.90, -plate_height / 2],
                [plate_outer_radius, -plate_rim_thickness / 2],
                [plate_outer_radius, plate_rim_thickness / 2],
                [plate_neck_radius * 0.98, plate_height / 2],
                [0, plate_height / 2]
            ]);

        // Add a toroidal bead near the outer radius for a rounded edge detail.
        torus(plate_outer_radius - edge_bead_radius * 0.45, edge_bead_radius);

        // Overlap a central cylinder with the revolved profile to reinforce its
        // neck and ensure a robust union with the stack's continuous core.
        cylinder(h=plate_height * 1.15, r=plate_neck_radius, center=true);
    }
}

// ---------------------------------------------------------------------------
// Support-friendly ceramic profile calculations
// ---------------------------------------------------------------------------
// The following functions describe a two-dimensional radial/Z cross-section.
// support_friendly_ceramic_plate() samples these curves, concatenates the points
// into a closed polygon, and revolves that polygon around the Z axis.

// Restricts cone depth to a small positive value through the full plate height.
// This prevents an inverted or zero-height profile if parameters are customized
// outside the suggested Customizer range.
function clamped_plate_cone_depth() =
    min(plate_height, max(0.05, plate_cone_depth));

// Limits corner blending by the user request, available radial width, and cone
// depth.  The smallest limit wins so rounded transitions cannot cross each other.
function clamped_plate_cone_rounding() =
    min(
        plate_cone_rounding,
        (plate_outer_radius - plate_neck_radius) * 0.24,
        clamped_plate_cone_depth() * 0.35
    );

// Z coordinate of the plate's uppermost rim.
function plate_top_z() = plate_height / 2;

// Lowest Z coordinate of the bowl, derived from the clamped cone depth.
function plate_bowl_low_z() = plate_top_z() - clamped_plate_cone_depth();

// Lower edge of the outer vertical rim.  Rim thickness is capped to 65 percent
// of cone depth so it cannot consume the entire curved transition.
function plate_rim_bottom_z() =
    plate_top_z() - min(plate_support_rim_thickness, clamped_plate_cone_depth() * 0.65);

// Inner bowl floor after applying plate_bowl_fill.  Clamping the fill ratio to
// 0..1 keeps the point between the outer bowl low point and top rim.
function plate_bowl_inside_low_z() =
    plate_bowl_low_z() +
    (plate_top_z() - plate_bowl_low_z()) * min(1, max(0, plate_bowl_fill));

// Returns the radius of the lower outer surface at normalized progress t.
// t=0 starts at the neck and t=1 reaches plate_outer_radius.
function support_plate_bottom_radius(t) =
    plate_neck_radius +
    (plate_outer_radius - plate_neck_radius) *
    pow(t, plate_upward_rounding);

// Returns the Z coordinate of the lower outer surface at normalized progress t.
// plate_underside_slope affects the curve exponent and is protected from zero.
function support_plate_bottom_z(t) =
    plate_bowl_low_z() +
    (plate_rim_bottom_z() - plate_bowl_low_z()) *
    pow(t, plate_bowl_curve / max(0.1, plate_underside_slope));

// Returns the radius of the inner bowl at normalized progress t.  This uses the
// reciprocal bowl exponent so its curvature complements the Z interpolation.
function support_plate_inside_radius(t) =
    plate_neck_radius +
    (plate_outer_radius - plate_neck_radius) *
    pow(t, 1 / max(0.1, plate_bowl_curve));

// Returns the inner bowl's Z coordinate from its filled low point to the rim.
function support_plate_inside_z(t) =
    plate_bowl_inside_low_z() +
    (plate_top_z() - plate_bowl_inside_low_z()) *
    pow(t, plate_bowl_curve);

// Calculates a rounded top-surface radius.  This helper documents an alternate
// top curve and is available for future profile variants; the current polygon
// construction does not call it directly.
function support_plate_top_radius(t) =
    plate_neck_radius +
    (plate_outer_radius - plate_neck_radius) *
    (1 - pow(1 - t, plate_upward_rounding));

// Converts sample index i into one [radius, Z] point on the lower outer curve.
function support_plate_bottom_point(i) =
    let(t = i / plate_profile_steps)
    [
        support_plate_bottom_radius(t),
        support_plate_bottom_z(t)
    ];

// Converts sample index i into one [radius, Z] point on the inner bowl curve.
function support_plate_inside_point(i) =
    let(t = i / plate_profile_steps)
    [
        support_plate_inside_radius(t),
        support_plate_inside_z(t)
    ];

// Returns a point on an alternative sloping top profile.  Like
// support_plate_top_radius(), this helper is currently defined for experimentation
// and future variants but is not consumed by the active polygon.
function support_plate_top_point(i) =
    let(t = i / plate_profile_steps)
    [
        support_plate_top_radius(t),
        plate_height / 2 - t * plate_height * 0.42
    ];

// Constructs the FDM-oriented ceramic plate by revolving one closed profile.
// The polygon is assembled in traversal order: lower axis and neck transition,
// sampled underside, outer rim, reversed inner bowl, then back to the axis.
module support_friendly_ceramic_plate() {
    union() {
        rotate_extrude(convexity=10)
            // A local alias keeps the profile point expressions compact.
            let(r = clamped_plate_cone_rounding())
            polygon(points=concat(
                // Begin on the axis at the bowl's low elevation, move to the
                // neck, and introduce a rounded transition toward the underside.
                [
                    [0, plate_bowl_low_z()],
                    [plate_neck_radius, plate_bowl_low_z()],
                    [plate_neck_radius + r * 0.35, plate_bowl_low_z() + r * 0.10],
                    [plate_neck_radius + r, plate_bowl_low_z() + r * 0.45]
                ],

                // Sample the support-conscious underside from neck to outer rim.
                [for (i = [1 : plate_profile_steps]) support_plate_bottom_point(i)],

                // Travel vertically around the outer rim and start the return
                // toward the inner bowl with a small rounded inset.
                [
                    [plate_outer_radius, plate_rim_bottom_z() + r],
                    [plate_outer_radius, plate_top_z()],
                    [plate_outer_radius - r * 0.45, plate_top_z() - r * 0.08]
                ],

                // Reverse the sampled index so the polygon returns from the
                // outer edge toward the centre without crossing itself.
                [for (i = [plate_profile_steps - 1 : -1 : 1]) support_plate_inside_point(i)],

                // Blend back into the neck and finally close on the central axis.
                [
                    [plate_neck_radius + r, plate_bowl_inside_low_z() + r * 0.35],
                    [plate_neck_radius + r * 0.35, plate_bowl_inside_low_z() + r * 0.08],
                    [plate_neck_radius, plate_bowl_inside_low_z()],
                    [0, plate_bowl_inside_low_z()]
                ]
            ));

        // The overlapping neck cylinder strengthens the plate centre and ensures
        // reliable contact with the continuous core created by ceramic_stack().
        cylinder(h=plate_height * 1.15, r=plate_neck_radius, center=true);
    }
}

// Builds the continuous internal metal hardware for one complete unit.
// hardware_height normally equals unit_height, but remains an argument so this
// helper can be reused for another axial span if the design is extended.
module center_hardware(hardware_height) {
    union() {
        // Main rod running from the lower to the upper surface of the unit.
        cylinder(h=hardware_height, r=center_rod_radius);

        // Lower collar overlaps both the rod and lower end-cap region.
        translate([0, 0, end_cap_height - connection_overlap])
            cylinder(h=connection_overlap * 2, r=end_cap_radius * 0.82);

        // Upper collar mirrors the lower collar beneath the top end cap.
        translate([0, 0, hardware_height - end_cap_height - connection_overlap])
            cylinder(h=connection_overlap * 2, r=end_cap_radius * 0.82);
    }
}

// Creates one metal end fitting at local Z=0.
// is_top selects which direction the terminal pin projects:
// - true: upward from the upper face;
// - false: downward below the lower face.
module end_cap(is_top) {
    union() {
        // Cylindrical core of the fitting.
        cylinder(h=end_cap_height, r=end_cap_radius);

        // A six-sided, slightly wider centre band gives the fitting a nut-like
        // profile and an easily printable visual detail.
        translate([0, 0, end_cap_height / 2])
            cylinder(h=end_cap_height * 0.42, r=end_cap_radius * 1.08, center=true, $fn=6);

        if (is_top) {
            // Start inside the cap by connection_overlap so the upper terminal
            // forms a robust union rather than touching at one coplanar face.
            translate([0, 0, end_cap_height - connection_overlap])
                cylinder(h=connection_overlap + end_terminal_height, r=end_terminal_radius);
        } else {
            // The lower terminal starts below Z=0 and extends upward into the cap
            // by connection_overlap for the same reason.
            translate([0, 0, -end_terminal_height])
                cylinder(h=connection_overlap + end_terminal_height, r=end_terminal_radius);
        }
    }
}

// Builds a complete ring connector centred in a gap between two units.
module full_connector_link() {
    color(link_color)
    union() {
        // torus() is originally centred around Z; rotating it 90 degrees around
        // X places the ring in the vertical XZ plane alongside the chain axis.
        rotate([90, 0, 0])
            torus(link_ring_radius, link_ring_thickness);

        // The centred pin spans the entire gap and overlaps the adjacent fittings.
        cylinder(h=insulator_gap + 2 * connection_overlap, r=center_rod_radius * 0.72, center=true);
    }
}

// Builds one complementary half of a donut-shaped connector.
// which_half must be "lower_half" for the lower orientation; every other value
// selects the upper orientation.  The two angular sweeps intentionally overlap.
module half_donut_link(which_half) {
    color(link_color)
    union() {
        if (which_half == "lower_half") {
            // Sweep slightly more than 180 degrees, sharing half of the requested
            // overlap angle on each side of the nominal semicircle boundary.
            rotate([90, 0, 0])
                partial_torus(link_ring_radius, link_ring_thickness, -half_link_overlap_angle / 2, 180 + half_link_overlap_angle);

            // Reinforcing lug near the uppermost point joins this lower half to
            // the corresponding terminal/end-fitting region.
            translate([0, 0, link_ring_radius - link_ring_thickness * 0.35])
                cylinder(h=max(link_ring_thickness, connection_overlap), r=link_lug_radius, center=true);
        } else {
            // Start near 180 degrees to form the complementary upper semicircle.
            rotate([90, 0, 0])
                partial_torus(link_ring_radius, link_ring_thickness, 180 - half_link_overlap_angle / 2, 180 + half_link_overlap_angle);

            // Mirror the attachment lug to the lower side of the ring.
            translate([0, 0, -link_ring_radius + link_ring_thickness * 0.35])
                cylinder(h=max(link_ring_thickness, connection_overlap), r=link_lug_radius, center=true);
        }

        // Slightly oversized spheres round and reinforce both cut endpoints of
        // the partial torus, reducing sharp seams where complementary halves meet.
        translate([link_ring_radius, 0, 0])
            sphere(r=link_ring_thickness * 1.03);
        translate([-link_ring_radius, 0, 0])
            sphere(r=link_ring_thickness * 1.03);
    }
}

// Creates a complete torus around the Z axis.
// major_radius locates the circular section's centreline; minor_radius is the
// radius of that section and therefore controls the torus material thickness.
module torus(major_radius, minor_radius) {
    rotate_extrude(convexity=10)
        translate([major_radius, 0, 0])
            circle(r=minor_radius);
}

// Creates an angular segment of a torus around Z.
// The profile is first swept through sweep_angle by rotate_extrude(), then the
// finished segment is rotated to begin at start_angle.
module partial_torus(major_radius, minor_radius, start_angle, sweep_angle) {
    rotate([0, 0, start_angle])
        rotate_extrude(angle=sweep_angle, convexity=10)
            translate([major_radius, 0, 0])
                circle(r=minor_radius);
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
    _r=insulator_visual_radius+3; _h=body_chain_height/2; _l=link_style!="none" && (insulator_count>1 || show_end_half_links);
    _pg_loc0=[plate_outer_radius,0,-_h+end_cap_height+plate_height/2];
    _pg_loc1=_l?[0,0,-_h+unit_height+insulator_gap/2]:undef;
    _pg_loc2=dimension_display!="off"?[-_r,0,-_h+unit_height/2]:undef;
    _pg_loc3=[0,0,-_h+end_cap_height/2];
    _pg_loc4=[center_rod_radius,0,-_h+unit_height/2];
    _pg_cards=[
        if(Labels_chain) [undef,"Chain",[
            _pg_line("insulator_count",insulator_count),
            _pg_line("link_style",link_style)],0],
        if(Labels_chain) [_pg_loc0,"Plate",[
            _pg_line("plates_per_insulator",plates_per_insulator)],0],
        if(Labels_chain) [_pg_loc1,"Link",[
            _pg_line("insulator_gap",insulator_gap),
            _pg_line("show_end_half_links",show_end_half_links)],0],
        if(Labels_dimension_display) [_pg_loc2,"Dimension Display",[
            _pg_line("dimension_display",dimension_display),
            _pg_line("dimension_offset",dimension_offset),
            _pg_line("dimension_text_size",dimension_text_size),
            _pg_line("_dimension_line_radius",_dimension_line_radius),
            _pg_line("_dimension_tick_length",_dimension_tick_length),
            _pg_line("_dimension_decimals",_dimension_decimals)],1],
        if(Labels_holes_for_custom_links) [_pg_loc3,"Holes for Custom Links",[
            _pg_line("custom_link_holes_enabled",custom_link_holes_enabled),
            _pg_line("custom_link_hole_placement",custom_link_hole_placement),
            _pg_line("custom_link_hole_radius",custom_link_hole_radius),
            _pg_line("custom_link_hole_rotation_z",custom_link_hole_rotation_z),
            _pg_line("custom_link_hole_cap_position",custom_link_hole_cap_position),
            _pg_line("custom_link_hole_extra_cut",custom_link_hole_extra_cut)],2],
        if(Labels_half_link_rotation) [_pg_loc1,"Half-Link Rotation",[
            _pg_line("half_link_rotation_x",half_link_rotation_x),
            _pg_line("half_link_rotation_y",half_link_rotation_y),
            _pg_line("half_link_rotation_z",half_link_rotation_z),
            _pg_line("half_link_rotation_step_per_insulator",half_link_rotation_step_per_insulator)],3],
        if(Labels_individual_end_rotations) [_pg_loc1,"Individual end rotations",[
            _pg_line("lower_half_link_extra_rotation_x",lower_half_link_extra_rotation_x),
            _pg_line("lower_half_link_extra_rotation_y",lower_half_link_extra_rotation_y),
            _pg_line("lower_half_link_extra_rotation_z",lower_half_link_extra_rotation_z),
            _pg_line("upper_half_link_extra_rotation_x",upper_half_link_extra_rotation_x),
            _pg_line("upper_half_link_extra_rotation_y",upper_half_link_extra_rotation_y),
            _pg_line("upper_half_link_extra_rotation_z",upper_half_link_extra_rotation_z)],4],
        if(Labels_ceramic_insulator_plates) [_pg_loc0,"Ceramic Insulator Plates",[
            _pg_line("plate_outer_radius",plate_outer_radius),
            _pg_line("plate_neck_radius",plate_neck_radius),
            _pg_line("plate_rim_thickness",plate_rim_thickness),
            _pg_line("plate_height",plate_height),
            _pg_line("plate_spacing",plate_spacing),
            _pg_line("edge_bead_radius",edge_bead_radius)],5],
        if(Labels_plate_profile) [_pg_loc0,"Plate profile",[
            _pg_line("support_friendly_plates",support_friendly_plates),
            _pg_line("plate_underside_slope",plate_underside_slope),
            _pg_line("plate_upward_rounding",plate_upward_rounding),
            _pg_line("plate_cone_depth",plate_cone_depth),
            _pg_line("plate_cone_rounding",plate_cone_rounding),
            _pg_line("plate_support_rim_thickness",plate_support_rim_thickness),
            _pg_line("plate_bowl_curve",plate_bowl_curve)],6],
        if(Labels_plate_profile) [undef,"Plate profile +",[
            _pg_line("plate_bowl_fill",plate_bowl_fill)],6],
        if(Labels_metal_hardware) [_pg_loc4,"Core",[
            _pg_line("center_rod_radius",center_rod_radius)],7],
        if(Labels_metal_hardware) [_pg_loc3,"Cap",[
            _pg_line("end_cap_radius",end_cap_radius),
            _pg_line("end_cap_height",end_cap_height),
            _pg_line("end_terminal_radius",end_terminal_radius),
            _pg_line("end_terminal_height",end_terminal_height),
            _pg_line("connection_overlap",connection_overlap)],7],
        if(Labels_links) [_pg_loc1,"Links",[
            _pg_line("link_ring_radius",link_ring_radius),
            _pg_line("link_ring_thickness",link_ring_thickness),
            _pg_line("half_link_overlap_angle",half_link_overlap_angle),
            _pg_line("link_lug_radius",link_lug_radius)],8],
        if(Labels_color) [_pg_loc2,"Dimensions",[
            _pg_line("dimension_color",dimension_color)],9],
        if(Labels_color) [_pg_loc0,"Plate",[
            _pg_line("ceramic_color",ceramic_color)],9],
        if(Labels_color) [_pg_loc3,"Cap",[
            _pg_line("metal_color",metal_color)],9],
        if(Labels_color) [_pg_loc1,"Link",[
            _pg_line("link_color",link_color)],9]
    ];
    _pg_layout(_pg_cards,[-_r,-_r,-_h-insulator_gap],[_r,_r,_h+insulator_gap]);
}
if($preview && (Labels_chain ||
    Labels_dimension_display ||
    Labels_holes_for_custom_links ||
    Labels_half_link_rotation ||
    Labels_individual_end_rotations ||
    Labels_ceramic_insulator_plates ||
    Labels_plate_profile ||
    Labels_metal_hardware ||
    Labels_links ||
    Labels_color)) _pg_annotations();
