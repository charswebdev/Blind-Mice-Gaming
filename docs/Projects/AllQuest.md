# AllQuest

| Field | Value |
|-------|--------|
| Status | **Shipped** (journal data plan phases 0–5 complete) |
| Version | **1.1.7** (addon toc + updater catalog; Retail Interface `120107`; data packs stay `1.0.0`) |
| Type | In-game quest tracker + questline journal + expansion data plugins |
| Folders | `AllQuest/` (runtime) · `AllQuest_Data_*` (one pack per expansion) |
| Author tools | `Tools/AllQuest/` — extractors, wago DB2 cache, ID census (gitignored) |
| Clients | Retail loads expansions **1–11**. Classic Era loads expansion **0** only. MoP/Cata/Wrath/TBC catalogs allow Classic packs plus older Retail-style IDs per `Compat.AllowedExpansionIDs()`. WoW Forever is a **sibling package** (`AllQuest-forever/`) — do not add `16001` here. |
| SavedVariables | `AllQuestDB` (account) · `AllQuestCharDB` (character, includes `/aqdebug` log) |
| Optional plugins | Accessibility Helper (speech), TomTom, Masque, RareScanner, SilverDragon, PetTracker, Battle Pet Completionist, All The Things, Zygor, QuestCompletist, BtWQuests |

## Description

AllQuest is a **high-contrast quest tracker** and a **questline journal** (expansion → category → chain graph). Packs store **quest IDs and next-links only**. Titles, completion, and pickup coordinates come from Blizzard at runtime (`Integrations/QuestSources.lua`), then optional plugins.

It is original Blind Mice Gaming data. Third-party quest addons are an **integer ID census**, not a source of graphs, pins, NPC lists, exclusive groups, or guide text.

World-quest / repeatable journal buckets stay **visible** by default (setting can hide them).

## Features

- **1.1.7:** Retail Interface `120107` for patch 12.1.7. MoP stays `50504`, Anniversary `20506`, and Classic Era `11509`. Older Interface numbers stay. Data packs stay `1.0.0`.

### Tracker

