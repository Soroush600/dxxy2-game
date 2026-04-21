$path = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$entry = Get-Content $path -Raw

if ($entry -match '(?m)^\s*love_game_entry\._drawDialog\(ctrl\)\s*$') {
    throw "love_game_entry still draws the duplicate NPC dialog overlay"
}

if ($entry -notmatch 'button == 2' -and $entry -notmatch '右键') {
    throw "love_game_entry does not appear to route right-click gameplay movement"
}

Write-Host "gameplay_dialog_routing: ok"
