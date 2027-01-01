/* ========================================================================== 

   PRINT-IN-PLACE FLEXI SNAKE  -  MULTICOLOUR / TOOLCHANGER EDITION
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   Description: A highly customizable parametric snake toy designed for print-in-place.

   ---------------------------------------------------------------------------
   THIS VARIANT (multi-colour for a 4-toolhead printer such as the Snapmaker U1)
   ---------------------------------------------------------------------------
   Colouring a model for a toolchanger is a *time* problem, not a purge problem.
   The U1 swaps a whole toolhead instead of purging, but a swap still costs
   roughly 5 s (official) to 10-12 s (independent measurements). So:

     * A colour split at a constant Z (a horizontal band) costs ONE swap for the
       whole print, because every layer then contains a single colour.
     * A colour split across X or Y (patches, spots, stripes along the body)
       costs a swap *per layer* at every boundary it crosses. On this snake a
       dorsal stripe running the length of the body would need ~2 swaps on each
       of ~58 layers (0.2 mm layer height), i.e. ~1-2 minutes of pure swapping.

   This file therefore splits the body into three stacked horizontal bands and
   leaves the eyes as the only same-layer colour region (about 25 swaps):

     belly (pale)  ->  flanks/back (body_color)  ->  dorsal band (stripe_color)

   Result: 3 body colours, 2 swaps, plus the eyes. Use the four U1 toolheads as
   belly / body / stripe / eyes.

   Six ready-made palettes are included (color_preset): Ormgrön, Majsgul,
   Korallröd, Isblå, Koppar and Gråsvar, plus "Egen" for your own four colours.
   They all keep the same light-belly / dark-back logic, so nothing but the
   filament changes.

   One quirk worth knowing: the body is not a solid tube, it is a serpentine rib
   wall (that is what makes it flexible). A horizontal band therefore colours
   the tops of the ribs rather than a smooth continuous stripe - that is what
   gives the banded/chevron pattern on the back. The head is solid, so the same
   band lands there as one smooth dark cap that blends into the rib pattern.

   Colours cannot be written into an STL. Two ways to print this:
     A) Set part = "all", export one STL, then in the slicer add a filament
        change at the belly and stripe heights (one swap each).
     B) Set part = "body"/"belly"/"stripe"/"eyes", export one STL per colour,
        merge the parts into one object in the slicer and give each part its own
        filament. Exact, and no measuring of Z heights.

   Everything below the "GEOMETRY MODULES" divider is the original model; only
   the colour assignment, the eye split and the final assembly were changed.
   ========================================================================== */ 


/* [Material export] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_material_export = false;
// Choose one material at a time for export. Keep the same origin in the slicer.
part = "all"; // [all:All parts, body:Body, belly:Belly, stripe:Stripe, eyes:Eyes, tongue:Tongue]

/* [Body size] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_body_size = false;
// Length of the flexible body in mm, excluding the head and tail.
body_length = 100; // 0.1
// Widest part of the flexible body in mm.
body_max_width = 26; // 0.01
// Width at the head joint in mm.
neck_width = 14.5; // 0.01
// Width where the tail meets the body in mm.
tail_start_width = 8; // 0.01
// Number of folds along the body. More folds reduce the space between ribs.
zig_zags = 45; // [1:1:250]
// Width of each flexible rib in mm. Check the gaps when increasing it.
wall_thickness = 0.8; // 0.01
// Overall body height in mm including the curved back.
snake_height = 11.5; // 0.1

/* [Head shape] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_head_shape = false;
// Length in mm from the neck to the base of the snout.
head_length = 20; // 0.1
// Additional length in mm from the snout base to its tip.
snout_length = 14; // 0.1
// Width of the main jaw area at its widest point. This controls how wide the head looks and how big the mouth can open.
head_jaw_width = 22; // 0.01
// Width across the snout in mm.
snout_width = 16; // 0.01
// Height at the snout in mm. Leave enough material above the jaw slit.
snout_height = 8; // 0.1
// Position of the widest part of the head. 0 is the snout base and 1 is the neck.
head_flare_pos = 0.65; // [0:0.01:1]

/* [Colour bands] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_colour_bands = false;
// Lower band height from the build plate in mm. Keep within the straight side wall.
belly_height = 2.6; // 0.1
// Height of the upper band in mm for a three-colour body.
stripe_height = 3.0; // 0.1

/* [Tail] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_tail = false;
// Length of the flexible tail beyond the body in mm.
tail_length = 30; // 0.1
// Taper exponent. A value of 1 gives a linear transition along the tail.
tail_taper_curve = 1.4; // 0.01

/* [Jaw and lower taper] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_jaw_and_lower_taper = false;
// Gap in mm between the jaws. Increase if they fuse during printing.
jaw_clearance = 0.2; // [0.05:0.01:1.5]
// Distance in mm from the snout tip to the jaw hinge.
jaw_slit_depth = 17; // 0.01
// Thin the lower jaw near the hinge to let it flex.
lower_jaw_taper_enabled = true;
// Length of the flexible taper in mm.
lower_jaw_taper_length = 14; // 0.01
// Minimum thickness in mm at the bend. Very thin sections may tear.
lower_jaw_taper_min_thickness = 0.5; // 0.01
// Material in mm left on each side of the taper. Use 0 for a full-width cut.
lower_jaw_taper_side_skin = 0; // 0.01
// Length in mm over which the jaw returns to its full thickness.
lower_jaw_taper_fade_length = 9.5; // 0.01
// Height of the jaw slit above the build plate in mm. Leave room for the hinge underneath.
mouth_z_eval = 2.8; // 0.1

/* [Upper jaw] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_upper_jaw = false;
// Extend the top lip down to follow the lower taper.
upper_jaw_lip_enabled = true;
// Length of the upper lip along the jaw in mm.
upper_jaw_lip_length = 13.6; // 0.01
// Gap in mm between the lip and the tapered lower jaw.
upper_jaw_lip_gap = 0.33; // 0.01
// Embed the lip this far into the upper jaw in mm.
upper_jaw_lip_overlap = 0.22; // 0.01
// Inset each side of the lip in mm. Increase for a narrower lip.
upper_jaw_lip_side_skin = 0; // 0.01

/* [Tongue] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_tongue = false;
// Add a thin projecting tongue. Leave off for a less fragile print.
enable_tongue = false;
// Width of the tongue in mm when enabled.
tongue_width = 2.0; // 0.01
// Shift the tongue forward from the snout tip in mm.
length_from_snout_tip = 0; // 0.1

/* [Flexible hinge] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_flexible_hinge = false;
// Length of the flexible web in mm.
living_hinge_length = 1.2; // 0.01
// Web thickness in mm. A thinner web bends more easily.
living_hinge_thickness = 0.6; // 0.01
// Width of the web in mm. A wider web resists bending.
living_hinge_width = 14; // 0.01
// Length of each reinforced hinge end in mm.
living_hinge_anchor_length = 2.9; // 0.01
// Thickness of the hinge anchors in mm.
living_hinge_anchor_thickness = 1.0; // 0.01
// Overlap between the flexible web and its anchors in mm.
living_hinge_overlap = 0.2; // 0.01
// Material left on either side of the hinge in mm.
living_hinge_side_skin = 0.8; // 0.01

/* [Eyes] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_eyes = false;
// Higher values move the eye socket deeper into the head.
eye_depth_into_head = 0.7; // 0.01
// Fraction of head height. Use 0.5 for the middle and 1 for the top.
eye_vertical_pos = 0.47; // [0:0.01:1]
// Position along the head. A value of 10 uses the reference eye position.
eye_horizontal_pos = 10.0; // 0.01

/* [Back profile] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_back_profile = false;
// Fraction of the back that stays flat. Use 0 for a dome or 1 for a flat top.
back_flatness = 0; // [0:0.01:1]
// Straight side height in mm before the back starts to curve.
vertical_wall_height = 3.5; // 0.01

/* [Scales] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_scales = false;
// Add scales to the body. Turn off while adjusting dimensions to speed up previews.
enable_scales = false;
// Size of individual scales in mm.
scale_size = 4.8; // 0.1
// Spacing as a fraction of scale size. Lower values place the scales closer together.
scale_overlap = 0.55; // [0.1:0.01:1]

/* [Color] */
// Show labels in preview. For live rotation use View > Animate, FPS 0, Steps 2.
Labels_color = false;
// Choose how many height bands to use on the body.
color_scheme = 2; // [0:One colour,1:Two colours,2:Three colours]
// Choose Egen to use the individual custom colours below.
color_preset = "Ormgrön"; // [Egen, Ormgrön, Majsgul, Korallröd, Isblå, Koppar, Gråsvar]
// Main body colour when the palette is Egen.
body_color_custom = "YellowGreen";
// Lower band colour when the palette is Egen.
belly_color_custom = "LightYellow";
// Upper band colour when the palette is Egen.
stripe_color_custom = "DarkOliveGreen";
// Eye colour when the palette is Egen.
eye_color_custom = "DarkSlateGray";
// Preview colour when the tongue is enabled.
tongue_color = "Crimson";

