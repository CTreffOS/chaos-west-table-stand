part = "print"; // [assembly, print, body, lid]

/* [Acrylic plate] */
plate_t     = 3.0;    // plate thickness
plate_w     = 200;    // plate width (slot length = plate_w + tolerance)
slot_tol    = 0.1;    // total clearance across the plate thickness
slot_depth  = 14;     // how deep the plate sits in the stand (LED ridge height follows; max ~17.7)
led_gap     = 1.0;    // gap between LED top and plate edge
rib_count   = 5;      // crush ribs per slot side (0 = none)
rib_h       = 0.2;    // how far each rib reaches into the slot (interference = 2*rib_h - slot_tol)
rib_w       = 1.0;    // rib base width along the slot

/* [LED strip] */
led_pitch   = 100/6;  // 60 LEDs/m -> 16.67 mm (144/m: 100/14.4, 30/m: 100/3)
led_count_set = 0;    // 0 = as many LEDs as fit the slot length
strip_w     = 10;     // strip width (SK6812 RGBW: 10 or 12 mm)
strip_h     = 2.2;    // strip PCB + LED + adhesive tape
strip_extra = 0;      // extra strip length beyond led_count*led_pitch
stop_len    = 5;      // length of the plate end-stops at both slot ends

/* [ESP32-C3 Super Mini] */
esp_l       = 22.6;   // PCB length (USB end to antenna end)
esp_w       = 18.0;   // PCB width
esp_pcb_t   = 1.0;
esp_stack   = 4.2;    // PCB + USB-C receptacle, total thickness (measured)
usb_w       = 8.94;   // USB-C receptacle width
usb_l       = 7.3;    // USB-C receptacle length (from the PCB's USB edge inwards)
esp_raise   = 1.5;    // PCB lifted above the lid so the USB plug clears the table
esp_tape    = 0.2;    // double-sided tape under the PCB (support pad is lowered by this)
esp_press   = 0.1;    // the hold-down block reaches this far into the receptacle (preload)
usb_fill    = 2.0;    // tongue on the lid filling the bottom of the USB notch in the back wall
esp_post_free = 3;    // free gap above the PCB under the wall joining the two hold-down cones

/* [Housing] */
body_l      = 220;
body_d      = 40;     // front-to-back depth at the ends
bulge_d     = 70;     // front-to-back depth in the middle (anti-tip bulge; = body_d for a plain box)
bulge_l     = 110;    // length of the bulge (ellipse) along the stand
body_h      = 22;     // height without lid
corner_r    = 5;
top_chamfer = 1.5;
wall        = 2.0;
lid_t       = 2.0;
fit         = 0.15;   // clearance between tray wall and body wall (slide fit)
foot_d      = 8;      // rubber foot diameter
foot_tol    = 0.5;    // extra diameter of the foot recesses in the lid
foot_depth  = 0.8;    // depth of the foot recesses
guide_wall  = 1.6;    // walls around the slot

snap        = true;
snap_x      = 80;     // snaps at x = +-snap_x on the front and back walls (straight there)
snap_len    = 14;     // bump length along the wall
snap_h      = 0.5;    // bump height out of the tray wall (interference = snap_h - fit)
snap_z      = 4.0;    // bump centre above the lid plate
snap_catch  = 0.6;    // lower ramp height (steep: holds, opens with a firm pull)
snap_flat   = 0.8;
snap_lead   = 1.6;    // upper ramp height (lead-in when pressing the body on)
snap_clear  = 0.15;   // extra groove depth / play

/* [Ballast tray] */
tray_wall   = 1.2;    // walls of the ballast chambers in the bottom part
tray_gap    = 0.3;    // gap between tray walls and the body ceiling (keeps steel shot in)
wire_gap    = 3.5;    // wire channel between LED ridge and ballast chamber

$fn = 48;
eps = 0.01;

