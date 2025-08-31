include <BOSL2/std.scad>
module screw_holder(epaisseur = 2){
    translate([0,0,6/2+epaisseur/2]){
        difference(){
            cyl(d = 5, h=8,$fn=100);
            cyl(d = 2.1,h=10,$fn=100);
        };
    };
};

module datalogger_protect(){
    union(){
        cuboid([65,45,1.5], rounding = 2, edges ="Z",$fn=100);
        translate([58/2-2.2/2,38/2-2.2/2,0]){
            screw_holder();
        }
        translate([-(58/2-2.2/2),-(38/2-2.2/2),0]){
            screw_holder();
        }
        translate([-(58/2-2.2/2),(38/2-2.2/2),0]){
            screw_holder();
        }
        translate([(58/2-2.2/2),-(38/2-2.2/2),0]){
            screw_holder();
        }
    }
}
//datalogger_protect();
//
//union(){
//    cuboid([65,45,2], rounding = 2, edges ="Z",$fn=100);
//    translate([58/2-2.2/2,38/2-2.2/2,0]){
//        screw_holder();
//    }
//    translate([-(58/2-2.2/2),-(38/2-2.2/2),0]){
//        screw_holder();
//    }
//    translate([-(58/2-2.2/2),(38/2-2.2/2),0]){
//        screw_holder();
//    }
//    translate([(58/2-2.2/2),-(38/2-2.2/2),0]){
//        screw_holder();
//    }
//}