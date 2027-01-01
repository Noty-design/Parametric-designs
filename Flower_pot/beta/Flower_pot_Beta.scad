/* ========================================================================== 

   Modular Flower Pot Beta Model for 3D Printing
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs
   DESCRIPTION
   -----------
   An advanced modular flower pot divided into radial sectors and horizontal
   layers.  It supports removable dowel pegs, recessed press clips, automatic
   local wall reinforcement, configurable display layouts, and a calculated
   radius report for checking usable internal space.

   COORDINATES AND UNITS
   ---------------------
   All dimensions are millimetres.  The assembled pot is centred on the global
   Z axis, begins at Z=0, and opens upward.  Angles advance counter-clockwise
   around Z when viewed from above.  Local radial directions point away from Z;
   local tangent directions follow the pot circumference.

   BOOLEAN STRATEGY
   ----------------
   A complete reinforced shell is intersected with angular and horizontal cut
   volumes to obtain each section.  Connector and press-clip recesses are then
   subtracted.  Small overlaps intentionally avoid fragile coplanar contacts.

   This file is intentionally heavily commented so future parameter and geometry
   changes are easier to understand and make safely.
   ========================================================================== */ 
   
/* [View and export] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_view_and_export = false;
// Inspect the assembly, arrange parts for printing or isolate one section.
display_mode = "assembled"; // [assembled:Assembled, print_layout:Print layout, single_piece:Single piece, pegs_only:Pegs only, press_clips_only:Press clips only, press_recesses_only:Press recesses only]
// Separation in mm for inspection. Use 0 to check mating faces.
explode_distance = 10; // [0:1:100]
// Single piece only. Count sectors around the pot starting at 0.
single_piece_radial_index = 0; // [0:1:15]
// Single piece only. Count levels from the bottom starting at 0.
single_piece_height_index = 0; // [0:1:9]

/* [Dimensions] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_dimensions = false;
// Outside radius in mm below the rim. Double it for the top diameter.
pot_top_radius = 100; // [30:5:300]
// Outside radius of the base in mm. Use the top radius for straight walls.
pot_bottom_radius = 70; // [20:5:250]
// Assembled height in mm.
pot_height = 150; // [50:5:400]
// Wall thickness in mm. Allow room for the selected connectors.
wall_thickness = 3; // [3:0.5:30]
// Thickness of the floor in mm.
bottom_thickness = 8; // [2:1:30]
// Radius of the drain hole in mm. Set to 0 for a closed floor.
drain_hole_radius = 15; // [0:1:50]

/* [Sections] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_sections = false;
// Number of sectors around the pot. Use 1 for an unbroken ring.
radial_pieces = 4; // [1:1:16]
// Number of stacked levels. Use 1 for the full height.
height_pieces = 3; // [1:1:10]

/* [Smooth Rim and Lip] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_smooth_rim_and_lip = false;
// Width of the rim in mm.
lip_width = 8; // [0:1:40]
// Height of the rim in mm.
lip_height = 10; // [0:1:50]
// Height of the slope under the rim in mm. Increase for a gentler overhang.
lip_transition_height = 14; // [0:1:60]
// Bevel on the inside edge of the opening in mm.
inner_rim_bevel = 3; // [0:0.5:12]

/* [Connector Systems] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_connector_systems = false;
// Enables cylindrical/spherical dowel pegs and their matching sockets.
use_socket_pegs = true;
// Enable the clip system, then choose which seams receive clips.
use_inner_press_clips = true;
// Join neighbouring sectors along the upright seams.
use_vertical_seam_press_clips = true;
// Join stacked levels across the horizontal seams.
use_horizontal_seam_press_clips = true;

/* [Separate Peg Connectors] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_separate_peg_connectors = false;
// Radius and straight cylindrical length of each removable dowel.
connector_radius = 2; // [0.8:0.1:8]
// Peg length in mm. Check the available socket depth.
connector_length = 12; // [8:1:50]
// Fit allowance in mm around the peg. Increase if the peg binds.
connector_clearance = 0.25; // [0:0.05:1.5]
// Number of pegs joining a section to the level above it.
vertical_pegs_per_section = 2; // [1:1:5]
// Number of pegs across the side seam of a section.
side_pegs_per_section = 2; // [1:1:5]
// Keep every peg socket hidden below the outside surface.
hide_sockets_from_outside = true;
// Minimum unbroken outer skin retained between every socket and outside surface.
socket_outer_skin = 0.8; // [0.4:0.1:3]
// Additional inward safety margin for preview rounding and low-resolution facets.
socket_hide_safety_margin = 0.25; // [0:0.05:1]
// Minimum material retained behind a socket toward the pot interior.
socket_inner_skin = 0.8; // [0.4:0.1:3]
// Allows local connector bosses to grow inward when required by socket depth.
connector_boss_auto_depth = true;
// Global radial correction applied to all socket centres.
socket_radial_offset = 0; // [-20:0.5:20]
// Displays a separately printable set of all required dowel pegs.
show_loose_pegs = true;

/* [Vertical socket alignment] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_vertical_socket_alignment = false;
// Rotate the vertical sockets around the pot axis in degrees.
vertical_socket_angle_offset = 0; // [-30:0.5:30]
// Shift vertical sockets in mm along the radius.
vertical_socket_radial_offset = 0; // [-20:0.25:20]
// Shift vertical sockets sideways along the tangent in mm.
vertical_socket_tangent_offset = 0; // [-20:0.5:20]
// Extra depth in mm for each vertical socket.
vertical_socket_length_extra = 0.4; // [0:0.1:20]

/* [Side socket alignment] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_side_socket_alignment = false;
// Fine position and orientation controls for sockets crossing radial seams.
side_socket_radial_offset = 0; // [-20:0.5:20]
// Shift side sockets along the tangent in mm.
side_socket_tangent_offset = 0; // [-20:0.5:20]
// Move the side sockets vertically in mm.
side_socket_z_offset = 0; // [-30:0.5:30]
// Rotate the side socket axis in degrees.
side_socket_axis_angle_offset = 0; // [-30:0.5:30]
// Extra depth in mm for the side sockets.
side_socket_length_extra = 0.4; // [0:0.1:20]

/* [Local Connector Reinforcements] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_local_connector_reinforcements = false;
// Thicken the wall locally around the peg sockets.
use_connector_bosses = true;
// Minimum inward boss depth. Automatic sizing may increase this value.
connector_boss_min_inward_depth = 1.0; // [0.5:0.1:8]
// Additional material surrounding each socket after automatic sizing.
connector_boss_extra_margin = 1.2; // [0.4:0.1:6]
// Small overlap into the existing wall that guarantees a solid union.
connector_boss_wall_overlap = 0.6; // [0.2:0.1:2]
// Extra safety allowance added to calculated boss height and width.
connector_boss_size_safety = 0.8; // [0:0.1:3]
// Extra vertical allowance for bosses following the sloped conical wall.
connector_boss_tilt_height_allowance = 0.8; // [0:0.1:4]
// Manual vertical boss correction. Normally left at zero.
connector_boss_z_offset = 0; // [-5:0.1:5]

/* [Local Press Clip Reinforcements] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_local_press_clip_reinforcements = false;
// Add local pads behind the recessed press-clip pockets.
use_press_clip_bosses = true;
// Additional inward wall depth behind each press-clip recess.
press_clip_boss_inward_depth = 1.8; // [0.5:0.1:8]
// Extra material surrounding the complete press-clip recess outline.
press_clip_boss_margin = 1.5; // [0.5:0.1:6]
// Overlap into the original wall that guarantees a solid union.
press_clip_boss_wall_overlap = 0.6; // [0.2:0.1:2]

/* [Inner Press Clips] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_inner_press_clips = false;
// Selects a capsule-like rounded bar or an O---O dogbone silhouette.
press_clip_style = "rounded_bar"; // [rounded_bar:Rounded bar, dogbone:Dog bone]
// Radius of the enlarged clip ends.
press_clip_end_radius = 4; // [2:0.5:12]
// Width of the narrow bridge between clip ends in mm.
press_clip_neck_width = 4; // [1.5:0.5:12]
// Overall clip length in mm.
press_clip_length = 24; // [10:1:70]
// Clip depth in mm. Check the recess against the wall thickness.
press_clip_depth = 2.2; // [1:0.1:8]
// Gap in mm between clip and recess. Increase for easier insertion.
press_clip_clearance = 0.35; // [0:0.05:1.5]
// Horizontal split in each end of the loose clip for spring compression. 0 disables it.
press_clip_split_gap = 0.7; // [0:0.1:3]

/* [Clip alignment] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_clip_alignment = false;
// Radial, tangential, and angular fine adjustments for clip placement.
press_clip_radial_offset = 0; // [-10:0.5:10]
// Shift the clip along the tangent in mm.
press_clip_tangent_offset = 0; // [-10:0.5:10]
// Adjust the clip angle in degrees.
press_clip_angle_offset = 0; // [-30:0.5:30]
// Extra twist of the recess outline within the local wall plane.
press_clip_recess_twist_angle = 0; // [-30:0.5:30]
// Automatically tilts recesses and bosses to follow the conical inner wall.
press_clip_auto_wall_tilt = true;
// Fine correction added to the automatically calculated wall angle.
press_clip_wall_tilt_offset = 0; // [-15:0.1:15]
// Fixed wall tilt used only when automatic tilt is disabled.
press_clip_wall_tilt_angle = 0; // [-30:0.1:30]
// Minimum vertical margin for clip placement in mm.
press_clip_z_margin = 10; // [0:1:40]

/* [Clip count and inspection] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_clip_count_and_inspection = false;
// Number of clips distributed along each enabled seam type.
vertical_press_clips_per_seam = 1; // [1:1:5]
// Number of clips per section along a horizontal seam.
horizontal_press_clips_per_section = 1; // [1:1:5]
// Show the clips in the preview when the clip system is enabled.
show_press_clips = true;
// Show the recess cutter geometry as solid debug shapes together with the pot.
show_press_clip_recess_debug = false;

/* [Calculated Radius Report] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_calculated_radius_report = false;
// Prints calculated top/bottom radii and diameters in the OpenSCAD console.
show_radius_report = true;
// Include local reinforcements when measuring the usable inside radius.
include_bosses_in_radius_report = true;
// Adds a freestanding text panel containing calculated values to the model view.
show_radius_report_in_model = true;
// Adds guide rings at the effective inner bottom and top radii.
show_radius_guide_rings = true;
// Character size used by the in-model radius report.
radius_report_text_size = 6; // [3:0.5:16]
// Horizontal clearance between the pot and report panel.
radius_report_panel_offset = 30; // [5:1:150]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Preview colour 1 in the repeating section palette. Use #RRGGBB.
piece_color_1 = "#4E79A7"; // 7
// Preview colour 2 in the repeating section palette. Use #RRGGBB.
piece_color_2 = "#F28E2B"; // 7
// Preview colour 3 in the repeating section palette. Use #RRGGBB.
piece_color_3 = "#59A14F"; // 7
// Preview colour 4 in the repeating section palette. Use #RRGGBB.
piece_color_4 = "#B07AA1"; // 7
// Preview colour of loose pegs in #RRGGBB.
peg_color = "#DDDDDD"; // 7
// Preview colour of the clips in #RRGGBB.
press_clip_color = "#CCCCCC"; // 7
// Highlight the clip recesses in the inspection view.
press_recess_debug_color = "#FF3333"; // 7
// Colour of the radius measurements in the preview.
radius_report_color = "#111111"; // 7
// Colour of the reference rings in the preview.
radius_guide_ring_color = "#FF00FF"; // 7

/* [Resolution] */
// Segments per circle. Lower for faster previews or raise for smoother curves.
$fn = 48; // [12:1:256]

