# Changelogs

## 2026.3-1.0.6.856-beta

### Fixes

Fixed 3 bug(s).

- Wood types used by signs, hanging signs and wood blocks now build with Minecraft 26.4, falling back to the default wooden block set behavior.
- Custom HUD overlays now compile with the Minecraft 26.4 HUD element API, and entity model previews use the new portrait widget.
- Custom dimension skyboxes now create render passes with the Minecraft 26.4 render-pass API and render before the main pass.

## 2026.3-1.0.5.847-beta

### Fixes

Fixed 1 bug(s).

- GUI button, slider and slot handlers now use the block position stored in the server side menu instead
  of the coordinates sent by the client. The client menu only knows the player position, so procedures
  used to run at the player's feet: the sound played, but the block inventory was never touched and no
  item was consumed or produced.

## 2026.3-1.0.5.840-beta

### Fixes

Fixed 1 bug(s).

- GUI button procedures ran on the server, but the redrawn container never reached the client: the
  clicked GUI kept showing the items that had already been consumed and no result appeared. The
  generated `handleButtonAction` now re-broadcasts the menu and forces a block update of the bound
  block entity after the procedure runs.

## 2026.3-1.0.5.839-beta

### Fixes

Fixed 4 bug(s).

- Right-click procedures only ran on the client: the block changed its inventory and played a sound,
  but the server never executed the procedure, so required materials were not consumed and no result
  item appeared. The last consumed item also came back after a moment.
- Blocks and entities that use the NBT procedure blocks failed to build with
  `cannot find symbol: variable <mod>NbtData`.
- Elements that use block inventory, block or entity NBT, slot access and fuel power blocks generated
  empty expressions, and the workspace failed to build with `illegal start of expression`.
- Generated workspaces could not resolve Minecraft because settings level Maven repositories
  overrode the Fabric Loom repositories.

## 2026.3-1.0.2.751-beta

### Changes

- Custom armor models render again on 26.4: the equipment layer mixin now also targets the
  9-argument `renderLayers` overload used by `HumanoidArmorLayer` (the 11-argument one was the only
  target before, so `ARMOR_MODELS` was never consulted).
- Armor supply textures with the right look: when a piece has a custom model texture, the generated
  `equipment/<armor>.json` layer now points at it instead of `<armor>_layer_1`, and `processResources`
  copies `textures/entities/*.png` (plus legacy `textures/models/armor/*.png`) into
  `textures/entity/equipment/humanoid`, where 26.4 resolves equipment layers.

## 2026.3-1.0.2.748-beta

### Changes

- Renamed the exported archive to `generator-fabric-26.4.zip`: the MCreator version stays in `plugin.json`
  only, as `plugin_id`-based archive naming requires.
- Version revision is now the cumulative number of source files saved since the first commit (748, counted
  with `git log --numstat` over non-documentation files), not just the files touched by the previous commit.

## 2026.3-1.0.1.2-beta

### Base version

- Upstream Fabric generator `2026.3-2.10.4` (branch `26.3-2026.3`), which is the `fabric-26.3` generator.
- Base generator plugin `generator-26.3.x` (includes `datapack-26.3.x` and `neoforge-26.3`), declared as a
  plugin dependency instead of being copied.
- 26.4 references: `minecraft_resources/26.4-Fabric 0.20.1.jar` plus its `.json` metadata,
  the Fabric 2026.12 docs, and the local `fabric-loader-0.20.1` / `fabric-loom-dev-1.19` archives.
- MCreator `2026.3` build `49611`.

### Changes

- Ported the generator to Minecraft 26.4: `buildfileversion` `0.169.3`, world version 5136, data pack
  format 129, Fabric Loader `0.20.1`, Fabric Loom `1.19-SNAPSHOT`, Gradle `9.9.3`, Java 25.
- `VertexFormat` import priority moved from the removed `com.mojang.renderpearl.api.vertex` package to
  `com.mojang.blaze3d.vertex`.
- Added `mojmap-26.1.x` to `java_models.compatible` alongside `mojmap-25.x`.
- Added `templates/pack.mcmeta.ftl` so generated data packs use `min_format`/`max_format` 129 instead of the
  121 inherited from `datapack-26.3.x`.
