# MinionGuide — HANDOFF (read this first)

## ▶ START HERE — current state (2026-12-12)

**Repository:** https://github.com/countinbiskitsyo/MinionGuide (public) · **Live site:** https://countinbiskitsyo.github.io/MinionGuide/
**Session start:** `git clone https://github.com/countinbiskitsyo/MinionGuide`, read this file, rebuild with `python3 dev/source/build_index.py`.
Ask which version the site shows before assuming earlier zips were uploaded.

**Current versions:** Guide **v3.27** (see the v3.21/v3.22 sections at the end) (PoE2 1.0, Druid / Shaman; the Boss guide is now a TAB inside index.html) · PoB code = same number (v3.27; separate PoB numbering dropped).

**NEW LEAGUE / NEW PATCH:** follow `dev/LEAGUE_START.md` step by step (full re-evaluation: class, army, supports, buttons, tree incl.
minion survival and notables PoB can't measure). Adam's page has a **New league kit ⤓** button (page footer, next to Clear all ticks) that
downloads a ZIP (procedure, handoff, harness scripts, build snapshot, PoB code, progress) — he sends it at the start of each league.

**Delivery rules (user's):** every delivery bumps the version; one zip per guide with ONLY changed files laid out like the repo root;
one zip `MinionBuildGuide_v3_##.zip` (folder inside = zip name) — since v3.2 the Boss guide is part of the same page, so there is
no separate Boss guide zip or version any more. File names never carry versions. Gem chips name the IDEAL gem; tooltips end with "Until then:".
Desktop only (~2560 px). Cinzel + Crimson Pro, calm colours. Boss tactics only in the Boss guide. Short bulleted changelog before each zip.
End every chat reply with a horizontal rule + "▶ **NEXT (you):** …" line (user preference).

**The user:** goes by Adam. 1.0 goal: the most efficient MASS summoner — many minions, lots of Spirit, survivability. Not tied to a class.
Chose **Druid / Shaman** for 1.0 (2026-12-11) after the measured class comparison below. HARD RULE: at most 4 buttons (E Ember, W Pain Offering, Q Shattering Roar, Right-click Vulnerability); Space = dodge.
Wants a CORPSE-FREE spam skill → solved: Raging Spirits spawned by Ember Fusillade.

**Class comparison (PoB 1.0, identical gear, only the ascendancy node changes; baseline Spirit 280, EHP 2,612):**
Shaman Sacred Flow +120 Spirit (3 empty charm slots), no EHP cost · Infernalist Beidat's Will +101 Spirit but 33% Life reserved (EHP −25%);
Infernal Hounds ×3 + Demon Magus cost 0 Spirit (3 Hounds ≈ 120 Spirit of Brutes) · Master at Arms +28 · Tactician +22 · Spirit Walker +10 ·
Lich / Blood Mage / Smith +0 · Invoker −94 (no Spirit from equipment). Druid start has the most minion notables within 20 points (41).

**v3.1 build (measured with BOTH local PoB fixes; example gear: Hallowed Sceptre +40 Spirit +2 minion levels, Vile Robe, Spirit amulet,
3-charm-slot belt; level 95):** Spirit 397/400 · ES 4,955 · Life 1,554 · EHP 6,224 · Int 169/157 · Dex 22/20 · mana regen 47/s.
Army ≈ 133,116 DPS: 6× Skeletal Brute 8,718 each (41 Spirit; Muster, FF II, Pure Brutality, Heavy Swing, Heft) ·
Raging Spirits 4,555 each × 12 alive (limit 12, 7.9 s; 27 Spirit; FF II, Muster, Elemental Penetration, Fire Attunement,
Elemental Armament II) fed by Ember Fusillade (37 mana/cast, 2 spirits/cast) · Ravenous Swarm 8,077 per swarm (PoB counts 1 of 5) ·
1× Zealous Excavator 9,670 (54; Muster kind) · Sniper 4,583 (26) · Warrior 3,817 (0) · Cleric (17).
Buttons: Pain Offering +47%, Vulnerability +12%, Intimidate +10%, DD 11,777. Ascendancy Sacred Flow → Reactive Growth (+9% EHP) → Avatar (+0.2%,
not modelled) → Turning of the Seasons (+4% army). Tree: 26 phases / 123 points (greedy, score ln(army incl. RS uptime from mana)+ln(EHP));
excluded Mind Over Matter and Gigantic Following (fewer minions). Attribute nodes: first 26 Int, next 3 Dex, rest Str.
v3.0 → v3.1 on the corrected basis: army +29%, EHP −13%.

**KEY 1.0 PoB BUGS (fixed locally in `dev/pob_harness/pob_1_0_fixes.patch`):** (1) Muster's 1.0 stat isn't mapped (0 effect upstream);
(2) spectre "Hidden Level Scaling" (Data.lua SpectreBeastDamageFixup, ×3.1 at gem 20) is applied to ALL damage — 1.0 applies it to base
physical attack damage only, so upstream PoB overstates SPELL spectres ~3× (Excavator 28.5k → 9.2k). Patch: ModFlag.Attack on that mod.

**Open items:**
1. Re-check both PoB bugs when PoB releases; drop the patch once fixed upstream.
2. In game: Ravenous Swarm 5× damage? Raging Spirits limit 12 / uptime at your mana; Archon of Undeath (tree) doubling the limit?
3. Avatar of Evolution vs Wisdom of the Maji; Hunter's Talisman / Elevore helmet / extra-charm-slot belts (+40 Spirit each).
4. Uniques surveyed from PoB data (some 1.0 uniques missing in PoB): Enfolding Dawn +100 Spirit, Sacrosanctum +1–2 RS limit,
   Carrion Call (minion res = yours), Thunderstep Undead reservation, Matsya 50% less reservation (staff). None required.
5. Boss guide fight notes are 0.5.5 (Arbiter); print PDFs still 0.5.5.
6. Blackbark Demolisher reads very high but attackTime 0 in data and low community rating — excluded.

**Measurement harness (PoB 1.0):** `git clone https://github.com/PathOfBuildingCommunity/PathOfBuilding-PoE2` (dev; commit dcfa74d used).
PoB now uses LuaJIT syntax extensions (`?.`, `|x| ->`, `continue`, `+=`): build LuaJIT commit 2460b3ff (the one in PoB's Dockerfile) —
stock apt LuaJIT fails. lua-utf8 0.1.6 built against /usr/include/luajit-2.1. Apply pob_1_0_fixes.patch. Scripts in `dev/pob_harness/`
(run.lua wrapper; base.lua gear/setup; combo.lua exhaustive 5-support search; spec.lua all-spectre survey; treeopt.lua greedy tree;
final.lua + report2.lua numbers; export.lua PoB code with checkpoints; make_guide.py writes the guide data; tree_order.log = tree order). Paths inside are absolute
(/home/claude/work, /home/claude/pob2) — adjust. Spectre groups: set skillMinion/skillMinionSkill explicitly. Per-skill Spirit =
activeSkill.skillData.SpiritReservedBase. Run long jobs with setsid nohup … < /dev/null &.

**Lessons (don't repeat):** never add a support by reasoning alone — run the compatibility test; Tier 0 ≠ uncuttable (Elemental
Penetration, Sniper show 0); Muster depends on minion KINDS; discard the first PoB calc after loading; the user's play preferences
outrank pure damage — offer options; check PoB's own data for broken 1.0 stats before trusting a support's measured 1.00×.

---

# Full history (oldest first)

# PoE2 Minion Army Infernalist — Chat Handoff (v2.13, 2026-11-12)

## What this project is
A Path of Exile 2 **patch 0.5.5** Witch → Infernalist minion-army build for a player who
prioritises **army size + personal survivability** over raw DPS. Deliverables: a 2-page
double-sided laminated cheatsheet (Letter, 0.25" margins) and an importable PoB code.

## Current deliverables (v2.13) — SEE THE v2.13 SECTION AT THE END: the repository layout replaced the zip packages
The gear .xlsx is no longer packaged (user has no Excel) — the gear PDF is the only gear file. Source: `source/gear_targets_source_v1_12.html`.
v2.3 changes: "While levelling" gear note (guide ③ and gear PDF v1.2); ⑤ header says "finished Lv 100 tree". PoB code unchanged (v2.2). Front column split 53/44, back 40/57.

| File | What it is |
|---|---|
| `PoE2_MinionArmy_COMPLETE_GUIDE_v2_12.pdf` | Cheatsheet. Front: ① Ascendancy ② Gems ③ Gear ④ Rotation. Back: ⑤ Stat priority ⑥ Levelling ⑦ Tree (25 phases) |
| `PoB_code_v2_4_FULL.txt` | Final tree + 4 levelling checkpoint specs, full gem loadout, Notes tab |
| `PoE2_MinionArmy_GEAR_TARGETS_v1_12.pdf` | Slot × stat gear targets. v1.1: Str rows rated YOUR EHP (Str = Life); Int/Dex notes match the support budget |
| `source/guide_source_v2_12_front.html`, `..._back.html`, `fit_v2_12.py`, `gear_targets_source_v1_12.html` | Editable pages; the fit script scales each page independently to fill exactly 1 Letter page and merges |

Versioning rule (user request): version + date in banner, back-page banner, footer **and filename**.

## The build — verified in PoB 0.23.1 (gearless, level 100)
- Life 1,646 · ES 1,576 · Spirit 165 · EHP 1,352 · Str 142 / Dex 7 / Int 72
- Reserved 145 of 165 → **20 spare** (Discipline cost unknown; Reaver/Raging Spirits need 30)
- 123 passive points, 8 ascendancy points, 3 jewel sockets

### Ascendancy (path is forced — 1 point per node)
Root → Minion Life → **Loyal Hellhound** (2) · Root → +3% Life → **Altered Flesh** (4) → +3% Life →
**Beidat's Will** (6) · Altered Flesh → +3% Life → **Beidat's Hand** (8).
Altered Flesh gates both Beidat nodes. v2.0's card wrongly showed Will before Altered Flesh.

### Gems (endgame)
| Skill | Spirit | Supports |
|---|---|---|
| Spectre → **Zealous Excavator**, skill 1 Orb Explosion | 49 | Concentrated Area, Feeding Frenzy I, Bleed III, **Muster**, Heft — 24,794 DPS |
| Skeletal Brute | 39 | Feeding Frenzy I, Bleed III, Brutality III, Heavy Swing, Muster |
| Skeletal Frost Mage | 32 | Rakiata's Flow (the 1 Lineage gem), Feeding Frenzy I, Cold Attunement, Elemental Focus, Rapid Casting II |
| Skeletal Sniper | 25 | Feeding Frenzy I, Brutality III, Bleed III, Heft, Muster |
| Skeletal Warrior | 0 | Feeding Frenzy I, Hulking Minions, **Brutality III, Heavy Swing, Bleed III** (last 3 = 2.26×) |
| Detonate Dead | 0 | **Brutality III, Bleed III, Heft** (1.80×) |
| Pain Offering / Vulnerability / Unearth | 0 | bare (their best supports need Int/Dex the budget lacks) |
| Despair, Discipline | — | in PoB but disabled |
| Hellhound | — | socket Loyalty in game (PoB drops supports on the ascendancy-granted skill) |

Support attribute budget (each support costs 5 of its attribute, copies count):
Str 14 supports (70/142) · Int 14 incl. Loyalty (70/72) · Dex 1 (5/7).
**Uul-Netol's Embrace is Lineage** — illegal alongside Rakiata's Flow (and measured 1.00× in PoB anyway).

### Spectre measurements (full v2.2 build, same 5 supports unless noted)
| Spectre | Area | Best skill | DPS | Spirit |
|---|---|---|---|---|
| Zealous Excavator | The Excavation (Act 4), Digsite map | 1 Orb Explosion (skill 2 = 5,372; 3 = 15,074) | 20,362 → **24,794** with Muster | 49 (base 60) |
| Nymph Wasp | Arastas (Act 4) | 3 Laser | 13,268 | 48 (base 59) |
| Vaal Guard (mortar) | Utzaal / Library of Kamasa (Act 3) | 2 Grenade | 9,676 | 41 (base 50) |
Excavator support search: all ~490 non-Lineage supports tried in each slot within the attribute
budget. Only improvement: Controlled Destruction → Muster (1.218×). Caveat: PoB can't tell how often
the monster actually uses Orb Explosion — check in game.

## Major findings this session
1. **20 of 27 attribute nodes had no attribute chosen** in the v2.0 PoB code → PoB counted them as 0.
   Strength gives Life, which feeds Beidat's Will (Spirit) and Hand (ES). All-Str vs blank:
   +216 Life, +207 ES, +8 Spirit, **+21% EHP**. Each Str attribute node ≈ +1.2% EHP, +1 Spirit.
2. **v2.0's tree table did not match the PoB code**: "Raw Destruction" and "Power of the Dead" don't
   exist in 0.5 data; Living Death was described wrongly; 4 notables listed weren't in the code and
   4 in the code weren't listed. v2.1+ table is generated from the code itself.
3. **New 25-phase allocation order** (same 123-node set). Ingenuity moved to point 36 so Int covers
   supports while levelling; 4 attribute nodes go Int at points 11–35, re-picked as Str after
   Pure Energy (~pt 97). The first 12 points are forced (only route out of the Witch start: spell/ele).
4. **Single-node swap search** (~3,800 swaps, all-Str baseline): no measurable improvement.
   Eldritch Will loses to the 2 ES nodes it replaces. Profane Commander is a trade: +8 Spirit for −8% EHP.
   Blind spots: minion survival, recoup, reservation efficiency, movement, command damage.
5. **Possible better tree not yet searched:** the full tree has shorter attribute-chain routes into
   the minion cluster. Worthless when attributes counted as 0; now worth Str. Needs a full re-optimisation.

## Gearless checkpoints (PoB code v2.2, auto level)
| Lv | Pts | Life | ES | Spirit | EHP |
|---|---|---|---|---|---|
| 22 | 25 | 435 | 0 | 100 | 320 |
| 43 | 50 | 730 | 0 | 100 | 536 |
| 60 | 75 | 1,023 | 157 | 140 | 621 |
| 77 | 100 | 1,293 | 1,078 | 151 | 871 |
| 100 | 123 | 1,646 | 1,576 | 165 | 1,352 |

## Headless PoB — how to reproduce
- `git clone --depth 1 --branch v0.23.1 https://github.com/PathOfBuildingCommunity/PathOfBuilding-PoE2`
  — at this tag **every .lua file compiles under stock LuaJIT** (no dialect conversion needed;
  the v2.0 handoff's conversion note does not apply to this tag).
- `apt-get install luajit libluajit-5.1-dev`; build lua-utf8 from `github.com/starwing/luautf8` (tag 0.1.6):
  `gcc -O2 -shared -fPIC -I/usr/include/luajit-2.1 lutf8lib.c -o lua-utf8.so`
- Runner (from `src/`): set `package.cpath` to the .so, `package.path` to `../runtime/lua/?.lua`,
  `dofile("HeadlessWrapper.lua")`, `loadBuildFromXML(xml)`, read `build.calcsTab.mainOutput`.
- Add skill groups with `build.skillsTab:PasteSocketGroup("Label: X\nSkill 20/0 1\nSupport 1/0 1")`;
  save with `build:SaveDB("x")`.

### Traps (all hit this session — avoid)
1. **Spectre name lookup is random**: `PasteSocketGroup` picks the first monster with that display
   name via `pairs()`, so "Vaal Guard" resolves to different monsters per process (DPS and Spirit
   both change). Always set `skillMinion`/`skillMinionCalcs` to the exact id **and**
   `skillMinionSkill`/`...Calcs` explicitly, and add the id to `build.spectreList`.
2. **Attribute overrides need a rebuild**: after `spec:SwitchAttributeNode(id, 1=Str/2=Dex/3=Int)` call
   `spec:BuildAllDependsAndPaths()` or nothing changes.
3. **Auto-level lags a frame**: after `treeTab:SetActiveSpec(i)` run `OnFrame` 2–3 times before reading.
4. **The wrapper clears `arg`**: capture `local A1,A2=...` before `dofile`.
5. **Background jobs die when a tool call returns** unless started with `setsid nohup ... < /dev/null &`.
   Commands over 300 s are killed — run long searches in the background and poll.
6. Never `pkill -f <word>` where the word is in your own command line — it kills the shell.

## Open items
- Discipline's Spirit cost (missing from PoB data) — check in game.
- Full tree re-optimisation with attribute nodes valued as Str (see finding 5).
- How often the Excavator uses Orb Explosion in real fights.
- All numbers are gearless; rankings hold, absolute values shift with gear.
- QR code removed in v2.1 (old maxroll link couldn't be verified). Re-add if the user supplies a
  pobb.in link for the v2.2 code.
- A file `an.py` appeared in the previous working folder that this chat did not create; it was not run.

## v2.4 research (2026-10-15) — all measured in the full v2.2/v2.4 build
### Spectre survey: all 619 PoB spectres × every usable skill, same 5 supports as the Excavator
- Only monsters with a spawn location count. Top raw numbers (Firebreather, Krell, Riptide, Quadrilla bosses) have none.
- Skills named ...OnDeath are fake DPS (fire when the spectre dies).
- Best overall / best AoE: **Zealous Excavator** 24,794 (49 sp, move speed 11, tag very_slow_movement; median spectre speed 32).
- Best Interlude: **Nymph Wasp** (Ashen Forest; also Arastas Act 4), skill 3 laser, 16,231, 48 sp, speed 25. Mapping alternative.
- Best non-AoE: Sun Clan Scavenger spear throw 15,244 at 69 sp (Bone Pits Act 2, Qimah Interlude, Mesa/Savannah maps) — worse per Spirit.
- Vaal Guard grenade 11,691 at 41 sp in this build.
- AoE classification uses skill-ID conventions (GS/GA/GT/MMS/EDS + names like Explosion/Slam/Laser) because PoB doesn't set Area on monster GS/GA skills.
- Not each spectre's own best supports — the Wasp's laser may prefer a different set.

### Skeletons (effective Spirit after 22% reservation efficiency; DPS per Spirit)
Brute 6,934 / 39 = 178 · Sniper 4,440 / 25 = 178 · Frost Mage 4,940 / 32 = 154 (with Muster) · Reaver 3,362 / 25 = 134 ·
Arsonist 3,750 / 32 = 117 · Storm Mage 2,419 / 32 = 76 · Cleric 0 DPS (heals), 16 sp · Warrior 3,322 (free).
New-skeleton numbers use their best non-Lineage, non-Dex supports (would need the replaced minion's Int slots).
Base Spirit (gem lvl 20): Brute 48, Frost/Storm Mage 39, Arsonist 39, Reaver 30, Sniper 30, Warrior 20, Cleric 20.
The v2.0–2.3 card's "Reaver 30 sp / Arsonist 39 sp" were base costs.

### Supports
- Frost Mage: Rapid Casting II → Muster 1.265× (both Int). Brute: no swap >1%. Excavator: only bigger swaps need a 2nd Lineage or more Int.
- Hound (PoB wipes supports on ascendancy-granted groups — measured as a normal group with gem SkillGemAscendancySummonInfernalHound):
  bare 3,049; Loyalty adds no DPS; + Heavy Swing, Brutality II, Heft, Bleed III (Str) = 5,970 (1.96×). Best Int option Muster 1.42× (Int full).
- Kalguuran: Eternal March = active spell, spends Runic Ward to revive minions (4 s cd). Build has no Ward source.
  Vorana's Siege, Esh's Prowess = Lineage. No Kalguuran support was a usable upgrade.
- Str supports now 18 of 28 incl. Hound. Int 14 of 14. Dex 1 of 1.
- Sniper and Warrior support searches did not finish (Warrior's set was measured earlier: 2.26×).

### New harness traps
7. `skillMinionSkill` indexes PoB's filtered list of usable minion skills, not the monster's raw skillList; out-of-range resets to 1 silently.
8. `SpiritReserved` diff by disabling a group returned 0 in these runs — take Spirit from gem data (spiritReservationFlat at [20]) ÷ 1.22.
9. Pasting a gem with DISABLED disables the gem, not the group.

## v2.5 — Jewels (PoB Data/ModJewel.lua; measured via Config custom modifiers on the full v2.4 build)
Bases: strjewel = Ruby, dexjewel = Emerald, intjewel = Sapphire; *_radius_jewel = Time-Lost (tiny 1–3% rolls).
Mods with zero weight on normal jewels: flat resistances, minion revive speed, ES recharge rate, minion accuracy.
Per max roll (army = Excavator + Brute + Frost Mage + Sniper + Warrior = 44,430; DD 16,502; EHP 1,352):
Minion dmg 15% (Sapphire P) +3.09% army · Minion atk/cast 4% (Sapphire S) +2.32% · Minion crit dmg 25% (S) +1.86% ·
Minion crit chance 20% (S) +1.39% · Spell dmg 15% (Sapphire P) DD +7.57% · ES 20% (Sapphire P) +3.10% EHP (+57 ES).
Minion Life/phys DR (Ruby), minion res (Sapphire): 0 in PoB — it doesn't model minion survival. Minion AoE: 0.
Corpse-consumed damage: 0 (condition off in config). Cold penetration: 0 (player mod, doesn't reach minions).
Gear PDF v1.5: 2 pages (user laminates back to back). Dropped 29 UTILITY rows (Rarity, max Mana, Mana regen, +Dex, +Int, Presence area); kept Movement Speed and +all Attributes. Blocks split 5/5 (Sceptre–Boots | Gloves–Jewels), each page fitted independently (0.85× / 0.97×) by source/fit_gear_v1_12.py; both pages ~96% full. The .xlsx is not packaged.
Open: a full minion priority list was requested — needs a 3rd guide page or trimming (user not yet asked).

## v2.6 — Sceptre socketables (PoB Data/ModRunes.lua)
A sceptre takes both the "caster" and the "sceptre" entries (Item.lua GetSocketedAugmentTypes). Measured via custom mods, full build:
Rabbit Idol 15% Spirit: 165 → 190 gearless (+25) · Primate Idol "Allies in your Presence deal 40% increased Damage": army +8.23% ·
Rune of Vitality +80 Life: EHP +6.95%, Spirit +4 · Ancient Rune of the Horde 8% minion atk/cast: +4.51% · Owl Idol 10% ally cast speed: +3.88% ·
Bear Idol 12–18 ally attack phys: +2.41% · Snake Idol 10% ally attack speed: +1.79% · Wolf Idol: +1.49% · Cat Idol: +0.98% · Perfect Robust Rune +15 Str: EHP +2.72%, +2 Spirit.
0 in PoB (not modelled): Xipocado's Soul Core (Command dmg), Ox Idol (ally ele res), Fox Idol (Presence area), Stag Idol lightning, Bonded lines.
Idol drop sources unknown — PoB lists them but not where they drop.
Guide front split now 52/45 (0.93×). Gear sheet split 4/6 blocks (Sceptre–Helmet | Boots–Jewels).

## v2.7 — Accuracy audit (all on PoB code v2.4, gearless Lv 100; army = Excavator+Brute+Frost Mage+Sniper+Warrior 44,430, DD 16,502, total 60,932)
Stat priority (custom mods): +1 minion level total 1.102× (army 1.140×) · minions 40% dmg 1.060× · minions 8–12 attack phys 1.012× ·
+100 ES EHP 1.305× · +30% ele res 1.180× · +100 Str 1.172× +9 Spirit · +30% chaos 1.125× · +100 Life 1.087× +5 Spirit ·
40% ES 1.061× · +30 Str 1.051× +3 Spirit · +30 Dex / +30 Int / minion 40% Life: 0.
Group contributions: Pain Offering on = army +35.9% · Vulnerability on = army +7.0% (DD +4.7%) · DD = 37.1% of army · Discipline: +328 ES, EHP 1.178×, PoB reserves 0 (no cost data).
Gem attributes verified in PoB data: Int — Concentrated Area, Feeding Frenzy I, Muster, Cold Attunement, Elemental Focus, Hulking Minions, Loyalty, Sacrificial Offering, Rapid Casting II, Cold Penetration.
Str — Bleed III, Heft, Brutality II/III, Heavy Swing. Dex — Rakiata's Flow (Lineage), Culling Strike II, Poison II, Lightning Penetration. Doedre's Undoing = Int + LINEAGE.
Budget recount: Str 18, Int 14, Dex 1 — matches the card.
Not re-verifiable on the endgame build (kept, levelling context): Feeding Frenzy I 1.45×/1.41×/1.39× socket-order numbers, levelling spectre DPS table.
Kept on purpose: "+216 Life, +207 ES, +8 Spirit, +21% EHP" in ⑦ (all-Str vs blank attribute nodes — a different baseline).

## v2.8 — Utility-skill supports (2026-10-29). Container was reset before this session; rebuilt from the v2.7 zip
(sources are now edited directly; the old gen.py generator is gone). Front column split 57/40 (0.897×), back 0.813×.
Method: only supports PoB's calcLib.canGrantedEffectSupportActiveSkill allows; each measured alone.
- Pain Offering (metric: army + DD total): Sacrificial Offering 1.060×, Danse Macabre 1.060×, Minion Mastery 1.007× (all Int); Uhtred's Exodus 1.018× (Lineage). No Str support helps.
- Vulnerability: 57 compatible supports, none changes PoB's numbers. Listed by function: Prolonged Duration II (Str); Heightened Curse, Ritualistic Curse, Focused Curse (Int).
- Unearth (Bone Construct + spell DPS, base 1,643): Muster 1.330× (Int), Considered Casting 1.307× (Int), Feeding Frenzy I/II 1.236× (Int),
  Brutality III 1.207× (Str), Heft 1.178× (Str), Bleed III 1.157× (Str), Heavy Swing 1.147× (Str), Culling Strike II 1.053× (Dex). Lineage: Uhtred's 1.436×, Uul-Netol's 1.372×.
- Skeletal Cleric (metric: Cleric's own EHP 4,864; PoB can't value healing): Meat Shield II 1.672× (Str), Meat Shield I 1.541×, Elemental Army 1.360× (Int),
  Hulking Minions 1.195× (Int), Minion Mastery 1.091× (Int), Infernal Legion II/III 1.063× (Str). Meat Shield is fine here: the Cleric deals no damage.
- Str budget with every Str pick: 18 + Unearth 4 + Cleric 2 + Vuln 1 = 25 of 28 (125 of 142 Str).
- The PoB code (v2.4) does not yet include these utility supports.

## 1.0 PREP (researched 2026-10-29 — decision: apply everything below in the 1.0 rebuild, NOT to 0.5.5)
Timeline: 1.0 launches Dec 11 2026 (PST). Full patch notes ~1 week before (~Dec 4). PoB 1.0 data likely at/after launch.
Plan: (1) draft guide v3.0 from patch notes (mark "from notes" vs "carried from 0.5.5"); (2) verified pass once PoB has 1.0 data.
The user wants a levelling guide they can follow blindly — verified numbers only in the final version.

Revealed at ExileCon (Nov 6 2026) — sources: maxroll "Everything New in PoE2 1.0", Output Lag, SenseOS, Sportskeeda:
- Infernalist rework: Demon Magus (demon companion that casts spells you socket into it); Infernal Hounds come in threes,
  commandable to charge and explode; new Covenant skills (Covenant of Ghorr drains Life to spawn Bloatflies).
  UNKNOWN: whether Beidat's Will / Beidat's Hand / Altered Flesh survive — check first in patch notes.
- Passive tree rebuilt: hundreds of new stats; 18 highway jewel sockets → ~60 inside notable clusters;
  Critical Hit Chance removed from the regular tree. Our 123-point tree + 25-phase order must be rebuilt.
- Support gems redesigned: adapt to the skill they support (spell/attack); Cold/Fire/Lightning Penetration merged
  into Elemental Penetration; Brutality now adds damage as extra Physical (used in most of our setups); many buffed.
- Witch gets new skills. Acts 5–6 (24 areas, 18 bosses) → new spectre candidates; spawn areas will change.
  One unconfirmed report says Interludes stop being campaign chapters.
- Atlas tree cut to ~70 nodes. Jewel crafting changes (5-mod jewels reportedly removed).

METHOD FIX FOR 1.0 — multiple copies of a minion:
PoB gem `count` = number of copies; Spirit is charged per copy, DPS shown is per minion.
Verified on v2.4 code: Excavator count 1/2/3 → reserved 145 / +49 / +49 each, 24,794 DPS per copy.
DPS per Spirit (0.5.5): Excavator 506 · Brute 178 · Sniper 178 · Frost Mage 154 · Reaver 134 · Arsonist 117 · Storm Mage 76.
Copies share one gem → no extra support-attribute cost. Our v2.x guide ran one of each type — likely far from optimal
(community builds stack Vaal Guards / Reavers / laser spectres). In 1.0: optimise copies of the best minion first,
then add types only for buffs PoB can't count (Brute Intimidate +10%, Frost Mage Command shields, Cleric healing)
and for practical reasons (Excavator very slow — move speed 11 vs median 32).

## SCOPE CHANGE (2026-10-29): class and ascendancy are OPEN for 1.0
The user will play whichever class + ascendancy makes the most efficient "many minions" army in 1.0 — not necessarily
Witch or Infernalist. Step 1 of the 1.0 rebuild = compare candidates on measured numbers, then build the levelling guide for the winner.
Comparison criteria (in priority order): (1) army size — total Spirit and Spirit sources unique to the ascendancy;
(2) survivability of player and minions; (3) army damage with copies of the best minion; (4) levelling smoothness
(how early the engine comes online); (5) gear dependence / no uniques required.
Note: in PoE2 every class can use every skill gem — class decides tree start + ascendancy only.
Candidates seen in ExileCon coverage: Infernalist (Demon Magus, 3 Hounds, Covenants; Beidat's Will = Spirit engine if kept);
Lich (0.5: Necromantic Conduit boosts minion damage); Blood Mage (new Dominate curse raises slain enemies as minions);
Knight (Duelist — one gear-able Squire: strong single companion, not an army); Acolyte of Chayula (Keeper of the Flame clone).
Also re-check the other 0.5 ascendancies in the 1.0 patch notes for minion or Spirit nodes.

## Interactive checklist guide (2026-10-29)
Published artifact: https://claude.ai/artifact/6GUVnDPmArTxy19MSkx2m1 (capabilities db + user).
Same content as the v2.8 PDF, rendered from source/checklist_data_v2_9.json (extracted from the v2.8 HTML with BeautifulSoup) into source/checklist_template_v2_9.html.
96 checkboxes: 4 ascendancy nodes, 62 gems and supports (chip colour = attribute: Str/Int/Dex/Lineage; skill/spirit/aura gems),
5 levelling spectres, 25 tree phases. Gear / rotation / stat priority are collapsible reference panels.
Ticks save to localStorage (key poe2-minion-checklist-v1) and, when signed in, to db doc data/users/<id>/checklist
{checks, updatedAt}; newer updatedAt wins; writes debounced 0.9 s, one at a time.
To update: regenerate data.json from new guide sources, rebuild from tpl.html, and publish to the same URL (keeps users' ticks if keys are unchanged).
Keys: asc:<node>, gem<row>:<name>, gem<row>:skill:<name>, lev:<act>, tree:<phase>.

## VERSIONING RULE (user request, 2026-10-29)
Bump the package version on EVERY delivery, even notes-only or packaging-only changes. Re-stamp every file that carries
the version (guide banners + footers, checklist header + <title>, gear sheet companion line), rename files and the zip folder,
and add a "What changed" entry to README. Gear sheet keeps its own series (v1.x) but bumps in step. PoB code keeps its own
number and only bumps when the build itself changes.
One zip holds everything: guide PDF, checklist HTML, gear PDF, PoB code, README, handoff, source/.
v2.9 (2026-10-29): packaging release — checklist page added, 1.0 notes, re-stamped. The v2.8→v2.9 banner text was already
present in the sources before this session's edit ran (origin unknown); output verified correct.

## v2.10 (2026-10-29) — checklist moved to Google Sheets
User has Claude account issues and does NOT want the interactive checklist hosted on Claude. The Claude-hosted page
(artifact 6GUVnDPmArTxy19MSkx2m1) is deprecated — the user may delete it; never re-publish it. Do not package HTML checklists.
Checklist = PoE2_MinionArmy_CHECKLIST_v2_10.xlsx, opened in Google Sheets (syncs phone <-> PC via Google account).
Built by source/build_checklist_v2_10.py from source/checklist_data_v2_10.json (same data as the guide).
Tabs: Start (progress via COUNTIF + setup steps + colour key), Ascendancy, Gems (62 rows, attribute-coloured), Spectres, Tree (25), Gear, Notes.
Tick cells are plain FALSE booleans; the user converts them once with Insert -> Checkbox (Google doesn't import xlsx checkboxes).
TRAP: LibreOffice recalc (xlsx skill recalc.py) rewrites FALSE cells as =FALSE() formulas, which Sheets shows as locked
checkboxes — run recalc on a COPY to verify (0 errors; totals 4/62/5/25 = 96) and ship the un-recalculated file.
Fixed: fit_v2_x.py's second open('front.html') was never renamed — fit script now reads the versioned source on both lines.

## v2.11 (2026-10-29) — checklist on GitHub Pages + Gist sync (replaces Google Sheets)
Why: Sheets updates meant re-upload + convert + re-insert checkboxes, and lost ticks. GitHub: user uploads one index.html; ticks persist.
Deliverable: UPLOAD_TO_GITHUB/index.html (built from source/checklist_template_v2_12.html + checklist_data_v2_12.json, __DATA__ placeholder).
User's site: https://<username>.github.io/minion-guide/ (repo "minion-guide", public, Pages from main / root). Username not yet known.
Sync: classic token with ONLY "gist" scope, pasted via the page's "Sync" dialog, stored in localStorage (poe2-gh-token).
The page finds its gist by filename poe2-minion-checklist.json (GET /gists, up to 5 pages) or creates a secret one (POST /gists);
id cached in localStorage (poe2-gh-gist). Content {checks, updatedAt, app, version}. Newer updatedAt wins. Saves debounced 1.2 s (PATCH),
one request at a time; pulls on visibilitychange and when back online; 401 → clear "token rejected" message.
Tested in jsdom against a mock GitHub API (source/checklist_sync_test_v2_12.js): bad token, create-once, second device finds the same
gist, A→B ticks, B untick → A on refocus. NOT tested against real GitHub (no token here) — first real run may need a fix.
KEEP CHECKBOX KEYS STABLE across updates (asc:<node>, gem<row>:<name>, gem<row>:skill:<name>, lev:<act>, tree:<phase>) or ticks won't carry over.
Note for the 1.0 rebuild: gem row indices are part of the keys, so a reordered gem table resets those ticks (fine for a new character).
Google Sheets checklist (v2.10) and the Claude-hosted page are both retired. Never re-publish to Claude.

## v2.12 (2026-11-12) — live on GitHub + repo README
GitHub username: countinbiskitsyo. Repository: MinionGuide (public). Live site: https://countinbiskitsyo.github.io/MinionGuide/
(user's other project, for style reference: countinbiskitsyo/MirrorFilter). Pages deployed and confirmed green by the user.
UPLOAD_TO_GITHUB now holds index.html + README.md (MirrorFilter-style: title, tagline, "Use it here" link, features, sync, updating, disclaimer).
About box: user to tick "Use your GitHub Pages website" (gear next to About). Token setup not yet done as of this version.
Dates: version dates now follow the real date (v2.12 = 2026-11-12).

## 1.0 REBUILD — USER REQUIREMENT: corpse-free spam skill (2026-11-12)
The user wants their main spam skill in 1.0 to SUMMON MINIONS WITHOUT CONSUMING CORPSES. Reason: in 0.5.5, Unearth (spam on E),
Detonate Dead and other corpse skills compete for corpses, so when a corpse skill is needed there are none (worst on bosses).
They loved PoE1's Summon Raging Spirits (many fast temporary minions from a spam cast); PoE2's Raging Spirits works differently
and is not what they mean. During the rebuild: survey every minion-summoning skill in the 1.0 data for "no corpse cost",
measure them (DPS, minions per cast, mana per second vs regeneration, how it plays), and design the rotation around one.
If the spam skill no longer uses corpses, Detonate Dead (or another corpse skill) can have every corpse.
IDEA 2 (user, 2026-11-12): they also loved PoE1's BALL LIGHTNING as a spammable skill. Evaluate a spam SPELL (Ball Lightning
or a 1.0 equivalent) linked to a mechanic that summons or empowers minions whenever it is cast ("summon/trigger minions on cast") —
research what 1.0 actually offers (meta gems, supports, ascendancy nodes, uniques); don't assume it exists. Compare both ideas
(corpse-free minion spam vs spell + minion-on-cast) on: army size, survivability, damage, mana per second vs regeneration, button count.
Also still open: class/ascendancy (not assumed Witch), multiple copies of the best minion, Beidat's Will status.

## v2.13 (2026-11-12) — RESTRUCTURE: the GitHub repository is now the single home of everything
Repo: https://github.com/countinbiskitsyo/MinionGuide (public). Live: https://countinbiskitsyo.github.io/MinionGuide/
START OF EVERY SESSION: `git clone https://github.com/countinbiskitsyo/MinionGuide` (github.com is reachable from bash),
read dev/HANDOFF.md, rebuild with `python3 dev/source/build_index.py`. The user no longer needs to upload zips to Claude.
Layout (STABLE names — never put version numbers in file names; uploads overwrite by name and old names would pile up):
  index.html                         the guide + checklist (built — don't hand-edit; edit the template/data and rebuild)
  README.md                          repo front page
  dev/HANDOFF.md                     this file
  dev/GITHUB_SETUP.md                user's setup/update steps (token, phone, updating)
  dev/PoB_code.txt                   PoB code (v2.4 build) — embedded into index.html by the build
  dev/source/checklist_template.html page template; version lives in <title> and the hero '.ver' line
  dev/source/checklist_data.json     guide content (from the v2.8 guide HTML; same keys → ticks persist)
  dev/source/gear_targets_fragment.html  gear targets (legend, levelling note, 10 slot blocks) shown in the "Targets" panel
  dev/source/build_index.py          template + data + gear fragment + PoB code → ../../index.html
  dev/source/sync_test.js            jsdom test vs a mock GitHub API (JSDOM=path node dev/source/sync_test.js)
  dev/source/print/                  guide_front/back.html, gear_targets.html, fit_guide.py, fit_gear.py → PDFs ON REQUEST ONLY
                                     (run from that folder; needs weasyprint + pypdf; outputs MinionGuide_print_*.pdf; stamp the
                                     version in the sources first). PDFs are NOT stored in the repo or rebuilt every version.
DELIVERY RULE: give the user ONE zip containing a folder that mirrors the repo root with ONLY the changed files.
User drags the folder's contents into Add file → Upload files → Commit. Bump the version (template + this file) every delivery.
Page v2.13: wide layout (max 1560 px; ≥1150 px = 2-column grid: Ascendancy+Spectres, Gems full, Tree full, then reference panels
half-width, Gear targets full); new panels "Path of Building code" (Copy button, clipboard + select fallback) and "Gear targets".
Checkbox keys unchanged from v2.12 (verified: identical 96 keys). Token/sync setup: not yet done by the user as of v2.13.
Retired: README.txt, versioned zips with PDFs, UPLOAD_TO_GITHUB folder, Google Sheets, Claude-hosted page.

## v2.14 (2026-11-12) — calmer colours, full width
User kept font option A (Cinzel + Crimson Pro) after seeing 4 samples (B Barlow, C Cinzel+Source Sans 3, D Alegreya SC+Sans).
User found the colours "too bold and overwhelming". Changes (CSS block at the end of checklist_template.html's <style>):
- Muted palettes (light + dark). Chips: 1px neutral border, neutral text, small coloured diamond = attribute; ticked = 18% tint + ✓.
- Nav pills, section titles, Spirit badges and the tick circles toned down.
- Width: .wrap max 2400 px. Grid: ≥1150 px 2 columns (dense), ≥1800 px 3 columns.
  Order: Ascendancy, Spectres, PoB code (top row) → Gems (full; groups in an auto-fill grid, min 520 px each) →
  Tree (full; 2 text columns ≥1500 px) → Gear, Rotation, Stat → Gear targets (full).
- The user does NOT use the page on a phone — optimise for a ~2560 px desktop.
Checkbox keys unchanged (96, identical). WeasyPrint cannot preview CSS grid faithfully — don't use it to judge the layout.

## v2.15 (2026-11-12) — page overhaul: numbered collapsible sections, gem cards, uniform grid
Template rewritten (dev/source/checklist_template.html); build reads dev/source/gems.json (structured gem loadout:
key, name, kind skill|spirit|aura, spirit, sub, sup [[name, attr, multiplier?, "or"?]], alt {key,name,kind,text}, note).
Gem checkbox keys unchanged — verified identical set of 96 keys. NEVER change keys.
Sections (display order = numbering): ① Gems (full) · ② Ascendancy · ③ Spectres · ④ Path of Building (thirds) ·
⑤ Passive tree (full, 2 text columns ≥1500 px) · ⑥ Gear targets (full; MERGED the old "Gear — what can roll where" table
into it: its Exclusive + Buy-order notes on top, then the 10 slot blocks in a grid) · ⑦ Rotation · ⑧ Stat priority (halves).
Layout: 6-column grid ≥1150 px (thirds = span 2 at ≥1800, span 3 below; PoB spans full at 1150–1800); boxes stretch to equal row height.
Every section collapsible (header button, chevron); state saved in localStorage 'mg-sections-v1' (default: ⑥⑦⑧ collapsed).
Nav: numbered pills + Expand all / Collapse all / Hide collected / Sync. Clicking a nav pill opens a collapsed section.
Each section has its own muted colour (--c1..--c8). Skill gems = bold Cinzel chips with a 2 px border in the gem colour;
supports = quiet chips with the multiplier inside; commentary on its own faint line under each gem card.
The duplicate "PoB code has 5 tree checkpoints" note was removed from Spectres (now in ④).
NOTE: the print PDFs (dev/source/print) still use the old cheatsheet numbering (① Ascendancy … ⑦ Tree) — fine for print,
but renumber if the user wants them to match the page.

## v2.16 (2026-11-12) — PoB moved to a top-bar panel; 7 sections
PoB section removed; top bar "PoB code" button toggles #pobPanel (instructions + Copy button + code), state in localStorage 'mg-pob-open'.
Sections now: ① Gems (full) · ② Ascendancy · ③ Spectres (halves) · ④ Passive tree (full) · ⑤ Gear targets (full) · ⑥ Rotation · ⑦ Stat priority (halves).
All note groups use grid auto-fit (min 380 px) so they stretch across the full section width. README.md rewritten to match.
User feedback so far: likes the look; font A (Cinzel + Crimson Pro) confirmed; wants uniform, full-width, calm colours; desktop only.

## v2.17 (2026-11-12) — Spirit budget card fills the 12th gem-grid slot
The "Reserve order" gem note now renders as a gold-accented card (.keycard) inside the gem grid (11 gems + 1 card = 12,
divisible by 2/3/4/6 columns, so no empty slot at any width). Remaining gem notes (support costs, Fiery Death) sit below as halves.
Card footer: Rabbit Idol ≈ +25 Spirit; extra copies of the best minion cost Spirit per copy. If the gem count changes in 1.0,
keep the total grid items a multiple of 12 (or add/remove info cards) so rows stay full.

## v2.18 (2026-11-12) — review pass + layout fixes
- Spirit budget card reverted: it is a note again (3 gem notes below the 11 gem cards). 12th grid slot left empty for growth (user's choice).
- All note boxes use one border colour (muted gold). The gem legend's rotated-diamond style is scoped to .glegend
  (it had been rotating the <b> labels in the gear legend: "Priority:", P, S, ◆).
- Accuracy review: game is on 0.5.5f (notes Nov 6) + hotfixes Nov 10. 0.5.5d (Sep 28), 0.5.5e (Oct 5) and 0.5.5f were bug fixes /
  supporter packs only — nothing affects this build. 0.5.5c (Sep 17) predates the v2.0 measurements. PoB-PoE2 v0.23.1 is still the
  newest v0.x release (checked with git ls-remote). Hero + README now say "still current for 0.5.5f".
- Text fixes: "Measured on the full v2.4 build" → "PoB code v2.4 build" (gear fragment); tree note "this order is new" removed
  (checklist_data.json treeNotes). Full-text scan found no other stale numbers (1.15× hit = Heavy Swing on Unearth, correct).

## v2.19 (2026-11-12) — full support re-check (PoB code v2.5)
Method: /tmp-style optimiser per gem — tier swaps, add-as-6th screening of every compatible non-Lineage support, greedy fill to 5,
improving swaps (new support must be Str, or the same attribute as the one it replaces). Config "Is the enemy Bleeding?" = ON
(Spectre, Sniper, Detonate Dead keep Bleed III, so enemies bleed). Findings:
- All tiers of a support cost the same attributes. PoB measures Feeding Frenzy II = I and Brutality III = II (no data for the extra effect)
  → guide says "use the highest tier you have"; chips show "Feeding Frenzy I/II" and "Brutality III" while KEEPING the old keys.
- Bleed IV = different gem: more melee phys vs bleeding enemies, can't cause bleeding. Brute 1.04×, Warrior 1.12×, Hound 1.14×,
  Sniper 0.82×, Spectre 0.89×, Detonate Dead 0.85×. Bloodlust (Str) gives the same gain and STACKS with Bleed IV.
- New sets: Brute FF, Bleed IV, Brutality III, Bloodlust, Muster (1.12×). Warrior FF, Muster, Brutality III, Bleed IV, Bloodlust (1.42×).
  Hound Loyalty, Heavy Swing, Brutality III, Bleed IV, Bloodlust (1.24×; optimiser wanted Muster over Loyalty — rejected: Loyalty is defensive).
  Detonate Dead +Concentrated Area 1.30×, +Unleash 1.20× (Int; Minion Pact scores higher but is on the drop list). No Str support helps DD.
  Pain Offering: Sacrificial Offering + Danse Macabre STACK (1.13×; 1.14× with Minion Mastery). Nothing else helps.
  Unearth: Bleed IV, Bloodlust, Brutality III, Heft, Muster. Spectre and Sniper sets already optimal.
  Cleric: Meat Shield II, Prolonged Duration II, Elemental Army, Hulking Minions, Minion Mastery. Infernal Legion removed (self-ignite).
  Hulking Minions does not raise the Cleric's reservation (161 with or without). Cleric skills = Heal (buff, 4 s) + Resurrect; PoB scores neither.
- Rakiata's Flow ≈ 2.5× Frost Mage (4,940 vs 1,976 with the best stand-in, Hulking). Until found: Skeletal Reaver (3,642 DPS, 25 Spirit) with
  FF, Muster, Brutality III, Heavy Swing, Bloodlust — shown as an "Alternative" chip on the Frost Mage card (key gem2:Skeletal Reaver).
- Key changes: removed 10 (gem1 Bleed III/Heavy Swing, gem4 Hulking/Heavy Swing/Bleed III, gem5 Heft/Bleed III, gem9 Bleed III/Heavy Swing,
  gem10 Infernal Legion III); added 14. Total checkboxes 100. Template supports an optional display label (sup[4]) separate from the key.
- PoB code v2.5 (dev/PoB_code.txt): new sets, Reaver group (disabled), enemy-bleeding config ON, rewritten Notes. Spirit 145/165 and EHP 1,352
  unchanged; DPS figures rise (Pain Offering supports + bleeding config): Spectre 29,634, Brute 9,334, Warrior 5,691, Sniper 5,280,
  Frost Mage 5,958, DD 25,833. Older absolute numbers on the page are "same-setup" comparisons; the Spectre card no longer quotes 24.8k.

## v2.20 (2026-11-12) — ticked chips slightly bolder
Ticked chips: 30% tint (was 18%), solid border in the gem colour (+0.5 px inset so no layout shift), bolder 14 px ✓.
Ticked skill-gem chips: 42% tint (was 32%). Unticked chips unchanged. User asked for "only slightly" — don't push further without asking.

## v2.21 (2026-11-12) — tier ranges on chip labels (display only; keys unchanged)
Labels via sup[4]: Bleed III → "Bleed I–III", Brutality III/II → "Brutality I–III", Feeding Frenzy I → "Feeding Frenzy I/II",
Meat Shield II → "Meat Shield I/II", Prolonged Duration II → "Prolonged Duration I/II". Bleed IV stays alone (different job).
PoB 0.23.1 tiers in data: Bleed I–IV (no V), Brutality I–III, Feeding Frenzy I–II, Meat Shield I–II, Prolonged Duration I–II,
Rapid Casting I–III, Culling Strike I–II, Infernal Legion I–III. Tiers note rewritten to explain ranges.

## v2.22 (2026-11-12) — higher tiers NOT to use, made explicit
Only Bleed IV is a higher tier to avoid: Spectre (−11%), Sniper (−18%), Detonate Dead (−15%) — it can't cause bleeding and only boosts melee;
those three also keep enemies bleeding for the melee minions. Their Bleed chips show "not IV"; each card note has a "⚠ Not Bleed IV" line.
Rapid Casting III (per different spell cast recently; config multiplierNonInstantSpellCastRecently): DD 5th slot over the 4-support set
= 1.00× (0 spells), 1.18× (2), 1.27× (3), 1.36× (4) vs Unleash 1.20×, Rapid Casting II 1.18×, Considered Casting 1.17×, Controlled Destruction 1.12×.
→ DD slot 5: Rapid Casting III (new key gem6:Rapid Casting III), or Unleash if you rarely cast 3+ different spells. PoB code v2.5 still has Unleash.
TRAP: the first calculation right after loading a build can be stale — always measure twice / discard the first reading.

## v2.23 (2026-11-12) — tooltips + auto-tick parent skill gem
Tooltips: custom #tip element (hover after 180 ms, keyboard focus, Esc/scroll hides). Gem chips show name + tier label, kind
(Str/Int/Lineage support, skill gem, reserves Spirit, Spirit gem), the in-game description (dev/source/gem_descriptions.json,
extracted from PoB grantedEffect.description; "Bind Spectre" written by hand) and "Why here" = gems.json sup[5] (53 support reasons;
skill chips explain Spirit; alternatives use their alt text). Anything else can carry data-tip="…" (top-bar buttons, tick buttons,
Spirit badges, "or"). All 67 gem chips verified to show description + why.
Auto-tick: ticking a support (non-.main chip) inside a .gcard also ticks that card's .ghead .chip.main. One way only; Alternative
chips are .main inside .galt, so they don't trigger it and aren't triggered. (sync_test totals shift by 1 because of this — expected.)
Warrior Hulking trade-off measured (Warrior Life +20%, Spirit unchanged 145): instead of Muster −16%, FF −8%, Bleed IV −8%,
Bloodlust −8%, Brutality −2.4% → card note offers "Hulking instead of Brutality" (Int: costs 1 attribute node).

## v2.24 (2026-11-12) — socket compatibility verified; Cleric fix; Discipline removed; PoB code v2.6
Compatibility test = calcLib.canGrantedEffectSupportActiveSkill against each group's active (summon) skill — the same test PoB's
gem picker uses. ALL supports on every card pass EXCEPT Prolonged Duration on the Cleric (and Loyalty, never recommended there).
Cleric's 28 compatible non-Lineage supports include Rapid Casting I–III, Magnified Area, Last Gasp, Sacrificial Lamb, Deathmarch,
Meat Shield, Elemental Army, Hulking, Minion Mastery. Rapid Casting II = +11% Heal casts (1.79 → 1.99/s); Rapid Casting III = 0
(counts the PLAYER's spells). → Cleric: Meat Shield II, Rapid Casting II, Elemental Army, Hulking Minions, Minion Mastery.
LESSON: never add a support by reasoning alone — always run the compatibility test.
Discipline: Gems.lua Tier = 0 (not cuttable). Only source: unique Stoic Sceptre "Sylvan's Effigy" (req 62, Runes of Aldur):
"Grants Skill: Level (1-20) Discipline". Removed the Cleric-card alternative (key gem10:Discipline gone); explanatory gem note added;
"Discipline needs 30 Str" and "Discipline if it fits" removed. PoB group relabelled "not used".
Gem tiers (Gems.lua Tier; = Uncut Skill Gem level needed): Sniper 1, Unearth 1, Frost Mage 5, Pain Offering 5, Detonate Dead 7,
Vulnerability 7, Reaver 9, Despair 9, Brute 13, Cleric 13. Warrior: sceptre implicit. Hound: ascendancy. Shown in skill-gem tooltips.
PoB code v2.6: DD slot 5 = Rapid Casting III; Cleric supports as above; config multiplierNonInstantSpellCastRecently = 3 (+ enemy
bleeding ON). Verified twice: DD 27,162; others unchanged (Spectre 29,634 …); Spirit 145/165; EHP 1,352. 100 checkboxes.

## v2.25 (2026-11-12) — button diet + Discipline correction
Discipline: user found (Fextralife wiki) it IS cut from a level-19 Uncut Spirit Gem (char level 84). PoB's Gems.lua Tier = 0 is NOT
reliable for spirit-gem availability — don't infer "not cuttable" from Tier 0 again. Effect (PoB): "you and Allies in your Presence
gain additional Total ES" (309 at gem 19, 328 at 20). Unknowns: Spirit cost (none in PoB data) and attribute requirement
(PoB calcLib.getGemStatRequirement: 13 Str / 29 Int at gem 19; wiki header 58/149, wiki table 45/114). Note tells the user to check the gem.
Button values (PoB code v2.6, total = minions 55,897 + DD 27,162 = 83,059): Pain Offering off → 0.737× (+36%); DD = 32.7% of total;
Intimidate (Shattering Roar, config conditionEnemyIntimidated) +10.0%; Vulnerability off → 0.946× (+5.7%); Unearth 5,828 = 7.0% raw
(competes for corpses with DD); Gas Arrow (Sniper skill 2) 1,062 DPS ≈ 1%; Bonebreaker (Brute skill 2) 4,880; Ice Armour/Shattering Roar 0 DPS.
→ Rotation: mapping Pain Offering + Detonate Dead; bossing + Shattering Roar; optional Vulnerability. 3 buttons ≈ 87%, 4 ≈ 92%.
Automation options (Spirit at gem 20): Cast on Dodge 100, Blasphemy 60 per curse, Cast on Minion Death 30 (can't socket minion spells) —
none fit the 20 spare Spirit. Unearth card kept (optional, keys unchanged).

## v2.26 (2026-11-12) — Unearth kept (user's spam button)
User: Unearth is their spam skill and its temporary Bone Constructs matter to them. Agreed: PoB counts only their 7% damage, not
their value as extra bodies; corpse competition with Detonate Dead is real only on bosses (mapping has plenty of enemy corpses).
Rotation now: mapping Unearth (spam) + Pain Offering + Detonate Dead; bossing Pain Offering + Shattering Roar + Detonate Dead,
Unearth once corpses pile up; Vulnerability optional; skip Gas Arrow and Ice Armour. Unearth card sub = "your spam button".
LESSON: the user's play preferences outrank a pure damage ranking — present cuts as options, not verdicts.

## v2.27 (2026-11-12) — "How to play" from the user's in-game stats (section ⑥ renamed)
User's character (screenshots, Forbidden Rites league): level 82 Infernalist "Tevelsa". Str 152, Dex 57, Int 136. Life 2,585
(1,938 unreserved, 647 reserved — Beidat's Will only, Hand not yet). ES 5,099, recharge 637/s, delay 4 s. Mana 776, regen 129.1/s.
Spirit 458/464 used (multiple copies of minions — buff bar counts 3,3,2,3,3,2). All res 75% incl. chaos (overcap: fire 80, cold 101,
light 103, chaos 76). Armour 11%, evasion 13%, block 25%, movement +26%. Recoup: 9% damage, 20% elemental.
→ Holding E (Unearth ≈ 100 mana/s at gem 20) IS sustainable with 129/s regen — the earlier gearless warning (27/s) no longer applies;
mana-regen gear rows NOT needed. Section ⑥ is now "How to play": mapping (hold E, tap Pain Offering + Detonate Dead), bossing
(open PO + Shattering Roar, save first corpses for DD), staying alive (ES 4 s delay → roll away), keys (E Unearth, W/R PO/DD, Q Roar).
Key letters are a suggestion — the user's actual bindings weren't identified from the screenshots.

## v2.28 (2026-11-12) — user's key layout + mapping/bossing plans with keys
User bound: E Unearth (hold), W Pain Offering, R Detonate Dead, Q Shattering Roar (Brute command), Right-click Vulnerability.
Mapping = 3 buttons (E, W, R); Q + right-click only on rares and map bosses. Bossing = all 5, with an explicit order and a
"drop Vulnerability first, then Roar" rule. Brute and Vulnerability card notes updated to match.

## v2.29 (2026-11-12) — Charm ×3 block in ⑤ Gear targets (page only)
From PoB Bases/flask.lua (charm bases: trigger, 3 s immunity / 4 s res) and ModCharm.lua (prefixes: Recover Life when Used up to
285–350 "Evergreen", Also grants Guard up to 355–500 "Sunburst", increased Duration up to 36–40% "Experimenter's"; suffixes:
increased Charges 63–70%, reduced Charges per use 15–17%). Uniques (Dawn of the Hunt): Beira's Anguish (Dousing; ignited ground
= 500% max Life fire, charge on kill) and Arakaali's Gift (Antidote; recovers 15–20% of the other flask's amount).
Recommendation: Thawing, Stone, Silver; swap Beira's in for Silver on fire/ignite maps; prefer Guard > Life > Duration prefix.
The PRINT gear sheet (dev/source/print/gear_targets.html) does NOT have the charm block yet — add it before the next print run.


## v2.30 (2026-11-12) — 'Planned for 1.0' note added to ⑥ How to play (corpse-free spam skill requirement; see the 1.0 REBUILD section above).

## v2.31 (2026-11-12) — 'Planned for 1.0' note now lists both ideas (corpse-free minion spam; Ball-Lightning-style spell + minions on cast).

## v2.32 (2026-11-12) — "Spam skills (E)" note in ⑥ How to play
Survey of all cuttable non-persistent spells in PoB 0.23.1 data: Unearth is the ONLY spam spell that creates minions (uses corpses).
Player-spell DPS on this build (gem 20, no supports): Bonestorm 1,106 (channel), Firestorm 737, Ember Fusillade 647 (2.5 casts/s,
84 mana/s), Comet 550, Essence Drain 523, Ball Lightning 300, Flame Wall 265, Frostbolt 250, Fireball 248, Arc 199, Spark 175;
Unearth 1,911 bare / ~5,800 supported. Army ≈ 83,000 → damage spells add < 1%. User keeps Space for dodge-roll; spam stays on E.

## v2.33 (2026-11-12) — Arbiter of Ash help (user is dying to mechanics; slower reactions)
Max fire res sources in PoB 0.23.1 data: shield suffix +1/+2/+3% (Bushfire / Molten Core / Solar Storm); Ruby (strjewel) suffix
"of the Phoenix" +1%; Soul Core of Puhuarte in gloves +1%; Thane Myrk's Rune of Summer in weapon "Bonded: +2%"; tree notable
Unnatural Resilience +2% (needs 5 red supports; 22 points away — rejected); Molten Carapace (while Ignited; 13 away — rejected).
→ new gear block "Maximum fire resistance — for Arbiter of Ash" (to ~82%). Charm note: swap Beira's Anguish in for Silver.
Reaver alternative text: also swap in for Arbiter (chill → beam/Flame Seed overlap bug, reported by poe2hub citing the official forum).
How to play: "Arbiter of Ash — survive first" note (before/during plan; W + dodge only during mechanics; Flame Seeds: go inside
the ring; phase-2 projectile ring: move away from the army; full heal at phase 2). Sources: mobalytics, poe2hub, expcarry,
timesaver, ezg (search 2026-11-12). Avoid stratlore.com — its Arbiter page describes a different (likely invented) fight.

## v2.34 + Boss guide v1.0 (2026-11-12) — separate Boss guide page
User wants boss tactics kept OUT of the build guide (build guide = levelling/building reference). New page bosses.html (repo root),
built by build_index.py from dev/source/bosses_template.html with the main template's <style> injected (__STYLE__), so both pages
share one look. Links: main top bar "Boss guide →" (a.tog, data-tip); boss page "← Minion guide". Boss page has its own collapse
memory (localStorage mg-boss-sections-v1), no checkboxes, its own version line ("Boss guide v1.0").
Chapter 1 = Arbiter of Ash: ① overview ② before you go (max fire res table → ~82%, Beira's for Silver, Reaver for Frost Mage, EHP)
③ your buttons in this fight + what resistance can/can't fix ④ phase 1 attacks (incl. Hallways/fire winds: 7 tips) ⑤ phase 2 attacks.
Tags per attack: one-shot / fire-reducible / physical. Content paraphrased from Mobalytics, PoE Vault, PoE2 Hub, Gamers.Wiki,
ExpCarry, Timesaver (searched 2026-11-12). Main guide: Arbiter note, max-fire-res gear block, and Arbiter lines on the Charm block
and Reaver alternative replaced by pointers to the Boss guide. User status: dying to Hallways (fire winds), hasn't reached phase 2.
Future bosses → add chapters (sections) to bosses_template.html; bump "Boss guide vX.Y" separately from the main guide version.

## v2.35 (2026-11-12) — ZIP NAMING RULE (user request)
Every delivery zip is named MinionBossGuide_v2_##.zip (version with underscores), and the folder inside it has the same name
(MinionBossGuide_v2_##/). It contains only the changed files, laid out like the repo root. Applies to all future versions,
including the 1.0 rebuild (continue the numbering, e.g. v3_0 for the first 1.0 release).

## v2.36 (2026-11-12) — ZIP NAMING RULE, CORRECTED (supersedes the v2.35 rule)
- Build guide changes (index.html, checklist sources, PoB code, README, HANDOFF) → MinionBuildGuide_v2_##.zip, numbered with the
  build guide's version (template <title> + hero .ver line).
- Boss guide changes (bosses.html, bosses_template.html) → MinionBossGuide_v1_##.zip, numbered with the Boss guide's own version
  ("Boss guide vX.Y" in bosses_template.html).
- If one delivery changes both, deliver TWO zips. The folder inside each zip has the same name as the zip and contains only the
  changed files, laid out like the repo root. HANDOFF.md/README.md go with the build-guide zip.
- 1.0 rebuild continues the series (build guide v3_0 …). The v2.35 zip was misnamed MinionBossGuide_v2_35 (build-guide-only content).

## v2.37 (2026-11-12) — catch-up release
User's site was still on v2.32 (v2.33–v2.36 never uploaded). MinionBuildGuide_v2_37 = every build-guide file changed since v2.32:
index.html, README.md, dev/HANDOFF.md, dev/source/{checklist_template.html, checklist_data.json, gems.json,
gear_targets_fragment.html, build_index.py}. Pair it with MinionBossGuide_v1_0 (bosses.html, bosses_template.html, build_index.py).
LESSON: ask which version the site shows before assuming earlier zips were uploaded; offer a catch-up zip when they weren't.

## v2.38 + Boss guide v1.1 + PoB code v2.7 (2026-11-12) — Reaver replaces the Frost Mage
User has no Rakiata's Flow (Lineage; drops only from Manoki, the Chosen — Jade Isles anomaly map, ~1 in 12–15 kills with setup,
trades for 100–195+ Divines). Re-measured on PoB code v2.6: Frost Mage with Rakiata 6,249 (195/Spirit), without 2,491 (78);
Reaver 4,390 with Heavy Swing, 4,710 with Bleed IV + Bloodlust when BOTH were enabled (6 minion kinds → bigger Muster);
in the real v2.7 army (Frost Mage off) the Reaver does 4,492 (180/Spirit).
Card gem2 is now the Reaver (key gem2:Skeletal Reaver — reuses the old alternative key); the Frost Mage is the Alternative
(key gem2:skill:Skeletal Frost Mage, kept). Kept ticks: gem2:Feeding Frenzy I, gem2:Muster. Dropped keys: gem2:Rakiata's Flow,
gem2:Cold Attunement, gem2:Elemental Focus. New: gem2:Brutality III, gem2:Bleed IV, gem2:Bloodlust.
Budget with the Reaver: Str 21 supports (+7 utility = 28 → 140 of 142 Str), Int 12 (60 of 72 → 2 Int picks free), Dex 0,
Lineage slot free. Spirit 138/165 (27 spare). Ice Armour references removed from How to play. Levelling "Army by Spirit" updated.
Boss guide v1.1: the Arbiter minion line now applies only if the user runs Frost Mages.
PoB code v2.7: Reaver group ON (FF, Muster, Brutality III, Bleed IV, Bloodlust), Frost Mage group OFF, notes updated.
LESSON: Muster depends on how many minion KINDS are summoned — measure swaps with the replaced minion disabled.

## v2.39 + PoB code v2.8 (2026-11-12) — exact gem names (no tier ranges)
User wants every chip to name EXACTLY which gem to get. From sup_*.lua constantStats: Feeding Frenzy I = +30% more minion damage,
+20% more taken; II = +30% / +15% taken (strictly better). Brutality II = 30% more phys; III = same + 20% chance to ignore phys
damage reduction (strictly better). Meat Shield I −35%/−35%, II −40%/−40%. Bleed III = 100% bleed chance. Rapid Casting II = +20%
cast speed. Support gem tiers (Gems.lua Tier = Uncut Support Gem level): FF I 3 / II 4, Brutality I 1 / II 2 / III 5, Bleed I 1 /
II 3 / III 5 / IV 5, Meat Shield I 1 / II 3, Prolonged Duration I 1 / II 3, Rapid Casting I 1 / II 4 / III 5, Muster 3, Heft 5,
Heavy Swing 4, Hulking 4, Minion Mastery 5, Concentrated Area 1, Elemental Army 1, Loyalty 2, Sacrificial Offering 3, Danse Macabre 2,
Unleash 1, Heightened Curse 1, Ritualistic Curse 3, Focused Curse 2 (Bloodlust shows Tier 0 — data quirk).
Chip labels (sup[4]) now exact: "Feeding Frenzy II", "Brutality III", "Bleed III", "Meat Shield II", "Prolonged Duration II",
"Rapid Casting II" (keys unchanged). Tooltips add the stand-in rule and "Gem tier N: cut from an Uncut Support Gem of level N+".
"Tiers" note rewritten as "Exact gems". PoB code v2.8: Feeding Frenzy I → II everywhere (6), Brutality II/Meat Shield I → none left.
NOTE: PoB values FF II = FF I and Brutality III = II (it doesn't model the extras) — never present them as "equal" to the user.

## v2.40 (2026-11-12) — no stand-ins
User: "I don't want stand-ins. I want the ideal gem." Removed every lower-tier / "until you can cut" suggestion from tooltips and
notes; each chip and tooltip names only the ideal gem, its effect and its Uncut Support Gem level. Do not reintroduce stand-ins.

## v2.41 (2026-11-12) — "Until then" sidenotes restored (user changed their mind; supersedes the v2.40 rule)
Chips still name only the IDEAL gem. Each tiered support's tooltip ends with an "Until then:" line naming the lower tier to use
meanwhile (FF II→I, Brutality III→II/I, Bleed III→II/I (never IV), Bleed IV→Bleed III, Meat Shield II→I, Prolonged Duration II→I,
Rapid Casting II→I, Rapid Casting III→Unleash). The "Exact gems" note mentions it once.

## v2.42 (2026-11-28) — 'START HERE' current-state summary added at the top of this file; standalone copy delivered.

## v3.0 + PoB code v3.0 (2026-12-11) — 1.0 rebuild: Druid / Shaman
Measured in PoB-PoE2 dev (1.0 tree + gems, 2026-12-11) with the Muster patch. Class comparison, support optimiser (greedy 5 slots,
metric DPS per Spirit, Tier>0 non-Lineage supports), spectre survey (all spectres with a spawn location × every skill, bare),
greedy tree. Page: new data for every section, Dex legend + .aD style, checklist storage key → v3 (poe2-minion-checklist-v3, Gist file
poe2-minion-checklist-v3.json) so 0.5.5 ticks don't carry into the new character. 77 checkboxes. Harness committed under dev/pob_harness/.

## v3.1 + Boss guide v1.2 + PoB code v3.1 (2026-12-11) — corrected spectre damage, Brute + Raging Spirits army
Found PoB's 1.0 spectre spell bug (above). Army re-ranked by DPS per Spirit with an exhaustive 5-of-top-14 support search:
Raging Spirits ≫ Ravenous Swarm > Brute (197) > Excavator (170) > Sniper (163) > Vaal Guard (112). Army = 6 Brutes + RS + Swarm + 1 Excavator
(Muster kind) + Sniper + Warrior + Cleric. Tree re-optimised with RS uptime limited by mana regeneration. Keystones all measured (none better).
Unique survey added to gear notes. Boss guide v1.2: no charms, E = Ember, RS weak vs a fire boss, Frost Mage line removed.
Page: tree title shows the phase count from data. Checkbox keys kept (gemN indices unchanged per gem); storage key still v3.

## v3.2 (2026-12-11) — Boss guide merged into the main page as a tab
index.html has two tabs: "Build guide" (sections ①–⑦) and "Boss guide" (boss chapters). Boss content lives in
dev/source/boss_sections.html (plain section markup, injected at __BOSS__ by build_index.py); bosses_template.html is retired.
bosses.html is now a tiny redirect to index.html#bosses (old links keep working). Tab choice remembered in localStorage 'mg-tab';
#bosses opens the boss tab. Expand/Collapse all act on the visible tab; Hide collected and the progress bar hide on the boss tab.
Boss collapse state now shares 'mg-sections-v1'. Tested in headless Chrome: tab switch, nav, collapse, memory, redirect, no JS errors.
Future bosses: add <section class="sec …"> chapters to boss_sections.html (ids must not clash with build section ids).

## v3.3 (2026-12-11) — availability level on every gem chip
Small muted "Lv N" tag on each skill / support chip (gems.json: gem field "lv", support array index 6), also in the tooltip.
Skill gems: character level required at gem level = tier (PoB levels[tier].levelRequirement; Bind Spectre tier 7 → 22, Brute/Cleric 13 → 52).
Supports: "~Lv" = area level where that Uncut Support Gem tier starts dropping, 1/16/33/45/55 for tiers 1–5 (pre-1.0 community data,
re-check for the 6-act campaign). After regenerating gems.json with make_guide.py, run dev/pob_harness/add_levels.py.

## v3.4 + PoB code v3.2 (2026-12-12) — 4 buttons, full skill/Spirit-gem survey, Mind Over Matter back
User: no Witch carry-overs, ≤4 buttons. Surveyed ALL 586 skill gems (allgems via PoB); measured every curse (cast and in Blasphemy),
every Tier>0 Spirit buff, offerings, warcries and marks against the army (cand.lua; +500 Spirit headroom, cost converted to lost Brutes).
Results: Pain Offering +49%, Vulnerability +12%, Intimidate (Q) +10%, Sniper's Mark +4%; other curses ≤ +5%; Blasphemy+Vuln +7% but
60 Spirit → net −3%; NO Spirit buff adds minion damage (defensive ones like Barkskin/Time of Need aren't modelled by PoB; Ghost Dance scales
with evasion — not for us). Detonate Dead dropped → 4 buttons. Ember Fusillade kept at GEM LEVEL 5 = 6 mana/cast (37 at lvl 20) — cheapest
fire spell per cast of 12; mana no longer limits Raging Spirits, so the tree re-run (treeopt4, EMBERCOST 6) took Mind Over Matter again.
Warrior supports re-searched exhaustively (free Spirit): Muster, FF II, Hulking Minions, Pure Brutality, Heavy Swing (4,239 vs 3,825).
Numbers: army 126,810 (−5% vs v3.3), EHP 8,238 (+32%), ES 5,961, Life 1,546, Spirit 397/400,
mana regen 17.3/s (MoM halves it; RS needs ~6/s). Raging Spirits 12 alive, 6.3 s. Attribute nodes: first 20 Int, next 1 Dex, rest Str.
Not checked: Raise Zombie / Unearth / Tame Beast (buttons or corpse-based); Sacrifice, Cast on Minion Death automation ideas.
Generation order: report2.lua → export.lua → make_guide.py (env NINT, NDEX) → add_levels.py → build_index.py.

## v3.5 + PoB code v3.3 (2026-12-12) — exhaustive tree search
treeswap2.lua: hill-climb from a greedy tree. For each allocated notable/keystone: dealloc it, prune dangling non-notable leaves,
refill freed points greedily (candidates: all notables/keystones + ~2,000 non-attribute small nodes with minion/Spirit/ES/Life/res/mana/
reservation/armour/recovery text, path ≤ 8) using PoB's getMiscCalculator (addNodes override; ~20× faster than full recalcs; same picks).
Accept only if full score ln(army)+ln(EHP) rises; repeat passes until none improves. Two runs: from tree G (A2) and tree F (B2).
A2 (chosen): army 152,781 (+20% vs v3.4) and EHP 8,310 (+1%) — better on both. B2: +23% army, −5% EHP.
Many notables replaced by small minion-damage / ES nodes. order.lua re-sequences the final node set into a levelling order (best
gain/point within the set); make_guide.py groups small nodes into the next notable's phase (20 phases). Attribute nodes: first 24 Int.
Known quirk: treeswap's restore() can drop attribute overrides, so its logged FINAL score is slightly low — always re-measure via final.lua.

## v3.6 + PoB code v3.4 (2026-12-12) — minion survival + league-start procedure
Audit (audit.lua): every minion-defence notable scored exactly 0 in v3.5 because the score had no minion-survival term; Brutes had
3,143 EHP and 8% fire res. PoB can't model: Gravedigger, Restless Dead (revive speed), Hidden Hand / Endless Dance (Puppet Master,
Command-skill stacks), Archon of Undeath (partial), Lust for Sacrifice (needs 2 Offerings), Commanding Rage, Necrotic Touch, Embrace the Night.
treeswap3.lua: score + WMIN·ln(Brute minion TotalEHP). Runs WMIN 0.5 / 1 from A2 kept trading player ES away for more minion EHP
(army 106k, EHP 6.4k, minion EHP 35–45k) — rejected. Chosen A3 = A2 + first accepted swap only (treeswap3s.lua STOP1 dumps it):
−Insightfulness, +Necrotised Flesh, Holy Protector, Dead can Dance, Living Death, Silent Guardian, Crystalline Flesh, Left Hand of Darkness.
Numbers: army 129,857 (−15% vs v3.5), EHP 7,384 (−11%), ES 5,182, Life 1,544, Spirit 397/400, Brute EHP 18,272 (×5.8), fire res 83%,
chaos 30%, Raging Spirits EHP 3,827 (×5.8). Attribute nodes: first 26 Int, next 1 Dex, rest Str. 26 phases. tree_order.log = orderA3.log.
Manual verdicts in the tree notes: Gravedigger/Restless Dead optional swaps; the rest skipped.
report2.lua now writes R.minion (BruteEHP, BruteLife, BruteFire, BruteChaos, RSEHP). make_guide.py reads TREELOG env (default orderA3).
dev/LEAGUE_START.md: permanent procedure for Claude. Page: "New league kit ⤓" button builds a Markdown file client-side
(LEAGUE_START.md embedded via build_index.py as D.league + gems, ascendancy, tree phases, notes, PoB code, tick count).

## v3.7 + PoB code v3.5 (2026-12-12) — survival-first re-score, ES vs Life measured, kit is a zip
Adam: his survival near the top, minion survival close behind (minions resummon, but all dead = 0 DPS); nine words (Synergy,
Efficiency, Optimal, Minion army size, Minion DPS, Minion survivability, My survivability, My Spirit, Effectiveness) — not ordered.
treeswap4.lua score: ln(army) + 1.5 ln(EHP) + 0.5 ln(SecondMinimalMaximumHitTaken) + 0.3 ln(regen + ½ ES recharge)
+ 1.5 ln(mEHP/(mEHP+5000)) [uptime; a plain ln(mEHP) term kept buying minion EHP to 41k for −46% army — rejected].
Checkpoint/resume: CKPT file written after every pick/accept (the cloud session kills background jobs between messages).
gear.lua: full gear profiles ES / LIFE / HYB / ESL with equal affix budget; config caps all resistances (+150%).
Greedy-from-scratch EHP (old weights): ES 31.4k, ESL 20.1k, HYB 20.6k, LIFE 13.4k at equal army → ES chosen; then two ES hill-climbs
(from v3.5 tree A2 and from greedy). A2-start won (34.04 vs 33.94). Tree E = orderE.log.
Numbers (ES gear, capped res): army 121,145; EHP 36,560 (v3.5 33,671; v3.6 29,551); ES 13,387; Life 1,374; Spirit 397/400;
Brute 7,860 DPS, EHP 15,411 (v3.5 3,143; v3.6 18,272), fire res 83%, chaos 0%; RS 3,201 EHP. +100 ES 1.045× EHP vs +100 Life 1.011×.
Attribute nodes: first 14 Int (rings carry +Int), 1 Dex, rest Str. 24 phases.
New league kit: client-side store-only ZIP (CRC32 in JS): 00_READ_ME_CLAUDE.md, LEAGUE_START.md, build_snapshot.md, PoB_code.txt,
progress.json, dev/HANDOFF.md, README.md, dev/pob_harness/* (fetched from GitHub Pages; list embedded by build_index as D.harness).

## v3.8 (2026-12-12) — full re-check, 1.0 boss tab, page per tab
- Supports re-searched exhaustively on tree E + ES gear (combo.lua, c8_*.txt): Brute, Raging Spirits, Excavator, Sniper, Warrior unchanged;
  Ravenous Swarm: Minion Mastery replaces Rapid Attacks II (6,701 DPS). Vaal Guard spectre supported: 4,911 DPS / 45 Spirit vs Excavator 8,486 / 54.
- Minion gem survey (minsurvey.lua): Brute 55.7 bare DPS/Spirit > Sniper 49.1 > Reaver 35.4 (Unearth/Raise Zombie need corpses + a button).
- Spectres (spec3.lua, 633 skills, campaign spawnLocation): Act 1 none (gem ~Lv 22), Act 2 Sun Clan Scavenger / Serpent Shaman,
  Act 3 Vaal Guard (Utzaal, grenade), Act 4 Zealous Excavator (keeper), Acts 5–6 nothing better.
- Example gear now ES2 (gear.lua) = realistic top rolls from ModItem.lua (flat ES +96, %ES 100–110%, life +159–250). Finished tree:
  EHP 43,937, ES 16,541, Life 1,374; ES+Life gear 28,279; Life+Armour 14,819. Old trees in ES2: v3.5 40,612, v3.6 35,379.
- Stat priority = modscore.lua composite (same score as the tree); jewels (jewelmods.txt, 191 mods): Sapphire %ES, minion damage,
  minion attack/cast speed, minion chaos res; Ruby minion life/phys DR. Flasks (ModFlask.lua): life flask "Life Recovery to Minions",
  ailment-immunity suffixes (no charms). Gear: sceptre % Spirit up to 65%, body +61 Spirit, amulet +50; Bones of Ullr (not Thunderstep) = Undead reservation boots.
- Boss tab: make_bosses.py generates boss_sections.html from PoB Data/WorldAreas.lua bossVarieties (85 entries: 67 campaign bosses + 13 league
  champions; Acts 1–6) + tips from conquestcapped/maxroll/game8 1.0-era guides; Act 6 tips general (new, undocumented). Endgame page keeps the Arbiter breakdown.
- Page: every build section and every boss act is its own page (nav tabs, hash + localStorage); Expand/Collapse only on boss pages;
  "Copy PoB code" copies on click (dialog with selected text only if the clipboard is blocked); header shows "Guide vX.Y · updated date".

## v3.9 (2026-12-12) — army re-optimised around spectres, tree re-checked, Act 6 + pinnacle data
- Supported spectre search (combo2.lua, SPECID/SPECSK): DPS/Spirit Diretusk Boar 226 (14,941/66), Sun Clan Scavenger 222, Serpent Shaman 196,
  Brute 192, Tombshrieker 180, Excavator 157, Vaal Guard 109. Unsupported ranking (spec3) was misleading — always rank supported, full build.
- Rule assumed: ONE spectre type, any number of copies (copies confirmed by guides; several different spectre gems unconfirmed).
- armyopt.lua: spectre type × copies × Brutes scored with the full composite; Spirit check = sum of groupStats (PoB caps SpiritReserved!).
  Winner 3 Boars + 2 Brutes (+4% army, +43% front-line EHP vs 1 Excavator + 6 Brutes on tree E).
- treeswap5.lua (ARMY='boar') hill-climb from tree E: +Bastion of the Forest, +Iron Slippers, Fleshcrafting for Crystalline Flesh → tree F
  (orderF.log, 25 phases). Final: army 112,305, EHP 51,439, ES 16,796, Life 1,431, Spirit 377/400, Boar EHP 18,249, Brute EHP 12,122
  (fire 66%). Attribute nodes: 13 Int, 1 Dex. Env for all scripts: dev/pob_harness/ENV39.txt.
- Boss tab: Act 6 mechanics (outputlag.com), life multipliers + weakest element for 64 campaign bosses and the 1.0 pinnacle list (metabot.gg).
- Guide: levelling army plan per act, "check these in your first hours" list (How to play).

## v3.10 (2026-12-12) — phone layout + boss-tip fix
- Fixed: v3.9 boss entries showed "{li}"/"{nb}" (f-string broke in make_bosses.py line 90) — tips restored.
- Phone layout (@media max-width:760px): single-column gem cards, notes and gear slots; nav tabs scroll, buttons wrap below;
  tables scroll sideways; smaller paddings. Tested at 390×844: no page wider than the screen, no JS errors.
- Delivery rule update: the page is now desktop AND phone. Check both (2560 and 390 wide) before every delivery.

## v3.11 (2026-12-12) — explicit gem level tags
- Tags now say what each number is: skill gems "Uncut N · zone A+ · char C" (tier = Uncut Skill Gem level; A = area level where it starts
  dropping, poe2wiki table: 1/4/7/11/15/19/23/27/32/37/42/47/53 for levels 1–13; C = levelRequirement at gem level N in 1.0 data);
  supports "Uncut N · zone A+" (Uncut Support Gem levels 1–5 drop from area 1/16/33/45/55; supports have no character requirement).
  Skeletal Warrior = "from sceptre". Tooltips give the full sentence. Spectre tier 7 from 1.0 patch notes (gem not in PoB data).
- Checked: Elemental Penetration real gem is Tier 2 and Skeletal Sniper Tier 1 (Tier 0 entries in Gems.lua are legacy ids).

## v3.12 (2026-12-13) — spam-spell options on How to play
- Raging Spirits 1.0 rule: "Fire Spells you use yourself"; area spells 1 spirit per 1.5 m radius, projectiles 1 on hit, max 2 per cast.
- Every Spell+Fire skill in the data checked (spam.lua): gems Tornado, Ember, Firestorm, Fireball, Living Bomb, Flame Wall usable;
  Volcano/Flameblast (release), Incinerate (needs fuel), Elemental Weakness (90+ mana/s), Snap/Detonate Dead ruled out; staff/wand spells
  need main-hand weapon (wand can't be off-hand: CalcSetup.lua); Ball Lightning lacks the Fire tag. Spirits of Solerai 30 Spirit (23 spare).
- User hasn't picked a spam spell yet: guide still uses Ember on E, Shattering Roar on Q. If Tornado on Q: Roar → E.

## v3.13 (2026-12-13) — Minions + Skills tabs (no redundancy)
- Tabs: ① Minions (army table from report2 groups incl. per-group EHP, 7 minion gem cards ordered Boar first, Spirit budget, army choice,
  PoB Muster note, Gone in 1.0, levelling army, spectres-by-act ticks [keys lev:* unchanged], spectre notes) · ② Skills (3 button gems,
  four-buttons note, spam-spell table + ruled-out/survivability notes, moved out of How to play) · ③ Ascendancy ④ Tree ⑤ Gear ⑥ How to play ⑦ Stats.
- Rule: each fact lives on one tab; only the one-line gem-tag key appears on both. Gem tick keys unchanged, so progress carries over.

## v3.14 (2026-12-13) — full 1.0 audit: 6 charm slots = 520 Spirit, 5 Boars
- PoB updated to dev 868135a. Fix 3 added to pob_1_0_fixes.patch: charm cap 3 → 6 (CalcPerform.lua charmLimit).
- Act 2 Valley of the Titans relic = +1 charm slot (PoB Config → Quest Rewards; default "Nothing"). base.lua now sets it.
  Bijouborne (Double Belt, implicit 1–3 + "Has +2 Charm Slots") + Act 2 = 6 = Sacred Flow +240 → Spirit 520 (was 400; 440 with a rare belt).
  Fallbacks: rare 3-slot belt + Rune of Liberation (+1, sceptre/boots, level 15) = 480. Current Ingenuity/Zerphi's no longer add slots.
- armyopt at 520: 5 Boars + 2 Brutes best (509/520; 4 Scavengers + 3 Brutes within 0.1%). At 480: 5+1. At 440: 4+1. Army 139,198 (was 112,305).
- PoB 868135a regression: FindSkillGem skips fromItem gems, so "Skeletal Warrior" as a gem had no data (Muster lost a kind, −5% army).
  gear.lua sceptre now carries "Grants Skill: Level 20 Skeletal Warrior Minion"; final.lua attaches the Warrior supports to the item group.
  The v3.13 PoB code shows the Warrior without data in current PoB; v3.14's doesn't.
- 1.0 flasks can't roll ailment immunity / Removes Curses (weight 0) — gear + How to play fixed.
- Spirit sources corrected: Act 5 +40 = Blighted Crypt Gemcrust Skull (PoB QuestRewards still lists Kriar Village Lythara).
- Hotfixes 1–7 checked: Lumerius phase-2 damage cut + some Lumerius/Act 6 end boss skills now dodge-rollable (boss tips added); Ravenous Swarm
  self-disable fixed. Rest are crash fixes.
- Gear profile ES2B (Bijouborne) + ENV40.txt (EXCN=5). Stat priority + checkpoints re-measured. Tree unchanged (orderF).


## v3.15 (2026-12-13) — off-hand shield, ranked gear, spam spell fixed, Stats tab rewritten
- Adam flagged: guide still says Ember while the spam table called Tornado "best from Act 4". Root cause: spam table measured every
  spell at gem level 5, but a skill gem can't exist below its tier (uncut N → gem level N). Tornado/Firestorm are tier 11:
  Tornado L11 = 42 mana/cast, 56 mana/s vs 32 regen → can't be held (~30 s). Ember L5 = 15/s stays the E spell. spam2.lua re-measures
  at each spell's lowest level. Tornado IS Fire-tagged (tagString "AoE, Physical, Lightning, Cold, Fire, ...") and spawns 2 spirits/cast.
  LESSON: measure skills at the gem level the player can actually have.
- The example gear never had an off-hand. Rare ES crest shield (+70 ES, 100% inc Armour/ES, 27% block) = +68% EHP (51.5k → 86.7k).
  Now in gear.lua ES2B and the PoB code.
- ucmp.lua: every minion/Spirit unique measured vs example gear, Boars/Brutes refilled to the new Spirit (unique_compare.txt).
  Worth it: Silks of Veneration (+32% EHP on top of the shield, +50 Spirit → +1 Brute), Bijouborne. Rare shield beats Prism Guardian
  and Carrion Call. Everything else loses EHP or army.
- Gear tab: upgrade order (shield → Silks → Bijouborne → minion levels → ES), unique order, rows numbered by priority per slot.
- Stats tab rewritten for beginners: plain-words column, bars, how-to-compare steps, glossary, "Am I on track?" checkpoints.
- How to play: Ember-vs-Tornado note; Q = Shattering Roar.
- Not re-run: full tree search with the shield (block/shield nodes may now score higher) — next audit.

## v3.16 (2026-12-13) — tree re-searched with the shield → tree G
- treeswap6.lua = treeswap5 + candidate keywords block/shield/evasion; Warrior paste removed (sceptre implicit grants it, PoB 868135a).
  Profile ES2B (shield, Bijouborne, Act 2 slot), start orderF, 2,113 candidates, ~70 min, CKPT ck_shield.txt. Log: treeswap_shield.log.
  Accepted: −Insightfulness +Wide Barrier (+Shield Block path) 35.678→35.903; −Fleshcrafting (13 pts → ES/block) →35.941. Pass 2: nothing.
- order2.lua (order.lua minus Warrior paste) → orderG.log (24 phases). Attribute nodes now 15 Int, 0 Dex (Int was 149/157 with 13).
- Final (report2, ENV42): army 139,198 (=), EHP 111,118 (v3.15 86,676, +28%), ES 17,638, Life 1,434, mana regen 28.3,
  Boar EHP 14,656 (was 18,249), Brute 9,927 (12,123), RS 2,075. Accepted by the agreed score; trade stated in the tree notes.
- Gear-tab shield/Silks percentages were measured on tree F (v3.15) — re-run ucmp.lua on tree G at the next audit.

## v3.17 (2026-12-13) — tabs merged (5 build pages)
- Adam: all gems on one tab; Gear + Stats merged; both cleanly organised.
- Template: section 'gems' replaces 'minions' + 'skills' (jump links: 1 What you press · 2 Your army · 3 Levelling the army ·
  4 Which fire spell). Section 'gear' = 1 Upgrade order (D.gearNotes) · 2 Slot by slot (D.gearTargets) · 3 Is this item better? (D.stat).
  Tree checkpoints moved to the Tree page (D.checkpoints, new key from make_guide.py). Old hashes/localStorage minions/skills → gems,
  stat → gear. Jump links: nav.jump a[data-jump] → scrollIntoView (h3.subh scroll-margin-top 120px). Checkbox keys unchanged (74).
- Tree tab confirmed on tree G (orderG.log, 24 phases, Wide Barrier). PoB code identical to v3.16 except the version line.
- Tests: tabs2.py (merged tabs, jump links, overflow at 2560 and 390), ui.py updated to #gems / #gear.

## v3.18 (2026-12-14) — Ember Fusillade rhythm (clearing + bosses)
- Adam asked whether Ember is for clearing or bosses. Research found the guide's "hold E" was wrong: each cast conjures 1 ember
  (max 7 at gem level 5); embers launch only after 1.3 s without casting ("Recasting resets the duration"), and casting past the cap
  replaces embers. Raging Spirits: "Projectiles from Fire Spells summon a Spirit on hit", max 2 per cast → 1 spirit per ember impact.
- Rhythm now in the guide: ~3 s casting (7 embers), ~1.5 s off. Same for clearing (embers spread over targets) and bosses (cursor on the
  boss; embers prefer the last enemy targeted). report2.lua rsAlive = min(limit, 7*duration/(7/2.5+1.3)) = 10.8 of 12 (was 12).
  Army 139,198 → 134,574. Mana ~10/s. Fireball held non-stop keeps ~10.5 — close second.
- dump.py updated to the 5 merged tabs (it silently kept the old text file when a tab id was missing).
- Spell table re-checked for clearing vs bosses (1.0 rules: fire projectile = 1 spirit on hit; fire area = 1 per 1.5 m radius; max 2/cast).
  Fixed: Fireball's firebolt ring now needs a Fire Infusion → 1 spirit per cast (~5 alive, was "~10, 2 per cast"). Table now has
  Clearing and Bosses columns. Living Bomb seeds explode only after enough damage → slow on bosses (unverified in game).

## v3.19 (2026-12-14) — E = Flame Wall (hold it)
- Adam asked for a fire spell he can simply hold. Re-check: channelled fire spells (Incinerate = fuel from mana spent on other skills,
  Volcano/Flameblast = release) can't be held for spirits. Flame Wall (Uncut 1, AreaSpell, UsableWhileMoving, castTime 1.0) is a fire
  AREA spell → summons 2 spirits per cast with no target (maxroll Lich/Storm Mage guides: "Cast Flame Wall to spawn two Raging Spirits";
  RS Lich guides spam level-1 Flame Wall). The v3.15–3.18 table's "~1 per wall" was wrong.
- final.lua: Flame Wall 1/0 1 replaces Ember Fusillade 5. report2 rsAlive = min(limit, 2*casts/s*duration) = 12 (12.6). Army 139,198.
  Mana 10/s vs 28 regen. Ember stays in the table as the runner-up (rhythm, ~11). Gem tick key changed to gem2:skill:Flame Wall.

## v3.20 (2026-12-14) — full consistency pass
- Read every line of all 5 build pages, boss pages, README and LEAGUE_START against the current build (tree G, shield, Bijouborne,
  Flame Wall, 5 Boars + 2 Brutes).
- Fixed: only 7 of 16 sceptre bases grant Skeletal Warrior (Rattling 1, Lupine 12, Ochre 21, Devouring 33, Devotional 45, Aromatic 54,
  Hallowed 61; the others grant auras) — levelling note, Warrior card, new sceptre "0. Base" gear row. Flame Wall added to the levelling
  notes and Flame Wall tooltip (desc.json); Arbiter tips "Ember" → Flame Wall; boss tips Boar EHP 18,000 → 15,000, Arbiter "your EHP
  about 51,000" → 111,000; footer "two fixes, 12-11" → three fixes, 12-12.
- Re-measured on tree G (ucmp3.out): shield 50,045 → 111,118 EHP (+122%, was "+68%"); Silks +30% EHP (was 32%); Prism Guardian −21% EHP
  vs rare shield; Carrion Call half the EHP; bodies −15…−27%; Bones −24%. ES vs Life with shield+Bijouborne: ES 111,118 · ES+Life 68,689 ·
  Life+Armour 40,779 (gear.lua ESL2B/LIFE2B).
- LEAGUE_START: spam-skill rule (lowest gem level, area spells spawn 2 with no target, prefer holdable) + check item-base granted skills.

## v3.21 (2026-12-18) — Gas Arrow combo, Sniper on fire supports, in-game findings
- User loves the Sniper Gas Arrow + Flame Wall/Raging Spirits detonation and asked to lean into it while keeping the mass army.
- KEY FIND: Pure Brutality = "deal_no_elemental_damage" (Data/Skills/sup_str.lua). Gas Arrow's explosion converts 100% phys→fire,
  so the old Sniper set (FF II, Muster, Pure Brutality, Heft, Rapid Attacks II) made the explosion deal 0.
- PoB 868135a shows the Sniper Gas Arrow "Explosion" stat set as 0 (statSet 3 with conversion breaks). Workaround in
  gas_explosion.lua: patch the command's skill-level baseMultiplier to 6.3 and add the 100% phys→fire constantStat to statSet 1.
  Search: Muster + FF II fixed, best 3 of 11 (gas_explosion.out). Chosen: Fire Attunement, Elemental Armament II, Elemental
  Penetration → explosion 19,845 per cloud (4,929 DPS at the 4.03 s cooldown), Sniper basic 3,666 → 2,646. Concentrated Area instead
  of EA II: 20,639 but a smaller cloud blast (bad for chaining) — not taken. Gem quality 20: 23,879 in PoB; the 0–50% more fire on the
  command is altQuality in PoB data, not counted.
- Army total (minions only) 139,198 → 138,178 (−0.7%); the explosion is AoE on top and not in the total. EHP/Spirit unchanged.
  Supports now 19 Int, 13 Str, 0 Dex (ReqDex 0).
- Guide: Sniper card + army row; ⑥ combo note (optional 5th key, mapping; ~+4% on bosses); levelling notes: temporary supports,
  charms until Sacred Flow only (Thawing + Stone, Ruby if fire short), rare-belt mod order (charm slots → res → Armour → Str → Chaos;
  belt.lua); ① notes: other skeleton types re-tested (alt.lua: Storm Mage +2.2% for one Brute, not worth it), Support Gem Capacity.
- Not done / open: 2 Snipers for 1 Brute (more clouds) — rough math ≈ +1.5% single target, more AoE, −1 tank; offered, not applied.
  Armour Explosion on Ravenous Swarm as an automatic detonator — untested (Swarm breaks armour). Ravenous Swarm count in game still open.

## v3.22 (2026-12-18) — Gas Arrow direction: army 5 Boars + 1 Brute + 3 Snipers, full guide pass
- User chose (AskUserQuestion) to lean into the Gas Arrow + Flame Wall combo: 1 Brute → 2 more Snipers. ENV43.txt = ENV42 with
  BRUTEN=1 SNIPERN=3 (final.lua now sets the Sniper count from SNIPERN). Spirit 520/520.
- report2.lua now dofiles gasexp.lua and writes R.gas {hit, cd, dps, count} and R.btn.GasArrow. Numbers: minions 136,496 +
  explosions 14,787 (3 × 19,845 / 4.03 s) = 151,283 (v3.21 layout 143,107, +5.7%; −1.2% if Gas Arrow is never pressed).
  Gas Arrow ≈ +11% — same as Vulnerability (+12%) and Shattering Roar (+10%).
- Buttons: 4 + Gas Arrow (5th key accepted by the user; LEAGUE_START notes the exception). Mapping 3 keys, bossing 5.
- Tree re-check (tcmd.lua, snapshot/restore): command nodes (Command Skill Cooldown, Minion Damage and Command Speed, Command
  Skill Damage, At your Command) ≈ +0.023 score/pt; cheapest notables to give up cost ≥ 0.038/pt → tree unchanged. Puppet Master
  nodes (Hidden Hand, Endless Dance) ~0. Small-node removals not tested.
- Guide pass: army table + total incl. explosions, Brute/Sniper cards, Spirit budget + 5/4-slot variants, army-choice note,
  levelling, Flame Wall card/verdict, ① buttons header, ⑤ rotation (mapping 3, bossing 5, combo note), first-hours check,
  gear (Silks/Bijouborne wording, budget items measured, Sniper gem quality), boss guide (Brute singular, fire-resist notes
  include Gas Arrow, general boss tip adds Gas Arrow), README, LEAGUE_START lessons.
- Gem shopping list doc + PDF (/home/claude/out/mk.py) updated: Rapid Attacks II removed; FA/EA II/EP on Sniper; Heft and
  Pure Brutality one fewer.

## v3.23 (2026-12-18) — gem shopping list inside the guide
- ① Gems part 5 "Shopping list": built in the page from D.gems by shopList() (template), so it always matches the gem cards:
  skills/Spirit gems + every support with the skills it goes on and copy count; Skeletal Warrior omitted (from the sceptre).
- "Print the list" button: fills #shopPrint, adds body.plist, window.print(); print CSS hides everything else and centres the
  table on one Letter page. Phone: "Type" column hidden. The separate Doc/PDF are no longer needed.

## v3.24 (2026-12-19) — combo rebuilt for the real 1.0 rule (Arsonist detonator), full re-optimisation
- 1.0 patch notes + PoB 1.0 data: "Poison clouds no longer detonate when touching an ignited enemy"; Gas Arrow text = explodes only
  if hit by a Detonator. User's in-game test: Flame Wall alone = no explosion. v3.21–v3.23 were WRONG on this (Flame Wall combo).
- Detonator that works with sceptre+shield on bosses: Skeletal Arsonist command Explosive Demise (1.0: exploding minions count as
  Detonators) on a Skeletal Warrior with Sacrificial Lamb II (always Detonatable). Detonate Dead also detonates but needs corpses.
  Fire Trap needs a melee weapon; Shankgonne boots (Black Powder Blitz dodge) put a cooldown on dodge — rejected. No way to auto-fire
  commands (no meta gem/totem accepts them). User chose 6 keys (E, W, Q, RMB + Gas Arrow + Explosive Demise).
- snsup.out: every support's marginal on the Sniper (basic, explosion hit, cooldown, poison base). sncombo.out: 1,122 family-legal
  5-support sets (FF II, Muster, Bidding II/Master's Will, Commandment, Fire Pen II, Elem Pen, FA, EA II, Conc Area, Chaos Att,
  Elem Focus, Fire Mastery). Best kept-arrows set: FF II, Muster, Master's Will, Fire Penetration II, Fire Attunement
  (explosion 18,609/cloud, cd 2.24 s). Commandment set ties but kills the arrows.
- armymix2.out: 97 mixes (Boars 4–5, Brutes 0–2, Snipers 0–4, Arsonist 0–1, Swarm 0–1), full composite score with explosions
  = min(snipers,6)*hit/max(gas cd, demise cd). Winner 4B+1Br+4Sn+1Ar+Swarm. No-detonator best = 5B+2Br+1Sn (137,509).
- opt3.out: Arsonist supports (Muster, FF II, Fire Pen II, Master's Will, FA); RS Elemental Penetration -> Fire Penetration II
  (+2.3%); curses re-tested: Vulnerability still best (+9.6%), Elemental Weakness +3%.
- Final (ENV45): minions 137,712 + explosions 33,171 + Demise 2,396 = 173,279 (+26% vs 137,509); EHP 111,118 unchanged; Spirit
  514/520. tcmd2.out: command nodes <=0.025 score/pt vs cheapest notable 0.038 -> tree unchanged. Ascendancy 8th point: all
  options within 0.2% (Fire Pen II makes Exposure ~worthless) -> kept Turning of the Seasons.
- Cloud poison (necrotic, one per target): ~0.2 x phys+chaos of a 220% hit ~ 1,000 DPS per enemy — small, not in the score.
- final.lua now takes SNSUP, WSUPS, RSSUP, ARSN, ARSUP; report2 writes R.gas {hit, cd, cycle, dps, demiseHit, demiseDps} and
  R.btn.Combo. Guide: Arsonist card (gem10), Warrior Sac Lamb II, Sniper/RS supports, 6-key rotation, combo note, boss tip,
  levelling, budget, tree/asc notes, shopping list maps. LEAGUE_START lesson added.

## v3.25 (2026-12-18) — mana: the combo is a burst; Bidding II replaces Master's Will
- In game (gem level 7): Command Gas Arrow 20 mana, Explosive Demise 19 — matches PoB data tables (other.lua; Sniper 20 @7, 103 @22;
  Arsonist 95 @22). PoB does NOT apply/show command costs. Fire Penetration II has manaMultiplier 20 -> ~124 + ~114 = ~238 per combo.
- Boss rotation without combo already needs ~46 mana/s (Flame Wall 10, Pain Offering 122/7.6 s, Vulnerability 178/9 s) vs 28.3
  regen (787 pool, Mind Over Matter drains more). 70% inc. mana regen = +11.1/s (regen.lua). ~+111% inc. regen covers the base rotation.
- Efficiency I/II can't support Spirit-reserving skills (minion gems) -> no cost reduction for commands.
- bidv.lua: Master's Will -> Bidding II on Sniper+Arsonist: per combo 79,813 -> 103,508 (+30%), cycle 2.24 -> 3.10 s; unlimited-mana
  DPS only -6%. Mana-limited, Bidding II wins at any surplus below ~76 mana/s. Arsonist Fire Pen II -> Concentrated Area saves 19 mana
  but net ~+0.3% — not changed. Army choice unchanged: minions alone 137,712 >= best no-combo mix 137,509.
- Guide: combo note rewritten as a burst (damage/mana per combo), new "Mana budget on bosses" note, Flame Wall mana note, rotation
  priority (W > Vulnerability > combo), first-hours check, gear (mana regen on rings #2, amulet #4, sceptre #3 as DAMAGE; mana
  flask required), stat priority manareg row = 1.020 (combo value of +6.4 mana/s), army table shows per-combo damage, boss tip.
  ENV46 = ENV45 with Bidding II. notes.txt has the mana paragraph.

## v3.26 (2026-12-23) — 1.0.1 patch + PoB update
- PoB: new worktree /home/claude/pob2n at origin/dev 253ac8a (106 commits newer: Muster undead count + 6 charm slots fixed upstream,
  Pure Brutality MORE restored, quest rewards are tree nodes). Only local change: hidden level scaling ModFlag.Attack (CalcPerform:1314).
  final.lua: QUESTN=1 allocates all non-multiple-choice quest nodes (+10 Spirit Uhtred's Boon, Vorana +5% res, Medved 5% life/mana) and
  adds "+1 Charm Slot / 30% increased Charm Charges Gained" (Clan Relics) via customMods. SWSUP env for Swarm supports. ENV47.
- 1.0.1: Ravenous Swarm now counts as undamageable -> Feeding Frenzy can't support it. swsup.lua: Pure Brutality best (+30.4% vs FF2 +35%).
- 1.0.1: Puppet Master suffix on sceptres (8 s stacks; +10% command dmg, +3% minion skill speed per stack) — combos too rare (mana) -> skip.
- 1.0.1: Toxic Residue (projectiles through poison clouds poison, more magnitude) — not in PoB; guide says test vs Fire Attunement on Sniper.
- Mind Over Matter = 50% less Mana Recovery Rate (mom3.lua: regen 29.8 -> 59.6 without it; EHP -4.4%, max hit -7.4%) -> keep, gear fixes mana.
- armymix3 (new PoB, mana-limited combo at +10.3 mana/s surplus): 5 Boars + 1 Brute + 2 Snipers + Arsonist + Swarm = 152,242 + ~2.5k
  vs v3.25 mix 147,783 (+4.7%). 490 Spirit: B5 R1 S1 A1 (-6%); 450: B4 R2 S1 A1 (-10%). Free-mana best would be B4 R2 S4 A1 W0.
- Final: Spirit 528/530, EHP 111,772, Life 1,503, mana 828, regen 29.8. statprio.tsv still from old PoB (2026-12-14).
- 1.0.1 items with no effect here: Prospero's Coin mod buffs (incl. a Turning of the Seasons coin mod — not the ascendancy node), ring
  fire/chaos damage buffs (player only), Herald of Plague/Contagion (player poison), trap changes, Intimidate skill. Tree notables added
  in 1.0.1 (Harmony of Elements +1% max res, Burnout +1 fire skill level) are NOT in PoB yet — re-check when PoB ships 1.0.1 tree data.

## Delivery rule (from v3.27 on)
- GitHub's web upload takes at most 100 files per commit. Zips are now cumulative vs the LAST UPLOADED version (baseline snapshot
  /home/claude/mg_base = v3.26 as uploaded 2026-12-23), not vs v2.42. After each confirmed upload, refresh mg_base.
- Hard cap: 99 files per zip. If a delivery would exceed it, pack the dev/pob_harness changes into one file (dev/pob_harness_update.zip).

## v3.27 (2026-12-25) — patch-notes watch
- checklist_template.html: own <script> block (IIFE) + #pnVer header pill, #pnBanner, #pnDlg. Reuses MirrorFilter's Cloudflare worker
  https://mirrorfilter-patchnotes.adamandlisag.workers.dev?src=<encoded posts URL> ({ok,json:{data:[{id,title,createTime,content}]}}).
- localStorage: mg-pn-seen (last-seen id), mg-pn-last (last fetch ms, 3 h throttle), mg-pn-off ('1' = watch off),
  mg-pn-cache ({checked,latest,unread:[{id,title,time,text}] max 6,error}). First run marks newest as seen. Never edits the guide.
- Keywords from guide data: gems + supports (base name without I/II/III too), spectres (lev rows), ascendancy nodes, tree notables,
  named uniques/items, build terms + generic terms. GAME constant ('1.0.1') in the script = PoE2 version the guide was written for — bump it.
- Test: dev harness pntest.py style (Playwright route-mocking the worker); window.__PN_DELAY__ overrides the 5 s delay.
- Fixed: army table "4 copies" -> 2 Snipers; footer PoB date.
