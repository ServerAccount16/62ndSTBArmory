# Foundries Pelican Liveries

Adds **Police**, **Search and Rescue**, and **Standard** to the existing
Foundries D77-TC Pelican garage/3DEN texture choices. No new vehicle classes,
scripts, spawn randomization, loadouts, flight settings, or weapons.

## Standalone packaging

This entire feature lives in this folder and builds into
`62STB_62stb_foundries_pelican_liveries.pbo`. Copy that one PBO into a standalone
mod's `addons` directory. It requires UNSC Foundries and Foundries' normal
dependencies; it does **not** require 62nd STB Armory, TCP, AFL, or the supply-pod
adapters. Do not load two copies of this PBO at the same time.

For a separate source repository, copy this folder under `addons/` and use HEMTT.
Preserve `$PBOPREFIX$` (`z\62stb\addons\62stb_foundries_pelican_liveries`) and the
folder name to retain asset paths. A different Workshop title does not require
renaming the internal prefix. Minimal `.hemtt/project.toml`:

```toml
name = "Foundries Pelican Liveries"
author = "62nd STB"
prefix = "62STB"
mainprefix = "z"
[version]
major = 1
minor = 0
patch = 0
```

Run `hemtt check --error-on-all` and `hemtt build`. Sign the standalone release
with its release key and declare UNSC Foundries as a Workshop dependency.
Texture authorship/credits should be supplied for the eventual Workshop page;
the archives contained textures only, with no credits document.

## Assets and integration

Source packs: `Police v2.rar`, `Search And Rescue.rar`, `Standard v2.rar`, supplied
by the user on 2026-12-10. Converted with Bohemia ImageToPAA, preserving semantic
suffixes for normal/specular/ambient/thermal conversion. Each scheme has 15 PAA
maps and three local materials. Selection order is body, wings/gear, weaponry.
The supplied `_EM` maps are intentionally unused: the Standard EM image contains
the entire painted hull, and applying it as emission would make the hull glow.
These liveries use the existing non-emissive Super surface shader, with custom
CO, NOHQ, AS, SMDI and TI maps. No Foundries model or texture files are bundled.

The addon extends `Splits_Pelican_base.textureSources`; the existing
`Splits_UNSC_D77_TC_Pelican` inherits these entries. Existing source entries get
explicit original material paths so switching back restores the stock finish.
Existing `textureList` spawn weights are untouched. No assumption is made that
unrelated DMNS/OPTRE Pelican models share this UV layout.

## In-game acceptance checklist

Initial in-game test confirmed the three garage entries but all rendered black.
The RPT reported all 36 custom material map references as missing. Corrected the
leading backslashes in RVMAT texture paths to use prefix-relative paths matching
Foundries' materials. Config-level texture/material paths retain their leading
backslashes. The user confirmed on 2026-12-10 that the corrected build renders properly in-game.

- Restart Arma, place Foundries `Splits_UNSC_D77_TC_Pelican`, open its garage
  or 3DEN appearance menu and select each of the three new named paints.
- Inspect body, wings, landing gear, and weaponry for UV seams and missing maps.
- Switch from each custom finish to each original Foundries paint and back.
- Save/reload a mission; verify the selected paint persists.
- Inspect daylight, night and thermal appearance, damage transitions, and
  multiplayer/JIP visibility. Runtime appearance is not confirmed by a build.

Configuration references: [vehicle customisation](https://community.bistudio.com/wiki/Arma_3%3A_Vehicle_Customization)
and [Super material stages](https://community.bistudio.com/wiki/Super_shader).
