# Changelog

## 2026.3-1.0.16.1769-beta

### Changes

- Fabric API for generated workspaces was upgraded to 0.170.1+26.4.1.

### Fixes

Fixed 2 bug(s).

- Workspaces using custom boats or rafts failed to compile with Minecraft 26.4.1.
- Custom boat, raft, and projectile renderers were not registered in projects without living entities.

## 2026.3-1.0.15.1761-beta

### Fixes

Fixed 4 bug(s).

- World generation failed or custom features, ore blocks, and plants did not generate in their configured biomes.
- Workspaces using custom spawn eggs or custom boats failed to compile with Minecraft 26.4.1.
- Workspaces using the Place schematic procedure or NBT structure features failed to compile with Minecraft 26.4.1.
- Buttons and other custom GUI controls did not respond to mouse clicks in generated screens.

## 2026.3-1.0.14.1751-beta

### Changes

- The plugin is now licensed under the 3AML 1.0 Universal License, and template files that this project modified or created no longer carry GNU General Public License notices.

## 2026.3-1.0.13.1697-beta

### Fixes

Fixed 1 bug(s).

- Supported MCreator versions 2026003.

## 2026.3-1.0.12.1693-beta

### Fixes

Fixed 1 bug(s).

- Custom Java model armor showed the wrong texture or ignored its configured armor texture.

## 2026.3-1.0.11.1689-beta

### Fixes

Fixed 1 bug(s).

- Repair item tag files were missing for armor, tools, and items with an empty repair item list.

## 2026.3-1.0.10.1683-beta

### Fixes

Fixed 1 bug(s).

- Launching a workspace that contains armor shows a black screen with only sound.

## 2026.3-1.0.9.1679-beta

### New Content

- Support for Minecraft 26.4.1 with Fabric API 0.169.5+26.4.1 and Fabric Loom 1.20-SNAPSHOT.

### Fixes

Fixed 4 bug(s).

- Generated workspaces failed to compile with Minecraft 26.4.1.
- Armor items with the default equip sound failed to compile with Minecraft 26.4.1.
- Raider mobs with the default celebration sound failed to compile with Minecraft 26.4.1.
- Plants and saplings whose names matched vanilla block classes failed to compile with Minecraft 26.4.1.

## 2026.3-1.0.8.894-beta

### Fixes

Fixed 13 bug(s).

- Workspaces failed to build with Minecraft 26.4 even when no dimensions, plants, armor, doors, or buttons were used.
- Leaves blocks failed to compile with Minecraft 26.4.
- Saplings failed to compile with Minecraft 26.4.
- Flower blocks gave suspicious stew effects a much longer duration than configured.
- Wooden doors, trapdoors, pressure plates, and buttons failed to compile with Minecraft 26.4.
- Custom armor models and translucent armor textures did not render as configured in Minecraft 26.4.
- Custom armor textures were not displayed correctly in Minecraft 26.4.
- Custom dimensions failed to compile with Minecraft 26.4.
- Custom dimensions failed to load in Minecraft 26.4.
- Custom dimension portals failed to build or link to their destination in Minecraft 26.4.
- Custom villager professions failed to compile with Minecraft 26.4.
- Blocks with an enchantment power bonus failed to compile with Minecraft 26.4.
- Procedures triggered by commands failed to compile with Minecraft 26.4.

## 2026.3-1.0.7.869-beta

### Fixes

Fixed 2 bug(s).

- Number, string and logic command parameters kept the game on the world creation loading screen in Minecraft 26.4.
- Shear items with custom tool properties failed to compile in Minecraft 26.4.

## 2026.3-1.0.6.856-beta

### Fixes

Fixed 3 bug(s).

- Wood types used by signs, hanging signs and wood blocks failed to compile with Minecraft 26.4.
- Custom HUD overlays and entity model previews failed to compile with Minecraft 26.4.
- Custom dimension skyboxes created render passes during the main render pass with Minecraft 26.4.

## 2026.3-1.0.5.847-beta

### Fixes

Fixed 1 bug(s).