/* [Resolution] */
// Samples along the body. Reduce while editing for a faster preview.
envelope_steps = 110; // [12:1:300]
// Segments around each rounded fold. Lower this value for a faster preview.
body_cylinder_fn = 24; // [12:4:96]
// Spheres used for eyes and eye sockets.
eye_sphere_fn = 32; // [12:4:96]
// Smoothness of the cross-section dome. 48-64 is usually plenty.
profile_curve_fn = 64; // [16:4:128]
// Scale bumps are intentionally low-poly so dense scale coats do not become too heavy.
scale_sphere_fn = 12; // [8:4:48]

/* [Hidden] */
// The presets are just colour names for the on-screen preview. What actually
// reaches the printer is the part split in the EXPORT section, so swap in
// whatever filament you have on the toolheads.
_palettes = [
    // name         body            belly             stripe            eye
    ["Ormgrön",   "YellowGreen",  "LightYellow",    "DarkOliveGreen", "DarkSlateGray"],
    ["Majsgul",   "Goldenrod",    "LemonChiffon",   "DimGray",        "Black"],
    ["Korallröd", "Tomato",       "Seashell",       "Maroon",         "Black"],
    ["Isblå",     "SteelBlue",    "LightCyan",      "Navy",           "Black"],
    ["Koppar",    "Peru",         "Wheat",          "SaddleBrown",    "Black"],
    ["Gråsvar",   "Silver",       "WhiteSmoke",     "DimGray",        "Black"]
];

// Walk the preset table; anything that is not in it (i.e. "Egen") falls through
// to the manual colours above.
function _palette(name, i = 0) =
    (i < len(_palettes) && _palettes[i][0] != name)
        ? _palette(name, i + 1)
        : (i < len(_palettes)
            ? _palettes[i]
            : ["Egen", body_color_custom, belly_color_custom, stripe_color_custom, eye_color_custom]);

// Each row is [name, body, belly, stripe, eye], so the colours start at index 1.
_pal = _palette(color_preset);
body_color   = _pal[1];
belly_color  = _pal[2];
stripe_color = _pal[3];
eye_color    = _pal[4];

// --- CALCULATED REFERENCE POINTS ---
// Effective values after applying constraints to prevent invalid geometry. 
// These are used throughout the model to ensure all math remains valid even with extreme Customizer inputs.
zig_zags_eff = max(1, floor(abs(zig_zags)));
// Effective wall thickness and snake height after enforcing minimum values for printability and functionality.
wall_thickness_eff = max(0.2, abs(wall_thickness));
// Snake height is used in many places as a base dimension, so it's important to enforce a reasonable minimum to prevent collapsing geometry.
snake_height_eff = max(1, abs(snake_height));
// Effective jaw taper dimensions after enforcing minimum thickness for durability and maximum length for flexibility.
body_segment_length = body_length / zig_zags_eff;
// The head and tail anchor lengths are based on the body segment length to ensure they are proportionate to the overall model size.
head_tail_anchor_length = body_segment_length * 1.5;

// X positions for the main head landmarks.
// The neck/body join is at X=0. The head and snout extend into negative X.
snout_base_x = -head_length;
// The snout tip is further out, but the exact position depends on the jaw slit depth and hinge geometry to ensure the mouth opens properly without breaking.
snout_tip_x = -head_length - snout_length;
// The head flare position is calculated based on the head_length and the head_flare_pos parameter, which determines where along the head length the flare occurs.
flare_x = -head_length * (1 - head_flare_pos);

// The hinge is positioned so the center of the living hinge web is located at the mouth gap when the jaw is closed. 
// This allows for a natural bending motion when the jaw opens.
hx = snout_tip_x + jaw_slit_depth;
living_hinge_length_eff = max(0.1, abs(living_hinge_length));
living_hinge_thickness_eff = max(0.2, abs(living_hinge_thickness));
living_hinge_width_eff = max(0.1, abs(living_hinge_width));
living_hinge_anchor_length_eff = max(0.1, abs(living_hinge_anchor_length));
living_hinge_anchor_thickness_eff = max(0.2, abs(living_hinge_anchor_thickness));
living_hinge_overlap_eff = max(0, living_hinge_overlap);
living_hinge_side_skin_eff = max(0, living_hinge_side_skin);
living_hinge_flex_cx = hx - living_hinge_length_eff/2;
living_hinge_jaw_anchor_cx = hx - living_hinge_length_eff - living_hinge_anchor_length_eff/2;
living_hinge_head_anchor_cx = hx + living_hinge_anchor_length_eff/2;
living_hinge_relief_height = mouth_z_eval - living_hinge_thickness_eff;

