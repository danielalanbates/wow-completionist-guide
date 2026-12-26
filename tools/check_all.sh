#!/bin/sh
# CompletionRoute :: tools/check_all.sh
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE).
# https://batesai.org  help@batesai.org
#
# The checks the old GitHub CI ran, run on this machine (the project uses no GitHub compute; the workflows are in
# archive/github-actions/). Run by hand before a push or PR:  sh tools/check_all.sh
# luacheck fails only on errors (exit >= 2); warnings are reported.
set -u
cd "$(dirname "$0")/.." || exit 1
fail=0
step() { printf '\n== %s\n' "$*"; "$@" || { echo "FAILED: $*"; fail=1; }; }
lint() { luacheck CompletionRoute --no-color -q; c=$?; [ "$c" -lt 2 ]; }
if command -v luacheck >/dev/null 2>&1; then step lint; else echo "luacheck not installed: lint skipped"; fi
step luajit tools/validate_toc.lua
step luajit tools/test_load_all.lua
step luajit tools/test_offline.lua
step luajit tools/test_auto_route.lua
step luajit tools/test_kinds.lua
step luajit tools/test_starter_race.lua
step luajit tools/test_point_check.lua
step luajit -joff tools/test_wrong_target.lua
step luajit tools/test_xp_goals.lua
step luajit tools/test_taxi_forever.lua
step luajit tools/test_zephras_transit.lua
step luajit tools/test_hearth_bind.lua
step luajit tools/test_flight_guidance.lua
step luajit tools/test_escort_flights.lua
step luajit tools/test_ignored_turnin.lua
step luajit tools/test_skip_step.lua
step luajit tools/test_zone_first.lua
step luajit tools/test_zone_change.lua
step luajit tools/test_plan_ahead.lua
step luajit tools/test_speed.lua
step luajit tools/test_auction_profit.lua
step luajit tools/test_hunter_pets.lua
step luajit tools/test_pet_pick.lua
step luajit tools/test_map_pins.lua
step luajit tools/test_breadcrumbs.lua
step luajit tools/test_guide_icons.lua
step luajit tools/test_disenchant.lua
step luajit tools/test_events.lua
step luajit tools/test_holiday_quests.lua
step luajit tools/test_warsong_reports.lua
step luajit tools/test_unlocated.lua
step luajit tools/test_accordion.lua
step luajit tools/test_community.lua
step luajit tools/test_gear.lua
step luajit tools/test_doors.lua
step python3 tools/test_package.py
step python3 tools/test_contrib_gen.py
step python3 tools/test_history_points.py
step python3 tools/test_tmp_default.py
step python3 tools/test_refresh_changed.py
step python3 tools/test_subzones.py
step python3 tools/test_emu_points.py
step python3 tools/test_questie_points.py
step python3 tools/test_att_points.py
step python3 tools/test_sync_reports.py
step python3 tools/test_legacy.py
[ "$fail" = 0 ] && echo "\nall checks passed" || echo "\nsome checks FAILED"
exit "$fail"
