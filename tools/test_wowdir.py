#!/usr/bin/env python3
# Completionist's Guide :: tools/test_wowdir.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org  help@batesai.org
"""Checks of tools/wowdir.py on temporary folders.  Run: python3 tools/test_wowdir.py"""
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import wowdir  # noqa: E402

failed = 0


def check(cond, name):
    global failed
    failed += not cond
    print("ok  " if cond else "FAIL", name)


with tempfile.TemporaryDirectory() as d:
    first, second = Path(d) / "internal", Path(d) / "external"
    (second / "_forever_" / "Interface" / "AddOns").mkdir(parents=True)
    both = (str(first), str(second))
    check(wowdir.find(both, {}) == second, "the folder that holds a game version")
    first.mkdir()
    check(wowdir.find(both, {}) == second, "an empty first folder (a move not finished) is passed over")
    (first / "_retail_" / "Interface" / "AddOns").mkdir(parents=True)
    check(wowdir.find(both, {}) == first, "the first usual place wins once the game is there")
    check(wowdir.find(both, {"WOW_DIR": "/x"}) == Path("/x"), "WOW_DIR overrides")
    (second / "Data").mkdir()
    check(wowdir.find(both, {}) == second, "a version copied without the game data does not win over the whole game")
    (first / "Data").mkdir()
    check(wowdir.find(both, {}) == first, "...until it has the data too")
print(f"{failed} failed")
sys.exit(1 if failed else 0)
