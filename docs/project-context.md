# Project context

Last updated: 2026-12-16. This repository is being reworked incrementally, with a new chat expected per task. Read AGENTS.md and inspect current files/status before editing; these notes are a handoff, not authorization to begin deferred work.

## Working preferences

- Use HEMTT and one cohesive feature per addon/PBO. Many small, clearly scoped compatibility addons are welcome.
- Make useful features easy to extract into standalone Workshop mods: local assets/scripts, explicit dependencies, minimal unnecessary Armory coupling. Shared dependencies are fine when genuinely needed.
- Preserve existing gameplay classnames and mission compatibility during structural changes.
- User reports permission to inspect/reverse-engineer installed Workshop mods for this project. Prefer referencing their installed assets rather than copying them into this repository.
- TCP means The Cole Protocol; OPTRE means Operation TREBUCHET. UNSC Foundries also contains separate Splits and DMNS implementations; do not assume they use OPTRE's functions.

## Repository and local sources

- Workspace: F:\ArmA Mods\62nd_STB_Armory
- Git origin: https://github.com/ServerAccount16/62ndSTBArmory.git
- Workshop: F:\SteamLibrary\steamapps\common\Arma 3\!Workshop
- Game logs: C:\Users\ryan\AppData\Local\Arma 3\*.rpt
- See pbo-structure.md for the 24 current addon folders (19 STB, five AFL).
- The M41 HEAA addition, FactionForge integration, revised explosive masses and supporting TCP compatibility split are grouped in the commit titled "Add M41 HEAA, integrate 62nd faction, and revise explosive masses". Supply-pod adapters, documented cleanup/removals, historical equipment references and project conventions are grouped in the following commit titled "Add TCP supply pod adapters and complete Armory cleanup". The separate Arsenal mission.sqm and foldedMods.txt edits remain uncommitted; preserve them.
- Git may report sandbox ownership mismatch. Use a per-command safe.directory override for this checkout, rather than changing global Git settings.

## Completed cleanup

- pbo_include was emptied at the user's request; retain the folder. The bundled third-party collection will be restored later. This folder and build outputs are Git-ignored.
- Removed 62stb_armor and its textures. Historical config.cpp and macros.hpp are retained in docs/reference/personal_equipment, outside the build. Future helmets/vests should use 62stb_equipment.
- Removed 62stb_balance_vehicles. A future detailed rebuild should align OPTRE vehicles with vanilla balance because TCP weapons use that baseline.
- Split 62stb_compat_tcp_weapons into 62stb_compat_tcp_ace_explosives and 62stb_compat_tcp_ace_huntir, removing unnecessary STB_main dependencies while preserving gameplay definitions.
- User explicitly authorized warning cleanup in AFL. Fixed undefined variables in medical functions, the delayed vehicle-deletion argument/variable issues, and debug-variable casing. Also fixed HMD constant-math quoting, newlines, macro padding, unused declarations, missing medical-Falcon metadata, and include-path casing. This was not a broad AFL rewrite; leave AFL alone unless requested. Those runtime fixes have build validation, not a dedicated in-game acceptance test.

## Supply pods: implemented and accepted

The seven STB_62nd_SupplyPod_* classes retain OPTRE inheritance, inventories, capacities, and supply-drop module entries in 62stb_supplies.

- 62stb_compat_tcp_supply_pods swaps all seven to TCP's Pod_01 model/default texture and editor preview. No copied TCP assets. Depends on TCP_Weapons_AmmoBoxes_Pod_01.
- Model: \TCP\Weapons\AmmoBoxes\Pod_01\Pod_01.p3d
- All variants currently share the default TCP texture; variant-specific OPTRE textures are overridden.
- Tunable offset is STB_pelicanPodOffset[] = {0,0,-1.5} on STB_62nd_SupplyPod_Empty in addons/62stb_compat_tcp_supply_pods/config.cpp. Axes are Pelican-local right, forward, up, in meters. This is an additional offset, not an absolute slot position.
- The user confirmed the final 1.5-meter downward offset works in-game on 2026-12-09. Earlier 1.0 and 1.25 values were intermediate tests. Do not reset it.
- The TCP adapter wraps OPTRE_fnc_PelicanLoadSupplyPodsMenuLoad and OPTRE_fnc_CS_PelicanDropSupplys through CfgFunctions file overrides, executing the installed originals before adjusting attached pods.
- 62stb_compat_foundries_supply_pods separately wraps Splits_fnc_PelicanLoadSupplyPodsMenuLoad. Depends on Splits_Functions and STB_compat_tcp_supply_pods, with skipWhenMissingDependencies enabled.
- Critical diagnosis: the user was testing Splits_UNSC_D77_TC_Pelican. The original OPTRE-only patch did nothing for that menu. RPT confirmed the correct PBO was loaded; Foundries' separate loader was the missing path.
- Foundries original: \Foundries\Splits_FunctionsLibrary\Functions\PelicanMagLiftSystem\fn_PelicanLoadSupplyPodsMenuLoad.sqf. Its cargo-list variable is Splits_Pelican_AttachedToVehiclesEffect.
- Shared helper fn_offsetAttachedPods.sqf only adjusts pods with the config offset and marks them to prevent duplicate application. Emits one 'STB supply pods: adjusted ...' RPT line per invocation, including the first carrier/pod and before/after coordinates.
- Foundries placement is user-tested. Do not claim every multiplayer, OPTRE AI drop, or other Pelican variant has been tested in-game.
- Removing both pod compatibility PBOs restores the original STB pod appearance/attachment behavior. Keep the core supplies addon.