// ---------------- derived ----------------
H          = lid_t + body_h;              // total height, z=0 = table
slot_w     = plate_t + slot_tol;
slot_l     = plate_w + 0.6;
plate_bot  = H - slot_depth;              // plate rests at this z
led_top    = plate_bot - led_gap;
ridge_top  = led_top - strip_h;           // strip sits on this
led_count  = led_count_set > 0 ? led_count_set : floor((slot_l + 0.5) / led_pitch);
strip_l    = led_count * led_pitch + strip_extra;
ridge_l    = max(strip_l, slot_l) + 4;     // runs under the whole slot
ridge_w    = strip_w + 0.6;
stop_x     = slot_l/2 - stop_len;         // plate end-stops begin here
stop_z     = led_top;                     // end-stop underside: LED-top height, leaves room for the solder joints
led_end_x  = (led_count - 1) * led_pitch / 2 + 2.5; // outer edge of the outermost LED

inner_l    = body_l - 2*wall;
max_d      = max(body_d, bulge_d);

esp_outer  = max_d/2;
esp_back   = max(body_d/2, (bulge_d/2) * sqrt(1 - pow((esp_w/2 + 1.3)/(bulge_l/2), 2)));
esp_y1     = esp_back - wall - 0.2;               // PCB edge (USB end), global Y
esp_y0     = esp_y1 - esp_l;                      // antenna end, global Y
esp_z      = lid_t + esp_raise;                   // PCB bottom
usb_h      = esp_stack - esp_pcb_t;               // receptacle height above PCB
usb_cz     = esp_z + esp_pcb_t + usb_h/2;

if (snap) assert(snap_z0 > lid_t + 0.3 && snap_z0 + snap_tot + 0.2 < H - wall, "snaps don't fit the wall height");
assert(slot_l < inner_l,"plate wider than the stand interior: increase body_l");
assert(led_end_x + 0.5 < stop_x, "outermost LEDs sit under the plate end-stops: reduce led_pitch or stop_len");
assert(ridge_l < inner_l - 2, "LED ridge longer than the stand interior: increase body_l");
assert(ridge_top > lid_t + 1, "slot_depth too large for body_h");
assert(esp_y0 - 1.3 > ridge_w/2 + 1.2 + 0.4, "ESP collides with LED ridge: increase bulge_d");

module esp_frame() { translate([0, esp_y1, 0]) rotate([0, 0, 90]) children(); }

// ---------------- helpers ----------------
module rrect(l, d, r) {
    offset(r) square([l - 2*r, d - 2*r], center = true);
}

module outline(inset = 0) {
    offset(r = -inset) hull() {
        rrect(body_l, body_d, corner_r);
        if (bulge_d > body_d) scale([bulge_l/2, bulge_d/2]) circle(r = 1, $fn = 160);
    }
}

module shell_solid(h, ch = 0) {   // footprint extruded, with chamfered top edge
    hull() {
        linear_extrude(h - ch) outline();
        if (ch > 0) linear_extrude(h) outline(ch);
    }
}

// ---------------- body ----------------
module body() {
    union() { body_main(); slot_ribs(); }
}

// vertical triangular crush ribs on both slot walls; tapered off at the top for an easy start
module slot_ribs() {
    if (rib_count > 0) {
        span = 2*stop_x - 20;
        for (i = [0 : rib_count - 1], s = [-1, 1]) {
            x = rib_count == 1 ? 0 : -span/2 + i * span / (rib_count - 1);
            translate([x, s * slot_w/2, 0]) mirror([0, s > 0 ? 1 : 0, 0]) hull() {
                translate([0, 0, plate_bot])
                    linear_extrude(H - 1.0 - 2 - plate_bot) rib_profile(rib_h);
                translate([0, 0, H - 1.0 - eps]) linear_extrude(eps) rib_profile(0.01);
            }
        }
    }
}

module rib_profile(p) {   // wall face at y = 0, rib points to +y (into the slot)
    polygon([[-rib_w/2, -0.3], [rib_w/2, -0.3], [rib_w/2, 0], [0, p], [-rib_w/2, 0]]);
}

