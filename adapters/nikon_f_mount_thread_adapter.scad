//original drawing
//https://commons.wikimedia.org/wiki/File:Nikon_F-mount_mechDwg.png
//Emdx, CC BY 3.0, via Wikimedia Commons

include <BOSL/threading.scad>

$fn = 180;

petal_h = 2; //mount petal height
ptf_h = 3.1; //petal to flange height

ffd_diff = 0; //nikon f ffd - threaded lens ffd difference; 1.3 for m39*1, 1 for m42*1; only for lens with flange
thread_d = 42; //lens mount thread diameter
thread_p = 1; //lens mount thread pitch

c = -180; //compensation angle

function cir_to_angle(c) = 360/((PI*46.4)/c);

difference() {
    union() {
        cylinder(h = petal_h + ptf_h - ffd_diff, r = 22); //mount core
        rotate([0, 0, -92.2])
        rotate_extrude(angle = cir_to_angle(24))
        square([23.2, petal_h]); //bottom petal
        rotate([0, 0, 23.4])
        rotate_extrude(angle = cir_to_angle(28.59))
        square([23.2, petal_h]); //top petal
        rotate([0, 0, 153.9])
        rotate_extrude(angle = cir_to_angle(21.63))
        square([23.2, petal_h]); //right petal
        rotate([0, 0, -90])
        rotate_extrude(angle = -cir_to_angle(petal_h))
        square([23.2, petal_h + ptf_h - ffd_diff]); //stopper
    }
    translate([0, 22, petal_h + ((ptf_h-ffd_diff)/2)])
    sphere(d = (ptf_h-ffd_diff)/2);
    rotate([0, 0, c])
    threaded_rod(d = thread_d, pitch = thread_p);
}
