# MinionGuide — new league / new patch procedure (instructions for Claude)

Adam sends this file (or the "New league kit" downloaded from the guide page) at the start of every new
Path of Exile 2 league or major patch. Follow this procedure in order. Do not skip steps, and do not
carry anything over from the previous league just because the previous build used it — every gem,
support, Spirit gem, ascendancy node and passive must win a fresh measurement.

## 0. What Adam wants (fixed goals)
- **His nine words — score everything against all of them together:** Synergy · Efficiency · Optimal · Minion army size ·
  Minion DPS · Minion survivability · My survivability · My Spirit · Effectiveness. No single number is optimised on its own.
- The nine words are NOT in priority order. When they conflict: **his survival is near the top** (he dies in boss fights),
  **minion survival close behind** (minions resummon, but if they all die his DPS is zero), then army size, DPS and Spirit. Resistances are always capped (elemental 75%, chaos as high as gear allows).
- The most efficient MASS summoner: as many minions as possible, lots of Spirit, good survivability
  for himself AND his minions. Not tied to a class or ascendancy.
- **At most 4 buttons** he has to press (dodge roll not counted). Exception he chose in v3.22: the Skeletal Snipers'
  Gas Arrow + Arsonist Explosive Demise as keys 5 and 6 (v3.24 combo) — ask again each league. Prefer passive/automatic effects
  (Spirit gems, auras, triggered skills) over buttons. A corpse-free spam skill is welcome.
- No uniques required (list them only as optional upgrades).
- Delivery rules: every delivery bumps the version; one zip `MinionBuildGuide_v<major>_<minor>.zip`
  holding only changed files laid out like the repo root (folder inside = zip name); short bulleted
  changelog before the zip; HANDOFF.md and README travel with it; desktop ~2560 px AND phone (390 px wide) — test both; Cinzel + Crimson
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
  physical attack damage); (3) the charm-slot cap was still 3 (1.0: 6; CalcPerform.lua `charmLimit`)
  — `pob_1_0_fixes.patch`. Re-test all three; drop a fix once upstream has it.
  Any support or node that measures exactly 1.00× deserves a look at PoB's stat map. Also grep PoB for
  hard caps (`m_min(` on limits) and compare each with the patch notes — a stale cap hides Spirit.
- Set Config → Quest Rewards to the real campaign (Act 2 Valley of the Titans relic = +1 charm slot;
  its default is "Nothing"). Check every quest reward that touches Spirit, charms or resistances.
