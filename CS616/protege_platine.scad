include <BOSL2/std.scad>
module screw_holder(epaisseur = 2){
    translate([0,0,6/2+epaisseur/2]){
        difference(){
            cyl(d = 5, h=8,$fn=100);
            cyl(d = 2.1,h=10,$fn=100);
        };
    };
};

module level_shift_protect(){
    union(){
        cuboid([55,40,1.5], rounding = 2, edges ="Z",$fn=100);
        translate([47.5/2-2.2/2,35/2-2.2/2,0]){
            screw_holder();
        }
        translate([-(47.5/2-2.2/2),-(35/2-2.2/2),0]){
            screw_holder();
        }
        translate([-(47.5/2-2.2/2),(35/2-2.2/2),0]){
            screw_holder();
        }
        translate([(47.5/2-2.2/2),-(35/2-2.2/2),0]){
            screw_holder();
        }
    }
}
//level_shift_protect();
//union(){
//    cuboid([55,40,2], rounding = 2, edges ="Z",$fn=100);
//    translate([47.5/2-2.2/2,35/2-2.2/2,0]){
//        screw_holder();
//    }
//    translate([-(47.5/2-2.2/2),-(35/2-2.2/2),0]){
//        screw_holder();
//    }
//    translate([-(47.5/2-2.2/2),(35/2-2.2/2),0]){
//        screw_holder();
//    }
//    translate([(47.5/2-2.2/2),-(35/2-2.2/2),0]){
//        screw_holder();
//    }
//}