// --- MULTI-COLOUR BAND LIMITS ---
// The three body colours are stacked slices of one and the same solid, never
// overlapping volumes. Each band therefore only needs one tool change for the
// entire print, and the mesh stays watertight in the slicer.
// belly_top_z is the Z where belly colour stops, stripe_bottom_z where the dark
// dorsal band starts. Both are clamped so silly Customizer values cannot create
// inverted or overlapping bands.
belly_top_z = (color_scheme == 0) ? 0 : clamp(belly_height, 0, snake_height_eff - 0.4);
stripe_bottom_z = (color_scheme < 2) ? snake_height_eff : clamp(snake_height_eff - stripe_height, belly_top_z, snake_height_eff);

// --- FUNCTIONS FOR SMOOTH PROFILES ---
// Helper math functions for smooth head and body transitions.
// OpenSCAD trig functions use degrees, so the interpolation maps t=0..1 to
// 0..180 degrees. That gives a gentle ease-in/ease-out instead of a linear ramp.
// Cosine interpolation between a and b based on t from 0 to 1. Clamped to prevent invalid math.
function cosine_interp(a, b, t) = a + (b - a) * (0.5 - 0.5 * cos(max(0, min(1, t)) * 180));
// Keep a value inside a known interval. Used heavily before sqrt()/division so
// Customizer values cannot create invalid math.
function clamp(val, min_val, max_val) = min(max(val, min_val), max_val);

// Compute head width at a given x coordinate, blending snout, jaw, and neck.
// The expression has three regions:
// 1. Elliptical snout from tip to snout base.
// 2. Smooth widening from snout base into the main jaw width.
// 3. Smooth narrowing from the jaw flare back into the neck/body width.
function get_head_width(x) =
    (x <= snout_base_x) ? 
    // Rounded snout front: an ellipse that goes from snout_width at the base to 0 at the tip. The sqrt creates the rounded profile.
        snout_width * sqrt(max(0.001, 1 - pow((x - snout_base_x)/snout_length, 2))) :
    (x <= flare_x) ? 
    // Blend from snout width to head jaw width across the jaw area for a smooth transition.
        cosine_interp(snout_width, head_jaw_width, (x - snout_base_x) / (flare_x - snout_base_x)) :
    // Blend from head jaw width back to neck width across the flare area for a smooth transition into the body.
        cosine_interp(head_jaw_width, neck_width, (x - flare_x) / (0 - flare_x));

// Compute the outer width of the zig-zag body shape as a normalized curve.
// t is 0 at the neck and 1 at the tail start. The sine curve makes the body
// widest in the middle and narrower at both ends.
function get_zigzag_outer(t) = 
    let ( 
        // Use different endpoint widths before/after the center so the curve
        // blends from neck -> body_max_width -> tail_start_width.
        base = (t < 0.5) ? neck_width : tail_start_width,
        peak = body_max_width
    )
    base + (peak - base) * sin(clamp(t, 0, 1) * 180);

// Compute tail width tapering smoothly from the body to the tail tip.
// tail_taper_curve controls how quickly the tail narrows:
// lower values taper early, higher values keep thickness longer and then end fast.
function get_tail_width(x) =
    let (
        // Convert the world X coordinate into a local 0..1 tail progress value.
        t = clamp((x - body_length) / tail_length, 0, 1),
        curved_t = pow(t, tail_taper_curve)
    )
    max(0.4, tail_start_width * (1 - curved_t));

// Choose the correct width profile depending on x along the snake.
// This is the single width lookup used by the envelope, scales, eyes, and details.
function get_envelope_width(x) =
    (x <= 0) ? get_head_width(x) :
    (x <= body_length) ? get_zigzag_outer(x / body_length) : 
    get_tail_width(x);

// Compute head height at a given x coordinate, blending snout and head profile.
// The snout front is rounded as an ellipse, then the rest of the head blends up
// or down to the body height so the neck transition is smooth.
function get_head_height(x) =
    let(
        // zr is the rounded vertical radius at the snout. base_h keeps the
        // bottom portion from collapsing into a full half-circle.
        zr = snout_height * 0.45,
        base_h = snout_height - zr
    )
    (x <= snout_base_x) ? 
        base_h + zr * sqrt(max(0.001, 1 - pow((x - snout_base_x)/snout_length, 2))) :
    cosine_interp(snout_height, snake_height_eff, (x - snout_base_x) / (0 - snout_base_x));

// Choose the height profile for head, body, and tapered tail.
// The tail height scales with tail width so the tip becomes smaller in both axes.
function get_envelope_height(x) =
    (x <= 0) ? get_head_height(x) :
    (x <= body_length) ? snake_height_eff :
    max(1.5, snake_height_eff * (get_tail_width(x) / tail_start_width));

// --- GEOMETRY MODULES ---

// Create a solid head block for the initial shell before trimming.
// This is intentionally oversized. The final head shape comes from intersecting
// it with snake_envelope(), so this block only needs to cover the region where
// head material may exist.
module base_head() {
    translate([snout_tip_x - 1, -head_jaw_width, 0]) 
        cube([abs(snout_tip_x) + head_tail_anchor_length + 1, head_jaw_width*2, snake_height_eff + 15]);
}

// Create a solid tail block for the final shell before trimming.
// Like base_head(), this is just a rough material block. The tail taper comes
// from snake_envelope().
module base_tail() {
    translate([body_length - head_tail_anchor_length, -tail_start_width, 0]) 
        cube([tail_length + head_tail_anchor_length + 2, tail_start_width*2, snake_height_eff + 15]);
}

