#!/usr/bin/env python3
# Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
"""File GitHub issues for new beta bug reports.

In-game "Report a bug" (guide window ... menu, or /cr bug) saves a snapshot
to SavedVariables; tools/ingest_beta_reports.py loads it into beta_reports in
docs/verification.sqlite. WoW addons cannot reach the network, so this script
is the automatic leg to GitHub: it creates one issue per report whose status
is 'new', then marks it 'filed' with the issue URL. Re-running never
duplicates: a report seen again is skipped once it has a github_issue URL.

Requires the gh CLI authenticated as danielalanbates (gh auth login).

Usage:
  python3 tools/file_step_issues.py                     # file all new reports
  python3 tools/file_step_issues.py --dry-run           # print what would be filed
  python3 tools/file_step_issues.py --db /tmp/x.sqlite  # other database
  python3 tools/file_step_issues.py --limit 5           # file at most 5
"""

import argparse
import json
import sqlite3
import subprocess
import sys

REPO = "danielalanbates/wow-completionist-guide"
LABEL = "beta-report"
DEFAULT_DB = "docs/verification.sqlite"


def ensure_columns(db):
    cols = {row[1] for row in db.execute("PRAGMA table_info(beta_reports)")}
    if "github_issue" not in cols:
        db.execute("ALTER TABLE beta_reports ADD COLUMN github_issue TEXT")


def pending_reports(db, limit):
    q = ("SELECT id, at, flavor, build, addon_version, class, race, level,"
         " faction, guide, guide_name, step, action, qid, step_title,"
         " loc_source, map, x, y, route, route_secs, arrow_mode, note,"
         " error, sections_failed, json FROM beta_reports"
         " WHERE status = 'new' AND (github_issue IS NULL OR github_issue = '')"
         " ORDER BY at LIMIT ?")
    return db.execute(q, (limit,)).fetchall()


def fmt(v):
    if v is None or v == "":
        return "-"
    return str(v)


def issue_title(r):
    _id, _at, flavor, _build, _ver, _cl, _ra, _lv, _fa, guide, _gn, step, action, _qid, title = r[:15]
    where = guide or "guide?"
    what = ("step %s %s" % (fmt(step), fmt(action))).strip()
    if title:
        what += ": %s" % title
    return "[beta][%s] %s %s (%s)" % (fmt(flavor), where, what, _id)


def issue_body(r):
    (rid, at, flavor, build, ver, cls, race, level, faction, guide,
     guide_name, step, action, qid, title, loc, mapid, x, y, route,
     route_secs, arrow, note, error, failed, _js) = r
    lines = [
        "Beta report `%s` filed from the in-game Report-a-bug button." % rid,
        "",
        "## Step",
        "- guide: %s (%s)" % (fmt(guide), fmt(guide_name)),
        "- step: %s, action: %s" % (fmt(step), fmt(action)),
        "- title: %s" % fmt(title),
        "- quest: %s, location source: %s" % (fmt(qid), fmt(loc)),
        "- map/position: %s @ %s, %s" % (fmt(mapid), fmt(x), fmt(y)),
        "",
        "## Client",
        "- flavor/build: %s / %s, addon: %s" % (fmt(flavor), fmt(build), fmt(ver)),
        "- character: %s %s lv%s %s (no name stored)" % (fmt(race), fmt(cls), fmt(level), fmt(faction)),
        "- route: %s (%ss), arrow: %s" % (fmt(route), fmt(route_secs), fmt(arrow)),
        "- failed sections: %s" % fmt(failed),
        "",
        "## Player note",
        fmt(note),
        "",
        "## Last error",
        fmt(error),
        "",
        "Replay: `luajit tools/vplayer.lua --repro %s`" % rid,
    ]
    return "\n".join(lines)


def file_issue(title, body, dry_run):
    if dry_run:
        print("DRY-RUN title: %s" % title)
        return "dry-run"
    subprocess.run(
        ["gh", "label", "create", LABEL, "--repo", REPO,
         "--description", "In-game beta bug report", "--force"],
        capture_output=True)
    out = subprocess.run(
        ["gh", "issue", "create", "--repo", REPO, "--title", title,
         "--body", body, "--label", LABEL],
        capture_output=True, text=True)
    if out.returncode != 0:
        raise RuntimeError(out.stderr.strip() or "gh issue create failed")
    return out.stdout.strip()


def main(argv=None):
    ap = argparse.ArgumentParser(description="File GitHub issues for new beta reports.")
    ap.add_argument("--db", default=DEFAULT_DB)
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--limit", type=int, default=1000)
    args = ap.parse_args(argv)

    db = sqlite3.connect(args.db)
    try:
        ensure_columns(db)
        rows = pending_reports(db, args.limit)
        if not rows:
            print("No new reports to file.")
            return 0
        filed, failed = 0, 0
        for r in rows:
            rid = r[0]
            try:
                url = file_issue(issue_title(r), issue_body(r), args.dry_run)
                if not args.dry_run:
                    db.execute(
                        "UPDATE beta_reports SET status='filed', github_issue=? WHERE id=?",
                        (url, rid))
                    db.commit()
                print("%s -> %s" % (rid, url))
                filed += 1
            except Exception as e:  # noqa: BLE001 - one bad report must not stop the rest
                print("%s FAILED: %s" % (rid, e), file=sys.stderr)
                failed += 1
        print("filed=%d failed=%d" % (filed, failed))
        return 1 if failed else 0
    finally:
        db.close()


if __name__ == "__main__":
    sys.exit(main())
