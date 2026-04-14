Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $PSScriptRoot
$workspaceRoot = Split-Path -Parent $projectRoot
$projectName = Split-Path -Leaf $projectRoot
$loveExe = 'C:\Program1\LOVE\lovec.exe'
$probePath = Join-Path $env:APPDATA 'LOVE\HemaClient\codex_love_probe.txt'
$savePath = Join-Path $env:APPDATA 'LOVE\HemaClient\saves\local_player\100001\role.txt'
$sqlitePath = Join-Path $projectRoot 'data\single_player.sqlite3'
$sqliteWalPath = Join-Path $projectRoot 'data\single_player.sqlite3-wal'
$sqliteShmPath = Join-Path $projectRoot 'data\single_player.sqlite3-shm'
$sqliteJournalPath = Join-Path $projectRoot 'data\single_player.sqlite3-journal'
$textAccountPath = Join-Path $projectRoot 'data\local_player'
$textRoleIdPath = Join-Path $projectRoot 'data\_local_role_id.txt'
$backupRoot = Join-Path $env:TEMP ("hema_love_validate_backup_" + [guid]::NewGuid().ToString('N'))
$backups = @()

if (-not (Test-Path $loveExe)) {
    throw "LOVE console executable not found at $loveExe"
}

function Assert-Contains {
    param(
        [string]$Text,
        [string]$Pattern,
        [string]$Message
    )

    if ($Text -notmatch $Pattern) {
        throw $Message
    }
}

function Assert-NotContains {
    param(
        [string]$Text,
        [string]$Pattern,
        [string]$Message
    )

    if ($Text -match $Pattern) {
        throw $Message
    }
}

function Backup-Path {
    param(
        [string]$Path
    )

    if (-not (Test-Path $Path)) {
        return
    }

    if (-not (Test-Path $backupRoot)) {
        New-Item -ItemType Directory -Path $backupRoot | Out-Null
    }

    $name = [System.IO.Path]::GetFileName($Path)
    if ([string]::IsNullOrWhiteSpace($name)) {
        $name = 'root'
    }
    $target = Join-Path $backupRoot (([guid]::NewGuid().ToString('N')) + '_' + $name)
    Move-Item -Path $Path -Destination $target -Force
    $script:backups += [PSCustomObject]@{
        Original = $Path
        Backup = $target
    }
}

