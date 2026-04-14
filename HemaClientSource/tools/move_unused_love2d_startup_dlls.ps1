param(
  [string]$ProjectRoot = "$PSScriptRoot\\..",
  [string]$DestinationFolderName = "dll_unused_love2d_startup",
  [string[]]$KeepBasenames = @("gdxy_workflow","libgcc_s_seh-1","libstdc++-6","libwinpthread-1"),
  [switch]$WhatIf
)

$ErrorActionPreference = "Stop"

$projectRootPath = (Resolve-Path $ProjectRoot).Path
$scanner = Join-Path $projectRootPath "tools/love2d_dll_startup_scan.py"
if (-not (Test-Path -LiteralPath $scanner)) {
  throw "Missing scanner script: $scanner"
}

$python = Get-Command python -ErrorAction SilentlyContinue
if (-not $python) { $python = Get-Command py -ErrorAction SilentlyContinue }
if (-not $python) {
  throw "Python not found on PATH (need python or py)."
}

$dest = Join-Path $projectRootPath $DestinationFolderName
New-Item -ItemType Directory -Force -Path $dest | Out-Null

Write-Host "[1/3] Scanning LOVE2D startup Lua graph..."
$json = & $python.Source $scanner --project-root $projectRootPath --json | Out-String
$report = $json | ConvertFrom-Json

Write-Host "[2/3] Moving unused DLLs into $DestinationFolderName ..."
$unused = @($report.startup_unused_dll_basenames)
$unused = @($unused | Where-Object { $KeepBasenames -notcontains $_ })

foreach ($name in $unused) {
  foreach ($dir in @($projectRootPath, (Join-Path $projectRootPath "Lib"))) {
    $dll = Join-Path $dir ($name + ".dll")
    if (Test-Path -LiteralPath $dll) {
      $target = Join-Path $dest (Split-Path -Leaf $dll)
      if ($WhatIf) {
        Write-Host "WhatIf: Move-Item -LiteralPath `"$dll`" -Destination `"$target`""
      } else {
        Move-Item -LiteralPath $dll -Destination $target -Force
      }
    }
  }
}

Write-Host "[3/3] Done."
Write-Host "Moved (by basename):"
$unused | ForEach-Object { Write-Host "  - $_.dll" }
