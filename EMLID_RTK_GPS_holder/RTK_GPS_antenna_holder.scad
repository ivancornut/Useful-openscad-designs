include <BOSL2/std.scad>
include <BOSL2/threading.scad>

height_thread = 19.64;
height_cylinder = 22;
height_holder = 3;
length_holder = 33.6+20;
union(){
    translate([(length_holder-25)/2,0,-height_holder/2]){
        difference(){
            cuboid([length_holder,33.6,height_holder],rounding=7,edges = "Z",$fn=100);
            translate([(length_holder-33.6)/2,10,0]){
                cyl(d = 3,h = height_holder+1,$fn=100);
            }
            translate([(length_holder-33.6)/2,-10,0]){
                cyl(d = 3,h = height_holder+1,$fn=100);
            }
            translate([(length_holder-33.6)/2,0,0]){
                cyl(d = 7.5,h = height_holder+1,$fn=100);
            }
        }
    }
    translate([0,0,-height_cylinder/2-3-height_holder/2]){
        difference(){
            translate([0,0,3]){
                cyl(d = 25, h = height_cylinder,$fn=100);
                }
            trapezoidal_threaded_rod(d = 20, pitch = 3.82, l= height_thread ,
                                     flank_angle = 10,thread_depth=1, 
                                     d1 = 20.5,d2 = 19.6, internal=true,
                                     $fn = 100,$slop=0.1);
        }
    }
}