## FactionForge faction: integrated 2026-12-09

- Added `addons/62stb_faction`, built as `62STB_62stb_faction.pbo`, prefix `z\62stb\addons\62stb_faction`. Imported the user's `C:\Users\ryan\Documents\Arma 3\FactionForge\FF_62ND` export dated 15:34:43. Preserved patch `ff_62nd_faction`, faction `FF_62ND`, gameplay classnames, 28 infantry classes, 36 vehicle/static entries, 33 groups, flag, equipment, textures, pylons, and nine runtime scripts.
- Standardized all vehicle/static display names; retained mod-specific variants, corrected rocket/AA Warthog and Shortsword labels, added popular names and clear role qualifiers. Invented M901 'Mule' for the maintenance cart and UH-144M for the medical Falcon. Full mapping and naming rationale: `docs/reference/faction/integration.md`. Original editable `.ffdata`, gear report and export README are retained there as reference material.
- On 2026-12-16 removed Advanced Remote Control (ARC) from the faction dependency list and both battery loadout definitions. The archived FactionForge export still references ARC. Omit those entries on any reimport. Strict HEMTT checks and a full local build passed. In-game validation without ARC remains pending.
- Preserved other exported dependencies, including `afl_statusmonitor` used by the loadouts. No added `STB_main` dependency. Extracting this faction requires its listed gear/vehicle addons. Do not load the original standalone FactionForge PBO alongside the aux version.
- Updated the CfgFunctions path to the addon prefix, corrected EventHandlers casing, raised requiredVersion to 2.10 for the exported EntityCreated handler, and applied equivalent array-comparison lint fixes. No balance changes.
- `hemtt check --error-on-all` and full `hemtt build` passed; 23 PBOs now exist in `.hemttout/build`. Packaged faction config and all nine scripts verified. HEMTT still reports failed GitHub update lookup and missing Arma 3 Tools; neither prevented this build. The build also includes the previously pending M41 AA and explosive carry-weight changes. Faction appearance, AI loadouts/randomization, pylons and multiplayer behavior still require in-game acceptance.

## Foundries Pelican liveries: implemented 2026-12-10

- Added `62stb_foundries_pelican_liveries`, a single detachable PBO with only `Splits_Vehicles_Air_Pelican` as its explicit dependency. No Armory, TCP, AFL, or supply-pod dependency. No new vehicles or gameplay changes.
- User-supplied Police v2, Search And Rescue, and Standard v2 archives become **Police**, **Search and Rescue**, and **Standard** entries in `Splits_Pelican_base.textureSources`, inherited by the existing Foundries `Splits_UNSC_D77_TC_Pelican`. Existing spawn texture weights are preserved. Six original paint entries gain explicit stock material paths to restore their finish when switching back.
- Includes 45 PAA maps converted with Bohemia ImageToPAA and nine local RVMATs; selection order is body, wings/gear, weaponry. Uses supplied CO/NOHQ/AS/SMDI/TI maps. EM maps are not enabled: Standard's EM contains full painted hull detail, so using it for emission would illuminate the hull. No Foundries assets are copied into this addon.
- Strict HEMTT check passed (35 configs including materials, 68 SQF files). Full HEMTT build passed (24 PBOs). Packaged config, prefix, checksum, map/material inventory checked. HEMTT's GitHub/wiki lookup and Arma 3 Tools detection warnings remain environmental; ImageToPAA was invoked directly from the installed Tools folder.
- Standalone test mod assembled at `.hemttout/standalone/Foundries Pelican Liveries`, containing this PBO only. Do not load it alongside the Armory copy. Separate-source build/packaging instructions and in-game checklist are in the addon's README. Not signed or published.
- First user in-game test: all three entries appear in the garage, but surfaces render black. RPT `Arma3_x64_2026-12-10_13-30-56.rpt` confirms the Armory PBO loaded and reports 36 failed NOHQ/AS/SMDI/TI loads from the nine custom materials, with no corresponding CO failures. Removed leading backslashes from RVMAT texture paths to match working Foundries materials; config-level paths are unchanged. User confirmed on 2026-12-10 that the corrected liveries render properly; switching, damage transitions, persistence, and multiplayer/JIP acceptance remain pending.
- Correction validation: strict HEMTT check and full 24-PBO build passed; extracted and derapified all nine rebuilt materials and verified all 36 corrected map references. Updated the standalone PBO as well. Build still reports the known GitHub update lookup and Arma 3 Tools detection messages.

- Standalone delivery: user-confirmed corrected PBO copied to `exports/Foundries Pelican Liveries/62STB_62stb_foundries_pelican_liveries.pbo` and SHA-256 matched against the tested build. Requires Foundries and its dependencies, not Armory.

