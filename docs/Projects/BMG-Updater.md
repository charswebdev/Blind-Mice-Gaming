# Blind Mice Gaming Updater

| Field | Value |
|-------|--------|
| Status | **Shipped** |
| Version | **1.2.2** (`updaterVersion` + GitHub tag `v1.2.2`) |
| Type | Desktop installer/updater for **all** BMG addons and first-run desktop apps |
| Folder | `updater/` (source mostly local; **`catalog.json` tracked**) |
| Catalog URL | GitHub `main` · `updater/catalog.json` in repo `charswebdev/Blind-Mice-Gaming` |
| Setup | `https://github.com/charswebdev/Blind-Mice-Gaming/releases/download/v1.2.2/BMG-Updater-Setup-1.2.2.exe` |
| Author tools | `Tools/updater/` logo previews / installer art |

## Description

The **player-facing install path** for every Blind Mice Gaming addon and the first install of desktop apps (LPTM, LPLM, itself). It copies addon folders from the GitHub repo (root folder names must match zip paths: `AccessibilityHelper/`, `lpl/`, … — **not** nested under `AddOns/`). Desktop apps are listed with `setupUrl`; after install they may self-update, but from LPLM 1.0.3 the **Updater owns** those app updates.

## Features

- **2026-12-17:** Light Paws Loadouts (Retail) **1.3.9**. Addon Sets name each missing addon. Update checks the addons enabled for this character, including ones that were already selected.
- **2026-12-14:** BMG Alt Manager **1.0.4**. A character scan no longer compares Midnight secret stat numbers. Strength, stamina, armor, crit, haste, and mastery stay 0 when the client will not reveal the number.
- **2026-12-12:** Light Paws Loadouts (Retail) **1.3.8**. Addon Sets count and Update use the addons enabled for this character. An addon enabled only on another character is not counted.
- **2026-12-01:** Retail Interface **120107** (patch 12.1.7) shipped on Accessibility Helper **3.8.2**, AllQuest **1.1.7** (data packs stay 1.0.0), Alt Manager **1.0.3**, Sparkle Guide **1.2.2**, Cooldown Assist **1.1.2**, Exploration **2.0.4**, FPSDiag **0.3.3**, Light Paws Loadouts **1.3.7**, and WowGPS **1.0.5**. MoP stays **50504**, Anniversary **20506**, Classic Era **11509**, and WoW Forever **16002**. Older Interface numbers stay so earlier patches still load.
- **2026-12-01:** Light Paws Loadouts (Retail) **1.3.6**. Imported talent names use Class | Specialization | Hero. The red New button no longer sits in the saved-builds list.
- **2026-12-01:** Light Paws Loadouts (Retail) **1.3.5**. Talent Activate spends the saved points and leaves the current talents in place if none of those points land.
- **2026-11-29:** Light Paws Loadouts (Retail) **1.3.4**. Addon Set Activate turns on only the addons checked in that set. Other addons are turned off.
- **2026-11-29:** Light Paws Loadouts (Retail) **1.3.3**. Saved Builds Import sits in the footer row with the other list buttons.
- **2026-11-29:** Light Paws Loadouts (Retail) **1.3.2**. Editing, updating, or saving a talent build no longer reloads the class, hero, and spec trees for every node.
- **2026-11-29:** Light Paws Loadouts (Retail) **1.3.1**. A long set name on the Loadout page stays inside its link box. The box grows taller and the name wraps inside it.
- **2026-11-29:** Light Paws Loadouts (Retail) **1.3.0**. Left-click drag moves an action bar slot onto another slot. A filled slot swaps. Dropping a spell, item, or macro from the game onto a filled slot puts that icon in the slot and picks up the icon that was there.
- **2026-11-26:** BMG Sparkle Guide **1.2.1** and BMG Sparkle Guide - WoW Forever **1.2.1**. Corpse and Skin sit on the nameplate, dropped onto the body. In combat, the distance check no longer raises a blocked-action error.
- **2026-11-23:** Light Paws Loadouts (Retail) **1.2.9**. A hearthstone toy in an action bar set is placed on the bar. If the toy will not sit on the slot, the button uses that item.
- **2026-11-23:** Light Paws Loadouts (Retail) **1.2.8**. A hearthstone toy in an action bar set is placed on the bar from the toy box.
- **2026-11-22:** BMG Sparkle Guide **1.2.0** and BMG Sparkle Guide - WoW Forever **1.2.0**. The Corpse beacon stays out to 50 yards. It clears only when you loot, and the Skin beacon clears only when you skin. Another player does not clear them.
- **2026-11-21:** BMG Sparkle Guide **1.1.9** and BMG Sparkle Guide - WoW Forever **1.1.9**. On a kill you made, the Corpse beacon stays while that body still has loot. The Skin beacon shows only after there is nothing left to loot.
- **2026-11-20:** BMG Sparkle Guide **1.1.8** and BMG Sparkle Guide - WoW Forever **1.1.8**. Beacons show on the nameplate again. Drawing them from a hidden screen position had turned every beacon off.
- **2026-11-20:** BMG Sparkle Guide **1.1.7** and BMG Sparkle Guide - WoW Forever **1.1.7**. The Corpse beacon and the Skin beacon stay on a body this player can loot or skin, including after the nameplate drops.
- **2026-11-20:** BMG Sparkle Guide **1.1.6** and BMG Sparkle Guide - WoW Forever **1.1.6**. A corpse you can loot, and a skinnable corpse, stay lit out to 50 yards instead of cutting off at 20.
- **2026-11-20:** BMG Sparkle Guide **1.1.5** and BMG Sparkle Guide - WoW Forever **1.1.5**. Loot and a skinnable corpse track out to 50 yards, the same as a flight master.
- **2026-11-20:** BMG Sparkle Guide **1.1.4** and BMG Sparkle Guide - WoW Forever **1.1.4**. Herbs, ore, chests, quest objects, and the fishing bobber track out to 50 yards, the same as a flight master.
- **2026-11-20:** Accessibility Helper - WoW Forever **1.5.2** and Accessibility Helper - Retail **3.8.1**. The Pet switch speaks your pet's action, such as Wolf used Bite. Another player's pet stays quiet.
- **2026-11-20:** BMG Sparkle Guide **1.1.3** and BMG Sparkle Guide - WoW Forever **1.1.3**. A mine you are facing lights up.
- **2026-11-20:** BMG Sparkle Guide **1.1.2** and BMG Sparkle Guide - WoW Forever **1.1.2**. Standing on a flight master says At. The spoken steps include 45 and 50, and each step matches the yards you are at.
- **2026-11-20:** BMG Sparkle Guide **1.1.1** and BMG Sparkle Guide - WoW Forever **1.1.1**. A flight master at 20 yards says 20. The spoken steps no longer jump from 25 to 50.
- **2026-11-20:** BMG Sparkle Guide **1.1.0** and BMG Sparkle Guide - WoW Forever **1.1.0**. The beacon and the spoken steps reach 50 yards. A hidden yard number is no longer forced down to 10.
- **2026-11-19:** BMG Sparkle Guide **1.0.9** and BMG Sparkle Guide - WoW Forever **1.0.9**. Players and trees are not tracked. A player whose name sounds like a node is skipped. The flight beacon stays on the flight master. Turning away no longer says At.
- **2026-11-19:** BMG Sparkle Guide **1.0.8** and BMG Sparkle Guide - WoW Forever **1.0.8**. The window can be resized from the lower right corner. The beacon and the spoken line reach 50 yards. The steps add 50 and 45.
- **2026-11-19:** BMG Sparkle Guide **1.0.7** and BMG Sparkle Guide - WoW Forever **1.0.7**. The beacon and the spoken line reach 40 yards. The steps are 40, 35, 30, 25, 20, 15, 10, 5, and At. At is 0 yards.
- **2026-11-19:** BMG Sparkle Guide **1.0.6** and BMG Sparkle Guide - WoW Forever **1.0.6**. Each page lists what it tracks. Seat and Mailbox start unchecked. A flight master gets a beacon. The spoken line is the label, such as Portal or Corpse.
- **2026-11-18:** BMG Sparkle Guide **1.0.5** and BMG Sparkle Guide - WoW Forever **1.0.5**. A kill of yours shows the loot beacon again. The loot icon is enough. A body tagged by someone else stays quiet.
- **2026-11-18:** BMG Sparkle Guide **1.0.4** and BMG Sparkle Guide - WoW Forever **1.0.4**. Loot is spoken only for a corpse you can loot. A body tagged by someone else stays quiet.
- **2026-11-18:** BMG Sparkle Guide **1.0.3** and BMG Sparkle Guide - WoW Forever **1.0.3**. Text on every settings page stays inside the window. The track list scrolls instead of drawing over the action bars.
- **2026-11-17:** BMG Sparkle Guide **1.0.2** and BMG Sparkle Guide - WoW Forever **1.0.2**. The beacon sits on the object’s nameplate, the column is larger, and a far corpse says 20 yards or 10 yards instead of only “Loot.”
- **2026-11-17:** BMG Sparkle Guide **1.0.1** and BMG Sparkle Guide - WoW Forever **1.0.1**. The addon list groups both under Blind Mice Gaming.
- **2026-11-17:** BMG Sparkle Guide - WoW Forever **1.0.0** (`BMGSparkleGuide-forever`, `BMGSparkleGuideForeverDB`, `client: "forever"`). The same sparkle guide for `_forever_` only. Do not install Retail `BMGSparkleGuide/` into `_forever_`.
- **2026-11-17:** BMG Sparkle Guide **1.0.0** (`BMGSparkleGuide`, `BMGSparkleGuideDB`, `client: "retail"`). A light beam and a spoken distance for the herb, ore, chest, quest object, or fishing bobber the Interact Key is pointing at. Do not install this folder into `_forever_`.
- **2026-11-16:** Light Paws Loadouts (Retail) **1.2.7**. Hero talent names in the Limits and Filter menus use the same font size as the other entries.
- **2026-11-16:** Accessibility Helper - WoW Forever **1.5.1** and Accessibility Helper - Retail **3.8.0**. The left list stays inside the window. A gold bar on that list scrolls with the mouse wheel or by dragging.
- **2026-11-16:** Accessibility Helper - WoW Forever **1.5.0** and Accessibility Helper - Retail **3.7.9**. Chat Progress checks a few quests and achievements at a time, and only while those switches are on. The left list in `/ah` scrolls with the mouse wheel.
- **2026-11-15:** Accessibility Helper - WoW Forever **1.4.9** and Accessibility Helper - Retail **3.7.8**. Announcements do less work. Combat lines are checked twice a second, and only while Read combat is on. A repeat of the same line is skipped. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-15:** BMG Alt Manager **1.0.2** (`BMGAM`, retail) and BMG Alt Manager - WoW Forever **1.0.1** (`BMGAM-forever`). Forget removes the selected character from that flavor’s roster. Do not install Retail `BMGAM` into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.4.8** and Accessibility Helper - Retail **3.7.7**. A skill increase says the new rank and the cap, including after a craft. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.4.7** and Accessibility Helper - Retail **3.7.6**. The tooltip read key can use Alt, Control, Shift, a mouse button, or the mouse wheel. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.4.6** and Accessibility Helper - Retail **3.7.5**. A tame that fails because a pet is already out says “Another pet is active.” Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.4.5** and Accessibility Helper - Retail **3.7.4**. The tooltip reader no longer speaks a stray number after the visible lines. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.4.4** and Accessibility Helper - Retail **3.7.3**. A tame that fails because a pet is already out says “Another pet is active.” Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.4.3** and Accessibility Helper - Retail **3.7.2**. The Pet switch speaks a tame as it starts, when the pet is tamed, and why a target cannot be tamed. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.4.2** and Accessibility Helper - Retail **3.7.1**. The status reader no longer registers the combat log. A mend still speaks when that cast succeeds. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.4.1** and Accessibility Helper - Retail **3.7.0**. Pet health under 35 percent skips a secret health number instead of filling the error log. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-10:** Accessibility Helper - Retail **3.6.9** (`AccessibilityHelper`, `AccessibilityHelperDB`). Same window and features as Accessibility Helper - WoW Forever **1.4.0**. Do not install this folder into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.4.0** (`AccessibilityHelper-forever`, `AccessibilityHelperForeverDB`, `client: "forever"`). Ships the status lines, pet lines, and Commands page. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-11-10:** Accessibility Helper - WoW Forever **1.3.3** (`AccessibilityHelper-forever`, `AccessibilityHelperForeverDB`, `client: "forever"`). Escape closes the helper window without calling the protected stop-casting function. Rewards, chat progress, and NPC windows are in this version. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- Catalog-driven list of addons (folder lists, toc interfaces, SavedVariables names) and apps (flavor, status shipped/planned, exe prefix).
- **2026-11-09:** catalog lists **WowGPS - WoW Forever** (`wowgps-forever`, **1.1.6**, `WowGPSForeverDB`, `client: "forever"`). Add can choose a type, Saved can edit a place, and the Type dropdown has a black background and a border. Do not install Retail `wowgps/` into `_forever_`.
- **2026-11-09:** catalog lists **BMG Alt Manager - WoW Forever** (`BMGAM-forever`, **1.0.0**, `bmgam_SavedVariables`, `client: "forever"`). Installs into `_forever_` only. Do not install Retail `BMGAM` into `_forever_`. A retail export does not load into this copy.
- **2026-11-08:** BMG Unit Frames is removed from the catalog. Retail, Classic Era, Anniversary, Classic (MoP), and WoW Forever are gone. The updater no longer installs them.
- **2026-11-08:** Light Paws Loadouts - WoW Forever **1.5.5** (`lpl-forever`, `LPLForeverDB`, `client: "forever"`). A minimap button opens the window. A broker plugin shows the icon and the name, and clicking either one opens the window. Do not install Retail `lpl/` into `_forever_`.
- **2026-11-08:** Light Paws Loadouts - WoW Forever **1.5.4** (`lpl-forever`, `LPLForeverDB`, `client: "forever"`). Settings sets the window scale. A class talent page shows three trees. A node past the third tree stays in that tree. Do not install Retail `lpl/` into `_forever_`.
- **2026-11-08:** Light Paws Loadouts - WoW Forever **1.5.3** (`lpl-forever`, `LPLForeverDB`, `client: "forever"`). Phase 5 adds macros, addon sets, and addon profiles, and removes the PvP Talents tab. Talents can save a full 51-point plan. Do not install Retail `lpl/` into `_forever_`.
- **2026-10-31:** catalog lists **BMG Alt Manager** (`BMGAM`, **1.0.1**, `bmgam_SavedVariables`, `client: "retail"`). The install also copies `BMGAM_Account`, `BMGAM_Quests`, `BMGAM_Achievements`, and `BMGAM_Collections`. Midnight only. Those four must stay enabled or the main addon will not load.
- **1.2.2:** WoW Forever installs only into `_forever_` (product `wowf`, Interface `16001`). Never `_classic_beta_`.
- **1.2.1:** Applications and addons are grouped by game flavor. An addon or app installs only when the player clicks Install. Automatic updates replace only copies that are already installed. Anniversary interface numbers are 20505 and up, so they are not listed under Burning Crusade. Forever interface numbers are not treated as Retail.
- **2026-10-15:** Accessibility Helper **3.6.7**. Merchant cursor no longer compares a secret `UnitName("npc")`. If the name stays secret, the vendor line is skipped.
- **2026-10-14:** AllQuest **1.1.6**. A Labyrinth chamber lists its scenario objectives and counts, not only the stage line.
- **2026-10-14:** AllQuest **1.1.5**. Quest complete uses Blizzard’s quest-complete sound. A Labyrinth shows its name, tier, lives, chamber, and scenario objectives. Nemesis pack extras are not attached on a Labyrinth.
- **2026-10-13:** WowGPS **1.0.1**. Retail Interface **120105** (patch 12.1.5). Older Interface numbers stay so 12.1.0 still loads.
- **2026-10-13:** BMG Unit Frames (Retail) **1.1.2**. Retail Interface **120105** (patch 12.1.5). Era, Anniversary, and MoP stay **1.1.1**.
- **2026-10-13:** Light Paws Loadouts (Retail) **1.2.5**. Retail Interface **120105** (patch 12.1.5). Older Interface numbers stay so 12.1.0 still loads.
- **2026-10-13:** FPSDiag **0.3.2**. Retail Interface **120105** (patch 12.1.5). Older Interface numbers stay.
- **2026-10-13:** Exploration **2.0.3**. Retail Interface **120105** (patch 12.1.5). `120100` stays so 12.1.0 still loads.
- **2026-10-13:** Cooldown Assist **1.1.1**. Retail Interface **120105** (patch 12.1.5). Older Interface numbers stay so 12.1.0 still loads.
- **2026-10-13:** AllQuest **1.1.4**. Retail Interface **120105** (patch 12.1.5). Data packs stay 1.0.0. Older Interface numbers stay so 12.1.0 still loads.
- **2026-10-13:** Accessibility Helper **3.6.6**. Retail Interface **120105** (patch 12.1.5). Older Interface numbers stay so 12.1.0 still loads.
- **2026-10-02:** catalog lists **WowGPS - WoW Forever** (`wowgps-forever`, **1.1.2**, `WowGPSForeverDB`, `client: "forever"`). Search, an arrow, saved places, flight and dungeon pins, boat and zeppelin steps, and import/export. Do not install Retail `wowgps/` into `_forever_`.
- **2026-10-01:** Light Paws Loadouts (Retail) **1.2.4**. Drag a saved build onto an action bar. Pressing that button applies the build and does not open the window. Housing, Macros, and Addons Manager have no drag button.
- **2026-09-21:** Light Paws Loadouts (Retail) **1.1.7**. Talent import rejects a Blizzard string whose tree hash does not match the live tree.
- **2026-09-27:** catalog lists **Light Paws Loadouts - WoW Forever** phase 4 (`lpl-forever`, **1.4.8**, `LPLForeverDB`, `client: "forever"`). Edit Mode layouts and composite loadouts. This replaces the 1.4.3 package. Do not install Retail `lpl/` into `_forever_`.
- **2026-09-27:** catalog lists **Light Paws Loadouts - WoW Forever** phase 3 (`lpl-forever`, **1.4.3**, `LPLForeverDB`, `client: "forever"`). Action bars, keybinding profiles, and equipment. This replaces the 1.2.7 talent-only package. Do not install Retail `lpl/` into `_forever_`.
- **2026-09-27:** catalog lists **Light Paws Loadouts - WoW Forever** phase 2 (`lpl-forever`, **1.2.7**, `LPLForeverDB`, `client: "forever"`). Talent builds only. This replaces the 1.0.1 package. Do not install Retail `lpl/` into `_forever_`.
- **2026-09-27:** catalog lists **Accessibility Helper - WoW Forever** (`AccessibilityHelper-forever`, **1.0.2**, `AccessibilityHelperForeverDB`, `client: "forever"`). Tooltip reader is on by default. Do not install Retail `AccessibilityHelper/` into `_forever_`.
- **2026-09-26:** BMG Unit Frames - WoW Forever is **1.2.1** (`BMG-Unit-frames-forever`, `BMGUnitFramesForeverDB`, `client: "forever"`). Interfaces `16002`, `16001`, `16000`, `121500`, `121000`. Author and AddOns category Blind Mice Gaming. Key Bindings category **BMGUF**. Export selects the layout code for Ctrl+C and does not call protected `CopyToClipboard`. Installs into `_forever_` only. Never `_classic_beta_`.
- **2026-09-17:** catalog lists **five** BMG Unit Frames packages. Forever is **1.2.1**; Retail / Era / Anniversary / Classic are **1.1.1**. Forever installs into `_forever_` only. Never `_classic_beta_`. Players refresh the catalog from `main`. The shipped 1.2.0 exe needs a local `app.py` that includes that Forever folder list.
- **2026-09-17:** catalog also lists **Light Paws Loadouts - WoW Forever** (`lpl-forever`, `1.0.1`, `LPLForeverDB`, `client: "forever"`). Same Forever product folders as Unit Frames. Do not install Retail `lpl/` into `_forever_`.
- **2026-09-17:** catalog also lists **AllQuest - WoW Forever** (`AllQuest-forever` + `AllQuest_Data_Forever`, `1.0.0`, `AllQuestForeverDB` / `AllQuestForeverCharDB`, `client: "forever"`). Tracker-first; journal pack is a stub. Do not install Retail `AllQuest/` or Midnight/Era packs into `_forever_`.
- Install/update addons into the correct WoW `_retail_` / `_classic_era_` / … `Interface/AddOns` trees.
- Download GitHub release Setups for desktop apps.
- Self-update of the updater exe.
- 1.1.5: SSL-safe GitHub downloads on frozen installs.
- 1.1.6: catalog bump with AllQuest.
- 1.1.7: self-update no longer trips PyInstaller parent-process validation.
- 1.1.8: download progress immediately; self-update runs **before** app installs.
- Addon updates (auto and manual) install even while World of Warcraft is open. Status tells the player to `/reload` in-game. If a folder is locked, files are overwritten in place.
- **1.1.9:** automatic addon updates no longer wait for Wow.exe to close.
- **1.2.0:** self-update starts as soon as the catalog shows a newer `updaterVersion` (not after the addon TOC scan, and not only when the addon auto-update box is checked). Rechecks every 10 minutes. Silent Setup relaunches the new exe.

