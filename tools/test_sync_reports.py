#!/usr/bin/env python3
# CompletionRoute :: tools/test_sync_reports.py
# Copyright (c) 2026 Daniel Bates / Bates LLC.
# SPDX-License-Identifier: GPL-3.0-or-later (see LICENSE). https://batesai.org help@batesai.org
"""Unit tests for tools/sync_reports.py (extraction, privacy guard, formatting, dedup)."""
import json
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import sync_reports as sr  # noqa: E402


SAMPLE_SV = """CompletionRouteDB = {
  ["contrib"] = {
    ["spots"] = {
      ["forever"] = {
        ["A:93089"] = { ["2521,331,383"] = 3 },
      },
    },
    ["conflicts"] = {
      ["forever"] = {
        ["T:93949"] = { zone = 2521, sx = 66.1, sy = 76.7, px = 66.2, py = 76.6, yd = 7, n = 1 },
      },
    },
    ["wrongTarget"] = {
      ["forever"] = {
        ["A:93089"] = { action = "A", zone = 2521, sx = 66.2, sy = 76.6, pmap = 2521, px = 66.0, py = 76.7, tkind = "N", tid = 12345, n = 1 },
      },
    },
  },
}
"""


class TestSyncReports(unittest.TestCase):
    def test_extract_and_format(self):
        with tempfile.TemporaryDirectory() as td:
            sv = Path(td) / "CompletionRoute.lua"
            sv.write_text(SAMPLE_SV, encoding="utf-8")
            spots, cfs, wts, bugs = sr.extract_sv(sv)
            self.assertEqual(len(spots), 1)
            self.assertEqual(len(cfs), 1)
            self.assertEqual(len(wts), 1)
            self.assertFalse(bugs)
            self.assertTrue(spots[0].startswith("forever||A:93089|2521,66.2,76.6,3"))
            self.assertTrue(cfs[0].startswith("CONFLICT|forever||T:93949|2521|66.1,76.7|66.2,76.6|7|1"))
            self.assertTrue(wts[0].startswith("WRONGTARGET|forever||A:93089|A|2521|66.2,76.6|2521|66.0,76.7|N:12345|1"))

            fp_r, title_r, body_r = sr.build_report_issue(wts[0])
            self.assertIn("[report][forever] A:93089", title_r)
            self.assertIn("N:12345", body_r)
            self.assertEqual(len(fp_r), 16)
            sr.check_clean_text(title_r + "\n" + body_r)

            fp_c, title_c, body_c = sr.build_conflict_issue(cfs[0])
            self.assertIn("[coord-fix][forever] T:93949", title_c)
            self.assertIn('NS.QuestCoordFixes["T|93949||2521|66.1,76.7"] = { 2521, 66.2, 76.6 }', body_c)
            self.assertEqual(len(fp_c), 16)
            sr.check_clean_text(title_c + "\n" + body_c)

    def test_privacy_guard(self):
        with self.assertRaises(ValueError):
            sr.check_clean_text("email someone@example.com")
        with self.assertRaises(ValueError):
            sr.check_clean_text("path /Users/daniel/foo")

    def test_dry_run_no_network(self):
        with tempfile.TemporaryDirectory() as td:
            sv = Path(td) / "CompletionRoute.lua"
            sv.write_text(SAMPLE_SV, encoding="utf-8")
            state = Path(td) / "state.json"
            rc = sr.main(["--wtf", td, "--state", str(state), "--dry-run"])
            self.assertEqual(rc, 0)
            self.assertFalse(state.exists())


if __name__ == "__main__":
    unittest.main()
