part = "print"; // [assembly, print, body, lid, fuzzy]

/* [Acrylic plate] */
plate_t     = 3.0;    // plate thickness
plate_w     = 200;    // plate width (slot length = plate_w + tolerance)
slot_tol    = 0.05;    // total clearance across the plate thickness
slot_depth  = 17;     // how deep the plate sits in the stand (LED ridge height follows; max ~17.7)
led_gap     = 1.0;    // gap between LED top and plate edge
rib_count   = 7;      // crush ribs per slot side (0 = none)
rib_h       = 0.5;    // how far each rib reaches into the slot (interference = 2*rib_h - slot_tol)
rib_w       = 1.1;    // rib base width along the slot
rib_stagger = 0.5;    // offset between the two sides' ribs, in rib spacings (each side shifts half of it)

/* [LED strip] */
led_pitch   = 100/6;  // 60 LEDs/m -> 16.67 mm (144/m: 100/14.4, 30/m: 100/3)
led_count_set = 0;    // 0 = as many LEDs as fit the slot length
strip_w     = 10;     // strip width (SK6812 RGBW: 10 or 12 mm)
strip_h     = 2.2;    // strip PCB + LED + adhesive tape
strip_extra = 0;      // extra strip length beyond led_count*led_pitch
stop_len    = 5;      // length of the plate end-stops at both slot ends
led_w       = 5.0;    // LED package width across the strip (5050)
strip_pcb_h = 0.9;    // strip PCB + adhesive tape: height of the bare PCB surface above the ridge
strip_press = 0.0;    // the press-down strips reach this far into the strip PCB (preload)
press_clear = 0.4;    // gap between the press-down strips and the LED packages / the side rails

/* [ESP32-C3 Super Mini] */
esp_l       = 22.6;   // PCB length (USB end to antenna end)
esp_w       = 18.0;   // PCB width
esp_pcb_t   = 1.0;
esp_stack   = 4.2;    // PCB + USB-C receptacle, total thickness (measured)
usb_w       = 8.94;   // USB-C receptacle width
usb_l       = 7.3;    // USB-C receptacle length (from the PCB's USB edge inwards)
esp_raise   = 1.5;    // PCB lifted above the lid so the USB plug clears the table
esp_tape    = 0.2;    // double-sided tape under the PCB (support pad is lowered by this)
esp_solder_w = 3.0;   // solder-joint grooves along both long PCB edges (pin rows), from the edge inwards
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
fit         = 0.05;   // clearance between lid rim and body wall (slide fit)
foot_d      = 8;      // rubber foot diameter
foot_tol    = 0.5;    // extra diameter of the foot recesses in the lid
foot_depth  = 0.8;    // depth of the foot recesses
guide_wall  = 1.6;    // walls around the slot

snap        = true;
snap_x      = [30];     // snaps at x = +-each value on the front and back walls
snap_len    = 14;     // bump length along the wall
snap_ends   = false;  // one more snap centred on each short end wall
snap_end_len = 14;    // bump length along the end walls (< body_d - 2*corner_r)
snap_h      = 0.7;    // bump height out of the body's inner wall face (interference = snap_h - fit)
rim_t       = 1.2;    // thickness of the lid's rim wall carrying the snap grooves
rim_extra   = 6.5;    // rim height above the top of the snaps
snap_z      = 4.0;    // bump centre above the lid plate
snap_catch  = 0.6;    // upper ramp height of the body's bump (steep: holds, opens with a firm pull)
snap_flat   = 0.8;
snap_lead   = 1.6;    // lower ramp height of the body's bump (lead-in when pressing the body on)
snap_clear  = 0.15;   // extra groove depth / play
groove_d    = 0.7;    // groove depth into the lid rim's outer face

