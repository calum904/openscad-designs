/**
 * @file workshopDiarama.scad
 *
 * @version 1.0
 *
 * @author Calum Judd Anderson
 *
 * @brief Workshop diarama for PC build.
 */

EPSILON = 0.025;
SLIDE_FIT = 0.05;

RESOURCE_LOCATION = "../resources/";
PILLAR_DRILL = "Drill_Press_Complete.stl";

PIAGGIO_LOGO = "Piaggio_pin.stl";

WORKBENCH = "Workbench_P1.stl";
CUP = "Cup.stl";
WRENCH = "Wrench.stl";

BLUE_ROLL = "Paper_roll.stl";

TOOL_BOX = "Toolbox.stl";

VESPA_FRAME             = "01_framework.STL";
VESPA_HANDLE_BARS       = "02_handlebar.STL";
VESPA_SEAT              = "03_seat.STL";
VESPA_MUD_GUARD         = "04_mudguard s.STL";
VESPA_ENGINE            = "05_engine.STL";
VESPA_TYRE              = "06_tire.STL";
VESPA_WHEEL             = "07_wheel.STL";
VESPA_WHEEL_ROD         = "08_wheel rod.STL";
VESPA_FRONT_PIN         = "010_front pin 15.STL";
VESPA_REAR_PIN          = "011_rear pin 18.STL";
VESAP_REAR_WHEEL_WASHER = "012_rear wheel washer.STL";

HDD_CADDY = "HDD_caddy_mk2.STL";

BASE_PLATE_WIDTH = 150.00;
BASE_PLATE_DEPTH = 95.00;
BASE_PLATE_HEIGHT = 5.00;
BASE_PLATE_WALL_HEIGHT = 110.00;

module importArtefact(artefactName) {
    artefactLocation = str(RESOURCE_LOCATION, artefactName);
    import(artefactLocation);
}

module drillPress() {
    scale([1.5, 1.5, 1.5])
        importArtefact(PILLAR_DRILL);
}

module piaggioLogo() {
    scale([0.8, 0.8, 0.8])
    difference() {
        importArtefact(PIAGGIO_LOGO);
        translate([0, 0, -25])
            cube([80, 80, 50], center=true);
    }
}

module mechanic() {
    importArtefact(MECHANIC);
}

module blueRoll() {
    scale([1.5, 1.5, 1.5])
        importArtefact(BLUE_ROLL);
}

module toolbox() {
    scale([1.5, 1.5, 1.5])
        importArtefact(TOOL_BOX);
}

module workbench() {
    scale([2, 2, 2])
        importArtefact(WORKBENCH);
}

module cup() {
    scale([2.5, 2.5, 2.5])
        importArtefact(CUP);
}

module wrench() {
    scale([0.25, 0.25, 0.25])
        importArtefact(WRENCH);
}

module workbenchWithProps() {
    scale([0.75, 0.75, 0.75])
    union() {
        workbench();
        color("grey")
            translate([-25, 10, 40])
                rotate([0, 0, 180])
                    cup();
        color("grey")
            translate([25, 0, 34])
                rotate([0, 0, 180])
                    wrench();
        color("grey")
        translate([-20, -90, 90])
                rotate([90, 60, 90])
                    scale([0.75, 0.75, 0.75])
                        importArtefact(VESPA_HANDLE_BARS);
        color("grey")
        translate([-20, 0, 33.5])
                rotate([90, 0, 90])
                    scale([0.75, 0.75, 0.75])
                        importArtefact(VESPA_WHEEL);
    }
}

module vespaWheel() {
    union() {
//        color("black")
            importArtefact(VESPA_TYRE);

//        color("silver")
//            rotate([90, 0, 90])
//                translate([5, 5, 5])
//                    importArtefact(VESPA_WHEEL);
    }
}

module vespa() {
    scale([0.5, 0.5, 0.5])
    union() {
        translate([125, -20, -22.5])
            rotate([90, 0, 0])
                vespaWheel();
        color("red")
            rotate([90, 0, 0])
                importArtefact(VESPA_FRAME);
        color("red")
            translate([0, 3, 3.5])
                rotate([90, 0, 0])    
                    importArtefact(VESPA_HANDLE_BARS);
        color("grey")
            translate([40, -15, 40])
                rotate([90, 0, 0])
                    importArtefact(VESPA_SEAT);

        color("red")
            translate([0, -15, -15])
                rotate([90, 0, 0])
                    importArtefact(VESPA_MUD_GUARD);