/* [Hidden] */
// ---------------------------------------------------------------------------
// Derived dimensions and connector geometry
// ---------------------------------------------------------------------------

// Prevent the wall from consuming the entire bottom radius.
effective_wall_thickness = min(wall_thickness, pot_bottom_radius - 6);

// Clamp the lip ramp so it remains above the retained bottom region.
effective_lip_transition_height = min(lip_transition_height, max(0, pot_height - lip_height - bottom_thickness));
// Peg/socket size is independent of the general wall thickness.
// Local bosses provide the required extra material.
effective_connector_radius = connector_radius;

// Clip depth is limited to 65 percent of the general wall thickness.
effective_press_clip_depth = min(
    press_clip_depth,
    effective_wall_thickness * 0.65
);

// Receiving socket radius includes radial fit clearance around the peg.
socket_radius = connector_radius + connector_clearance;

// Oversized clipping envelope used by angular and height cut volumes.
outer_preview_radius = max(pot_top_radius + lip_width + 20, pot_bottom_radius + 20);

// Returns the extra edge margin used around automatically sized connector bosses.
function connector_boss_edge_margin() =
    connector_boss_extra_margin
    + connector_boss_size_safety;

// Calculates tangential boss width around vertical socket holes.
function vertical_connector_boss_tangent_width() =
    2 * (
        socket_radius
        + connector_boss_edge_margin()
    );

// vertical_dowel() includes the cylinder length plus one spherical
// end radius above and below the cylinder.
// This function provides enough boss height for the complete expanded cutter.
function vertical_connector_boss_height() =
    connector_length
    + vertical_socket_length_extra
    + 2 * socket_radius
    + 2 * connector_boss_edge_margin()
    + connector_boss_tilt_height_allowance;

// rounded_dowel() includes the same spherical extension along its axis.
// Therefore the side boss spans connector length, both end radii, and margins.
function side_connector_boss_tangent_width() =
    connector_length
    + side_socket_length_extra
    + 2 * socket_radius
    + 2 * connector_boss_edge_margin();

// Calculates side-connector boss height around the socket diameter.
function side_connector_boss_height() =
    2 * (
        socket_radius
        + connector_boss_edge_margin()
    );

// Linearly interpolates the outside wall radius at height z.
function radius_at_height(z) =
    pot_bottom_radius + (pot_top_radius - pot_bottom_radius) * (z / pot_height);

// Effective inside radius at the bottom of the cavity.
function inner_wall_bottom_radius() =
    max(1, pot_bottom_radius - effective_wall_thickness);

// Effective inside radius near the top, including the inward rim bevel.
function inner_wall_top_radius() =
    max(
        1,
        pot_top_radius
        - effective_wall_thickness
        - inner_rim_bevel
    );

// Linearly interpolates between calculated bottom and top inside radii.
function inner_radius_at_height(z) =
    inner_wall_bottom_radius()
    + (
        inner_wall_top_radius()
        - inner_wall_bottom_radius()
    ) * (z / pot_height);

// Nominal socket centre at the middle of the general wall thickness.
function centered_socket_radius(z) =
    radius_at_height(z)
    - effective_wall_thickness * 0.5;

// Radial change in the outside wall per millimetre of height.
function outer_wall_radius_slope() =
    (pot_top_radius - pot_bottom_radius) / pot_height;

// A vertical socket spans several millimetres above and below its centre.
// On a conical pot, its lower portion is closer to the outside surface.
// This extra inset prevents that lower part from breaking through.
function vertical_socket_slope_compensation() =
    abs(outer_wall_radius_slope())
    * (
        connector_length
        + vertical_socket_length_extra
    ) / 2;

// A tangent-oriented side socket moves farther from the pot centre toward
// both ends. This sagitta compensation keeps its ends below the outside skin.
function side_socket_curve_compensation(z) =
    let(
        outer_safe_radius =
            max(
                1,
                radius_at_height(z)
                - socket_outer_skin
                - socket_radius
            ),
        half_socket_length =
            (
                connector_length
                + side_socket_length_extra
            ) / 2
    )
    sqrt(
        outer_safe_radius * outer_safe_radius
        + half_socket_length * half_socket_length
    )
    - outer_safe_radius;

// Deepest safe centre radius for a vertical socket while preserving the outer
// skin, full socket radius, wall-slope allowance, and rendering safety margin.
function hidden_vertical_socket_radius(z) =
    radius_at_height(z)
    - socket_outer_skin
    - socket_radius
    - vertical_socket_slope_compensation()
    - socket_hide_safety_margin;

