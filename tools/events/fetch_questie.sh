#!/bin/sh
# CompletionRoute :: tools/events/fetch_questie.sh
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
#
# Downloads the Questie Forever quest and item databases at the pinned commit into tools/db2/questie/ (gitignored).
# Only ids and sources are read from them (see tools/events/dump_questie.lua); no text is copied (CREDITS.md).
set -e
REF=925c72f35b4fed553621fd4b5d039c18fff1508f
DIR="$(cd "$(dirname "$0")/../.." && pwd)/tools/db2/questie"
mkdir -p "$DIR"
for f in foreverQuestDB foreverItemDB; do
    gh api "repos/Questie/QuestieDB/contents/data/Forever/$f.lua?ref=$REF" -H "Accept: application/vnd.github.raw" > "$DIR/$f.lua"
done
echo "fetched into $DIR"