- Custom tracker (can hide Blizzard’s).
- Sections: popups, quests, world quests, scenarios, campaigns, achievements, recipes, activities, events, collectibles, pets, rares.
- Delve instance block: under Nemesis Influence, **Nemesis Packs** uses Blizzard scenario data first — `C_ScenarioInfo.GetCriteriaInfo` / bonus steps / widget-set bars — the same `quantity` / `totalQuantity` Blizzard’s tracker prints (`3/4`). Vignettes are only a fallback. No shrine / Dundun / banner line.
- Auto-accept / auto-turn-in (Shift at NPC skips).
- Quest complete sound is Blizzard’s own quest-complete sound (`SOUNDKIT.IG_QUEST_LIST_COMPLETE`). The on/off checkbox stays. The race-voice file list and mixer-channel picker are gone.
- Labyrinth (Kindo'jan, instance 3043, or an instance name that contains Labyrinth or Kindo): the Instance header is the Labyrinth name with a **Tier N** badge and lives from the same delve header widget Blizzard draws. The chamber is that widget’s header text. Under it, the current step’s objectives come from `C_Scenario.GetStepInfo` (the criteria count) and `C_ScenarioInfo.GetCriteriaInfo` (each objective and its count). Stage x of y stays as context and is not the chamber total. A reward line, shown spells, other currencies, and a deaths line (only when the lives tooltip says death) appear when Blizzard sends them. Suggested item level, tier description, and companion name appear only when those APIs return real values. Nemesis pack extras are not attached.
- Super-track, items, colors, filters, profiles.
- Speech of focused rows (AH queue if loaded).

### Journal

- List + graph views of chains; quest detail pane.
- Tracker / journal open of a quest shows that quest’s detail pane. Named questlines win over Unlisted census dumps (Hero’s Call / Warchief’s Command breadcrumbs). Graph nodes wrap two title lines and scroll the focused quest into view.
- Load-on-demand data packs (`## LoadOnDemand: 1`, `X-AllQuest-Expansion`).
- Newest allowed expansion autoloads (`X-AllQuest-AutoLoad`).
- Campaign folders and chapter order (Retail). CliTask **forks** where completed-quest parents exist.
- Profession category, Unlisted census buckets.
- Classic Era: zone folders from AreaTable, Questie census chains, QuestV2 leftovers in Unlisted, hand Elwynn/Durotar starters.

### Debug

- `/aqdebug record` — zone + quest log.
- `/aqdebug gap` — log + map pins vs packs.
- `/aqdebug maps` / `crawl` — descendant maps, IDs not in packs.
- `/aqdebug questlines` — Retail `C_QuestLine` dump.

## Development plan

Approved 27 Aug 2026 (canvas: `allquest-journal-data-plan.canvas.tsx`). Retail Midnight first; Classic Era as its own pack; WQ buckets visible; census IDs only.

| Phase | Plan | Status |
|-------|------|--------|
| 0 | Restore `Tools/AllQuest`: `extract_chains.py`, coverage, census | Done |
| 1 | Fresh Midnight 12.1 extract from QuestLineXQuest; keep WQ buckets | Done |
| 1b | Census IDs into Unlisted; profession QuestLines | Done |
| 2 | Enrich nodes from Quest DB2 (level, faction, type); Overlay.lua is the only hand branch file | Done |
| 3 | Campaign folders + CliTask forks for every Retail pack; Midnight Light’s Summons stays a hand overlay | Done |
| 4 | Classic Era pack from 1.15.9 AreaTable + Questie ID census; keep Northshire / Goldshire / Valley of Trials | Done |
| 5 | Gap hunt: `/aqdebug` crawl; Era QuestV2 leftovers in Unlisted; do not dump unplaceable Retail census IDs | Done |

**Locked:** Retail does **not** load Classic (`expansion 0`) because Era IDs ≠ Chromie / old-world Retail IDs.

## Sources and data

| Source | Take | Do not take |
|--------|------|-------------|
| wago.tools DB2 **12.1.0.69497** | QuestV2, QuestLine, QuestLineXQuest, QuestV2CliTask, ContentTuning, QuestInfo, Campaign* | — |
| wago Era **1.15.9.69109** | AreaTable, QuestSort, thin QuestV2 (ID + UniqueBitFlag) | Quest / QuestLine / CliTask — **404**, do not invent them |
| Questie `classicQuestDB.lua` | Keys + integer fields: zoneOrSort, nextQuestInChain, race/class/level, flags | Coords, `startedBy`, `exclusiveTo`, preQuest tables as graphs |
| BtW / QuestCompletist / Zygor | Integer quest IDs | Chain Lua, pin DBs, Zygor guide steps |
| Wowhead | Not scraped (ToS) | HTML, comments, walkthroughs |
| Hand overlays | Midnight Light’s Summons; Classic Elwynn/Durotar starters | Copying another addon’s story graph |

Retail extractor: campaign merge, skip lorewalking / catch-up / `[DNT]` / wrappers, zone campaigns over wrap campaigns.

Classic extractor: Questie zone grouping, `next`/`pre` glue, Alliance/Horde from Era race masks, Repeatables from special flags, leftover Era QuestV2 → Unlisted.

Approximate Retail pack shape after phase 3: Legion ~307 chains / 22 campaigns; BFA 330 / 6; SL 223 / 21; DF 130 / 13; TWW 165 / 15; Midnight 146 / 5 + overlay. TBC/Wrath/WoD stay thin/linear.

Classic after phase 5: **822** chains, **5,519** unique IDs, Era QuestV2 **4,807/4,807** in pack; **275** QC/Zygor IDs not in Era QuestV2 left out.

## What worked

- Treating other addons as a census, then rebuilding graphs from DB2 — legally and structurally cleaner than pasting BtW/Zygor Lua.
- `AddChain` replacing a chain **removes** it from the old category (needed for overlays).
- Campaign folders + CliTask forks on TWW/Midnight where Blizzard lists completed-quest parents.
- True Era pack instead of “reuse Retail Cata old-world.”
- `/aqdebug gap` for holes the census cannot see (player-available map quests).

## What did not work

- **Era Quest.db2 / QuestLine / CliTask** on wago: 404. Cannot build Era the Retail way.
- Linear QuestLine extract as a “story guide”: parallel side quests and “do these three then converge” need Overlay.lua. Most older packs stay one line.
- Dumping ~11k Retail census IDs with **no expansion** (or on skipped internal lines: lorewalking, catch-up wrappers, `[DNT]`). That would pollute Midnight Unlisted.
- Copying Questie pins/NPCs — copyrighted compilation; also wrong product (journal ≠ arrow addon).
- Classic auto-names like `"Westfall 12–65"` and `"Northshire Abbey — more"`: expected dump quality, not a finished leveling guide.
- TBC / Wrath / WoD: often one chain per zone.
- Delve extras only on a classified nemesis spell: Shadowguard Point showed **Nemesis Influence** with no Strong Box / Bonus loot. Midnight can list that line as a currency or a spell without a numeric id.
- Guessing Strongbox progress from in-delve spell widgets or vignette *names*. Everything Delves: those widgets exist only on the entrance picker; pack names can be Midnight secret strings. Live source is vignette **IDs**.
- Indexing `nemesisRun.seen[objectGUID]` and `if guid` on Midnight secret GUIDs. The scan threw, extras fell back to a frozen `0/4`, so pack kills never registered. Safe keys + remaining-drop + pcall per vignette.
- Editing `Documents\\…\\AllQuest` and `/reload` while `_retail_\\Interface\\AddOns\\AllQuest` is a separate Aug-27 copy — none of the extras code was loaded.
- Hardcoding Bonus loot as `0/1`. The requirement is find/click the live bonus object, or kill the Voidfused Rager if it spawned; a fake 1 hid that.
- Labeling Season 2 bonus loot as Sanctified Banner. Patch 12.1 replaced that with **Shrine of Abundance** (Dundun / Abundant Spoils).
- Marking S2 bonus complete only from Season 1 banner spell IDs / auras. Clicking Dundun never fired those, so the line stayed **Find Shrine of Abundance** after the bonus was already secured.
- Showing the shrine line on every T4+ delve. The shrine only exists in **Bountiful** delves.
- Shipping `1.0.10` / `1.0.11`. Patch stays a single digit on every project; this build is **1.1.0**.
- Opening a tracker quest from the journal used the first indexed chain. Census leftovers like **Unlisted 28523-28666** won over a named questline, titles clipped to `Warchief's C…`, and the detail pane never opened.
- Nemesis pack line said `0/4 packs` after three packs were dead: the unit was hardcoded `packs`, and the run key used `GetRealZoneText` (resets the tally). Progress now persists per instance, credits secret GUIDs, and can take Everything Delves’ `activeRun.nemesisKilled` as a floor.
- Clicking the Shrine of Abundance cleared the Instance block: gossip hid `ScenarioHeaderDelves` and `IsInScenario` could go false, so `GetRows` returned empty. Hold the last delve snapshot while instance difficulty is 208.
- Same click also auto-collapsed the tracker: `IsInInstance` flickered off, then “enter instance” set `trackerCollapsed`. Leave is now debounced 2s and a delve key is kept through gossip.
- Shrine of Abundance / Dundun tracking: the extra line was wrong more often than it helped, and gossip cleared the Instance block. Removed; packs only.
- Treating the in-delve Nemesis `stackDisplay` / tooltip slash as remaining. That number is the entrance picker leftover and pinned the line at `0/4`. Packs are vignette IDs + persisted kills only. Keying seen packs on the regenerating vignette GUID also double-counted; creature `objectGUID` only.
- Inventing pack kills from vignettes while **skipping** Blizzard’s own scenario criteria (`nemesis pack` / `strongbox`). The default tracker already had `3/4`; AllQuest hid that and showed `0/4`. Pack line now reads `GetCriteriaInfo` / bonus steps first.
- Quest complete used a catalog of race-voice FileDataIDs (`PlaySoundFile`). That list is removed. Completes use Blizzard’s quest-complete sound kit.
- Calling a Labyrinth a Nemesis delve because the tier is 4 or higher. Kindo'jan uses difficulty 208, so the old rule would attach Nemesis packs on a Tier 11 run.
- Using scenario name, flags, or stage count to detect a Labyrinth or to count chambers. Those change between chambers, and the stage count is not the chamber total. `C_DelvesUI.GetActiveDelveTier` returns zeros inside the run, so tier and lives come from the delve header widget (`tierText`, lives currency).
- Reading Labyrinth objectives from `C_ScenarioInfo.GetScenarioStepInfo` alone. That table’s criteria count is 0 in a chamber, so the tracker showed **Stage x of y** and no objectives. The count Blizzard uses is the third return of `C_Scenario.GetStepInfo`.

## Open work

- WoW Forever is a sibling package — see [`AllQuest-Forever.md`](AllQuest-Forever.md). Do not add Interface `16001` to this toc (flavor would fall through to Era).
- Playtest a Labyrinth of Kindo'jan run: header should say the Labyrinth, badge **Tier 11** (or the tier you entered), lives, the current chamber, and the scenario objectives. If Blizzard adds another Labyrinth, add its instance id next to 3043.
- Delve Nemesis extras: live screenshot at Shadowguard Point showed Influence but no Strong Box / Bonus loot — extras only fired on a classified nemesis *spell*. Midnight can list Influence as a currency or a spell without a numeric id; attach now keys off any “nemesis” chrome row.
- Confirm live tooltip/vignette IDs if a season adds new Nemesis pack vignettes. Append; do not replace 7531/7869. Pack count prefers Blizzard scenario criteria. Shrine / Dundun tracking was removed.
- Hand starter overlays past Elwynn/Durotar (Westfall, Barrens, Loch Modan, …) — overlay work, not another extract phase.
- Playtest on Era (`/reload`); Retail will not show the Classic pack.
- TBC/Wrath/WoD remaining linear dumps.
- Overlay.lua empty except Midnight (and Classic hand chain files).
