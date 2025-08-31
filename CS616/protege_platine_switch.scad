include <BOSL2/std.scad>
module screw_holder(epaisseur = 2){
    translate([0,0,6/2+epaisseur/2]){
        difference(){
            cyl(d = 5, h=8,$fn=100);
            cyl(d = 2.1,h=10,$fn=100);
        };
    };
};

module switch_protect(){
    union(){
        cuboid([75,35,1.5], rounding = 2, edges ="Z",$fn=100);
        translate([68.3/2-2.2/2,28.5/2-2.2/2,0]){
            screw_holder();
        }
        translate([-(68.3/2-2.2/2),-(28.5/2-2.2/2),0]){
            screw_holder();
        }
        translate([-(68.3/2-2.2/2),(28.5/2-2.2/2),0]){
            screw_holder();
        }
        translate([(68.3/2-2.2/2),-(28.5/2-2.2/2),0]){
            screw_holder();
        }
    }
}

//switch_protect();
//
//union(){
//    cuboid([75,35,2], rounding = 2, edges ="Z",$fn=100);
//    translate([68.3/2-2.2/2,28.5/2-2.2/2,0]){
//        screw_holder();
//    }
//    translate([-(68.3/2-2.2/2),-(28.5/2-2.2/2),0]){
//        screw_holder();
//    }
//    translate([-(68.3/2-2.2/2),(28.5/2-2.2/2),0]){
//        screw_holder();
//    }
//    translate([(68.3/2-2.2/2),-(28.5/2-2.2/2),0]){
//        screw_holder();
//    }
//}