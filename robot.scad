// ============================================================================
// ENCLOSED HOSPITAL MEDICINE DELIVERY ROBOT (IR Sensors Re-Integrated)
// ============================================================================

$fn = 60; // Clean curves for rendering

// --- EXTENDED COLOR PALETTE ---
color_dark_base   = [0.15, 0.15, 0.15]; // Dark Grey Bottom Chassis Tub
color_body_white  = [0.95, 0.95, 0.95]; // Clean Medical White Shell
color_accent_blue = [0.0, 0.4, 0.7];   // Medical Trim Blue
color_wheel       = [0.1, 0.1, 0.1];   // Rubber Tires
color_sensor_dark = [0.2, 0.2, 0.2];   // Turret Housing
color_brass       = [0.8, 0.6, 0.2];   // Internal Standoffs
color_pcb         = [0, 0.4, 0.1];    // Green IR PCBs

// ============================================================================
// EXPORT MODE / VIEWPORT CONTROLLER
// ============================================================================
main_assembly();             // View full layout matching your image
// print_bottom_chassis();   // Export Dark Lower Base Tub
// print_main_body();        // Export Main White Shell
// print_front_door();       // Export Medicine Compartment Door
// print_top_cover();        // Export Top Cover Lid
// print_sensor_tower();     // Export Top Scanning Turret


// ============================================================================
// 1. FULL BLUEPRINT ASSEMBLY 
// ============================================================================
module main_assembly() {
    // 1. Bottom Chassis Tub (Sits flat at ground level)
    print_bottom_chassis();
    
    // Internal/Underneath Drive System Components
    translate([-40,  46, 6]) rotate([90, 0, 0]) drive_wheel();
    translate([-40, -46, 6]) rotate([-90, 0, 0]) drive_wheel();
    translate([55, 0, -2]) castor_wheel();

    // --- RE-INTEGRATED FRONT-BUMPER IR SENSORS (Mockup) ---
    // Positioned low at the front of the dark tub to read the line/floor
    translate([66, -16, 2]) rotate([0, 0, 0]) ir_sensor_mockup();  // Left
    translate([68,   0, 2]) rotate([0, 0, 0]) ir_sensor_mockup();  // Center
    translate([66,  16, 2]) rotate([0, 0, 0]) ir_sensor_mockup();  // Right

    // Internal electronics plate layout reference
    translate([-10, 0, 16]) color(color_brass) cube([100, 70, 2], center=true);

    // 2. Main Body Shell
    translate([0, 0, 61]) print_main_body();
    
    // 3. Drop Down Medicine Door
    translate([70.5, 0, 61]) print_front_door();
    
    // 4. Top Cover Lid
    translate([0, 0, 115]) print_top_cover();
    
    // 5. Sensor Tower Turret
    translate([45, 0, 118]) print_sensor_tower();
}


// ============================================================================
// 2. 3D PRINTABLE MODULAR PARTS
// ============================================================================

// Part 1: Lower Chassis Tub (With Integrated IR Sensor Wire/Mount Cutouts)
module print_bottom_chassis() {
    difference() {
        // Main rounded tub base structure
        color(color_dark_base) minkowski() {
            cube([130, 90, 20], center=true); 
            cylinder(r=10, h=4, center=true);
        }
        
        // Hollow interior for electronics layout
        translate([0, 0, 4]) color(color_dark_base) minkowski() {
            cube([122, 82, 20], center=true);
            cylinder(r=8, h=4, center=true);
        }
        
        // Wheel Well Cutouts 
        translate([-40, 47, -2]) cube([62, 26, 36], center=true); // Left
        translate([-40, -47, -2]) cube([62, 26, 36], center=true); // Right
        translate([55, 0, -10]) cylinder(r=20, h=20, center=true); // Castor area
        
        // --- PHYSICAL FRONT BUMPER CUTOUTS FOR IR SENSORS ---
        // These cut physical mounting slots straight through the printable dark base
        translate([65, -16, 2]) cube([12, 8, 10], center=true); // Left slot
        translate([65,   0, 2]) cube([12, 8, 10], center=true); // Center slot
        translate([65,  16, 2]) cube([12, 8, 10], center=true); // Right slot
    }
}

// Part 2: Main Body Shell (White Pod Structure)
module print_main_body() {
    difference() {
        union() {
            color(color_body_white) difference() {
                minkowski() {
                    cube([130, 90, 106], center=true);
                    cylinder(r=10, h=2, center=true);
                }
                translate([0, 0, -2]) minkowski() {
                    cube([124, 84, 108], center=true);
                    cylinder(r=8, h=2, center=true);
                }
            }
            translate([0, 0, 48]) color(color_accent_blue) difference() {
                minkowski() {
                    cube([131, 91, 4], center=true);
                    cylinder(r=10, h=1, center=true);
                }
                cube([132, 82, 6], center=true);
            }
        }
        translate([50, 0, 0]) cube([40, 76, 70], center=true);
    }
    color(color_body_white) translate([20, 0, -10]) {
        cube([60, 74, 2], center=true); 
    }
}

// Part 3: Front Compartment Cargo Door
module print_front_door() {
    color(color_body_white) {
        cube([2, 74, 68], center=true);
        translate([2, 0, 26]) cube([2, 12, 6], center=true);
    }
    color(color_accent_blue) translate([1.5, 0, 0]) {
        cube([1, 8, 24], center=true);
        cube([1, 24, 8], center=true);
    }
}

// Part 4: Top Cover Lid
module print_top_cover() {
    union() {
        color(color_body_white) minkowski() {
            cube([130, 90, 4], center=true);
            cylinder(r=10, h=2, center=true);
        }
        translate([0, 0, 3.1]) color(color_accent_blue) difference() {
            minkowski() {
                cube([124, 84, 1], center=true);
                cylinder(r=8, h=1, center=true);
            }
            minkowski() {
                cube([120, 80, 3], center=true);
                cylinder(r=8, h=1, center=true);
            }
        }
    }
}

// Part 5: Sensor Tower / Turret
module print_sensor_tower() {
    color(color_sensor_dark) {
        cylinder(r=12, h=4);
        translate([0,0,4]) cylinder(r=7, h=12);
        translate([0, 0, 16]) cube([16, 24, 14], center=true);
    }
    color([0.7, 0.7, 0.7]) {
        translate([8, -6, 16]) rotate([0, 90, 0]) cylinder(r=4.5, h=3, center=true);
        translate([8,  6, 16]) rotate([0, 90, 0]) cylinder(r=4.5, h=3, center=true);
    }
}


// ============================================================================
// 3. MECHANICAL LOOKUP MODULES (Non-Printable Mechanical Reference Elements)
// ============================================================================
module ir_sensor_mockup() {
    color(color_pcb) cube([10, 6, 2], center=true); // Board frame
    // Infrared LED emitter & receiver nodes sticking out the front
    color([0.2, 0.2, 0.8]) translate([5, -1.5, 0.5]) rotate([0, 90, 0]) cylinder(r=1.2, h=3, center=true);
    color([0.1, 0.1, 0.1]) translate([5,  1.5, 0.5]) rotate([0, 90, 0]) cylinder(r=1.2, h=3, center=true);
}

module drive_wheel() {
    color(color_wheel) cylinder(r=24, h=14, center=true); 
    color([0.6, 0.6, 0.6]) cylinder(r=6, h=16, center=true); 
}

module castor_wheel() {
    color([0.5, 0.5, 0.5]) {
        translate([0,0,8]) cylinder(r=8, h=12, center=true);
        rotate([0,90,0]) cylinder(r=12, h=10, center=true); 
    }
}
