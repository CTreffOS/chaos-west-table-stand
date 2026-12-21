// SPDX-License-Identifier: CC0-1.0

// "3mf": only for build.sh (needs --enable=lazy-union, otherwise the modifiers fill the parts)
part = "assembly"; // [assembly, body, lid]

/* [Acrylic plate] */
plate_t_min = 2.65;   // thinnest plate that must still sit without play
plate_t_max = 3.0;    // thickest plate that must still go in
plate_w     = 200;    // plate width (slot length = plate_w + tolerance)
slot_depth  = 17;     // how deep the plate sits in the stand (LED ridge height follows; max ~17.7)
led_gap     = 1.0;    // gap between LED top and plate edge
// clamp ribs alternate between the slot walls, bending the plate into a slight wave
rib_count   = 5;      // ribs in total, alternating sides (0 = none, otherwise at least 3)
rib_preload = 0.3;    // how far the thinnest plate is bent at each rib
rib_clear   = 0;      // gap between the thickest plate and the opposite wall at a rib (negative = squeeze)
rib_flat    = 1.0;    // width of the rib's flat contact face along the slot
rib_w       = 2.0;    // rib base width along the slot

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
body_h      = 22;     // height above the lid plate (total height H = lid_t + body_h)
corner_r    = 5;
top_chamfer = 1.5;
wall        = 2.0;
lid_t       = 2.0;
// the body's wall reaches down to the table and hides the lid plate: at the bottom it is skirt_t
// thick, its inner face runs up at a slant to a flat seat at seat_z where it rests on the lid
skirt_t     = 0.8;    // body wall thickness at the table
seat_z      = 1.0;    // height of the seat (the lid plate is this thick under the body wall)
seat_w      = 0.6;    // width of the seat
seat_gap    = 0.1;    // gap between the slanted faces of body and lid (only the seat bears)
// pry slots under the snaps, hidden under the stand: at the slots the body's slanted skirt face runs
// on up to the inner wall face, and the lid steps back from it to a hook with a notch above. A flat
// screwdriver pushed up along the body's slanted face catches the hook's edge with its tip; pressing
// the handle outwards then levers on the body's slanted face: the body goes up, the hook pulls the
// lid down.
pry_w       = 10;     // slot length along the wall
pry_open    = 3.2;    // slot width at the table (from the hook's face to the body's skirt)
pry_hook    = 1.0;    // hook height (its top edge is what the screwdriver tip catches)
pry_notch   = 2.0;    // notch depth behind the hook's edge (room for the tip); its floor rises inwards
pry_roof    = 1.6;    // the slot's roof lies this much above lid_t, from the notch out to the body
pry_boss    = 3.0;    // the lid is this much thicker above the slot (inside the stand)
fit         = 0.05;   // clearance between lid rim and body wall (slide fit)
foot_d      = 8;      // rubber foot diameter
foot_tol    = 0.5;    // extra diameter of the foot recesses in the lid
foot_depth  = 0.8;    // depth of the foot recesses
guide_wall  = 1.6;    // walls around the slot

snap        = true;
snap_x      = [55];   // snaps at x = +-each value on the front and back walls
snap_len    = 21;     // bump length along the wall
snap_h      = 0.7;    // bump height out of the body's inner wall face (interference = snap_h - fit)
rim_t       = 1.2;    // thickness of the lid's rim wall carrying the snap grooves
rim_extra   = 6.5;    // rim height above the top of the snaps
snap_z      = 6.0;    // bump centre above the lid plate (the grooves clear the pry slot reinforcement)
snap_catch  = 0.6;    // upper ramp height of the body's bump (steep: holds, opens with a firm pull)
snap_flat   = 0.8;
snap_lead   = 1.6;    // lower ramp height of the body's bump (lead-in when pressing the body on)
snap_preload = 0.2;   // lid groove sits this much lower than the bump's catch: pulls the body down onto the lid
snap_clear  = 0.15;   // gap between the bump's lead-in ramp and the groove's lower flank (vertical)
groove_d    = 0.7;    // groove depth into the lid rim's outer face

/* [Fuzzy skin (3MF export)] */
fuzzy_skin_t = 0.6;   // visible outer skin left out of the modifiers (gets fuzzy skin in the slicer)


$fn = 48;
eps = 0.01;

// ---------------- derived ----------------
H          = lid_t + body_h;              // total height, z=0 = table
rib_h      = (plate_t_max - plate_t_min) + rib_clear + rib_preload;  // how far each rib reaches into the slot
slot_w     = plate_t_max + rib_h + rib_clear;  // plate bend at a rib: plate_t + rib_h - plate_t_max - rib_clear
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
pry_run    = (wall - seat_w - skirt_t) / seat_z;   // the skirt's slanted face: inwards per mm of height
pry_top    = (wall - skirt_t) / pry_run;           // ... reaches the inner wall face at this height
pry_xh     = wall - skirt_t - pry_open;            // the pry slot hook's face (x as in wall_prism)
snap_tot   = snap_catch + snap_flat + snap_lead;
snap_z0    = lid_t + snap_z - snap_tot/2;          // bump bottom
rim_top    = snap_z0 + snap_tot + rim_extra;       // top of the lid's rim
max_d      = max(body_d, bulge_d);

