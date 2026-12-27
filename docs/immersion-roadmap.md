# 62nd STB | ODST immersion roadmap

Planning notes from 2026-12-17. These are ideas for future sessions. The groupings reflect interest and uncertainty, with no fixed delivery order.

**The equipment should feel alive.** Let the player hear the helmet seal, see a teammate key their radio and notice when a damaged system stops working. Keep the view quiet between events. Give each cue a purpose.

## VISR silent orders | Design decisions

**Command Log.** [History and recall](testing/visr-orders.md#command-log-and-recall) retain the latest five activated orders on the local unit. Recall repeats the active notification without reissuing a command.

**Roster acknowledgements.** [Local order icons and response counts](testing/visr-orders.md#roster-acknowledgements) follow targeted units. Remote recipients show unconfirmed delivery until a receipt returns.

**Local targeting and authority.** [Squad, team, specialist and individual targeting](testing/visr-orders.md#targeting-and-command-authority) follows VISR seats and supports per-stage assignments. Authority follows conscious players in roster priority order. The server checks leadership and target membership for direct delivery.

**Sequences.** [Local multi-stage orders](testing/visr-orders.md#multi-stage-orders) support drafting, reordering, stage countdowns and manual advance. Only the active stage creates a marker and accepts responses. The issuer owns the draft and sends each activated stage.

**Facing and navigation.** [Two-click facing, compass tracking, elevation, range scaling and Move arrival](testing/visr-orders.md#directional-orders-and-navigation) are in the main build for solo review. Arrival suggests a manual reply.

Use ACE Self Interaction → VISR. Select a positional order, close the menu, then aim, preview and confirm or cancel the designation. Use a hybrid link. Nearby squadmates can exchange orders directly between helmets without a radio. Beyond that range, delivery depends on radio connectivity. Include helmet damage, synchronized countdowns and rules of engagement (ROE) in the design.

**Direct helmet delivery.** [Eight orders and fifteen tactical signals](testing/visr-orders.md#expanded-tactical-signals) are available in ACE. Regroup, immediate cues and requests use the issuer's position. Aircraft reports use a direction. Other reports use fixed points. [Nearby squadmates](testing/visr-orders.md#direct-helmet-delivery) can receive orders and send replies without a radio. [888S network diagnostics](testing/tre-link.md#try-the-888s-prototype) compare incoming radio estimates with a direct radius capped at 100 m. Range and ROE fixes await multiplayer retest. Extended 888S delivery remains pending.

**Relay idea.** Let squad leaders explicitly relay a platoon designation from the PRC-152 to their own squad's 888S channel. Keep the original target and expiration time. No automatic forwarding in the diagnostic.

**Command controls.** [Advisory ROE and independent or order-linked countdowns](testing/visr-orders.md#roe-and-countdowns) are available in Command. Timers use server time. Direct countdown and abort delivery await multiplayer testing. Late joiners need a fresh ROE update.

**Command damage.** [Helmet integration](testing/visr-orders.md#helmet-damage) follows existing per-system faults and recovery. Brief outages preserve unexpired orders. Remote ROE expires without renewal. Abort remains available. User approved the local preview.

**Responses.** [Incoming notices and five manual responses](testing/visr-orders.md#incoming-orders-and-acknowledgements) use the issuer's own VISR for solo review. The user approved this preview. Multiplayer still needs separate delivery receipts, manual replies and verification of the return path.

**Radio feasibility.** [TRE source inspection and two-player test plan](testing/tre-link.md) identified a passive signal estimate through internal functions. Validate fresh samples and receiver compatibility before using it for delivery. Range, permissions, damage behavior and recovery rules still need playtesting. On reconnect, propose refreshing active orders and current ROE without replaying expired countdowns.

## Strong candidates

| Feature | What the player experiences |
| --- | --- |
| Helmet seal | Putting on the helmet produces a mechanical latch and a short hiss as pressure equalizes. Removing it releases the seal. Keep this separate from switching VISR on and off. |
| VISR shutdown | [Rim sweep prototype](testing/visr.md) built, awaiting in-game review. Manual shutdown has an optional inward sweep and tone. Startup plays once after each helmet equip. |
| VISR damage | [Included in the Armory](testing/visr.md#helmet-damage). Direct head impacts disrupt selected displays according to severity. Recovery can be interrupted and completes automatically. Final gameplay and multiplayer checks pending. |
| Helmet damage audio | Future work. Try a short electrical malfunction sound at impact and a quieter recovery cue when the last affected system stabilizes. Give each a separate volume slider with a silent option. |
| TRE speaker highlight | Fade the squadmate's short callsign up once when their radio transmission comes through, hold it steady, then fade back. Keep ready-check pulses on the bars. |
| Silent orders | Use the hybrid link above to send Hold, Move, Regroup or Contact without speaking. |
| Temporary waypoints | A leader can point out a destination in VISR. The marker clears after a short interval or on dismissal. |
| Flatline alert | [Built for testing](testing/visr.md#squad-flatline). A three-note alert and KIA notice identify confirmed squad deaths. Gameplay review pending. |
| Helmet black box | Recover mission data from a fallen trooper. A first scenario could use a mission-authored last transmission or final position as a clue. Dog tags already cover identification. |

### Mission idea | The last transmission

A scattered drop leaves the squad with damaged VISR. The last transmission from a missing fireteam cuts off before they give their destination. Recover a helmet recorder, piece together where they went and get the data out. Let mission makers choose which systems fail so the same damage effect can support a whole operation.

## Prototype before committing

**Helmet damage audio.** Source or record a convincing electrical fault. The first synthetic pop was rejected in playtesting. Keep the current damage effects silent until a replacement is approved. Vary the malfunction cue with severity, avoid stacking sounds during bursts, and cancel the recovery cue if another hit interrupts it. Test alongside gunfire and TRE speech. Keep both cues independent of manual VISR power sounds.

- **Helmet acoustics.** Try subtle breathing under exertion and an enclosed sound. Check whether players can still locate gunfire and understand radio traffic over a long patrol. The seal can stand on its own.
- **Medical telemetry.** Build on the existing pulse readout. Try showing a corpsman a brief ACE summary only while examining a casualty. Decide which findings the medic should know and when they become available.
- **Automatic polarization.** First check whether Arma can reliably identify a relevant flash and adjust exposure without fighting normal lighting or night vision.
- **Personalized startup.** Leave open. A standard helmet could load the current wearer's callsign at startup. [Halopedia's ODST armor overview](https://www.halopedia.org/ODST_armor) describes standard gear and specialist variants. It doesn't establish unique armor for every trooper.

## Larger projects for later

- **Orbital insertion.** Shared countdown, cabin audio, atmospheric entry, impact and squad reconnection. The existing HEV audio demo is a starting point. Save the full sequence for a dedicated project.
- **Pelicans and vehicles.** Revisit cabin and jump lights, passenger readiness, crew announcements and landing cues together. Broad aircraft work stays deferred.
- **Physical customization.** Personal helmet markings and distinctive gear appearances belong with the future `62stb_equipment` work.
- **Suit breach warning.** Very low priority. Revisit alongside chemical warfare when a broken seal has a gameplay consequence.

## Mission and campaign tools

- **City terminals.** Create an original municipal AI for the 62nd's setting, inspired by New Mombasa's Superintendent. A terminal might redirect evacuees or point the squad toward a shelter.
- **Civilian emergency broadcasts.** Pair alerts with terminals, signs and props that help an existing Arma town feel like a Halo colony. Consider how much map dressing a mission maker would need.
- **Glassing.** Explore improving the effects already available.
- **Orbital battle ambience.** Reserve for campaigns with a battle overhead.

## Already covered or on hold

| Idea | Reason to leave it alone for now |
| --- | --- |
| Weapon uplink and helmet flashlight | Existing equipment covers the flashlight and similar weapon information. |
| IFF and distress beacon | ACE identification and the current PASS alarm cover the immediate needs. Revisit if a specific gap emerges. |
| Command messages and electronic warfare | Already available through cTab. The paused TCP wrist display is a separate integration. |
| Casualty identification | Physical dog tags can already be recovered. |
| Environmental readouts | Extra HUD clutter without a current gameplay need. |
| UNSC radio tones | No distinctive sound or useful event identified yet. |
