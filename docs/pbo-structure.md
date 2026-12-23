# PBO Structure

This repo keeps one buildable PBO per direct child folder in `addons/`.
The AFL components are intentionally left as their own existing component
family for now. Prefer verified TCP balance references and use vanilla for unmatched roles.

## Main V1 staging

The agreed 93-mod preset counts Armory once. The [current list](../foldedMods.txt) identifies the upstream files separately from the source addons below.

The [V1 staging tool](../tools/v1/README.md) adds 44 intact third-party PBOs from 14 Workshop items to a separate copy of the 30-PBO build. The resulting 74 PBOs include no replacements. Air Defenses PLUS (4), UM ACE Medical Additions (1), TLB Interactions (5) and Improved Craters (1) account for the second pass. UNSC Infirmary remains standalone. See the [standalone audit](main-v1-audit.md). Credits.txt in the staged mod maps files to upstream authors and Workshop IDs. Regular HEMTT builds and pbo_include remain unchanged.

## Core

- `62stb_main`: shared 62nd STB metadata, faction/editor categories, editor
  subcategories, and UI color presets.

## Content

- `62stb_foundries_pelican_liveries`: detachable Foundries D77-TC garage paints (Police, Search and Rescue, Standard), with 45 local textures and nine materials. Extends the existing Pelican's texture sources; no separate vehicle classes or spawn-weight changes. Requires only `Splits_Vehicles_Air_Pelican`, with no Armory coupling. Strict HEMTT checks and 24-PBO build passed on 2026-12-10. User confirmed garage entries but reported black surfaces; RPT showed missing material maps. Corrected RVMAT paths; user confirmed proper in-game appearance on 2026-12-10. Standalone extraction instructions are in the addon's README. The [separate FPL export](<../exports/Foundries Pelican Liveries/README.md>) is outside the Armory build.

- `62stb_faction`: FactionForge 62nd faction (28 infantry, 36 vehicle/static entries, 33 groups and flag), local loadout/randomization/identity/pylon scripts and standardized vehicle service names. Preserves `FF_62ND` gameplay classes and exported gear/vehicle dependencies except Advanced Remote Control and TFAR (removed 2026-12-16), including `afl_statusmonitor`; no `STB_main` dependency. The standard Rifle Squad now has eight members with a second rifleman in slot 8. Rifle Squad, Mechanized Rifle Squad, Mechanized Support Squad and each Motorized Reinforcements squad block use SL, medic and TL slots 1, 2 and 5. Naming map and original export data: `docs/reference/faction/`. Built and strictly checked; in-game acceptance pending.

- `62stb_equipment` provides [NCO, Corpsman, Enlisted and seven environmental finishes](testing/equipment.md) for TCP ECH55/D helmets and M43/D vests, plus matching CBUU uniforms for the seven camos. Requires TCP ECH55D, M43D, M43A and CBUU. NCO has a narrow stripe, filled side panels and a graphite chin. Enlisted has a wide crown ending above the brow. Corpsman and Enlisted share a crimson center chest outline with graphite outer panels. Includes visor, wrist device and sleeve transitions. Historical configs are in `docs/reference/personal_equipment`.
- `62stb_aircraft`: 62nd aircraft classes, aircraft textures, weapons,
  magazines, ammo config includes, and HMD/HUD includes.
- `62stb_supplies`: supply pod classes and Pelican supply drop module entries. The Munitions pod includes 15 TCP M6J magazines (`TCP_24Rnd_127x30_Mag`).
- `62stb_markers`: custom map marker classes and marker assets.
- `62stb_music`: custom music classes and OGG assets.

## Compatibility

- `62stb_compat_tcp_contingency` integrates Contingency optics and SmartLink displays for TCP sights and the M41. Requires TCP, Contingency - OPTRE Expansion and CBA. Skips when dependencies are missing. Replaces the separate TCPxContingency Patch and preserves its `TCPxContingency_Patch` ID. Load only one copy.

- `62stb_compat_tcp_csw` gives 12 non-Spartan standalone gun bags and three deployable tripods the TCP black EM39 Patrol hardcase and 140 storage units. Another 22 non-Spartan folded components use the same model with original capacity. Requires OPTRE turret, Gunbags, AIE, M247A1, M460 and TCP hardcase configs. No launcher changes or ACE dependency. Deployed locally. Standalone assembly confirmed in game. ACE CSW cannot reliably return the original bags, including with Armory unloaded. Disassembly fix deferred.

- `62stb_compat_tcp_m319` adds native range selection and scripted projectile elevation for players using the TCP M319 iron sights. Requires TCP_Weapons_Launchers_M319 and cba_xeh. User confirmed ranging works in game. The old diagnostic in tools/m319 stays outside normal builds.

- Squad flatline ships inside 62stb_compat_tcp_visr with local KIA notices and a configurable three-note alert for player and AI squad deaths. No new dependencies. Built, awaiting gameplay checks.

- Helmet damage ships inside `62stb_compat_tcp_visr`. Direct head impacts trigger temporary, configurable HUD failures. All hosts observe local shooters. The wearer renders effects without changing medical damage. The optional Eden Impact Lab is outside the Armory and requires the updated VISR. No new production PBO or dependency.

- `62stb_compat_tcp_visr` provides an optional rim sweep overlapping TCP on first activation after each helmet equip, manual shutdown effects, cleaned MCC ODST audio on every manual start and during shutdown, live group telemetry, short IDs, selectable readouts, temporary name and ammo overlays, and player ready checks. CBA and TCP required. Load on the server for ready checks. Optional ACE interaction and biometrics. Optional TRE reception highlights visible callsigns and hides the TRE box when all speakers match. No AFL or Armory dependency. AI squadmates provide live telemetry and are excluded from ready checks. User confirmed the sweep reset, repeat activation audio and removal of the extra selection sound. See [test notes](testing/visr.md).

