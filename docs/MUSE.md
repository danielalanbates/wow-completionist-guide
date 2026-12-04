# Working and releasing from Muse (or any Linux computer)

Copyright (c) 2026 Daniel Bates / Bates LLC. https://batesai.org  help@batesai.org

Muse's own computer builds and uploads releases with this project's tools. GitHub only stores the files: nothing is
built there, and CurseForge does not read the repository. Google Drive is not involved.

**Status (2026-12-04): never run on Muse or any Linux machine, and nothing has been uploaded to CurseForge.** The build
was checked on macOS from a fresh clone.

## First run (paste this to Muse)

> Clone https://github.com/danielalanbates/wow-completionist-guide and read AGENTS.md and docs/MUSE.md. Install git,
> python3, luajit and lua5.4. Run `sh tools/release.sh 2.0.0-alpha1` without `--write` and send me the full output.
> Then try to push a branch named `muse/test` and tell me whether it worked. Upload nothing.

## Setup

```bash
sudo apt-get update && sudo apt-get install -y git python3 luajit lua5.4
git clone https://github.com/danielalanbates/wow-completionist-guide
```

Building needs only the clone. Pushing needs GitHub write access.

For uploading, after the owner has created the CurseForge project:

| What | Where | Secret? |
|---|---|---|
| Project number | `## X-Curse-Project-ID: <number>` in all six TOCs, committed | no |
| Upload token | `CF_API_TOKEN` in the environment, or `tools/.curseforge_token` (gitignored) | **yes**: never commit it or paste it into a chat or issue |

## Each change

`git pull`, edit, add a line to the top section of `CHANGELOG.md`, `sh tools/check_all.sh`, commit, push to `master`.

## Each release

```bash
sh tools/release.sh 2.0.0-beta1            # checks, build, dry run
sh tools/release.sh 2.0.0-beta1 --write    # upload: only when the owner asked
```

* Alpha and beta versions only. The owner tests the beta, then switches that file to **Release** on CurseForge
  (Projects > Files > Edit file). Players' CurseForge apps then update.
* Use a new version number each time.
* If CurseForge does not list one of the game versions (WoW Forever is unconfirmed), the uploader stops and names it;
  `--only` sends the others.

## Limits

| Muse cannot | Because | So |
|---|---|---|
| rebuild guide data | needs the wiki cache and database downloads, which are not in git; those tools are untested on Linux | never hand-edit `Guides/Imported_*.lua` or the generated `Data/*_<flavor>.lua` files |
| test in game | there is no game there | the owner tests every beta |
| check for the owner's account and character names | that list is read from the WoW folder on the Mac | add terms to `tools/release/personal_terms.local.txt` (gitignored) if needed |