esp_outer  = max_d/2;
esp_back   = max(body_d/2, (bulge_d/2) * sqrt(1 - pow((esp_w/2 + 1.3)/(bulge_l/2), 2)));
esp_y1     = esp_back - wall - 0.2;               // PCB edge (USB end), global Y
esp_y0     = esp_y1 - esp_l;                      // antenna end, global Y
esp_z      = lid_t + esp_raise;                   // PCB bottom
usb_h      = esp_stack - esp_pcb_t;               // receptacle height above PCB
usb_cz     = esp_z + esp_pcb_t + usb_h/2;

if (snap) assert(snap_z0 > lid_t + 0.3 && snap_z0 + snap_tot + 0.2 < H - wall, "snaps don't fit the wall height");
assert(rib_count == 0 || rib_count >= 3, "rib_count must be 0 or at least 3: with 1-2 ribs the plate just turns instead of bending");
assert(rib_h > 0, "rib_clear too negative: ribs vanish");
assert(rib_flat < rib_w, "rib_flat must be smaller than rib_w");
assert(pry_top <= lid_t + 1e-6, "pry slot runs up past the lid plate: make the skirt slant steeper");
assert(pry_hook + 0.5 * pry_notch < lid_t + pry_roof/2 - 0.3, "pry_hook too high: the notch needs room above it");
assert(pry_roof < pry_boss - 1.0, "pry_boss too thin above the pry slot's roof");
if (snap) assert(snap_z0 - snap_clear > lid_t + pry_boss + 1.0, "snaps too low: the rim must flex above the pry slot reinforcement");
assert(slot_l < inner_l,"plate wider than the stand interior: increase body_l");
assert(led_end_x + 0.5 < stop_x, "outermost LEDs sit under the plate end-stops: reduce led_pitch or stop_len");
assert(ridge_l < inner_l - 2, "LED ridge longer than the stand interior: increase body_l");
assert(led_w/2 + press_clear < (slot_w + 2*guide_wall)/2, "press-down strips don't reach the slot guide walls");
assert(ridge_w/2 - led_w/2 - 2*press_clear >= 1, "press-down strips too thin: strip too narrow for led_w");
assert(groove_d <= rim_t - 0.4, "snap grooves too deep for the lid rim: reduce groove_d or increase rim_t");
assert(snap_h - fit < groove_d, "snap bumps deeper than the grooves: reduce snap_h");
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

module shell_solid(h, ch = 0, inset = 0) {   // footprint extruded, with chamfered top edge
    hull() {
        linear_extrude(h - ch) outline(inset);
        if (ch > 0) linear_extrude(h) outline(ch + inset);
    }
}

// ---------------- body ----------------
module body() {
    union() { body_main(); slot_ribs(); }
}

// vertical clamp ribs (trapezoid with a flat contact face), alternating between the slot walls; tapered off at the top for an easy start
module slot_ribs() {
    if (rib_count > 0) {
        span = 2*stop_x - 20;
        for (i = [0 : rib_count - 1]) {
            x = -span/2 + i * span / (rib_count - 1);
            s = i % 2 == 0 ? -1 : 1;
            translate([x, s * slot_w/2, 0]) mirror([0, s > 0 ? 1 : 0, 0]) hull() {
                translate([0, 0, plate_bot])
                    linear_extrude(H - 1.0 - 2 - plate_bot) rib_profile(rib_h);
                translate([0, 0, H - 1.0 - eps]) linear_extrude(eps) rib_profile(eps);
            }
        }
    }
}

module rib_profile(p) {   // wall face at y = 0, rib points to +y (into the slot)
    polygon([[-rib_w/2, -0.3], [rib_w/2, -0.3], [rib_w/2, 0], [rib_flat/2, p], [-rib_flat/2, p], [-rib_w/2, 0]]);
}