// Equivalent safe centre radius for a tangent-oriented side socket, including
// the curvature compensation calculated at this height.
function hidden_side_socket_radius(z) =
    radius_at_height(z)
    - socket_outer_skin
    - socket_radius
    - side_socket_curve_compensation(z)
    - socket_hide_safety_margin;

// General mid-wall socket centre plus the shared manual radial adjustment.
function socket_center_radius(z) =
    centered_socket_radius(z) + socket_radial_offset;

// Final radial centre for vertical sockets.  Hidden mode selects the protected
// radius; visible mode uses the nominal wall centre before applying offsets.
function vertical_socket_center_radius(z) =
    (
        hide_sockets_from_outside
            ? hidden_vertical_socket_radius(z)
            : centered_socket_radius(z)
    )
    + socket_radial_offset
    + vertical_socket_radial_offset;

// Final radial centre for tangential side sockets with its own correction.
function side_socket_center_radius(z) =
    (
        hide_sockets_from_outside
            ? hidden_side_socket_radius(z)
            : centered_socket_radius(z)
    )
    + socket_radial_offset
    + side_socket_radial_offset;

// Outer radial face of a connector boss, slightly overlapping the existing wall.
function connector_boss_outer_radius(z) =
    inner_radius_at_height(z)
    + connector_boss_wall_overlap;

// Innermost boss radius needed to leave socket_inner_skin behind a socket.
function connector_boss_required_inner_radius(
    socket_center_r
) =
    socket_center_r
    - socket_radius
    - socket_inner_skin;

// Chooses the boss's inner radius.  Automatic mode uses whichever requirement
// produces the deeper boss: minimum depth or required socket backing material.
function connector_boss_inner_radius(
    z,
    socket_center_r
) =
    connector_boss_auto_depth
        ? min(
            inner_radius_at_height(z)
                - connector_boss_min_inward_depth,
            connector_boss_required_inner_radius(
                socket_center_r
            )
        )
        : inner_radius_at_height(z)
            - connector_boss_min_inward_depth;

// Converts the boss's radial boundaries into total inward depth.
function connector_boss_inward_depth_at(
    z,
    socket_center_r
) =
    connector_boss_outer_radius(z)
    - connector_boss_inner_radius(
        z,
        socket_center_r
    );

// Mid-radius used to position the rectangular boss between its radial faces.
function connector_boss_center_radius(
    z,
    socket_center_r
) =
    (
        connector_boss_outer_radius(z)
        + connector_boss_inner_radius(
            z,
            socket_center_r
        )
    ) / 2;

// Angle of the conical inside wall relative to vertical, derived from its change
// in radius over the full pot height.
function pot_wall_tilt_angle() =
    atan(
        (
            inner_wall_top_radius()
            - inner_wall_bottom_radius()
        ) / pot_height
    );

// Selects automatic wall-following tilt plus correction, or a fixed manual tilt.
function effective_press_clip_wall_tilt() =
    press_clip_auto_wall_tilt
        ? pot_wall_tilt_angle() + press_clip_wall_tilt_offset
        : press_clip_wall_tilt_angle;

// Total recess depth includes clearance on both broad faces of the clip.
function press_clip_recess_depth() =
    effective_press_clip_depth + press_clip_clearance * 2;

// Conservative socket centre used for estimating the deepest
// connector boss at a given height.
function report_socket_center_radius(z) =
    min(
        vertical_socket_center_radius(z),
        side_socket_center_radius(z)
    );

// Returns the connector-boss inner envelope for reporting, or the ordinary inner
// wall radius when bosses are excluded or disabled.
function connector_boss_inner_radius_for_report(z) =
    (
        include_bosses_in_radius_report
        && use_connector_bosses
        && use_socket_pegs
    )
        ? connector_boss_inner_radius(
            z,
            report_socket_center_radius(z)
        )
        : inner_radius_at_height(z);

// Returns the press-clip boss envelope for reporting under the same conditions.
function press_clip_boss_inner_radius_for_report(z) =
    (
        include_bosses_in_radius_report
        && use_press_clip_bosses
        && use_inner_press_clips
    )
        ? inner_radius_at_height(z)
            - press_clip_boss_inward_depth
        : inner_radius_at_height(z);

// Conservative usable radius is the smallest of the plain wall and both enabled
// reinforcement envelopes at the requested height.
function effective_inner_radius_with_bosses(z) =
    min(
        inner_radius_at_height(z),
        connector_boss_inner_radius_for_report(z),
        press_clip_boss_inner_radius_for_report(z)
    );

// Convenience wrappers for the two elevations shown in the radius report.
function effective_top_inner_radius_with_bosses() =
    effective_inner_radius_with_bosses(pot_height);

// Evaluates the same conservative usable radius at the pot bottom.
function effective_bottom_inner_radius_with_bosses() =
    effective_inner_radius_with_bosses(0);

// Alternates four preview colours by radial and vertical index.
function piece_color(ri, hi) =
    ((ri + hi) % 4 == 0) ? piece_color_1 :
    ((ri + hi) % 4 == 1) ? piece_color_2 :
    ((ri + hi) % 4 == 2) ? piece_color_3 : piece_color_4;

// Counts dowels needed across every internal horizontal joint.
function vertical_joint_peg_count() =
    use_socket_pegs
        ? radial_pieces * max(0, height_pieces - 1)
          * ((radial_pieces <= 1)
                ? max(3, vertical_pegs_per_section * 2)
                : vertical_pegs_per_section)
        : 0;

// Counts dowels needed around all radial seams and vertical layers.
function side_joint_peg_count() =
    (use_socket_pegs && radial_pieces > 1)
        ? radial_pieces * height_pieces * side_pegs_per_section
        : 0;

// Total separately printable dowel count.
function total_loose_peg_count() =
    vertical_joint_peg_count() + side_joint_peg_count();

// Counts all enabled press clips across radial and horizontal seams.
function total_press_clip_count() =
    use_inner_press_clips
        ? ((use_vertical_seam_press_clips && radial_pieces > 1)
            ? radial_pieces * height_pieces * vertical_press_clips_per_seam
            : 0)
          + ((use_horizontal_seam_press_clips && height_pieces > 1)
            ? radial_pieces * (height_pieces - 1) * horizontal_press_clips_per_section
            : 0)
        : 0;

// Creates a capsule-ended dowel aligned along local X.
module rounded_dowel(r, len) {
    rotate([0, 90, 0])
        union() {
            cylinder(r = r, h = len, center = true, $fn = 40);
            translate([0, 0, len / 2]) sphere(r = r, $fn = 40);
            translate([0, 0, -len / 2]) sphere(r = r, $fn = 40);
        }
}

// Creates the same capsule-ended dowel aligned along local Z.
module vertical_dowel(r, len) {
    union() {
        cylinder(r = r, h = len, center = true, $fn = 40);
        translate([0, 0, len / 2]) sphere(r = r, $fn = 40);
        translate([0, 0, -len / 2]) sphere(r = r, $fn = 40);
    }
}

// Builds the O---O dogbone clip outline from two circular ends and a rectangular
// neck.  clearance expands both end radius and neck width for recess cutters.
module dogbone_base_2d(len, end_r, neck_w, clearance = 0) {
    er = end_r + clearance;
    nw = neck_w + clearance * 2;

    union() {
        translate([-len / 2, 0]) circle(r = er, $fn = 36);
        translate([ len / 2, 0]) circle(r = er, $fn = 36);
        square([len, nw], center = true);
    }
}

// Builds a smooth capsule-like clip outline by hulling two circular endpoints.
// The maximum expression prevents the middle from becoming too narrow relative
// to the enlarged ends.
module rounded_bar_base_2d(len, end_r, neck_w, clearance = 0) {
    er = end_r + clearance;
    nw = max(neck_w + clearance * 2, er * 1.6);

    hull() {
        translate([-len / 2, 0]) circle(r = nw / 2, $fn = 36);
        translate([ len / 2, 0]) circle(r = nw / 2, $fn = 36);
    }
}

