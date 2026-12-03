# Completionist's Guide :: tools/wowdir.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org  help@batesai.org
"""Where the World of Warcraft folder is: $WOW_DIR, else the first usual place that holds a game version."""
import os
from pathlib import Path

CANDIDATES = ("/Applications/World of Warcraft", "/Volumes/EXTERNAL/Video Games/Mac/World of Warcraft")


def find(candidates=CANDIDATES, environ=os.environ):
    if environ.get("WOW_DIR"):
        return Path(environ["WOW_DIR"])
    for c in candidates:
        if any(Path(c).glob("_*_/Interface/AddOns")):
            return Path(c)
    return Path(candidates[-1])
