#!/bin/sh
# CompletionRoute :: tools/att/fetch_att_items.sh
# Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
# Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE).
# https://batesai.org  help@batesai.org
# Items category list: sparse clone of the MIT community collection database (AllTheThings) db/ folders into
# $CR_TMP/att-items (default on the x10 - owner: keep bulk data off the internal drive), then
# CompletionRoute/Data/ATTItems_<flavor>.lua for all five clients, then delete the clone. Needs git and Lua 5.4+.
set -eu
cd "$(dirname "$0")/../.."
: "${CR_TMP:=/Volumes/EXTERNAL/claude-scratch}"
D="$CR_TMP/att-items"; rm -rf "$D"; mkdir -p "$D"
git clone -q --depth 1 --filter=blob:none --no-checkout https://github.com/ATTWoWAddon/AllTheThings.git "$D/db"
git -C "$D/db" sparse-checkout set --no-cone /db/Standard/ /db/Vanilla/ /db/Camelot/ /db/TBC/ /db/Mists/ /LICENSE \
  '!/db/*/LocalizationDB.lua'
git -C "$D/db" checkout -q
sha=$(git -C "$D/db" rev-parse HEAD)
for v in Vanilla Camelot TBC Mists Standard; do lua tools/att/extract_att_items.lua "$D/db/db/$v" "$D/$v.tsv"; done
python3 tools/att/gen_att_items.py era "$sha" "$D/Vanilla.tsv"
python3 tools/att/gen_att_items.py forever "$sha" "$D/Camelot.tsv" "$D/Vanilla.tsv"
python3 tools/att/gen_att_items.py tbc "$sha" "$D/TBC.tsv"
python3 tools/att/gen_att_items.py mop "$sha" "$D/Mists.tsv"
python3 tools/att/gen_att_items.py retail "$sha" "$D/Standard.tsv"
rm -rf "$D"
