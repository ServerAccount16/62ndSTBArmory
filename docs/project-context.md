# Project context

Last updated: 2026-12-17. This repository is being reworked incrementally, with a new chat expected per task. Read AGENTS.md and inspect current files/status before editing; these notes are a handoff, not authorization to begin deferred work.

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
- See pbo-structure.md for the 25 current addon folders (20 STB, five AFL).
- The M41 HEAA addition, FactionForge integration, revised explosive masses and supporting TCP compatibility split are grouped in the commit titled "Add M41 HEAA, integrate 62nd faction, and revise explosive masses". Supply-pod adapters, documented cleanup/removals, historical equipment references and project conventions are grouped in the following commit titled "Add TCP supply pod adapters and complete Armory cleanup". The separate Arsenal mission.sqm and foldedMods.txt edits remain uncommitted; preserve them.
- Git may report sandbox ownership mismatch. Use a per-command safe.directory override for this checkout, rather than changing global Git settings.

## VISR solo ready-check test (2026-12-17)

The development build included three other local addons. The isolated VISR source build contains 25 PBOs. Dedicated multiplayer testing remains pending.

Optional Client AI ready-check test defaults Off. With one human in the group, choose All ready or Mixed replies and start a normal live check. Server schedules AI responses for the original units and session only. Caller still answers manually. See docs/testing/visr.md. Strict HEMTT check and 28-PBO build passed with known GitHub, wiki and Arma Tools warnings. Verified packaged checksum, 16 scripts and matching standalone PBO. In-game validation pending.

## VISR live pass 3 (2026-12-17)

User liked pass 2 with roster lookup and requested numbered seats. Live leaders now default to 01â€“08, corpsmen to pulse and automatic riflemen to a temporary ready prompt only. Client Idle readout offers slot, spares, spares / rounds, pulse or callsign only. Two six-second ammo overlays and server-coordinated 20-second player checks with explicit Ready, Stand by and Unable replies via ACE Self Interaction â†’ VISR and unbound CBA keys. Slot 1 initiates for the squad, 5 for 5â€“8. Server must load this build too. Simulated preview stays separate. See [testing](testing/visr.md).

Strict check (42 configs, 89 SQF), full HEMTT build (28 PBOs), packaged prefix/checksum, 16 script hashes, 16 textures and matching standalone copy verified. Offline model covered scope, receipt, changed answers and expiry. GitHub lookup unavailable, bundled wiki fallback and missing Arma Tools warning. No live pass 3 in-game validation yet, especially ACE controls, multiplayer and JIP.

## VISR live pass 2 and eight-member Rifle Squad (2026-12-17)

User screenshot confirms the seven live entries at 1080p in pass 1. Pass 2 replaces the upper-right name hint with a six-second VISR overlay grouped by fireteam. Only the standard Rifle Squad (FF_62ND_g44) gains Unit7, a second FF_62ND_u1 rifleman. Retain this on reimport. Strict HEMTT and 28-PBO build passed with the same environmental warnings. Compared unpacked faction config against previous build, verified only Unit7 was added, verified 12 VISR scripts and matching standalone VISR PBO. New layout and eighth member pending in-game test.

## VISR squad telemetry live pass 1 (2026-12-17)

Faction order update. Preserve SL / Combat Life Saver / TL in positions 1 / 2 / 5 for FF_62ND_g44, g73, g76 and each seven-member block of g72 on reimport. Ranks, unit counts, loadouts and offsets per role retained. Motorized Reinforcements remains one 14-member group with an eight-seat VISR limit. Strict check and 28-PBO build passed, all four orders verified in the unpacked faction PBO. Test newly placed Eden groups. In-game results pending.

Existing 62stb_compat_tcp_visr now defaults to Automatic with TCP VISR. Live names, optional personal ID, duplicate suffixes, ACE or keybind full name lookup, role-based 8 seats with optional STB_Visr_slot mission pins. Targeted CBA queries read owner-side primary-muzzle nonempty spare counts and rounds. ACE pulse and unconscious state when available. Simulated preview is separate. No live ready checks or deterioration estimate. See [setup, seat rules and tests](testing/visr.md).

Strict HEMTT check (42 configs, 85 SQF) and full 28-PBO build passed with bundled wiki fallback, failed update check and missing Arma Tools warning. Verified PBO prefix/checksum, 12 scripts, 16 textures and matching standalone copy. Offline model exercised faction Rifle Squad order, departure, pin, duplicate tags and partial ammo. No live in-game or multiplayer validation. Earlier user acceptance was Preview 1 visuals only.

