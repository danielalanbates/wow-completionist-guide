# Getting releases to players: CurseForge

This is an add-on only; CurseForge delivers updates. Nothing has been published yet.

## Who builds the file

The project's own tools, on the owner's Mac or Muse computer ([MUSE.md](MUSE.md)): `tools/release.sh` runs the checks,
the data-provenance gate (`tools/package_release.py`, [RELEASE.md](RELEASE.md)) and the uploader
(`tools/publish_curseforge.py`, CurseForge's upload API).

CurseForge's repository webhook is **not** used: it would skip the gate, and it packages the repository root while the
add-on lives in `CompletionRoute/`. The old `.pkgmeta` is in `archive/pkgmeta-unused`. No GitHub compute.

## One-time setup (the owner, needs a CurseForge login)

| Step | Detail |
|---|---|
| Create the project | World of Warcraft add-on, name "Completionist's Guide" (names should not contain the game's name) |
| Fill the page | text: [curseforge/DESCRIPTION.md](curseforge/DESCRIPTION.md); logo: `curseforge/logo.png` (400x400); licence: GPL-3.0 (or "Custom" with `LICENSE`) |
| Project number | add `## X-Curse-Project-ID: <number>` to all six TOCs (so the CurseForge app recognises installs) |
| Upload token | authors.curseforge.com/#/settings/api-tokens; kept as `CF_API_TOKEN` or `tools/.curseforge_token` (gitignored) |

## Each release

```bash
# edit CHANGELOG.md (newest section first), commit
sh tools/release.sh 2.0.0-beta1            # checks, build, dry run
sh tools/release.sh 2.0.0-beta1 --write    # only when the owner says to publish
```

## Things that matter

* **Release types** (CurseForge support article 9000197242, read 2026-12-04): Release files sync to the app by default;
  Beta and Alpha only to users who choose them; a new project reaches the app only after a Release or Beta file is
  approved. A tested beta is promoted on the website: Projects > Files > Edit file > release type.
* Every file needs a changelog. Zip under 2 GB, nothing at the zip root, `CompletionRoute/CompletionRoute.toc` present.
* Third-party material needs a licence or permission, and credit: `ATTRIBUTION.md` ships in the zip.
* CurseForge requires following the game's EULA and terms: [BLIZZARD_RULES.md](BLIZZARD_RULES.md).
* **Not confirmed:** that CurseForge's version list has WoW Forever (1.60.1). The list needs a token; the uploader stops
  and names any game it cannot find (`--only` sends the rest).
* WoW Forever TOC: the client reads `_Forever` or `_Camelot`; packaging tools recognise only `_Camelot`. We ship both.
* Contributions from players: the add-on's export and the GitHub issue form ([CONTRIBUTE.md](CONTRIBUTE.md)).
