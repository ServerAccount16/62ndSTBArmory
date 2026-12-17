# VISR telemetry live pass 3

Use the full Armory build or .hemttout/standalone/@62nd VISR Preview with TCP and CBA. Restart Arma. For multiplayer, run this version on the server (required to coordinate ready checks), each client and any headless client owning AI. Do not load both copies.

In Addon Options → Client → 62nd STB - VISR, Display defaults to Automatic. Old preview roles are ignored unless you choose Simulated preview. Set Personal ID to 3–4 ASCII letters or digits (AWB). Otherwise the first four alphanumeric characters of the last name token are used, ignoring trailing bracketed unit tags. Duplicate IDs receive numeric suffixes in seat order. ACE self-interaction → VISR → Show live roster names or the optional Show live roster names key maps visible seats to full names.

## Boot sequence

In Addon Options → Client → 62nd STB - VISR, verify that the Boot style selector is gone. Rim sweep is the only startup animation. Boot sequence and Shutdown effect are independent, both default on. Power tone volume defaults to 35%, with zero for silent transitions. Diagnostics are cosmetic. Listen for one activation cue per manual start, including immediate toggles and starts with Boot sequence disabled. Check for crackle and a second click. Repeat with volume at zero. If the click remains, compare a spare unbound key with the original binding, then restore both binding and volume.

1. Bind **Preview boot sequence** under Configure Addons keybinds. With VISR off, verify the world remains visible and the reticle stays clear. Check outward scan lines, matching helmet outlines, operator ID and cycling diagnostics, then a half-second hold and inward sweep. With unsupported gear the preview uses the ODST outline. Verify no live TCP activation and no consumption of first boot.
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
- Start ready check uses server-assigned seats. Slot 1 checks all eight seats and slot 5 checks seats 5–8 only. One 20-second check at a time per Arma group. Only living human players present at launch are invited, including the caller. The denominator includes invited players who cannot receive. AI never supply acknowledgments with the test setting off. Enable VISR in live mode before the request.
- Ready, Stand by and Unable are explicit, changeable answers. A pending player gets two gentle pulses then a dim line. Ready lights the bar in profile color, Stand by uses amber and Unable uses red by default. Unavailable or uninvited members have unlit bars. Medical colors on names are independent. Riflemen see the temporary center prompt and their own bar only.
- A receipt is automatic and never counts as Ready. Stand by and Unable do not count as Ready. Joining late or respawning does not transfer another unit's answer. The ready status is a timed snapshot, not a continuous connection or medical monitor.

## Solo AI ready-check test

Use live Automatic with TCP VISR on. Lead a fresh Rifle Squad in Eden. In Client Addon Options → 62nd STB - VISR → AI ready-check test select All ready or Mixed replies before starting a normal ready check. AI TEST identifies a simulated check. Only the sole player in a group can include AI. Server and client need the same build. The default Off retains human-only checks.

- All ready. Seven healthy AI should answer from 3 to 8.1 seconds. Respond manually to reach 8/8.
- Mixed replies. AI in roster order cycle Ready, Stand by, Unable, silent. In a full squad expect slots 2 and 6 ready, 3 and 7 standby, 4 and 8 unable, 5 pending. Slot 5 as caller checks only slots 5–8.
- Repeat with Off, then a second human present. Neither check should add AI. Test a casualty or unit leaving before its delayed answer. This exercises the live HUD and response tally, not remote player delivery.

## Ready-check test

1. With AI testing off, in SP use Automatic as the group leader, activate VISR and start a check. Expect 0/1 with AI. Respond Stand by, Ready and Unable in sequence and check bar tints, total, expiry and return to idle. Repeat using bindings without ACE.
2. In MP test with human slots 1, 5, 6 and a second group. Verify 1 reaches all three, 5 reaches only 5 and 6, and 6 cannot initiate even with a manual squad display. Compare names, receipt pulses, delayed or changed responses and timeout on host, dedicated and remote clients. Verify a second concurrent start is blocked.
3. Test visor off before invitation, no response, incapacitation, leaving group, respawn, JIP and a new check after expiry. Confirm no answers from the previous check. Test custom pins on server and clients and compare after changes of leadership.

## Live test