module body_main() {
    difference() {
        union() {
            // shell
            difference() {
                shell_solid(H, top_chamfer);
                translate([0, 0, seat_z - eps]) linear_extrude(H - wall - seat_z + eps) outline(wall);
                // slanted inner face of the skirt below the seat
                hull() {
                    translate([0, 0, -eps]) linear_extrude(eps) outline(skirt_t);
                    translate([0, 0, seat_z - eps]) linear_extrude(eps) outline(wall - seat_w);
                }
            }
            snap_bumps();
            // slot guide walls, hanging from the top down to just above the LEDs
            gz = led_top + 0.4;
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
        // the slot itself
        translate([-slot_l/2, -slot_w/2, plate_bot]) cube([slot_l, slot_w, H]);
        // light window below the plate (between end-stops)
        translate([-stop_x, -slot_w/2, ridge_top - 1]) cube([2*stop_x, slot_w, plate_bot]);
        // slot entry chamfer
        translate([0, 0, H]) hull() {
            translate([0, 0, -1.0]) cube([slot_l, slot_w, eps], center = true);
            cube([slot_l + 2, slot_w + 2, eps], center = true);
        }
        // pry slots under the snaps: the skirt's slanted face continues up to the inner wall face
        at_snaps() wall_prism(pry_w,
            [[-1, seat_z - eps], [seat_w + eps * pry_run, seat_z - eps], [0, pry_top], [-1, pry_top]]);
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
// for each snap (if any): sets $sx (snap centre x) and $sy (side: front -1, back +1)
module at_snaps() {
    if (snap) for (x = snap_x, m = [-1, 1], sy = [-1, 1]) let($sx = m * x, $sy = sy) children();
}

// convex profile along the wall at the snap ($sx, $sy), l long: points [x, z] with x measured outwards
// from the body's inner wall face (works on straight stretches of the wall)
module wall_prism(l, pts) {
    hull() for (p = pts) translate([0, 0, p[1]]) linear_extrude(eps) intersection() {
        translate([$sx - l/2, $sy > 0 ? 0 : -max_d]) square([l, max_d]);
        difference() { outline(wall - p[0] - eps); outline(wall - p[0]); }
    }
}

// low rim wall on the lid along the body's inner wall: locates the lid and carries the snap grooves;
// open at the ESP's USB end (receptacle and hold-down block sit right at the back wall there)
module lid_rim() {
    translate([0, 0, lid_t - eps]) linear_extrude(rim_top - lid_t + eps) difference() {
        outline(wall + fit);
        outline(wall + fit + rim_t);
        esp_frame() translate([-usb_l - 2, -esp_w/2 - 1.3]) square([usb_l + 2 + max_d, esp_w + 2.6]);
    }
}

module snap_bumps() {   // on the body's inner wall face; lead-in ramp at the bottom, catch at the top
    at_snaps() wall_prism(snap_len, [[0.3, snap_z0], [0, snap_z0], [-snap_h, snap_z0 + snap_lead],
        [-snap_h, snap_z0 + snap_lead + snap_flat], [0, snap_z0 + snap_tot - eps], [0.3, snap_z0 + snap_tot - eps]]);
}

// in the lid rim's outer face, shaped like the body's bump (chamfered flanks, no hard edges) but
// snap_preload lower: the bump's catch bears on the upper flank and pulls the body onto the lid
module snap_grooves() {
    qd = fit + groove_d;                                  // groove bottom, from the body's wall face
    zt = snap_z0 + snap_tot - snap_preload;               // upper flank meets the wall face here
    z1 = zt - qd * snap_catch / snap_h;                   // ... and the groove bottom here
    zb = snap_z0 - snap_clear;                            // lower flank meets the wall face here
    z2 = zb + qd * snap_lead / snap_h;                    // ... and the groove bottom here
    assert(z2 < z1, "snap groove flanks cross: reduce snap_preload, snap_clear or groove_d");
    at_snaps() wall_prism(snap_len + 1, [[0.5 - fit, zb], [0, zb], [-qd, z2], [-qd, z1], [0, zt - eps], [0.5 - fit, zt - eps]]);
}

// ---------------- lid ----------------
module lid() {
    difference() {
        union() {
            // plate: thinner and slanted at the edge under the body's skirt and seat
            hull() {
                linear_extrude(eps) outline(skirt_t + seat_gap);
                translate([0, 0, seat_z - eps]) linear_extrude(eps) outline(wall - seat_w + seat_gap);
            }
            translate([0, 0, seat_z - eps]) linear_extrude(lid_t - seat_z + eps) outline(wall + fit);
            lid_rim();
            // thicker lid above the pry slots, out to the rim's outer face: the rim stands on it there
            at_snaps() let (x0 = pry_xh - pry_notch - 1.5)   // 1.5 mm beyond the notch
                wall_prism(pry_w + 3, [[x0, lid_t - eps], [-fit, lid_t - eps], [-fit, lid_t + pry_boss], [x0, lid_t + pry_boss]]);
            // LED ridge with side rails that centre the strip
            translate([-ridge_l/2, -ridge_w/2 - 1.2, lid_t - eps]) difference() {
                cube([ridge_l, ridge_w + 2.4, ridge_top - lid_t + 1.0]);
                translate([-1, 1.2, ridge_top - lid_t]) cube([ridge_l + 2, ridge_w, 5]);
            }
            // tongue filling the bottom of the body's USB notch, from the table up
            linear_extrude(lid_t + usb_fill) usb_tongue_2d();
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
        snap_grooves();
        // pry slots: pry_open wide at the table up to the hook's edge, a notch behind it (floor rising
        // inwards) up to lid_t + pry_roof/2, the roof slanting up to lid_t + pry_roof and running flat
        // to the body
        at_snaps() let (xh = pry_xh, xn = xh - pry_notch) {   // hook face, back of the notch
            wall_prism(pry_w, [[xh, -1], [3, -1], [3, pry_hook], [xh, pry_hook]]);
            wall_prism(pry_w, [[xh, pry_hook], [3, pry_hook], [3, lid_t + pry_roof], [xn + pry_roof/2, lid_t + pry_roof],
                               [xn, lid_t + pry_roof/2], [xn, pry_hook + 0.5 * pry_notch]]);
        }
        // small rubber-foot recesses (ends + front/back of the bulge)
        for (sx = [-1, 1], sy = [-1, 1])
            translate([sx * (body_l/2 - 10), sy * (body_d/2 - 10), -eps]) cylinder(d = foot_d + foot_tol, h = foot_depth);
        if (bulge_d > body_d + 10)
            for (sy = [-1, 1]) translate([0, sy * (bulge_d/2 - 9), -eps]) cylinder(d = foot_d + foot_tol, h = foot_depth);
    }
}

module usb_tongue_2d() {   // the lid's tongue in the body's USB notch (footprint)
    intersection() {
        difference() { outline(); outline(wall); }
        esp_frame() translate([-1, -(usb_w + 0.8)/2 + fit]) square([esp_outer - esp_y1 + 2, usb_w + 0.8 - 2*fit]);
    }
}

// ---------------- fuzzy skin modifiers ----------------
// Each part minus its visible outer skin (fuzzy_skin_t), in assembly coordinates. In the slicer
// they become modifiers with fuzzy skin off while the parts themselves get fuzzy skin: only the
// visible outer surface turns fuzzy, not the islands inside the body (slot guides, press
// strips, ESP posts, USB hold-down), the snap bumps, the skirt's slanted inner face or the
// USB notch with its outside chamfer. Of the lid only the tongue's outer face shows (in the
// USB notch); the rest of the lid is hidden under the body and covered completely.
module body_fuzzy_modifier() {
    shell_solid(H, top_chamfer, fuzzy_skin_t);
    usb_fuzzy_block();
}

module lid_fuzzy_modifier() {
    lid_top = max(rim_top, ridge_top + 1.0, lid_t + esp_raise + 2.0);
    tongue_w = usb_w + 0.8 - 2*fit;
    difference() {
        union() {
            linear_extrude(lid_top) outline(skirt_t + seat_gap);
            linear_extrude(lid_t + usb_fill) usb_tongue_2d();
        }
        // the tongue's outer face, left to fuzzy skin (0.5 mm short of its sides, which fit the notch)
        translate([0, 0, -1]) linear_extrude(lid_t + usb_fill + 2) intersection() {
            difference() { outline(-1); outline(fuzzy_skin_t); }
            esp_frame() translate([-1, -tongue_w/2 + 0.5]) square([esp_outer - esp_y1 + 2, tongue_w - 1]);
        }
    }
}

// across the back wall at the USB notch, reaching 1 mm outside: the notch's side faces (they fit
// the lid's tongue) and the outside chamfer for plug overmolds
module usb_fuzzy_block() {
    zc = usb_cz - (usb_h + 3.0)/2;   // bottom of the outside chamfer
    bw = usb_w + 2.8 + 1;            // outside chamfer width plus margin
    esp_frame() {
        translate([-1, -(usb_w + 0.8)/2 - 0.5, 0]) cube([esp_outer - esp_y1 + 2, usb_w + 0.8 + 1, zc]);
        translate([-1, -bw/2, zc - 0.5]) cube([esp_outer - esp_y1 + 2, bw, usb_cz + (usb_h + 3.0)/2 + 1 - zc]);
    }
}

// ---------------- output ----------------
if (part == "body") {
    // print orientation: top face down
    translate([0, 0, H]) rotate([180, 0, 0]) body();
} else if (part == "lid") {
    lid();
} else if (part == "3mf") {
    // four top-level objects for the 3MF export with --enable=lazy-union (order matters for
    // tools/assemble_3mf.py): body, its fuzzy skin modifier, lid, its fuzzy skin modifier
    translate([0, -max_d/2 - 5, H]) rotate([180, 0, 0]) body();
    translate([0, -max_d/2 - 5, H]) rotate([180, 0, 0]) body_fuzzy_modifier();
    translate([0, max_d/2 + 5, 0]) lid();
    translate([0, max_d/2 + 5, 0]) lid_fuzzy_modifier();
} else {
    body();
    lid();
}
