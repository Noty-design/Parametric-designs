/* ==========================================================================
   Modular center Pull Roll Dispenser
   Designed by Notydesign
   License: CC BY-NC-SA 4.0 (https://creativecommons.org/licenses/by-nc-sa/4.0/)
   Source: https://github.com/Noty-design/Parametric-designs

   All measurements in mm.
   ========================================================================== */

// --- Roll and Wall Dimensions ---
// Outer diameter of the largest paper roll
roll_maximum_diameter = 115; 

// Maximum height of the paper roll
roll_maximum_height = 160; 

// Thickness of the dispenser walls
wall_thickness = 2.5; 

// --- Tearing Hole Parameters ---
// Average diameter of the central dispensing hole
hole_diameter = 25; 

// Depth of the jagged teeth (difference between inner and outer radius of the hole)
dispenser_tooth_depth = 7;

// Number of teeth for tearing the paper
dispenser_tooth_count = 16;

// --- Decorative Support-Free Patterns (Base) ---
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

// --- Decorative Support-Free Patterns (Lid) ---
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

// --- 3D Printer Frame Mounting ---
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

// --- Lid Fit ---
// Tolerance gap between the lid and base for a smooth sliding fit
fit_clearance = 0.5;

// --- Visual Output ---
// Color of the base container
dispenser_base_color = "SteelBlue";

// Color of the removable lid
dispenser_lid_color = "LightGray";
$fn = 120;


// --- Computed Dimensions ---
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