module body_main() {
    difference() {
        union() {
            // shell
            difference() {
                translate([0, 0, lid_t]) shell_solid(body_h, top_chamfer);
                translate([0, 0, lid_t - eps]) linear_extrude(body_h - wall + eps) outline(wall);
            }
            // slot guide walls, hanging from the top down to just above the LEDs
            gz = led_top + 0.4;
            translate([-(slot_l + 2*guide_wall)/2, -(slot_w + 2*guide_wall)/2, gz])
                cube([slot_l + 2*guide_wall, slot_w + 2*guide_wall, H - gz - eps]);
            // plate end-stops at both slot ends, above the strip's solder pads
            for (s = [-1, 1])
                translate([s > 0 ? stop_x : -slot_l/2 - eps, -slot_w/2 - eps, stop_z])
                    cube([stop_len + eps, slot_w + 2*eps, plate_bot - stop_z]);
            // conical posts holding the ESP down at its antenna end: thin tip on
            esp_frame() {
                pz = esp_z + esp_pcb_t + 0.1;
                ph = H - wall - pz + eps;
                bz = pz + esp_post_free;                  // bottom of the connecting wall
                bd = 2.6 + (7 - 2.6) * esp_post_free / ph; // cone diameter there
                for (y = [-esp_w/2 + 1.5, esp_w/2 - 1.5])
                    translate([-esp_l + 1.5, y, pz]) cylinder(d1 = 2.6, d2 = 7, h = ph);
                hull() for (y = [-esp_w/2 + 1.5, esp_w/2 - 1.5])
                    translate([-esp_l + 1.5, y, bz]) cylinder(d1 = bd, d2 = 7, h = pz + ph - bz);
            }
            // hold-down block pressing on the USB-C receptacle from above
            esp_frame() {
                hz = esp_z + esp_stack - esp_press;
                translate([-usb_l + 0.5, -(usb_w - 1)/2, hz])
                    cube([usb_l - 0.5 + (esp_outer - esp_y1) - wall/2, usb_w - 1, H - wall - hz + eps]);  // stops at the ceiling, below the top chamfer
            }
        }
        if (snap) snap_grooves();
        // the slot itself
        translate([-slot_l/2, -slot_w/2, plate_bot]) cube([slot_l, slot_w, H]);
        // light window below the plate (between end-stops)
        translate([-stop_x, -slot_w/2, ridge_top - 1]) cube([2*stop_x, slot_w, plate_bot]);
        // slot entry chamfer
        translate([0, 0, H]) hull() {
            translate([0, 0, -1.0]) cube([slot_l, slot_w, eps], center = true);
            cube([slot_l + 2, slot_w + 2, eps], center = true);
        }
        // USB-C notch, open to the bottom
        esp_frame() translate([-1, -(usb_w + 0.8)/2, -eps])
            cube([esp_outer - esp_y1 + 2, usb_w + 0.8, usb_cz + usb_h/2 + 0.5]);
        // outside chamfer around the USB notch for plug overmolds
        esp_frame() translate([esp_outer - esp_y1 + eps, 0, usb_cz])
            hull() {
                translate([-eps, 0, 0]) cube([eps, usb_w + 0.8, usb_h + 1.0], center = true);
                translate([-1.0, 0, 0]) cube([eps, usb_w + 0.8, usb_h + 1.0], center = true);
                cube([eps, usb_w + 2.8, usb_h + 3.0], center = true);
            }
    }
}

// ---------------- snap fit ----------------
snap_tot = snap_catch + snap_flat + snap_lead;
snap_z0  = lid_t + snap_z - snap_tot/2;      // bump bottom

// strip of the tray wall's outer face at one snap, standing out by p
module snap_sliver(sx, sy, p, grow = 0) {
    intersection() {
        translate([sx * snap_x - snap_len/2 - grow, sy > 0 ? 0 : -max_d]) square([snap_len + 2*grow, max_d]);
        difference() { outline(wall + fit - p); outline(wall + fit + 0.3); }
    }
}

