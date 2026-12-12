<#
.SYNOPSIS
  Links the repo's kubejs/ folder into a launcher instance with a directory junction,
  so script edits take effect without copying.

.EXAMPLE
  .\tools\link-instance.ps1 -Instance "$env:APPDATA\PrismLauncher\instances\CreateAstralNeo\minecraft"
#>
param(
  [Parameter(Mandatory = $true)]
  [string]$Instance,
  [string[]]$Folders = @("kubejs")
)

$ErrorActionPreference = "Stop"
$repo = Split-Path -Parent $PSScriptRoot

if (-not (Test-Path $Instance)) { throw "Instance folder not found: $Instance" }

foreach ($name in $Folders) {
  $source = Join-Path $repo $name
  $target = Join-Path $Instance $name

  if (Test-Path $target) {
    $item = Get-Item $target -Force
    if ($item.LinkType -eq "Junction") {
      Write-Host "Already linked, skipping: $target"
      continue
    }
    $backup = "$target.bak-$(Get-Date -Format yyyyMMddHHmmss)"
    Write-Host "Existing folder found, backing it up to: $backup"
    Rename-Item $target $backup
  }

  New-Item -ItemType Junction -Path $target -Target $source | Out-Null
  Write-Host "Linked: $target -> $source"
}
