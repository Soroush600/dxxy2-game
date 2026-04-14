$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -notmatch 'if drawOk and love_game_entry\._proc4GgeReady and not _battleState and not _battleSettlement then[\s\S]*?_drawTopBattleEntryButton\(sw\)') {
    throw "love_game_entry.lua does not draw top battle entry button on proc4 gge overlay path"
}

Write-Host "battle_entry_button_proc4_overlay_test: ok"
