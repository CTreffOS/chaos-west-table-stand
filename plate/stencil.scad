part       = "a";     // [a, b, c, d]  which stencil to build
plate_w    = 200;     // acrylic plate width (= SVG page width)
plate_h    = 250;     // plate height at the peak (= SVG page height)

T           = 2.0;    // stencil thickness
plate_t     = 3.0;    // plate thickness and lig height
lip         = 2.0;    // lip wall thickness
clear       = 0.2;    // gap between lip and plate edge
label_depth = 0.6;    // label recessed this deep into the plate side
label_box   = 25.0;   // square label area in the bottom-left corner

label      = chr(ord(part) - 32);   
cutout_svg = str("logo-stencil-", part, ".svg");

roof_angle = 30;
side_h     = plate_h - plate_w/2 * tan(roof_angle);  // height of the outer sides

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
      polygon([[0, 0], [plate_w, 0], [plate_w, side_h], [plate_w/2, plate_h], [0, side_h]]);
      import(cutout_svg);
    }
    lips();
  }
  // label on the plate side
  translate([label_box/2, label_box/2, T - label_depth]) linear_extrude(label_depth + 1) {
    translate([0, 2]) text(label, size = 14, halign = "center", valign = "center",
                           font = "Liberation Sans:style=Bold");
  }
}
