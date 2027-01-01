# Become a Spider

A tiny client-side mod that adds `/spider`, which toggles Minecraft's built-in
spider-vision post-processing shader. It works in single-player and on multiplayer
servers without server installation or operator permission.

Source: https://github.com/SuperHeroPuppy/become_a_spider

## Supported releases

| Minecraft | NeoForge | Forge | Fabric | Quilt |
|---|---:|---:|---:|---:|
| 1.20.1 | Yes* | Yes* | Yes | Yes |
| 1.21.1 | Yes | Yes | Yes | Yes |
| 1.21.8 | Yes | Yes | Yes | Yes |
| 1.21.11 | Yes | Yes | Yes | Yes |
| 26.1.2 | Yes | Yes | Yes | Yes |
| 26.2 | Yes | Yes | Yes | Yes |
| 26.3 | Yes | Yes | Yes | Yes |
| 26.4 | Yes | Yes | Yes | Yes |
| 26.4.1 | Yes | Yes | Yes | Yes |

\* Forge and the legacy 1.20.1 NeoForge fork share one compatible artifact.
Fabric and Quilt also share one artifact for each Minecraft version.

## Build everything

Java 21 and Java 25 are required. Set `JAVA21_HOME` and `JAVA25_HOME` to their
JDK directories, then run:

```powershell
.\build-all.ps1
```

All 26 distributable JARs are collected in `releases/`. To collect already-built
artifacts without rebuilding them, run `.\build-all.ps1 -SkipBuild`.

Individual projects live under `multiloader/fabric`, `multiloader/neoforge`, and
`multiloader/forge`.
