#!/usr/bin/env python3
# Completionist's Guide :: tools/test_publish.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org  help@batesai.org
"""Offline checks of tools/publish_curseforge.py: nothing is sent.  Run: python3 tools/test_publish.py"""
import sys
import tempfile
import zipfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import publish_curseforge as pc  # noqa: E402

failed = 0


def check(cond, name):
    global failed
    failed += not cond
    print("ok  " if cond else "FAIL", name)


def refuses(fn, word):
    try:
        fn()
    except SystemExit as e:
        return word in str(e)
    return False


def make(d, files):
    p = Path(d) / "x.zip"
    with zipfile.ZipFile(p, "w") as z:
        for n, text in files.items():
            z.writestr(n, text)
    return p


check([pc.version_name(i) for i in (16001, 11509, 20506, 50504, 120105)] == ["1.60.1", "1.15.9", "2.5.6", "5.5.4", "12.1.5"], "interface -> version name")
check([pc.release_type(v) for v in ("2.0.0", "2.0.0-beta1", "2.0.0-alpha", "2.0.0-dev.abc")] == ["release", "beta", "alpha", "alpha"], "release type")
with tempfile.TemporaryDirectory() as d:
    good = make(d, {"CompletionRoute/CompletionRoute.toc": "## Interface: 120105, 120100\n## X-Curse-Project-ID: 77\n",
                    "CompletionRoute/CompletionRoute_Camelot.toc": "## Interface: 16001\n"})
    check(pc.check_zip(good) == ([16001, 120100, 120105], 77), "zip read: games and project")
    check(refuses(lambda: pc.check_zip(make(d, {"README.md": "x", "CompletionRoute/CompletionRoute.toc": ""})), "root"), "a file at the zip root is refused")
    check(refuses(lambda: pc.check_zip(make(d, {"Other/Other.toc": ""})), "lacks"), "a zip without the add-on TOC is refused")
    log = Path(d) / "CHANGELOG.md"
    log.write_text("# Changes\n\n## 2\n- new\n\n## 1\n- old\n")
    check(pc.changelog(log) == "## 2\n- new\n", "only the newest changelog section is sent")
    body, ctype = pc.multipart({"releaseType": "beta"}, good)
    check(b'name="metadata"' in body and b'name="file"' in body and "boundary=" in ctype, "upload body")
listing = [{"id": 1, "name": "1.60.1"}, {"id": 2, "name": "12.1.5"}]
check(pc.version_ids(["12.1.5", "1.60.1"], listing) == [2, 1], "version ids")
check(refuses(lambda: pc.version_ids(["1.60.1", "9.9.9"], listing), "9.9.9"), "an unknown game version stops the upload")
print(f"{failed} failed")
sys.exit(1 if failed else 0)