## Development plan

Updater is the distribution spine. Product locks (2026-08-23): **all** Light Paws addons and desktops appear here. Planned rows exist for Anniversary/MoP/Era LPLM so the UI can show “coming” without a fake zip.

Version compare for addons is catalog `version` vs installed toc. **Short versions** (AH 3.6.2) are a product preference; numeric compare can treat 3.6.18 as newer than 3.6.2.

## Sources and data

- `updater/catalog.json` — single source of truth for what players can install.
- GitHub repo zip / raw files for addon folders.
- GitHub Releases for `.exe` Setups.
- Does not scrape CurseForge or Wago as the ship path.

## What worked

- One catalog for addons + apps.
- Click-to-install, then automatic updates only for copies that are already installed.
- Applications and addons listed under a game-flavor heading instead of one mixed list.
- Keeping addon folders at **repo root** so copy paths stay `source/AllQuest/`.
- SSL via certifi on frozen Python (same class of bug as LPLM/LPTM).
- Installing addon files while the client is running, then `/reload`.

## What did not work

- Nesting addons under `AddOns/` in the repo (would break copy paths).
- Self-update racing PyInstaller parent checks (1.1.7).
- Running app installs before updater self-update (1.1.8 orders self-update first).
- Progress UI that stayed empty until the download finished (1.1.8).
- Waiting for Wow.exe to close before automatic addon updates. Addons load from disk on `/reload`; the game does not need to quit.
- Anniversary and Burning Crusade Classic used the same interface band (20000–29999), so Anniversary addons also appeared under TBC. Anniversary is now 20505 and up. Forever interface numbers at 121000 and above were also counted as Retail; those numbers stay on WoW Forever.
- 1.1.8 self-update waited until every addon TOC was fetched, and only ran if “Automatically update installed addons and apps” was on. A long-running instance never re-checked. Silent Setup also skipped launching the new exe (`skipifsilent`).

## Open work

- Flip `status: planned` to shipped when Era LPLM / Anniversary / MoP actually have Setups.
- Do not put 1.0.0 setup URLs in a flavor `catalog.json` until the GitHub asset exists (Era LPLM stub risk).
