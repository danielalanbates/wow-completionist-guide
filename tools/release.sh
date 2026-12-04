#!/bin/sh
# Completionist's Guide :: tools/release.sh
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org  help@batesai.org
#
# Check, build and (only with --write) upload one CurseForge file, on the owner's Mac or Muse computer (docs/MUSE.md).
# Needs git, python3 and luajit.
#
#   sh tools/release.sh 2.0.0-beta1                    checks, build, dry run: nothing is sent
#   sh tools/release.sh 2.0.0-beta1 --write            the same, then upload
#   sh tools/release.sh 2.0.0-beta1 --write --only 1.15.9,2.5.6      further options go to publish_curseforge.py
#
# Alpha and beta versions only: a plain version would be a Release, which reaches every player. The owner makes one by
# switching a tested beta to Release on the CurseForge website.
set -eu
cd "$(dirname "$0")/.."
version=${1:?usage: sh tools/release.sh VERSION [--write] [upload options]}
shift
case $version in
    *-alpha*|*-beta*) ;;
    *) echo "release.sh: '$version' is not an alpha or beta version (the owner promotes a beta to Release on CurseForge)" >&2
       exit 2 ;;
esac
write=
if [ "${1:-}" = "--write" ]; then write=--write; shift; fi
for tool in git python3 luajit; do
    command -v "$tool" >/dev/null 2>&1 || { echo "release.sh: $tool is not installed (docs/MUSE.md)" >&2; exit 2; }
done
if [ -n "$(git status --porcelain)" ]; then
    echo "release.sh: uncommitted changes; commit them first so the file matches a commit" >&2
    exit 2
fi
sh tools/check_all.sh
python3 tools/test_publish.py
python3 tools/package_release.py --write --version "$version" --no-measure
python3 tools/publish_curseforge.py "dist/$version" $write "$@"
