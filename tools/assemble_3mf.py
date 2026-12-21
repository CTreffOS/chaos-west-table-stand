#!/usr/bin/env python3
# SPDX-License-Identifier: CC0-1.0
"""Turns OpenSCAD's flat 3MF of the stand (four objects: body, its fuzzy skin modifier,
lid, its fuzzy skin modifier) into two build items, each an assembly of part + modifier
(3MF <components>). OrcaSlicer loads each assembly as one object with two parts, so only
the modifier parts' type has to be switched. Replaces the file (written to a temporary
file next to it first); on any error the original is left untouched.

  assemble_3mf.py <3mf>
"""
import os
import re
import sys
import tempfile
import uuid
import zipfile

MODEL = "3D/3dmodel.model"
ASSEMBLIES = ["body", "lid"]   # OpenSCAD's output order: part, its modifier, next part, ...


def uid():
    return f'p:UUID="{uuid.uuid4()}"'


def sub_once(pattern, repl, text, flags=0):   # re.sub that must match exactly once
    text, n = re.subn(pattern, repl, text, flags=flags)
    if n != 1:
        sys.exit(f"ERROR: {pattern!r} matched {n} times instead of once")
    return text


def assemble(xml):
    ids = re.findall(r'<object id="(\d+)"', xml)
    if len(ids) != 2 * len(ASSEMBLIES):
        sys.exit(f"ERROR: expected {2 * len(ASSEMBLIES)} objects, found {len(ids)}")
    next_id = max(int(i) for i in ids) + 1
    objects, items = "", ""
    for k, name in enumerate(ASSEMBLIES):
        part, mod = ids[2*k], ids[2*k + 1]
        for i, n in ((part, name), (mod, name + " fuzzy skin modifier")):
            xml = sub_once(rf'(<object id="{i}" name=")[^"]*"', rf'\g<1>{n}"', xml)
        objects += (f'<object id="{next_id}" name="{name}" type="model" {uid()}>'
                    f'<components>'
                    f'<component objectid="{part}" {uid()}/>'
                    f'<component objectid="{mod}" {uid()}/>'
                    f'</components>'
                    f'</object>\n')
        items += f'<item objectid="{next_id}" partnumber="{name}" {uid()}/>\n'
        next_id += 1
    xml = sub_once(r'(\s*</resources>)', lambda m: "\n" + objects + m.group(1), xml)
    # build: the assemblies replace the separate items
    return sub_once(r'(<build[^>]*>).*?(</build>)', lambda m: m.group(1) + "\n" + items + m.group(2),
                    xml, flags=re.S)


def main():
    if len(sys.argv) != 2:
        sys.exit(__doc__)
    path = sys.argv[1]
    with zipfile.ZipFile(path) as z:
        entries = [(i, z.read(i.filename)) for i in z.infolist()]
    entries = [(i, assemble(d.decode("utf-8")).encode("utf-8") if i.filename == MODEL else d)
               for i, d in entries]
    fd, tmp = tempfile.mkstemp(dir=os.path.dirname(os.path.abspath(path)), suffix=".3mf")
    try:
        with os.fdopen(fd, "wb") as f, zipfile.ZipFile(f, "w", zipfile.ZIP_DEFLATED) as z:
            for info, data in entries:
                z.writestr(info, data)
        os.replace(tmp, path)
    except BaseException:
        os.unlink(tmp)
        raise


if __name__ == "__main__":
    main()
