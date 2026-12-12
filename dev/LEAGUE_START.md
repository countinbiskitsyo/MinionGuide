# MinionGuide — new league / new patch procedure (instructions for Claude)

Adam sends this file (or the "New league kit" downloaded from the guide page) at the start of every new
Path of Exile 2 league or major patch. Follow this procedure in order. Do not skip steps, and do not
carry anything over from the previous league just because the previous build used it — every gem,
support, Spirit gem, ascendancy node and passive must win a fresh measurement.

## 0. What Adam wants (fixed goals)
- The most efficient MASS summoner: as many minions as possible, lots of Spirit, good survivability
  for himself AND his minions. Not tied to a class or ascendancy.
- **At most 4 buttons** he has to press (dodge roll not counted). Prefer passive/automatic effects
  (Spirit gems, auras, triggered skills) over buttons. A corpse-free spam skill is welcome.
- No uniques required (list them only as optional upgrades).
- Delivery rules: every delivery bumps the version; one zip `MinionBuildGuide_v<major>_<minor>.zip`
  holding only changed files laid out like the repo root (folder inside = zip name); short bulleted
  changelog before the zip; HANDOFF.md and README travel with it; desktop ~2560 px; Cinzel + Crimson
  Pro; gem chips name the ideal gem, tooltips end with "Until then:"; "Lv" tags on every chip.
- End every chat reply with a horizontal rule and `▶ **NEXT (you):** …`.

## 1. Gather the new data (ask Adam for what you can't fetch)
1. Patch notes for the league (Adam pastes them; the forum is often unreadable from the sandbox).
2. Path of Building PoE2: `git ls-remote --tags` and the `dev` branch. Wait for a release or dev commit
   that has the new tree AND new gem data (check: new gem names present in `src/Data/Gems.lua`,
   `src/TreeData/<version>/tree.lua` exists).
3. Read `dev/HANDOFF.md` (START HERE) and `dev/pob_harness/` in the repo.

## 2. Build the measurement harness
- Clone PoB-PoE2. Build the LuaJIT commit named in PoB's `Dockerfile` (stock LuaJIT can't parse PoB's
  syntax extensions). Build lua-utf8 against it. Copy `dev/pob_harness/*` to a work folder and fix the
  absolute paths inside.
- Check PoB for known-broken new mechanics BEFORE trusting results. Last time: (1) Muster's 1.0 stat
  wasn't mapped; (2) spectre hidden damage scaling was applied to spells (1.0 limits it to base
  physical attack damage) — `pob_1_0_fixes.patch`. Re-test both; drop the patch if fixed upstream.
  Any support or node that measures exactly 1.00× deserves a look at PoB's stat map.

## 3. Choose class + ascendancy (measured)
- Same test character for every class: same gear, same config; change only the ascendancy nodes.
  Compare Spirit, unreserved Life, ES, EHP, free minions, minion-specific nodes. Also count minion
  notables within 15/20/25 points of each class start.
- Present the table and a recommendation; Adam decides.

## 4. Choose the army (measured)
- Every minion skill gem and every spectre with a spawn location: damage per Spirit.
- Supports: exhaustive search over all 5-gem combinations of the 14 best single supports for each
  minion (`combo.lua`), metric = DPS per Spirit. Check Tier > 0 AND the patch notes for gems that
  can't be obtained (Tier 0 is not reliable).
- Muster-style "per kind" supports: count kinds; cheapest extra kinds are often worth it.
- Single-copy minions (e.g. Raging Spirits, Ravenous Swarm) first, then spend the rest of the Spirit
  on the best stackable minion.

## 5. Buttons and Spirit gems (measured, ≤ 4 buttons)
- Survey ALL skill gems (`allgems.lua`). Measure every curse (cast and in a curse aura/meta gem),
  offering, mark, warcry, command, Spirit buff and meta/trigger gem against the army (`cand.lua`):
  army ×, EHP ×, Spirit cost converted to lost copies of the stackable minion.
- PoB can't value many defensive buffs (conditional / dynamic). Name them and judge by their text.
- Spam skill: cheapest mana per cast; check if a lower gem level is enough (Ember Fusillade at gem
  level 5 = 6 mana vs 37 at 20).

## 6. Passive tree (measured, thorough)
1. Greedy pass (`treeopt.lua`): notables by gain per point. Score =
   ln(army DPS incl. Spirit → extra copies) + ln(player EHP) + 0.5·ln(front-line minion EHP).
   Include temporary-minion uptime (e.g. Raging Spirits limited by casts/mana).
2. Hill-climb (`treeswap3.lua`, uses PoB's `getMiscCalculator` for speed): remove each notable plus its
   dead-end path, refill from every notable/keystone and relevant small node within 8 points; keep
   only improvements; repeat until a full pass finds nothing. Run from TWO different starting trees.
   Watch the minion-EHP weight: in 1.0 a higher weight kept trading the player's ES away. Stop where minions
   are clearly sturdy (front-line minion ≥ ~15k EHP, resists near cap) and the player loses ≤ ~10% EHP.
3. Audit (`audit.lua`): list every minion notable within reach whose lines PoB doesn't model
   (node.mods unknown/extra) or that is gated by a condition — e.g. revive speed, Command-skill
   effects, Puppet Master, Nightguard, minion life/resistances. These are often UNIQUE effects that
   no other source gives: judge each by its text and force-include the worthwhile ones, then re-run
   the hill-climb with them fixed.
4. Attribute nodes: assign the minimum Int/Dex/Str to meet gem requirements; rest to Str (or Int).
5. `order.lua`: re-sequence the final node set into a levelling order; group small nodes under the
   next notable. Export 4 checkpoints + final into the PoB code.

## 7. Ascendancy order, gear, stat priority
- Measure each ascendancy notable's marginal value; measure stat priorities (army ×, EHP ×).
- Gear: which slots roll +minion levels, flat/% Spirit, charm slots, etc. (PoB `ModItem.lua`).
- Survey uniques for Spirit / minion levels / minion limit / reservation — optional only.

## 8. Write and ship
- `report2.lua` → numbers.json; `export.lua` → PoB code; `make_guide.py` → guide data;
  `add_levels.py`; `build_index.py`. Check the page in headless Chrome (no JS errors), re-import the
  PoB code and compare numbers. Update HANDOFF (START HERE + history) and README. Zip and deliver.
- Tell Adam plainly what was NOT measured and what to check in game.
