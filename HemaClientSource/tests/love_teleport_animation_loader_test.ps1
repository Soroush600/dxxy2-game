$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -match '_mapTeleportAnimWasPrototype') {
    throw "love_game_entry.lua still uses _mapTeleportAnimWasPrototype for teleport animation cloning"
}

if ($loveEntryText -match 'cloneValue\(_mapTeleportAnimWasPrototype\)') {
    throw "love_game_entry.lua still deep-clones teleport was data instead of reusing the shared animation resource"
}

if ($loveEntryText -notmatch 'local _mapTeleportAnim = nil') {
    throw "love_game_entry.lua is missing the shared _mapTeleportAnim cache"
}

if ($loveEntryText -notmatch 'if type\(_mapTeleportAnim\) == "table" then\s*return _mapTeleportAnim') {
    throw "love_game_entry.lua is missing shared teleport animation reuse in _loadMapTeleportAnimation"
}

if ($loveEntryText -notmatch 'if type\(_mapTeleportAnim\) == "table" and type\(_mapTeleportAnim\.更新\) == "function" then') {
    throw "love_game_entry.lua is missing the shared teleport animation update path"
}

Write-Host "love_teleport_animation_loader_test: ok"
