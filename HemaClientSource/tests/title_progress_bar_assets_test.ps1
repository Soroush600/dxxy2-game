$entryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$entryText = Get-Content $entryPath -Raw

if (-not $entryText.Contains('wdf/sui/03.png')) {
    throw "love_game_entry.lua missing progress bar base image 03.png"
}

if (-not $entryText.Contains('wdf/sui/02.png')) {
    throw "love_game_entry.lua missing progress bar fill image 02.png"
}

if (-not $entryText.Contains('适配矩形(适配参数, 145, 640')) {
    throw "love_game_entry.lua missing progress bar base layout at (145,640)"
}

if (-not $entryText.Contains('适配矩形(适配参数, 230, 660')) {
    throw "love_game_entry.lua missing progress fill layout at (230,660)"
}

if (-not $entryText.Contains('math.min(597')) {
    throw "love_game_entry.lua missing progress cap at 597"
}

Write-Host "title_progress_bar_assets_test: ok"
