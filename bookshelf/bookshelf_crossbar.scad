include <BOSL2/std.scad>

/* [Plate Dimensions] */
// Side length of the square plate
plate_side = 50; 
// Thickness of the plate
plate_height = 15; 
// Size of the safety chamfer/rounding on edges
edge_finish = 2; 

/* [Screw Hole Settings] */
// Diameter of the screw shaft (e.g., 4 for M4)
screw_dia = 3; 
// Diameter of the top of the countersink head
screw_head_dia = 8; 
// Depth of the conical countersink
countersink_depth = 5; 
// Distance from the edge to hole center
screw_offset = 8; 

/* [Central Features] */
// Diameter of the main central hole
center_hole_dia = 23;
// Show the 45-degree access slot?
show_slot = true; 
// Width of the slot
slot_width = 19; 


// reciever
// center_hole_dia = 23;
show_slot = true; 

$fn = 64;

// --- CUSTOM SCREW MODULE (Replacement for screws.scad) ---
module manual_countersink(d_shaft, d_head, h_sink, h_total) {
    union() {
        // The main shaft (made slightly longer to ensure a clean cut)
        cyl(d=d_shaft, h=h_total + 2, anchor=CENTER);
        
        // The conical head (the countersink)
        // Positioned at the very top of the plate
        up(h_total/2 + 0.01)
        cyl(d1=d_shaft, d2=d_head, h=h_sink, anchor=TOP);
    }
}

// --- MAIN ASSEMBLY ---
module baby_proof_mount() {
    diff()
    // 'rounding' creates a safe, smooth edge. 
    // Swap 'rounding' for 'chamfer' if you prefer a flat bevel.
    cuboid([plate_side, plate_side, plate_height], rounding=edge_finish, except=[BOTTOM], anchor=CENTER) {
        
        // 1. Four Countersunk Holes
        grid_copies(spacing=[plate_side - 2*screw_offset, plate_side - 2*screw_offset], n=[2, 2])
            tag("remove") 
            manual_countersink(screw_dia, screw_head_dia, countersink_depth, plate_height);

        // 2. Central Hole
        tag("remove") 
        cyl(d=center_hole_dia, h=plate_height + 2);

        // 3. 45-Degree Slot
        if (show_slot) {
            tag("remove")
            zrot(45) 
            back(plate_side/2) 
            cube([slot_width, plate_side, plate_height + 2], anchor=CENTER);
        }
    }
}

baby_proof_mount();