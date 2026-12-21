#!/usr/bin/env bash
# SPDX-License-Identifier: CC0-1.0
# Exports the stand:
#   stand/stand.3mf  part = "3mf" with --enable=lazy-union (body, lid and their fuzzy skin modifiers as
#                    separate objects), then each part + its modifier joined into one object (assemble_3mf.py)
# In OrcaSlicer: set the second part of each object to type "Modifier" with fuzzy skin off,
# turn fuzzy skin on for both objects.
set -euo pipefail
cd "$(dirname "$0")"

openscad -q --enable=lazy-union -D 'part="3mf"' -o stand/stand.3mf stand/stand.scad
python3 tools/assemble_3mf.py stand/stand.3mf
python3 tools/check_3mf.py stand/stand.3mf
