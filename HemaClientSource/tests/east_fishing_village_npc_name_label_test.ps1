$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -match 'local function _drawNpcOverlayMarker\(npc, index, screenX, screenY, font\)\s*[\s\S]*?local label = "NPC" \.\. tostring\(index\)') {
    throw "love_game_entry.lua still hardcodes NPC overlay label as NPC+index"
}

if ($loveEntryText -notmatch 'local label = tostring\(npc\.名称 or \("NPC" \.\. tostring\(index\)\)\)') {
    throw "love_game_entry.lua missing npc name overlay label fallback logic"
}

if ($loveEntryText -match '_drawOverlayLabel\(font, "NPC" \.\. tostring\(i\), npcSX, npcSY - 41, r, g, b\)' -or
    $loveEntryText -match '_drawOverlayLabel\(font, "NPC" \.\. tostring\(i\), npcSX, npcSY \+ _getActorNameOffsetY\(\), r, g, b\)') {
    throw "love_game_entry.lua still hardcodes animated NPC label as NPC+index"
}

if ($loveEntryText -notmatch '_drawOverlayLabel\(font, tostring\(npc\.名称 or \("NPC" \.\. tostring\(i\)\)\), npcSX, npcSY - 41, r, g, b\)' -and
    $loveEntryText -notmatch '_drawOverlayLabel\(font, tostring\(npc\.名称 or \("NPC" \.\. tostring\(i\)\)\), npcSX, npcSY \+ _getActorNameOffsetY\(\), r, g, b\)') {
    throw "love_game_entry.lua missing animated npc name label fallback logic"
}

Write-Host "east_fishing_village_npc_name_label_test: ok"