// Build the zig-zag flexible body using a series of hulls between cylinders.
// Each segment alternates from one side of the body envelope to the other.
// The line is thickened with cylinders and hull(), creating a continuous
// print-in-place spring wall rather than separate links.
module base_body() {
    for (i = [0:zig_zags_eff-1]) {
        // t1/t2 are normalized positions of the current segment endpoints.
        t1 = i / zig_zags_eff;
        t2 = (i+1) / zig_zags_eff;
        
        // Subtract half a wall on each side so the cylinder centerline stays
        // inside the outer envelope instead of poking through it.
        w1_center = get_zigzag_outer(t1) - wall_thickness_eff;
        w2_center = get_zigzag_outer(t2) - wall_thickness_eff;
        
        // Alternating endpoint sides create the zig-zag spring path.
        y1 = (i % 2 == 0) ? w1_center/2 : -w1_center/2;
        y2 = ((i+1) % 2 == 0) ? w2_center/2 : -w2_center/2;
        
        // Hull between two vertical cylinders turns a pair of points into a
        // printable thick beam with rounded ends.
        hull() {
            // The cylinders are taller than the snake height to ensure they fully intersect the envelope, preventing gaps in the final shell.
            translate([t1 * body_length, y1, 0]) cylinder(r=wall_thickness_eff/2, h=snake_height_eff+15, $fn=body_cylinder_fn);
            // Each cylinder is placed at the center of the zig-zag path, with a radius that creates the desired wall thickness. 
            // The hull then creates a smooth connection between them, forming the zig-zag body segments.
            translate([t2 * body_length, y2, 0]) cylinder(r=wall_thickness_eff/2, h=snake_height_eff+15, $fn=body_cylinder_fn);
        }
    }
}

// Build a single cross-section of the snake envelope at x with width and height.
// The cross-section has straight lower sides and a rounded dome. Adjacent
// sections are hulled together in snake_envelope() to form the full smooth shell.
module envelope_slice(x, w, h) {
    // Clamp dimensions so even very small tail slices still produce valid solids.
    w_eff = max(0.1, w);
    h_eff = max(0.1, h);
    
    // back_flatness creates a wider flat top before the rounded shoulders begin.
    flat_w_val = w_eff * back_flatness;
    curve_w = (w_eff - flat_w_val) / 2;
    
    // Scale the vertical wall height down on shorter slices, especially the tail.
    v_wall = vertical_wall_height * (h_eff / snake_height_eff);
    safe_v_wall = max(0.01, min(v_wall, h_eff));
    dome_h = max(0.01, h_eff - safe_v_wall);
    
    // Draw the 2D Y/Z profile, rotate it into the Y/Z plane, then extrude a
    // paper-thin slice along X so hull() can connect adjacent slices.
    translate([x, 0, 0])
    rotate([90, 0, 90])
    linear_extrude(0.01, center=true)
    union() {
        // Lower rectangular wall: flat sides make the model printable and stable.
        translate([-w_eff/2, 0]) square([w_eff, safe_v_wall + 0.01]);
        translate([0, safe_v_wall])
        if (back_flatness >= 0.99) {
            // Fully flat back requested: use a rectangle instead of curved shoulders.
            translate([-w_eff/2, 0]) square([w_eff, dome_h]);
        } else {
            // Rounded dome: hull a center flat strip with left/right quarter circles.
            hull() {
                // The center strip ensures the top remains flat across the middle portion of the back, while the circles create the rounded shoulders on either side.
                translate([-w_eff/2, 0]) square([w_eff, 0.01]);
                // The circles are scaled to create the rounded shoulders. The flat top is created by leaving the center portion of the 
                //circles out and only using the outer sides.
                translate([flat_w_val/2, 0]) scale([curve_w, dome_h]) intersection() { circle(r=1, $fn=profile_curve_fn); square([1, 1]); }
                // Mirror the circle to the other side for the opposite shoulder.
                translate([-flat_w_val/2, 0]) scale([curve_w, dome_h]) intersection() { circle(r=1, $fn=profile_curve_fn); translate([-1, 0]) square([1, 1]); }
            }
        }
    }
}

// Generate the full outer body envelope by hulling adjacent slices.
// This is the most expensive module in the file. If preview becomes slow, lower
// envelope_steps while designing and raise it. The final render can be done at a higher setting for a smoother shell.
module snake_envelope() {
    // The envelope is built by sampling a series of X positions along the snake, calculating the width and height at each point, 
    // and then hulling between adjacent slices to create a continuous shell.
    // Start a little before the snout tip to ensure the front of the head is fully captured in the shell, preventing gaps at the nose.
    min_x = snout_tip_x - 0.2;
    // Add a small margin to the tail end to ensure the final slice fully captures the tail tip, preventing gaps in the shell.
    max_x = body_length + tail_length + 0.2;
    // Ensure a minimum number of steps for a smooth shell, but allow increasing it for better quality at the cost of render time.
    steps = max(12, floor(envelope_steps));
    // dx is the distance between each sampled slice along the X axis. More steps means smaller dx and a smoother shell, but longer render times.
    dx = (max_x - min_x) / steps;
    
    // Loop through each slice position, calculate the local width and height, and hull between adjacent slices to build the full envelope.
    for (i=[0:steps-1]) {
        // x1 and x2 are the X positions of the current slice and the next slice. The hull will connect these two slices to create a segment of the shell.
        x1 = min_x + i*dx;
        x2 = x1 + dx;
        
        // Add a tiny width margin so the rough base solids are fully capture
        w1 = get_envelope_width(x1) + 0.1;
        w2 = get_envelope_width(x2) + 0.1;
        h1 = get_envelope_height(x1);
        h2 = get_envelope_height(x2);
        
        // Hull between two adjacent slices creates a smooth transition along the length of the snake. 
        // Each slice defines the cross-sectional shape at that point, and the hull connects them into a continuous shell.
        hull() {
            // Each slice is a thin extruded profile that defines the shape of the envelope at that X position. 
            // The hull then creates a smooth connection between them, forming the full 3D shell of the snake.
            envelope_slice(x1, w1, h1);
            // The next slice is placed at x2 with its own width and height, allowing the hull to create the smooth transition between them.
            envelope_slice(x2, w2, h2);
        }
    }
}

// Optional decorative scale coat.
// Scales are added on top of the envelope, then intersected with the base body

module scale_coat() {
    // X spacing is based on overlap so scales partially cover the previous row.
    x_step = scale_size * scale_overlap;
    // Avoid the very tip of the snout and the fragile tail end.
    start_x = snout_tip_x + (snout_length * 0.4); 
    end_x = body_length + tail_length - 4;

