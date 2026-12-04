#!/usr/bin/env python3
# Completionist's Guide :: tools/publish_curseforge.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org  help@batesai.org
"""Send a build made by tools/package_release.py to CurseForge (docs/DISTRIBUTION.md).  Run on the owner's Mac or Muse computer.

    python3 tools/publish_curseforge.py dist/2.0.0-beta1                  dry run: check the zip, show what would be sent
    python3 tools/publish_curseforge.py dist/2.0.0-beta1 --write          upload

Needs, only for --write: the project number (## X-Curse-Project-ID in CompletionRoute.toc, or --project) and an upload
token (CF_API_TOKEN, or the gitignored file tools/.curseforge_token).  The token is never printed or put in a URL.
The text of the upload is the first section of CHANGELOG.md.
"""
import argparse
import json
import os
import re
import sys
import urllib.error
import urllib.request
import uuid
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ADDON = "CompletionRoute"
API = "https://wow.curseforge.com/api"
MAX_BYTES = 2 * 1024 ** 3


def version_name(interface):
    """TOC interface number -> the game version name CurseForge uses: 16001 -> 1.60.1, 120105 -> 12.1.5."""
    n = int(interface)
    return f"{n // 10000}.{n // 100 % 100}.{n % 100}"


def check_zip(path):
    """CurseForge's processor rules for WoW zips -> (interface numbers, project number or None)."""
    if path.stat().st_size >= MAX_BYTES:
        raise SystemExit("zip is 2 GB or more")
    with zipfile.ZipFile(path) as z:
        names = z.namelist()
        if any("/" not in n for n in names):
            raise SystemExit("zip has files at its root: everything must be inside the add-on folder")
        if f"{ADDON}/{ADDON}.toc" not in names:
            raise SystemExit(f"zip lacks {ADDON}/{ADDON}.toc")
        interfaces, project = set(), None
        for n in names:
            if re.fullmatch(rf"{ADDON}/{ADDON}(_[A-Za-z]+)?\.toc", n):
                text = z.read(n).decode("utf-8-sig")
                line = re.search(r"^## Interface:\s*(.+)$", text, re.M)
                if line:
                    interfaces.update(int(v) for v in line.group(1).split(",") if v.strip())
                pid = re.search(r"^## X-Curse-Project-ID:\s*(\d+)", text, re.M)
                if n == f"{ADDON}/{ADDON}.toc" and pid and int(pid.group(1)) > 0:
                    project = int(pid.group(1))
    return sorted(interfaces), project


def changelog(path=ROOT / "CHANGELOG.md"):
    parts = re.split(r"^## ", path.read_text(encoding="utf-8"), flags=re.M)
    if len(parts) < 2 or not parts[1].strip():
        raise SystemExit("CHANGELOG.md has no section")
    return "## " + parts[1].strip() + "\n"


def release_type(version):
    v = version.lower()
    return "alpha" if "alpha" in v or "-dev" in v else "beta" if "beta" in v else "release"


def version_ids(names, listing):
    """names -> CurseForge ids; every name must be known, so a game is never silently left out."""
    found, missing = [], []
    for name in names:
        ids = [v["id"] for v in listing if v.get("name") == name]
        found += ids
        if not ids:
            missing.append(name)
    if missing:
        raise SystemExit("CurseForge does not list these game versions: " + ", ".join(missing)
                         + " (send the others with --only, or wait until it does)")
    return found


def multipart(metadata, path):
    boundary = uuid.uuid4().hex
    head = (f"--{boundary}\r\nContent-Disposition: form-data; name=\"metadata\"\r\n\r\n{json.dumps(metadata)}\r\n"
            f"--{boundary}\r\nContent-Disposition: form-data; name=\"file\"; filename=\"{path.name}\"\r\n"
            "Content-Type: application/zip\r\n\r\n").encode()
    return head + path.read_bytes() + f"\r\n--{boundary}--\r\n".encode(), f"multipart/form-data; boundary={boundary}"


def call(url, token, data=None, content_type=None):
    req = urllib.request.Request(url, data=data, headers={"X-Api-Token": token, "User-Agent": "CompletionistsGuide"})
    if content_type:
        req.add_header("Content-Type", content_type)
    try:
        with urllib.request.urlopen(req, timeout=600) as r:
            return json.load(r)
    except urllib.error.HTTPError as e:
        raise SystemExit(f"CurseForge answered {e.code}: {e.read().decode(errors='replace')[:400]}")


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument("build", type=Path, help="dist/<version> folder")
    ap.add_argument("--write", action="store_true", help="upload (default: dry run)")
    ap.add_argument("--project", type=int)
    ap.add_argument("--only", help="comma list of game version names to send instead of all the TOCs name")
    a = ap.parse_args(argv)
    version = a.build.resolve().name
    path = a.build / f"{ADDON}-{version}.zip"
    if not path.is_file():
        raise SystemExit(f"no {path}: build it with tools/package_release.py --write --version {version}")
    interfaces, project = check_zip(path)
    names = a.only.split(",") if a.only else [version_name(i) for i in interfaces]
    meta = {"changelog": changelog(), "changelogType": "markdown", "releaseType": release_type(version),
            "displayName": f"Completionist's Guide {version}"}
    project = a.project or project
    print(f"{path.name}: {path.stat().st_size // 1024} KB, {meta['releaseType']}, games {', '.join(names)}, "
          f"project {project or 'not set'}")
    if not a.write:
        print("dry run: nothing sent")
        return 0
    token = os.environ.get("CF_API_TOKEN")
    token_file = ROOT / "tools" / ".curseforge_token"
    if not token and token_file.is_file():
        token = token_file.read_text().strip()
    if not token or not project:
        raise SystemExit("--write needs the project number and an upload token (see docs/DISTRIBUTION.md)")
    meta["gameVersions"] = version_ids(names, call(f"{API}/game/versions", token))
    body, ctype = multipart(meta, path)
    got = call(f"{API}/projects/{project}/upload-file", token, body, ctype)
    print("uploaded, file id", got.get("id"))
    return 0


if __name__ == "__main__":
    sys.exit(main())
