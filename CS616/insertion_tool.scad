include <BOSL2/std.scad>
spacing_rods = 32;

difference(){
    cuboid([50,15,20]);
    translate([spacing_rods/2,0,0]){
        cyl(d = 4,h=100,$fn=100);
    };
    translate([-spacing_rods/2,0,0]){
        cyl(d = 4,h = 100,$fn=100);
    };
};