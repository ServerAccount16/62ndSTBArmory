# VISR orders, tactical signals and command controls

Load the main Armory with its normal TCP, ACE, CBA and TRE dependencies. Solo Eden still supports local checks. Multiplayer adds short-range delivery without a radio. The 888S remains diagnostic only.

## Direct helmet delivery

Load the same main Armory build and dependencies on the host or dedicated server and all clients. Use two human players in one Arma group with TCP VISR active and the 62nd display enabled. Leave radios off. Under **62nd STB - VISR → Direct helmet range (m)** the server setting defaults to 100 m and can only be lowered. Zero disables the direct path. The check uses 3D distance, including the boundary, without line of sight. No AI recipients, relays, radio fallback or join-in-progress replay.

Each packet checks range when sent, routed and received. The server validates the sender's network owner, current group, order permissions and selected audience. Receiving clients check their own active helmet, consciousness and comms faults. The two remote functions are STB_Link_fnc_route on the server and STB_Link_fnc_receive on recipients, including a player host. Check mission remote execution restrictions and RPT logs if a recipient never receives anything.

### Range and ROE retest

Install the same updated command PBO everywhere. The packet format changed. The first multiplayer pass reported fresh delivery beyond 150 m despite the diagnostic showing 100 m configured and no direct link at 166 and 190 m.

1. Keep both players stationary. With radios off and the receiver individually targeted, issue a different order and signal at each of 99, 100, 101, 150, 166 and 200 m. Measure player separation, not distance to the marker. Expect new deliveries only at or below 100 m. Reverse the sender and recipient for signals.
2. Filter the sender, server and receiver RPTs for `62nd VISR DIRECT`. Match sender network ID and sequence number across TX, SERVER and RX. PASS is a range check. DISPLAY records a new order or signal on the receiving client. Live is local 3D separation. Sent uses the sender's position at transmission. A block stops the packet before the next hop.
3. Set Hold Fire at 50 m. Wait 15 seconds and verify the compact badge stays without expanding again. Walk out of range and back. The old badge should disappear and stay gone. Reissue, refresh the receiving HUD and verify the same behavior.
4. Block the receiving helmet's link while the leader clears ROE. Allow 12 seconds from the last renewal. The badge should expire even if the clear was missed. Confirm a new ROE appears after recovery and Clear ROE still works immediately while connected.

### Multiplayer acceptance checks

1. At 50 m have the leader target only the second player and place Move. Check the receiver's notification, issuer, marker, history and recall. The sender should see a hollow circle before any manual response and ACK 0/1. Reply Acknowledge, In Position, Stand By and Unable. Verify changed answers replace the previous one. Repeat with the host as recipient and on a dedicated server.
2. Try fresh orders at 99, 100 and 101 m on level ground. Check distance with the diagnostic or the Arma distance command. Test another group at 5 m and an unaddressed teammate. No one should get an out-of-range or cross-group order. Returning inside range should not replay a missed packet.
3. Receive an order, move outside range and attempt to reply. Expect a failed-send notice. Return while the order is active and retry. Try VISR off, unconsciousness, a squad telemetry fault and a critical overlap. Absence of a receipt is unconfirmed delivery. A local reply is a send attempt and the issuer's roster is the check for arrival.
4. Test Team B, individual and specialist assignments, then change leadership. Start a two-stage sequence for different targets. Check the old stage closes and replies never cross stages. The draft stays on the issuer. Remote stages renew every 8 seconds only for their original audience and expire after 25 seconds without renewal. A linked countdown can extend that deadline. Ordinary orders retain their original expiry if a cancellation is missed.
5. Test a five-second linked countdown and an independent timer. Verify the same deadline, issuer abort and no late EXECUTE. Walk the recipient out of range mid-countdown. Expect a local abort. Test losing the sender's link separately. An abort that cannot be transmitted may leave a receiver counting down. Reissue ROE after losing contact or refreshing the HUD.
6. Send signals from a rifleman. Confirm nearby squadmates see the report, including an issuer-position snapshot for personal requests and Regroup. Test aircraft direction, Clear signals, moving the issuer and switching groups. A clear from another player must not erase your unrelated signals. Test a late join and a respawn for stale receipts.

## Expanded tactical signals

Use **ACE Self Interaction → VISR → Tactical Signals**. Everyone with an active dismounted VISR can use these shortcuts. Reports go to nearby squadmates. They have no targeting permissions, replies, Command Log entries or automatic gameplay effects.