- GUI button, slider and slot procedures ran at the player's position instead of the open menu's block position: the sound played, but the block inventory was never touched and no item was consumed or produced.

## 2026.3-1.0.5.840-beta

### Fixes

Fixed 1 bug(s).

- After a GUI button procedure ran, the open GUI kept showing items that had already been consumed and no result appeared.

## 2026.3-1.0.5.839-beta

### Fixes

Fixed 4 bug(s).

- Right-click procedures changed the block inventory and played a sound, but required materials were not consumed, no result item appeared, and the last consumed item came back after a moment.
- Blocks and entities that use the NBT procedure blocks failed to build with `cannot find symbol: variable <mod>NbtData`.
- Elements that use block inventory, block or entity NBT, slot access and fuel power blocks generated empty expressions, and the workspace failed to build with `illegal start of expression`.
- Generated workspaces could not resolve Minecraft because settings level Maven repositories overrode the Fabric Loom repositories.

## 2026.3-1.0.2.751-beta

### Changes

- Custom armor models render again on 26.4: the equipment layer mixin now also targets the 9-argument `renderLayers` overload used by `HumanoidArmorLayer` (the 11-argument one was the only target before, so `ARMOR_MODELS` was never consulted).
- Armor supply textures with the right look: when a piece has a custom model texture, the generated `equipment/<armor>.json` layer now points at it instead of `<armor>_layer_1`, and `processResources` copies `textures/entities/*.png` (plus legacy `textures/models/armor/*.png`) into `textures/entity/equipment/humanoid`, where 26.4 resolves equipment layers.

## 2026.3-1.0.2.748-beta

### Changes

- Renamed the exported archive to `generator-fabric-26.4.zip`: the MCreator version stays in `plugin.json` only, as `plugin_id`-based archive naming requires.
- Version revision is now the cumulative number of source files saved since the first commit (748, counted with `git log --numstat` over non-documentation files), not just the files touched by the previous commit.

## 2026.3-1.0.1.2-beta

### New Content

- Initial release of the Fabric generator for Minecraft 26.4, supporting MCreator 2026.3 builds 202600349611 to 202600399999.

### Changes

- Ported the generator to Minecraft 26.4: `buildfileversion` `0.169.3`, world version 5136, data pack format 129, Fabric Loader `0.20.1`, Fabric Loom `1.19-SNAPSHOT`, Gradle `9.9.3`, Java 25.
- `VertexFormat` import priority moved from the removed `com.mojang.renderpearl.api.vertex` package to `com.mojang.blaze3d.vertex`.
- `java_models.compatible` now includes `mojmap-26.1.x` alongside `mojmap-25.x`.
- Generated data packs now use `min_format`/`max_format` 129 instead of the 121 inherited from `datapack-26.3.x`.
- `fabric.mod.json` now requires `fabricloader >=0.20.1`.
- New generator id `generator-fabric-26.4`, name `Minecraft Fabric 26.4 Generator`, archive `generator-fabric-26.4.zip`.
- Generated workspaces resolve Maven repositories through an automatic network profile (`official` → `cn` → `ru`), selectable with `-PnetworkProfile=`, `MCREATOR_NETWORK_PROFILE` or `-PmcreatorMavenMirror=`, cached for 30 minutes, with one `[network] profile=…` log line per build. Repository order is profile-first, so the official order is restored when the profile goes back.
- `gradlew-offline.ps1` and a `.gradle-offline/` ignore entry let workspaces build from a local `gradle-*-bin.zip` without a global Gradle install and without rewriting the wrapper URL.
- Every generated mixin `@Inject` / `@ModifyVariable` now carries `require = 0`. A method signature that does not match on a runtime Minecraft build disables that one hook instead of failing the whole mod at load.
- Licensed under CC BY-NC 4.0; derived template material keeps its original GPL-3.0 terms. The licence is shipped inside the plugin archive next to `plugin.json`.

### Fixes

Fixed 1 bug(s).

- Generated workspaces could not resolve Minecraft because settings level Maven repositories took precedence over Fabric Loom repositories.
