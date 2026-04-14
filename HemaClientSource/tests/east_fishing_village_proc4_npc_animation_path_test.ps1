$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -notmatch 'if proc == 4 and _mapState and type\(_mapState\) == "table" then[\s\S]*?if type\(_mapState\.npcs\) == "table" then[\s\S]*?npc\.anim and type\(npc\.anim\.更新\) == "function"') {
    throw "love_game_entry.lua is missing proc4 NPC animation updates after map load"
}

if ($loveEntryText -match 'if drawOk and love_game_entry\._proc4GgeReady and not _battleState and not _battleSettlement then[\s\S]*?_drawNpcOverlayMarker\(npc, index, npcSX, npcSY, overlayFont\)') {
    throw "love_game_entry.lua still renders marker-only NPC overlays in steady proc4 path"
}

if ($loveEntryText -notmatch 'if drawOk and love_game_entry\._proc4GgeReady and not _battleState and not _battleSettlement then[\s\S]*?_drawLayerNPC\(_mapState, offsetX, offsetY, sw, sh, true\)') {
    throw "love_game_entry.lua does not draw animated NPCs in steady proc4 path"
}

Write-Host "east_fishing_village_proc4_npc_animation_path_test: ok"
