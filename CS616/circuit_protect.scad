include <protege_platine.scad>
include <protege_platine_datalogger.scad>
include <protege_platine_switch.scad>

difference(){
    union(){
        datalogger_protect();
        translate([25,60,0]){
            level_shift_protect();  
        }
        translate([-35,60,0]){
            level_shift_protect();  
        }
        translate([-55,135,0]){
            rotate([0,0,90]){
                switch_protect();
            }
        }
        translate([-5,135,0]){
            rotate([0,0,90]){
                switch_protect();
            }
        }
        translate([-20,150/2,0]){
            cuboid([85,140,1.5], rounding = 20, edges ="Z",$fn=100);
        }
        
    }
    cyl(d = 3.3,h=8,$fn=100);
    translate([-5,145,0]){
    cyl(d = 3.3,h=8,$fn=100);
    }
    translate([-45,75,0]){
    cyl(d = 3.3,h=8,$fn=100);
    }
}