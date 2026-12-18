# VISR multiplayer and live telemetry checks

Use the full Armory build or .hemttout/standalone/@62nd VISR Preview with TCP and CBA. Restart Arma. For multiplayer, run this version on the server (required to coordinate ready checks), each client and any headless client owning AI. Do not load both copies.

In Addon Options → Client → 62nd STB - VISR, Display defaults to Automatic. Verify that no simulated roster, AI reply settings, test actions or preview keybinds appear, including on a previously configured profile. Set Personal ID to 3–4 ASCII letters or digits (AWB). Otherwise the first four alphanumeric characters of the last name token are used, ignoring trailing bracketed unit tags. Duplicate IDs receive numeric suffixes in seat order. ACE self-interaction → VISR → Show live roster names or the optional Show live roster names key maps visible seats to full names.

## Squad flatline

- In Eden with VISR active, kill a friendly AI in your group. Expect two short pulses followed by a longer lower note and KIA with their name for about three seconds. Verify the roster ID in live views and name alone as an automatic rifleman. Repeat with remote players, server AI, a dead leader and a respawned player in multiplayer.
- Test several deaths within one second. Expect one three-note pattern, up to three lines and an extra count for overflow. Check readability with roster names, ammo and ready checks open.
- Expect silence for other groups, unconsciousness, cardiac arrest while alive, stale telemetry, group departure, deletion and joining after a death. Check wearer unconsciousness, VISR shutdown and Display Off clear notices without replay.
- Under 62nd STB - VISR, Flatline volume defaults to 25%. Zero keeps the text. Disabling Squad flatline suppresses both. Check volume alongside gunfire and speech.

## Boot sequence

In Addon Options → Client → 62nd STB - VISR, verify that the Boot style selector is gone. Rim sweep is the only startup animation. Boot sequence and Shutdown effect are independent, both default on. Power tone volume defaults to 35%, with zero for silent transitions. Diagnostics are cosmetic. Listen for one activation cue per manual start, including immediate toggles and starts with Boot sequence disabled. Check for crackle and a second click. Repeat with volume at zero. If the click remains, compare a spare unbound key with the original binding, then restore both binding and volume.

1. Equip a supported helmet and enable VISR normally. Check that the world and reticle remain visible through the outward scan and that the rim matches the helmet. Unsupported gear should produce no sweep or power tone.
2. With supported gear, cancel the first activation using a second press. Repeat with gear removal, death and map opening. Check that the next attempt still plays.
3. Finish Rim sweep. Compare both recorded cues against exports/VISR-LowLight/MCC-clean.wav. Check for ambient noise and listen for the quieter shutdown tail at 35% volume. TCP should start at 0.825 seconds, when the scan lines are brightest. Highlights continue until 1.65 seconds. Check that the native health and stamina animation appears without a dark gap or double toggle. Test switching off during that overlap as well. Toggle off and check that the shorter power-down sound fades away softly after the 0.25-second inward sweep. Toggle on again immediately during shutdown. The effect should clear and TCP should activate without a new boot.
4. With VISR off, remove and re-equip the same helmet, including a quick re-equip. The next activation should boot once and subsequent toggles should be immediate. Repeat with VISR on before removal, another compatible helmet and a respawn. Changing ordinary glasses should leave a helmet boot intact. For a glasses-based VISR, remove and replace the glasses to rearm it. A valid activation counts even with telemetry or startup disabled. Check automatic helmet removal and Arsenal transitions for unwanted shutdown sounds.
5. Test Shutdown effect off, volume zero, Boot sequence off, remapped controls, custom gear and disabled TCP. Compare ODST, ECH43 and Air Assault on bright terrain, low light and ultrawide. Custom titles without TCP's named outline textures may have no rim highlights.

## Assigning seats

One Arma group, up to eight displayed. The group leader's machine supplies the preferred order, with a local fallback. For fixed mission positions put this in the Eden unit init, changing 5 to a unique integer from 1 through 8.

    this setVariable ["STB_Visr_slot",5,true];

