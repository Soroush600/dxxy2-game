$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

# Regression guard:
# when rebuilding click-move path while already moving, skip the first node
# if it is the current start-grid center.
if ($loveEntryText -notmatch 'if #normalizedPath > 1 then') {
    throw "love_game_entry.lua is missing first-node guard before path simplify"
}
if ($loveEntryText -notmatch 'first\.x == startGridX \* 20' -or $loveEntryText -notmatch 'first\.y == startGridY \* 20') {
    throw "love_game_entry.lua does not compare first node with current start-grid center"
}
if ($loveEntryText -notmatch 'table\.remove\(normalizedPath, 1\)') {
    throw "love_game_entry.lua does not skip the current-grid first node in move path"
}

Write-Host "love_player_click_reverse_flicker_test: ok"