        color("silver")
            translate([15, -31, -15])
                rotate([90, 0, 0])
                    importArtefact(VESPA_ENGINE);

        translate([15, -20, -22.5])
            rotate([90, 0, 0])
                vespaWheel();
    }
}

module hddCaddy() {
    importArtefact(HDD_CADDY);
}

module hddCaddyHoles(basePlateHeight, holeRadius) {
    holeDistanceXApart = 61.50;
    holeDistanceYApart = 76.50;
    
    union() {
        /* Top Left */
        translate([-holeDistanceXApart/2, holeDistanceYApart/2, 0])
            cylinder(basePlateHeight + EPSILON, holeRadius, holeRadius, center=true, $fn=50);
        /* Top Right */
        translate([holeDistanceXApart/2, holeDistanceYApart/2, 0])
            cylinder(basePlateHeight + EPSILON, holeRadius, holeRadius, center=true, $fn=50);
        /* Bottom Left */
        translate([-holeDistanceXApart/2, -holeDistanceYApart/2, 0])
            cylinder(basePlateHeight + EPSILON, holeRadius, holeRadius, center=true, $fn=50);
        /* Bottom Right */
        translate([holeDistanceXApart/2, -holeDistanceYApart/2, 0])
            cylinder(basePlateHeight + EPSILON, holeRadius, holeRadius, center=true, $fn=50);
    }
}

module ledLampShade(backLedSupportRadius, backLedCoverHeight, basePlateHeight) {
    union() {
        difference() {
                sphere(backLedSupportRadius);
                translate([0, -backLedSupportRadius, 0])
                    cube(backLedSupportRadius * 2, center=true);
               translate([0, 0, -backLedSupportRadius])
                    cube(backLedSupportRadius * 2, center=true);
                    sphere(backLedSupportRadius - basePlateHeight);
            }
        /* Back Down Cover */
        translate([0, 0, -backLedCoverHeight/2])
            difference() {
                cylinder(backLedCoverHeight, backLedSupportRadius, backLedSupportRadius, center=true);
                cylinder(backLedCoverHeight + EPSILON, backLedSupportRadius - basePlateHeight, backLedSupportRadius - basePlateHeight, center=true);
                translate([0, -backLedSupportRadius, 0])
                    cube([backLedSupportRadius  * 2, backLedSupportRadius  * 2, backLedCoverHeight + EPSILON], center=true);
            }
    }
}

module cableTieMount(cableTieRadius = 7.50, basePlateHeight) {
    
    difference() {
        cylinder(basePlateHeight, cableTieRadius, cableTieRadius, center=true);
        cylinder(basePlateHeight + EPSILON, cableTieRadius - basePlateHeight/2, cableTieRadius - basePlateHeight/2, center=true);
        translate([cableTieRadius, 0, 0])
            cube(cableTieRadius * 2, center=true);
    }
}

module workshop(basePlateWidth, basePlateDepth, basePlateHeight, basePlateWallHeight) {
    backWallOffset = (basePlateDepth-basePlateHeight)/2;
    ssdHoleRadius = 2;
    union() {
        /* Floor */
        color("silver")
            workshopFloor(basePlateWidth, basePlateDepth, basePlateHeight);
            
        /* Left Wall */
        color("white")
            translate([-(basePlateWidth - basePlateHeight)/2, 0, (basePlateWallHeight)/2])
                cube([basePlateHeight, basePlateDepth, basePlateWallHeight], center=true);
        /* Right Wall */
        color("white")
            translate([(basePlateWidth - basePlateHeight)/2, 0, (basePlateWallHeight)/2])
                workshopRightWall(basePlateWidth, basePlateDepth, basePlateHeight, basePlateWallHeight, ssdHoleRadius);
            
        /* Back Wall */
        color("white")
            translate([0, backWallOffset, (basePlateWallHeight/2)])
                workshopBackWall(basePlateWidth, basePlateHeight, basePlateWallHeight);
        /* Ceiling */
        color("silver")
            translate([0, 0, basePlateWallHeight])
                workshopCeiling(basePlateWidth, basePlateDepth, basePlateHeight);
        /* Radiator Mounts */
        color("blue")
            translate([0, -backWallOffset, (basePlateWallHeight)/2])
                radiatorMounts(basePlateWidth, basePlateDepth, basePlateHeight, basePlateWallHeight);
    }
}

module workshopFloor(basePlateWidth, basePlateDepth, basePlateHeight) {
    cableTieRadius = 7.50;
    union() {
        cube([basePlateWidth, basePlateDepth, basePlateHeight], center=true);
        
