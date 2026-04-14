$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -notmatch '_drawTopBattleEntryButton\s*=\s*function\(sw\)') {
    throw "love_game_entry.lua missing top battle entry button draw function"
}

if ($loveEntryText -notmatch 'local buttonText = "进入战斗"') {
    throw "love_game_entry.lua missing top battle entry button label"
}

if ($loveEntryText -notmatch 'if not _battleState then _drawTopBattleEntryButton\(sw\) end') {
    throw "love_game_entry.lua missing top battle entry button draw hook in map scene"
}

if ($loveEntryText -notmatch 'if _battleState and _battleState.mode == "real" then') {
    throw "love_game_entry.lua missing dedicated real battle draw branch"
}

if ($loveEntryText -notmatch 'drawRealBattleFailurePanel\(\)') {
    throw "love_game_entry.lua missing real battle draw failure guard"
}

if ($loveEntryText -notmatch 'if not ok and _battleState then\s*_battleState\.drawError = tostring\(err\)') {
    throw "love_game_entry.lua missing real battle draw error capture"
}

Write-Host "battle_entry_button_top_overlay_test: ok"