## Build and testing

- TCP M41 HEAA addition (2026-12-09, corrected request): `62stb_compat_tcp_m41_aa` now adds `STB_2Rnd_102mm_Mag_HEAA` inheriting `TCP_2Rnd_102mm_Mag_HEAT`, firing `STB_M_102mm_HEAA` inheriting `TCP_M_102mm_HEAT`. Original HEAT and HEAP definitions remain unchanged. The new magazine is added through its own array in `TCP_102_2`, making all three ammunition types available to both TCP M41 variants. A separate editor holder, `STB_Magazine_2Rnd_102mm_HEAA_Mag`, carries the HEAA magazine. HEAA uses native aircraft-only IR fire-and-forget, direct flight, and AA AI usage, with a separate IR-only sensor component tree. It inherits TCP HEAT damage, penetrator, speed, steering, countermeasure susceptibility, mass, model and two-round capacity. Sensor maximum remains 3.5 km / 250 m/s. The M41 launcher patch retains IR support; existing launcher modes remain for other ammunition. Depends only on TCP HEAT and M41 patches, with no OPTRE or STB_main dependency. Strict HEMTT checks passed (exit 0); GitHub update lookup remains unavailable. Full HEMTT build succeeded on 2026-12-09 (exit 0, 23 PBOs). Extracted and derapified the packaged AA config to verify separate HEAA subclasses, magazine-well registration, and absence of the superseded HEAT overrides. The build reports missing Arma 3 Tools and unavailable GitHub update lookup; neither prevented completion. In-game lock acquisition, pursuit, flares and AI use remain untested; test HEAA in normal direct-fire mode after restarting Arma.

- TCP explosives mass audit (2026-12-09): user reported all five at 3.63 kg in-game. Installed TCP `weapons.pbo` explicitly sets `mass = 80` on all five magazines. Inspection of the then-current Armory source and built PBO confirmed no mass overrides; the uniform weight came from TCP.
- Revised from the user's model-size screenshots: `62stb_compat_tcp_ace_explosives` carry weights are M168 5 kg (`110.23`), M243 1 kg (`22.05`), M250 Antilon 1.5 kg (`33.07`), M725 Lotus 2 kg (`44.09`), Type-14 0.75 kg (`16.53`). Conversion is approximately 22.0462 Arma mass units/kg. Only carry mass changed. These supersede the first-pass 5/2/1/6/15 kg values included in the faction build. Latest revision passed `hemtt check --error-on-all` (25 configs, 68 SQF files); GitHub update lookup still reports its environmental failure. Included in the subsequent full HEMTT build for the separate M41 HEAA round on 2026-12-09; in-game weight acceptance remains pending.
- Weight rationale: the supplied screenshot maps left-to-right to M168, M243, M250, M725, Type-14. M168 is visibly the largest pack, M243 is compact, the two mines are intermediate, and Type-14 is the smallest. All five masses are gameplay estimates, not measurements or canonical specifications. The previously researched Type-14 lore figure of 15 kg was rejected for TCP's small model; its new estimate is 0.75 kg. Appearance alone cannot establish real mass, but it guides the requested carrying-cost balance.

- HEMTT updated from 1.19.0 to 1.24.0 using WinGet package BrettMayson.HEMTT (launcher version 2.1.0 is distinct from tool version).
- Normal commands: hemtt check --error-on-all, then hemtt build for a testable mod.
- If the WinGet alias fails inside the sandbox, the verified direct executable is C:\Users\ryan\AppData\Local\hemtt-versions\1.24.0\hemtt.exe. Discover again if installation changes.
- Output: .hemttout/build. The user's RPT showed Arma loading this folder directly. Restart Arma and create/load fresh pods after changing PBOs.
- Latest 1.5-meter build succeeded, producing 21 PBOs. Strict checks passed before the final numeric offset adjustments; subsequent HEMTT builds also passed.
- Known environmental messages: sandbox GitHub update checks may fail; this does not by itself indicate an outdated HEMTT. Build reports Arma 3 Tools not found. Report accurately; don't mislabel these as project lint failures or silently suppress them.
- build.ps1 runs HEMTT and copies any pbo_include PBO/signature/key files; run_build.cmd wraps logging. build.ps1 still lacks an explicit native-process exit-code check; fixing it was recommended but not yet implemented.
- Build logs are in logs/. Extracted dependency references are under .hemttout/ and are disposable, not source-of-truth or committed assets. Inspect current installed PBOs if references may be stale.

## Deferred work and known follow-ups

- Aircraft: leave for a separate substantial rework.
- Personal equipment: rebuild later, using historical configs only as references.
- Vehicle balance: rebuild later in detail; do not restore the removed global overrides.
- Supplies: broader inventory/dependency review remains deferred. Latest game RPT reported missing TCP_24Rnd_127x20_Mag in the Munitions pod; this is separate from the visual/offset fix and has not been repaired.
- Player balance, statics, weapon carry weights, Arsenal compatibility, TCP intercom patch, main, markers, and music remain for user-directed review. Avoid incidental overhauls.
- Separate M41 HEAA variant is built and its packaged config verified; in-game acceptance remains pending.