Reapply pins to replacement units on respawn. Pins win, with the first member in group order winning duplicates. Then fill 1 from group leadership, 2 from Medic trait or ACE medic class, 5 from TCP ODST team leader or team leader icon, followed by returning units in their prior seats and remaining units in group order. The fifth occupant acts as assistant even without an explicit TL. A regular occupant in 2 gets no medical display unless pinned as corpsman. Assign pins for predictable results on JIP, replacement units and custom classes. No rank, loadout or Arma group changes.

## Status checks and controls

Use ACE Self Interaction → VISR or Controls → Configure Addons → 62nd STB - VISR. All actions start unbound. In Client Addon Options → 62nd STB - VISR choose Idle readout. Role default shows seats 01–08 for leadership (05–08 in assistant view) and ACE heart rate for corpsmen. Override with slot, nonempty spare count, count / rounds, pulse or callsign only. Automatic riflemen have no persistent roster. Manual views do not grant ready-check authority.

- Ammo check - magazines and Ammo check - magazines / rounds trigger a local six-second readout above the callsigns with a fresh inventory request. Check the roster view before starting a check. Ammo checks require a visible roster and are suppressed during ready checks.
- Start ready check uses server-assigned seats. Slot 1 checks all eight seats and slot 5 checks seats 5–8 only. One 20-second check at a time per Arma group. Only living human players present at launch are invited, including the caller. The denominator includes invited players who cannot receive. AI never count toward the total or send replies. Enable VISR before the request.
- Ready, Stand by and Unable are explicit, changeable answers. A pending player gets two gentle pulses then a dim line. Ready lights the bar in profile color, Stand by uses amber and Unable uses red by default. Unavailable or uninvited members have unlit bars. Medical colors on names are independent. Riflemen see the temporary center prompt and their own bar only.
- A receipt is automatic and never counts as Ready. Stand by and Unable do not count as Ready. Joining late or respawning does not transfer another unit's answer. The ready status is a timed snapshot, not a continuous connection or medical monitor.

## Ready-check test

1. In SP use Automatic as the group leader, activate VISR and start a check. With only AI squadmates, expect 0/1 until you respond. AI should still show telemetry and never answer. Respond Stand by, Ready and Unable in sequence and check bar tints, total, expiry and return to idle. Repeat using bindings without ACE.
2. In MP test with human slots 1, 5, 6 and a second group. Verify 1 reaches all three, 5 reaches only 5 and 6, and 6 cannot initiate even with a manual squad display. Compare names, receipt pulses, delayed or changed responses and timeout on host, dedicated and remote clients. Verify a second concurrent start is blocked.
3. Test visor off before invitation, no response, incapacitation, leaving group, respawn, JIP and a new check after expiry. Confirm no answers from the previous check. Test custom pins on server and clients and compare after changes of leadership.

## Live test

1. Enable TCP VISR as leader of a 62nd Rifle Squad in Eden. Expect squad leader 1, combat life saver 2, team leader 5, and a second rifleman in slot 8 of a newly placed group. Use ACE roster names to check two fireteam columns above the sweep. Repeat to dismiss or wait six seconds for fade-out. Test a duplicate ID. A solo player can use Live - squad lead. Live - assistant lead sees only 5–8 and will be empty in a solo group.
2. Compare two spare rifle magazines of 32 and 7 rounds with a loaded rifle, an empty mag, handgun mags, UGL and loose ammunition. Expect 2 during a quick ammo check and 2 / 39 during a detailed check. Verify the idle readout returns after six seconds. Repack the seven rounds into another partial and verify the empty no longer counts. Test weapon swap and removing the primary. No primary or unknown compatibility shows a dash, zero valid spares shows 0.
3. Active observers request owner reports every two seconds through group-targeted CBA events. Even players with the HUD hidden respond. A missing report expires after six seconds. Test remote players, AI ownership transfer, joining late, changes of leader, leaving the group and respawn. Check that no unrelated group appears.
4. Live corpsman reads ACE heart rate when available. Red means ACE unconscious. Check stale or unavailable data shows a dash. No live deterioration estimate or equipment assessment yet.