        /* Back Right */
        translate([(basePlateWidth - basePlateHeight)/2, ((basePlateDepth)/2) - cableTieRadius, -basePlateHeight/2])
            rotate([0, -90, 0])
                cableTieMount(cableTieRadius, basePlateHeight);
        /* Middle Right */
        translate([(basePlateWidth - basePlateHeight)/4, ((basePlateDepth)/2) - cableTieRadius, -basePlateHeight/2])
            rotate([0, -90, 0])
                cableTieMount(cableTieRadius, basePlateHeight);
                /* Middle Left */
        translate([-(basePlateWidth - basePlateHeight)/4, ((basePlateDepth)/2) - cableTieRadius, -basePlateHeight/2])
            rotate([0, -90, 0])
                cableTieMount(cableTieRadius, basePlateHeight);
        /* Back Left */
        translate([-(basePlateWidth - basePlateHeight)/2, ((basePlateDepth)/2) - cableTieRadius, -basePlateHeight/2])
            rotate([0, -90, 0])
                cableTieMount(cableTieRadius, basePlateHeight);
    }
}

module workshopCeiling(basePlateWidth, basePlateDepth, basePlateHeight) {
    backLedSupportRadius = 15;
    backLedCoverHeight = 47.5;

    union() {
        difference() {
            cube([basePlateWidth, basePlateDepth, basePlateHeight], center=true);
            cylinder(basePlateHeight + SLIDE_FIT, 5, 5, center=true);
        }
        /* Top Lamp Shade */
        rotate([90, 0, 0])
            ledLampShade(backLedSupportRadius, backLedCoverHeight, basePlateHeight);
        
    }
}

module workshopBackWall(basePlateWidth, basePlateHeight, basePlateWallHeight) {
    backLedSupportRadius = 25;
    backLedCoverHeight = 70;
    
    ledWireGuide = 3;
    ledBracketWidth = 20;
    
    cableTieRadius = 7.50;

        
    union() {
        /* Back Wall */
        difference() {
                cube([basePlateWidth, basePlateHeight, basePlateWallHeight], center=true);
            translate([0, 0, 15])
                rotate([90, 30, 0])
                    cylinder(basePlateHeight + EPSILON, 20, 20, center=true, $fn = 6);
            translate([0, -3, 15])
                rotate([90, 30, 0])
                    cylinder(basePlateHeight, 30.5, 30.5, center=true, $fn = 6);
        }
        /* Back Wall LED Support */
        translate([0, 0, 12.5])
            union() {
                /* Top Lamp Shade */
                ledLampShade(backLedSupportRadius, backLedCoverHeight, basePlateHeight);
                
                /* LED Guide */
                translate([0, (backLedSupportRadius/2) - 2.5, 0])
                    difference() {
                        cube([ledBracketWidth, backLedSupportRadius, basePlateHeight], center=true);
                        translate([-ledWireGuide - 1, 0, 0])
                            cylinder(basePlateHeight + EPSILON, ledWireGuide, ledWireGuide, center=true);
                        translate([ledWireGuide + 1, 0, 0])
                            cylinder(basePlateHeight + EPSILON, ledWireGuide, ledWireGuide, center=true);
                    }
            }
            
        /* Cable Tie Supports */
        /* Back Right */
        translate([(basePlateWidth/2) - cableTieRadius, 0, 0])
            rotate([0, 0, -90])
                cableTieMount(cableTieRadius, basePlateHeight);
        /* Middle Right */
        translate([(basePlateWidth/4) - cableTieRadius, 0, 0])
            rotate([0, 0, -90])
                cableTieMount(cableTieRadius, basePlateHeight);
                
        /* Top Middle */
        translate([0, 0, (basePlateWallHeight/2) - basePlateHeight])
            rotate([0, 0, -90])
                cableTieMount(cableTieRadius, basePlateHeight);
        /* Middle Left */
        translate([-(basePlateWidth/4) + cableTieRadius, 0, 0])
            rotate([0, 0, -90])
                cableTieMount(cableTieRadius, basePlateHeight);
        /* Back Left */
        translate([-(basePlateWidth/2) + cableTieRadius, 0, 0])
            rotate([0, 0, -90])
                cableTieMount(cableTieRadius, basePlateHeight);
    }
}