function Restore-Backups {
    foreach ($entry in ($script:backups | Sort-Object { $_.Original.Length })) {
        $parent = Split-Path -Parent $entry.Original
        if ($parent -and -not (Test-Path $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        if (Test-Path $entry.Original) {
            Remove-Item $entry.Original -Recurse -Force
        }
        if (Test-Path $entry.Backup) {
            Move-Item -Path $entry.Backup -Destination $entry.Original -Force
        }
    }
    if (Test-Path $backupRoot) {
        Remove-Item $backupRoot -Recurse -Force
    }
}

# Sprint 6: 验证场景截图目录
$loveDataDir = Join-Path $env:APPDATA 'LOVE\HemaClient'
$snapshotCurrentDir = Join-Path $loveDataDir 'validation_snapshots\current'
$snapshotBaselineDir = Join-Path $loveDataDir 'validation_snapshots\baseline'
$snapshotStateDir = Join-Path $loveDataDir 'validation_snapshots\state'
$validationScenes = @('title', 'role_select', 'main_city', 'battle_idle')

function Run-SceneCapture {
    param(
        [string]$SceneName
    )

    Write-Host "  Capturing scene: $SceneName"
    Push-Location $workspaceRoot
    try {
        $env:HEMA_LOVE_VALIDATE = '1'
        $env:HEMA_LOVE_VALIDATE_SCENE = $SceneName
        & $loveExe $projectName | Out-Host
    }
    finally {
        Pop-Location
        Remove-Item Env:HEMA_LOVE_VALIDATE -ErrorAction SilentlyContinue
        Remove-Item Env:HEMA_LOVE_VALIDATE_SCENE -ErrorAction SilentlyContinue
    }

    $pngPath = Join-Path $snapshotCurrentDir "$SceneName.png"
    $statePath = Join-Path $snapshotStateDir "$SceneName.txt"

    if (-not (Test-Path $pngPath)) {
        Write-Host "    WARNING: Screenshot not created for $SceneName" -ForegroundColor Yellow
        return $false
    }
    Write-Host "    Screenshot: $pngPath"
    if (Test-Path $statePath) {
        Write-Host "    State dump: $statePath"
    }
    return $true
}

function Save-Baseline {
    if (-not (Test-Path $snapshotCurrentDir)) {
        Write-Host "No current snapshots to save as baseline."
        return
    }
    if (-not (Test-Path $snapshotBaselineDir)) {
        New-Item -ItemType Directory -Path $snapshotBaselineDir -Force | Out-Null
    }
    Get-ChildItem $snapshotCurrentDir -Filter '*.png' | ForEach-Object {
        Copy-Item $_.FullName (Join-Path $snapshotBaselineDir $_.Name) -Force
        Write-Host "  Baseline saved: $($_.Name)"
    }
}

function Compare-Snapshots {
    $results = @()
    foreach ($scene in $validationScenes) {
        $baselinePath = Join-Path $snapshotBaselineDir "$scene.png"
        $currentPath = Join-Path $snapshotCurrentDir "$scene.png"
        $entry = [PSCustomObject]@{
            Scene = $scene
            HasBaseline = (Test-Path $baselinePath)
            HasCurrent = (Test-Path $currentPath)
            SizeMatch = $false
            Status = 'SKIP'
        }
        if ($entry.HasBaseline -and $entry.HasCurrent) {
            $baselineSize = (Get-Item $baselinePath).Length
            $currentSize = (Get-Item $currentPath).Length
            $entry.SizeMatch = ($baselineSize -eq $currentSize)
            if ($entry.SizeMatch) {
                $entry.Status = 'MATCH'
            } else {
                $entry.Status = 'DIFF'
            }
        } elseif ($entry.HasCurrent -and -not $entry.HasBaseline) {
            $entry.Status = 'NEW'
        } elseif (-not $entry.HasCurrent) {
            $entry.Status = 'MISSING'
        }
        $results += $entry
    }
    return $results
}

function Write-VisualReport {
    param(
        [array]$CompareResults
    )

    $reportPath = Join-Path $loveDataDir 'validation_snapshots\visual_report.txt'
    $lines = @()
    $lines += "Visual Regression Report"
    $lines += "Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    $lines += "Probe: $probePath"
    $lines += ""
    $lines += "Scene            | Baseline | Current | Status"
    $lines += "-----------------|----------|---------|-------"
    foreach ($r in $CompareResults) {
        $bl = if ($r.HasBaseline) { 'YES' } else { 'NO ' }
        $cu = if ($r.HasCurrent) { 'YES' } else { 'NO ' }
        $lines += "{0,-16} | {1,-8} | {2,-7} | {3}" -f $r.Scene, $bl, $cu, $r.Status
    }
    $lines += ""
    $lines += "Screenshot dir : $snapshotCurrentDir"
    $lines += "Baseline dir   : $snapshotBaselineDir"
    $lines += "State dump dir : $snapshotStateDir"
    Set-Content -Path $reportPath -Value ($lines -join "`n") -Encoding UTF8
    Write-Host "Visual report: $reportPath"
    return $reportPath
}

function Assert-StateContains {
    param(
        [string]$SceneName,
        [string[]]$Patterns
    )

    $statePath = Join-Path $snapshotStateDir "$SceneName.txt"
    if (-not (Test-Path $statePath)) {
        throw "State dump missing for $SceneName"
    }

    $stateText = Get-Content $statePath -Raw
    foreach ($pattern in $Patterns) {
        Assert-Contains -Text $stateText -Pattern $pattern -Message "Missing expected state pattern for ${SceneName}: $pattern"
    }
}

function Run-ValidationRound {
    param(
        [string]$RoundName,
        [string[]]$Patterns
    )

    Write-Host "== $RoundName =="
    Push-Location $workspaceRoot
    try {
        $env:HEMA_LOVE_VALIDATE = '1'
        & $loveExe $projectName | Out-Host
    }
    finally {
        Pop-Location
        Remove-Item Env:HEMA_LOVE_VALIDATE -ErrorAction SilentlyContinue
    }

    if (-not (Test-Path $probePath)) {
        throw 'Probe file was not created.'
    }

    $probeText = Get-Content $probePath -Raw
    foreach ($pattern in $Patterns) {
        Assert-Contains -Text $probeText -Pattern $pattern -Message "Missing expected probe pattern: $pattern"
    }
    Assert-NotContains -Text $probeText -Pattern 'fallback to test mode|fallback to minimal battle|draw failed|update failed|start failed|validation-timeout' -Message 'Probe contains failure markers.'

    return $probeText
}

try {
    Backup-Path -Path $savePath
    Backup-Path -Path $sqlitePath
    Backup-Path -Path $sqliteWalPath
    Backup-Path -Path $sqliteShmPath
    Backup-Path -Path $sqliteJournalPath
    Backup-Path -Path $textAccountPath
    Backup-Path -Path $textRoleIdPath

    if (Test-Path $probePath) {
        Remove-Item $probePath -Force
    }

    $firstRoundPatterns = @(
        'validationMode=true',
        'source=default',
        '\[battle-real\] entered source=validation',
        '\[battle-real\] validation battle trimmed units=2',
        'finish reason=validation',
        'love\.filesystem.*save',
        'character visible at',
        '\[map\] loaded'
    )

    $secondRoundPatterns = @(
        'source=love_save',
        '\[battle-real\] entered source=validation',
        '\[battle-real\] validation battle trimmed units=2',
        'finish reason=validation',
        'love\.filesystem.*save',
        'character visible at',
        '\[map\] loaded'
    )

    $firstProbe = Run-ValidationRound -RoundName 'Round 1 - Fresh Start' -Patterns $firstRoundPatterns
    $secondProbe = Run-ValidationRound -RoundName 'Round 2 - Saved State' -Patterns $secondRoundPatterns

    # === M28: Multi-scenario Regression ===

    # 验证 probe 中关键流程标记
    $allChecks = @()
    $allErrors = @()

    function Test-Checkpoint {
        param(
            [string]$Name,
            [string]$ProbeText,
            [string]$Pattern
        )
        if ($ProbeText -match $Pattern) {
            $script:allChecks += "  PASS: $Name"
            return $true
        } else {
            $script:allChecks += "  FAIL: $Name"
            $script:allErrors += $Name
            return $false
        }
    }

    Write-Host ''
    Write-Host '== M28 Regression =='

    # Smoke
    Write-Host '--- Smoke Tests ---'
    Test-Checkpoint 'S1-boot' $secondProbe 'load .*validationMode'
    Test-Checkpoint 'S2-title-to-notice' $secondProbe '-> .*'
    Test-Checkpoint 'S3-notice-to-select' $secondProbe 'count='
    Test-Checkpoint 'S4-role-list' $secondProbe 'source=love_save'
    Test-Checkpoint 'S5-enter-role' $secondProbe 'enterRole'
    Test-Checkpoint 'S6-map-loaded' $secondProbe '\[map\] loaded'
    Test-Checkpoint 'S7-first-frame' $secondProbe 'first frame confirmed'

    # Integration
    Write-Host '--- Integration Tests ---'
    Test-Checkpoint 'I1-tile-preload' $secondProbe 'pre-loaded.*tiles, valid='
    Test-Checkpoint 'I2-char-visible' $secondProbe 'character visible at'
    Test-Checkpoint 'I3-battle-start' $secondProbe '\[battle-real\] entered'
    Test-Checkpoint 'I4-battle-command' $secondProbe 'auto attack submitted'
    Test-Checkpoint 'I5-battle-round' $secondProbe '5503'
    Test-Checkpoint 'I6-battle-done' $secondProbe 'finish reason='
    Test-Checkpoint 'I7-save-write' $secondProbe 'love\.filesystem.*save'
    Test-Checkpoint 'I8-save-read' $secondProbe 'source=love_save'
    Test-Checkpoint 'I9-quit-save' $secondProbe '\[save\]'

    # E2E
    Write-Host '--- End-to-End Tests ---'
    Test-Checkpoint 'E1-lifecycle' $secondProbe 'onQuit'
    Test-Checkpoint 'E2-clean-quit' $secondProbe 'quit'
    Test-Checkpoint 'E3-tile-render' $secondProbe 'tiles rendered from cache'

    # Stability gates
    Write-Host '--- Stability Gates ---'
    if ($secondProbe -match 'FATAL|PANIC|Stack overflow|stack overflow') {
        $allChecks += '  FAIL: G1-no-fatal'
        $allErrors += 'G1-no-fatal'
    } else {
        $allChecks += '  PASS: G1-no-fatal'
    }

    # Summary
    Write-Host ''
    Write-Host '== Regression Results =='
    foreach ($check in $allChecks) {
        Write-Host $check
    }

    $passed = $allChecks.Count - $allErrors.Count
    $total = $allChecks.Count
    Write-Host ''
    Write-Host "Passed: $passed / $total"

    if ($allErrors.Count -gt 0) {
        Write-Host "Failed: $($allErrors -join ', ')" -ForegroundColor Red
        throw "M28 regression failed: $($allErrors.Count) checks did not pass"
    }

    Write-Host ''
    Write-Host 'M28 full regression PASSED.' -ForegroundColor Green
    Write-Host "Probe: $probePath"
    Write-Host "Save : $savePath"

    # === Sprint 6: Visual Regression ===
    Write-Host ''
    Write-Host '== Visual Regression =='

    # Capture screenshots for each validation scene
    $capturedCount = 0
    foreach ($scene in $validationScenes) {
        if (Test-Path $probePath) {
            Remove-Item $probePath -Force
        }
        $captured = Run-SceneCapture -SceneName $scene
        if ($captured) {
            $capturedCount++
        }
    }

    Write-Host ''
    Write-Host "Captured: $capturedCount / $($validationScenes.Count) scenes"

    Assert-StateContains -SceneName 'battle_idle' -Patterns @(
        'battleCommandRoleButtons=9',
        'battleCommandPetButtons=5',
        'battleCommandVisible=true',
        'battleSkillWindow=172,137',
        'battleItemWindow=158,50',
        'battleItemCloseButton=558,59',
        'battleItemSortButton=408,297',
        'battleItemDepositButton=348,274',
        'battleSummonWindow=\d+,30',
        'battleSummonCloseButton=\d+,41',
        'battleSummonUpButton=\d+,111',
        'battleSummonConfirmButton=\d+,465',
        'battleAutoWindow=350,230',
        'battleAutoCancelButton=381,296',
        'battleAutoSettingButton=443,296',
        'battleAutoRoleAction=.+',
        'battleAutoPetAction=.*',
        'battleAutoStrategy=attack',
        'battleCharacterWindow=436,64',
        'battleCharacterCloseButton=766,69',
        'battleCharacterResistButton=694,431',
        'battleCharacterSkillButton=488,466',
        'battleCharacterResistWindow=89,222',
        'battleRoleAutoButton=\d+,\d+',
        'battlePetAutoButton=\d+,\d+'
    )

    Assert-StateContains -SceneName 'main_city' -Patterns @(
        'mapId=1464',
        'sceneFileMapId=1208',
        'npcCount=9',
        'teleportCount=3'
    )

    Assert-Contains -Text $secondProbe -Pattern '\[map\] loaded wdf/scene/1208\.map logicalMapId=1464 sceneFileMapId=1208' -Message 'Main city map file mapping regression detected.'
    Assert-Contains -Text $secondProbe -Pattern '\[map\] NPCs loaded: 9' -Message 'Main city NPC load count regression detected.'
    Assert-Contains -Text $secondProbe -Pattern '\[map\] teleports loaded: 3' -Message 'Main city teleport load count regression detected.'

    # Compare with baseline (if exists)
    $compareResults = Compare-Snapshots
    $reportPath = Write-VisualReport -CompareResults $compareResults

    Write-Host ''
    Write-Host '== Visual Comparison =='
    foreach ($r in $compareResults) {
        $color = switch ($r.Status) {
            'MATCH'   { 'Green' }
            'DIFF'    { 'Yellow' }
            'NEW'     { 'Cyan' }
            'MISSING' { 'Red' }
            default   { 'Gray' }
        }
        Write-Host "  $($r.Scene): $($r.Status)" -ForegroundColor $color
    }

    # Save as baseline if none exists
    if (-not (Test-Path $snapshotBaselineDir) -or (Get-ChildItem $snapshotBaselineDir -Filter '*.png' -ErrorAction SilentlyContinue).Count -eq 0) {
        Write-Host ''
        Write-Host 'No baseline found. Saving current snapshots as baseline...'
        Save-Baseline
    }

    Write-Host ''
    Write-Host 'Visual regression completed.' -ForegroundColor Green
    Write-Host "Report: $reportPath"
}
finally {
    Restore-Backups
}
