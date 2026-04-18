$path = Join-Path $PSScriptRoot "..\script\HMUI\character_status_bar.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('function 场景类_人物状态栏:确保打开()')) {
    throw "character_status_bar.lua missing ensure-open helper"
}

if (-not $text.Contains('function 场景类_人物状态栏:从窗口栈移除()')) {
    throw "character_status_bar.lua missing window-stack cleanup helper"
}

Write-Host "character_status_bar_ensure_open_test: ok"
