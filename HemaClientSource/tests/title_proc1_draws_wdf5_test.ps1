$entryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$entryText = Get-Content $entryPath -Raw

if ($entryText -notmatch 'function love_game_entry\._drawTitleSplashImage\(\)') {
    throw "love_game_entry.lua missing title splash image draw function"
}

if ($entryText -notmatch 'wdf/sui/5\.png') {
    throw "love_game_entry.lua title splash draw does not use wdf/sui/5.png"
}

if ($entryText -notmatch 'if proc == 1 then\s+love_game_entry\._drawTitleSplashImage\(\)\s+end') {
    throw "love_game_entry.lua does not draw title splash image in proc 1"
}

Write-Host "title_proc1_draws_wdf5_test: ok"
