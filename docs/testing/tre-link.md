# VISR silent orders and TRE radio links

The Armory includes an on-demand diagnostic based on installed TRE 1.1.1.4. HEMTT unpacked the Workshop PBOs into `.hemttout/tre_link`. The first multiplayer run reached the old CUSTOM MODEL guard. The updated signal probe awaits a multiplayer retest.

## Try the 888S prototype

1. Load the refreshed main Armory, TCP, ACE, CBA and TRE on the multiplayer setup. Start with two human players in one Arma group, active TCP VISRs and one personal Beofeng 888S each. Keep the 62nd VISR display on Automatic. Test before anyone uses push-to-talk.
2. With the same 888S preset and channel, stand nearby and use **ACE Self Interaction → VISR → 888S network diagnostics**. The header shows your receiver status. Each row shows a squadmate, distance, direct helmet eligibility and their estimated 888S signal **to you**. Run it from both ends. No speaker-name setting is required.
3. Expect DIRECT within the configured radius (default 100 m, server CBA setting under 62nd STB - VISR, zero disables it). Outside it, expect a dash. The radio result remains independent at both distances. LINK means at or above opening squelch. LOW means below it. A green result estimates propagation and does not guarantee intelligible speech. Check the same path with a spoken control afterward.
4. Retune one 888S, power it down and remove it in separate tests. Expect OTHER NET, POWER OFF and NO 888S respectively. With both 888S radios restored, select a PRC for voice and retest. The 888S should still be measured. Multiple personal 888S radios show MULTIPLE. No specialist net is substituted.
5. Turn off a peer's VISR, change groups, test a rifleman without roster rows and repeat after respawn. Check that the panel closes on local VISR shutdown and no radio clicks, speaker highlights, transmission icons or voice selection changes occur.

Each scan waits up to four seconds and shows a snapshot for nine seconds. Repeat after changing conditions. The screen shows up to eight peers. Filter the scanning client's RPT for `62nd VISR 888S` for all rows. NO REPLY means the squadmate's diagnostic did not answer. UNKNOWN means a reply arrived but the local TRE calculation or radio state did not settle. Neither proves signal loss. A solo scan shows local radio status only.

The diagnostic covers live players, personal plain 888S radios and TRE's default or custom signal calculation. The CBA request/reply exchanges diagnostic state independently of simulated radio range. The 888S remains diagnostic only. TRE's own live reception, interference from simultaneous talkers and voice plugin behavior can differ from the estimate.

### Custom model retest

The December 26 client RPT showed CUSTOM MODEL for ROUR at 39, 166, 190 and 260 m. VISR used to stop whenever `tre_sys_signal_customSignalFunc` was defined. The old log did not identify its value or who set it. FISH's NO REPLY is a separate request/reply issue.

1. Run a scan in solo Eden and another in the original multiplayer mission. Compare the scanning client's `62nd VISR 888S | scan` lines. They show `model=default` or the override type and up to 180 characters of its representation, which may include a source path. Solo scans cannot measure a peer.
2. With two players on the same channel, check LINK or LOW and dBm before voice, then retune one radio and expect OTHER NET. Restore the channel and repeat beyond 100 m. Save both model and result lines from each client.
3. BAD MODEL means the override was not code. MODEL CHANGED means the hook changed mid-scan. BAD SAMPLE means an invalid signal pair. Unresolved placeholder readings time out as UNKNOWN. A custom function controls its own caching, so compare with actual voice.

**Verdict.** A receiving client can ask TRE to estimate a one-way radio path without either player pressing push-to-talk. There is no public end-to-end reachability query in the inspected API. Successful voice reception and delivery of a VISR message are separate outcomes.

## 62nd radio assignments

| TRE radio | Unit use | Receiver opening threshold in dBm |
| --- | --- | --- |
| Beofeng 888S (`ACRE_BF888S`) | Within each squad, one channel per squad | -123 + channel squelch |
| PRC-148 | Corpsman | -123 + channel squelch |
| PRC-152 | Platoon comms | -116 + channel squelch |
| PRC-117F | JTAC/RTO | -118 + channel squelch |

Assignments are user-provided. Thresholds come from each installed model's `radio/fnc_handleMultipleTransmissions.sqf`. The 888S checks modulation and, for plain FM/NB, receive tone compatibility. The PRC-343 below is a comparison only.

Proposed multi-radio test after the single-radio baseline. Start with two 888S radios. Give one player a second radio and select it for voice. Verify the 888S path independently. Then power down the 888S outside helmet range and verify that an unrelated working net cannot silently carry the order. Keep recipient permissions separate from radio ownership. Cross-squad order distribution and specialist forwarding remain undecided.

Proposed squad isolation test. Put two squads on separate 888S channels inside direct helmet range. Only the addressed squad should receive its order. Repeat outside direct range, then deliberately tune a member of the other squad to the sender's channel. Check that a radio match alone does not grant squad membership. Retune an intended recipient away from the squad channel and verify loss of the extended link.

