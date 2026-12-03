# Blizzard's rules for this project

**Every person and AI working here follows this file.** Read 2026-12-03. It is a summary with short quotes, not the
full text and not legal advice. Re-read the sources before a release; they change and they win over this file.

| Source | Address | Revised |
|---|---|---|
| UI Add-On Development Policy | https://us.forums.blizzard.com/en/wow/t/ui-add-on-development-policy/24534 | released 2009-03-20 |
| Blizzard End User License Agreement (EULA) | https://www.blizzard.com/en-us/legal/fba4d00f-c7e4-4883-b8b9-1b4500a402ea/blizzard-end-user-license-agreement | 2024-03-21 |

Blizzard says that failing to follow the add-on policy "may result in measures up to and including taking formal legal
action."

## Add-on policy, all eight rules

| # | Rule (quoted) | What it means here |
|---|---|---|
| 1 | "Add-ons must be free of charge." | No paid version, no paid features, no fees for related services. |
| 2 | "Add-on code must be completely visible." | No obfuscation, minifying or compiled blobs. |
| 3 | "Add-ons must not negatively impact World of Warcraft realms or other players." | No chat or add-on message spam, no heavy disk reads, no frame-rate cost. |
| 4 | "Add-ons may not include advertisements." | Nothing promoted in game. |
| 5 | "Add-ons may not solicit donations." | Donation requests never appear in game. |
| 6 | "Add-ons must not contain offensive or objectionable material." | Stay within an ESRB "T" rating. |
| 7 | "Add-ons must abide by World of Warcraft ToU and EULA." | See below. |
| 8 | Blizzard may disable add-on functionality as it sees fit. | Any feature can be switched off by Blizzard; fail quietly. |

## EULA, section 1.C (what we must not do or help anyone do)

| Clause | Quoted | Applies to |
|---|---|---|
| Cheats | "methods not expressly authorized by Blizzard", including "exploits of any in-game bugs" | add-on and tools |
| Bots | software "that allows the automated control of a Game" | **no script may click, type or move in the client** |
| Hacks | "accessing or modifying the software of the Platform in any manner not expressly authorized" | no patched client files, no memory access |
| Third-party software | software "which changes and/or facilitates the gameplay or other functionality", unless authorized | the broadest clause; the add-on rests on Blizzard allowing add-ons |
| Data mining | software that "intercepts, collects, reads, or “mines” information generated or stored by the Platform" | no programs reading the running game; Blizzard "may ... allow the use of certain third-party user interfaces" |
| Protocol and connections | no emulating the protocol, private servers, or connecting with third-party tools | never test against a private server |
| Commercial use | no selling in-game goods or services, no advertising "through or within the Platform" | the add-on stays free |
| Derivative works | no copying, decompiling or deriving from the game | ship no Blizzard art, sound or text beyond what the add-on API returns |

The EULA also says the platform may scan memory for unauthorized programs and act without notice.

## Rules for this repository

**Do**
- Use only the in-game add-on API, from inside the add-on.
- Keep every action something the player asked for and can switch off (auto accept, turn-in, equip, reward each have a toggle).
- Call protected functions only from a real click on a secure button; never work around a blocked call.
- Verify offline (`tools/`, [VPLAYER.md](VPLAYER.md)) or have a person play.

**Do not**
- Drive the client with synthetic keys or clicks, even for testing. (The old driver scripts were removed 2026-12-03.)
- Automate movement, targeting, combat, casting, buying, selling or chat.
- Add a companion program: this is an add-on only. (The companion app was removed 2026-12-03.  One older optional
  script is still in the repository, never shipped: `tools/sync_progress.lua` merges saved variables between game
  versions from outside.  The owner has not decided about it; do not extend it.)
- Call `SetRaidTarget` on WoW Forever or Retail 12.0+ (blocked there).
- Put ads, donation requests or paid features anywhere in game.

## Distribution (CurseForge)

CurseForge requires projects to follow the game's EULA and terms, credit and permission for third-party material, and a
changelog for every file. Details: [DISTRIBUTION.md](DISTRIBUTION.md).