    // Loop through each X position along the snake where scales will be placed. 
    // The scales are arranged in rows that follow the changing width of the snake, creating a natural pattern.
    for (x = [start_x : x_step : end_x]) {
        // Query the actual envelope at this X so scale rows follow changing width.
        w = get_envelope_width(x);
        h = get_envelope_height(x);
        
        // Only add scales where the body is wide enough to support them. This prevents overcrowding and printing issues on the narrow tail and snout.
        if (w > 2.5) {
            // Recreate enough of the dome math to place each scale on the surface.
            flat_w_val = w * back_flatness;
            // curve_w is the horizontal distance from the flat top to the start of the curve. This is used to calculate the dome height and scale placement.
            curve_w = (w - flat_w_val) / 2;
            // safe_curve_w is a clamped version of curve_w to prevent invalid math when the body becomes very narrow. 
            // It ensures the scale placement math remains valid even on small tail slices.
            safe_curve_w = max(0.001, curve_w);
            // dome_h is the vertical height of the dome portion of the cross-section. It's the total height minus the vertical wall height.
            dome_h = max(0.01, h - vertical_wall_height);
            
            // Scales shrink near the narrow head/tail and grow near the body center.
            current_size = scale_size * clamp(w / body_max_width, 0.45, 1.1);
            y_span = w * 0.92; 
            num_y = max(3, round(y_span / (current_size * 0.75)));
            
            // Stagger every other X row to make the pattern look more organic.
            row_idx = round((x - start_x) / x_step);
            stagger = (row_idx % 2 == 0) ? 0.5 : 0;
            y_step = y_span / num_y;
            
            for (i = [0 : num_y - 1]) {
                // Convert row index to a Y position across the visible back.
                y_offset = (i + stagger) * y_step;
                y_pos = -y_span/2 + y_offset;
                abs_y = abs(y_pos);
                
                // Project the scale onto either the flat top or rounded side dome.
                is_flat = abs_y <= (flat_w_val/2 + 0.01);
                rel_y = abs_y - flat_w_val/2;
                safe_y = min(rel_y, safe_curve_w - 0.001);
                rad_val = max(0, 1 - pow(safe_y / safe_curve_w, 2));
                rel_z = dome_h * sqrt(rad_val);
                
                // Estimate the local surface normal so side scales tilt with the body.
                z_pos = is_flat ? (vertical_wall_height + dome_h) : (vertical_wall_height + rel_z); 
                NY = safe_y / pow(safe_curve_w, 2);
                NZ = rel_z / pow(dome_h, 2);
                side_theta = atan2(NY, NZ);
                theta = is_flat ? 0 : ((y_pos < 0) ? -side_theta : side_theta);
                
                if (z_pos > vertical_wall_height + 0.5) {
                    // Pitch scales slightly backward along X so they read as overlapping plates.
                    h_next = get_envelope_height(x + 2);
                    pitch_base = atan2(h - h_next, 2);
                    
                    translate([x, y_pos, z_pos])
                        rotate([theta, pitch_base - 10 - (current_size * 1.5), 0])
                        scale([1.1, 0.9, 0.55])
                        sphere(r=current_size/2, $fn=scale_sphere_fn);
                }
            }
        }
    }
}

// Calculate eye position and size based on head geometry so they stay properly placed even with extreme Customizer settings.
eye_x = snout_base_x + (flare_x - snout_base_x) * 0.4;
// eye_w and eye_h are used to position the eye sockets and visible eye spheres so they stay properly placed on the head even 
// as the head shape changes with Customizer adjustments.
eye_w = get_envelope_width(eye_x);
// eye_h is used to position the eye sockets vertically on the head, and eye_w is used to position them horizontally so they 
// stay in the correct place even as the head shape changes.
eye_h = get_envelope_height(eye_x);
// eye_socket_r is the radius of the spherical cutout for the eye socket. 
// It's based on head_jaw_width to keep it proportional to the overall head size, and is used in both the eye_cutouts and 
// internal_eye_structure modules to ensure the visible eye fits properly inside the socket.
eye_socket_r = head_jaw_width * 0.09;


// Cut the eye openings out of the head shell.
module eye_cutouts() {
    // The elongated eye socket is subtracted from the head. The colored eye
    // added later is slightly smaller and sits inside this pocket.
    module base_eye_shape() { scale([1.4, 0.65, 1.1]) sphere(r=eye_socket_r, $fn=eye_sphere_fn); }
    // Right side eye socket.
    translate([eye_x, eye_w/2 - eye_socket_r*0.2, eye_h*0.65])
        rotate([0, 10, 20]) base_eye_shape();
    // Left side eye socket, mirrored in Y.
    translate([eye_x, -eye_w/2 + eye_socket_r*0.2, eye_h*0.65])
        rotate([0, 10, -20]) base_eye_shape();
}

// The two visible eye lenses. This is the ONLY colour region that lives on the
// same layers as another colour, so it is the only place that costs a tool
// change per layer (~14 layers at 0.2 mm -> about 28 swaps).
// In the original file this was part of internal_eye_structure(); it is split
// out so the eye lens can be exported as its own part in its own filament.
module eye_lenses() {
    // Right visible eye. The X expression is kept from the original model so
    // eye_horizontal_pos behaves like the existing Customizer control.
    translate([eye_x * eye_horizontal_pos/10, eye_w/2 - eye_socket_r*eye_depth_into_head, eye_h * eye_vertical_pos])
        rotate([0, 100, 100]) scale([1.2, 0.5, 0.9]) sphere(r=eye_socket_r*0.8, $fn=eye_sphere_fn);
    // Left visible eye.
    translate([eye_x * eye_horizontal_pos/10, -eye_w/2 + eye_socket_r * eye_depth_into_head, eye_h * eye_vertical_pos])
        rotate([0, 100, 100]) scale([1.2, 0.5, 0.9]) sphere(r=eye_socket_r*0.8, $fn=eye_sphere_fn);
}

// Internal locking bulge that supports the eye region from inside the head.
// It is buried in the head, so it belongs to the body colour: keeping it out of
// the eye part means the eye STL cannot overlap the head STL when you print the
// colours as separate parts.
module eye_lock_bulge() {
    translate([eye_x, 0, eye_h*0.65])
        rotate([90, 0, 0]) rotate([0, 0, 45])
        cylinder(d=eye_socket_r*1.6, h=eye_w*0.3, center=true, $fn=4);
}

module jaw_sever_cuts() {
    // mouth_front_x starts a little before the snout so the slit fully exits.
    mouth_front_x = snout_tip_x - 2;
    // mouth_back_x includes the taper fade so the subtraction ends cleanly.
    mouth_back_x = hx + lower_jaw_taper_fade_length;

    // Horizontal slit separating top from bottom lip.
    // The hull between two very thin cubes creates a long rectangular clearance
    // that follows the snout/head X direction. jaw_clearance is the print-in-
    // place air gap between upper and lower jaw.
    hull() {
        translate([mouth_front_x, 0, mouth_z_eval]) cube([0.1, head_jaw_width*2.5, jaw_clearance], center=true);
        translate([hx, 0, mouth_z_eval]) cube([0.1, head_jaw_width*2.5, jaw_clearance], center=true);
    }

    // Internal relief above the bottom skin. This removes the old visible underside gap
    // while leaving a thin living-hinge web tied into the lower jaw and head/body.
    if (living_hinge_relief_height > 0) {
        relief_width = max(0.1, get_envelope_width(hx) - living_hinge_side_skin_eff*2);
        translate([hx, 0, living_hinge_thickness_eff + living_hinge_relief_height/2])
            cube([living_hinge_length_eff + jaw_clearance*2, relief_width, living_hinge_relief_height], center=true);
             
    }