// Selects and optionally slots the complete two-dimensional clip outline.
// Split slots are cut only into actual loose clips; recess outlines pass
// split_gap=0 and therefore remain continuous for a predictable press fit.
module press_clip_2d(
    len,
    end_r,
    neck_w,
    clearance = 0,
    style = press_clip_style,
    split_gap = press_clip_split_gap
) {
    difference() {
        // Dispatch to the selected base silhouette.
        if (style == "dogbone")
            dogbone_base_2d(len, end_r, neck_w, clearance);
        else
            rounded_bar_base_2d(len, end_r, neck_w, clearance);

        // Horizontal spring slot in each end.
        // The recess has no slot because split_gap is set to 0 there.
        if (split_gap > 0 && clearance == 0) {
            slot_len = end_r * 1.7;

            for (s = [-1, 1])
                translate([s * (len / 2 + end_r * 0.18), 0])
                    square([slot_len, split_gap], center = true);
        }
    }
}

// Extrudes a 2D clip into a radial-wall-normal 3D solid.
// Local axes after placement are X=radial, Y=tangent, and Z=vertical.
// orientation chooses whether clip length follows the tangent or Z direction.
module flat_press_clip(
    len = press_clip_length,
    end_r = press_clip_end_radius,
    neck_w = press_clip_neck_width,
    depth = effective_press_clip_depth,
    clearance = 0,
    orientation = "tangent",
    split_gap = press_clip_split_gap,
    style = press_clip_style
) {
    // Rotate extrusion thickness from Z onto local radial X.
    rotate([0, 90, 0])
        linear_extrude(
            height = depth + clearance * 2,
            center = true
        )
            if (orientation == "vertical")
                press_clip_2d(
                    len,
                    end_r,
                    neck_w,
                    clearance,
                    style,
                    split_gap
                );
            else
                rotate([0, 0, 90])
                    press_clip_2d(
                        len,
                        end_r,
                        neck_w,
                        clearance,
                        style,
                        split_gap
                    );
}

// Positions one clearance-expanded press-clip recess against the conical inside
// wall.  Radial and Z offsets account for the cutter's half-depth after tilt so
// its upper and lower edges enter the wall by approximately equal amounts.
module placed_press_clip_recess(
    angle,
    z,
    orientation = "tangent"
) {
    // Determine wall-following tilt and half the complete cutter depth.
    wall_tilt = effective_press_clip_wall_tilt();
    half_depth = press_clip_recess_depth() / 2;

    // Place the cutter from the inner wall surface along the wall normal.
    // This keeps the upper and lower cutter edges at approximately equal
    // depth in the conical wall.
    recess_radius =
        inner_radius_at_height(z)
        + half_depth * cos(wall_tilt)
        + press_clip_radial_offset;

    recess_z =
        z
        - half_depth * sin(wall_tilt);

    // Combine radial, tangential, and vertical placement before aligning the
    // cutter with the seam and conical wall.
    translate([
        recess_radius * cos(angle)
            + press_clip_tangent_offset * cos(angle + 90),

        recess_radius * sin(angle)
            + press_clip_tangent_offset * sin(angle + 90),

        recess_z
    ])
        rotate([0, 0, angle + press_clip_recess_twist_angle])
            rotate([0, wall_tilt, 0])
                flat_press_clip(
                    clearance = press_clip_clearance,
                    orientation = orientation,
                    split_gap = 0
                );
}

// Creates one rectangular inward reinforcement behind a connector socket.
// Depth and radial centre are computed from socket position so the boss preserves
// both outside skin and minimum inside backing material.
module inner_wall_reinforcement_pad(
    angle,
    socket_z,
    tangent_width,
    pad_height,
    socket_center_r,
    tangent_offset = 0
) {
    pad_depth =
        connector_boss_inward_depth_at(
            socket_z,
            socket_center_r
        );

    pad_center_radius =
        connector_boss_center_radius(
            socket_z,
            socket_center_r
        );

    // Connector bosses are intentionally not tilted.  Their vertical centre is
    // exactly the socket centre, so material extends equally above and below the
    // complete capsule-ended cutter.
    translate([
        pad_center_radius * cos(angle)
            + tangent_offset * cos(angle + 90),

        pad_center_radius * sin(angle)
            + tangent_offset * sin(angle + 90),

        socket_z + connector_boss_z_offset
    ])
        rotate([0, 0, angle])
            cube(
                [
                    pad_depth,
                    tangent_width,
                    pad_height
                ],
                center = true
            );
}

// Adds reinforcement pads at both horizontal boundaries of one section wherever
// that boundary is an internal seam.  Positions match vertical socket cutters.
module vertical_connector_bosses_for_section(ri, hi) {
    if (
        use_connector_bosses
        && use_socket_pegs
        && height_pieces > 1
    ) {
        // sd=-1 addresses the lower seam; sd=1 addresses the upper seam.
        for (sd = [-1, 1]) {
            seam_z =
                (sd < 0)
                    ? hi * pot_height / height_pieces
                    : (hi + 1) * pot_height / height_pieces;

            if (seam_z > 0 && seam_z < pot_height) {
                // A non-segmented circumference receives extra distributed pegs.
                count =
                    (radial_pieces <= 1)
                        ? max(
                            3,
                            vertical_pegs_per_section * 2
                        )
                        : vertical_pegs_per_section;

                section_angle =
                    360 / max(1, radial_pieces);

                for (pn = [1 : count]) {
                    // Fractional positions avoid the angular sector boundaries.
                    frac = pn / (count + 1);

                    a =
                        ri * section_angle
                        + frac * section_angle
                        + vertical_socket_angle_offset;

                    inner_wall_reinforcement_pad(
                        a,
                        seam_z,
                        vertical_connector_boss_tangent_width(),
                        vertical_connector_boss_height(),
                        vertical_socket_center_radius(seam_z),
                        vertical_socket_tangent_offset
                    );
                }
            }
        }
    }
}

// Adds connector reinforcement at both radial sides of one section.
module side_connector_bosses_for_section(ri, hi) {
    if (
        use_connector_bosses
        && use_socket_pegs
        && radial_pieces > 1
    ) {
        // ss=0 and ss=1 select the sector's two radial seam planes.
        for (ss = [0, 1]) {
            a = (ri + ss) * 360 / radial_pieces;

            for (pn = [1 : side_pegs_per_section]) {
                frac =
                    pn / (side_pegs_per_section + 1);

                section_height =
                    pot_height / height_pieces;

                z =
                    hi * section_height
                    + frac * section_height
                    + side_socket_z_offset;

                zsafe = min(
                    pot_height - socket_radius - 0.2,
                    max(socket_radius + 0.2, z)
                );

                // Clamp Z away from the pot ends before evaluating wall radius.
                inner_wall_reinforcement_pad(
                    a,
                    zsafe,
                    side_connector_boss_tangent_width(),
                    side_connector_boss_height(),
                    side_socket_center_radius(zsafe),
                    side_socket_tangent_offset
                );
            }
        }
    }
}

// Convenience wrapper that emits both connector-boss families for one section.
module connector_bosses_for_section(ri, hi) {
    vertical_connector_bosses_for_section(ri, hi);
    side_connector_bosses_for_section(ri, hi);
}

// Creates a wall-following rectangular reinforcement behind one press-clip
// recess.  Its footprint includes the full end circles plus a safety margin.
module press_clip_reinforcement_pad(
    angle,
    z,
    orientation = "tangent"
) {
    wall_tilt = effective_press_clip_wall_tilt();

    pad_depth =
        press_clip_boss_inward_depth
        + press_clip_boss_wall_overlap;

    pad_center_radius =
        inner_radius_at_height(z)
        - press_clip_boss_inward_depth / 2
        + press_clip_boss_wall_overlap / 2;

    // Increase the pad footprint around the entire clip recess.
    pad_length =
        press_clip_length
        + 2 * (
            press_clip_end_radius
            + press_clip_boss_margin
        );

    pad_width =
        max(
            press_clip_neck_width,
            2 * press_clip_end_radius
        )
        + 2 * press_clip_boss_margin;

    translate([
        pad_center_radius * cos(angle),
        pad_center_radius * sin(angle),
        z
    ])
        rotate([0, 0, angle + press_clip_recess_twist_angle])
            rotate([0, wall_tilt, 0])
                // Swap length and width when the clip is vertical.
                cube(
                    orientation == "vertical"
                        ? [
                            pad_depth,
                            pad_width,
                            pad_length
                        ]
                        : [
                            pad_depth,
                            pad_length,
                            pad_width
                        ],
                    center = true
                );
}

