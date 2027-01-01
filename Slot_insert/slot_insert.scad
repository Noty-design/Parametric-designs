// =====================================================================
// Slot liner / flanged slot grommet
// A hollow, oblong (stadium-shaped) shell that fits into a routed slot
// in a table. It has a through-hole and a thin flange on top that rests
// on the table surface for a smooth, finished edge.
// =====================================================================

/* [Table slot] */
// Total length of the routed slot (end to end)
slot_length = 263;        // [20:1:400]
// Width of the routed slot
slot_width = 20;          // [5:0.5:80]
// Depth of the routed slot (how far the liner goes down into the table)
slot_depth = 10;          // [2:0.5:50]

/* [Liner] */
// Gap between the liner and the slot wall, per side (for an easy fit)
fit_clearance = 0.2;      // [0:0.05:1]
// Wall thickness of the hollow shell
wall_thickness = 2;       // [0.8:0.2:8]
// Add a thin flange that rests on top of the table surface
flange_enabled = true;
// How far the flange sticks out past the slot edge
flange_overhang = 4;      // [1:0.5:15]
// Thickness of the flange
flange_thickness = 2;     // [1:0.5:6]
// Rounding of the top outer edge of the flange
corner_fillet = 1;        // [0:0.5:3]
// Number of liners to generate (placed side by side)
insert_count = 2;         // [1:1:4]
// Gap between the liners when more than one is generated
part_spacing = 10;        // [2:1:40]

/* [Color] */
// Color of the liner in the preview
insert_color = "DimGray";

// Smoothness of the curved ends
$fn = 64;

// ---------------------------------------------------------------------
// 2D stadium shape (rectangle with fully rounded ends), centered at origin.
// length = total end-to-end length, width = total width.
// ---------------------------------------------------------------------
module stadium(length, width) {
    r = width / 2;  // radius of the rounded ends
    // Hull of two circles placed at each end gives the oblong outline
    hull() {
        translate([-(length - width) / 2, 0]) circle(r = r);
        translate([ (length - width) / 2, 0]) circle(r = r);
    }
}

// ---------------------------------------------------------------------
// One liner: plug wall that goes into the slot + optional top flange,
// with an oblong hole cut straight through everything.
// The bottom of the liner sits at z = 0, the table surface is at z = slot_depth.
// ---------------------------------------------------------------------
module insert() {
    // Outer size of the part that goes into the slot (with clearance)
    plug_len = slot_length - 2 * fit_clearance;
    plug_wid = slot_width - 2 * fit_clearance;

    // Size of the through-hole (outer size minus the wall on both sides)
    hole_len = plug_len - 2 * wall_thickness;
    hole_wid = plug_wid - 2 * wall_thickness;

    // Total height including the flange (used to make the cut long enough)
    total_height = slot_depth + (flange_enabled ? flange_thickness : 0);

    difference() {
        union() {
            // Shell wall that sits inside the routed slot
            linear_extrude(height = slot_depth)
                stadium(plug_len, plug_wid);

            // Flange on top of the table surface
            if (flange_enabled)
                translate([0, 0, slot_depth])
                hull() {
                    // Straight lower part of the flange
                    linear_extrude(height = flange_thickness - corner_fillet)
                        stadium(slot_length + 2 * flange_overhang,
                                slot_width + 2 * flange_overhang);
                    // Slightly smaller top layer gives a chamfered/rounded top edge
                    if (corner_fillet > 0)
                        translate([0, 0, flange_thickness - corner_fillet])
                        linear_extrude(height = corner_fillet)
                            stadium(slot_length + 2 * flange_overhang - 2 * corner_fillet,
                                    slot_width + 2 * flange_overhang - 2 * corner_fillet);
                }
        }

        // Through-hole: extends past both ends so the cut is clean
        translate([0, 0, -1])
            linear_extrude(height = total_height + 2)
                stadium(hole_len, hole_wid);
    }
}

// ---------------------------------------------------------------------
// Build the requested number of liners, spaced along the Y axis
// ---------------------------------------------------------------------
color(insert_color)
for (i = [0 : insert_count - 1])
    translate([0, i * (slot_width + 2 * flange_overhang + part_spacing), 0])
        insert();