    // Smooth ramped thinning of the lower jaw into the living hinge.
    if (lower_jaw_taper_enabled && lower_jaw_taper_length > 0) {
        // Keep the taper inside the outer side walls unless side skin is set to 0.
        taper_width = max(0.1, get_envelope_width(hx) - max(0, lower_jaw_taper_side_skin)*2);
        taper_min_z = max(living_hinge_thickness_eff, abs(lower_jaw_taper_min_thickness));
        taper_height = max(0.01, mouth_z_eval - taper_min_z);

        // Hull three cross sections into a wedge-shaped clearance. This thins
        // the lower jaw near the hinge without cutting the outside silhouette.
        hull() {
            translate([hx - lower_jaw_taper_length, 0, mouth_z_eval])
                cube([0.1, taper_width, jaw_clearance], center=true);

            translate([hx + living_hinge_length_eff/2, 0, taper_min_z + taper_height/2])
                cube([0.1, taper_width, taper_height], center=true);

            translate([mouth_back_x, 0, mouth_z_eval])
                cube([0.1, taper_width, jaw_clearance], center=true);
        }
    }
}

// Add the print-in-place living hinge structure into the head and jaw.
// Colour is applied by the band logic further down, so no color() here.
module living_hinge_add() {
    intersection() {
        // Clip hinge pieces to the same outer envelope, so anchors cannot poke
        // through the rounded head shape.
        snake_envelope();
        union() {
            // Thin flexible web between jaw and head.
            translate([living_hinge_flex_cx, 0, living_hinge_thickness_eff/2])
                cube([living_hinge_length_eff + living_hinge_overlap_eff*2, living_hinge_width_eff, living_hinge_thickness_eff], center=true);

            // Anchor bonded to the lower jaw.
            translate([living_hinge_jaw_anchor_cx, 0, living_hinge_anchor_thickness_eff/2])
                cube([living_hinge_anchor_length_eff + living_hinge_overlap_eff, living_hinge_width_eff, living_hinge_anchor_thickness_eff], center=true);

            // Anchor bonded to the head/body side of the slit.
            translate([living_hinge_head_anchor_cx, 0, living_hinge_anchor_thickness_eff/2])
                cube([living_hinge_anchor_length_eff + living_hinge_overlap_eff, living_hinge_width_eff, living_hinge_anchor_thickness_eff], center=true);
        }
    }
}

// Helper for small custom tapered solids.
// p0..p3 are [x, z] points. The shape is extruded symmetrically along Y.
module y_extruded_quad(p0, p1, p2, p3, width) {
    // Build two copies of the 2D quad, one at each Y side.
    // Points are stored as [x, y, z] because polyhedron works in full 3D.
    polyhedron(
        points=[
            [p0[0], -width/2, p0[1]], [p1[0], -width/2, p1[1]], [p2[0], -width/2, p2[1]], [p3[0], -width/2, p3[1]],
            [p0[0],  width/2, p0[1]], [p1[0],  width/2, p1[1]], [p2[0],  width/2, p2[1]], [p3[0],  width/2, p3[1]]
        ],
        // Faces: back side, front side, then the four edges around the quad.
        faces=[
            [0, 1, 2, 3],
            [7, 6, 5, 4],
            [0, 4, 5, 1],
            [1, 5, 6, 2],
            [2, 6, 7, 3],
            [3, 7, 4, 0]
        ]
    );
}

// Add a lower lip extension to help the jaw gap follow the taper shape.
// Colour is applied by the band logic further down, so no color() here.
module upper_jaw_lip_add() {
    if (upper_jaw_lip_enabled && upper_jaw_lip_length > 0) {
        // Width follows the head envelope at the hinge so the lip does not
        // protrude through the outside walls.
        lip_width = max(0.1, get_envelope_width(hx) - max(0, upper_jaw_lip_side_skin)*2);
        taper_min_z = max(living_hinge_thickness_eff, abs(lower_jaw_taper_min_thickness));
        // X landmarks: front of lip, deepest/lowest point, and rear fade-out.
        lip_front_x = hx - upper_jaw_lip_length;
        // The lip peak is centered on the hinge for a natural bending motion, and the rear fades back towards the head to prevent a hard step.
        lip_peak_x = hx - living_hinge_length_eff/2;
        lip_back_x = hx + max(0.1, lower_jaw_taper_fade_length);
        // Z landmarks: lip top blends into upper jaw, lower values shape the mouth gap.
        lip_top_z = mouth_z_eval + jaw_clearance/2 + upper_jaw_lip_overlap;
        // The lip bottom is shaped by jaw_clearance and the taper minimum so it blends smoothly into the mouth gap without creating a hard edge or disappearing entirely.
        lip_front_bottom_z = mouth_z_eval + jaw_clearance/2;
        // The lip peak bottom is the lowest point of the lip, and is influenced by both the jaw clearance and the taper minimum to ensure it creates a 
        //smooth curve that follows the mouth gap without poking through the envelope.
        lip_peak_bottom_z = min(mouth_z_eval + jaw_clearance/2, taper_min_z + upper_jaw_lip_gap);
        lip_end_bottom_z = lip_top_z - 0.02;

        intersection() {
            // Clip the added lip to the same envelope as the main head.
            snake_envelope();
            union() {
                // Front sloped lip piece.
                y_extruded_quad(
                    [lip_front_x, lip_top_z],
                    [lip_peak_x, lip_top_z],
                    [lip_peak_x, lip_peak_bottom_z],
                    [lip_front_x, lip_front_bottom_z],
                    lip_width
                );

                // Rear fade piece, preventing a hard internal step.
                y_extruded_quad(
                    [lip_peak_x, lip_top_z],
                    [lip_back_x, lip_top_z],
                    [lip_back_x, lip_end_bottom_z],
                    [lip_peak_x, lip_peak_bottom_z],
                    lip_width
                );
            }
        }
    }
}

// Create nostril holes in the front snout area.
module nostril_cutouts() {
    // Position nostrils on the rounded snout by querying the local envelope.
    n_x = snout_tip_x + snout_length * 0.18;
    n_w = get_envelope_width(n_x);
    n_h = get_envelope_height(n_x);
    n_r = snout_width * 0.08;
    // Right nostril.
    translate([n_x, n_w/2 * 0.45, n_h*0.55]) sphere(r=n_r, $fn=16);
    // Left nostril.
    translate([n_x, -n_w/2 * 0.45, n_h*0.55]) sphere(r=n_r, $fn=16);
}