// Adds press-clip reinforcement along both vertical radial seams of a section.
module vertical_press_clip_bosses_for_section(ri, hi) {
    if (
        use_press_clip_bosses
        && use_inner_press_clips
        && use_vertical_seam_press_clips
        && radial_pieces > 1
    ) {
        // Exclude configurable margins at the top and bottom of this layer.
        section_height = pot_height / height_pieces;

        usable_height = max(
            1,
            section_height - press_clip_z_margin * 2
        );

        for (ss = [0, 1]) {
            seam_angle =
                (ri + ss) * 360 / radial_pieces;

            for (kn = [1 : vertical_press_clips_per_seam]) {
                // Evenly distribute clips through the usable vertical span.
                frac =
                    kn / (vertical_press_clips_per_seam + 1);

                z =
                    hi * section_height
                    + press_clip_z_margin
                    + frac * usable_height;

                press_clip_reinforcement_pad(
                    seam_angle,
                    z,
                    "tangent"
                );
            }
        }
    }
}

// Adds vertical-orientation clip reinforcement at the lower and upper horizontal
// boundaries of a section, excluding the outside bottom and top of the pot.
module horizontal_press_clip_bosses_for_section(ri, hi) {
    if (
        use_press_clip_bosses
        && use_inner_press_clips
        && use_horizontal_seam_press_clips
        && height_pieces > 1
    ) {
        // sd selects the lower or upper layer boundary.
        for (sd = [-1, 1]) {
            seam_z =
                (sd < 0)
                    ? hi * pot_height / height_pieces
                    : (hi + 1) * pot_height / height_pieces;

            if (seam_z > 0 && seam_z < pot_height) {
                section_angle =
                    360 / max(1, radial_pieces);

                for (
                    kn = [1 : horizontal_press_clips_per_section]
                ) {
                    // Distribute clips through the sector's angular span.
                    frac =
                        kn
                        / (
                            horizontal_press_clips_per_section
                            + 1
                        );

                    a =
                        ri * section_angle
                        + frac * section_angle
                        + press_clip_angle_offset;

                    press_clip_reinforcement_pad(
                        a,
                        seam_z,
                        "vertical"
                    );
                }
            }
        }
    }
}

// Convenience wrapper that emits both press-clip reinforcement families.
module press_clip_bosses_for_section(ri, hi) {
    vertical_press_clip_bosses_for_section(ri, hi);
    horizontal_press_clip_bosses_for_section(ri, hi);
}

// Builds the complete hollow pot shell before modular slicing.
// Outer wall, lip transition, and lip band are united; the tapered interior,
// optional rim bevel, and drainage hole are then subtracted.
module main_pot_shell() {
    difference() {
        union() {
            // Primary tapered outside body.
            cylinder(
                r1 = pot_bottom_radius,
                r2 = pot_top_radius,
                h = pot_height
            );

            if (lip_width > 0 && effective_lip_transition_height > 0) {
                // Calculate where the support-conscious lip ramp begins.
                transition_start_z =
                    pot_height
                    - lip_height
                    - effective_lip_transition_height;

                translate([0, 0, transition_start_z])
                    cylinder(
                        r1 = radius_at_height(transition_start_z),
                        r2 = pot_top_radius + lip_width,
                        h = effective_lip_transition_height
                    );
            }

            if (lip_width > 0 && lip_height > 0)
                // Straight reinforced band at the upper rim.
                translate([0, 0, pot_height - lip_height])
                    cylinder(
                        r = pot_top_radius + lip_width,
                        h = lip_height
                    );
        }

        // Main cavity begins above the retained solid bottom.
        translate([0, 0, bottom_thickness])
            cylinder(
                r1 = max(
                    1,
                    pot_bottom_radius - effective_wall_thickness
                ),
                r2 = max(
                    1,
                    pot_top_radius
                    - effective_wall_thickness
                    - inner_rim_bevel
                ),
                h = max(
                    1,
                    pot_height - bottom_thickness + 0.02
                )
            );

        if (inner_rim_bevel > 0)
            // Open the cavity toward the full inside top radius.
            translate([0, 0, pot_height - inner_rim_bevel])
                cylinder(
                    r1 = max(
                        1,
                        pot_top_radius
                        - effective_wall_thickness
                        - inner_rim_bevel
                    ),
                    r2 = max(
                        1,
                        pot_top_radius - effective_wall_thickness
                    ),
                    h = inner_rim_bevel + 0.04
                );

        if (drain_hole_radius > 0)
            // Overcut the base by 1 mm at each end for a reliable through-hole.
            translate([0, 0, -1])
                cylinder(
                    r = min(
                        drain_hole_radius,
                        max(
                            1,
                            pot_bottom_radius
                            - effective_wall_thickness
                            - 2
                        )
                    ),
                    h = bottom_thickness + 2
                );
    }
}

// Creates an oversized angular clipping wedge for radial section ri.
module radial_cut_volume(ri) {
    if (radial_pieces <= 1) {
        // One radial piece receives a complete circular clipping volume.
        translate([0, 0, -1])
            cylinder(
                r = outer_preview_radius * 3,
                h = pot_height + 2,
                $fn = 48
            );
    } else {
        // Determine sector endpoints and sample the outside arc.
        a0 = ri * 360 / radial_pieces;
        a1 = (ri + 1) * 360 / radial_pieces;
        astep = max(2, (a1 - a0) / 12);

        pts = concat(
            // Begin at the pot axis, traverse the arc, then append its exact end.
            [[0, 0]],
            [
                for (a = [a0 : astep : a1])
                    [
                        outer_preview_radius * 3 * cos(a),
                        outer_preview_radius * 3 * sin(a)
                    ]
            ],
            [[
                outer_preview_radius * 3 * cos(a1),
                outer_preview_radius * 3 * sin(a1)
            ]]
        );

        translate([0, 0, -1])
            linear_extrude(height = pot_height + 2)
                polygon(pts);
    }
}

// Creates the oversized horizontal clipping band for height layer hi.
module height_cut_volume(hi) {
    z0 = hi * pot_height / height_pieces;
    z1 = (hi + 1) * pot_height / height_pieces;

    translate([0, 0, z0])
        cylinder(
            r = outer_preview_radius * 3,
            h = z1 - z0,
            $fn = 48
        );
}

// Places vertical capsule-shaped socket cutters at both horizontal boundaries of
// a section, excluding the pot's external bottom and top boundaries.
module vertical_socket_holes_for_section(ri, hi) {
    if (use_socket_pegs && height_pieces > 1) {
        // sd selects the lower or upper layer seam.
        for (sd = [-1, 1]) {
            seam_z =
                (sd < 0)
                    ? hi * pot_height / height_pieces
                    : (hi + 1) * pot_height / height_pieces;

            if (seam_z > 0 && seam_z < pot_height) {
                seam_radius =
                    vertical_socket_center_radius(seam_z);

                count =
                    (radial_pieces <= 1)
                        ? max(
                            3,
                            vertical_pegs_per_section * 2
                        )
                        : vertical_pegs_per_section;

                for (pn = [1 : count]) {
                    // Distribute socket centres inside the angular sector.
                    frac = pn / (count + 1);
                    section_angle =
                        360 / max(1, radial_pieces);

                    a =
                        ri * section_angle
                        + frac * section_angle
                        + vertical_socket_angle_offset;

                    translate([
                        seam_radius * cos(a)
                            + vertical_socket_tangent_offset
                            * cos(a + 90),

                        seam_radius * sin(a)
                            + vertical_socket_tangent_offset
                            * sin(a + 90),

                        seam_z
                    ])
                        vertical_dowel(
                            socket_radius,
                            connector_length
                            + vertical_socket_length_extra
                        );
                }
            }
        }
    }
}