/* [Screws] */
screw       = true;   // three screws up through the lid into posts on the body: two on the ESP side, one in the front centre
screw_x     = 92;     // the two ESP-side posts sit at x = +-screw_x (back feet limit this to ~92.7)
screw_post_d = 8;     // post diameter
insert_d    = 4.2;    // hole for the M3 heat-set insert (5 mm OD, 4 mm long; check the maker's recommended hole)
insert_depth = 5;     // hole depth: insert length (4 mm) + room for melt and the screw tip
screw_clear = 3.4;    // clearance hole through the lid (M3)
screw_head_d = 6.3;   // countersunk head diameter (M3 x 8 ISO 10642, 90 deg)
screw_pad   = 2.0;    // pad on the lid under each screw: more countersink depth and thread length
screw_gap   = 0.1;    // gap between post bottom and lid pad (screw pulls it shut)

/* [Fuzzy skin modifier] */
fuzzy_in    = 1.0;    // modifier reaches this far into the body's outer wall (< wall)
fuzzy_usb_m = 1.0;    // margin kept free of fuzz around the USB notch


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
assert(led_w/2 + press_clear < (slot_w + 2*guide_wall)/2, "press-down strips don't reach the slot guide walls");
assert(ridge_w/2 - led_w/2 - 2*press_clear >= 1, "press-down strips too thin: strip too narrow for led_w");
assert(groove_d <= rim_t - 0.4, "snap grooves too deep for the lid rim: reduce groove_d or increase rim_t");
assert(!snap_ends || snap_end_len < body_d - 2*corner_r - 2, "end snaps longer than the straight end walls: reduce snap_end_len");
assert(snap_h - fit < groove_d, "snap bumps deeper than the grooves: reduce snap_h");
assert(ridge_top > lid_t + 1, "slot_depth too large for body_h");
assert(esp_y0 - 1.3 > ridge_w/2 + 1.2 + 0.4, "ESP collides with LED ridge: increase bulge_d");

screw_y    = ridge_w/2 + 1.2 + 0.4 + screw_post_d/2;   // posts clear the lid's LED ridge rails
screw_pos  = [[screw_x, screw_y], [-screw_x, screw_y], [0, -screw_y]];   // +y = ESP side
guide_z    = led_top + 0.4;                              // bottom of the slot guide walls

if (screw) assert(norm([body_l/2 - 10 - screw_x, body_d/2 - 10 - screw_y]) > screw_head_d/2 + (foot_d + foot_tol)/2 + 0.5,
    "screw countersink runs into a foot recess: reduce screw_x");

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
            pitch = rib_count == 1 ? 0 : span / (rib_count - 1);
            x = -span/2 + i * pitch + s * rib_stagger * pitch / 2;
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
            if (snap) snap_bumps();
            if (screw) screw_posts();
            // slot guide walls, hanging from the top down to just above the LEDs
            gz = guide_z;
            translate([-(slot_l + 2*guide_wall)/2, -(slot_w + 2*guide_wall)/2, gz])
                cube([slot_l + 2*guide_wall, slot_w + 2*guide_wall, H - gz - eps]);
            // plate end-stops at both slot ends, above the strip's solder pads
            for (s = [-1, 1])
                translate([s > 0 ? stop_x : -slot_l/2 - eps, -slot_w/2 - eps, stop_z])
                    cube([stop_len + eps, slot_w + 2*eps, plate_bot - stop_z]);
            // two strips pressing the LED strip's PCB down on both sides of the LEDs
            // (the adhesive tape doesn't hold forever); they merge into the slot guide walls
            pz = ridge_top + strip_pcb_h - strip_press;
            pw = ridge_w/2 - led_w/2 - 2*press_clear;   // full width of each press-down strip
            for (s = [-1, 1]) {
                y0 = s > 0 ? led_w/2 + press_clear : -ridge_w/2 + press_clear;
                // inner half (LED side) ends level with the slot guide walls
                translate([-stop_x, y0, gz])
                    cube([2*stop_x, pw, H - gz - eps]);
                // outer half reaches down onto the strip PCB
                translate([-stop_x, s > 0 ? y0 + pw/2 : y0, pz])
                    cube([2*stop_x, pw/2, gz - pz + eps]);
            }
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
        if (screw) screw_inserts();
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

