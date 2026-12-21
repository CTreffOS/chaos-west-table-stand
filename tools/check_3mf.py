#!/usr/bin/env python3
# SPDX-License-Identifier: CC0-1.0
"""Checks the stand's 3MF after assemble_3mf.py: two build items (body, lid), each an
assembly of the part + its fuzzy skin modifier (3MF components). Prints each part's
bounding box and checks that each modifier lies within its part; only on one side in y
(the USB side) it may reach out over the notch by up to USB_OUT, by design.

  check_3mf.py <3mf>
"""
import sys
import xml.etree.ElementTree as ET
import zipfile

NS = "{http://schemas.microsoft.com/3dmanufacturing/core/2015/02}"
TOL = 0.01
USB_OUT = 1.0


def bbox(o):
    pts = [(float(v.get("x")), float(v.get("y")), float(v.get("z"))) for v in o.iter(NS + "vertex")]
    return [[min(p[i] for p in pts) for i in range(3)], [max(p[i] for p in pts) for i in range(3)]]


def check(name, part, mod):   # part, mod: bounding boxes
    (plo, phi), (mlo, mhi) = part, mod
    errors = []
    for i, a in enumerate("xyz"):
        out = sorted([plo[i] - mlo[i], mhi[i] - phi[i]])   # how far the modifier sticks out, per side
        if out[0] > TOL or out[1] > (USB_OUT if a == "y" else 0) + TOL:
            errors.append(f"{name}: modifier sticks out of the part along {a}")
        if mhi[i] - mlo[i] < 0.5 * (phi[i] - plo[i]):
            errors.append(f"{name}: modifier much smaller than the part along {a}")
    return errors


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    with zipfile.ZipFile(sys.argv[1]) as z:
        root = ET.fromstring(z.read("3D/3dmodel.model"))
    if any(e.get("transform") for e in root.iter() if e.tag in (NS + "item", NS + "component")):
        sys.exit("ERROR: transforms in the 3MF are not supported by this check")
    objs = {o.get("id"): o for o in root.iter(NS + "object")}

    errors = []
    items = [objs[i.get("objectid")] for i in root.iter(NS + "item")]
    for item in items:
        parts = [objs[c.get("objectid")] for c in item.iter(NS + "component")]
        print(item.get("name"))
        for p in parts:
            lo, hi = bbox(p)
            print(f"  {p.get('name')}: " + "  ".join(f"{a}=[{l:.2f}, {h:.2f}]" for a, l, h in zip("xyz", lo, hi)))
        if len(parts) == 2:
            errors += check(item.get("name"), bbox(parts[0]), bbox(parts[1]))
    if [len(list(i.iter(NS + "component"))) for i in items] != [2, 2]:
        errors.append("expected two items (body, lid), each an assembly of the part + its modifier")
    for e in errors:
        print("ERROR: " + e)
    sys.exit(1 if errors else 0)


if __name__ == "__main__":
    main()