- `fabric.mod.json` now requires `fabricloader >=0.20.1`.
- New generator id `generator-fabric-26.4`, name `Minecraft Fabric 26.4 Generator`, archive
  `generator-fabric-26.4.zip`, supported MCreator builds `202600349611`–`202600399999`.
- Generated workspaces resolve Maven repositories through an automatic network profile
  (`official` → `cn` → `ru`), selectable with `-PnetworkProfile=`, `MCREATOR_NETWORK_PROFILE` or
  `-PmcreatorMavenMirror=`, cached for 30 minutes, with one `[network] profile=…` log line per build.
  Repository order is profile-first, so the official order is restored when the profile goes back.
- Added `gradlew-offline.ps1` and a `.gradle-offline/` ignore entry so a workspace can build from a local
  `gradle-*-bin.zip` without a global Gradle install and without rewriting the wrapper URL.
- Every generated mixin `@Inject` / `@ModifyVariable` now carries `require = 0`. A method signature that does
  not match on a runtime Minecraft build disables that one hook instead of failing the whole mod at load.
- Licensed under CC BY-NC 4.0; derived template material keeps its original GPL-3.0 terms. The licence is
  shipped inside the plugin archive next to `plugin.json`.
- Plugin documentation moved to `docs/README.md` (project positioning, compatibility, install, build, network
  configuration, licence).
- Fixed: generated workspaces no longer declare Maven repositories inside `dependencyResolutionManagement`.
  The mirror is injected into every project's repository list instead, right before that project's build script
  runs. With `RepositoriesMode.PREFER_SETTINGS` Gradle ignored the repositories Fabric Loom registers on the
  project, so every build of a generated workspace failed with
  `Could not find net.minecraft:minecraft-merged-ab0cf020f3:26.4`, listing only the settings level repositories.
  That artifact is produced locally by Loom and exists in no public Maven repository.

### Verification

- Repository resolution matrix executed against `settings.gradle` in a scratch project with a local Gradle
  9.9.3: automatic probe, cache hit, forced `cn`, forced `ru`, `public`, environment variable, property over
  environment variable, unknown profile (`Unknown Maven network profile 'bogus'…`), corrupted cache and
  expired cache.
- Fully qualified `net.minecraft.*` / `com.mojang.*` references in `fabric-26.4` (24 candidates) checked
  against the 26.4 jar: two misses, both false positives (`com.mojang.datafixers.util.Pair` is an external
  library entry point; `BlockBehaviour.Properties` is the nested `BlockBehaviour$Properties`).
- Template and workspace references checked against the archive: 25 template names (4 of them inherited from
  `neoforge-26.3` / `datapack-26.3.x`), 7 required `workspacebase` files, 754 archive entries.
- Platform leak scan over `fabric-26.4`: no `net.neoforged` / `@Mod(` / `@EventBusSubscriber` / capability
  references, one mixin package (all mixins live in `<package>.mixin`), no unguarded injectors left.
- Archive inspected: `plugin.json`, `LICENSE`, `fabric-26.4/` only; `plugin.json` reports
  `supportedversions` `[202600349611, 202600399999]` and the `generator-26.3.x` dependency.
- `gradlew-offline.ps1` exercised with a stub distribution: extraction, launcher discovery, task arguments,
  `-Offline`, missing archive and no-wrapper fallback.
- Repository injection re-checked in the scratch project with Gradle 9.9.3 after the fix: `[network]
  profile=official (probed)`, injected repositories listed before the build script's own, a Maven Central
  artifact resolved, and an artifact served only by a project level `exclusiveContent` repository also resolved,
  which is the shape Fabric Loom uses for its Minecraft dependency.
- The plugin archive was built twice with a local Gradle 9.9.3 in offline mode; the jar task produces
  `build/libs/generator-fabric-26.4.zip`.
- MCreator's own `GeneratorsTest` was not executed: it needs an MCreator application installation through
  `mcreator_path`, which is not available in this environment.

### Rollback

- `git revert` the delivery commit; the 26.3 generator directory is untouched by this change, so MCreator
  falls back to the built-in `fabric-26.3` generator once `generator-fabric-26.4` is removed from
  `~/.mcreator/plugins/`.