- `62stb_compat_tcp_m41_aa`: adds `STB_2Rnd_102mm_Mag_HEAA` and `STB_M_102mm_HEAA` as subclasses of TCP HEAT, plus a separate editor magazine holder. Adds the new round to the M41 magazine well alongside unchanged HEAP/HEAT, with aircraft-only IR tracking and direct flight. Enables IR locking on both M41 variants. Inherits TCP HEAT damage/propulsion, mass and capacity. Requires only TCP HEAT and M41 patches. Strict HEMTT checks and full build passed; packaged separate HEAA classes and magazine-well entry verified on 2026-12-09. In-game validation remains pending.

- `62stb_compat_tcp_supply_pods`: visual-only TCP model/texture replacement for all seven STB supply pods. Requires STB supplies and TCP; keeps OPTRE inheritance, inventories, and drop-module entries. Wraps the original OPTRE manual-load and supply-drop functions to apply STB_pelicanPodOffset[] = {0,0,-1.5} in Pelican-local meters; only marked pods are adjusted. Remove this addon to restore OPTRE visuals.

- `62stb_compat_foundries_supply_pods`: applies the same offset after the UNSC Foundries `Splits` Pelican menu loader. Requires the TCP pod adapter and `Splits_Functions`; skipped when dependencies are absent. The offset helper records one `STB supply pods: adjusted ...` RPT entry per load for in-game verification.

- `62stb_compat_ace_arsenal`: ACE Arsenal main-menu mission redirect. The December 20 package restores the original binary Snow Arsenal mission. HEMTT decoded the packaged mission successfully.
- `62stb_compat_tcp_aceax` adds [ACE Arsenal Extended options](testing/equipment.md#ace-arsenal-extended) to TCP helmet, vest and uniform selectors. Requires the equipment addon, ACEAX core and matching TCP ACEAX patches. Includes four extra texture maps per camo. Corpsman uses bone-white markings and crimson medical insignia with a graphite shoulder inset. It shares the NCO layout options and uses its own helmet, chest and ODST shoulder maps in the base addon. NCO retains the original STB_Crimson selector key. Enlisted keeps STB_Enlisted1, with its own helmet and chest and shared NCO shoulder and thigh maps.
- `62stb_compat_tcp_arsenal`: TCP menu hook that reuses the arsenal redirect.
- `62stb_compat_tcp_ace_explosives`: TCP explosive placement and triggers through ACE, plus carry-weight overrides: M168 5 kg, M243 1 kg, M250 1.5 kg, M725 2 kg, Type-14 0.75 kg. All are gameplay estimates informed by the user's TCP model-size comparison. Rationale and validation are in project-context.md.
- `62stb_compat_tcp_ace_huntir`: ACE HuntIR compatibility for TCP magazine wells.
- `62stb_compat_tcp_hearing`: built-in ACE electronic hearing protection with zero passive volume reduction on TCP CH43A, ECH35J, ECH43A and ECH55D helmets. Preserves TCP hearing damage protection. Loads after ACE hearing, the four TCP helmet patches and their TCP ACE compatibility patches. Uses native ACE detection with Combat Deafness enabled. BJ Active Headphones is optional.

## Balance

- `62stb_balance_ammo`: ammunition balance patches.
- OPTRE car and vehicle weapon experiments were discarded. Any future rebuild starts from scratch.
- TACPAD is archived on `codex/tacpad-fit8` and excluded from the main build.
- `62stb_balance_weapons` retains OPTRE M247H bag inheritance and sets matching bag and ACE carry masses for the gun (12 kg with or without shield) and tripod (7 kg).
- `62stb_balance_statics`: static turret durability/placeable turret patches.
- `62stb_balance_player`: player stamina/fatigue balance patches.

## AFL Components (retained; warning cleanup applied)

- `afl_main`
- `afl_misc`
- `afl_medicalsim`
- `afl_missions`
- `afl_statusmonitor`

## Historical Refactor Notes

The following records earlier renames. Armor and vehicle balance were subsequently removed, and TCP weapon compatibility was split; the inventory above describes the current layout.

Former addon folders were renamed into the `62stb_*` layout. The empty
`a_vehicle_balance` PBO was removed. The former `m247h_weight_balance` PBO was
recreated as `62stb_balance_weapons`.

PBO-level `CfgPatches` classnames were renamed:

- `STB_62nd_armor_textures` -> `STB_armor`
- `62nd_aircraft` -> `STB_aircraft`
- `62nd_supply_pods` -> `STB_supplies`
- `map_markers` -> `STB_markers`
- `SFTMusic` -> `STB_music`
- `STB_ace_arsenal_map_patch` -> `STB_compat_ace_arsenal`
- `STB_tcp_arsenal_map_patch` -> `STB_compat_tcp_arsenal`
- `STB_tcp_weapons_compat` -> `STB_compat_tcp_weapons`
- `ammo_balance` -> `STB_balance_ammo`
- `g_vehicle_balance` -> `STB_balance_vehicles`
- `m247h_weight_balance` -> `STB_balance_weapons`
- `62nd_Weapons_Turrets` -> `STB_balance_statics`
- `STB_Misc` -> `STB_balance_player`

Placeable gameplay classnames, weapon classnames, marker classnames, and music
entry classnames were left unchanged unless they were only PBO metadata.