The independent overlay uses a 1920×1080 reference anchored at bottom center. Adjust scale and vertical offset in Addon Options. Record the resolution, UI size, values and an uncropped screenshot for fit adjustments. No automatic brightness compensation is implemented.

The generator in tools/visr uses Pillow and HEMTT to regenerate local masks. The checked-in PAAs are sufficient for a normal HEMTT build.

## TRE radio callsigns

Enable **Allow radio speaker names** on the server and **Show radio speaker names** on each listening client under TRE in CBA Addon Options. Both default off. Use live telemetry with two or more players and working TRE TeamSpeak audio.

1. Receive a long call from a visible squadmate. Only their short ID should brighten over 0.18 s, hold steadily, then fade back over 0.30 s. Check a quick re-key and a simultaneous ready check. Watch for a flash of TRE's box at key-up.
2. Try direct speech, another net, muted traffic and a disabled name setting. Expect no highlight. Verify normal telemetry without TRE.
3. Receive two listed speakers on separate radios. Both visible IDs should light. If either is outside the view, keep the TRE box and highlight the visible match. Test assistant lead with someone in slots 1–4. Duplicate full names should leave the box visible without guessing.
4. During a call, switch VISR off, change view, or remove the helmet. TRE's box should return when the callsign disappears. Check a seat change and unconscious tint.

TRE 1.1.1.4 exposes the filtered names through its structured text control. If the box stays visible for a single valid match, inspect ctrlText on tre_sys_core_talkerControl in uiNamespace during reception. Check the channel separator, spaces and multiline representation against fn_radio.sqf after TRE updates.

## Helmet damage

Use the current Armory or standalone VISR, never both. First check normal play without the lab. Equip an ODST helmet and activate VISR. Direct projectile hits to the head should trigger automatically. Test torso, near miss, splash, facewear-only and VISR-off cases for false positives. Check that the effects stop on shutdown, helmet change, unconsciousness, death and respawn. No repairs, permanent impairment or damage audio.

### Eden single-player checks

Add the updated @62nd VISR Impact Lab alongside the current Armory for repeatable tests. Do not use an older lab. This separate addon calls the same functions as normal play.

- Ctrl+Shift+F8 previews light, moderate, follow-up and severe impacts at 1, 3, 4.25 and 7 seconds. No projectiles. Check health and stamina stay together, fragments match the HUD palette and every display returns to its original position. Check updated heading, contacts, ammo, callsigns and TRE highlighting.
- Ctrl+Shift+F9 arms or disarms the projectile test only. Ctrl+Shift+F10 cycles 9 mm, TCP 5x23, 12.7x30, 7.62x51 and 12.7x99 as available. While stationary on foot in an open area, Ctrl+Shift+F11 fires one selected round. This can incapacitate or kill the character. Check the chat selection before firing. A reported contact can still be filtered out by settings.
- Under Addon Options → 62nd STB - VISR → Helmet damage, try Severe only. Only the final demo hit should play. Exclude one system and confirm it stays readable. Disable interrupted recovery and check that a follow-up leaves ongoing recovery alone. Zero both visual sliders for stationary signal loss. Disable the master switch during an outage to check cleanup. Restore defaults afterward.

### Multiplayer and impact coverage

Load current VISR on the shooter, wearer, server and headless clients. Test player and AI shooters, late join, respawn, repeated hits and the same helmet re-equipped. Only the wearer should see effects, once per impact. Check server overrides and personal movement and fragment sliders. Keep the lab disabled.

The shooter host reports direct head selections through [HitPart](https://community.bistudio.com/wiki/Arma_3:_Event_Handlers#HitPart). The wearer scales CfgAmmo hit by impact speed relative to typicalSpeed, capped at the configured value. Thresholds 9 and 15 separate TCP Ball at typical speed (5x23 8.52, 127x30 8.68, 762x51 11.73, 127x99 26.03). Contacts within 25 ms coalesce. Head geometry does not prove shell contact. A stopped round without an ACE event remains unconfirmed. Check medical status independently.
