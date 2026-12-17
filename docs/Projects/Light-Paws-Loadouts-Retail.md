# Light Paws Loadouts (Retail)

| Field | Value |
|-------|--------|
| Status | **Shipped** |
| Version | **1.3.9** |
| Type | In-game composite loadout vault |
| Folder | `lpl/` |
| Clients | Retail (`120107`, `120105`, `120100`, `120007`, `120001`) |
| SavedVariables | `LPLDB` |
| Slash | `/lpl` opens the window. `/lpl act` applies one saved build and does not open the window. |
| Optional | LibTalentTree-1.0 (bundled) |

## Description

Retail **Light Paws Loadouts** is the in-game vault: plan, save, share (Battle.net-style strings), and apply **composite loadouts** — talents, action bars, keybinds, gear, PvP talents, Cooldown Manager, Edit Mode, conditions, macros, addon sets, and an addons-manager (import strings for WeakAuras, ElvUI, Plater, etc.).

This is the pattern every Classic flavor is supposed to **clone for UX** while replacing the talent engine.

## Features (modules)

- **Talents** — Midnight class / spec / hero trees, sandbox, share, activate (`C_Traits` / loadout strings).
- **Action bars** — slot codec, cursor, editor, bars including modern extra bars / skyriding where Retail has them.
- **Keybinds** — capture/apply/share.
- **Equipment** — sets, cursor, restrictions.
- **PvP talents** — Retail PvP tab.
- **Cooldown Manager** — Retail CDM layouts.
- **Edit Mode** — HUD layouts.
- **Loadouts** — composite bundles of the above.
- **Conditions** — when a loadout should prompt/apply.
- **Macros** — sets + icon picker.
- **Addon sets** — enable/disable lists.
- **Addons manager** — detect/import third-party profile strings (WeakAuras `!WA:`, ElvUI, Plater, Cell, TMW, Grid2, MDT `!` blobs, etc.).
- Vault import chooser, list grouping/filtering, tooltip accessibility, activate feedback.
- Limits → Hero Talents is **per specialization**. Shared trees (e.g. Hunter Pack Leader) list under each spec; checking Beast Mastery does not check Survival. Storage is `specID:heroID`, not the hero id alone.
- Every Limits list (Talents, Loadouts, Action Bars, Equipment, PvP Talents, Edit Mode, Cooldown Manager) shows the existing summary on one line, then `Limits Set: …` or `Limit Set: None`. Talent builds use `Level: N` instead of `Lv`. A hero-talent limit groups under the class (not Other) with **Class Spec** then an indented **hero name**, both the same bold size as a spec header.
- 1.1.3: cursor / action-bar macro fixes (shipped with AH 3.6.16 bump).
- **1.1.4 Housing Blueprints** — vault tab like Macro Manager / Addons Manager: name, notes, Blizzard code. Retail only. Icon `housing_64.png`. Generic Import auto-detects live `Ag…` codes; chooser stays Macro vs Addon Profile. **Copy for House** copies the code and speaks/prints plot import steps. Window min height fits every sidebar tab. LPL does not place the house. Plan: [`docs/reports/lpl-housing-blueprints-plan.md`](../reports/lpl-housing-blueprints-plan.md).
- **1.1.5 Limits lists** — hero talents are per spec (`specID:heroID`). Every Limits tab shows `Limits Set: …` or `Limit Set: None`. Talent builds use `Level: N`. A hero-talent limit groups under the class with **Class Spec** then an indented bold hero name.
- Hero-talent Limits do not block apply when the player has no hero tree yet (e.g. a level 10 Hunter). Class still has to match; combat is checked by activate, not by Limits.
- **1.1.6:** apply a hero-limited set before hero talents unlock (any class) if the class matches and the player is out of combat.
- **1.1.7:** Blizzard talent import stops when the string’s tree hash does not match the live tree, so an older string cannot spend points on the wrong nodes after a talent-tree patch.
- **1.1.8:** Each saved build row, except Macros, Addons Manager, and Housing, has a drag icon on the right. Drag it onto an action bar. Pressing that button runs `/lpl act` and applies the build. `/lpl` with nothing after it still opens the window. The bar macro uses the build name (16 characters). Deleting the build removes the macro. The icon is `icons/activate_64` (loadout card on an action bar).
- **1.1.9:** The drag icon is not a child of the list row. The row was eating the click, so the drag never put a macro on the cursor.
- **1.2.0:** Drag pickup calls `PickupMacro` once, by macro name. A second call was putting the macro back down, and the failure check was clearing the cursor.
- **1.2.1:** The action bar keeps the card icon (`icons/activate_64`). The macro was falling back to the question mark, and the bar redraw was painting that instead.
- **1.2.2:** Drag uses the normal macro icon again so pickup works. The card picture is painted onto the action bar button after the drop. Putting the addon file into CreateMacro stopped the drag.
- **1.2.3:** The card icon is stored on the macro when the client accepts that file. If it does not, drag still works and the bar button draws the card over the question mark. Icon file: `icons/activate_64.blp`, also `Interface\Icons\lpl_activate.blp`.
- **1.2.4:** Shipped. Drag a saved build onto an action bar. Pressing that button applies the build and does not open the window. Housing, Macros, and Addons Manager have no drag button.
- **1.2.5:** Retail Interface `120105` for patch 12.1.5. `120100` stays so 12.1.0 still loads.
- **1.2.6 Profiles:** a book tab on the main rail stores talents, bars, keybinds, gear, PvP, Cooldown Manager, Edit Mode, loadouts, conditions, macros, addon sets, addon profiles, and housing. Create starts empty. Load switches the vault the other tabs read. Rename and delete work; the last profile cannot be deleted. Existing saves move into Default once. Export and import use one `!LPLP1!` code for the whole profile, and that code only imports into Retail. Window position stays out of the profile. The rail keeps every icon on screen, including Profiles. If the window is short, the icons shrink instead of hiding the last tab. Icon file: `icons/profiles_64.tga`.
- **1.2.8:** A hearthstone toy saved on an action bar set is placed from the toy box. The slot already showed the icon. Apply was picking it up as a bag item, so the cursor stayed empty.
- **1.2.9:** A hearthstone toy is placed on the bar without checking the cursor. If the toy still will not sit on the slot, Apply puts a button that uses that item. Bar 6, Bar 7, and Bar 8 are shown when the set uses them.
- **1.3.0:** Left-click drag on the action bar page moves a slot onto another slot. A filled destination swaps with the slot you dragged. Dropping a spell, item, or macro from the game onto a filled slot puts that icon in the slot and picks up the icon that was there.
- **1.3.1:** A long set name on the Loadout page stays inside its link box. The box grows taller and the name wraps inside it.
- **1.3.2:** Editing, updating, or saving a talent build no longer reloads the class, hero, and spec trees for every node. The talent view loads once, and later clicks only repaint the nodes.
- **1.3.4:** Addon Set Activate turns on only the addons checked in that set and its linked sets. Other addons are turned off. Protected addons and Blizzard addons stay on.
- **1.3.5:** Talent Activate no longer saves an empty Blizzard tree when the saved points do not land. It waits until the reset is visible, spends the saved points, and leaves the current talents in place if none of those points apply.
- **1.3.6:** Imported talent names use `Class | Specialization | Hero` instead of `>`. The red New button no longer sits in the saved-builds list when builds are already there.
- **1.3.7:** Retail Interface `120107` for patch 12.1.7. Older Interface numbers stay so 12.1.5 and 12.1.0 still load.
- **1.3.8:** Addon Sets count the addons enabled for this character, the same list the in-game addon window uses. A category header shows that count. Update replaces the checklist with those addons. Save keeps it. An addon that is enabled only on another character is not counted.
- **1.3.9:** Addon Sets name each missing addon. The set line, the editor status, and the Activate warning list those names. Update checks the addons enabled for this character, including ones that were already selected.
- **1.3.3:** Saved Builds Import sits in the footer row with New Build, Edit, Activate, Export, Limits, and Delete. The editor still has its own Import button.