## VISR squad telemetry preview (2026-12-17)

User approved the Revision 5 mockup, requesting a gap without raised inner ends for the assistant lead. Preview 1 implements that change in 62stb_compat_tcp_visr. [Testing and setup](testing/visr.md). Local simulated data only, off by default. TCP UI keybind actually invokes TCP_fnc_visrInitDisplay, which fires TCP_visrToggle before setting TCP_VISR_ACTIVE and TCP_VISR_CLASS. Check both after the event. Profile color plus custom CBA warning colors. Optional ACE self-action and unbound CBA replay. No TCP or AFL changes.

Preview 1 passed strict check and build. User accepted the squad lead layout in standard and low light at 1920Ã—1080 (02:22:33 and 02:22:39 screenshots), requesting stronger ready-check bars.

Preview 2 adds a bright rim and dark edge during pulse peaks and simulated acknowledgments. Same two 1.35 s pulses, idle appearance and roster geometry. Strict HEMTT check (42 configs, 78 SQF) and full 28-PBO build passed. GitHub lookup failure, bundled wiki fallback and missing Arma 3 Tools warning. Verified checksum, both changed scripts, 16 textures and matching standalone PBO. Preview 2 visibility pending in-game review. Live roster, synchronization, role assignment, medical and ammunition logic and real ready checks are deferred.

## TCP wrist native attachment test (2026-12-17)

Restored 62stb_compat_tcp_tacpad to the full Armory build. Fit 8 stays archived on codex/tacpad-fit8 at f5ecab7. The separate standalone mod remains the old comparison build. Load only the full build for [this test](testing/tacpad.md).

Kenny from TCP reported that worn vest hidden selections cannot be changed at runtime and suggested native attachment. The local model uses attachTo with bone rotation and measures the zero-offset frame at the start of the R3 hold. No watch overlay. The 13:36-13:37 user test confirmed leftforearmroll attachment on the black slim sleeve, with the raised plate visible in first and third person. Normal placement showed stock glass even with ui=true. The cause remains unresolved.

Native pass 2 user test at 13:51-13:52 showed the complete raised live map at 75 mm, partial occlusion at the hinge and stock glass at the bezel and outward positions despite attached=true and draw=true. Cause of occlusion remains uncertain.

Native pass 3 tests an optional raised housing with a recessed display and two mounting tabs. Default height is 66 mm. Ctrl+Shift+Y cycles 61 mm, 71 mm, bare 75 mm reference, outward hinge and back. Ctrl+Alt+T starts the slow check. Strict HEMTT check and full 28-PBO build passed. Verified prefix, checksum, packed scripts, new model, unchanged reference glass and RTMs. Bundled wiki fallback and missing Arma Tools warning. User screenshots at 14:00-14:01 show all three raised frames rendering alongside the original lit screen. The outward hinge map remains partially covered. User wants the live map inside the existing bezel. Pause further raised housing iterations. The [TCP follow-up](testing/tacpad-tcp-request.md) proposes a config-defined UI texture on one vest. Feasibility, movement and cleanup remain unverified. Native pass 3 stays in the test build.

