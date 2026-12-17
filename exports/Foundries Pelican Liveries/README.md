# Foundries Pelican Liveries

This standalone source uses the `z\fpl` namespace and credits Wombat & Weber. It requires UNSC Foundries and its dependencies. Load only one version of the Pelican paints at a time.

The `foundries_pelican_liveries` directory mirrors the standalone PBO root. Its 55 files matched the extracted package byte for byte on 2026-12-17. The original local PBO has internal SHA-1 checksum `e49a9b29809a20b6b228d3392b9bafad994f6d02`. A new build may have a different checksum.

## Build with HEMTT

1. Create a separate HEMTT project. Use the configuration below in `.hemtt/project.toml`.
2. Copy `foundries_pelican_liveries/z/fpl/addons/foundries_pelican_liveries` into the new project's `addons` folder. Keep the folder name.
3. Beside the copied `config.cpp`, create a file named `$PBOPREFIX$` containing only `z\fpl\addons\foundries_pelican_liveries`.
4. Run `hemtt check --error-on-all` and `hemtt build`. Place the built PBO in your standalone mod's `addons` directory.

```toml
name = "Foundries Pelican Liveries"
author = "Wombat & Weber"
prefix = "fpl"
mainprefix = "z"

[version]
major = 0
minor = 1
patch = 0
build = 1
git_hash = 0
```

The [Armory version](../../addons/62stb_foundries_pelican_liveries/README.md) has its own prefix and packaging instructions.