1. Enable TCP VISR as leader of a 62nd Rifle Squad in Eden. Expect squad leader 1, combat life saver 2, team leader 5, and a second rifleman in slot 8 of a newly placed group. Use ACE roster names to check two fireteam columns above the sweep. Repeat to dismiss or wait six seconds for fade-out. Test a duplicate ID. A solo player can use Live - squad lead. Live - assistant lead sees only 5–8 and will be empty in a solo group.
2. Compare two spare rifle magazines of 32 and 7 rounds with a loaded rifle, an empty mag, handgun mags, UGL and loose ammunition. Expect 2 during a quick ammo check and 2 / 39 during a detailed check. Verify the idle readout returns after six seconds. Repack the seven rounds into another partial and verify the empty no longer counts. Test weapon swap and removing the primary. No primary or unknown compatibility shows a dash, zero valid spares shows 0.
3. Active observers request owner reports every two seconds through group-targeted CBA events. Even players with the HUD hidden respond. A missing report expires after six seconds. Test remote players, AI ownership transfer, joining late, changes of leader, leaving the group and respawn. Check that no unrelated group appears.
4. Live corpsman reads ACE heart rate when available. Red means ACE unconscious. Check stale or unavailable data shows a dash. No live deterioration estimate or equipment assessment yet. Preview actions should not run in live mode.

## Simulated preview only

Choose Display → Simulated preview first. All readings below are artificial.
1. In a VR or Arsenal test mission, equip the TCP ODST helmet used in the reference screenshots. Close Arsenal.
2. Under Addon Options → Client → **62nd STB - VISR**, change **Simulated roster** from **Off** to **Squad lead**. Enable TCP VISR normally. All readings are canned test data. Return Display to Automatic after testing.
3. Check eight horizontal names, 1 and 5 chevrons, separate curved fireteam lines, and two 1.35-second pulses on the individual bars. Simulated replies brighten in sequence except RAY. Bars return to idle at 10 seconds.
4. Choose **Assistant lead** for four entries with nonempty spare count / rounds in spares. Look for a 28 reference-pixel gap between the flat inner ends. Only the outer ends turn up. **Corpsman** shows pulse. **Rifleman** shows a single temporary bar only.
5. Replay with ACE self-interaction → **VISR - Test ready check** or assign **Replay simulated ready check** under Configure Addons in Controls. Switching role or toggling the visor also replays the sequence. No interaction sends a network request.
6. Compare standard and low light, wide and narrow aspect ratios, and interface sizes. Normal color uses profile IGUI text RGBA. NASH and RAY use the two editable warning colors. Test map, helmet removal, respawn and visor off. Check alignment against the bottom visor edge and any overlap with the weapon panel or motion tracker.

The independent overlay uses a 1920×1080 reference anchored at bottom center. Adjust scale and vertical offset in Addon Options. Record the resolution, UI size, values and an uncropped screenshot for fit adjustments. Search the RPT for `62nd VISR:`. No automatic brightness compensation is implemented.

The generator in tools/visr uses Pillow and HEMTT to regenerate local masks. The checked-in PAAs are sufficient for a normal HEMTT build.

## TRE radio callsigns

Enable **Allow radio speaker names** on the server and **Show radio speaker names** on each listening client under TRE in CBA Addon Options. Both default off. Use live telemetry with two or more players and working TRE TeamSpeak audio.

1. Receive a long call from a visible squadmate. Only their short ID should brighten over 0.18 s, hold steadily, then fade back over 0.30 s. Check a quick re-key and a simultaneous ready check. Watch for a flash of TRE's box at key-up.
2. Try direct speech, another net, muted traffic and a disabled name setting. Expect no highlight. Verify normal telemetry without TRE.
3. Receive two listed speakers on separate radios. Both visible IDs should light. If either is outside the view, keep the TRE box and highlight the visible match. Test assistant lead with someone in slots 1–4. Duplicate full names should leave the box visible without guessing.
4. During a call, switch VISR off, change view, or remove the helmet. TRE's box should return when the callsign disappears. Check a seat change and unconscious tint.

TRE 1.1.1.4 exposes the filtered names through its structured text control. If the box stays visible for a single valid match, inspect ctrlText on tre_sys_core_talkerControl in uiNamespace during reception. Check the channel separator, spaces and multiline representation against fn_radio.sqf after TRE updates.