// ---------------- screws ----------------
module screw_post_2d(p) { translate(p) circle(d = screw_post_d); }

// round posts beside the LED ridge; above the ridge a web joins each post to the slot guide wall
module screw_posts() {
    z0 = lid_t + screw_pad + screw_gap;
    for (p = screw_pos) {
        translate([0, 0, z0]) linear_extrude(H - wall - z0 + eps) screw_post_2d(p);
        translate([0, 0, guide_z]) linear_extrude(H - wall - guide_z + eps) hull() {
            screw_post_2d(p);
            translate([p[0] - screw_post_d/2, sign(p[1]) * (slot_w/2 + guide_wall/2) - (p[1] > 0 ? 0 : eps)])
                square([screw_post_d, eps]);
        }
    }
}

module screw_inserts() {   // insert holes with a small entry chamfer
    for (p = screw_pos) translate([p[0], p[1], lid_t + screw_pad + screw_gap - eps]) {
        cylinder(d = insert_d, h = insert_depth, $fn = 32);
        cylinder(d1 = insert_d + 1, d2 = insert_d, h = 0.5, $fn = 32);
    }
}

module screw_pads() {   // stays inside the lid rim's outline so it clears the body wall
    translate([0, 0, lid_t - eps]) linear_extrude(screw_pad + eps) intersection() {
        outline(wall + fit);
        for (p = screw_pos) screw_post_2d(p);
    }
}

module screw_holes() {  // clearance hole + countersink from below, head sits 0.2 below the surface
    cs = (screw_head_d - screw_clear) / 2;
    for (p = screw_pos) translate([p[0], p[1], -eps]) {
        cylinder(d = screw_clear, h = lid_t + screw_pad + 1, $fn = 24);
        cylinder(d = screw_head_d, h = 0.2 + eps, $fn = 32);
        translate([0, 0, 0.2]) cylinder(d1 = screw_head_d, d2 = screw_clear, h = cs, $fn = 32);
    }
}

// ---------------- snap fit ----------------
snap_tot = snap_catch + snap_flat + snap_lead;
snap_z0  = lid_t + snap_z - snap_tot/2;      // bump bottom

// snaps as [x, y, end]: end = 0: long wall, centre x, side y (+-1); end = 1: short end wall at side x (+-1)
snaps = concat(
    [for (x = snap_x, m = [-1, 1], sy = [-1, 1]) [m * x, sy, 0]],
    snap_ends ? [for (m = [-1, 1]) [m, 0, 1]] : []);

// window selecting one snap's stretch of the outline ring, widened by e at both ends
module snap_window(s, e = 0) {
    if (s[2] == 0)
        translate([s[0] - snap_len/2 - e, s[1] > 0 ? 0 : -max_d]) square([snap_len + 2*e, max_d]);
    else
        translate([s[0] > 0 ? 0 : -body_l, -snap_end_len/2 - e]) square([body_l, snap_end_len + 2*e]);
}

// strip of the body's inner wall face at one snap, standing out (inwards) by p
module snap_sliver(s, p) {
    intersection() {
        snap_window(s);
        difference() { outline(wall - 0.3); outline(wall + p); }
    }
}

// low rim wall on the lid along the body's inner wall: locates the lid and carries the snap grooves;
// open at the ESP's USB end (receptacle and hold-down block sit right at the back wall there)
module lid_rim() {
    rim_h = snap_z0 + snap_tot + rim_extra - lid_t;
    translate([0, 0, lid_t - eps]) linear_extrude(rim_h + eps) difference() {
        outline(wall + fit);
        outline(wall + fit + rim_t);
        esp_frame() translate([-usb_l - 2, -esp_w/2 - 1.3]) square([usb_l + 2 + max_d, esp_w + 2.6]);
        if (screw) for (p = screw_pos) offset(r = 0.3) screw_post_2d(p);
    }
}

