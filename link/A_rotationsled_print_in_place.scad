/* ==========================================================================

   Parametric Print-in-Place Rotational Hinge (A)
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   DESCRIPTION
   -----------
   A parametric articulated link system with a vertical-axis pin-and-ring
   hinge. The individual links are printed in place.

   COORDINATES AND UNITS
   ---------------------
   All dimensions are millimetres.

   This file is intentionally heavily commented so future parameter and geometry
   changes are easier to understand and make safely.
   ========================================================================== */

/* [Chain and body] */
// Number of links. Start with three to test the fit before printing a chain.
segments = 3; // [2:1:100]
// Cross section of each link. The hinge remains the same.
body_shape = "rounded"; // [rounded:Rounded rectangle, tapered:Tapered, hex:Hexagon]
// Length of an individual link body along X, excluding the hinge.
body_length = 12; // 0.1
// Maximum link-body width in Y.
body_width = 13.5; // 0.01
// Z extrusion height of each link body (mm).
body_height = 6.2; // 0.1
// Centre distance in mm from one link to the next along X.
segment_pitch = 20; // 0.01

/* [Print-in-place clearances] */
// Radial gap in mm. Keep the pin and gap inside the retainer radius.
clearance_xy = 0.35; // [0.21:0.01:0.6]
// Vertical gap in mm. Leave more than 0.7 mm above the ring and gap for the bridge.
clearance_z = 0.40; // [0.1:0.01:0.7]

/* [Hinge and bearing dimensions] */
// Radius of the rotating centre pin.
pin_radius = 1.70; // 0.01
// Radius of the retaining flange that prevents the pin pulling out.
retainer_radius = 2.60; // 0.01
// Outside radius of the stationary female bearing.
ring_outer_radius = 4.25; // 0.01
// Height of the female bearing ring from the build plate.
ring_height = 4.75; // 0.1
// Height of the lower flange at the build plate.
retainer_base_height = 0.85; // 0.1
// Z height where the female bearing's internal taper begins.
bevel_start_z = 1.00; // 0.01
// Z height where the taper finishes at the narrow pin bore.
bevel_end_z = 1.90; // 0.01
// Width of the neck joining the male hinge assembly to the link body.
neck_width = 2.7; // 0.01

/* [Pivot placement] */
// Pivot distance in mm to the right of the link centre.
male_offset = 10.8; // 0.01
// Corner rounding radius used by the rounded body option.
corner_radius = 1.6; // 0.01

/* [Color] */
link_color = "#4682B4";
alternate_link_color = "#F4A640";

/* [Resolution] */
// Segments per circle. Lower for faster previews or raise for smoother curves.
$fn = 72; // [12:1:256]

/* [Hidden] */
// Calculated thickness above the bearing; derived from other dimensions.
bridge_thickness = body_height - ring_height - clearance_z;

// Derived offset from the next body's centre to the matching female bearing.
female_offset = segment_pitch - male_offset;

// Parameter safety checks. Clearances protect the captive moving parts.
assert(segments >= 2, "At least two links are required.");
assert(clearance_xy > 0.20, "The clearance should be tested, preferably >=0.3 mm.");
assert(bridge_thickness > 0.70, "The top retaining bridge is too thin.");
assert(pin_radius+clearance_xy < retainer_radius,
       "The retaining flanges would not catch the bearing.");
assert(retainer_radius+clearance_xy < ring_outer_radius-0.9,
       "The bearing wall below the inner shoulder is too thin.");

// Builds the selected two-dimensional body outline before Z extrusion.
module segment_outline(index=0) {
    if (body_shape == "rounded") {
        offset(r=corner_radius)
            square([body_length-2*corner_radius,
                    body_width-2*corner_radius], center=true);
    } else if (body_shape == "tapered") {
        polygon(points=[
            [-body_length/2, -body_width*0.36],
            [-body_length/2,  body_width*0.36],
            [ body_length/2,  body_width*0.50],
            [ body_length/2, -body_width*0.50]
        ]);
    } else {
        // Match the hex length to body_length while preserving body_width.
        scale([body_length/body_width, 1])
            circle(d=body_width, $fn=6);
    }
}

// Female half: closed bearing ring with a stepped/tapered internal lip.
// Its bottom opening clears the male lower retainer on the first layer.
// The internal taper steps inward above that lower retainer.
// Generates the captive female ring, including lower entry and tapered throat.
module female_bearing() {
    bore_middle = pin_radius + clearance_xy;
    bore_bottom = retainer_radius + clearance_xy;
    difference() {
        cylinder(h=ring_height, r=ring_outer_radius);
        union() {
            translate([0,0,-0.05])
                cylinder(h=bevel_start_z+0.05, r=bore_bottom);
            translate([0,0,bevel_start_z])
                cylinder(h=bevel_end_z-bevel_start_z,
                         r1=bore_bottom, r2=bore_middle);
            translate([0,0,bevel_end_z])
                cylinder(h=ring_height-bevel_end_z+0.05,
                         r=bore_middle);
        }
    }
}

// Male half: pin + lower retainer on the bed + upper retainer/bridge.
// The upper bridge joins the pin to its owning body ABOVE the bearing.
// Generates the male pivot, retainers, and overhead link-to-pin bridge.
module male_pin_and_bridge() {
    bridge_z = ring_height + clearance_z;
    union() {
        cylinder(h=bridge_z + 0.05, r=pin_radius);
        cylinder(h=retainer_base_height, r=retainer_radius);
        translate([0,0,bridge_z])
            cylinder(h=body_height-bridge_z, r=retainer_radius);
        translate([0,0,bridge_z])
            linear_extrude(height=body_height-bridge_z)
                hull() {
                    circle(d=neck_width);
                    translate([-male_offset + body_length/2 - 0.1, 0])
                        circle(d=neck_width);
                }
    }
}

// Every part is a separate solid while still mechanically interlocked.
// Never union neighboring segments into a rigid chain.
// Positions one link and adds joints only where neighbours exist.
module link(index) {
    translate([index*segment_pitch, 0, 0]) {
        linear_extrude(height=body_height)
            segment_outline(index);
        if (index > 0)
            translate([-female_offset,0,0]) female_bearing();
        if (index < segments-1)
            translate([male_offset,0,0]) male_pin_and_bridge();
    }
}

// Top-level dispatcher: print each link as an independent moving part.
for (i=[0:segments-1]) color(i%2==0 ? link_color : alternate_link_color) link(i);