- Re-run the numbers after every PoB update and diff them against the last release: an update can
  silently break something (Dec 12: item-granted skills like the sceptre's Skeletal Warrior can no
  longer be added as a gem — attach supports to the item's own skill group, see final.lua).
- Check which flask and charm mods can still roll (weightVal > 0 in Data/ModFlask.lua, ModCharm.lua)
  before recommending a mod. 1.0 removed ailment immunities from flasks.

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

- **Spectres must be ranked fully supported on the full build** (combo2.lua per candidate) — unsupported rankings mislead.
  Then score army MIXES (armyopt.lua): spectre type × copies × stackable minion count, with the full composite score.
  Spirit check = sum of each group's groupStats — PoB caps SpiritReserved at your Spirit, so it can't detect over-budget armies.
- After the army changes, re-run the tree hill-climb with that army (treeswap5.lua pattern) until a full pass finds nothing.

## 5. Buttons and Spirit gems (measured, ≤ 4 buttons)
- Survey ALL skill gems (`allgems.lua`). Measure every curse (cast and in a curse aura/meta gem),
  offering, mark, warcry, command, Spirit buff and meta/trigger gem against the army (`cand.lua`):
  army ×, EHP ×, Spirit cost converted to lost copies of the stackable minion.
- PoB can't value many defensive buffs (conditional / dynamic). Name them and judge by their text.
- Spam skill (spawns Raging Spirits): check each fire spell at the LOWEST gem level it can exist at (uncut tier N =
  gem level N). Fire AREA spells summon 2 per cast with no target (Flame Wall, level 1, 10 mana); projectiles only on hit
  (Ember Fusillade embers fly only after 1.3 s without casting — can't be held). Prefer a spell you can simply hold.
- Check which item bases grant skills (Data/Bases/*.lua implicit): only 7 of 16 sceptres grant Skeletal Warrior.
- Minion COMMAND skills count too: measure each command's stat sets (Impact / Cloud / Explosion). PoB 868135a returned 0 for
  Gas Arrow's Explosion set — gasexp.lua patches it (baseMultiplier 6.3 + 100% phys→fire on the first stat set).
- Check HOW combos trigger in the current patch before building on them: 1.0 removed "clouds detonate on ignited enemies"
  (only Detonator skills now). v3.21–v3.23 wrongly assumed Flame Wall set them off; the user's in-game test settled it.
  Read the skill description in PoB's own data (Data/Skills) and the patch notes, not pre-patch guides.
- Read every support's full stat list against the damage type of ALL the minion's skills: Pure Brutality is
  "deal_no_elemental_damage" — on the Sniper it zeroed the fire explosion (v3.20 had it; fixed in v3.21).

## 6. Passive tree (measured, thorough)
1. Score (treeswap4.lua):  ln(army DPS, with spare Spirit converted to extra minion copies and temporary-minion uptime)
   + 1.5·ln(player EHP) + 0.5·ln(player smallest max hit) + 0.3·ln(player recovery/s: regen + ½ ES recharge)
   + 1.5·ln(mEHP / (mEHP + 5000))  — minion UPTIME, not raw toughness: it stops paying once minions survive.
   (A plain ln(minion EHP) term bought minion EHP up to 41k for −46% army in 1.0 — don't.)   Player 2.3 > minions 1.5 > army 1.   A log weight w means "1% of this is worth w% of army damage".
   Test setup: resistances CAPPED in config (gear's job), full gear set, level 95.
   **Life vs Energy Shield vs hybrid is decided by measurement, never assumed:** run the whole search once per gear
   profile (gear.lua: ES, LIFE = armour+life, HYB = armour/ES+life, ESL = ES+life bases) with the same affix budget
   and pick the profile whose finished tree scores highest. Report the runner-up and the margin.
   Greedy start: START='' fills the tree from scratch by gain per point.
   Long runs: the cloud session stops background jobs between messages — always pass CKPT (resume file) and keep the
   turn alive with ≤10-minute sleeps until the log shows FINAL. Compare the new tree with the previous one in the same gear.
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

## 6b. Spectres by act, bosses, flasks, jewels
- Spectres: spec3.lua surveys every spectre skill with a spawn location; map "(Act N)" locations to acts; best bare DPS/Spirit
  per act; then run combo.lua with full supports for the final keeper candidates. Check when the Spectre gem becomes available.
- Bosses: PoB `Data/WorldAreas.lua` lists every campaign area with level, monsters and `bossVarieties` — regenerate the boss list
  with make_bosses.py, then refresh tips from current act guides (mark new/undocumented bosses honestly).
- Jewels: score every jewel mod (ModJewel.lua, max roll) with modscore.lua; note which jewel type rolls it (weightKey).
- Flasks: read ModFlask.lua; prefer mods that fit the build (e.g. Life Recovery to Minions, ailment suffixes if no charms).
- Uniques: verify every unique the guide names still exists and still has the stated mod (Data/Uniques/*.lua).

## 7. Ascendancy order, gear, stat priority
- Measure each ascendancy notable's marginal value; measure stat priorities (army ×, EHP ×).
- Gear: which slots roll +minion levels, flat/% Spirit, charm slots, etc. (PoB `ModItem.lua`); use REALISTIC top rolls for the example gear.
- Stat priority: modscore.lua with the same combined score as the tree (one row per stat).
- Survey uniques for Spirit / minion levels / minion limit / reservation — optional only.

## 8. Write and ship
- `report2.lua` → numbers.json; `export.lua` → PoB code; `make_guide.py` → guide data;
  `add_levels.py`; `build_index.py`. Check the page in headless Chrome (no JS errors), re-import the
  PoB code and compare numbers. Update HANDOFF (START HERE + history) and README. Zip and deliver.
- Tell Adam plainly what was NOT measured and what to check in game.
- Command skills cost mana and PoB ignores it: read the costs off the in-game tooltip (or Data/Skills levels) and budget mana per second for the whole boss rotation (curses + spam skill + commands) against regen before valuing a combo or cooldown supports.
- After every patch: git fetch PoB and diff (gem fixes like Pure Brutality and tree/quest data change the army choice); read patch notes for support-restriction changes (e.g. undamageable minions).
- Bump GAME ('1.0.1') in the patch-notes watch script (checklist_template.html) to the PoE2 version the guide now covers; ask Adam for the watch's "Copy summary for Claude" text.