## Development plan

Retail LPL matured as the **reference vault**. Later Classic work (phases 0–5 on Era) was “keep vault UX, rewrite talent engines, drop CDM / Retail PvP / hero / skyriding.”

Desktop siblings: **LPTM** (talent planner) and **LPLM** (loadout catalog + community).

**Housing Blueprints:** Phases 0–3 shipped in **1.1.4**. Phase 1 (`.tga`/`.blp`) only if the PNG looks soft in-game. Not a loadout activate segment.

## Sources and data

- Blizzard talent/loadout/edit-mode/CDM APIs.
- Bundled LibTalentTree-1.0.
- No Classic talent CSV in this tree (Era CSVs live under `Tools/lpl-classic-era/`).
- **Housing codes:** detect locked from public samples on [WoWDB Housing](https://housing.wowdb.com/) (Has Blueprint Code) and official forums (24-char `Ag…` tokens). Also Wago type `HOUSING-BLUEPRINTS`, WoWkea Discord Blueprints Depot. In-game Copy to Clipboard is the format source of truth. See [`docs/Resources.md`](../Resources.md).

## What worked

- Segment architecture (`ModuleRegistry`) so flavors can stub or drop tabs.
- Share strings per segment plus composite loadouts.
- Addons manager as “paste detector,” not a pirate copy of those addons’ UIs.
- Housing should follow the same paste-detector pattern: we store the Blizzard code, we do not rebuild the house.

## What did not work

- Assuming Midnight APIs exist on Classic — Era uses `FlavorCompat` / `EraStubs` instead.
- Mixing Era talent rules into this folder — **separate package** is locked.
- `RequiredFrameHeight` above `local function CollectTabs` — Lua treated `CollectTabs` as a missing global (`Sidebar.lua:18`). Helper now sits after `CollectTabs`.
- Hero talent Limits keyed only by subtree id. Pack Leader is the same id on Beast Mastery and Survival, so one checkbox locked both specs.
- Importing a Blizzard talent string without checking `C_Traits.GetTreeHash`. After a tree edit, those bits line up with the new node order and the wrong talents get points. Import now stops when the hash does not match the live tree.
- Local talent-tree builds 1.2.7 through 1.3.3 were reverted on 2026-11-16. New Build could open and a tree could draw, but the nodes, columns, and icons did not match 1.2.6. Retail LPL is 1.2.6 again.
- Dropping a spell, item, or macro on a filled action bar slot replaced that slot and dropped the icon that was there. That icon is now picked up onto the cursor. Left-click drag moves a slot, and a filled destination swaps with it.
- A long talent or action bar name painted outside the Loadout link box and over the unlink buttons. The box now grows to the wrapped name.
- Clicking a talent, pressing Update, or saving a build reloaded the whole class, hero, and spec trees, and asked the game to rebuild the talent view once per node. The view is loaded once per specialization and hero tree. Later clicks only repaint the nodes.
- Addon Set Activate left extra addons enabled. Per-character enable flags override the account list, and Activate was not clearing this character. Activate now turns every addon off for this character, then turns on only the addons checked in the set and its linked sets. Protected addons and Blizzard addons stay on.
- Addon Sets counted an addon as enabled when it was on for any character. The in-game addon list shows this character only. The count and Update now use this character, and an addon is counted only when it is fully enabled.
- Addon Sets named a missing addon only as a count. The set line, the editor status, and the Activate warning now list each missing addon name.
- Addon Set Update cleared addons that were already checked. Refreshing a checkbox ran its click handler and removed that addon from the draft, so Update did not keep the addons enabled for this character. Update now sets the checks without that click, and it reads each addon's enable state by index.
- Talent Activate reset the Blizzard tree and then saved that empty tree when the node list still showed the old ranks, so none of the saved points were purchased. Activate now waits until that reset is visible, purchases the saved points, and rolls the reset back if no points land.
- Imported talent names were joined with `>`. They are now `Class | Specialization | Hero`. The red New button was still drawn in the middle of Saved Builds after Import moved to the footer. That button stays hidden while the build list is showing.
- The Saved Builds Import button sat in the black list, above the footer. A button with no anchor is placed at the top-left of the footer bar, and that bar is nearly black, so it looked like it was floating in the list. Import is now in the footer row, and unused buttons stay on that row if they are shown.
- Hearthstone toys showed on the action bar page because the saved slot keeps the item icon. Apply asked the cursor if the toy was there, got no answer, and skipped the slot. Apply now places the toy without that check. If the toy still will not sit on the slot, it places a `/use item:` button for that hearthstone.

## Open work

- **1.3.6** names an imported talent build `Class | Specialization | Hero` and keeps the red New button off the saved-builds list. **1.3.5** leaves the current talents in place if the saved points do not land, instead of saving an empty Blizzard tree. **1.3.4** turns on only the addons checked in an addon set. **1.3.3** puts Saved Builds Import in the footer row with the other list buttons. **1.3.2** keeps talent edits, Update, and Save from reloading the class, hero, and spec trees on every node. **1.3.1** keeps a long set name inside its Loadout link box. The box grows taller and the name wraps inside it. **1.3.0** lets you left-click drag a slot on the action bar page onto another slot, and a filled destination swaps. Dropping a spell, item, or macro from the game onto a filled slot puts that icon in the slot and picks up the icon that was there. **1.2.9** places a hearthstone toy on the bar without the cursor check, and uses a `/use item:` button when the toy still will not sit. **1.2.8** skipped those slots. **1.2.7** stays the hero-font release. Hero talent names in the Limits and Filter menus use the same font size as Class, Specialization, Race, and Covenant. Profiles store the whole vault and import only into Retail. Retail Interface is `120105` for patch 12.1.5. Housing, Macros, and Addons Manager have no drag button. A bar press applies the build with the window closed. Addon sets still ask before they replace the addon list. A condition applies the first linked build that fits this character. If the client rejects the card file, the cursor can show the question mark and the bar button still draws the card.
- Uncommitted Module dirty files may exist locally (`ActionBars`, `Loadouts`, `Keybinds`, …). Do not mix into unrelated commits.
- Further Midnight patch talent layout changes track Blizzard, not a BMG DB2 extract. The 2026-09-22 class tuning is damage and effect numbers on existing nodes (no new, moved, or removed talents). LPL reads the live tree, so that pass needs no talent-data update.
- Blizzard import strings are positional. A tree-hash mismatch now fails the import instead of spending the old bits on the current node list.
- Convert Housing icon to `.tga`/`.blp` only if PNG looks soft. No bundled public-code catalog unless assigned. Not a composite loadout segment.
