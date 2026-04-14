$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -notmatch 'if _mapLayerState\.显示HUD then _drawLayerHUD\(ctrl, m, offsetX, sw, sh\) end') {
    throw "love_game_entry.lua missing HUD draw hook in map render path"
}

if ($loveEntryText -notmatch 'love_game_entry\._battleButton = \{x = .*?, y = .*?, w = .*?, h = .*?\}') {
    throw "love_game_entry.lua missing battle button hitbox assignment in debug HUD"
}

if ($loveEntryText -notmatch '进入战斗\(F6\)') {
    throw "love_game_entry.lua missing battle entry button label in debug HUD"
}

Write-Host "battle_entry_button_debug_panel_test: ok"
