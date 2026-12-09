include <BOSL/threading.scad>

petal_h = 1.5; //mount petal height
ptf_h = 3.6; //petal to flange height

ffd = 46.5;

original_lens = 3; //2 for industar-50-2, 3 for older industar-50

$fn = 180;
//$fn = 20;

function cir_to_angle(c) = 360/((PI*46.4)/c);

module optical_module() {
    difference() {
        union() {
            translate([0, 0, 42])
            metric_trapezoidal_threaded_rod(d = 37, l = 18, pitch = 2, starts = 3, align = V_TOP); //helicoid thread
            translate([0, 0, ffd + 10])
            cylinder(h = 4, r = 27); //optical module head
            translate([0, 0, ffd+3])
            difference() { //focusing ring
                cylinder(h = 11, r = 30);
                cylinder(h = 4, r1 = 30, r2 = 26);
                for(a = [0:5:360]) {
                    rotate([0, 0, a])
                    translate([30, 0, 3])
                    cylinder(h = 100, r = 1, $fn = 20);
                    rotate([0, 0, a+2.5])
                    translate([30, 0, 11])
                    sphere(1, $fn = 20);
                    rotate([0, 0, a])
                    translate([30, 0, 3])
                    sphere(1, $fn = 20);
                }
            }
        }
        translate([0, 0, 40])
        cylinder(h = 5, d = 31); //place for optical module mount nut
        translate([0, 0, 45])
        cylinder(h = 5, d = 29); //place for bushing
        translate([0, 0, 50])
        cylinder(h = 5, d1 = 25, d2 = 37); //core of optical module
        translate([0, 0, 55])
        cylinder(h = 7, d = 37); //head of optical module
        for(i = [1:original_lens]) {
            rotate([0, 0, i*(360/original_lens)]) {
                for(a = [[0, 3.5], [11, 4], [31, 5.6], [47, 8], [59, 11], [69, 16]]) { //f-stop scale
                    rotate([0, 0, -a[0]])
                    translate([0, 24, ffd + 13.5]) {
                        linear_extrude(55) {
                            rotate([0, 0, 90])
                            text(str(a[1]), size = 3, halign = "center", valign = "center");
                            translate([0, -4, 0])
                            circle(0.5, $fn = 20);
                        }
                    }
                }
            }
        }
    }
}

module aperture_scale() {
    for(i = [1:original_lens]) {
        rotate([0, 0, i*(360/original_lens)]) {
            for(a = [[0, 3.5], [11, 4], [31, 5.6], [47, 8], [59, 11], [69, 16]]) { //f-stop scale
                rotate([0, 0, -a[0]])
                translate([0, 24, ffd + 13.5]) {
                    linear_extrude(0.5) {
                        rotate([0, 0, 90])
                        text(str(a[1]), size = 3, halign = "center", valign = "center");
                        translate([0, -4, 0])
                        circle(0.5, $fn = 20);
                    }
                }
            }
        }
    }
}

module optical_module_bushing() {
    translate([0, 0, 45])
    difference() {
        cylinder(h = 5, d = 29);
        cylinder(h = 5, d = 22.1);
    }
}

module mount() {
    difference() {
        union() {
            translate([0, 0, ffd - (petal_h + ptf_h)])
                union() {
                    cylinder(h = petal_h + ptf_h, r = 22); //mount core
                    rotate([0, 0, -92.2])
                    rotate_extrude(angle = cir_to_angle(24))
                    polygon([[0, 0], [23.2, 0], [23.2, petal_h], [0, (23.2*0.28)+petal_h]]); //bottom petal
                    rotate([0, 0, 23.4])
                    rotate_extrude(angle = cir_to_angle(28.59))
                    polygon([[0, 0], [23.2, 0], [23.2, petal_h], [0, (23.2*0.28)+petal_h]]); //top petal
                    rotate([0, 0, 153.9])
                    rotate_extrude(angle = cir_to_angle(21.63))
                    polygon([[0, 0], [23.2, 0], [23.2, petal_h], [0, (23.2*0.28)+petal_h]]); //right petal
                    rotate([0, 0, -90])
                    rotate_extrude(angle = -cir_to_angle(petal_h))
                    square([23.2, petal_h + ptf_h]); //stopper
                }
            translate([0, 0, ffd])
            cylinder(h = 3, r = 30); //mount flange
            translate([0, 0, ffd+3])
            cylinder(h = 4, r1 = 30, r2 = 25); //helicoid body
        }
        translate([0, 0, 40])
        metric_trapezoidal_threaded_rod(d = 37.5, l = 18, pitch = 2, starts = 3, align = V_TOP); //helicoid thread
        translate([24.5, 0, 0]) //mount lock
        rotate([0, 0, -90])
        intersection() {
            minkowski() {
                cube([2, 3, ffd+1]);
                sphere(1, $fn = 20);
            }
            minkowski() {
                mirror([1, 0, 0])
                cube([2, 3, ffd+1]);
                sphere(1, $fn = 20);
            }
        }
        cylinder(h = ffd - 4.1 + 7, r = 21); //room for helicoid stopping nut
        translate([0, 30, ffd + 1.5])
        sphere(1, $fn = 20); //right mount positioning key mark
        cylinder(h = 100, r = 14);
    }
}

module position_marker() {
    intersection() {
        translate([0, 0, ffd])
        cylinder(h = 3, r = 30);
        translate([0, 30, ffd + 1.5])
        sphere(1, $fn = 20);
    }
}

module helicoid_stop_nut() {
    translate([0, 0, 42])
    difference() {
        cylinder(h = ffd - 4.1 - 40, r = 20.25); //nut body
        translate([0, 0, -0.01])
        metric_trapezoidal_threaded_rod(d = 37.5, l = 18, pitch = 2, starts = 3, align = V_TOP) //nut thread
        translate([-19, 0, 0]) //nut spanner pin holes
        cylinder(h = 10, r = 0.7);
        translate([19, 0, 0])
        cylinder(h = 10, r = 0.7);
    }
}

/*module metric_multistart_thread(d = 37, l = 18, pitch = 2, starts = 3, align = V_TOP) {
//    union()
    for(i = [1: starts+1]) {
        echo(i);
        rotate([0, 0, (360/starts)*i])
        threaded_rod(d = d, l = l, pitch = pitch*starts, align = align);
    }
}*/

/*color("red")
difference() {
    optical_module();
    cube(500);
}
//color("green")
difference() {
    mount();
    //cube(500);
}
color("blue")
difference() {
    optical_module_bushing();
    cube(500);
}
color("purple")
difference() {
    helicoid_stop_nut();
    cube(500);
}*/
