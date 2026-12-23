# MinionGuide

**An interactive guide and checklist for a Path of Exile 2 (1.0) minion army build — Druid → Shaman.**

Tick off every skill gem, support gem, ascendancy point, spectre and passive-tree phase as you get them. Your progress is remembered between visits.

▶️ **Use it here: [https://countinbiskitsyo.github.io/MinionGuide/](https://countinbiskitsyo.github.io/MinionGuide/)**

---

## What's in the guide

The Build guide has five pages. Long pages start with a row of jump links to their parts.

1. **Gems** — everything you socket, on one page: (1) what you press — the 4 buttons plus the combo (Gas Arrow, then Explosive Demise); (2) your army — summary table plus every minion gem and its supports as tick-off chips; (3) levelling the army and the spectre to bind in each act; (4) which fire spell to hold on E; (5) the shopping list — every gem to cut, alphabetical, with a Print button for a one-page checklist. Diamond colour shows the gem type; measured gains sit inside each chip.
2. **Ascendancy** — the four Shaman nodes in the order the path allows.
3. **Passive tree** — all 123 points in 24 phases, allocated top to bottom, plus the checkpoint table ("Am I on track?").
4. **Gear & stats** — (1) upgrade order and which uniques to buy; (2) every slot with its stats in priority order; (3) every stat ranked, with plain-words explanations, a step-by-step item comparison and a glossary.
5. **How to play** — what to press when mapping and bossing, and how to stay alive.

**Hover over any gem or support** to see what it does in game and why it's in that slot (with the measured gain). Ticking a support also ticks its skill gem.

The page has two tabs. **Build guide** has five pages (Gems, Ascendancy, Tree, Gear & stats, How to play). **Boss guide** has a page per act (1–6) plus Endgame, with every 1.0 campaign boss as an expandable entry. The top bar also has:

- **Copy PoB code** — one click copies the Path of Building code (final tree, 4 levelling checkpoints, full gem loadout). It always matches the guide version.
- **Expand all / Collapse all**, **Hide collected**, and **Sync**.

**New league kit ⤓** (page footer): at the start of a new league or patch, download the zip and send it to Claude. It holds the full re-evaluation procedure ([dev/LEAGUE_START.md](dev/LEAGUE_START.md)), the handoff, the measurement scripts, a snapshot of the current build, the PoB code and your progress.

## Syncing (optional)

Ticks are saved in your browser automatically. **Sync** also backs them up to your own GitHub account, so they survive clearing your browser and work on other devices: tap **Sync** and paste a GitHub token that has only the `gist` permission. Your ticks are kept in a secret Gist on your account; the token stays in your browser and never goes into this repository.

## Updating

Each update is a small zip holding only the files that changed, laid out like this repository. Unzip it, drag the contents of the folder inside into **Add file → Upload files**, then **Commit changes**. About a minute later the site shows the new version, and your ticks carry over (v3.0 started a fresh checklist for the 1.0 character).

## Printable versions

The print files in `dev/source/print/` still hold the old 0.5.5 Infernalist build; new PDFs are made on request.

## About the numbers

Every recommendation is measured in Path of Building (PoE2) dev branch of December 23, 2026 (1.0 data, Pure Brutality fix, quest rewards as passive nodes) on the finished tree with an example gear set. One PoB bug still matters (spectre spell damage shown about 3× too high), so the numbers use a locally patched copy. Use an up-to-date PoB and pick Clan Relics → +1 Charm Slot on the tree, or it shows 490 Spirit instead of 530.

## Repository layout

- `index.html` — the guide (this is the website)
- `bosses.html` — old link; forwards to the Boss guide tab
- `README.md` — this page
- `dev/` — build files, the Path of Building code and project notes

---

*Fan-made guide. Not affiliated with or endorsed by Grinding Gear Games.*
