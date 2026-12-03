# Getting releases to players: CurseForge

Decided 2026-12-03: this is an add-on only; CurseForge delivers updates. Nothing has been published yet.
Facts below were read from CurseForge's support pages and the BigWigs packager on 2026-12-03.

## Why we build the zip ourselves

The usual packager (BigWigsMods/packager) leaves out every file that git does not track. Our generated guides and
data are not in git, so `tools/package_release.py` builds the zip (with its data-source checks) and
`tools/publish_curseforge.py` sends it through CurseForge's upload API. Both run on the owner's machine: no hosted builds.

## One-time setup (the owner, needs a CurseForge login)

| Step | Detail |
|---|---|
| Create the project | World of Warcraft add-on, name "Completionist's Guide" (names should not contain the game's name) |
| Fill the page | text: [curseforge/DESCRIPTION.md](curseforge/DESCRIPTION.md); logo: `curseforge/logo.png` (400x400); licence: GPL-3.0 (or "Custom" with `LICENSE`) |
| Project number | add `## X-Curse-Project-ID: <number>` to `CompletionRoute/CompletionRoute.toc` (the other TOCs too, so the CurseForge app recognises installs) |
| Upload token | authors.curseforge.com/#/settings/api-tokens, saved as `tools/.curseforge_token` (gitignored) or `CF_API_TOKEN` |

## Each release

```bash
sh tools/check_all.sh
python3 tools/test_publish.py
# edit CHANGELOG.md (newest section first)
python3 tools/package_release.py --write --version 2.0.0-beta1
python3 tools/publish_curseforge.py dist/2.0.0-beta1            # dry run
python3 tools/publish_curseforge.py dist/2.0.0-beta1 --write    # only when the owner says to publish
```

## Things that matter

- **Updates reach players only for "Release" files.** CurseForge's app does not sync Beta or Alpha files, and a project
  needs at least one Release file before it syncs at all. A version with "beta" in its name is sent as Beta.
- Every file needs a changelog. Zip under 2 GB, nothing at the zip root, `CompletionRoute/CompletionRoute.toc` present.
- Third-party material needs a licence or permission, and credit: `ATTRIBUTION.md` ships in the zip.
- CurseForge requires following the game's EULA and terms: [BLIZZARD_RULES.md](BLIZZARD_RULES.md).
- **Not confirmed:** that CurseForge's version list has WoW Forever (1.60.1). The list needs a token; the uploader
  stops and names any game it cannot find (`--only` sends the rest).
- WoW Forever TOC: the client reads `_Forever` or `_Camelot`; packaging tools recognise only `_Camelot`. We ship both.
- Contributions from players: the add-on's export and the GitHub issue form ([CONTRIBUTE.md](CONTRIBUTE.md)).
