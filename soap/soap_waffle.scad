include <BOSL/constants.scad>
use <BOSL/transforms.scad>
use <BOSL/masks.scad>

echo(version=version());

// increase for better curves 50 good for development
$fn=200;
       
function added_angle_length(height, angle) 
    = sin(angle) * (height / sin(90.0 - angle));

// length measured at the largest point if angle is non-zero
module tine(length, width, height, angle=0, fillet=4.0) {
    angle_scale = (2.0 * added_angle_length(height, angle)) / length;
    difference() {
        // the tine itself
        linear_extrude(height=height, center=true, scale=[1.0 + angle_scale, 1.0])
            square([length, width], center=true);
        // the fillets on the bottom
        left(length/2) down(height/2)
            rotate([-90,0,0])
                fillet_angled_edge_mask(tine_width + .001, r=fillet, ang=90.0 + angle, center=true);
        mirror([1, 0, 0])
           left(length/2) down(height/2)
            rotate([-90,0,0])
                fillet_angled_edge_mask(tine_width + .001, r=fillet, ang=90.0 + angle, center=true); 
    }
}

module tine_with_cutout(length, width, height, 
    cutout_depth, cutout_height, angle=0, fillet=4.0) {
   union() {
      tine(length-(cutout_depth*2.0), width, height, angle=angle, fillet=fillet);
      up((height/2) - ((height-cutout_height)/2)) 
        cube(size=[length, width, height-cutout_height], center=true);
   }
}

// all measurements in mm
waffle_sep_horiz = 37.4;
waffle_sep_vert = 33.35;

waffle_length = 130.0;
waffle_width = 75.27;

tine_width = 6.3;
tine_height = 14.5;

horiz_cutout_depth = 6.8;
horiz_cutout_height = 8.21;

// in degrees
tine_angle = 7.0;

module basic_waffle() {
    // vertical tines of the waffle 
    rotate([0, 0, 90])
        tine(waffle_width, tine_width, tine_height, tine_angle);
    right(waffle_sep_horiz - tine_width)
        rotate([0, 0, 90])
            tine(waffle_width, tine_width, tine_height, tine_angle);
    left(waffle_sep_horiz - tine_width)
        rotate([0, 0, 90])
            tine(waffle_width, tine_width, tine_height, tine_angle);
    
    // horizontal tines of the waffle
    forward((waffle_sep_vert - tine_width) / 2)
        tine_with_cutout(waffle_length, tine_width, tine_height, 
            horiz_cutout_depth, horiz_cutout_height, tine_angle);
    back((waffle_sep_vert - tine_width) / 2)
        tine_with_cutout(waffle_length, tine_width, tine_height, 
            horiz_cutout_depth, horiz_cutout_height, tine_angle);
}

bowl_length = 103.0;
bowl_width = 60.0;
bowl_height = 10.0;

module soap_bowl() {
    fillet(fillet=4, size=[bowl_length, bowl_width, bowl_height]) {
        cube(size=[bowl_length,bowl_width,bowl_height], center=true);
    }
}

color("orange")
    difference() {
        basic_waffle();
        up(tine_height/2)
            soap_bowl();
    }
   
