# Project context

Last updated: 2026-12-30. This repository is being reworked incrementally, with a new chat expected per task. Read AGENTS.md and inspect current files/status before editing. These notes are a handoff and do not authorize deferred work.

Check the live [62nd S-4 Trello board](https://trello.com/b/BMGRQ8Ks/62nd-s-4) for every task, including priority recommendations. Follow AGENTS.md to update and verify relevant cards as work progresses. Keep build, solo and multiplayer validation distinct.

## Corpsman pneumothorax display

[Trello #85 investigation and two-client trace](testing/medical-85.md). The user identified Biofoam-PTX in the treated patient's live display. UNSC Infirmary 1.7.5.20 clears two KAT injury variables on the patient owner without broadcasting them. The optional `62stb_compat_unsci_kat` addon publishes confirmed clearance on the next frame from the patient owner. Multiplayer confirmation pending.

HEMTT 1.24.0 main build passed with 33 local and 44 included PBOs. Verified all 77 checksums, the packed config, prefix and SQF. The 32 prior local PBOs differ only by omission of the previous Git revision metadata. All included PBOs are unchanged. Strict checking still flags the existing SnowArsenal newline.

## VISR navigation scope

Removed the personal waypoint and rangefinder preview at the user's request, including the Navigation branch, map hooks and both CBA keybindings. [Squad order navigation](testing/visr-orders.md#directional-orders-and-navigation) remains in place. The user approved the preceding reboot recovery and tracker tint preview.

HEMTT 1.24.0 main build passed. All 76 PBO hashes match the pre-navigation build. Verified checksums and 79 packed VISR scripts. Strict checking still reports the unrelated SnowArsenal newline.

## VISR reboot recovery

The user liked the tracker and diagnostic animation preview and requested recovery without a repair loop. [Mission maker guide](visr-jammer.md) and [Eden checklist](testing/visr.md#degraded-tracker) cover the new behavior. The four-second reboot clears DEGRADED and timed OFFLINE faults on the motion tracker and tactical link. New hits during restart remain, including repeat hits on the same subsystem. Jammer fields and manual degraded mode still apply. The tracker continues scanning while degraded. Glitches follow HUD text color and alpha, while false contacts use TCP's unknown-contact color. The old repair function remains for existing scripts.

HEMTT 1.24.0 built the main Armory. Only the core TCP VISR PBO changed. Verified all 76 checksums, 79 packed VISR scripts and 576 offline recovery cases. Strict checking still reports the unrelated SnowArsenal newline. Live recovery and color checks pending.

## Combined VISR and TRE jammer

[Combined Eden and multiplayer checklist](testing/visr.md#combined-tre-and-visr-test). The optional `62stb_compat_visr_tre` addon extends the existing VISR Jammer with independent TRE radio interference. It defaults off, with a starting band of 400–401 MHz and 35 W for stock 888S presets. TRE controls radio propagation for all sides. The VISR radius covers only the tracker and telemetry/HUD orders. The shared server switch controls all selected effects. TRE's own modules and 888S delivery are unchanged.

HEMTT 1.24.0 built 32 local and 44 included PBOs. Only the core VISR and new compatibility PBO differ. Verified all checksums, 76 packed VISR scripts, prefix and module properties. An offline model checked 480 switch and activation cases. The unrelated SnowArsenal final newline warning remains. Eden attribute merging, trigger behavior and radio strength still need live testing.

## VISR systems and jammer preview

[Eden checklist](testing/visr.md#systems-reboot-and-degraded-mode). ACE Self Actions → VISR offers live diagnostics, a four-second reboot and manual degraded mode. Automatic degraded mode requires a timed tracker outage and a failed tactical link. Faults are local per wearer and helmet class. Completing a reboot restores pre-existing faults without a repair action.

[Trello #84](https://trello.com/c/en0KJ0YZ/84-add-ability-module-for-jamming-our-motion-trackers-and-hud-based-orders) requests tracker and HUD order jamming. The optional Eden VISR Jammer has independent motion tracker and telemetry/command switches, 100 m default radius and no TRE voice effects. Radio delivery remains disabled.

HEMTT 1.24.0 main build passed. Only core VISR and command PBOs changed. Verified 75 checksums, all 75 packed VISR scripts and jammer configuration. An offline model checked 2,304 fault and recovery combinations. Strict checking still flags the unrelated SnowArsenal final newline. Eden, module activation, HUD appearance and multiplayer testing are pending.

## VISR 888S custom signal diagnostics

The user approved the ODST menu icon. The December 26 multiplayer RPT showed CUSTOM MODEL at 39–260 m for one responding peer. VISR stopped on a defined TRE override before matching radios. Its source remains unidentified. [Retest instructions](testing/tre-link.md#custom-model-retest) cover solo model identification and multiplayer signal checks. The probe now uses TRE's custom result with jamming and logs the local model. Radio delivery remains disabled. Live validation pending.

Main build passed. Only the command PBO changed. Verified 75 PBO checksums, 70 packed VISR scripts and 35 command textures. Strict checking still flags the unrelated SnowArsenal final newline.

## VISR Self Actions icon

The core TCP VISR compatibility addon now tints a custom three-quarter ODST helmet icon with the player's Arma HUD text color. The drawing references TCP's ECH55D Black/Blue helmet used by its ODST units. Regenerate it with `tools/visr/menu-icon.ps1`. Previewed the converted PAA at 16 and 20 pixels. The user approved the [ACE menu icon](testing/visr.md#ace-menu-placement).

The main build passed. Only the TCP VISR compatibility PBO changed. Verified the packed texture, registered path, 75 PBO checksums and 70 VISR scripts. Strict checking still flags the unrelated SnowArsenal final newline.

## ACE Self Actions placement

The existing VISR branch moves to the first slot in the active player's ACE Self Actions class tree on menu open. The installed ACE version appends actions without a priority argument. The optional hook checks the ACE tree type before moving the node. [In-game placement check](testing/visr.md#ace-menu-placement) pending.

Main build passed. Only the TCP VISR compatibility PBO changed. Verified 75 checksums, 70 VISR scripts and 35 icons. An offline model checked 902 menu arrangements. Strict checking still flags the existing SnowArsenal final newline.

## Direct range and ROE follow-up

The user reported fresh orders or signals on a receiving HUD beyond 150 m, an intermittent stale ROE after HUD refresh and otherwise good multiplayer results. The installed command PBO matched the prior build. The RPT showed 100 m configured and no direct link at 166 and 190 m. No per-message trace existed, so the original cause is unconfirmed.

[Retest instructions](testing/visr-orders.md#range-and-roe-retest). Use matching builds on all machines. Direct traffic now checks ASL coordinates and the sender's transmit position with a 100 m ceiling and per-hop RPT logging. ROE follows the current wearer and TCP display. Remote badges require matching four-second renewals and clear out of range or after 12 seconds without renewal.

Main build compiled 140 scripts. Only VISR Command changed. Verified 75 checksums, 70 VISR scripts, 35 icons and the packed ROE function. Offline models covered 13,608 range and 96 ROE cases. Strict checking still flags SnowArsenal's unrelated final newline. Live retest pending.

## Direct VISR helmet delivery

The user approved expanded tactical signals. [Direct delivery and multiplayer acceptance checks](testing/visr-orders.md#direct-helmet-delivery) cover the new 100 m default transport. Use the same Armory on server and clients. The existing server range setting controls direct delivery and diagnostics. Zero disables direct delivery. No voice transmission, radio inventory, line of sight, AI, JIP replay, relay or 888S fallback. Solo Eden remains available.

The server checks ownership, current human group members, range, leadership and intended recipients. Clients check VISR state and communications faults. Packets cover orders, per-stage updates, separate receipts and replies, signals, ROE, countdowns and cancellations. Remote stages renew every 8 s with a 25 s timeout. Ordinary orders and ROE are snapshots. A missed abort can leave a timer active if the receiving client still sees the sender in range. Test on hosted and dedicated servers before relying on synchronized execution.

The main build compiled 139 scripts. Only VISR Command changed. Verified 75 PBO checksums, 69 VISR scripts, 35 icons, the 23-entry catalog and packed remote registrations. Offline models covered 138,240 delivery gate combinations and 432 reply cases. Strict checking still flags the unrelated SnowArsenal final newline. No live multiplayer validation yet.

## Expanded VISR tactical signals

The user approved Command Log and recall. [Solo Eden checks](testing/visr-orders.md#expanded-tactical-signals) cover ten additional signals in the main build. Cease Movement and Ready to Breach are immediate cues. Threats adds infantry, vehicle, aircraft direction and suspected explosives. Support adds LZ, CCP, resupply and extraction. Area Clear removes nearby ground reports only. Signals remain local and independent of command authority, stage progression, responses and history. No AI or 888S changes.

Main build compiled 133 scripts. Only VISR Command changed. Verified 75 package checksums, 63 packaged VISR scripts, 35 icons and all 23 order and signal icon names. An offline model covered 675 pair and distance combinations. Strict checking still flags SnowArsenal's existing missing newline. The expanded signals, aircraft pointer and crowded layouts await in-game review.

## VISR Command Log and recall

The user approved the roster acknowledgement preview. [Command Log controls and Eden checks](testing/visr-orders.md#command-log-and-recall) cover five newest activated orders, an eight-second transparent readout and recall of the active notification only. Entries retain mission time, issuer, stage, target, lifecycle status and the latest personal response. Cached history survives temporary helmet faults. Recall checks the current serial, wearer, gear, group, expiry and link. Multiplayer delivery remains deferred.

Main build compiled 133 scripts. Only VISR Command changed. Verified all 75 checksums, 63 packaged VISR scripts, 25 icons and both new function registrations. An offline model covered 1,920 history and recall cases. Strict checking still flags the existing SnowArsenal final newline. Command Log awaits live review.

## VISR roster acknowledgements

The user approved targeting and authority. [Status key and Eden checks](testing/visr-orders.md#roster-acknowledgements) cover per-target icons, active order tallies, acting leadership and overlay priority. Command owns response state and artwork. Core VISR calls optional view and overlay hooks. Only local targeted responses count. Other humans remain unconfirmed until network delivery and remote replies are implemented.

The main build compiled 131 scripts. Only the two VISR packages changed. Verified all 75 checksums, 61 packaged VISR scripts, 25 icons and the new function registrations. Offline models covered 12,240 targeting and response cases and 72 badge placements. Strict checking still flags SnowArsenal's existing missing newline. Roster integration awaits live testing.

## VISR targeting and authority

The user approved the previous sequence preview. [Target selection, succession and checks](testing/visr-orders.md#targeting-and-command-authority) cover Command → Target, human VISR seats, per-stage recipients and retargeting. Conscious seat priority is 1, 5, 3, 4, 6, 7, 8, 2. Seat 5 otherwise commands only seats 5–8. Squad lead controls advisory ROE. Ordinary members retain signals and responses. No TRE delivery, server enforcement or remote succession state transfer yet.

Main build compiled 129 scripts. Only VISR Command changed. Verified all 75 PBO checksums, 59 packaged VISR scripts and three new function registrations. An offline authority model checked 52,488 seat cases across 6,561 rosters. Strict checking still flags SnowArsenal's existing missing final newline. Targeting and succession await live review.

## VISR multi-stage orders

The user approved directional orders and navigation. [Solo sequence checks](testing/visr-orders.md#multi-stage-orders) cover Command → Sequence, up to eight staged orders, editing, optional linked countdowns and manual progression. Only the current stage is placed. It persists until advanced, finished, cancelled, replaced or invalidated by VISR loss. Each stage gets a fresh response and arrival state. Complete and EXECUTE never advance. No squad networking changes.

The main build compiled 126 SQF files. Only VISR Command changed. Verified 75 PBO checksums, 56 packaged VISR scripts and both sequence registrations. An offline model exercised 510 stage and countdown combinations. Strict checking still flags the existing SnowArsenal final newline. Sequence controls and gameplay await Eden review.

## VISR directional orders and navigation

[Solo Eden checks](testing/visr-orders.md#directional-orders-and-navigation). Hold, Observe, Suppress, Breach and Fall Back use a second guarded click on a camera-relative dial. The marker stores a world bearing. Observe spans 60 degrees. Point orders track the TCP compass (group 1000, strip 6701), elevation and optional icon scaling. Move pulses once on foot within 5 m horizontal and 2 m vertical and suggests a manual In Position reply. Compass loss hides navigation. No changes to network delivery.

Main build passed with 124 SQF files compiled. Only VISR Command changed. Verified 75 PBO checksums, 54 packaged VISR scripts, both function registrations and scaling setting. Offline math checks covered 129,600 heading pairs and 160 arrival cases. Strict checking still flags the existing SnowArsenal final newline. Live alignment, input safety and arrival behavior await Eden testing.

## VISR incoming orders and acknowledgements

The user approved the previous helmet damage preview. [Solo Eden checks](testing/visr-orders.md#incoming-orders-and-acknowledgements) cover the new three-second notification, ACE Self Interaction → VISR → Respond to the active order, two-second response confirmation and persistent marker code. Each order owns a local serial, issuer ID, answer and cue deadline. Tactical signals, ready checks and linked timers remain independent of answers. No remote delivery, AI or synthetic teammates. Test with players before implementing 888S distribution and return receipts.

Main build passed with 122 SQF files compiled. Only VISR Command changed. Verified 75 PBO checksums, 52 packaged VISR scripts, 17 icons and both new function registrations. Checked response guards in source and modeled 7,680 combinations offline. Strict checking still fails on the existing SnowArsenal final newline. The user approved the local incoming notice and response preview. Multiplayer remains untested.

## VISR command damage

[Solo Eden checks and subsystem mapping](testing/visr-orders.md#helmet-damage). Disrupt tactical commands defaults on under Helmet damage. Command reads the core VISR impact tracks and retains interrupted severity. Weapon information affects targeting, compass affects navigation, motion tracker affects markers, health affects ROE and squad telemetry affects communications, including ready checks and the 888S diagnostic. Riflemen can lose the command link without visible roster bars. Overlapping severe targeting and link failures hide command overlays. Active markers and ROE survive temporary faults, deadlines continue and missed EXECUTE cues are discarded. Abort remains usable. No TRE voice or medical changes.

Main build passed with 120 SQF files compiled. Only VISR and VISR Command changed. Verified all 75 PBO checksums, 50 VISR SQF sources, 17 icons and the packed command functions and setting. An offline guard and timer model covered 512 combinations. Strict check still flags the unrelated SnowArsenal final newline. No in-game or multiplayer validation of this integration yet.

## VISR advisory ROE and countdowns

The ROE badge now follows the lower center of TCP_VISR_HEALTHBAR_CTRLGROUP, with the ODST position as fallback. Markers reserve that space. The 888S panel temporarily hides the badge. Main build passed with only VISR Command changed. Verified 75 checksums, 48 VISR scripts and 17 icons. An offline geometry check covered 54 layout, scale, aspect and text-size combinations. Live positioning awaits review.

[Eden controls and tests](testing/visr-orders.md#roe-and-countdowns). The user approved the expanded orders and tactical signals. Command now includes four advisory ROE states, Clear ROE, independent and order-linked countdowns, and Abort. ROE starts unset and persists locally for the mission. Timers use server-time deadlines with 3/5/10/30 second presets and a CBA custom duration (1–120 seconds, default 15). Replacing or clearing an order aborts its linked timer. The quick abort action is directly under VISR. No squad transmission, weapon restriction or AI behavior changes.

The combined HEMTT build passed with 118 SQF files compiled. Verified all 75 PBO checksums, 48 VISR scripts and 17 icons. Only the command PBO changed. The strict check still flags the existing SnowArsenal final newline. An offline timing and layout model passed 168 combinations after correcting label overlap near the digits. ROE and countdown behavior still need in-game review.

## VISR local orders and tactical signals

The user approved the transparent HUD and TCP color revision on Move, Observe and Breach. [The expanded preview](testing/visr-orders.md) adds Hold, Regroup, Suppress, Stack Up and Fall Back under Command. Tactical Signals includes Enemy Contact, Danger, Area Clear, Need Assistance and Need Corpsman. Regroup and the two requests use the issuer directly and display time remaining. Other actions use the existing guarded dialog. One order, one request and one report per type can coexist. Contact and Area Clear supersede each other within 25 m. Clear order and Clear signals operate independently. All remain local to the issuer. No AI testing or multiplayer delivery added.

The previous build passed with 114 SQF files compiled. Verified all 75 PBO checksums, 44 VISR scripts, all 14 icons and the 13 packed action definitions. Only VISR Command changed.

### Initial three orders

[Move, Observe and Breach](testing/visr-orders.md) are in the main build under ACE Self Interaction → VISR → Command. The dismounted issuer can place one local marker. Face the target area first, then move the pointer in a transparent dialog. Left confirms and right or Escape cancels. The dialog waits for button release and a temporary ACE DefaultAction handler covers teardown. Multiplayer delivery, permissions, acknowledgements and radio routing remain pending.

The user reported the initial orders working. The [approved HUD revision](testing/visr-orders.md#hud-color-check) removes the caption, help and marker backplates. ACE order icons, targeting, prompts and markers use Arma's IGUI text tint and opacity. Invalid targets use the error tint. All eight profile defaults match installed TCP fn_visrHealthbarUpdate. The separate 888S diagnostic is unchanged.

HEMTT compiled 112 SQF files. The 75-PBO main build passed. Only the command PBO changed from the initial order build. Verified all embedded checksums, 42 VISR scripts and four icons. Strict check still flags the unrelated SnowArsenal mission.sqm final newline. The detailed [Eden input tests](testing/visr-orders.md#input-acceptance-checks) were not individually confirmed.

## VISR 888S prototype

Removed the Eden AI test. The 888S diagnostic is player-only. Multiplayer testing is deferred.

The [888S diagnostic](testing/tre-link.md#try-the-888s-prototype) is in the main build under ACE Self Interaction → VISR. It compares direct helmet eligibility (100 m default) with an inbound TRE estimate for each live player in the group. It uses one personal 888S even with a different selected voice radio. Order delivery, damage integration and manual PRC-152 to 888S relaying are future work.

HEMTT compiled 105 SQF files and built 31 local PBOs. The combined build passed. All 75 checksums and 35 VISR SQF sources verified. After accounting for the added Git header, only the existing VISR PBO changed alongside the new command PBO. Strict check still flags the existing SnowArsenal mission.sqm missing final newline. No in-game or multiplayer validation yet.

Each 62nd squad has its own Beofeng 888S channel for internal comms. The PRC-148 serves corpsmen, PRC-152 platoon comms and PRC-117F JTAC/RTO. See [radio assignments and proposed squad isolation test](testing/tre-link.md#62nd-radio-assignments). VISR routing rules remain open.

The [immersion roadmap](immersion-roadmap.md#visr-silent-orders--design-decisions) records ACE select-then-designate controls, direct helmet links with radio-assisted extended range, helmet damage integration, countdowns and ROE. [Installed TRE 1.1.1.4 source inspection](testing/tre-link.md) found internal passive compatibility and signal queries. Freshness, remote state before first speech and agreement with voice reception need multiplayer testing.

## Unit logo

Use the [original 62nd Shock Troop Battalion logo](reference/62nd-stb-logo.png) as the source for future unit branding and armor insignia. Keep the supplied PNG unchanged.

## Role armor

NCO keeps the Crimson IDs, center stripe, chest and shoulders. The chin recess uses the original TCP graphite finish. Both recessed helmet side panels are filled crimson. The single Enlisted set keeps Enlisted1 IDs and the Enlisted 1 chest. It uses the wide Enlisted 2 crown cut at the upper brow seam. Enlisted 2–4 items were removed. Reselect Enlisted in affected saves. All seven environmental camos remain. See [Eden checks](testing/equipment.md#eden) and the [texture lineup](../exports/Enlisted/lineup.png).

Strict checks and all 74 main build PBO checksums passed. Only equipment and TCP ACEAX changed. Packed comparison confirmed the removals and renames, seven visors and 61 vest layouts per role. Only the NCO and Enlisted helmets changed among retained textures. The subsequent chin revision passed the main build. Only the NCO helmet and generated texture headers changed in the equipment PBO. Decoded pixel changes were confined to the chin. In-game review is pending.

[Desert #82](https://trello.com/c/Who2jyic) uses the supplied 340 × 270 pattern across ten textures, retaining crimson markings and solid brown tops. Main build passed on 2026-12-30. All 12 packed Desert files and config references verified. Only equipment and TCP ACEAX changed among 77 PBOs. The user approved Desert and closed [environmental camo #76](https://trello.com/c/L59Ro4SQ) and #82 on 2026-12-30. Individual in-game checks for every variant were not reported.

[Trello #83](https://trello.com/c/Oxa7y1Cr) restored TCP graphite on both Enlisted lower ODST shoulder plates while preserving crimson badge insets. Main build passed with 77 PBOs. The first in-game check still showed red. The RPT confirmed the right build loaded. Six ACEAX mappings still used the NCO texture. Corrected them and rebuilt all 77 PBOs. Verified the packaged texture hash, 3 base references and 51 ACEAX references across ODST, Breacher and Sharpshooter. User confirmed the fix in game on 2026-12-30. Trello #83 completed.

## Corpsman

The [bone-white preview](../exports/Corpsman/preview.png) keeps the caduceus and dark wreath. The Corpsman helmet paint ends at the Enlisted brow seam. The chest emblem moved 28 texture pixels down to clear the rank shown in the user screenshot. The shoulder emblem sits on graphite with the outer bone-white plate preserved. The user screenshot shows the lowered chest emblem between rank and UNSC. The current revision matches the Corpsman outer chest panels to Enlisted graphite and extends crimson beneath the clip tips and around both lower center plate corners on both sets. The main build passed. Only the two chest maps and generated texture headers changed. The stripe and emblem source pixels are unchanged. The user approved the chest changes. A separate in-game edge check was not reported.

The separate Corpsman finish uses the current Crimson pigment, bone-white helmet and chest stripes, crimson medical emblems, asymmetric ODST shoulders and existing Crimson thigh plates. The Eden preview accepts Corpsman or Crimson with the stock TCP black Tac-Shirt. See [equipment checks](testing/equipment.md). Local previews are in exports/Corpsman.

Strict addon checks and the combined build passed with existing environment and mission warnings. Verified all 74 PBO checksums. Only equipment and TCP ACEAX changed. Checked 7 Corpsman visor options and 61 vest layouts against their Crimson equivalents, including hidden transitions. Existing equipment definitions and textures were unchanged. In-game fit, insignia visibility and Arsenal behavior await review.

## Base Crimson color

Replaced the original #3C0008 pigment with the Woodland #2E050A reference. Kept the original v5 helmet and thigh, v4 shoulder and v11 chest masks, black substrate and wear. No extra dirt. Local source replay and texture comparison files are in .hemttout/woodland-lab/crimson-color.

Strict equipment checks and the main build passed with existing environment and mission warnings. Verified 74 PBO checksums. Only the equipment PBO changed. All 60 packed equipment maps matched source, with just the four base Crimson maps changed. The packed config was identical. In-game color review is pending.

## Personal equipment and ACE Arsenal Extended

The 62nd finishes are NCO, Corpsman, Enlisted, Woodland, Arid, Arctic, Urban, Jungle, Lunar and Desert. Woodland is the approved revision 15 finish. Keep its original `Woodland08` classnames and `STB_Dusk` option key for saved loadouts. The retired Forest, Splinter and Digital tests are no longer available. The user approved the Woodland and Jungle appearances. Other finishes and live selector behavior still need [in-game checks](testing/equipment.md).

The base addon provides blue visors, ODST vests and seven matching uniforms. The optional TCP ACEAX addon inherits stock Black models, protection, equipment behavior and gear info. It adds visor colors, vest layouts and uniform cuts. NCO uses TCP secondary armor and has no custom uniform. Only display names changed in the cleanup. The Eden preview accepts finish names and defaults to Woodland.

Both addons passed strict HEMTT checks. The local combined build passed 74 PBO checksum checks, including 30 local and 44 included PBOs. Compared packed configs for 1,328 selectable items, 520 hidden variants and 1,008 uniform bodies with TCP and the previous local build. Verified all 88 textures and unchanged gameplay properties. Existing HEMTT update, wiki, Arma 3 Tools and Snow Arsenal newline warnings remain.

## Main V1 scope settled (2026-12-22)

The unit accepted 93 mods for V1. Consolidation is complete. Keep UNSC Infirmary and Walk Fix external. Further folds and replacements are deferred. See [current contents](../foldedMods.txt) and the [historical list](reference/former-aux-mods.txt). The counts below describe separate test stages. The 97-entry package is retained for rollback. Multiplayer testing and Workshop publication remain open.

## Main V1 second consolidation (2026-12-22)

Use .hemttout/main-v1/fold14 for this test. The 93-entry Workshop release preset and 92-entry local preset retain UNSC Infirmary externally. Staged four additional mods from the installed Workshop alongside the prior isolated HEMTT build. Verified hashes, preset IDs and order, 73 PBOs and no prefix overlaps with remaining subscriptions. No fresh HEMTT compilation, signature verification, gameplay, multiplayer or upload. Prior package retained below for rollback. See [standalone audit](main-v1-audit.md) for 65 small subscriptions and signing gaps.

## Main V1 local consolidation (2026-12-22)

Fold existing mods before replacing any. The supplied Main V0 HTML already omitted the five planned exclusions and Hard Entry. Staged ten unchanged integrations using [V1 staging](../tools/v1/README.md). The 97-entry release preset requires a matching Armory update. Use the 96-entry local preset with the staged mod instead. Walk Fix remains standalone.

Isolated HEMTT build of the working tree including pending VISR changes succeeded. Checked copied hashes, preset IDs and order, and PBO prefixes against the installed remaining mods. No Launcher, gameplay, signature validation, dedicated server test or upload. Test files live under .hemttout/main-v1/test. Keep ordinary builds and Workshop subscriptions separate.

## Local cleanup build (2026-12-20)

The Munitions pod now supplies 15 TCP_24Rnd_127x30_Mag magazines. Verified the 24-round ball class in installed TCP weapons.pbo (Ammo/127x30/Ball) and its use by the M6J. Pod visuals, offsets and other cargo are unchanged.

Arma3_x64_2026-12-20_00-22-00.rpt reported six M247H bag and three optic base-class changes. Matched OPTRE gunbag parents and TCP M27RCO EVOSD and M5BSLSV mode inheritance. Both M5BSLSV colors now index their only zero (200 m) at 0. Reviewed all nine M247H carry overrides against OPTRE gunbags and ACE compat. Retained Armory's 12 kg gun (including shielded) and 7 kg tripod across bags and ACE carry weapons. These are existing gameplay choices, not TCP measurements. OPTRE ACE uses 350 mass units for each base carry weapon.

HEMTT 1.24.0 built 29 local PBOs including the pending TRE edits. Verified all PBO checksums, 30 VISR scripts and three audio files against source, 18 optic models against the Contingency inventory, and decoded the pod, weights, optics and HEAA configs. The M41 uses TCP_102_2, launcher lock mask 30 and HEAA mask 18 with airLock 2. Working-tree strict check fails FNL on the binary SnowArsenal.Drifts mission.sqm. Do not append text to it. The packaged mission matched source and decoded successfully. Strict check passed in .hemttout/cleanup-1220/test with all 476 files under addons, include and .hemtt verified identical. No Workshop package changes.

No new gameplay or multiplayer results. All 14 available TRE samples had both speaker settings off and no talker box. Follow [TRE](testing/visr.md#tre-radio-callsigns), [helmet damage](testing/visr.md#helmet-damage) and [flatline](testing/visr.md#squad-flatline) checks with the local build. On next launch check the nine RPT warnings, spawn a fresh Munitions pod, verify M247H bag/ACE weights and test M27RCO switching and both M5BSLSV colors at 200 m. Cycle all three M41 zoom levels on standard and brown launchers, compare HEAA acquisition on a running aircraft versus ground targets, and recheck HEAT.

## Workshop package prepared (2026-12-20)

Built from main at b1124ad in a clean checkout of the Git index. The upload folder is `.hemttout/workshop-2026-12-20/@62nd STB Armory`. The adjacent `Workshop-changelog.txt` is the plain-text version of the December 20 entry in CHANGELOG.md. No Workshop upload was performed.

Compared against the installed December 17 Workshop files. The package adds five PBOs and includes the restored Arsenal mission, VISR helmet impacts and squad flatline. Helmet impacts appeared in the earlier notes but were absent from the installed VISR PBO. The pending TRE retest scripts and local development tools are excluded. Strict HEMTT check and build passed with the usual update, wiki and Arma 3 Tools messages. Verified all 29 PBO checksums and decoded the packaged mission. No fresh in-game or multiplayer test.

## TCP and Contingency optics (2026-12-20)

Integrated Weber's local TCPxContingency_Patch into `62stb_compat_tcp_contingency`. Its standalone build matches the installed `tccp_core.pbo` config. The Armory keeps the original patch ID, so disable the separate TCPxContingency Patch when loading this build. Keep The Cole Protocol, Contingency - OPTRE Expansion and CBA loaded to use these optics. Missing dependencies skip this addon.

The patch supplies Contingency displays and scope models for 15 TCP optic classes and the M41. It also retains the standalone changes to the shared TCP 3D optics mode. Explicit dependencies load the individual TCP configurations and CTGCY_Scopes first. The blue M11VERO retains TCP's M11VERO parent. Scope models use explicit .p3d extensions. The M41 lock mask remains in the separate AA addon.

Strict HEMTT checks and a clean 29-PBO build passed with the usual update, wiki and Arma 3 Tools messages. The clean build used Git main plus this addon to exclude local Arsenal and VISR edits. Compared the packaged weapon settings with the standalone config and checked all 16 target classes and parents, 18 models and seven display classes against installed PBOs. Verified the checksum and copied only the new PBO to the local Armory build. In-game testing remains pending, particularly optic switching, zoom, blue variants and M41 HEAA locking.

## Base armor complete (2026-12-19)

The base Crimson set is complete. Search for Crimson in Arsenal to find the ECH55D with blue visor and the M43D ODST vest. Additional armor variants are planned for later. The user reviewed the set in game through rev 10. Rev 11 passed build and texture checks, with no separate in-game confirmation of the final seam correction.

## M43D chest clip edges (2026-12-19)

Rev 11 extends Dark Maroon up to 10 more texture pixels along the two lower diagonals and joins the overlap to the bottom of each clip. Working mask in .hemttout/crimson/v11/Bake.cs. All 1,752 changed source pixels are in the red TCP ID region. Checked that the decoded PAA changes stay by the lower clip edges. Config and other textures match rev 10. Full strict HEMTT check, isolated pedantic check and equipment build passed with the usual update, wiki and Arma 3 Tools messages. Verified the local build PBO hash. In-game confirmation pending.

Rev 10 rounds the Dark Maroon mask around the lower tips and upper corners of both chest clips. All 480 changed source pixels fall in the TCP red ID area outside the hardware. Verified the decoded PAA changes stay at the corners and the packaged config and other textures match rev 9. Working mask in .hemttout/crimson/v10/Bake.cs. Full strict HEMTT check, isolated pedantic check and equipment build passed with the usual update, wiki and Arma 3 Tools messages. Verified the local build PBO hash. User's rev 10 screenshots showed two thin lines along the lower diagonals near the vertical seams.

Rev 9 extends Dark Maroon up to 12 texture pixels into the top and bottom margins of the separate chest clip faces. Pulled paint back another 1 to 2 pixels along the center-facing edges. Working mask in .hemttout/crimson/v9/Bake.cs. Verified that changes stayed around the clips before and after compression. Other textures and config are byte-identical. Full strict check, isolated pedantic check and build passed with known environment messages. Verified the local equipment PBO hash. User's rev 9 screenshots show tiny graphite points at the lower corners of both clips.

Rev 8 restores roughly four pixels of graphite on the center-facing sides and extends maroon about nine pixels on the outboard sides, including padding beside the separate clasp UVs. Working mask in .hemttout/crimson/v8/Bake.cs. Checked both directions on both clips before and after compression. No other maps or config changed. Full strict check, isolated pedantic check and build passed with known environment messages. Verified the deployed PBO hash. User's rev 8 close-ups show narrow gray wedges at the ends and a thin maroon line on the inside edges.

User's rev 6 close-ups still showed graphite around the hardware. Rev 7 extends Dark Maroon another 4 to 7 texture pixels under both clips, with more overlap on the outer edges and lower tips. Working contours in .hemttout/crimson/v7/Bake.cs. Verified changes stayed within the two clip regions before and after compression, with unchanged config and other textures. Full strict check, isolated pedantic check and build passed with known environment messages. Local PBO hash verified. User's rev 7 close-ups showed maroon on the inside edges and a remaining gray border outside.

User's rev 5 close-ups show a narrow graphite border along both outer clasp edges and lower corners. Rev 6 extends the maroon paint a few texels inside TCP's ID outline to meet the raised hardware. Working contours in .hemttout/crimson/v6/Bake.cs. Checked the decoded PAA against rev 5. Only the two clip regions changed. Config, helmet, shoulder and thigh maps are byte-identical. Strict project check, isolated pedantic check and build passed with existing environment messages. Verified the deployed equipment PBO hash.

## Dark Maroon panel alignment (2026-12-19)

User showed rev 4 in game from the front and both sides. Close-ups showed graphite borders around both chest clips, an offset chin oval and paint crossing the thigh hardware. Rev 5 uses TCP's clasp outlines and traced contours for the chin recess, thigh rails, catches and plate edges. Kept the same pigment, weathering, crown and shoulders. Working masks in .hemttout/crimson/v5/Bake.cs.

Full strict HEMTT check and isolated pedantic check/build passed with existing environment messages. Compared decoded rev 4 and rev 5 maps to confirm changes stayed within the target areas. Verified identical packaged config and shoulder texture, and verified the deployed equipment PBO hash in .hemttout/build. Rev 5 close-up fit awaits in-game review.

## Dark Maroon preview (2026-12-18)

Rev 4 targets the user's Dark Maroon swatch label #3C0008. Retains Crimson Arsenal names and classnames, layout, wear and black base. In the decoded DXT1 color maps, median RGB over the painted regions (rev 3 red minus green above 42) is 60, 0, 8 on all four maps. Lighting and material reflections affect in-game appearance. Working files in .hemttout/crimson/v4 use the v2 pigment. Full strict HEMTT check, isolated pedantic check and build passed with existing environment messages. Verified the four packaged texture hashes, unchanged config and deployed local PBO hash. In-game color review pending.

## Crimson finish revision (2026-12-18)

User's front-view Arsenal screenshot confirmed the initial ECH55D and M43D together. User liked the layout and clarified that the original crimson was too light. Rev 3 supersedes the brighter second pass. Restored the original black finish, darkened the crimson relative to rev 1 and retained the enhanced wear from rev 2. Working files in .hemttout/crimson/v3 use the v2 pigment. The first build is retained in .hemttout/crimson/test/.hemttout/build.

Rev 3 passed full strict HEMTT check and isolated pedantic check/build with existing environment messages. Compared all four decoded PAAs to rev 1, verified unchanged packaged config and checked the replacement equipment PBO hash in .hemttout/build. Revised finish, other angles and equipment swaps still need in-game validation.

## Crimson ECH55D and M43D preview (2026-12-18)

User approved the black and crimson concept and requested an in-game preview. Added 62stb_equipment with two Arsenal items searchable by Crimson. Based on the faction's TCP_H_Helmet_ECH55D_Black_Blue and TCP_V_M43D_ODST_4_Black. No stock loadout or gameplay overrides. The helmet points to its own polarized and depolarized pair. The vest keeps TCP wrist triggers with a custom baseEquipment for UGPS and TACPAD. The normal Armory build supplies inherited hearing support. No new unit numbers or MOS symbols. Existing TCP decals, visor, UI icons, protection, capacity and mass are inherited or retained.

Source art came from the user's TCP 2D Retexturing Compendium (1).zip. Used black/white color maps, ECH55D crown marking and TCP armor ID maps with a generated crimson paint layer. Kept the helmet sides black, painted the center chin and crown, chest, shoulder inserts and paired diagonal bands on M43A_02. Local working files in .hemttout/crimson include Bake.cs, Crimson.png and source TGAs. The four final 2048 DXT1 PAA files live in the addon and need no separate bake for HEMTT.

Strict HEMTT project check (39 configs, 99 SQF, three stringtables), isolated pedantic check and isolated build passed with known environment messages. Checked all five packaged class parents, texture slots, visor and wrist links, decoded four packaged textures and verified ten mip levels each. Deployed only the equipment PBO to .hemttout/build and verified SHA-256. Pending in game: check paint alignment on the chin, shoulder caps and thighs in particular, lighting, visor polarization and wrist-device changes. No Workshop deployment.

## TCP helmet electronic hearing protection (2026-12-18)

User confirmed active ducking with Combat Deafness enabled and accepted the revised ambient volume in game. The 03:47:29 client RPT shows the local 62stb_compat_tcp_hearing PBO loaded alongside BJ_HearingFix and ACE 3.21.4.117. Individual variants, respawn and dedicated server behavior were not separately confirmed.

Keep ACE Hearing > Enable Combat Deafness on and restart the mission after changing it. The earlier 62nd Operations Server CBA autosave forced it off. BJ checks ACE_hasEHP or ACE_hasBuiltInEHP directly. With Combat Deafness off, ACE skips the unit and equipment handlers that refresh built-in protection. Live server settings were not changed here.

62stb_compat_tcp_hearing loads after the CH43A, ECH35J, ECH43A and ECH55D helmet patches in TCP characters.pbo and compat_ace.pbo. Each family base sets ace_hearing_hasEHP = 1 and ace_hearing_lowerVolume = 0, matching ACE Peltor passthrough. TCP originally reduced volume by 30% on CH43A and 50% on the other standard bases. DP variants already had zero reduction. Preserved TCP hearing damage protection. No custom handlers or BJ dependency.

Full HEMTT check -e and isolated pedantic check/build passed with existing environment warnings. Verified packaged settings and inherited protection across 218 classes (8 bases, 105 public, 105 alternate). The deployed local PBO hash matched the isolated build.

## Folded bag visuals and ACE disassembly investigation (2026-12-18)

User confirmed standalone backpacks and assembly work, but reported CSW disassembly fails or returns a shielded M2 and tripod. Installed OPTRE AIE-486H inherits B_G_HMG_02_F and HMG_02_base_F. ACE sets that base's disassembleWeapon to ace_csw_staticM2ShieldCarry and disassembleTurret to ace_csw_m3TripodLow. OPTRE's standalone assembleInfo instead points to the Single bag. AU-44 has explicit ACE tube/baseplate mappings. User reproduced the disassembly problem with Armory unloaded. Treat deployed weapons as non-recoverable in their original bags. The user accepted this limitation and deferred any ACE changes.

Source and isolated build extend Patrol visuals to all 22 non-Spartan Folded classes (including mortar support and faction variants), retaining original capacity. Full check -e, isolated pedantic check and build passed. Compared 89 bag classes including inherited values. Deployed the 37-bag version to .hemttout/build and verified the PBO and extracted config hashes. Folded visuals have not been separately tested in game.

## Initial standalone OPTRE deployment bags (2026-12-18)

User saw the TCP bags floating in the launcher slot. Replaced the six launcher visual overrides in 62stb_compat_tcp_csw with CfgVehicles changes only. Existing weight patches remain. TCP_B_EM39_MLBE_Hardcase_Patrol_Black and maximumLoad 140 (6.35 kg) apply to the 12 non-Spartan Single bags (AIE-486H/HS, M247A1, M250 and M460 normal/low, AU-44 and M37) plus M20 Universal and M247H/T tripod bags. Excludes folded and dismantled guns, AU-44 support and ordinary cargo bags. Spartan children retain original models and explicitly restore inherited OPTRE selections, materials, textures and zero capacity where needed.

HEMTT check -e and isolated pedantic check/build passed with existing update, wiki and Arma Tools messages. Verified local PBO hash, no CfgWeapons and compared packaged overrides with installed OPTRE_Weapons_Turrets.pbo inheritance across 89 bag classes. Only the intended 15 changed. Pending in game: launcher rollback, fit, storage, Spartan controls and assembly/repacking with test cargo. Cargo retention unverified.

## M319 scripted zeroing (2026-12-18)

Replaced the local diagnostic with 62stb_compat_tcp_m319. Native zero keys select 50/75/100/150/200/300/400 m, all using op_eye_100 and inherited op_look. CBA FiredMan rotates the local player's existing projectile velocity relative to shooter motion, skipping 100 m, attached optics and angles that would reverse heading. No changes to TCP's fired handler or ammo configs. All loads use the same HE scale. Estimated differences from the theoretical 100 m low arc use installed TCP HE and TD values (76 m/s, airFriction -0.001) and 9.81 gravity. Signal rounds use different drag and submunitions. The original 100 m calibration is assumed.

Strict HEMTT check passed (36 configs, 99 SQF, three stringtables), isolated build passed with known environment warnings. Verified packaged config, SQF hash and deployed PBO hash. Offline level-flight simulation and velocity rotation checks passed. User confirmed Page Up/Down ranging works in game and accepted the result. Exact calibration at each distance, multiplayer and release-to-detonate were not separately reported. Do not load the old probe alongside this addon.

## M319 native zeroing trial (2026-12-18)

VISR paused for S4 priorities. User tested the MA37 distance steps with memoryPointCamera op_eye_100 and cleared cameraDir and discreteDistanceCameraPoint. Page Up/Down changed the display, impacts appeared unchanged, and the view went through the bottom of the gun. Trial withdrawn. TCP weapons.pbo uses op_eye_100 aimed at op_look for a single 100 m setting.

The temporary diagnostic PBO replaced the failed patch and has since been superseded. Source under tools/m319/62stb_compat_tcp_m319 stays outside normal builds. No weapon overrides. Strict project check (35 configs, 98 SQF) and isolated diagnostic check/build passed with existing update, wiki and Arma Tools warnings. Verified extracted config, script and deployed hash.

User confirmed normal sight alignment restored (100 m screenshot, Blue Light loaded). Client RPT 02-36-41 at 02:37:29 confirmed the simple-object probe ran. Memory selections op_eye_50, op_eye_200, op_eye_300 and op_eye_400 all returned [0,0,0]. Only op_eye_100 returned a distinct position [0.28,0,0.182021], with op_look at [-0.4,-4.98112e-08,0.1265]. No 75 or 150 point listed. Names alone do not establish working sight positions. Native multi-point mapping remains untested. No adjustable ranging fix deployed.

## VISR squad flatline (2026-12-18)

The user found the 880 Hz tone uncomfortable and easy to miss. Replaced it with two short 523 Hz pulses and a sustained 392 Hz finish, each faded, 0.98 s total. Verified decoded pattern and levels, strict HEMTT check and isolated build. Only ui/flatline.ogg changed in the extracted package. Both local PBOs match. User accepted the pattern for now. Comfort and audibility in combat remain untested.

Earlier version. Softened the 0.92 s tone with a 300 ms fade in and 380 ms fade out. Verified decoded levels, strict HEMTT check and isolated build. Only ui/flatline.ogg changed in the extracted package. Both local copies match the rebuild. In-game review pending.

Local EntityKilled alert for active VISR wearers, including automatic riflemen. Uses group membership and cached names, independent of ACE pulse and TRE. [In-game checks](testing/visr.md#squad-flatline) pending, particularly remote group removal timing, rapid losses and audio level.

Full strict HEMTT check passed (35 configs, 98 SQF). Isolated VISR build passed with existing GitHub, bundled wiki and Arma Tools warnings. Verified extracted config, all 30 SQF hashes, flatline.ogg and matching PBOs in local Armory and standalone Preview. No Workshop changes.

## VISR TRE radio retest (2026-12-17)

User reported no visible glow in multiplayer with both TRE speaker options enabled. Unclear whether the TRE box was hidden or absent. Prior RPTs lack receiver state and show no fn_radio error. Workshop and previous local radio scripts match. Current local build adds HUD-tinted edge layers and a bright tinted center, whitespace-tolerant name matching and a single keyed source fallback only with an existing TRE talker box returning empty text. First 60 state transitions log counts and slot numbers only. See [TRE checks](testing/visr.md#tre-radio-callsigns).

Strict check (35 configs, 97 SQF) and isolated VISR build passed with existing GitHub, wiki and Arma Tools warnings. Verified PBO checksum, all 29 SQF hashes and matching local Armory and standalone copies. Only layout, update and radio changed in the PBO. No Workshop changes. New behavior awaits multiplayer retest.

## Helmet damage in the main Armory (2026-12-17)

Production rebuild requested and verified. Load .hemttout/build without the standalone Impact Lab or VISR Preview. The 24 PBOs match the source inventory. Verified automatic initialization, six damage functions, 11 settings and all 29 VISR script hashes in the rebuilt package. No test keybinds, projectile tools or lab diagnostics ship with VISR. Separate development tools remain outside the build.

Integrated automatic direct head impacts and 11 CBA settings into 62stb_compat_tcp_visr. Render handlers and scan lines exist only during disruption. TCP shutdown, wearer or helmet changes, unconsciousness and disabling effects restore the HUD. All shooter hosts including servers and headless clients need the addon. No medical changes. Damage audio is deferred on the [roadmap](immersion-roadmap.md). No experimental TACPAD integration.

Strict HEMTT check and build passed (35 configs, 97 SQF, three stringtables, 24 PBOs) with existing update, wiki and Arma Tools warnings. Only VISR changed against .hemttout/armory-before-helmet-damage. All 29 extracted SQF files matched source and standalone VISR matched Armory. Production excludes lab controls and projectile code. The separately checked and built Eden harness in .hemttout/standalone/@62nd VISR Impact Lab uses only tools/visr/lab/config.cpp and fn_setup.sqf with the lab prefix, verified against its build and source. Earlier lab scripts and settings are obsolete. F9 now arms test shots only. [Final in-game and multiplayer checks](testing/visr.md#helmet-damage) pending. No publication.

## Earlier damage-free Armory build (2026-12-17)

Built the current working tree with HEMTT, including the existing Snow Arsenal mission edit. See [changelog](../CHANGELOG.md) for changes since 0b037ca. Strict check and build passed (35 configs, 91 SQF, three stringtables, 24 PBOs). Update lookup, bundled wiki and Arma Tools warnings persisted. Verified the build matches all 24 source addon names and all 23 packaged VISR scripts match source by hash. No Impact Lab or experimental TACPAD addon. Stock TCP TACPAD faction equipment remains. No new gameplay validation or publication.

## VISR impact experiment (2026-12-17)

Revision 8 is installed in the standalone lab only. Adds 11 CBA settings under 62nd STB - VISR. Defaults retain revision 7 behavior and the opt-in live key. Build .hemttout/impact-lab-v8 using the previous source list plus tools/visr/lab/settings.sqf. Strict isolated HEMTT check and build passed with usual environment warnings. Verified preInit registration, all 11 setting names against consumers, three extracted scripts and deployed PBO hashes. In-game settings and multiplayer behavior remain unverified. No production inventory change.

Revision 7 replaces revision 6 in the standalone Impact Lab folder. Eden single-player only, Ctrl+Shift+F10 cycles available rounds and Ctrl+Shift+F11 fires a single in-game projectile while live mode is active. See [test notes](testing/visr.md#helmet-damage). Same source list, scratch directory .hemttout/impact-lab-v7. Strict isolated HEMTT check and build passed with usual environment warnings. Both extracted scripts and deployed PBO matched source/build hashes. User confirmed the Eden projectile test works. Arma3_x64_2026-12-17_22-46-39.rpt recorded 23 head contacts from 24 shots. Tier 1 for 17 9mm, two 5x23 and two 12.7x30, tier 2 for one 7.62x51 and tier 3 for one 12.7x99. One 9mm at t=43.292 produced neither HitPart nor an ACE record. All 23 contacts had matching ACE events, so fully absorbed hits without wound events and multiplayer remain unverified. Production Armory unchanged.

User liked revision 5 visuals and requested harsher onset and live impacts. Revision 6 introduced live detection. Ctrl+Shift+F9 opts into direct head-region HitPart events, including a shooter-side relay for remote targets. ACE wound logging is diagnostic only. No damage handler changes. Head selections do not prove shell contact or penetration. Confirm stopped rounds, selections and multiplayer behavior in Arma using the [lab checks](testing/visr.md#helmet-damage). Same source list, scratch directory .hemttout/impact-lab-v6. Strict check and isolated build passed with the usual environment warnings. Both packaged script hashes and deployed PBO verified. Production Armory unchanged.

User confirmed revision 4 worked in Arma. Revision 5 history. It uses profile HUD text RGB and opacity plus the active squad palette, varies target selection, timing, distortion style and false starts, and adds an all-system hit at seven seconds. Sound remains deferred. Same source list, scratch directory .hemttout/impact-lab-v5. Isolated strict check and build passed with the usual environment warnings. Verified unpacked script and deployed PBO hashes. An offline model of 10,000 moderate-hit and interruption timings finished before the final demo hit. Main Armory unchanged.

Revision 4 history. User reviewed revision 3 in Arma (18.32.15.08 recording) and accepted it as a starting point. Revision 4 adds separate tracks for TCP motion tracker and compass (outer control IDs 300 and 1000) and the optional live Armory squad display. It moves squad controls using their original positions so normal roster, radio and ammo visibility logic can continue. The same source list as revision 3 builds under .hemttout/impact-lab-v4. Isolated strict HEMTT check/build passed with the usual environment warnings. Verified extracted scripts and deployed PBO hashes, no sound packaged. Production inventory unchanged.

Revision 3 history. User tested revision 2 (18.27.02.07 recording), preferred the breakup but found it uniform, rejected the sound and requested linked stamina. Revision 3 varies burst and recovery timing, direction, displacement and scan fragments independently for weapons and health. TCP stamina follows health when present. Sound deferred. Build from tools/visr/impactLab.sqf and only config.cpp and fn_setup.sqf from tools/visr/lab in .hemttout/impact-lab-v3/addons/lab. Strict isolated check/build passed with usual environment warnings, script and deployed hashes verified, no audio packaged. See revision 4 above for user feedback.

User tested the first launcher demo in Arma (18.22.02.06 recording). Dropouts worked but felt like quiet fades. Revision 2 in the same standalone folder uses stepped horizontal displacement, local scan fragments, false starts and a synthetic electrical cue. Wrapper and audio sources are now in tools/visr/lab alongside the separate tools/visr/impactLab.sqf. Copy both into the scratch addon's lab folder before rebuilding. Strict isolated check/build passed with the existing environment warnings. Verified extracted scripts, audio and deployed PBO by hash. Revision 2 still needs in-game testing. Timing model below was for revision 1.

[Eden test](testing/visr.md#helmet-damage) in tools/visr/impactLab.sqf only. Temporary severity-based stutter and interrupted recovery, no integrity or repairs. No release or inventory changes. Installed TCP functions.pbo exposes weapon and health controls in fn_visrWeaponsInfoToggleActive and fn_visrHealthbarToggleActive. Installed ACE medical_engine fnc_handleDamage sends sorted [damage, region, estimated pre-armor damage] entries and ammo to ace_medical_woundReceived. Head includes face and neck. Small events are filtered and this internal event cannot guarantee detection of stopped rounds or supply impact velocity. Trial thresholds need RPT samples before integration.

Standalone launcher test at `.hemttout/standalone/@62nd VISR Impact Lab` adds Ctrl+Shift+F8 via a scratch wrapper in `.hemttout/impact-lab-check`. Isolated HEMTT strict check and build passed with update, wiki and Arma Tools warnings. Verified packaged config, prefix and script hash. Offline timing model checked both tracks at 20/30/60/144 FPS. Keybind, group fading, event coverage and interruption still need Arma testing.

## Warthog intercom cleanup (2026-12-17)

Removed the optional 62stb_compat_tcp_vehicles addon. Its only override disabled TFAR intercom on TCP_M12A_base. Remove 62STB_62stb_compat_tcp_vehicles.pbo from older deployments. Keep Warthogs without intercom. TRE's fnc_initVehicleIntercom exits when there are no inherited AcreIntercoms entries. Both TCP_M12A_base and OPTRE_M12_Base inherit Car_F, which gets no TRE network. Inspected Warthog configs add none. No override is needed with TFAR absent. Recheck after mod changes. Snow Arsenal and AFL Firing Range mission files still reference TFAR and were left alone.

Strict HEMTT check and build passed (35 configs, 91 SQF, 24 PBOs). Verified the old PBO is absent from the active build. Update lookup, bundled wiki fallback and Arma Tools detection warnings persisted. In-game intercom behavior remains untested.

## VISR release cleanup (2026-12-17)

Removed simulated rosters, scripted solo AI replies, replay and boot preview controls, and layout debug logging. Earlier preview and test descriptions below are historical. The server invites living players only. Live AI telemetry, manual views, player checks, TRE integration and normal visor transitions remain. STB_VisrPreview is the existing live display class and layer name.

Strict HEMTT project check passed (42 configs, 96 SQF). Isolated VISR check and build passed with the usual update, wiki and Arma Tools warnings. Verified all 23 packaged SQF files against source, checked for removed controls and scripts, and confirmed matching checksum and identical Armory and standalone PBO copies. [In-game checks](testing/visr.md) for this cleanup remain pending.

## VISR and TRE radio speakers (2026-12-17)

User chose TRE (Workshop 3854366586), a steady callsign highlight and suppression of the separate TRE box while all speakers are represented. Installed TRE 1.1.1.4 sys_core/fnc_speaking.sqf filters received speakers before composing tre_sys_core_talkerControl. The optional client integration reads that control every 50 ms. Both TRE name settings must be enabled. The earlier remote speaking event includes inaudible transmissions. See [multiplayer tests](testing/visr.md). No Workshop files changed.

Strict HEMTT check passed (42 configs, 97 SQF). Isolated VISR check/build passed with GitHub update failure, bundled wiki and missing Arma Tools warnings. Verified PBO checksum, prefix, 24 script hashes, identical build and standalone copies. Only config, init, layout, update and radio changed in the package. Eight offline matching model cases passed. In-game control text, timing and box suppression still need multiplayer testing.

## Immersion planning (2026-12-17)

The [ODST immersion roadmap](immersion-roadmap.md) records feature preferences, open questions and existing coverage. Planning only. No addon, build, test or PBO inventory change.

## Working preferences

- Use HEMTT and one cohesive feature per addon/PBO. Many small, clearly scoped compatibility addons are welcome.
- Make useful features easy to extract into standalone Workshop mods: local assets/scripts, explicit dependencies, minimal unnecessary Armory coupling. Shared dependencies are fine when genuinely needed.
- Preserve existing gameplay classnames and mission compatibility during structural changes.
- User reports permission to inspect/reverse-engineer installed Workshop mods for this project. Prefer referencing their installed assets rather than copying them into this repository.
- TCP means The Cole Protocol; OPTRE means Operation TREBUCHET. UNSC Foundries also contains separate Splits and DMNS implementations; do not assume they use OPTRE's functions.
- Balance-reference preference (2026-12-10): **TCP first, vanilla fallback**. Prefer verified installed TCP equivalents for armor/components, weapons, ammunition and other balance values. Preserve role distinctions and document cases with no suitable TCP match. This preference is also recorded in AGENTS.md.

## Repository and local sources

- Workspace: F:\ArmA Mods\62nd_STB_Armory
- Git origin: https://github.com/ServerAccount16/62ndSTBArmory.git
- Workshop: F:\SteamLibrary\steamapps\common\Arma 3\!Workshop
- Game logs: C:\Users\ryan\AppData\Local\Arma 3\*.rpt
- See pbo-structure.md for the 29 current addon folders (24 STB, five AFL).
- The M41 HEAA addition, FactionForge integration, revised explosive masses and supporting TCP compatibility split are grouped in the commit titled "Add M41 HEAA, integrate 62nd faction, and revise explosive masses". Supply-pod adapters, documented cleanup/removals, historical equipment references and project conventions are grouped in the following commit titled "Add TCP supply pod adapters and complete Armory cleanup". See the V1 notes above for the current folded list.
- Git may report sandbox ownership mismatch. Use a per-command safe.directory override for this checkout, rather than changing global Git settings.

## VISR recorded power cues (2026-12-17)

The user confirmed the helmet reset and sweep, and heard crackle and an extra selection sound with the first MCC pair. The new mix uses the supplied MCC ODST recording 14.20.12.05, fades past both switch clicks, smooths noise reduction across adjacent frequencies and frames, and softens the high end. Reproduce with Python and NumPy using tools/visr/recording.py <ffmpeg> <recording.mp4> <output-directory>. The legacy generator requires --legacy-audio. Preview decoded OGG files at exports/VISR-LowLight/MCC-clean.wav. No publication performed.

Each valid manual start now plays one cue, including instant starts with Boot sequence disabled. The sweep still runs once per equip. The key handler consumes handled presses to block a simultaneous vanilla action. TCP's toggle scripts showed no explicit selection sound. Other CBA handlers can still run. The source of the extra sound remains unconfirmed.

Strict project check (42 configs and 96 SQF) and isolated VISR check/build passed with the known GitHub, wiki and Arma Tools warnings. Unpacked differences were limited to fn_boot, fn_init, settings and both power OGGs. Verified audio hashes and identical Armory and standalone PBO copies. The user confirmed in Arma that the activation cue plays every time and the extra vanilla sound is gone. The recording still sounds overly processed. Keep this mix for now and defer the vacuum seal effect to preserve the minimal startup.

## VISR Optics listening test (2026-12-17)

The supplied Desktop 14.03.23.03 footage shows low light engaging at about 2.4 s. Local exports/VISR-LowLight/reference.py filters the centered high-frequency activation from 2.46–3.206 s. Shutdown is a shortened, pitched reverse adaptation since the clip shows only activation. Optics.wav previews the decoded OGG files. @VISR Optics is a separate local reference test that includes filtered recording audio, with possible residual noise. No changes to main addon or regular builds. Isolated strict HEMTT check/build passed with usual environment warnings. Verified packaged checksum and compared against the existing build. Only the two power OGG files changed. No in-game review yet.

## VISR low-light audio studies (2026-12-17)

User rejected the electrical sweep and specified Halo 3 ODST low-light switching as the reference. Avoid shield recharge sounds. Original Glass and Relay on/off studies in exports/VISR-LowLight, synthesized from the description without a direct audio reference. Each has a WAV and a separate test mod. Both passed isolated strict HEMTT checks and builds, with packaged audio hashes verified. No user acceptance yet. Existing VISR source, integration, build and standalone copy still contain the previous audio. Use one test mod at a time with TCP and CBA, with all other copies of the VISR PBO disabled.

## VISR power audio revision (2026-12-17)

User approved the sweep-only startup visuals and found both melodic cues too arcade-like. Preserved the tested visuals, handoff, helmet behavior and volume setting. Replaced both cues with original synthesized switch impulses, filtered noise, moving resonances and a gated electronic tail. Startup lasts 0.72 s and shutdown 0.39 s. Regenerate via tools/visr/rim.py with HEMTT and ffmpeg paths followed by --audio-only. No imported game audio.

Full strict HEMTT check (42 configs, 96 SQF) and isolated VISR check/build passed with existing GitHub, wiki and Arma Tools warnings. Compared unpacked files to the previous build. Only powerUp.ogg and powerDown.ogg changed. Decoded and auditioned both, verified checksum and matching Armory and standalone VISR packages. New sound mix still needs in-game review.

## VISR rim sweep only (2026-12-17)

User confirmed the previous rim sweep and helmet reset work in game. Their 13.39.13.02 recording shows the scan fading as the health bar becomes visible. Removed the style selector, Horizon, Iris, their masks, layout and generator. The optional 1.65 s sweep now calls TCP at 0.825 s instead of 1.10 s. Scan lines peak at handoff and continue through 96% of the sweep. The base rim eases away as TCP appears. Startup audio is byte-identical. The original synthesized shutdown chord settles onto the same notes with a 0.48 s tail-inclusive duration over the unchanged 0.25 s visual. Regenerate only that cue with tools/visr/rim.py, HEMTT and ffmpeg paths, then --audio-only --down-only.

Full strict HEMTT check (42 configs, 96 SQF) and isolated VISR check/build passed with update, bundled wiki and Arma Tools warnings. Verified checksum, prefix, 23 scripts, 18 textures, two audio files, absence of retired options and matching copies in both build folders. Only VISR repackaged. New timing and shutdown audio await in-game review.

## VISR helmet reset and overlapping startup (2026-12-17)

User liked the previous live rim sweep but reported a gap before TCP appeared and wanted more distinctive tones. All styles now rearm on helmet removal, including identical re-equips while VISR is off. A local SlotItemChanged listener follows the player. A valid activation remembers the current helmet and, for TCP facewear sources, goggles. Switching off keeps that state. New player objects start fresh. Rim sweep requests TCP once at 1.10 s and fades its base outline through 1.65 s while highlights finish. Preview remains isolated. Layered synthesized rising and falling cues replace the single chirps. See docs/testing/visr.md.

Full strict check passed (42 configs, 97 SQF, including concurrent TACPAD sources). Isolated HEMTT VISR check and build passed with the usual GitHub/wiki and Arma Tools warnings. Verified prefix/checksum, registered functions, 24 SQF, 23 textures, two decoded OGG files and matching VISR PBO in both existing build and standalone test folders. Only VISR was repackaged. New reset, overlap and sounds await in-game validation.

## VISR rim sweep prototype (2026-12-17)

User selected Rim sweep in the timing study. New default Boot style value 2 preserves Horizon 0 and Iris 1. Manual first startup uses a transparent 1.65-second sweep and cosmetic diagnostics before the original TCP callback. The lower highlights clip the installed helmet's visrLower outline. Startup reads both outline textures from the selected RscTitles class. No copied TCP textures, aperture effects or helmet seal sounds. A separate 0.25-second title accompanies manual shutdown for all styles, independently switchable. Power tone volume defaults to 35%. Preview boot sequence shows the rim boot and, when enabled, shutdown after a half-second hold. See [test cases](testing/visr.md). Local masks and mono tones can be regenerated with tools/visr/rim.py and paths to HEMTT and ffmpeg.

Strict HEMTT check (38 configs, 90 SQF) and 27-PBO build passed with the existing update, wiki and Arma Tools warnings. Verified VISR prefix/checksum, packaged config, hashes of 22 SQF, 23 PAA and two OGG files, audio decode and identical standalone copy. This prototype has no in-game acceptance yet. The earlier report of successful activation concerned the first version only.

## VISR startup styles (2026-12-17)

User confirmed the original boot worked in game and requested a sleeker UNSC presentation and first activation only. Horizon (default) and Iris use original masks generated by tools/visr/boot.py. A valid active TCP title marks startup complete for this client for the mission, including across respawns. Canceled attempts and the unbound Preview boot sequence action leave the flag alone. Timing remains 2.2 seconds. Strict HEMTT check and 27-PBO build passed with the existing update/wiki/Arma Tools warnings. VISR checksum, prefix, 18 scripts, 21 textures and standalone copy verified. New styles, preview and once-per-mission behavior await in-game validation.

## VISR boot sequence (2026-12-17)

Client Boot sequence defaults on. The existing VISR addon re-registers TCP_VISR_TOGGLE_KEY through CBA at postInit, preserving saved bindings and the original callback. Manual startup with supported gear runs a 2.2-second title before TCP starts its display and health blend. Toggle again to cancel. Automatic calls remain under TCP control. Installed OPTRE Suit Scripts hudBootUp.sqf was a design reference only.

Strict HEMTT check (38 configs, 86 SQF) and full 27-PBO build passed with GitHub lookup, bundled wiki and Arma Tools warnings. Verified VISR prefix, checksum, all 18 packaged SQF files and matching standalone copy. [In-game tests](testing/visr.md) pending, especially CBA remapping, cancellation and health-bar timing.

## VISR solo ready-check test (2026-12-17)

The development build included three other local addons. The isolated VISR source build contains 25 PBOs. Dedicated multiplayer testing remains pending.

Optional Client AI ready-check test defaults Off. With one human in the group, choose All ready or Mixed replies and start a normal live check. Server schedules AI responses for the original units and session only. Caller still answers manually. See docs/testing/visr.md. Strict HEMTT check and 28-PBO build passed with known GitHub, wiki and Arma Tools warnings. Verified packaged checksum, 16 scripts and matching standalone PBO. In-game validation pending.

## VISR live pass 3 (2026-12-17)

User liked pass 2 with roster lookup and requested numbered seats. Live leaders now default to 01–08, corpsmen to pulse and automatic riflemen to a temporary ready prompt only. Client Idle readout offers slot, spares, spares / rounds, pulse or callsign only. Two six-second ammo overlays and server-coordinated 20-second player checks with explicit Ready, Stand by and Unable replies via ACE Self Interaction → VISR and unbound CBA keys. Slot 1 initiates for the squad, 5 for 5–8. Server must load this build too. Simulated preview stays separate. See [testing](testing/visr.md).

Strict check (42 configs, 89 SQF), full HEMTT build (28 PBOs), packaged prefix/checksum, 16 script hashes, 16 textures and matching standalone copy verified. Offline model covered scope, receipt, changed answers and expiry. GitHub lookup unavailable, bundled wiki fallback and missing Arma Tools warning. No live pass 3 in-game validation yet, especially ACE controls, multiplayer and JIP.

## VISR live pass 2 and eight-member Rifle Squad (2026-12-17)

User screenshot confirms the seven live entries at 1080p in pass 1. Pass 2 replaces the upper-right name hint with a six-second VISR overlay grouped by fireteam. Only the standard Rifle Squad (FF_62ND_g44) gains Unit7, a second FF_62ND_u1 rifleman. Retain this on reimport. Strict HEMTT and 28-PBO build passed with the same environmental warnings. Compared unpacked faction config against previous build, verified only Unit7 was added, verified 12 VISR scripts and matching standalone VISR PBO. New layout and eighth member pending in-game test.

## VISR squad telemetry live pass 1 (2026-12-17)

Faction order update. Preserve SL / Combat Life Saver / TL in positions 1 / 2 / 5 for FF_62ND_g44, g73, g76 and each seven-member block of g72 on reimport. Ranks, unit counts, loadouts and offsets per role retained. Motorized Reinforcements remains one 14-member group with an eight-seat VISR limit. Strict check and 28-PBO build passed, all four orders verified in the unpacked faction PBO. Test newly placed Eden groups. In-game results pending.

Existing 62stb_compat_tcp_visr now defaults to Automatic with TCP VISR. Live names, optional personal ID, duplicate suffixes, ACE or keybind full name lookup, role-based 8 seats with optional STB_Visr_slot mission pins. Targeted CBA queries read owner-side primary-muzzle nonempty spare counts and rounds. ACE pulse and unconscious state when available. Simulated preview is separate. No live ready checks or deterioration estimate. See [setup, seat rules and tests](testing/visr.md).

Strict HEMTT check (42 configs, 85 SQF) and full 28-PBO build passed with bundled wiki fallback, failed update check and missing Arma Tools warning. Verified PBO prefix/checksum, 12 scripts, 16 textures and matching standalone copy. Offline model exercised faction Rifle Squad order, departure, pin, duplicate tags and partial ammo. No live in-game or multiplayer validation. Earlier user acceptance was Preview 1 visuals only.
## VISR squad telemetry preview (2026-12-17)

User approved the Revision 5 mockup, requesting a gap without raised inner ends for the assistant lead. Preview 1 implements that change in 62stb_compat_tcp_visr. [Testing and setup](testing/visr.md). Local simulated data only, off by default. TCP UI keybind actually invokes TCP_fnc_visrInitDisplay, which fires TCP_visrToggle before setting TCP_VISR_ACTIVE and TCP_VISR_CLASS. Check both after the event. Profile color plus custom CBA warning colors. Optional ACE self-action and unbound CBA replay. No TCP or AFL changes.

Preview 1 passed strict check and build. User accepted the squad lead layout in standard and low light at 1920×1080 (02:22:33 and 02:22:39 screenshots), requesting stronger ready-check bars.

Preview 2 adds a bright rim and dark edge during pulse peaks and simulated acknowledgments. Same two 1.35 s pulses, idle appearance and roster geometry. Strict HEMTT check (42 configs, 78 SQF) and full 28-PBO build passed. GitHub lookup failure, bundled wiki fallback and missing Arma 3 Tools warning. Verified checksum, both changed scripts, 16 textures and matching standalone PBO. Preview 2 visibility pending in-game review. Live roster, synchronization, role assignment, medical and ammunition logic and real ready checks are deferred.

### Earlier design notes

Revision 5 mockup explores two stationary curved fireteam lines with angled ends beneath the individual bars. User likes the Revision 4 gentle ready pulse (two 1.35-second cycles), profile text color and independent amber/red options. Keep the callsigns horizontal. Fireteam lines and alternate resolutions pending review. No changes to gameplay.

Design only. Level callsigns along the curved lower visor with tapered ready-check bars, chevrons on slots 1 and 5, configurable medical colors. Squad lead and corpsman see 1–8, assistant lead 5–8, rifleman prompt only. Proposed ACE self-interaction and optional keybind. Installed TCP functions/VISR/fn_visrToggleActive.sqf emits TCP_visrToggle before validation and setting TCP_VISR_ACTIVE. Verify actual state after the event and on initialization. Health and stamina scripts read profileNamespace IGUI_TEXT_RGB_R/G/B/A. No addon, inventory change, build or in-game validation.

## HEV audio concept (2026-12-17)

Standalone 20-second synthesized cabin demo in exports/HEV-Audio (cabin.py, WAV and OGG). Compressed illustrative timing only. WAV measured -15.2 LUFS and -1.8 dB true peak. OGG decode verified. No listening or in-game validation, addon changes or build. PBO inventory unchanged.

## TRE radio background feasibility (2026-12-17)

Installed TRE 1.1.0.1 (3854366586), tre_sys_core/fnc_radioBackgroundPFH.sqf and initSettings.inc.sqf. The TeamSpeak plugin captures the transmitting player's game mix (250–3800 Hz). The server controls enablement and level (default 0.5). No weapon sample selector found. TCP sounds.pbo contains MA5B, M45, SRS99 and M41 LAAG shots. Test live fire with a distant listener before considering any patch. User tested TRE generally. Halo audio over radio remains unverified. Inspection only, no build or addon inventory change.

## Completed cleanup

- pbo_include was emptied at the user's request; retain the folder. The bundled third-party collection will be restored later. This folder and build outputs are Git-ignored.
- Removed 62stb_armor and its textures. Historical config.cpp and macros.hpp are retained in docs/reference/personal_equipment, outside the build. Future helmets/vests should use 62stb_equipment.
- Removed 62stb_balance_vehicles. Use TCP equivalents first for any future rebuild.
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
- On 2026-12-16 removed tfar_handhelds and TFAR_anprc152 from 27 units (linked items, respawn and FF_loadout). Keep the radio slot empty in those saved loadouts on reimport from the archived export. TCP gear retained. Strict HEMTT check and 27-PBO build passed. No TFAR strings found in the faction PBO. In-game validation without TFAR pending.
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

- Standalone export in `exports/Foundries Pelican Liveries/` uses the independent z/fpl namespace and credits Wombat & Weber. All 55 source files matched the extracted local package. The PBO remains local. The separate export still needs in-game verification.

## Archived experiments (2026-12-17)

- TACPAD native wrist display pass 3 and development scripts are parked on `codex/tacpad-fit8` at `be1bdef`. The raised screen rendered beside the original. Keep it off main. The branch includes test notes and the proposal for using the existing bezel.
- Discarded both untracked OPTRE car armor and shared vehicle weapon addons, the diagnostic script and local test outputs. Rebuild from scratch if revisited. Earlier experiments used lighter Warthog and Mongoose hulls (80 and 30 vs TCP 200), separate wheel protection and TCP-derived LAAG, Gauss and AT ammunition. The difference in chassis protection was unresolved. Shared magazine changes also affected aircraft. No values were accepted in game.
- Strict HEMTT check and build passed after removal (36 configs, 91 SQF, 25 PBOs). Confirmed no TACPAD or discarded balance PBOs and no TFAR strings in the extracted faction. Update lookup, bundled wiki fallback and Arma Tools detection warnings persisted. In-game testing without TFAR remains pending.
- Preserve the local Snow Arsenal mission as a foundation for a later change of scenario. The historical Aux list is now archived in docs/reference/former-aux-mods.txt.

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

- cTab research (2026-12-09; source inspection only): installed `@Ctab Devastator Edition` (Workshop 2189592034) was unpacked with HEMTT into `.hemttout/ctab_research`. `functions/fn_updateLists.sqf` includes own-group members carrying `ItemcTab`, `ItemAndroid`, or `ItemMicroDAGR`; other groups require at least one tablet/Android carrier and get one group marker. `fn_drawBftMarkers.sqf` also rejects individual markers outside the viewer's group. `fn_checkGear.sqf` checks inventory, assigned items and goggles; no ACE MicroDAGR alias or show-all CBA setting was found in this installed edition. Current faction loadouts already include cTab's `ItemMicroDAGR`. Showing all friendly players individually regardless of gear is feasible through a separate compatibility addon adjusting list construction and drawing while preserving cTab side/encryption filtering. No gameplay changes, build, or in-game testing performed for this research. Newer jetelain/cTab documentation describes ACE MicroDAGR support, which must not be assumed present in Devastator Edition. Addon inventory unchanged.

- Aircraft: leave for a separate substantial rework.
- Personal equipment: the base Crimson set is labeled NCO.
- Vehicle balance remains deferred. Start fresh with TCP references when requested.
- Supplies: broader inventory/dependency review remains deferred. Munitions magazine corrected locally, awaiting in-game confirmation.
- Player balance, statics, Arsenal compatibility, main, markers, and music remain for user-directed review. Avoid incidental overhauls.
- Separate M41 HEAA variant is built and its packaged config verified; in-game acceptance remains pending.
