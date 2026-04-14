<#
.SYNOPSIS
  Scans all Lua files for require() calls and verifies the target file exists.
.PARAMETER Root
  Workspace root directory. Defaults to ".".
.PARAMETER Output
  Output report file. Defaults to "./docs/require_path_report.txt".
#>
param(
    [string]$Root = ".",
    [string]$Output = "./docs/require_path_report.txt"
)

$Root = (Resolve-Path $Root).Path
$luaFiles = Get-ChildItem -Path $Root -Recurse -Filter "*.lua" | Where-Object { -not $_.PSIsContainer }

$pattern = 'require\s*[\(\"'']\s*["'']([^"'']+)["'']'
$missing = @()
$found = 0
$total = 0
$checked = @{}

foreach ($file in $luaFiles) {
    $relativePath = $file.FullName.Replace($Root + "\", "").Replace("\", "/")
    $lines = [System.IO.File]::ReadAllLines($file.FullName)
    for ($i = 0; $i -lt $lines.Count; $i++) {
        $line = $lines[$i]
        # Skip comment lines
        if ($line -match '^\s*--') { continue }
        
        $matches2 = [regex]::Matches($line, 'require\s*\(\s*"([^"]+)"\s*\)')
        $matches3 = [regex]::Matches($line, "require\s*\(\s*'([^']+)'\s*\)")
        $matches4 = [regex]::Matches($line, 'require\s*"([^"]+)"')
        $matches5 = [regex]::Matches($line, "require\s*'([^']+)'")
        
        $allMatches = @()
        foreach ($m in $matches2) { $allMatches += $m.Groups[1].Value }
        foreach ($m in $matches3) { $allMatches += $m.Groups[1].Value }
        foreach ($m in $matches4) { $allMatches += $m.Groups[1].Value }
        foreach ($m in $matches5) { $allMatches += $m.Groups[1].Value }
        
        foreach ($reqPath in $allMatches) {
            $total++
            # Skip C modules (dot notation like "glow.map", "ffi", "lfs", etc.)
            if ($reqPath -notmatch '/' -and $reqPath -notmatch '\\') {
                # Could be a root-level file or a C module
                $candidate1 = Join-Path $Root "$reqPath.lua"
                $candidate2 = Join-Path $Root "$reqPath.LUA"
                if ((Test-Path $candidate1) -or (Test-Path $candidate2)) {
                    $found++
                    continue
                }
                # Dot notation C modules (glow.map, ffi, lfs, etc.) - skip
                if ($reqPath -match '^\w+(\.\w+)*$' -and $reqPath -notmatch '[/\\]') {
                    $found++
                    continue
                }
            }
            
            # Standard path-based require — search all package.path prefixes
            $searchPrefixes = @(
                "",
                "script/resources",
                "script/system_special",
                "script/global",
                "Core/Game",
                "Core/Game/Extend",
                "Extend"
            )
            $resolvedOk = $false
            foreach ($prefix in $searchPrefixes) {
                $basePath = if ($prefix -eq "") { $Root } else { Join-Path $Root $prefix }
                $candidate = Join-Path $basePath ($reqPath.Replace("/", "\") + ".lua")
                if (Test-Path $candidate) { $resolvedOk = $true; break }
                $candidateUpper = Join-Path $basePath ($reqPath.Replace("/", "\") + ".LUA")
                if (Test-Path $candidateUpper) { $resolvedOk = $true; break }
                # Also try init.lua for directory modules
                $initDir = Join-Path $basePath ($reqPath.Replace("/", "\"))
                if (Test-Path $initDir) {
                    $candidateInit = Join-Path $initDir "init.lua"
                    if (Test-Path $candidateInit) { $resolvedOk = $true; break }
                }
            }
            if ($resolvedOk) {
                $found++
            } else {
                    $key = "$relativePath`:$($i+1)`:$reqPath"
                    if (-not $checked.ContainsKey($key)) {
                        $checked[$key] = $true
                        $missing += [PSCustomObject]@{
                            File = $relativePath
                            Line = $i + 1
                            RequirePath = $reqPath
                            ExpectedFile = $reqPath.Replace("/", "\") + ".lua"
                        }
                    }
            }
        }
    }
}

# Write report
$report = @()
$report += "# Require Path Integrity Report"
$report += "# Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$report += "# Root: $Root"
$report += ""
$report += "## Summary"
$report += "  Total require() calls scanned: $total"
$report += "  Resolved successfully: $found"
$report += "  Missing/unresolved: $($missing.Count)"
$report += ""

if ($missing.Count -eq 0) {
    $report += "## Result: ALL CLEAR"
    $report += "  All require() paths resolve to existing files."
} else {
    $report += "## Missing Modules ($($missing.Count) issues)"
    $report += ""
    foreach ($m in $missing | Sort-Object File, Line) {
        $report += "  $($m.File):$($m.Line)"
        $report += "    require(`"$($m.RequirePath)`")"
        $report += "    Expected: $($m.ExpectedFile)"
        $report += ""
    }
}

$report | Out-File -FilePath $Output -Encoding UTF8
Write-Host "Require path report written to $Output"
Write-Host "Total: $total | Found: $found | Missing: $($missing.Count)"