module tongue_geometry() {
    // Tongue sits exclusively in the lower space, avoiding ANY upper jaw intersections entirely.
    tongue_z = mouth_z_eval - 0.4; 
    // drop_dist sets how far the tongue descends before it runs along the bed.
    drop_dist = tongue_z - 0.4; 
  
    
    color(tongue_color)
    translate([snout_tip_x - length_from_snout_tip, 0, tongue_z]) {
        // TONGUE ROOT / ANCHOR (Deep dovetail lock inside the lower jaw, fully support free)
        hull() {
            // The square/diamond cylinders make a mechanical key inside the lower jaw.
            // The slight Y rotation improves retention without requiring supports.
            translate([8, 0, -1.0]) rotate([0, 30 , 0]) rotate([0, 0, 45]) cylinder(d=tongue_width, h=0.5, center=true, $fn=4);
            translate([-0.0, 0, -0.6]) rotate([0, 90, 0]) rotate([0, 0, 45]) cylinder(d=tongue_width, h=0.5, center=true, $fn=4);
        }
        // Drop leg (Slopes down at graceful 45-degree angle to hit the build plate directly)
        hull() {
            // Start at the root.
            translate([-0.0, 0, -0.6]) rotate([0, 90, 0]) rotate([0, 0, 45]) cylinder(d=tongue_width, h=0.5, center=true, $fn=4);
            // End near the build plate so the tongue can print without support.
            translate([-drop_dist - 0.5, 0, -drop_dist - 0.6]) rotate([0, 90, 0]) rotate([0, 0, 45]) cylinder(d=tongue_width, h=0.5, center=true, $fn=4);
        }
        // Fork safely gliding flat across the build plate
        translate([-drop_dist - 0.5, 0, -drop_dist - 0.6]) {
            // Each fork is a hull from the center pad to a tiny tip cylinder.
            // Upper fork branch.
            hull() { translate([0, 0, 0]) cylinder(r=1.0, h=tongue_width, center=true, $fn=16); translate([-5, 3.5, 0]) cylinder(r=0.4, h=0.8, center=true, $fn=16); }
            // Lower fork branch.
            hull() { translate([0, 0, 0]) cylinder(r=1.0, h=tongue_width, center=true, $fn=16); translate([-5, -3.5, 0]) cylinder(r=0.4, h=0.8, center=true, $fn=16); }
        }
    }
}

// --- BODY SOLID (one mesh, all body colours cut from it) ---
// Everything that is printed in body/belly/stripe filament is built here exactly
// once per evaluation: the trimmed shell plus the added lip, hinge web and the
// internal eye bulge. The colour bands are then just Z slices of this module.
module body_solid() {
    union() {
        difference() {
            // Step 1: Base unified external shell.
            // The rough blocks create material regions; the envelope trims them
            // into the final rounded snake. scale_coat() is optional and is
            // included inside this intersection so scales stay on the surface.
            intersection() {
                union() { base_head(); base_body(); base_tail(); }
                union() { snake_envelope(); if (enable_scales) scale_coat(); }
            }
            // Step 2: Slice out the jaw gap and detail pockets.
            // These are subtractive features that must be cut before adding
            // hinge/eyes/tongue.
            eye_cutouts();
            nostril_cutouts();
            jaw_sever_cuts();
        }
        
        // Step 3: Add the living hinge bridge and the internal eye support.
        // These are additive parts after the main shell cutouts.
        upper_jaw_lip_add();
        living_hinge_add(); 
        eye_lock_bulge();
    }
}

// A horizontal slice used to isolate one colour band. Deliberately huge in X/Y
// so it always fully contains the snake.
module z_band(z0, height) {
    if (height > 0) {
        translate([-500, -500, z0]) cube([1000, 1000, height]);
    }
}

// The part of the body that lies between two Z heights.
// Anything from -1 upwards is used at the bottom so that a model that has been
// pushed slightly below Z=0 is still fully captured before the bed is trimmed.
module body_band(z0, z1) {
    intersection() {
        body_solid();
        z_band(z0, z1 - z0);
    }
}

// --- COLOUR ASSIGNMENT ---
// Each scheme is a stack of horizontal bands. Because the bands are stacked in Z
// and never overlap in X/Y, the slicer needs one tool change per band boundary
// for the whole print - that is what keeps the print time down.
module colored_body() {
    if (color_scheme == 0) {
        // Single colour: nothing to swap.
        color(body_color) body_solid();
    } else if (color_scheme == 1) {
        // Two-tone: pale belly, everything above in body_color. One swap.
        if (belly_top_z > 0) color(belly_color) body_band(-1, belly_top_z);
        color(body_color) body_band(belly_top_z, snake_height_eff + 1);
    } else {
        // Three-tone: belly, flanks/back, dark dorsal band. Two swaps.
        if (belly_top_z > 0) color(belly_color) body_band(-1, belly_top_z);
        if (stripe_bottom_z > belly_top_z) color(body_color) body_band(belly_top_z, stripe_bottom_z);
        if (stripe_bottom_z < snake_height_eff) color(stripe_color) body_band(stripe_bottom_z, snake_height_eff + 1);
    }
}

// The eye lenses. When a single part is exported, the head is subtracted from
// the lens so that the eye STL never shares volume with the body STL (which is
// what you want when every colour is its own part in the slicer). The removed
// material is invisible: it is the bit of lens that was buried inside the head.
module colored_eyes() {
    if (part == "eyes") {
        difference() { eye_lenses(); body_solid(); }
    } else {
        eye_lenses();
    }
}

// --- ASSEMBLY ---
module colored_assembly() {
    colored_body();
    color(eye_color) colored_eyes();
    if (enable_tongue) {
        tongue_geometry();
    }
}

// Export one colour at a time. Each call returns only the geometry printed with
// that filament, so the files can be merged into a single multi-part object.
module export_part() {
    if (part == "body") {
        if (color_scheme == 0)      body_solid();
        else if (color_scheme == 1) body_band(belly_top_z, snake_height_eff + 1);
        else                        body_band(belly_top_z, stripe_bottom_z);
    } else if (part == "belly") {
        body_band(-1, belly_top_z);
    } else if (part == "stripe") {
        body_band(stripe_bottom_z, snake_height_eff + 1);
    } else if (part == "eyes") {
        difference() { eye_lenses(); body_solid(); }
    } else if (part == "tongue") {
        tongue_geometry();
    }
}

