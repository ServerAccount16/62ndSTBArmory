# 62nd STB Armory

## December 22, 2026 (local V1 staging)

- Settled on 93 mods including Armory, down from 107 in the supplied V0 export. The [14 bundled items](foldedMods.txt) contribute 44 unchanged PBOs.
- Kept UNSC Infirmary and Walk Fix standalone. Use the [local testing instructions](tools/v1/README.md) until the combined Workshop package is published.
- Checked file hashes, preset membership and order, and PBO prefixes. Gameplay, multiplayer and server signature checks remain pending.

## December 20, 2026

### Setup

- Remove the standalone TCPxContingency Patch from your preset. Keep The Cole Protocol, Contingency - OPTRE Expansion and CBA enabled for the integrated optics.
- For automatic helmet detection, turn on ACE Hearing > Enable Combat Deafness and restart the mission.
- Run the same Armory version on the server, players and headless clients so VISR can register hits from AI.

### Equipment and weapons

- Added the 62nd ECH55D helmet with blue visor and M43D ODST vest in black and dark maroon. Search for **Crimson** in Arsenal.
- Integrated Contingency scope displays and SmartLink support for 15 TCP optics and the M41 launcher.
- Added Page Up and Page Down ranging for TCP M319 iron sights at 50, 75, 100, 150, 200, 300 and 400 m. The default remains 100 m.
- Added built-in ACE electronic hearing protection to CH43A, ECH35J, ECH43A and ECH55D helmets. Ambient sound stays at full volume. BJ ACE Active Headphones can automatically reduce loud sounds when installed.
- Updated 37 non-Spartan OPTRE weapon bags, tripods and folded components to use black TCP EM39 Patrol hardcases. The 12 standalone bags and three deployable tripods have 6.35 kg of storage each. Folded components retain their previous capacity.

### VISR and Arsenal

- Direct helmet hits can temporarily disrupt individual HUD elements. Adjust severity, duration, affected displays and visual intensity in Addon Options. Armor and medical damage are unchanged.
- Added squad KIA notices and a three-note alert for player and AI deaths. Set Flatline volume to zero to keep only the visual notice.
- Restored the Snow Arsenal mission file used by the ACE Arsenal main-menu shortcut.

### Known issue

- ACE may return an M2 and tripod instead of the original bags when dismantling an OPTRE weapon. This also occurs with the Armory disabled.

## December 17, 2026

This update covers changes since the August 22 Warthog intercom patch (`0b037ca`).

### VISR and squad communications

- Added temporary helmet display failures after direct head impacts. The weapon readout, health and stamina, motion tracker, compass and squad telemetry can glitch and recover independently. Repeated hits can interrupt recovery. Addon Options lets you change severity thresholds, timing, affected displays and visual intensity. Armor and medical damage are unchanged.

- Added live squad telemetry to TCP VISR. Squad leaders, assistant leaders and corpsmen get role-specific views. Players can also choose a view manually, switch readouts, and briefly display names or ammunition counts.
- Added ready checks for living players. AI squadmates still appear in telemetry. Removed simulated rosters, scripted replies and preview controls.
- Added an optional visor rim sweep on first activation after equipping a helmet, manual shutdown effects and power sounds. The activation sound plays on each manual start.
- Added optional TRE speaker highlighting. A received transmission lights up the speaker's callsign. The separate TRE speaker box stays visible if any speaker cannot be matched.

### Faction and equipment

- Added the 62nd faction with 28 infantry entries, 36 vehicle and static entries, 33 groups and a unit flag. The standard Rifle Squad now has eight members. Rifle squad layouts use slots 1, 2 and 5 for squad leader, medic and team leader.
- Removed TFAR handheld radios and Advanced Remote Control batteries from faction loadouts, along with the faction's dependencies on those mods.
- Added a two-round HEAA magazine for both TCP M41 variants. It supports infrared locks on aircraft. Existing HEAP and HEAT rounds remain available.
- Updated explosive carry weights to 5 kg for the M168, 1 kg for the M243, 1.5 kg for the M250, 2 kg for the M725 and 0.75 kg for the Type-14.

### Pelicans and supply pods

- Added Standard, Police and Search and Rescue garage liveries for the Foundries D77-TC Pelican. Corrected material paths that caused black surfaces.
- Updated all seven 62nd supply pods to use TCP visuals. Lowered their attachment point by 1.5 metres on supported OPTRE and Foundries Pelicans. Pod inventories, capacities and drop-module entries are unchanged.

### Compatibility and fixes

- Split TCP support for ACE explosives and HuntIR into separate addons.
- Retired the TFAR-only Warthog intercom patch, legacy personal armor and vehicle balance overrides.
- Fixed AFL medical script errors and delayed vehicle deletion. Corrected aircraft configuration warnings and missing medical Falcon metadata.

### Installation notes

- Replace the previous Armory addon set to avoid loading obsolete PBOs. The old bundled third-party collection is no longer included.
- Load the Armory on the server and clients for multiplayer ready checks. Enable both TRE name settings for callsign highlighting.
- Load the same VISR version on headless clients for impacts from AI they control. The experimental TACPAD interface and Eden test tools are excluded. Existing TCP TACPAD equipment in faction loadouts is unchanged.