First-person occlusion remains the leading explanation. [T83599](https://feedback.bistudio.com/T83599) reports the hand attachment case. [T73659](https://feedback.bistudio.com/T73659) discusses foreground rendering in vehicles as a community explanation. [SPOTREP 120](https://dev.arma3.com/post/spotrep-00120) addresses animation tracking. No verified render-order fix found. Before requesting model edits, test a contrasting plate spanning the silhouette from the camera side in a fixed pose and compare both views. Research only, no new build or in-game result.

### Historical TACPAD test notes (2026-12-16)

Phase 2 screen prototype built for in-game testing. User accepted revision 3 first-person alignment as the baseline, with reservations about bulky third-person armor. Keep the animation. The ODST TACPAD vest exposes armor textures and wrist variants without an independent glass slot. A local bevelled P3D with UI-on-texture is configured for the steady first-person hold only. Uses the R3 Spine2-relative pose and Spine3 memory origin, with estimated fit pending calibration. No TCP or GXTS assets copied. Optional installed 1erGTD ctab_core 2.7 marker functions run against existing cTab lists. No gear registration changes, touchscreen or Devastator integration. Controls and calibration in docs/testing/tacpad.md.

Phase 2 strict HEMTT check passed (41 configs, 73 SQF), full build passed (27 PBOs, bundled wiki and Arma Tools detection warnings). Confirmed packaged checksum, model faces and UI texture, material, map config, scripts, unchanged R3 animation and matching standalone copy. The initial screen loaded (ui=true) during the 15:51:45 slow check, but its projected top edge was near y=944 at 1920x1080 and the bottom was off-screen. TCP stock glass remained visible. Fit 2 moves the screen left 12.5 mm, up 64 mm and toward the viewer an estimated 38 mm, scales to 81% and rolls clockwise one degree. Strict check, full build and packaged file checks passed. Fit 2 RPT at 19:07:26 showed ui=true and projected corners near the bezel. The user screenshot at 19:07:28 still showed stock glass, possibly after the old three-second display window. Depth remains uncertain.

Fit 3 scales the local model and its distance from the camera by 0.80 together to maintain projection, adds reverse faces and logs actual object corners and recent map draw status. Slow playback now holds for seven of nine seconds. Normal R3 RTM unchanged. Strict check, full HEMTT build, PBO checksum, matching standalone copy, opposing UV pairs and 6,097 identical slow-clip bone matrices verified. Fit 3 in game at 19:49:02 showed the live header above the casing while the stock display still covered the map. RPT reported draw=true.

Fit 4 defaults to a first-person foreground map fitted inside the projected wrist corners. Ctrl+Shift+Y switches to physical glass for comparison. Both use [-12.5,54,38,0.74] and the physical depth ratio defaults to 0.68. Strict HEMTT check and full 27-PBO build passed. Verified packed scripts, config, checksum and standalone copy. Both RTMs and glass geometry match Fit 3. Fit 4 user test at 20:00:57 showed the foreground below the bezel and jumping during movement. At 20:02:05 physical glass was invisible despite draw=true and projected top corners near (797,673) and (1216,685).

Fit 5 removes the foreground UI. The 3D panel starts from the R3 estimate with [-14,68.5,38,0.82] then follows the leftforearm HitPoints frame when available. Ctrl+Shift+Y cycles depth ratios 0.50, 0.38 and 0.80. Strict HEMTT check and full 27-PBO build passed. Verified packaged scripts, absence of foreground UI, unchanged RTMs and glass geometry, PBO checksum and matching standalone copy. At 20:09:24, 20:09:42 and 20:09:53 the 50%, 38% and 80% screenshots showed only stock glass despite ui=true, draw=true and forearm=true. The 38% projection shifted substantially. First-person depth ordering is suspected.

Fit 6 isolates visibility using a CT_OBJECT watch with the existing glass P3D, fixed at the level-view R3 hold. Ctrl+Shift+Y switches to a world model raised above the wrist. No joint tracking in this calibration build. Strict HEMTT check and full 27-PBO build passed. Verified packed config and scripts, unchanged RTMs and P3D, checksum and matching standalone copy. User confirmed a stable live watch at 20:17:49, undersized and stationary as the arm moved. The 20:18:14 raised model is not visible in the screenshot despite model=true ui=true draw=true.

Fit 7 uses the same watch with a larger calibrated fit. Tracks projected position, roll and scale changes of a line bound to the left forearm relative to the start of each hold. Ctrl+Shift+Y toggles fixed comparison. Strict HEMTT and 27-PBO build passed. Verified packaged scripts, unchanged config, P3D and RTMs, checksum and standalone copy. Synthetic smoothing step and return checked at 30/60/120/144 FPS. The supplied Fit 7 clip shows tracking lag during fast turns at 2.3-3.7 s, size mismatch around 5 s and fixed mode separating at 13-15 s.

Fit 8 removes speed caps in the default watch and smooths only small changes. Ctrl+Shift+Y compares the Fit 7 filter on the same binding. Invalid samples hide the model. Slow mode logs at up to 10 Hz. Strict HEMTT check and full 27-PBO build passed. Verified scripts, unchanged config, P3D and RTMs, checksum and standalone copy. Offline filter replay with 202 valid vertical battery samples from 1.5-5 s at 60 Hz gave under 1.4 px maximum residual at 1080p against the input. User video ArmA 3 2026.12.16 - 23.51.19.03.mp4 shows separation near 5.5 and 17.5 seconds. User wants a surface on the actual worn model. Fit 8 remains an experimental comparison. No new build. ODST 4 Base TACPAD and ItemInfo expose no dedicated active display slot. Compiled mesh internals unconfirmed. See docs/testing/tacpad-tcp-request.md for the proposed TCP test. Verify static texture on a worn variant before testing procedural UI, other wearers and display lifecycle.

Phase 1 revision 3 gesture background. `62stb_compat_tcp_tacpad` adds an unarmed 3-second gesture on Ctrl+Shift+T and a single-player VR scenario, **62nd STB - TACPAD wrist test**, with normal and 9-second slow actions. Load the full build or `.hemttout/standalone/@62nd TACPAD Test`, never both. TCP and CBA_A3 required. Only the test mission equips TCP ODST 4 Black TACPAD, assigns TCP_TACPAD and switches to first person. The original gesture uses no forced camera tracking or armed pose. See `docs/testing/tacpad.md`.

Strict HEMTT check passed (40 configs, 71 SQF files), full build passed (27 PBOs). Verified the revised packaged RTM against the Phase 1 export, the full shoulder weight and matching standalone PBO. HEMTT used bundled wiki data and did not detect Arma 3 Tools. The RTM is unbinarized. **Revision 1 played in game.** User screenshots and RPT confirm the standing ODST 4 Black TACPAD gesture in both views. The screen was nearly edge-on looking down and below frame looking level. Revision 2 moves the shoulder forward, raises the hand 22 cm, aligns both forearm skinning transforms and uses a level Blender camera. Reimport matched across 6,097 bone poses. See exports/TACPAD-Phase1. User confirmed revision 2 was readable in first person, but the hand was high and the gauntlet appeared close to the visor in third person. Keep exports/TACPAD-Phase1 as the comparison copy. Revision 3 in exports/TACPAD-Phase1-R3 lowers the wrist 6.7 cm, advances the elbow about 4 cm, flattens the display and relaxes the hand. The saved Blender playback passed all 6,097 comparisons. Strict HEMTT check and full build passed, and the extracted RTM and both mod copies matched. The user verified the standing gesture. Crouching and scenario discovery remain unverified.

Phase 0 completed in Blender only. Local files under `exports/TACPAD-Phase0/` include the original copy, corrected rig, editable gesture, RTM, playback scene, two-angle MP4 and rebuild scripts. See its README before rebuilding. Both IK cycles cleared by parenting twist controls to the shoulders. Blender 5.3.1 required an in-memory A3OB 2.5.1 action curve adapter and standard rotation inheritance on the separate playback skeleton. Reopened scene comparison passed for 91 samples × 67 bones (max position error 0.00133 mm). Unarmed full-body test with a placeholder screen. No addon, HEMTT build, gameplay changes or in-game validation. Next test the gesture mask and actual TCP alignment in Arma. The setup notes below are historical.

Setup check, 2026-12-16. User confirms shared gauntlet geometry across the five models. Start with one wrist alignment, TACPAD only, and distinguish equipped from open. Defer map features. Steam Blender 5.3.1 on E: opened Downloads/ArmaRig_V6_4.blend (92 bones, 33 meshes) with auto-execution off. Both arm IK chains reported twist-control dependency cycles. Arma 3 Object Builder 2.5.1 from the 4.5 profile registered a3ob.export_rtm and a3ob.import_rtm temporarily via addon_utils.enable in a background session. No preferences saved. Next test a single wrist pose on a copy through RTM export and reimport. No round trip, build or in-game validation yet.

Target 1erGTD cTab (ctab_core) for future work. User expects to switch and excludes Devastator integration. GXTS compat/ctab/postInitClient.sqf already connects to cTab_Android_dlg. The inspected TCP M43D config has 15 TACPAD base classes and 15 black variants across five worn models (Light, Pads, ODST, Breacher, Sharpshooter). Check alignment by model and detect the active TACPAD variant, excluding UGPS. Blender 4.5 profile contains Arma 3 Object Builder RTM scripts. Confirm a working Blender executable, character rig and export round trip before animation work. No implementation started.

Installed PBO inspection only. TCP M43D ODST 4 has separate TCP_TACPAD and TCP_UGPS variants. The TACPAD vest config exposes no separate screen selection. GXTS_PiP_AndroidBFT (Workshop 3851511102) uses GXTS_BFT_RscPiPScreen on a dedicated surface, checks vest/facewear/NVG device state, and aligns its interactive phone view to the torso. Its original cTab compatibility adds tracking items, while the dialog integration targets ctab_core. Test a local live screen over the outer left forearm in first person before committing to a custom gesture or interactive camera. No addon, build or in-game test. Inventory unchanged.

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
