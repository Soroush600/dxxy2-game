$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -notmatch 'if love_game_entry\._teleportScreenPositions and (?:_mapState|clickMapState) and y > 68 and not (?:_isRightClickButton|love_game_entry\._isRightClickButton)\(button\) then') {
    throw "love_game_entry.lua teleport hit testing still blocks right-click movement"
}

if ($loveEntryText -notmatch 'if love_game_entry\._npcScreenPositions and (?:_mapState|clickMapState) and y > 68 and not (?:_isRightClickButton|love_game_entry\._isRightClickButton)\(button\) then') {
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

if ($loveEntryText -notmatch 'local chatHit = love_game_entry\._isProc4ChatHit\(ctrl, x, y\)') {
    throw "love_game_entry.lua is missing explicit proc4 chat-hit result capture"
}

if ($loveEntryText -notmatch 'if chatHit then[\s\S]*?ctrl\.选中UI = true[\s\S]*?return[\s\S]*?end') {
    throw "love_game_entry.lua no longer short-circuits explicit chat area clicks"
}

if ($loveEntryText -notmatch 'if not chatHit then[\s\S]*?_clearProc4ChatFocus\(ctrl\)') {
    throw "love_game_entry.lua does not clear chat focus before map movement when click is outside chat area"
}

if ($loveEntryText -notmatch 'local topY = math\.floor\(charScreenY - 100 - totalHeight\)') {
    throw "love_game_entry.lua player bubble is no longer anchored to the player Y position"
}

if ($loveEntryText -notmatch 'local bx = math\.floor\(charScreenX - layout\.w / 2\)') {
    throw "love_game_entry.lua player bubble is no longer anchored to the player X position"
}

Write-Host "love_map_click_priority_test: ok"