module snap_bumps() {   // on the body's inner wall face; lead-in ramp at the bottom, catch at the top
    for (s = snaps) hull() {
        translate([0, 0, snap_z0]) linear_extrude(eps) snap_sliver(s, 0.01);
        translate([0, 0, snap_z0 + snap_lead]) linear_extrude(snap_flat) snap_sliver(s, snap_h);
        translate([0, 0, snap_z0 + snap_tot - eps]) linear_extrude(eps) snap_sliver(s, 0.01);
    }
}

module snap_grooves() {   // in the lid rim's outer face
    for (s = snaps)
        translate([0, 0, snap_z0 - 0.2]) linear_extrude(snap_tot + 0.4)
            intersection() {
                snap_window(s, 0.5);
                difference() { outline(wall + fit - 0.5); outline(wall + fit + groove_d); }
            }
}

// ---------------- lid ----------------
module lid() {
    difference() {
        union() {
            linear_extrude(lid_t) outline();
            lid_rim();
            if (screw) screw_pads();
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
                linear_extrude(esp_raise + 2.0) difference() {
                    esp_frame() translate([-esp_l - 1.3, -esp_w/2 - 1.3]) square([esp_l + 1.3, esp_w + 2.6]);
                    esp_frame() translate([-esp_l - 0.3, -esp_w/2 - 0.3]) square([esp_l + 2, esp_w + 0.6]);
                }
                // support pad under the PCB
                // with grooves along both long edges for the pin rows' solder joints
                esp_frame() difference() {
                    translate([-esp_l, -esp_w/2, 0]) cube([esp_l, esp_w, esp_raise - esp_tape + eps]);
                    for (s = [-1, 1])
                        translate([-esp_l - 1, s > 0 ? esp_w/2 - esp_solder_w : -esp_w/2 - 1, -eps])
                            cube([esp_l + 2, esp_solder_w + 1, esp_raise + 1]);
                }
            }
        }
        if (snap) snap_grooves();
        if (screw) screw_holes();
        // small rubber-foot recesses (ends + front/back of the bulge)
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * (body_l/2 - 10), sy * (body_d/2 - 10), -eps]) cylinder(d = foot_d + foot_tol, h = foot_depth);
        if (bulge_d > body_d + 10)
            for (sy = [-1, 1]) translate([0, sy * (bulge_d/2 - 9), -eps]) cylinder(d = foot_d + foot_tol, h = foot_depth);
    }
}

// ---------------- fuzzy skin modifier ----------------
// shell around the body's outer surface (following the top chamfer), fuzzy_in deep into the wall,
// so only the outside gets fuzzy skin: not the inner wall face the lid rim slides into,
// and not the USB notch the lid tongue fills
module fuzzy_mod() {
    difference() {
        translate([0, 0, lid_t + eps]) linear_extrude(body_h - 2*eps) outline(-1);
        translate([0, 0, lid_t - 1]) hull() {
            linear_extrude(1 + body_h - top_chamfer) outline(fuzzy_in);
            linear_extrude(1 + body_h - fuzzy_in) outline(top_chamfer + fuzzy_in);
        }
        esp_frame() translate([-usb_l, -(usb_w + 2.8)/2 - fuzzy_usb_m, 0])
            cube([usb_l + max_d, usb_w + 2.8 + 2*fuzzy_usb_m, usb_cz + (usb_h + 3.0)/2 + fuzzy_usb_m]);
    }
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
} else if (part == "fuzzy") {
    // modifier at the body's position in the "print" layout
    translate([0, -max_d/2 - 5, H]) rotate([180, 0, 0]) fuzzy_mod();
} else {
    body();
    lid();
}
