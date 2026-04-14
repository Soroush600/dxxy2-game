$paths = @(
    (Join-Path $PSScriptRoot "..\script\bootstrap\title.lua"),
    (Join-Path $PSScriptRoot "..\script\bootstrap_legacy\title.lua")
)

foreach ($path in $paths) {
    $text = Get-Content $path -Raw

    $initStart = $text.IndexOf('function 场景类_标题:初始化')
    if ($initStart -lt 0) {
        throw "$path missing 初始化"
    }
    $initBody = $text.Substring($initStart, [Math]::Min(1800, $text.Length - $initStart))
    if ($initBody -match '引擎\.播放视频\(\)') {
        throw "$path still starts video during 初始化"
    }

    if ($text -notmatch 'self\.启动阶段') {
        throw "$path missing startup phase state"
    }

    if ($text -notmatch 'self\.随机背景') {
        throw "$path missing random splash background"
    }

    if ($text -notmatch '引擎\.视频是否播放\(\)') {
        throw "$path missing video completion gate"
    }

    if ($text -notmatch 'menu_ready') {
        throw "$path missing menu_ready phase"
    }

    if ($text -match '12\.png') {
        throw "$path should not include 12.png in splash candidates"
    }
}

$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw
if ($loveEntryText -match 'if proc == 1 and not drawOk then\s+love_game_entry\._drawTitleButtons\(ctrl\)') {
    throw "love_game_entry.lua still renders LOVE fallback title buttons in proc 1"
}

Write-Host "title_intro_flow_test: ok"
