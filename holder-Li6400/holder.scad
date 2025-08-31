include <BOSL2/std.scad>
include <BOSL2/screws.scad>
width = 10;
width_tripod_mount = 10;
extra_holder_x = 20+width_tripod_mount;
length_tri_mount = 60;
difference(){
    translate([29.25/2+extra_holder_x/2,62.57/2,0]){
        cuboid([40+extra_holder_x,70,width]);
    }
    rotate([90,0,-90]){
        teardrop(r = 3.5/2, h = width+1,$fn = 100);
    }
    translate([29.25,0,0]){
        rotate([90,0,-90]){
            teardrop(r = 3.5/2, h = width+1,$fn = 100);
        }
    }
    translate([29.25/2,62.57,0]){
        rotate([90,0,-90]){
            teardrop(r = 3.5/2, h = width+1,$fn = 100);
        }
    }
}

size = "1/4-20,1";
translate([40 -(40-29.25)/2+extra_holder_x-width_tripod_mount/2,62.57/2,-length_tri_mount/2+width/2]){
    diff(){
        cuboid([width_tripod_mount,70,length_tri_mount],rounding = 8,$fn=100, edges = [FRONT+BOTTOM, BACK+BOTTOM])     
        attach(RIGHT){
            translate([0,-5,0]){
                screw_hole(size,thread=true,anchor=TOP,$slop=0.1);
            }
        }
    }
}
       
