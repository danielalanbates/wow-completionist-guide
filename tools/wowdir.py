# Completionist's Guide :: tools/wowdir.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org  help@batesai.org
"""Where the World of Warcraft folder is: $WOW_DIR; else the first usual place that holds a game version AND the shared
game data ("Data": a version folder copied on its own cannot run); else the first that holds a game version."""
import glob
import os
from pathlib import Path

# an external drive is found by the folder layout, whatever the drive is called (no drive name belongs in git)
CANDIDATES = (os.path.expanduser("~/Applications"), "/Applications/World of Warcraft",
              *sorted(glob.glob("/Volumes/*/Video Games/Mac/World of Warcraft")))


def find(candidates=CANDIDATES, environ=os.environ):
    if environ.get("WOW_DIR"):
        return Path(environ["WOW_DIR"])
    holding = [Path(c) for c in candidates if any(Path(c).glob("_*_/Interface/AddOns"))]
    for c in holding:
        if (c / "Data").is_dir():
            return c
    return holding[0] if holding else Path(candidates[-1])
