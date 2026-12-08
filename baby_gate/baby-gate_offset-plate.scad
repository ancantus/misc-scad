include <BOSL2/std.scad>

/* [Plate Dimensions] */
// The total width of the plate (X axis)
plate_width = 40; 
// The total height of the plate (Y axis)
plate_height = 30; 
// The thickness of the plate (Z axis)
plate_depth = 12.5; 

/* [Hole Dimensions] */
// Diameter of the screw holes
hole_diameter = 5; 
// Distance between the centers of the two holes
hole_separation = 17.5; 

/* [Rendering Quality] */
// Smoothness of the circles
$fn = 64; 

// The Model
diff() // This BOSL2 function automatically subtracts children tagged with "remove"
cuboid([plate_width, plate_height, plate_depth], rounding=2, edges="Z") {
    
    // Top Hole
    tag("remove") 
        move([0, hole_separation/2, 0]) 
        cyl(d=hole_diameter, h=plate_depth + 1);
    
    // Bottom Hole
    tag("remove") 
        move([0, -hole_separation/2, 0]) 
        cyl(d=hole_diameter, h=plate_depth + 1);
}