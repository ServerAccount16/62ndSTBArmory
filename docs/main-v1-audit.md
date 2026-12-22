# Main V1 standalone mod audit

22 December 2026 · Local installation and release preset

## Decision

The team settled on 93 mods for V1. The candidates below are deferred. Its Armory includes 14 upstream mods. The latest additions are Air Defenses PLUS, UM ACE Medical Additions, TLB Interactions and Improved Craters. UNSC Infirmary stays separate by request. The [test instructions](../tools/v1/README.md) cover the local preset and rollback.

I screened the 92 other subscriptions by active PBO size. The detailed review covers all 65 at or below 100 MiB, including small frameworks for context. The other 27 are outside this size cut. This is a packaging review only. A small download can still contain a native extension or a widely used framework.

## Future candidates outside V1

1. **ACE3 Enhanced Blood Replacement 1.0.4** has the strongest source evidence. The installed README identifies GPL 2. SOURCE.zip passed its archive check. Its license, config, nine scripts and 81 packed textures matched the installed files byte for byte. Its build and asset scripts are present. The 25 models and 20 materials still need a reproduction check. Package matching source and notices with the unchanged addon. Test directional effects, fallback and remote hits against the unit's ACE version before any switch.
2. **No More Aircraft Bouncing and OPTRE Breakable Jackal Shields** are small single-PBO mods with installed GPL notices. Locate source for the exact builds, then compare the first with Crash Landing and the second against the Selkie and OPTRE stack. Do not roll the separate balance project into a repack.
3. **Both Selkie patches, Crows Zeus Additions and PH Vehicles Arsenal** also have local GPL notices. Keep standalone until source and compatibility checks are complete. The [Crows project](https://github.com/Crowdedlight/Crows-Zeus-Additions) is a starting point. Review the package's own notices before release. See [GPL 2 section 3](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html#section3) and [GPL 3 section 6](https://www.gnu.org/licenses/gpl-3.0.html#section6).
4. **Permission requests** should start with Walk Fix, AI Helicopter Decelerate, Prone with Launcher and Retention Lanyards. Each is small and already has signature and key files. Ask for explicit public Workshop inclusion under Armory ID 3740461008 and any credit requirements. No authors were contacted.

If the first candidate passes and is approved, V1 would drop to 92. All seven would give 86, contingent on individual review. There is no need to drop gameplay for a count target.

## Operational findings

- **Signing gaps** affect nine standalone folders. Advanced Fortification, Playable Tactical AI, BJ Headphones, Dynamic Dropships, PASS, Real Ragdolls and Cutscene Director lack matching PBO signatures locally. Maglock Mania and Watershed URF have signatures but no matching key in the same installation. Check existing server keys and enforcement before a multiplayer rollout. These results do not establish server rejection.
- The other 56 have paired files. I compared signature and key authority labels, including singular key folders and differently named key files. No signature was cryptographically validated and no server keys were changed.
- **Launcher dependencies** can bring a standalone copy back. [Walk Fix](https://steamcommunity.com/sharedfiles/filedetails/?id=3487944904) requires Animate Rewrite. Both Walk Fix and Playable Tactical AI reference TSP configs. Confirm only the bundled TSP files load. AIO also references KJW. Keep cTab, GreenMag, enhanced kits, retention and repair classes available to the faction.
- **Future original work** should start with Walk Fix and the elevator safety experiment. The small freefall module is another possible independent project. Audio, PASS and arbitrary cargo need separate behavior tests before considering replacements.
- **Review limits** include unavailable or inconclusive Workshop pages. “Ask author” means the review did not establish public repack rights. “Upload warning” includes explicit preferences as well as prohibitions. No legal clearance is implied. Installed LICENSE, README, mod.cpp and embedded notices take priority for identifying the version under review. Workshop links below are source leads. The [Arsenal Extended listing](https://steamcommunity.com/sharedfiles/filedetails/?id=2522638637) documents its mixed license. The [WebKnight compatibility listing](https://steamcommunity.com/sharedfiles/filedetails/?id=3032643455) asks against reuploading.
- Config inspection found root config files in 290 of the 293 PBOs. Three Burn 'Em Redux PBOs lacked a root config. I scanned readable requiredAddons arrays. Scripts, mission files, optional loading conditions and server settings can add dependencies. No in-game tests were performed.

## Installed inventory

Grouped by next action. Sizes cover active PBOs only. The ID links go to the original Workshop listings. A dash in the dependency column means no non-vanilla names were detected. This scan includes internal and optional compatibility patches. It does not establish mandatory subscriptions or runtime dependencies. Long lists show up to five examples.

### Next review (1)

| Workshop item | MiB | PBOs | Signing files | Config references | Finding |
|---|---:|---:|---|---|---|
| [ACE3 Enhanced Blood Replacement](https://steamcommunity.com/sharedfiles/filedetails/?id=3839129545) | 2.628 | 1 | paired | ace_medical_blood, cba_common, cba_events, cba_xeh | GPL 2. Source archive included. Check ACE blood hooks, assets and effects on a dedicated server. |

### Source needed (6)

| Workshop item | MiB | PBOs | Signing files | Config references | Finding |
|---|---:|---:|---|---|---|
| [Crows Zeus Additions](https://steamcommunity.com/sharedfiles/filedetails/?id=2447965207) | 0.986 | 8 | paired | cba_main, crowsza_main, zen_attributes, zen_context_menu, zen_custom_modules … | GPL 3. Match the installed release to the Crows source and test Zeus. |
| [No More Aircraft Bouncing](https://steamcommunity.com/sharedfiles/filedetails/?id=1770265310) | 0.005 | 1 | paired | cba_common, cba_events, cba_xeh | GPL 2. Find matching source and test hard landings with Crash Landing. |
| [OPTRE Breakable Jackal Shields](https://steamcommunity.com/sharedfiles/filedetails/?id=3551744946) | 0.023 | 1 | paired | — | GPL 3+. Obtain source and test shield breakage with OPTRE and Selkie. |
| [PH Vehicles Arsenal](https://steamcommunity.com/sharedfiles/filedetails/?id=3817737577) | 2.234 | 1 | paired | ace_arsenal, ace_common, ace_interact_menu, cba_main | GPL 2+. Match source and test shared inventories, AIO and Arsenal Extended. |
| [Selkie Jiralhanae Patch](https://steamcommunity.com/sharedfiles/filedetails/?id=3680092669) | 0.155 | 4 | paired | cba_main, comp21_brute, comp21_common, comp21_grenade, comp21_spiker … | GPL 3+. Check grenade and AI behavior alongside the other Selkie patch. |
| [Selkie Webknight OPTRE Expansion Patch](https://steamcommunity.com/sharedfiles/filedetails/?id=3679986577) | 0.251 | 5 | paired | OPTRE_FC_Units, OPTRE_FC_Weapons, OPTRE_Weapons, WBK_Halo_Alients, cba_main … | GPL 3+. Check version against WebKnight before taking on updates. |

### Upload warning (8)

| Workshop item | MiB | PBOs | Signing files | Config references | Finding |
|---|---:|---:|---|---|---|
| [3den- Edit Freefall Modules](https://steamcommunity.com/sharedfiles/filedetails/?id=2853476684) | 0.008 | 1 | paired | cba_common, cba_events, cba_xeh | Author prefers no repacks. Good future candidate for an original Eden module. |
| [AC-220 Vulture](https://steamcommunity.com/sharedfiles/filedetails/?id=3819474382) | 38.409 | 1 | paired | — | Installed LICENSE.txt expressly rules out reuploading. |
| [ACE 3 Extension (Animations and Actions)](https://steamcommunity.com/sharedfiles/filedetails/?id=766491311) | 16.350 | 3 | paired | KKA3_ACE_Extension_Anim, KKA3_ACE_Extension_Anim_A2, ace_main | Public uploads barred by license.txt. Keep for elevator test. |
| [DUI - Squad Radar](https://steamcommunity.com/sharedfiles/filedetails/?id=1638341685) | 1.594 | 6 | paired | cba_main, diwako_dui_main, diwako_dui_radar | Installed license.txt asks against Workshop uploads. |
| [Gruppe Adler Trenches](https://steamcommunity.com/sharedfiles/filedetails/?id=1224892496) | 23.612 | 4 | paired | ace_trenches, grad_trenches_main | GRAD license restricts public uploads. Retain trench system. |
| [Helmet on Ass - Helmet Slinging](https://steamcommunity.com/sharedfiles/filedetails/?id=3487820370) | 0.290 | 8 | paired | ace_arsenal, ace_common, ace_zeus, hoa_ai, hoa_common … | Legion license forbids file sharing. Ground model separately licensed. |
| [Quick time events for ACE3](https://steamcommunity.com/sharedfiles/filedetails/?id=3447935220) | 0.648 | 10 | paired | ace_cargo, ace_explosives, ace_fortify, ace_magazinerepack, ace_main … | Installed license.txt asks against Workshop uploads. Keep quick-time events. |
| [Webknight Units - LAMBS_Danger.fsm Compatibility Patch (+ ACE3 Support)](https://steamcommunity.com/sharedfiles/filedetails/?id=3032643455) | 0.306 | 1 | paired | cba_main | Workshop license section asks against reuploads. Keep WebKnight AI support. |

### Keep separate (15)

| Workshop item | MiB | PBOs | Signing files | Config references | Finding |
|---|---:|---:|---|---|---|
| [ACE3 Arsenal Extended - Core](https://steamcommunity.com/sharedfiles/filedetails/?id=2522638637) | 2.456 | 4 | paired | ace_arsenal, aceax_gearinfo, aceax_main, cba_keybinding | Mixed MIT and GPL 2. Faction relies on aceax_ingame. |
| [AIO - Arma Inventory Overhaul (Beta)](https://steamcommunity.com/sharedfiles/filedetails/?id=3830570288) | 12.160 | 31 | paired | FPV_UA, KJW_TwoPrimaryWeapons, KJW_TwoSecondaryWeapons, Mavic_Core, UPSL_aime_change_ammo … | Beta inventory system with optional KJW and other adapters. |
| [CBA_A3](https://steamcommunity.com/sharedfiles/filedetails/?id=450814997) | 4.724 | 32 | paired | cba_accessory, cba_ai, cba_arrays, cba_bitwise, cba_characters … | Shared upstream framework. GPL 2. |
| [cTab 1erGTD](https://steamcommunity.com/sharedfiles/filedetails/?id=2262006564) | 13.995 | 5 | paired | CBA_MAIN, ctab_core, ctab_main | Keep selected tablet edition. Faction uses cTab gear. Original code credited under GPL 2. |
| [Cutscene Director](https://steamcommunity.com/sharedfiles/filedetails/?id=3827887842) | 0.248 | 1 | no signature | — | Mission dependency. Keep stable until existing missions are tested. |
| [GreenMag Rework](https://steamcommunity.com/sharedfiles/filedetails/?id=3834916807) | 68.053 | 23 | paired | CSA38II_weapons2_c, CUP_Weapons_Ammunition, CUP_Weapons_DynamicLoadout, CUP_Weapons_Galil, CUP_Weapons_M17 … | Magazine compatibility spans many weapon packs. Faction uses gmr_items. |
| [HelmetFX - Beta](https://steamcommunity.com/sharedfiles/filedetails/?id=3816210471) | 0.006 | 1 | paired | cba_main | Includes native DLLs and TeamSpeak files. PBO-only staging is incomplete. |
| [LAMBS_Danger.fsm](https://steamcommunity.com/sharedfiles/filedetails/?id=1858075458) | 1.312 | 6 | paired | cba_main, lambs_danger, lambs_main | GPL AI framework. Keep upstream updates together with companion mods. |
| [LAMBS_RPG](https://steamcommunity.com/sharedfiles/filedetails/?id=1858070328) | 0.010 | 4 | paired | CUP_Weapons_RPG7, CUP_Weapons_WeaponsData, loadorder_f_vietnam, rhs_c_weapons | Keep with LAMBS. Includes optional third-party weapon configs. |
| [LAMBS_Suppression](https://steamcommunity.com/sharedfiles/filedetails/?id=1808238502) | 0.002 | 1 | paired | — | Keep with LAMBS. No separate public grant verified. |
| [LAMBS_Turrets](https://steamcommunity.com/sharedfiles/filedetails/?id=1862208264) | 0.003 | 1 | paired | — | Keep with LAMBS. No separate public grant verified. |
| [Playable Tactical AI System (BETA)](https://steamcommunity.com/sharedfiles/filedetails/?id=3771134439) | 11.896 | 1 | no signature | ace_main, cba_keybinding, cba_main, cba_settings, cba_xeh … | README says no public license selected. Preserve smart AI and test host transfer. |
| [The Cole Protocol (OPTRE Compatibility Patch)](https://steamcommunity.com/sharedfiles/filedetails/?id=3691638301) | 0.219 | 1 | paired | — | Follow TCP updates. Check effective vehicle protection and maglocks. |
| [UNSC Infirmary](https://steamcommunity.com/sharedfiles/filedetails/?id=3568544071) | 9.412 | 7 | paired | OPTRE_ACE_Compat, OPTRE_ACE_Compat_Medical, OPTRE_FC_Weapons_Ammo, ace_medical, ace_medical_damage … | Explicitly excluded by unit decision. Preserve all seven PBOs externally. |
| [Zeus Enhanced](https://steamcommunity.com/sharedfiles/filedetails/?id=1779063631) | 3.320 | 35 | paired | ace_interaction, ace_zeus, cba_main, zen_ai, zen_area_markers … | Zeus framework. GPL 3. |

### Ask author (35)

| Workshop item | MiB | PBOs | Signing files | Config references | Finding |
|---|---:|---:|---|---|---|
| [1 Troop Retention Lanyards](https://steamcommunity.com/sharedfiles/filedetails/?id=3164316521) | 0.220 | 1 | paired | — | Verify public rights. Faction directly references RS_Equip_Retention. |
| [(DST) Props 2024 Update](https://steamcommunity.com/sharedfiles/filedetails/?id=2842503491) | 98.609 | 3 | paired | — | Check mission prop dependencies. |
| [Advanced Fortification System R.S.F.](https://steamcommunity.com/sharedfiles/filedetails/?id=3789725606) | 0.151 | 1 | no signature | cba_main, cba_xeh | Check fortification state on late join. |
| [Advanced Vault System: Remastered](https://steamcommunity.com/sharedfiles/filedetails/?id=2794721649) | 15.303 | 1 | paired | — | Check vault, rappel and ladder interaction. |
| [AI Helicopter Decelerate No Climbing](https://steamcommunity.com/sharedfiles/filedetails/?id=3496308284) | 0.017 | 1 | paired | cba_main | Ask Ampersand. Test AI approaches and landings. |
| [Archeron Modules](https://steamcommunity.com/sharedfiles/filedetails/?id=3774071404) | 0.333 | 1 | paired | — | Check mission module class references. |
| [BJ ACE Active Headphones](https://steamcommunity.com/sharedfiles/filedetails/?id=3781149270) | 0.029 | 1 | no signature | CBA_main, ace_common, ace_hearing | Keep confirmed helmet ducking. ACE Combat Deafness must be on. |
| [Burn 'Em Redux](https://steamcommunity.com/sharedfiles/filedetails/?id=2915485125) | 77.368 | 5 | paired | CBA_Extended_EventHandlers, CBA_MAIN | Preserve HALO Flamethrower dependency. |
| [Cargo Straps](https://steamcommunity.com/sharedfiles/filedetails/?id=3834285439) | 49.505 | 1 | paired | 3DEN, ace_cargo, ace_common, ace_dragging, ace_interact_menu … | Test alongside Maglock Mania and ACE cargo. |
| [colinel's Dynamic Dropships](https://steamcommunity.com/sharedfiles/filedetails/?id=3773912312) | 0.921 | 1 | no signature | 3DEN, CBA_MAIN | Check dropship locality and AI passengers. |
| [Death and Hit reactions](https://steamcommunity.com/sharedfiles/filedetails/?id=2993442344) | 61.987 | 2 | paired | — | Keep playtest open with Real Ragdolls. |
| [Deformer](https://steamcommunity.com/sharedfiles/filedetails/?id=2822758266) | 3.022 | 1 | paired | 3DEN | Compare terrain locality with Improved Craters. |
| [Enhanced First Aid Kits   /   IFAK / AFAK / MFAK / Narc Box](https://steamcommunity.com/sharedfiles/filedetails/?id=3809430149) | 26.098 | 10 | paired | A3A_jeroen_arsenal, ACM_Extended, ACM_breathing, ACM_cbrn, ACM_circulation … | Faction requires efak_kits. Check inventory and KAT treatment. |
| [Fleff's Advanced ACE Repair](https://steamcommunity.com/sharedfiles/filedetails/?id=3441837719) | 1.022 | 1 | paired | — | Faction requires ace_advrepair. Preserve spare parts and repair actions. |
| [FT Optre Guided Projectiles](https://steamcommunity.com/sharedfiles/filedetails/?id=3313367220) | 0.294 | 1 | paired | — | Compare projectile guidance against TCP and M41 HEAA. |
| [HALO Flamethrower](https://steamcommunity.com/sharedfiles/filedetails/?id=3255508422) | 17.309 | 1 | paired | M2, WBK_PhoenixTreal_FlamethrowerMOD, cba_main | Keep Burn Em Redux. Clarify distribution rights first. |
| [HMDs MOD](https://steamcommunity.com/sharedfiles/filedetails/?id=312724602) | 1.966 | 5 | paired | Kimi_HMDs_Helos, Kimi_HMDs_Wipeout, Kimi_UI | Check overlap with Armory aircraft HMDs. |
| [JM's Structures](https://steamcommunity.com/sharedfiles/filedetails/?id=1876589191) | 70.226 | 3 | paired | — | Keep mission object classes stable. |
| [KJW's Two Primary Weapons](https://steamcommunity.com/sharedfiles/filedetails/?id=2893363164) | 0.023 | 1 | paired | — | AIO references KJW. Test extra-slot limits, death and reconnect. |
| [Maglock Mania](https://steamcommunity.com/sharedfiles/filedetails/?id=2715661794) | 0.045 | 1 | no key | — | Preserve arbitrary cargo, offsets, detach and salvage. |
| [O&T Expansion Eden](https://steamcommunity.com/sharedfiles/filedetails/?id=1923321700) | 73.445 | 22 | paired | — | Audit saved Eden class references before moving. |
| [Over The Top Destruction](https://steamcommunity.com/sharedfiles/filedetails/?id=3855713629) | 17.026 | 1 | paired | — | Test with Improved Craters and Deformer on late join. |
| [Prone with Launcher (2025 'Update')](https://steamcommunity.com/sharedfiles/filedetails/?id=2601465862) | 0.042 | 2 | paired | cba_main, cba_xeh, pzpl_main | Check launcher transitions and animation conflicts. |
| [Ramsey's Puzzle Stuff](https://steamcommunity.com/sharedfiles/filedetails/?id=3737577249) | 8.623 | 2 | paired | ace_main, rps_main | Check mission dependencies and ACE interactions. |
| [Real Ragdolls](https://steamcommunity.com/sharedfiles/filedetails/?id=3831788082) | 0.118 | 1 | no signature | cba_main | Compare against Death and Hit Reactions before combining. |
| [RIP - PASS DEVICE (Personal Alert Safety System)](https://steamcommunity.com/sharedfiles/filedetails/?id=3844924660) | 0.846 | 1 | no signature | ace_interact_menu, ace_main, ace_medical_status, cba_main | Compare incapacitation alerts with VISR death alerts, including revival. |
| [Tactical Intel System](https://steamcommunity.com/sharedfiles/filedetails/?id=3840886941) | 1.933 | 1 | paired | 3DEN, ace_common, ace_interact_menu, ace_interaction, cba_main … | Check Zeus intel synchronization. |
| [TSP Animate Rewrite - Walk Fix](https://steamcommunity.com/sharedfiles/filedetails/?id=3487944904) | 0.002 | 1 | paired | tsp_animate, tsp_animate_walk | First original replacement. Preserve tactical stances and test jog in MP. |
| [UNSC Foundries Ace Compat](https://steamcommunity.com/sharedfiles/filedetails/?id=3038826897) | 0.318 | 3 | paired | — | Check effective ACE inheritance with the weapon overhaul. |
| [UNSC Foundries Weapon Overhaul](https://steamcommunity.com/sharedfiles/filedetails/?id=3266512793) | 1.577 | 1 | paired | 19_UNSC_Weapons | Compare effective Foundries weapon configs against TCP. |
| [Urban Rappel System](https://steamcommunity.com/sharedfiles/filedetails/?id=3854245101) | 48.668 | 3 | paired | cba_settings, urs_main | Test remote rope movement and vault transitions. |
| [Watershed Division URF Expansion](https://steamcommunity.com/sharedfiles/filedetails/?id=3835829307) | 42.165 | 2 | no key | Rogue_ODST | Keep matched to Watershed Division. |
| [WBK Immersive Animations](https://steamcommunity.com/sharedfiles/filedetails/?id=3165450999) | 5.733 | 1 | paired | — | Keep everyday gestures alongside TSP tactical movements. |
| [WebKnight Flashlights and Headlamps](https://steamcommunity.com/sharedfiles/filedetails/?id=2572487482) | 2.395 | 1 | paired | — | Check headlamp controls with ACE and helmets. |
| [WMO - Walkable Moving Objects](https://steamcommunity.com/sharedfiles/filedetails/?id=925018569) | 0.016 | 1 | paired | — | Moving deck synchronization needs multiplayer tests. |