| Menu | Signal | Duration | Placement |
|---|---|---|---|
| Tactical Signals | Cease Movement | 10 s | Immediate at issuer |
| Tactical Signals | Ready to Breach | 15 s | Immediate at issuer |
| Threats | Enemy Infantry | 15 s | Fixed point |
| Threats | Enemy Vehicle | 15 s | Fixed point |
| Threats | Enemy Aircraft | 10 s | Direction only, including open sky |
| Threats | Suspected Explosives | 30 s | Fixed point |
| Support | Landing Zone | 60 s | Fixed LZ |
| Support | Casualty Collection Point | 60 s | Fixed CCP |
| Support | Resupply Requested | 30 s | Immediate at issuer |
| Support | Extraction Requested | 30 s | Immediate at issuer |

### Solo Eden checks

1. With a linked countdown on Breach, select Cease Movement then Ready to Breach. The newer cue replaces the earlier one. Check that neither triggers movement, a ready check, an acknowledgement or a sequence advance.
2. Place generic contact, infantry and vehicle reports near one another. Use Area Clear within 25 m of each. Verify nearby ground reports disappear while Danger, Suspected Explosives, Enemy Aircraft, LZ and CCP survive. Test a new ground report near an old clear marker.
3. Point Enemy Aircraft into open sky. Check that the preview and marker show a bearing without range. Turn and move. The reported direction should stay fixed. Check compass loss hides the bearing. Repeat with right-click and Escape to cancel. Other positional signals still require a surface.
4. Request a corpsman and resupply, then extraction. Extraction replaces resupply and leaves the medical request in place. Place LZ and CCP together and check the two labels, edge guidance and overlapping reports at minimum and maximum HUD scale.
5. Use Clear signals and check that the active order, countdown, reply and history survive. Repeat the input safety checks below for the new pointer actions.

## Command Log and recall

Issue an order, then open **ACE Self Interaction → VISR → Command Log → Show last orders**. The transparent readout runs for eight seconds. Choose Hide log to dismiss early. ACE may collapse a single available action. The five newest issued orders appear first, with in-game time, issuer ID, order and stage, target, status and your latest reply. A dash means no reply. Each sequence stage enters the log on activation. Signals, drafts and countdowns do not consume rows.

| Status | Meaning |
|---|---|
| ACTIVE | The order can still be recalled. |
| COMPLETED | The issuer advanced or finished this sequence stage. |
| CANCELLED | The issuer cleared the order or cancelled the sequence. |
| REPLACED | A new order superseded the active one. |
| EXPIRED | The order reached its deadline. |
| INTERRUPTED | The wearer lost active VISR, changed gear or left the group. |

1. Place Move, acknowledge it, link a countdown and choose **Command Log → Recall Move**. Check the order notification returns for up to three seconds, including updated range and bearing. Verify the countdown, response, arrival state, expiry and log count stay unchanged. Change your response to Complete. Expect ACTIVE and DONE in separate columns.
2. Advance a two-stage sequence, then finish it. Try clearing, replacing and letting an order expire. Check the status column, confirm that archived orders cannot be recalled and verify a sixth order removes only the oldest entry.
3. Trigger a temporary tactical link outage. The local history should remain available unless the display blacks out. Recall should be blocked during the outage. After recovery, recall the still-active order. Toggle VISR power and verify the former objective remains in history as INTERRUPTED without restoring its marker.
4. Check the readout with the map, countdown, nearby markers and ROE. The history belongs to this player unit and group. A replacement unit starts without the previous unit's records. No entries are sent to other players.

## Roster acknowledgements

The issuer's leadership roster shows one icon above each targeted callsign. The icon follows the original unit across seat changes. Automatic mode gives an acting squad lead the full roster during their order. Team leads see their four seats. The target list is fixed when the order or stage starts.

| Symbol | Meaning |
|---|---|
| ○ | Receipt confirmed, awaiting a manual response |
| ✓ | Acknowledged |
| ◇ | In Position |
| … | Stand By |
| ✓✓ | Complete |
| ! | Unable |
| × | Recipient lost through death, disconnect, group departure, local dismissal or moving beyond range while pending. Only visible while the unit still occupies a seat. |
| – | Delivery unconfirmed. All other human targets currently start here. |

ACK below the marker counts current Acknowledge, In Position and Complete answers over the original number targeted. Stand By and Unable do not count toward ACK. POS and DONE are subsets of ACK. A tactical link outage temporarily replaces the tally with an offline message. A dash does not diagnose radio loss.

