$fn = 180;

for(i = [1:20]) {
    translate([30*i, 0, 0])
    difference() {
        cylinder(d = 24.5, h = (0.08 * i) + 0.2);
        cylinder(d = 22.5, h = (0.08 * i) + 0.2);
    }
}