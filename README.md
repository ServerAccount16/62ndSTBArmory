# 62nd STB Armory

[Mission maker guide to the VISR and TRE jammer](docs/visr-jammer.md) · [Eden and multiplayer test checklist](docs/testing/visr.md#combined-tre-and-visr-test)

**Main V1 is set at 93 mods.** The team folded 14 standalone Workshop items into the Armory while keeping their original PBOs. The supplied V0 export had 107 entries. UNSC Infirmary and Walk Fix stay standalone. Further consolidation and original replacements are deferred.

## Which version to load

| Use | Preset | Armory |
|---|---|---|
| Local test | `62nd Main V1 Local.html` with 92 Workshop items | Add the local `@62nd STB Armory V1` folder once |
| After a matching Workshop release | `62nd Main V1.html` with 93 Workshop items | Includes [62nd STB Armory](https://steamcommunity.com/sharedfiles/filedetails/?id=3740461008) |

The local package is under `.hemttout/main-v1/fold14/` on the build machine. Generated packages are excluded from Git. Disable the Workshop Armory during local testing. Keep the [14 folded items](foldedMods.txt) disabled as standalone copies, even if Launcher suggests Animate Rewrite for Walk Fix.

## Build and verification

HEMTT builds 32 repository PBOs. The [V1 staging tool](tools/v1/README.md) adds 44 upstream PBOs for a total of 76. Keep the included credits, notices and original signatures with the package.

The staged files passed hash, preset order and PBO prefix checks. Launcher, gameplay, multiplayer and server signature checks remain open. The combined package has not been published. To roll back, disable the local folder and load the original 107-entry V0 preset with its standalone mods.

## Project references

- [Addon inventory](docs/pbo-structure.md) and [development context](docs/project-context.md)
- [Standalone mod audit](docs/main-v1-audit.md) and [former Aux list](docs/reference/former-aux-mods.txt)
- [Changelog](CHANGELOG.md)