// Places tangent-oriented capsule socket cutters on both radial sides of a
// section.  Z is clamped away from the pot's top and bottom surfaces.
module side_socket_holes_for_section(ri, hi) {
    if (use_socket_pegs && radial_pieces > 1) {
        for (ss = [0, 1]) {
            a = (ri + ss) * 360 / radial_pieces;

            for (pn = [1 : side_pegs_per_section]) {
                frac =
                    pn / (side_pegs_per_section + 1);

                section_height =
                    pot_height / height_pieces;

                z =
                    hi * section_height
                    + frac * section_height
                    + side_socket_z_offset;

                zsafe = min(
                    pot_height - socket_radius - 0.2,
                    max(socket_radius + 0.2, z)
                );

                r = side_socket_center_radius(zsafe);

                // Position in radial/tangent coordinates and rotate the dowel
                // axis along the local seam tangent plus any manual correction.
                translate([
                    r * cos(a)
                        + side_socket_tangent_offset
                        * cos(a + 90),

                    r * sin(a)
                        + side_socket_tangent_offset
                        * sin(a + 90),

                    zsafe
                ])
                    rotate([
                        0,
                        0,
                        a
                        + 90
                        + side_socket_axis_angle_offset
                    ])
                        rounded_dowel(
                            socket_radius,
                            connector_length
                            + side_socket_length_extra
                        );
            }
        }
    }
}

// Places tangent-oriented press-clip recesses along both vertical radial seams.
module vertical_press_clip_recesses_for_section(ri, hi) {
    if (
        use_inner_press_clips
        && use_vertical_seam_press_clips
        && radial_pieces > 1
    ) {
        section_height = pot_height / height_pieces;

        usable_height = max(
            1,
            section_height - press_clip_z_margin * 2
        );

        for (ss = [0, 1]) {
            seam_angle =
                (ri + ss) * 360 / radial_pieces;

            for (kn = [1 : vertical_press_clips_per_seam]) {
                frac =
                    kn / (vertical_press_clips_per_seam + 1);

                z =
                    hi * section_height
                    + press_clip_z_margin
                    + frac * usable_height;

                placed_press_clip_recess(
                    seam_angle,
                    z,
                    "tangent"
                );
            }
        }
    }
}

// Places vertically oriented press-clip recesses at internal horizontal seams.
module horizontal_press_clip_recesses_for_section(ri, hi) {
    if (
        use_inner_press_clips
        && use_horizontal_seam_press_clips
        && height_pieces > 1
    ) {
        for (sd = [-1, 1]) {
            seam_z =
                (sd < 0)
                    ? hi * pot_height / height_pieces
                    : (hi + 1) * pot_height / height_pieces;

            if (seam_z > 0 && seam_z < pot_height) {
                section_angle =
                    360 / max(1, radial_pieces);

                for (
                    kn = [1 : horizontal_press_clips_per_section]
                ) {
                    frac =
                        kn
                        / (
                            horizontal_press_clips_per_section
                            + 1
                        );

                    a =
                        ri * section_angle
                        + frac * section_angle
                        + press_clip_angle_offset;

                    placed_press_clip_recess(
                        a,
                        seam_z,
                        "vertical"
                    );
                }
            }
        }
    }
}

// Emits all press-clip recess cutters across the entire configured pot.  This is
// used by the dedicated debug display mode rather than by section subtraction.
module all_press_clip_recesses() {
    if (use_inner_press_clips) {
        for (hi = [0 : height_pieces - 1]) {
            for (ri = [0 : radial_pieces - 1]) {
                vertical_press_clip_recesses_for_section(
                    ri,
                    hi
                );

                horizontal_press_clip_recesses_for_section(
                    ri,
                    hi
                );
            }
        }
    }
}

// Creates one finished reinforced modular section.
// The shell and local bosses are intersected with this section's wedge and layer;
// all matching connector and clip recesses are then subtracted.
module modular_section(ri, hi) {
    difference() {
        intersection() {
            union() {
                main_pot_shell();
                connector_bosses_for_section(ri, hi);
                press_clip_bosses_for_section(ri, hi);
            }

            radial_cut_volume(ri);
            height_cut_volume(hi);
        }

        vertical_socket_holes_for_section(ri, hi);
        side_socket_holes_for_section(ri, hi);
        vertical_press_clip_recesses_for_section(ri, hi);
        horizontal_press_clip_recesses_for_section(ri, hi);
    }
}

// Arranges the exact number of separately printable dowel pegs in a compact grid.
module loose_connector_pegs() {
    n = total_loose_peg_count();

    if (n > 0) {
        // A near-square grid minimizes the preview footprint.
        cols = ceil(sqrt(n));
        spacing =
            connector_length
            + effective_connector_radius * 5;

        for (i = [0 : n - 1])
            translate([
                (i % cols) * spacing,
                floor(i / cols) * spacing,
                effective_connector_radius
            ])
                color(peg_color)
                    rounded_dowel(
                        effective_connector_radius,
                        connector_length
                    );
    }
}

// Arranges the exact number of separately printable press clips in a grid.
module loose_press_clips() {
    n = total_press_clip_count();

    if (n > 0) {
        cols = ceil(sqrt(n));

        spacing_x =
            press_clip_length
            + press_clip_end_radius * 4
            + 12;

        spacing_y =
            press_clip_end_radius * 5
            + 8;

        for (i = [0 : n - 1])
            translate([
                (i % cols) * spacing_x,
                floor(i / cols) * spacing_y,
                effective_press_clip_depth / 2
            ])
                color(press_clip_color)
                    flat_press_clip(
                        split_gap = press_clip_split_gap
                    );
    }
}

// Extrudes one line of label/value text for the in-model radius report.
module radius_report_line(label_text, value_text, y_position) {
    translate([0, y_position, 0])
        linear_extrude(height = 0.8)
            text(
                str(label_text, value_text),
                size = radius_report_text_size,
                halign = "left",
                valign = "baseline"
            );
}

// Builds a six-line report panel beside the pot.  The panel reports plain outside
// radii, conservative inside radii, and connector diameters in millimetres.
module radius_report_panel() {
    // Position the panel beyond the largest top/lip radius.
    panel_x =
        pot_top_radius
        + lip_width
        + radius_report_panel_offset;

    panel_z = pot_height * 0.55;

    translate([panel_x, 0, panel_z])
        rotate([90, 0, 90])
            color(radius_report_color)
                union() {
                    radius_report_line(
                        "Outer top R: ",
                        str(pot_top_radius, " mm"),
                        0
                    );

                    radius_report_line(
                        "Outer bottom R: ",
                        str(pot_bottom_radius, " mm"),
                        -radius_report_text_size * 1.35
                    );

                    radius_report_line(
                        "Inner top R: ",
                        str(
                            effective_top_inner_radius_with_bosses(),
                            " mm"
                        ),
                        -radius_report_text_size * 2.70
                    );

                    radius_report_line(
                        "Inner bottom R: ",
                        str(
                            effective_bottom_inner_radius_with_bosses(),
                            " mm"
                        ),
                        -radius_report_text_size * 4.05
                    );

                    radius_report_line(
                        "Peg D: ",
                        str(2 * connector_radius, " mm"),
                        -radius_report_text_size * 5.40
                    );

                    radius_report_line(
                        "Socket D: ",
                        str(2 * socket_radius, " mm"),
                        -radius_report_text_size * 6.75
                    );
                }
}

// Creates a thin annular guide at one calculated radius and Z elevation.
module radius_guide_ring(radius_value, z_value) {
    color(radius_guide_ring_color)
        translate([0, 0, z_value])
            difference() {
                cylinder(
                    r = radius_value + 0.35,
                    h = 0.7,
                    center = true,
                    $fn = 96
                );

                cylinder(
                    r = max(0.1, radius_value - 0.35),
                    h = 1.1,
                    center = true,
                    $fn = 96
                );
            }
}

// Dispatches the optional in-model report panel and top/bottom guide rings.
module radius_report_visuals() {
    if (show_radius_report_in_model)
        radius_report_panel();