1. In Eden, use an automatic solo leader with a squad Move order. Expect ○ and ACK 0/1. Try all five replies, including changing Complete to Unable. Verify the count falls back to zero. Try Regroup and directional Observe with the off-screen arrow.
2. Check both callsign-only and detailed readouts. Open names, ammo and a ready check in turn. Badges should yield and return afterward. Confirm the leadership chevron and radio glow remain visible. Test a squad telemetry outage and recovery.
3. Clear or replace the order and advance a sequence. Confirm each new stage starts fresh. When other human players are available, target a different player and try a local reply. It must not count for the absent recipient. Check that non-targets, AI, duplicate callsigns and replacement occupants never receive another unit's status.

## Targeting and command authority

Use **ACE Self Interaction → VISR → Command → Target**. The label shows the current target and command role. The selection persists for subsequent orders and independent countdowns. A linked countdown follows its order. ROE applies to the whole squad and only the current squad lead can set it. Target counts represent living human occupants of the eight VISR seats, including the issuer where applicable. They say nothing about receipt or radio connectivity. The issuer sees a local marker and can respond in multiplayer only when included.

| VISR position | Available commands |
|---|---|
| Seat 1 or acting squad lead | Squad, Team A (1–4), Team B (5–8), specialists and individuals |
| Seat 5 while seat 1 commands | Team B and its specialists and individuals |
| Other members | Tactical signals and responses. Existing ready checks retain their own rules. |

The first living, conscious human in seat order **1, 5, 3, 4, 6, 7, 8, 2** takes squad command. Seat 2 is last to keep the usual corpsman free. Recovery restores priority. This follows [VISR roster assignments](visr.md), including mission pins, without changing Arma leadership. Manual HUD roles grant no permissions. Temporary link failure blocks new commands locally without transferring authority. Acting leaders do not inherit another player's local draft.

Corpsmen use the Medic trait, ACE medic class or explicit VISR seat 2 pin. JTAC / RTO uses the words JTAC or RTO in the slot description. To explicitly include a specialist in Eden, use `this setVariable ["STB_Link_rto",true,true];` in the unit init. Set false to exclude. Reapply flags to replacement units. Radio inventory does not determine role.

### Checks

1. Solo in Eden, open Target. Try Squad, Team A and your own seat. Empty teams and specialist roles are omitted. Enable the RTO flag on yourself to test the specialist option. Place Move, change target and link a countdown. Check the original target stays on the marker and timer.
2. Queue Move for Squad, then Hold for Team A. Switch to your own seat, open Sequence → Review stages → Hold and select Assign to your seat. Start and advance. During playback Assign to changes only the upcoming stage.
3. With human players later, pin seats 1, 2, 3, 5 and 6. Verify seat 5 cannot target seats 1–4 or set ROE. Incapacitate 1, then 5, then revive in reverse. Check authority returns, manual display overrides do not grant command and ordinary members retain signals. Compare seats across clients.
4. Have an individual leave or respawn between clicks or before Next. Confirm the old order survives, the replacement does not inherit an individual target and the issuer can reassign the stage. Team and specialist membership is resolved again on activation. Changing group clears the local plan and active orders. Repeat on the server and clients.

## Multi-stage orders

Use **ACE Self Interaction → VISR → Command → Sequence**. In a fresh draft ACE may collapse the single Add stage action. Each draft accepts up to eight orders, including repeated orders. Queueing a stage leaves the current order untouched. The queue is local to the wearer and helmet.

1. Use **Add stage** to designate Move, Stack Up, Breach and Hold in that order. Use the normal facing selector for Breach and Hold. Cancel midway through a designation and check the draft count stays unchanged. Regroup uses the wearer when activated.
2. Under **Review stages**, choose Breach → Countdown → 5 seconds. Try Move earlier and Move later. Verify the timer moves with the stage. Remove an unwanted stage. The custom duration comes from the existing countdown setting. No countdown is the default.
3. Choose **Start**. Look for 1/4 on Move and no future objective markers. Wait past Move's ordinary lifetime. Arrive and report In Position, then Complete. The stage should remain until you choose **Sequence → Next**. Check Stack Up starts with a fresh response and the planned facing survives on Breach.
4. Advance to Breach. Check for the linked five-second countdown. Next should ask you to wait or abort. Abort stops the timer and leaves Breach active. Repeat allowing EXECUTE, then advance to Hold and choose **Finish sequence**. No remaining order marker should be visible.
5. Check that tactical signals and ROE survive advancing, cancelling and finishing. Discard draft should leave an unrelated active order intact. Cancel sequence, Clear order or confirming a standalone order ends a running sequence. Cancelling a standalone designation should leave it intact. Independent countdowns block Start and Next until aborted or elapsed.
6. Test communications failure, helmet removal, unconsciousness and respawn during drafting and playback. Temporary link faults should block edits and advances without losing the plan. Losing the active VISR or changing wearer, helmet or goggles should clear it. Repeat the input safety checks below when adding stages.

