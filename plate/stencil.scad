// SPDX-License-Identifier: CC0-1.0

part       = "a";     // [a, b, c, d]  which stencil to build
plate_w    = 200;     // acrylic plate width (= SVG page width)
plate_h    = 250;     // plate height at the peak (= SVG page height)

stiff       = part == "a" || part == "b";  // the large hexagon stencils get the stiffening below
T           = stiff ? 3.0 : 2.0;  // stencil thickness
roof_extra  = 12;     // stencil reaches this far (vertically) above the roof edges, clipped to the printed footprint
rib_gap     = 1.5;    // gap (vertical) between the roof edges and the stiffening rib on the plate side
plate_t     = 3.0;    // plate thickness and lig height
lip         = 2.0;    // lip wall thickness
clear       = 0.2;    // gap between lip and plate edge
label_depth = 0.6;    // label recessed this deep into the plate side
label_box   = 25.0;   // square label area in the bottom-left corner
logo_shift  = 1.5;    // move the logo this far down, towards the stand (bottom 17 mm of the plate sit in the slot)

label      = chr(ord(part) - 32);   
cutout_svg = str("logo-stencil-", part, ".svg");

roof_angle = 30;
side_h     = plate_h - plate_w/2 * tan(roof_angle);  // height of the outer sides

module house() {
  polygon([[0, 0], [plate_w, 0], [plate_w, side_h], [plate_w/2, plate_h], [0, side_h]]);
}

// band above the roof edges, from d1 to d2 above them, kept inside the footprint (x within the plate, y <= peak)
module roof_band(d1, d2) {
  intersection() {
    difference() { translate([0, d2]) house(); translate([0, d1]) house(); }
    translate([0, side_h]) square([plate_w, plate_h - side_h]);
  }
}

// stiffening over the roof: the stencil continues past the roof edges, with a rib beside the plate
module roof_stiffener() {
  linear_extrude(T) roof_band(-0.01, roof_extra);
  linear_extrude(T + plate_t) roof_band(rib_gap, roof_extra);
}

module lips() {
  c = clear; l = lip; h = T + plate_t;
  translate([-c - l, -c - l]) cube([plate_w + 2*(c + l), l, h]);  // bottom
  translate([-c - l, -c - l]) cube([l, side_h + c + l, h]);       // left
  translate([plate_w + c, -c - l]) cube([l, side_h + c + l, h]);  // right
  // fill the clearance
  translate([-c, -c]) cube([plate_w + 2*c, c, T]);
  translate([-c, -c]) cube([c, side_h + c, T]);
  translate([plate_w, -c]) cube([c, side_h + c, T]);
}

difference() {
  union() {
    linear_extrude(T) difference() {
      house();
      translate([0, -logo_shift]) import(cutout_svg);
    }
    lips();
    if (stiff) roof_stiffener();
  }
  // label on the plate side
  translate([label_box/2, label_box/2, T - label_depth]) linear_extrude(label_depth + 1) {
    translate([0, 2]) text(label, size = 14, halign = "center", valign = "center",
                           font = "Liberation Sans:style=Bold");
  }
}
