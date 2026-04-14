$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -notmatch 'if love_game_entry\._teleportScreenPositions and _mapState and y > 68 and not _isRightClickButton\(button\) then') {
    throw "love_game_entry.lua teleport hit testing still blocks right-click movement"
}

if ($loveEntryText -notmatch 'if love_game_entry\._npcScreenPositions and _mapState and y > 68 and not _isRightClickButton\(button\) then') {
    throw "love_game_entry.lua NPC hit testing still blocks right-click movement"
}

if ($loveEntryText -notmatch 'love_game_entry\._npcScreenPositions\[i\] = \{x = npcSX, y = npcSY, radius = hitRadius, data = npc\}') {
    throw "love_game_entry.lua is missing stored NPC hit radius"
}

if ($loveEntryText -notmatch 'local hitRadius = 18') {
    throw "love_game_entry.lua is missing the NPC hit radius definition"
}

if ($loveEntryText -notmatch 'local radius = tonumber\(npcPos\.radius or 18\) or 18') {
    throw "love_game_entry.lua still uses a hard-coded NPC click radius"
}

Write-Host "love_map_click_priority_test: ok"