    if (show_radius_guide_rings) {
        radius_guide_ring(
            effective_bottom_inner_radius_with_bosses(),
            0.8
        );

        radius_guide_ring(
            effective_top_inner_radius_with_bosses(),
            pot_height - 0.8
        );
    }
}

// Displays every modular section in assembled orientation, optionally exploded
// radially and vertically, together with enabled loose parts and report visuals.
module assembled_pot() {
    for (hi = [0 : height_pieces - 1]) {
        for (ri = [0 : radial_pieces - 1]) {
            // Mid-sector angle controls the outward explosion direction.
            mid =
                (radial_pieces > 1)
                    ? (ri + 0.5) * 360 / radial_pieces
                    : 0;

            rex =
                (radial_pieces > 1)
                    ? explode_distance
                    : 0;

            translate([
                rex * cos(mid),
                rex * sin(mid),
                hi * explode_distance
            ])
                color(piece_color(ri, hi))
                    modular_section(ri, hi);
        }
    }

    if (show_press_clip_recess_debug)
        // Semi-transparent cutters help inspect recess alignment.
        color(press_recess_debug_color, 0.45)
            all_press_clip_recesses();

    if (show_loose_pegs && use_socket_pegs)
        translate([
            outer_preview_radius * 1.65,
            -outer_preview_radius * 0.7,
            0
        ])
            loose_connector_pegs();

    if (show_press_clips && use_inner_press_clips)
        translate([
            outer_preview_radius * 1.65,
            outer_preview_radius * 0.35,
            0
        ])
            loose_press_clips();

    radius_report_visuals();
}

// Places all modular sections in a square-like grid, lowers every layer to Z=0,
// and rotates each sector into a consistent inspection/print orientation.
module print_layout() {
    total_sections =
        radial_pieces * height_pieces;

    cols = ceil(sqrt(total_sections));

    layout_spacing =
        (pot_top_radius + lip_width) * 2.7;

    for (hi = [0 : height_pieces - 1]) {
        for (ri = [0 : radial_pieces - 1]) {
            // Flatten radial/layer indices into one grid index.
            si = hi * radial_pieces + ri;

            mid =
                (radial_pieces > 1)
                    ? (ri + 0.5) * 360 / radial_pieces
                    : 0;

            translate([
                (si % cols) * layout_spacing,
                floor(si / cols) * layout_spacing,
                -hi * pot_height / height_pieces
            ])
                rotate([0, 0, -mid])
                    color(piece_color(ri, hi))
                        modular_section(ri, hi);
        }
    }

    rows = ceil(total_sections / cols);

    // Loose connector families are placed beyond the completed section rows.
    if (show_loose_pegs && use_socket_pegs)
        translate([
            0,
            rows * layout_spacing + connector_length,
            0
        ])
            loose_connector_pegs();

    if (show_press_clips && use_inner_press_clips)
        translate([
            outer_preview_radius,
            rows * layout_spacing + connector_length,
            0
        ])
            loose_press_clips();
}

// Displays one safely clamped section plus optional loose parts and report aids.
module selected_single_piece() {
    // Clamp requested indices to the configured section counts.
    sr = min(
        single_piece_radial_index,
        radial_pieces - 1
    );

    sh = min(
        single_piece_height_index,
        height_pieces - 1
    );

    mid =
        (radial_pieces > 1)
            ? (sr + 0.5) * 360 / radial_pieces
            : 0;

    translate([
        0,
        0,
        -sh * pot_height / height_pieces
    ])
        rotate([0, 0, -mid])
            color(piece_color(sr, sh))
                modular_section(sr, sh);

    if (show_loose_pegs && use_socket_pegs)
        translate([
            outer_preview_radius * 0.9,
            0,
            0
        ])
            loose_connector_pegs();

    if (show_press_clips && use_inner_press_clips)
        translate([
            outer_preview_radius * 0.9,
            outer_preview_radius * 0.35,
            0
        ])
            loose_press_clips();

    radius_report_visuals();
}

// Optional console report.  echo() output is informational and does not alter
// geometry; every diameter is calculated directly as twice its matching radius.
if (show_radius_report) {
    echo("=== FLOWER POT RADIUS REPORT ===");

    echo(
        str(
            "Outer bottom radius: ",
            pot_bottom_radius,
            " mm | diameter: ",
            2 * pot_bottom_radius,
            " mm"
        )
    );

    echo(
        str(
            "Outer top radius: ",
            pot_top_radius,
            " mm | diameter: ",
            2 * pot_top_radius,
            " mm"
        )
    );

    echo(
        str(
            "Inner bottom radius without bosses: ",
            inner_radius_at_height(0),
            " mm | diameter: ",
            2 * inner_radius_at_height(0),
            " mm"
        )
    );

    echo(
        str(
            "Inner top radius without bosses: ",
            inner_radius_at_height(pot_height),
            " mm | diameter: ",
            2 * inner_radius_at_height(pot_height),
            " mm"
        )
    );

    echo(
        str(
            "Conservative inner bottom radius with bosses: ",
            effective_bottom_inner_radius_with_bosses(),
            " mm | diameter: ",
            2 * effective_bottom_inner_radius_with_bosses(),
            " mm"
        )
    );

    echo(
        str(
            "Conservative inner top radius with bosses: ",
            effective_top_inner_radius_with_bosses(),
            " mm | diameter: ",
            2 * effective_top_inner_radius_with_bosses(),
            " mm"
        )
    );

    echo(
        str(
            "Peg diameter: ",
            2 * connector_radius,
            " mm | socket diameter: ",
            2 * socket_radius,
            " mm"
        )
    );
}

