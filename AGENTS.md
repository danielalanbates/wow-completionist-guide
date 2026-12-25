# For AI agents and new contributors

**Completionist's Guide** is a **free World of Warcraft add-on**, nothing else. GPL-3.0-or-later.
Copyright (c) 2026 Daniel Bates / Bates LLC. https://batesai.org  help@batesai.org

Read before changing anything:

| File | Why |
|---|---|
| [docs/BLIZZARD_RULES.md](docs/BLIZZARD_RULES.md) | **Blizzard's terms. Binding.** |
| [docs/DISTRIBUTION.md](docs/DISTRIBUTION.md) | how releases reach players (CurseForge) |
| [docs/MUSE.md](docs/MUSE.md) | working and releasing from a cloud computer (Muse) |
| [docs/HANDOFF.md](docs/HANDOFF.md) | state of the work |
| [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md) | what data and libraries may be used |

Hard rules:
- Never drive the game client (no synthetic input, no auto-launch).
- Never use data from any commercial guide or from the guide product this replaced.
- No companion programs. No GitHub Actions or other GitHub compute, and no CurseForge repository webhook (it would
  skip the release gate). Releases are built by `tools/release.sh` on the owner's Mac or the owner's Muse computer.
- Upload only when the owner has asked, and only alpha or beta files. The owner alone promotes a file to Release.
- Keep personal data (account, character, e-mail, local paths) and tokens out of git.
- The game has no `os` or `io` library: use `time()` and `date()`. `tools/stubs.lua` hides both from add-on code, so a test fails where the client would.
- GitHub `master` is the source of truth. Google Drive plays no part in building or releasing.