// Ensure the bottom of the model is cut flat for reliable first-layer adhesion.
// The cube starts at Z=0 and extends upward, removing any accidental geometry
// below the bed while preserving the full printable height.
intersection() {
    if (part == "all") colored_assembly();
    else export_part();
    translate([0, 0, snake_height_eff*1.5]) 
        cube([body_length*3, body_max_width*3, snake_height_eff*3], center=true);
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
    _w=max(body_max_width,head_jaw_width)/2;
    _pg_loc0=[body_length/2,0,snake_height_eff/2];
    _pg_loc1=[flare_x,0,get_envelope_height(flare_x)];
    _pg_loc2=[body_length+tail_length/2,0,snake_height_eff/4];
    _pg_loc3=[snout_tip_x,0,mouth_z_eval];
    _pg_loc4=[body_length*.33,0,0];
    _pg_loc5=[body_length*.4,0,snake_height_eff];
    _pg_loc6=enable_tongue?[snout_tip_x,0,mouth_z_eval]:undef;
    _pg_loc7=[living_hinge_flex_cx,0,mouth_z_eval];
    _pg_loc8=[eye_x*eye_horizontal_pos/10,eye_w/2,eye_h*eye_vertical_pos];
    _pg_cards=[
        if(Labels_material_export) [undef,"Material export",[
            _pg_line("part",part)],0],
        if(Labels_body_size) [_pg_loc0,"Body",[
            _pg_line("body_length",body_length),
            _pg_line("body_max_width",body_max_width),
            _pg_line("zig_zags",zig_zags),
            _pg_line("wall_thickness",wall_thickness),
            _pg_line("snake_height",snake_height)],1],
        if(Labels_body_size) [_pg_loc1,"Head",[
            _pg_line("neck_width",neck_width)],1],
        if(Labels_body_size) [_pg_loc2,"Tip",[
            _pg_line("tail_start_width",tail_start_width)],1],
        if(Labels_head_shape) [_pg_loc1,"Head",[
            _pg_line("head_length",head_length),
            _pg_line("snout_length",snout_length),
            _pg_line("snout_width",snout_width),
            _pg_line("snout_height",snout_height),
            _pg_line("head_flare_pos",head_flare_pos)],2],
        if(Labels_head_shape) [_pg_loc3,"Mouth",[
            _pg_line("head_jaw_width",head_jaw_width)],2],
        if(Labels_colour_bands) [_pg_loc4,"Belly",[
            _pg_line("belly_height",belly_height)],3],
        if(Labels_colour_bands) [_pg_loc5,"Back",[
            _pg_line("stripe_height",stripe_height)],3],
        if(Labels_tail) [_pg_loc2,"Tail",[
            _pg_line("tail_length",tail_length),
            _pg_line("tail_taper_curve",tail_taper_curve)],4],
        if(Labels_jaw_and_lower_taper) [_pg_loc3,"Jaw and lower taper",[
            _pg_line("jaw_clearance",jaw_clearance),
            _pg_line("jaw_slit_depth",jaw_slit_depth),
            _pg_line("lower_jaw_taper_enabled",lower_jaw_taper_enabled),
            _pg_line("lower_jaw_taper_length",lower_jaw_taper_length),
            _pg_line("lower_jaw_taper_min_thickness",lower_jaw_taper_min_thickness),
            _pg_line("lower_jaw_taper_side_skin",lower_jaw_taper_side_skin),
            _pg_line("lower_jaw_taper_fade_length",lower_jaw_taper_fade_length)],5],
        if(Labels_jaw_and_lower_taper) [undef,"Jaw and lower taper +",[
            _pg_line("mouth_z_eval",mouth_z_eval)],5],
        if(Labels_upper_jaw) [_pg_loc3,"Upper jaw",[
            _pg_line("upper_jaw_lip_enabled",upper_jaw_lip_enabled),
            _pg_line("upper_jaw_lip_length",upper_jaw_lip_length),
            _pg_line("upper_jaw_lip_gap",upper_jaw_lip_gap),
            _pg_line("upper_jaw_lip_overlap",upper_jaw_lip_overlap),
            _pg_line("upper_jaw_lip_side_skin",upper_jaw_lip_side_skin)],6],
        if(Labels_tongue) [_pg_loc6,"Tongue",[
            _pg_line("enable_tongue",enable_tongue),
            _pg_line("tongue_width",tongue_width),
            _pg_line("length_from_snout_tip",length_from_snout_tip)],7],
        if(Labels_flexible_hinge) [_pg_loc7,"Flexible hinge",[
            _pg_line("living_hinge_length",living_hinge_length),
            _pg_line("living_hinge_thickness",living_hinge_thickness),
            _pg_line("living_hinge_width",living_hinge_width),
            _pg_line("living_hinge_anchor_length",living_hinge_anchor_length),
            _pg_line("living_hinge_anchor_thickness",living_hinge_anchor_thickness),
            _pg_line("living_hinge_overlap",living_hinge_overlap),
            _pg_line("living_hinge_side_skin",living_hinge_side_skin)],8],
        if(Labels_eyes) [_pg_loc8,"Eyes",[
            _pg_line("eye_depth_into_head",eye_depth_into_head),
            _pg_line("eye_vertical_pos",eye_vertical_pos),
            _pg_line("eye_horizontal_pos",eye_horizontal_pos)],9],
        if(Labels_back_profile) [_pg_loc5,"Back",[
            _pg_line("back_flatness",back_flatness)],10],
        if(Labels_back_profile) [_pg_loc0,"Body",[
            _pg_line("vertical_wall_height",vertical_wall_height)],10],
        if(Labels_scales) [_pg_loc5,"Scales",[
            _pg_line("enable_scales",enable_scales),
            _pg_line("scale_size",scale_size),
            _pg_line("scale_overlap",scale_overlap)],11],
        if(Labels_color) [_pg_loc0,"Body",[
            _pg_line("color_scheme",color_scheme),
            _pg_line("color_preset",color_preset),
            _pg_line("body_color_custom",body_color_custom)],12],
        if(Labels_color) [_pg_loc4,"Belly",[
            _pg_line("belly_color_custom",belly_color_custom)],12],
        if(Labels_color) [_pg_loc5,"Back",[
            _pg_line("stripe_color_custom",stripe_color_custom)],12],
        if(Labels_color) [_pg_loc8,"Eye",[
            _pg_line("eye_color_custom",eye_color_custom)],12],
        if(Labels_color) [_pg_loc6,"Tongue",[
            _pg_line("tongue_color",tongue_color)],12]
    ];
    _pg_layout(_pg_cards,[snout_tip_x,-_w,0],[body_length+tail_length,_w,snake_height_eff]);
}
if($preview && (Labels_material_export ||
    Labels_body_size ||
    Labels_head_shape ||
    Labels_colour_bands ||
    Labels_tail ||
    Labels_jaw_and_lower_taper ||
    Labels_upper_jaw ||
    Labels_tongue ||
    Labels_flexible_hinge ||
    Labels_eyes ||
    Labels_back_profile ||
    Labels_scales ||
    Labels_color)) _pg_annotations();