module workshopRightWall(basePlateWidth, basePlateDepth, basePlateHeight, basePlateWallHeight, ssdHoleRadius) {
    union() {
        difference() {
            cube([basePlateHeight, basePlateDepth, basePlateWallHeight], center=true);
            rotate([90, 0, 90])
            hddCaddyHoles(basePlateHeight, ssdHoleRadius);
        }
        translate([2, 0, 0])
            rotate([90, 0, 90])
                difference() {
                    hddCaddyHoles(basePlateHeight/2, ssdHoleRadius * 2);
                    hddCaddyHoles((basePlateHeight/2) + EPSILON, ssdHoleRadius);
                }
    }
}

module radiatorMounts(basePlateWidth, basePlateDepth, basePlateHeight, basePlateWallHeight) {
    radiatorTotalHeight = 137.00;
    radiatorHoleWidth = 54.75;
    
    /* TODO: Size of nut insert? */
    radiatorHoleRadius = 2.50;
    /* Bottom of Radiator Mount -> Top of Radiator Mount */
    zDistance = 130.00;
    
    union() {
        difference() {
            cube([basePlateWidth, basePlateHeight, radiatorTotalHeight], center = true);
            cube([basePlateWidth + EPSILON, basePlateHeight + EPSILON, basePlateWallHeight - SLIDE_FIT], center=true);
            
            translate([-((basePlateWidth - radiatorHoleWidth)/2) + 15, 0, (zDistance/2) - radiatorHoleRadius])
                rotate([90, 0, 0])
                    radiatorSlot(radiatorHoleWidth, radiatorHoleRadius, basePlateHeight);
                    
            translate([-((basePlateWidth - radiatorHoleWidth)/2) + 15, 0, -(zDistance/2) + radiatorHoleRadius])
                rotate([90, 0, 0])
                    radiatorSlot(radiatorHoleWidth, radiatorHoleRadius,  basePlateHeight);
                    
            translate([+((basePlateWidth - radiatorHoleWidth)/2) - 15, 0, (zDistance/2) - radiatorHoleRadius])
                rotate([90, 0, 0])
                    radiatorSlot(radiatorHoleWidth, radiatorHoleRadius, basePlateHeight);
                    
            translate([((basePlateWidth - radiatorHoleWidth)/2) - 15, 0, -(zDistance/2) + radiatorHoleRadius])
                rotate([90, 0, 0])
                    radiatorSlot(radiatorHoleWidth, radiatorHoleRadius,  basePlateHeight);
        }
    }
}

module radiatorSlot(radiatorHoleWidth, radiatorHoleRadius, basePlateHeight) {
    union() {
        translate([-(radiatorHoleWidth-radiatorHoleRadius)/2, 0, 0])
            cylinder(basePlateHeight + EPSILON, radiatorHoleRadius, radiatorHoleRadius, center = true);
        cube([radiatorHoleWidth - radiatorHoleRadius, basePlateHeight, basePlateHeight + EPSILON], center=true);
        translate([(radiatorHoleWidth - radiatorHoleRadius)/2, 0, 0])
            cylinder(basePlateHeight + EPSILON, radiatorHoleRadius, radiatorHoleRadius, center = true);
    }
}

module setPieces(basePlateWidth, basePlateDepth, basePlateHeight, basePlateWallHeight) {
    union() {
        translate([(basePlateWidth -50)/2, (basePlateDepth - 75 - basePlateHeight)/2, 0])
            drillPress();
        translate([-basePlateWidth/3, -basePlateDepth/3, 12])
            rotate([0, 0, 30])
                vespa();
        color("red")
        translate([0, (basePlateDepth/2) - 4, 70])
            rotate([90, -112.5, 0])
                piaggioLogo();
        translate([-basePlateWidth/6, basePlateDepth/4, 0])
            rotate([0, 0, -180])
                workbenchWithProps();
    }
}

module diarama(basePlateWidth, basePlateDepth, basePlateHeight, basePlateWallHeight) {

    union() {
        workshop(basePlateWidth, basePlateDepth, basePlateHeight, basePlateWallHeight);
        setPieces(basePlateWidth, basePlateDepth, basePlateHeight, basePlateWallHeight);
        
        /* Pillar Drill Cut */
//        translate([(basePlateWidth -50)/2, (basePlateDepth - 75 - basePlateHeight)/2, basePlateHeight/2])
//            cube([25, 27, basePlateHeight], center=true);
//        /* Workbench Cut */
//        translate([-(basePlateWidth)/6, basePlateDepth/4, basePlateHeight/2])
//            cube([68, 30, basePlateHeight], center=true);
    }
}

diarama(BASE_PLATE_WIDTH, BASE_PLATE_DEPTH, BASE_PLATE_HEIGHT, BASE_PLATE_WALL_HEIGHT);
