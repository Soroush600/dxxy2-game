$projectRoot = Split-Path -Parent $PSScriptRoot
$workspaceRoot = Split-Path -Parent $projectRoot
$projectName = Split-Path -Leaf $projectRoot
$loveExe = 'C:\Program1\LOVE\lovec.exe'
$loveDataDir = Join-Path $env:APPDATA 'LOVE\HemaClient'
$probePath = Join-Path $loveDataDir 'codex_love_probe.txt'
$statePath = Join-Path $loveDataDir 'validation_snapshots\state\main_city.txt'

if (-not (Test-Path $loveExe)) {
    throw "LOVE console executable not found at $loveExe"
}

if (Test-Path $probePath) {
    Remove-Item $probePath -Force
}

Push-Location $workspaceRoot
try {
    $env:HEMA_LOVE_VALIDATE = '1'
    $env:HEMA_LOVE_VALIDATE_SCENE = 'main_city'
    & $loveExe $projectName | Out-Host
}
finally {
    Pop-Location
    Remove-Item Env:HEMA_LOVE_VALIDATE -ErrorAction SilentlyContinue
    Remove-Item Env:HEMA_LOVE_VALIDATE_SCENE -ErrorAction SilentlyContinue
}

if (-not (Test-Path $probePath)) {
    throw 'Probe file was not created.'
}

if (-not (Test-Path $statePath)) {
    throw 'main_city state snapshot was not created.'
}

$probeText = Get-Content $probePath -Raw
$stateText = Get-Content $statePath -Raw

$probePatterns = @(
    '[flow_adapter]'
    'map=1464'
    '[map] loaded wdf/scene/1208.map logicalMapId=1464 sceneFileMapId=1208'
    '[map] NPCs loaded: 9'
    '[map] teleports loaded: 3'
    '[npc] rendered 9 NPCs on map 1464'
)

foreach ($pattern in $probePatterns) {
    if (-not $probeText.Contains($pattern)) {
        throw "Missing expected East Fishing Village probe pattern: $pattern"
    }
}

if ($probeText -match 'stack overflow|love\.draw ERROR|draw failed|update failed|start failed|validation-timeout') {
    throw 'Probe contains failure markers during East Fishing Village validation.'
}

$statePatterns = @(
    'mapId=1464',
    'sceneFileMapId=1208',
    'npcCount=9',
    'teleportCount=3'
)

foreach ($pattern in $statePatterns) {
    if ($stateText -notmatch $pattern) {
        throw "Missing expected East Fishing Village state pattern: $pattern"
    }
}

Write-Host 'east_fishing_village_validation: ok'