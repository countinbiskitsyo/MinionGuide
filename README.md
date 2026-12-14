# MinionGuide

**An interactive guide and checklist for a Path of Exile 2 (1.0) minion army build — Druid → Shaman.**

Tick off every skill gem, support gem, ascendancy point, spectre and passive-tree phase as you get them. Your progress is remembered between visits.

▶️ **Use it here: [https://countinbiskitsyo.github.io/MinionGuide/](https://countinbiskitsyo.github.io/MinionGuide/)**

---

## What's in the guide

The page has seven numbered sections. Each one can be collapsed, and the page remembers which ones you left open.

1. **Gem loadout** — every skill gem with its five supports, as tick-off chips. Diamond colour shows the gem type (red Str, blue Int, green Dex, gold Lineage); measured gains sit inside each chip.
2. **Ascendancy** — the four Shaman nodes in the order the path allows.
3. **Spectres by act** — the best spectre to bind in each act and where to find it.
4. **Passive tree** — all 122 points in 25 phases, allocated top to bottom.
5. **Gear targets** — every useful stat per slot with its measured value (and why this build uses no charms).
6. **How to play** — what to press when mapping and bossing, how to stay alive, and key bindings.
7. **Stat priority** — measured stat values.

**Hover over any gem or support** to see what it does in game and why it's in that slot (with the measured gain). Ticking a support also ticks its skill gem.

The page has two tabs. **Build guide** has seven pages (Gems, Ascendancy, Spectres, Tree, Gear, How to play, Stats). **Boss guide** has a page per act (1–6) plus Endgame, with every 1.0 campaign boss as an expandable entry. The top bar also has:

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

Every recommendation is measured in Path of Building (PoE2) with its 1.0 data (dev branch, December 11, 2026) on the finished tree with an example gear set. PoB has three 1.0 bugs that matter here (the Muster support, spectre spell damage shown about 3× too high, and the charm-slot cap still at 3 instead of 6 — so stock PoB shows 400 Spirit instead of 520); the numbers use a locally patched copy with all three fixed.

## Repository layout

- `index.html` — the guide (this is the website)
- `bosses.html` — old link; forwards to the Boss guide tab
- `README.md` — this page
- `dev/` — build files, the Path of Building code and project notes

---

*Fan-made guide. Not affiliated with or endorsed by Grinding Gear Games.*
