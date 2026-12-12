<#
.SYNOPSIS
  Creates (or updates) a Prism Launcher dev instance for this pack.

  - Minecraft / NeoForge versions are read from pack.toml
  - Downloads packwiz-installer-bootstrap.jar into the instance
  - Sets the pre-launch command to sync from `packwiz serve` (http://localhost:8080/pack.toml)
  - Links the repo's kubejs/ folder into the instance (see link-instance.ps1)

.EXAMPLE
  .\tools\setup-prism-instance.ps1
  .\tools\setup-prism-instance.ps1 -Name "CreateAstralNeo" -MaxMemoryMB 8192
#>
param(
  [string]$Name = "CreateAstralNeo",
  [string]$PrismDir = "$env:APPDATA\PrismLauncher",
  [int]$MaxMemoryMB = 6144,
  [string]$PackUrl = "http://localhost:8080/pack.toml"
)

$ErrorActionPreference = "Stop"
$repo = Split-Path -Parent $PSScriptRoot
$utf8 = New-Object System.Text.UTF8Encoding($false)

function Write-Utf8File([string]$Path, [string]$Content) {
  [System.IO.File]::WriteAllText($Path, $Content, $utf8)
}

# --- Versions from pack.toml ---
$packToml = Get-Content (Join-Path $repo "pack.toml") -Raw
$mcVersion = [regex]::Match($packToml, '(?m)^minecraft\s*=\s*"([^"]+)"').Groups[1].Value
$neoVersion = [regex]::Match($packToml, '(?m)^neoforge\s*=\s*"([^"]+)"').Groups[1].Value
if (-not $mcVersion -or -not $neoVersion) { throw "Could not read minecraft / neoforge versions from pack.toml" }
Write-Host "Minecraft $mcVersion, NeoForge $neoVersion"

# --- Instance folders ---
if (-not (Test-Path $PrismDir)) { throw "Prism Launcher folder not found: $PrismDir" }
$instanceDir = Join-Path $PrismDir "instances\$Name"
$mcDir = Join-Path $instanceDir "minecraft"
New-Item -ItemType Directory -Force -Path $mcDir | Out-Null

# --- mmc-pack.json (Prism resolves LWJGL and libraries on first launch) ---
$mmcPack = @"
{
    "components": [
        {
            "important": true,
            "uid": "net.minecraft",
            "version": "$mcVersion"
        },
        {
            "uid": "net.neoforged",
            "version": "$neoVersion"
        }
    ],
    "formatVersion": 1
}
"@
Write-Utf8File (Join-Path $instanceDir "mmc-pack.json") $mmcPack

# --- instance.cfg ---
# Pre-launch: sync mods / configs from the local packwiz server.
# Prism runs it from the instance's minecraft folder.
$preLaunch = '\"$INST_JAVA\" -jar packwiz-installer-bootstrap.jar ' + $PackUrl
$instanceCfg = @"
[General]
ConfigVersion=1.3
InstanceType=OneSix
name=$Name
iconKey=default
AutomaticJava=true
OverrideMemory=true
MinMemAlloc=512
MaxMemAlloc=$MaxMemoryMB
OverrideCommands=true
PreLaunchCommand="$preLaunch"
PostExitCommand=
WrapperCommand=
LogPrePostOutput=true
notes=Dev instance for Create Astral Neo. Run `packwiz serve` in the repo before launching.
"@
$cfgPath = Join-Path $instanceDir "instance.cfg"
if (Test-Path $cfgPath) {
  Write-Host "instance.cfg exists, keeping it (delete it to regenerate)"
} else {
  Write-Utf8File $cfgPath $instanceCfg
}

# --- packwiz-installer-bootstrap ---
$bootstrap = Join-Path $mcDir "packwiz-installer-bootstrap.jar"
if (-not (Test-Path $bootstrap)) {
  Write-Host "Downloading packwiz-installer-bootstrap.jar ..."
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
  Invoke-WebRequest -UseBasicParsing `
    -Uri "https://github.com/packwiz/packwiz-installer-bootstrap/releases/latest/download/packwiz-installer-bootstrap.jar" `
    -OutFile $bootstrap
}

# --- Link kubejs/ ---
& (Join-Path $PSScriptRoot "link-instance.ps1") -Instance $mcDir

Write-Host ""
Write-Host "Instance ready: $instanceDir"
Write-Host "Next: run 'packwiz serve' in the repo, then launch '$Name' in Prism (press F5 in Prism if it is not listed)."