## Directional orders and navigation

1. Choose **VISR → Command → Hold**. Left-click the position and release. The cursor recenters. Treat the icon as the center of a top-down compass with camera-forward at the top. Move right for 90 degrees clockwise, down for behind, or left for 90 degrees counterclockwise. Left-click again to confirm. A click inside the center dead zone should do nothing. The second click needs no surface.
2. Repeat with Observe, Suppress, Breach and Fall Back. Observe has smaller boundary chevrons 30 degrees either side of the center. Turn in place. DIR should stay fixed while the chevrons rotate with your view. BRG is the bearing to the point. The off-screen arrow always leads to the point. Move, Stack Up and positional signals retain one-click placement.
3. Start another order and cancel with right-click or Escape at each stage. The old marker, response and linked timer should survive. Check the shot counter below. A targeting or communications fault should discard both pending inputs. Compass failure should suppress numeric navigation and committed direction cues. Check recovery before expiry.
4. Place Move well ahead. Turn across north and compare the small order icon beneath the TCP compass with the point bearing. Check ODST, ECH43 and glasses with ROE active. Compare nearby and distant icons with **62nd STB - VISR → Silent orders → Scale order icons by distance** on and off. At a different floor check UP or DN beside range.
5. Approach Move on foot. Within 5 m horizontally and 2 m vertically, expect one pulse and an In Position reminder. The reminder shares space with incoming notices and confirmations. A response still requires ACE. Try leaving and returning, standing one floor below, and answering Complete before arrival. Replacing Move should reset arrival.

## Incoming orders and acknowledgements

Solo preview uses your own order and VISR ID as the incoming message. No network delivery or simulated squad answers. Try these checks in Eden.

1. Confirm Move. Check for a three-second INCOMING ORDER with your ID, order, bearing and range below the reticle. Regroup omits navigation data. Cancel a designation and check that nothing new appears.
2. Open ACE Self Interaction → VISR → Respond to Move. Select Acknowledge. Expect MY RESPONSE for two seconds and the ACK tally beneath the marker. Reopen and check the current selection. Try Stand By (WAIT), In Position (POS), Complete (DONE) and Unable (UNABLE). Repeating the same answer should be silent.
3. Start a linked countdown. Change your answer and place Danger. The timer, original order and answer should survive. Complete leaves the timer running. Replace Move with another Move and check the new order starts unanswered. Clear or let it expire and verify Respond disappears. Repeat with helmet removal.
4. Check a squad telemetry outage blocks changes and preserves the last answer. Compass failure should hide bearing and range. Open the map for several seconds during a cue and check it does not replay. Verify the transparent labels at your usual scale and IGUI colors alongside ROE, countdown and ready checks.

## Helmet damage

