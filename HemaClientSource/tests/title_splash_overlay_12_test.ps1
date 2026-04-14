$entryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$entryText = Get-Content $entryPath -Raw

if ($entryText -notmatch 'wdf/sui/12\.png') {
    throw "love_game_entry.lua does not reference wdf/sui/12.png for title overlay"
}

if ($entryText -notmatch 'love_game_entry\._titleOverlayImage') {
    throw "love_game_entry.lua missing title overlay image cache field"
}

if ($entryText -notmatch 'love\.graphics\.draw\(overlayImage, sw / 2, sh / 2, 0, scale, scale, iw / 2, ih / 2\)') {
    throw "love_game_entry.lua missing overlay draw call aligned with title splash base image"
}

Write-Host "title_splash_overlay_12_test: ok"