// Top-level output dispatcher.  Unrecognized modes fall back to assembled_pot().
if (display_mode == "print_layout") {
    print_layout();
} else if (display_mode == "single_piece") {
    selected_single_piece();
} else if (display_mode == "pegs_only") {
    loose_connector_pegs();
} else if (display_mode == "press_clips_only") {
    loose_press_clips();
} else if (display_mode == "press_recesses_only") {
    color(press_recess_debug_color, 0.85)
        all_press_clip_recesses();
} else {
    assembled_pot();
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
    _r=max(pot_bottom_radius,pot_top_radius)+lip_width+explode_distance;
        _show=display_mode=="assembled" || display_mode=="section" || display_mode=="exploded";
        _mid=(pot_top_radius+pot_bottom_radius)/2; _h=pot_height/2;
    _pg_loc0=_show && radial_pieces>1?[_mid,0,_h]:undef;
    _pg_loc1=_show?[-pot_top_radius,0,pot_height]:undef;
    _pg_loc2=_show?[pot_bottom_radius,0,0]:undef;
    _pg_loc3=_show?[0,_mid,_h]:undef;
    _pg_loc4=_show?[drain_hole_radius,0,bottom_thickness]:undef;
    _pg_loc5=_show && height_pieces>1?[0,_mid,pot_height/height_pieces]:undef;
    _pg_loc6=_show && use_inner_press_clips?[_mid-wall_thickness,0,_h]:undef;
    _pg_cards=[
        if(Labels_view_and_export) [undef,"View and export",[
            _pg_line("display_mode",display_mode),
            _pg_line("explode_distance",explode_distance),
            _pg_line("single_piece_height_index",single_piece_height_index)],0],
        if(Labels_view_and_export) [_pg_loc0,"Side seam",[
            _pg_line("single_piece_radial_index",single_piece_radial_index)],0],
        if(Labels_dimensions) [_pg_loc1,"Rim",[
            _pg_line("pot_top_radius",pot_top_radius),
            _pg_line("pot_height",pot_height)],1],
        if(Labels_dimensions) [_pg_loc2,"Bottom",[
            _pg_line("pot_bottom_radius",pot_bottom_radius),
            _pg_line("bottom_thickness",bottom_thickness)],1],
        if(Labels_dimensions) [_pg_loc3,"Wall",[
            _pg_line("wall_thickness",wall_thickness)],1],
        if(Labels_dimensions) [_pg_loc4,"Drain",[
            _pg_line("drain_hole_radius",drain_hole_radius)],1],
        if(Labels_sections) [_pg_loc0,"Side seam",[
            _pg_line("radial_pieces",radial_pieces)],2],
        if(Labels_sections) [_pg_loc5,"Horizontal seam",[
            _pg_line("height_pieces",height_pieces)],2],
        if(Labels_smooth_rim_and_lip) [_pg_loc1,"Smooth Rim and Lip",[
            _pg_line("lip_width",lip_width),
            _pg_line("lip_height",lip_height),
            _pg_line("lip_transition_height",lip_transition_height),
            _pg_line("inner_rim_bevel",inner_rim_bevel)],3],
        if(Labels_connector_systems) [_pg_loc5,"Horizontal seam",[
            _pg_line("use_socket_pegs",use_socket_pegs)],4],
        if(Labels_connector_systems) [_pg_loc1,"Rim",[
            _pg_line("use_inner_press_clips",use_inner_press_clips),
            _pg_line("use_vertical_seam_press_clips",use_vertical_seam_press_clips),
            _pg_line("use_horizontal_seam_press_clips",use_horizontal_seam_press_clips)],4],
        if(Labels_separate_peg_connectors) [_pg_loc5,"Separate Peg Connectors",[
            _pg_line("connector_radius",connector_radius),
            _pg_line("connector_length",connector_length),
            _pg_line("connector_clearance",connector_clearance),
            _pg_line("vertical_pegs_per_section",vertical_pegs_per_section),
            _pg_line("side_pegs_per_section",side_pegs_per_section),
            _pg_line("hide_sockets_from_outside",hide_sockets_from_outside),
            _pg_line("socket_outer_skin",socket_outer_skin)],5],
        if(Labels_separate_peg_connectors) [undef,"Separate Peg Connectors +",[
            _pg_line("socket_hide_safety_margin",socket_hide_safety_margin),
            _pg_line("socket_inner_skin",socket_inner_skin),
            _pg_line("connector_boss_auto_depth",connector_boss_auto_depth),
            _pg_line("socket_radial_offset",socket_radial_offset),
            _pg_line("show_loose_pegs",show_loose_pegs)],5],
        if(Labels_vertical_socket_alignment) [_pg_loc5,"Vertical socket alignment",[
            _pg_line("vertical_socket_angle_offset",vertical_socket_angle_offset),
            _pg_line("vertical_socket_radial_offset",vertical_socket_radial_offset),
            _pg_line("vertical_socket_tangent_offset",vertical_socket_tangent_offset),
            _pg_line("vertical_socket_length_extra",vertical_socket_length_extra)],6],
        if(Labels_side_socket_alignment) [_pg_loc5,"Side socket alignment",[
            _pg_line("side_socket_radial_offset",side_socket_radial_offset),
            _pg_line("side_socket_tangent_offset",side_socket_tangent_offset),
            _pg_line("side_socket_z_offset",side_socket_z_offset),
            _pg_line("side_socket_axis_angle_offset",side_socket_axis_angle_offset),
            _pg_line("side_socket_length_extra",side_socket_length_extra)],7],
        if(Labels_local_connector_reinforcements) [_pg_loc5,"Local Connector Reinforcements",[
            _pg_line("use_connector_bosses",use_connector_bosses),
            _pg_line("connector_boss_min_inward_depth",connector_boss_min_inward_depth),
            _pg_line("connector_boss_extra_margin",connector_boss_extra_margin),
            _pg_line("connector_boss_wall_overlap",connector_boss_wall_overlap),
            _pg_line("connector_boss_size_safety",connector_boss_size_safety),
            _pg_line("connector_boss_tilt_height_allowance",connector_boss_tilt_height_allowance),
            _pg_line("connector_boss_z_offset",connector_boss_z_offset)],8],
        if(Labels_local_press_clip_reinforcements) [_pg_loc1,"Local Press Clip Reinforcements",[
            _pg_line("use_press_clip_bosses",use_press_clip_bosses),
            _pg_line("press_clip_boss_inward_depth",press_clip_boss_inward_depth),
            _pg_line("press_clip_boss_margin",press_clip_boss_margin),
            _pg_line("press_clip_boss_wall_overlap",press_clip_boss_wall_overlap)],9],
        if(Labels_inner_press_clips) [_pg_loc1,"Inner Press Clips",[
            _pg_line("press_clip_style",press_clip_style),
            _pg_line("press_clip_end_radius",press_clip_end_radius),
            _pg_line("press_clip_neck_width",press_clip_neck_width),
            _pg_line("press_clip_length",press_clip_length),
            _pg_line("press_clip_depth",press_clip_depth),
            _pg_line("press_clip_clearance",press_clip_clearance),
            _pg_line("press_clip_split_gap",press_clip_split_gap)],10],
        if(Labels_clip_alignment) [_pg_loc1,"Clip alignment",[
            _pg_line("press_clip_radial_offset",press_clip_radial_offset),
            _pg_line("press_clip_tangent_offset",press_clip_tangent_offset),
            _pg_line("press_clip_angle_offset",press_clip_angle_offset),
            _pg_line("press_clip_recess_twist_angle",press_clip_recess_twist_angle),
            _pg_line("press_clip_auto_wall_tilt",press_clip_auto_wall_tilt),
            _pg_line("press_clip_wall_tilt_offset",press_clip_wall_tilt_offset),
            _pg_line("press_clip_wall_tilt_angle",press_clip_wall_tilt_angle)],11],
        if(Labels_clip_alignment) [undef,"Clip alignment +",[
            _pg_line("press_clip_z_margin",press_clip_z_margin)],11],
        if(Labels_clip_count_and_inspection) [_pg_loc1,"Clip count and inspection",[
            _pg_line("vertical_press_clips_per_seam",vertical_press_clips_per_seam),
            _pg_line("horizontal_press_clips_per_section",horizontal_press_clips_per_section),
            _pg_line("show_press_clips",show_press_clips),
            _pg_line("show_press_clip_recess_debug",show_press_clip_recess_debug)],12],
        if(Labels_calculated_radius_report) [undef,"Calculated Radius Report",[
            _pg_line("show_radius_report",show_radius_report),
            _pg_line("show_radius_report_in_model",show_radius_report_in_model),
            _pg_line("show_radius_guide_rings",show_radius_guide_rings),
            _pg_line("radius_report_text_size",radius_report_text_size),
            _pg_line("radius_report_panel_offset",radius_report_panel_offset)],13],
        if(Labels_calculated_radius_report) [_pg_loc5,"Horizontal seam",[
            _pg_line("include_bosses_in_radius_report",include_bosses_in_radius_report)],13],
        if(Labels_color) [_pg_loc3,"Wall",[
            _pg_line("piece_color_1",piece_color_1),
            _pg_line("piece_color_2",piece_color_2),
            _pg_line("piece_color_3",piece_color_3),
            _pg_line("piece_color_4",piece_color_4)],14],
        if(Labels_color) [_pg_loc5,"Horizontal seam",[
            _pg_line("peg_color",peg_color)],14],
        if(Labels_color) [_pg_loc1,"Rim",[
            _pg_line("press_clip_color",press_clip_color)],14],
        if(Labels_color) [_pg_loc6,"Press clip",[
            _pg_line("press_recess_debug_color",press_recess_debug_color)],14],
        if(Labels_color) [undef,"Color",[
            _pg_line("radius_report_color",radius_report_color),
            _pg_line("radius_guide_ring_color",radius_guide_ring_color)],14]
    ];
    _pg_layout(_pg_cards,[-_r,-_r,0],[_r,_r,pot_height]);
}
if($preview && (Labels_view_and_export ||
    Labels_dimensions ||
    Labels_sections ||
    Labels_smooth_rim_and_lip ||
    Labels_connector_systems ||
    Labels_separate_peg_connectors ||
    Labels_vertical_socket_alignment ||
    Labels_side_socket_alignment ||
    Labels_local_connector_reinforcements ||
    Labels_local_press_clip_reinforcements ||
    Labels_inner_press_clips ||
    Labels_clip_alignment ||
    Labels_clip_count_and_inspection ||
    Labels_calculated_radius_report ||
    Labels_color)) _pg_annotations();