module snap_bumps() {   // on the lid's tray wall
    for (sx = [-1, 1], sy = [-1, 1]) hull() {
        translate([0, 0, snap_z0]) linear_extrude(eps) snap_sliver(sx, sy, 0.01);
        translate([0, 0, snap_z0 + snap_catch]) linear_extrude(snap_flat) snap_sliver(sx, sy, snap_h);
        translate([0, 0, snap_z0 + snap_tot - eps]) linear_extrude(eps) snap_sliver(sx, sy, 0.01);
    }
}

module snap_grooves() {   // in the body's inner wall face
    for (sx = [-1, 1], sy = [-1, 1])
        translate([0, 0, snap_z0 - 0.2]) linear_extrude(snap_tot + 0.4)
            intersection() {
                translate([sx * snap_x - snap_len/2 - 0.5, sy > 0 ? 0 : -max_d]) square([snap_len + 1, max_d]);
                difference() { outline(wall - (snap_h - fit) - snap_clear); outline(wall + 0.5); }
            }
}

// ---------------- lid ----------------
module lid() {
    difference() {
        union() {
            linear_extrude(lid_t) outline();
            // ballast tray: outer wall
            translate([0, 0, lid_t - eps]) linear_extrude(tray_h + eps) difference() {
                ballast_area();
                offset(r = -tray_wall) ballast_area();
            }
            if (snap) snap_bumps();
            // LED ridge with side rails that centre the strip
            translate([-ridge_l/2, -ridge_w/2 - 1.2, lid_t - eps]) difference() {
                cube([ridge_l, ridge_w + 2.4, ridge_top - lid_t + 1.0]);
                translate([-1, 1.2, ridge_top - lid_t]) cube([ridge_l + 2, ridge_w, 5]);
            }
            // tongue filling the bottom of the body's USB notch
            translate([0, 0, lid_t - eps]) linear_extrude(usb_fill + eps) intersection() {
                difference() { outline(); outline(wall); }
                esp_frame() translate([-1, -(usb_w + 0.8)/2 + fit]) square([esp_outer - esp_y1 + 2, usb_w + 0.8 - 2*fit]);
            }
            // ESP cradle rim (open at the USB end)
            translate([0, 0, lid_t - eps]) {
                linear_extrude(esp_raise + 1.0) difference() {
                    esp_frame() translate([-esp_l - 1.3, -esp_w/2 - 1.3]) square([esp_l + 1.3, esp_w + 2.6]);
                    esp_frame() translate([-esp_l - 0.3, -esp_w/2 - 0.3]) square([esp_l + 2, esp_w + 0.6]);
                }
                // support pad under the PCB
                esp_frame() translate([-esp_l, -esp_w/2, 0]) cube([esp_l, esp_w, esp_raise - esp_tape + eps]);
            }
        }
        // small rubber-foot recesses (ends + front/back of the bulge)
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * (body_l/2 - 10), sy * (body_d/2 - 10), -eps]) cylinder(d = foot_d + foot_tol, h = foot_depth);
        if (bulge_d > body_d + 10)
            for (sy = [-1, 1]) translate([0, sy * (bulge_d/2 - 9), -eps]) cylinder(d = foot_d + foot_tol, h = foot_depth);
    }
}

// ---------------- ballast chambers ----------------
tray_h = H - wall - tray_gap - lid_t;     // tray wall height above the floor

module elec_zone() {
    band = max(ridge_w/2 + 1.2 + wire_gap, slot_w/2 + guide_wall + 1);
    translate([-body_l, -band]) square([2*body_l, 2*band]);
    esp_frame() translate([-esp_l - 3, -esp_w/2 - 3]) square([esp_l + 3 + max_d, esp_w + 6]);
}

module ballast_area() {
    difference() { outline(wall + fit); elec_zone(); }
}

// ---------------- output ----------------
if (part == "body") {
    // print orientation: top face down
    translate([0, 0, H]) rotate([180, 0, 0]) body();
} else if (part == "lid") {
    lid();
} else if (part == "print") {
    translate([0, -max_d/2 - 5, H]) rotate([180, 0, 0]) body();
    translate([0, max_d/2 + 5, 0]) lid();
} else {
    body();
    lid();
}