## Source trace

Paths below are relative to the unpacked addons. The internal functions may change with TRE updates.

1. Each client can obtain its own unique radio IDs via `tre_api_fnc_getCurrentRadioList` and its selected ID via `tre_api_fnc_getCurrentRadio`. For a first test use one personal radio each. Share the sender's selected ID with the intended receiver via mission data. TRE synchronizes radio state and object ownership independently of speech (see `sys_data/fnc_serverPropDataEvent.sqf` and `sys_server/fnc_masterIdTracker.sqf`). Verify remote initialization before first speech. Check power on both ends. The public power query returns -1 for invalid state.
2. `sys_core/fnc_processRadioSpeaker.sqf` requires a speaking radio. Skip that entry point. Its helper `tre_sys_modes_fnc_checkAvailability` accepts transmitter and receiver ID lists independently. Read the nested matches, since an unmatched transmitter still has a row. In `sys_modes/fnc_sc_muting.sqf`, single-channel radios must match mode and TX-to-RX frequency. The helper checks receiver power only.
3. Check radio-specific restrictions separately. See `sys_prc152/radio/fnc_handleMultipleTransmissions.sqf` for modulation, encryption settings, traffic rate and tone rules. Its opening threshold is -116 dBm plus channel squelch. The PRC-343 uses -100 dBm and passes the interference setting as the mute-when-closed flag. A universal quality cutoff would disagree with TRE. Check sender and receiver eligibility locally. Rack access, underwater restrictions, half-duplex use and external radios complicate those checks.
4. For single-channel modes, `sys_modes/fnc_sc_speaking.sqf` reads TX frequency and power and calls `tre_sys_signal_fnc_getSignal` with frequency, power in mW, **RX ID then TX ID**. This path doesn't key a mic. The wrapper applies jamming after the default or mission-defined signal calculation. The default uses antenna pairs, terrain and receiver sensitivity. Avoid calling `handleMultipleTransmissions` or `updateReception` as probes. They change reception state and can play sounds.
5. `sys_signal/fnc_getSignalCore.sqf` starts asynchronous work and returns the last completed pair result. The initial value [0, -992] means unknown. The cache key contains TX and RX IDs, with no frequency, power or timestamp. For the default model, observe the pending count in `fnc_getSignalCacheEntry.sqf` (TX first). Drain prior work, request a fresh round, wait for `fnc_handleSignalReturn.sqf` to finish, then apply jamming to the completed pair. Recheck settings and ownership before accepting. Never edit TRE's cache. A timeout, missing antenna or uncertain freshness should yield unknown.

6. For custom code, call TRE's wrapper for the final quality and dBm pair, including jamming. If the first call starts an antenna round, discard that result, wait for completion and call the wrapper again. For the default path, apply jamming directly to the completed cache pair to avoid starting another round.

## Two-player test plan

Use two fresh clients outside the default 100 m helmet range. Log the first sample before anyone speaks. The following local debug-console expressions illustrate the internal calls for two initialized, powered single-channel radios. Replace the placeholder with the sender's actual ID obtained on their client. This is a diagnostic sample, not a delivery decision.

```sqf
private _tx = "REPLACE_WITH_SENDER_RADIO_ID";
private _rx = [] call tre_api_fnc_getCurrentRadio;
private _pairs = [[_tx], [_rx], false] call tre_sys_modes_fnc_checkAvailability;
if (((_pairs select 0) select 1) isEqualTo []) exitWith { "No mode/frequency match" };
private _sample = [objNull, _tx, player, _rx] call tre_sys_modes_fnc_sc_speaking;
[_pairs, _sample select 2, _sample select 3]
```

The inspected single-channel helper ignores both object arguments. Repeat after the calculation completes. Compare quality and dBm in both directions. Confirm no transmit icon, click, talker highlight or change to normal voice operation. Then compare with a separate spoken control.

| Change | What to verify |
| --- | --- |
| Retune one radio, then restore it | No match while split. Discard old signal samples after retuning. |
| Switch off TX, then RX | Reject either powered-off endpoint even if frequency still matches. |
| Change PRC-152 receive tone | A mode match alone must not authorize delivery when the tone is incompatible. |
| Move behind terrain or enable a TRE jammer | Compare fresh samples with the spoken control. |
| Change TX power on one side | Check the reverse path independently for acknowledgements. |
| Drop a radio or reconnect | Old IDs must not authorize a new message. |
| Return inside direct range with radios off | Test [direct helmet delivery](visr-orders.md#direct-helmet-delivery) independently. |

For VISR, probe on demand outside direct range. Keep unknown separate from confirmed failure. Track actual receipt separately from a player's manual acknowledgement. Test countdown and abort delivery under link loss before relying on them.