Turn off **Lasting subsystem faults** for the short outages below. Use the [systems and jammer checklist](visr.md#systems-reboot-and-degraded-mode) for the longer faults.

Under **CBA Addon Options → 62nd STB - VISR → Helmet damage**, enable both helmet effects and **Disrupt tactical commands**. The latter defaults on. It can be switched off independently. The existing [helmet damage controls](visr.md#helmet-damage) select the affected systems, hit severity, duration and interruption rules. Facewear-only VISR is exempt.

| Existing affected system | Command behavior |
| --- | --- |
| Weapon information | Targeting glyph flickers. Moderate or severe faults block positional orders and reports. Regroup and personal requests still work with an intact link. |
| Compass | Moderate or severe faults hide distance, bearing and off-screen arrows. On-screen marker names remain. |
| Motion tracker | Marker icons, dots and labels follow tracker interference. |
| Health and stamina | ROE follows health bar movement and fade. |
| Squad telemetry | Regroup and personal requests flicker. Moderate or severe faults block issuing or clearing orders, signals and ROE, starting timers, ready-check traffic and local 888S scans. A peer scanning during the outage sees VISR FAULT. |
| Severe targeting and squad faults together | Command overlays go dark until one recovers. Existing markers keep their expiry times. Remote ROE can time out during a prolonged outage. Abrupt loss of the helmet or VISR power still clears transient state. |

**Abort countdown** stays available. An existing countdown uses its original deadline. If it ends during a blackout, EXECUTE is discarded. A blocked action gives a short diagnostic. No failed action is queued for retransmission. TRE voice, actual weapon function and medical damage are unchanged.

### Solo Eden checks

With an active TCP helmet and a marker and ROE already set, run this in the debug console with Local Exec and resume play. It directly calls the existing visual impact handler after five seconds. No projectile, AI or separate test addon is needed.

```sqf
[{[3] call STB_Visr_fnc_damageHit}, [], 5] call CBA_fnc_waitAndExecute;
```

1. Use severity 3 with all systems enabled. Expect a temporary blackout, independent recovery and the original ROE and any unexpired markers. Repeat with **Disrupt tactical commands** off and compare. Restore it afterward.
2. With only Weapon information enabled under affected systems, open Move and hold a valid left click across the impact. The pending point must be discarded. Release and confirm again after recovery, or cancel with right click during the outage. Check the shot counter below. Repeat with only Compass to verify NAV OFFLINE without losing point selection.
3. Try only Squad telemetry on a rifleman without roster bars. Check Need Corpsman and a new countdown during the fault, then retry after recovery. Check that a ready-check request or reply is blocked using ACE and the keybind. Test remote delivery separately with players.
4. Restore all systems. With no existing countdown, run the snippet below to put a deadline inside a severe outage. Expect no delayed EXECUTE. Repeat with ten seconds instead of three and expect the remaining time after recovery. Check Abort separately.

```sqf
[{[3, false] call STB_Link_fnc_countdown}, [], 2] call CBA_fnc_waitAndExecute;
[{[3] call STB_Visr_fnc_damageHit}, [], 4] call CBA_fnc_waitAndExecute;
```

## ROE and countdowns

Open **ACE Self Interaction → VISR → Command** with VISR active. Nearby players can receive these advisory controls. AI and weapons remain unchanged.

**Rules of Engagement** starts unset. Choose Weapons Free (FREE), Weapons Tight (TIGHT), Return Fire Only (RFO) or Hold Fire (HOLD). The readout centered beneath TCP's health bar shows the full name for three seconds, then the short code at the same position. It hides while the 888S diagnostic is open. The current selection is marked in ACE. Clear ROE removes the badge. A VISR power cycle, TCP health display replacement, wearer or gear change resets the advisory. Remote badges clear on range loss or after 12 seconds without a matching renewal.

**Countdown** starts an independent 3, 5, 10 or 30 second timer. Custom defaults to 15 seconds. Set 1–120 seconds under CBA Addon Options → 62nd STB - VISR → Custom countdown (seconds). The digits enlarge for the last three seconds, followed by EXECUTE for two seconds. **VISR → Abort countdown** or **Command → Abort countdown** replaces a running countdown with ABORT using the HUD error tint.

For an order-linked timer, place an order, then choose **Command → Countdown → For Breach** (the name follows the active order) and a duration. The marker stays through execution. Clearing or replacing the order aborts its timer. Manual abort restores the original marker expiry. Reports and requests leave the timer alone.

### Eden acceptance checks

1. Switch between all four ROE states. Compare the badge below the health bar on ODST, ECH43 and glasses layouts. Check Return Fire Only with Regroup and a high marker. Confirm Hold Fire permits firing and the badge is transparent, uses the HUD tint and clears on a VISR power cycle. Reapply it, select Clear ROE and check the badge disappears.
2. Run an independent countdown, replace a marker and verify the countdown continues. Abort during the last three seconds. Wait beyond the original deadline and check that EXECUTE never appears.
3. Place Breach and link a 5 second countdown. Check the heading, digits, EXECUTE and fade. Repeat with a 30 second timer on Suppress (20 second base lifetime). Verify clearing the order aborts the linked timer. Test Regroup, Need Corpsman and a target near the digits at multiple VISR scales.
4. Test both custom duration limits. Check shutdown, headgear changes, unconsciousness and respawn cancel timers. The map hides the timer while time advances. If it finishes while hidden it should not replay. Server time drives shared deadlines. Multiplayer delivery and synchronized display remain untested.

## Eden controls

Choose **ACE Self Interaction → VISR → Command** for orders or **VISR → Tactical Signals** for reports and requests. Regroup, assistance requests, support requests and the two immediate cues show icons with seconds remaining at the issuer. For positional actions, face the area first and wait for mouse instructions. The transparent dialog takes over aiming and movement while the simulation continues. Pick a surface or use [Enemy Aircraft](#expanded-tactical-signals) for a direction.

| Order | Marker | Lifetime | Try it on |
| --- | --- | --- | --- |
| Move | Diamond | 60 s | Ground across a street |
| Hold | Box with pause bars | 60 s | A defensive position |
| Regroup | Converging arrows | 45 s | Yourself while moving |
| Observe | Eye | 30 s | A window frame |
| Suppress | Crosshair | 20 s | A distant wall |
| Stack Up | Three chevrons | 30 s | The wall beside a door |
| Breach | Doorway | 30 s | A closed door or jamb |
| Fall Back | Reverse chevrons | 45 s | A covered withdrawal point |

| Tactical signal | Marker | Lifetime | Behavior |
| --- | --- | --- | --- |
| Enemy Contact | Triangle with chevron | 15 s | Marks the reported position without tracking a target |
| Danger | Warning triangle | 10 s | Separate hazard marker |
| Area Clear | Circled check | 10 s | Clears ground contacts within 25 m |
| Need Assistance | Life ring | 30 s | Request at the issuer |
| Need Corpsman | Medical cross | 30 s | Medical request at the issuer |

The preview shows bearing and distance. Left-click to select the point, then choose facing if prompted. Right-click or press Escape to cancel. Release both buttons before resuming play. Only click while the designation prompt is visible. NO SURFACE uses the HUD error color and keeps placement open. The ray stops at the first view or fire geometry within view distance, capped at 2 km. Empty openings can select a surface beyond the opening. Points are fixed in the world. Breach places a marker only.

## HUD color check

Compare the ACE icons, targeting glyph, bearing, instructions, placed marker, distance and off-screen arrow with TCP VISR. Change Arma's HUD text color and opacity and repeat. Point at the sky to check the error tint. The instruction line keeps the normal HUD color. Check bright and dark scenes for readability without rectangular backgrounds. Text shadows, icon outlines and the existing optics and expiration fades remain.

## Coexistence checks

1. Place Hold, Enemy Contact and Danger near the same door. Check the stacked labels, precise target dots on displaced markers and edge arrows when turning away. Cancel a new order and verify Hold remains. A confirmed new order replaces Hold only.
2. Place Area Clear within 25 m of the contact. Expect the contact to disappear, with Danger and the order unaffected until expiry. A fresh contact removes a nearby clear report. Repeat more than 25 m apart and check both remain. A new report of the same type replaces the older one regardless of distance.
3. Select Regroup, then Need Assistance and Need Corpsman. Expect Regroup and one current request. Check **Clear signals** leaves Regroup intact and **Clear order** leaves signals intact. Verify delivery to nearby squadmates separately.
4. Check the fade in optics and the final three seconds. The map hides markers. Switching off VISR, changing helmet or goggles, losing consciousness and respawning clear them.

## Input acceptance checks

Start in a private Eden preview with a loaded rifle facing an empty backdrop. For an independent shot count, run this once in the local debug console before testing.

```sqf
STB_orderTestShots = 0;
STB_orderTestEH = player addEventHandler ["FiredMan", {
    STB_orderTestShots = STB_orderTestShots + 1;
    diag_log format ["VISR order test | FiredMan %1", STB_orderTestShots];
}];
```

1. With full auto selected, test each placement step with a short click and then a sustained hold. Confirm that the dialog stays up until release. Check the counter and magazine. Expect zero shots and no ammo change.
2. Test an invalid sky click, right-click, Escape, both buttons at once, and Escape with left held. Right-click should never raise optics. Cancellation should preserve a previous order. Verify a quick second click during the release guard stays in the dialog.
3. Repeat with ACE's cursor interaction and action-on-click settings. Verify the click used to select an ACE action cannot place the order. Check shutdown, death and a forced dialog close during a hold. Confirm no input leaks or stuck controls.
4. After closing, wait one second and deliberately fire a single control shot in Eden. Verify normal controls and counter increment. Remove the test listener with `player removeEventHandler ["FiredMan", STB_orderTestEH];` or exit preview.

The dialog captures mouse events. A temporary ACE DefaultAction handler also covers teardown and waits for release. The code never deletes projectiles or refunds ammunition. These checks require live Arma validation.
