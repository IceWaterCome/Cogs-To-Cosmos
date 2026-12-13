# Create Astral Neo: modpack

The packwiz modpack. All commands below run from this `modpack/` folder.

| | Version |
| --- | --- |
| Minecraft | 1.21.1 |
| NeoForge | 21.1.268 |
| Create | 6.0.10 |
| KubeJS | 2101.7.2 |

## Layout

```
pack.toml / index.toml   packwiz manifests (pack metadata, file index)
mods/*.pw.toml           Mod manifests (download URL and hash only, no jars)
kubejs/                  KubeJS scripts, textures, lang, data (see kubejs/README.md)
config/                  Mod configs (commit only the files you change)
defaultconfigs/          Server configs copied into new worlds
resourcepacks/  shaderpacks/
```

## Setup

1. Install [packwiz](https://packwiz.infra.link/installation/) and Java 21.
2. Install [Prism Launcher](https://prismlauncher.org/).
3. Create the dev instance (reads versions from `pack.toml`, downloads packwiz-installer-bootstrap, sets the pre-launch command, links `kubejs/`):

   ```powershell
   # from the workspace root (CreateAstralNeo/, the folder that holds this modpack/)
   powershell -ExecutionPolicy Bypass -File .\tools\setup-prism-instance.ps1
   ```

   Press F5 in Prism if the `CreateAstralNeo` instance does not show up.

<details>
<summary>Manual setup</summary>

1. Create a Prism instance: Minecraft 1.21.1 + NeoForge 21.1.268.
2. Download [packwiz-installer-bootstrap.jar](https://github.com/packwiz/packwiz-installer-bootstrap/releases) into the instance's `minecraft/` folder.
3. Instance settings → Custom commands → Pre-launch command:

   ```
   "$INST_JAVA" -jar packwiz-installer-bootstrap.jar http://localhost:8080/pack.toml
   ```

4. From the workspace root, run `.\tools\link-instance.ps1 -Instance <instance>\minecraft`.

</details>

## Development

```powershell
# 1. Start the local server from modpack/ (keep it running); mods and configs sync on every game launch
packwiz serve

# 2. Launch the CreateAstralNeo instance in Prism
```

| Task | Command |
| --- | --- |
| Add a mod | `packwiz mr add <slug>` (CurseForge: `packwiz cf add <slug>`) |
| Remove a mod | `packwiz remove <name>` |
| Update mods | `packwiz update <name>` / `packwiz update --all` |
| After editing files by hand | `packwiz refresh` |
| Test a local build of our own mod | `.\gradlew installToPack` in the mod's repo (`<workspace>/mods/<mod>`), then `packwiz refresh`. Delete `mods/<mod_id>.jar` again before committing a release `.pw.toml` |
| Add a released build of our own mod | `packwiz url add <name> <GitHub Release asset URL>` |
| Export Modrinth pack | `packwiz mr export` |
| Export CurseForge pack | `packwiz cf export` |

When adding mods, check that they resolve to a 1.21.1 build (`acceptable-game-versions` in `pack.toml` only allows `1.21` as an extra).

## Optional mods

- **ProbeJS**: generates VS Code typings for KubeJS; not installed by default. Tick it in the packwiz-installer prompt while developing, then run `/probejs dump` in game.

## Releases

Pushing a `v*` tag makes GitHub Actions build a `.mrpack` and a CurseForge `.zip` (see [.github/workflows/build.yml](.github/workflows/build.yml)).
