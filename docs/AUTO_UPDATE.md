# Automatic updates and contributions

Added 2026-12-03 (owner: "automate the contribution process so that it automatically updates the addon data", "auto
update from the github repo"). Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved. https://batesai.org
help@batesai.org

## The loop

| Step | Who | When | What |
|---|---|---|---|
| record | add-on (`Core/Contribute.lua`, Contribute box) | while playing | positions into SavedVariables |
| use your own | add-on (`Core/Community.lua`) | next time a guide is parsed | replaces a missing or approximate point; needs no app, sends nothing |
| send | app (`app/Sync.swift`) | after the game saves (`/reload`, logout), sharing on | `POST /v1/contributions` |
| agree | server (`wow-completionist-data/server`) | on request | a place two installs on two networks agree on, or a trusted install's |
| fetch | app | every 30 minutes | writes `Data/Community.lua` in each game folder |
| use shared | add-on | next `/reload` | same rules as your own; yours win |
| update code | app | every 30 minutes | newest `master` (Beta) or newest release into each game folder |
| archive | maintainer | by hand | `tools/pull_backend.py` in the data repository |

## What the app does and does not do

| Does | Does not |
|---|---|
| read SavedVariables | write SavedVariables, or run them |
| write add-on files and `Data/Community.lua` | install into a folder that has no add-on, or into a symlinked one |
| keep one previous version of replaced files (`~/Library/Application Support/CompletionistsGuide/previous/`) | delete add-on files |
| send keys `A:` / `T:` / `C:`, map ids, positions, weights, a random install id | send names, accounts, realms, creature/object/item records |
| send only after the Share box is ticked | share by default |
| stay in the menu bar ("CG") after the window closes | open at login unless ticked |

## Which guide points a record replaces (`Community.Approximate`)

| Step | Replaced when the guide's point is | Kept |
|---|---|---|
| accept, turn-in | missing, zone only, or from any fallback source (note says `(location: ...)`) | exact wiki points |
| objective | missing, zone only, or a wiki place page | database spawns, exact wiki points |

Own records need one accept/turn-in (weight 3) or two objective ticks (4). An accept started by an item is never
placed. One recorded NPC fixes that NPC's other quests in the same guide. Applied when a guide is parsed, so a new
record shows after `/reload`. Baked route orders are matched before the override.

## Updates: limits

* **Beta channel** copies `CompletionRoute/` from the newest `master` commit over the installed folder. The generated
  guide data is not in the repository, so it stays as installed. A fresh machine therefore cannot be set up from
  Beta alone.
* **Releases channel** takes the newest release zip (`tools/package_release.py` builds one with all data). **No
  release has been published**: the owner's rule is that releases are bug free. Publishing one is what turns on
  guide-data updates and first-time installs.
* The app does not update itself. Rebuild with `sh app/build_app.sh`.
* `tools/install.sh` from a development tree is overwritten by the next Beta update if it holds unpushed code: push
  first, or untick updates while developing.
* A new file or a changed TOC needs a game restart, not `/reload`; the app says which.
* The app is unsigned (ad hoc); other people must allow it in System Settings. macOS only: Windows players still use
  `/cr contribute export` and the issue form, and get no automatic updates.

## Command line

```
"Completionist's Guide" --sync-once [--wow DIR] [--state-dir DIR] [--server URL] [--channel beta|release]
                        [--share] [--no-update] [--dry-run]
"Completionist's Guide" --forget          # delete this install's shared places from the server
```

## Possible next paths

1. Publish a first release (after the beta passes): enables installs and data updates for everyone.
2. A Windows companion (same HTTP calls; the SavedVariables reader is ~150 lines).
3. Regenerate guides from `contributions/` periodically on a maintainer machine and ship them in releases.
4. Move the server to `contribute.batesai.org` (a Worker custom domain) and keep the workers.dev URL as fallback.
5. Strengthen agreement (three installs, or account-based sign-in) if wrong points show up.
