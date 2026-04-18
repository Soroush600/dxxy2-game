$path = Join-Path $PSScriptRoot "..\script\HMUI\character_status_bar.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('function 场景类_人物状态栏:关闭(')) {
    throw "character_status_bar.lua missing explicit close entrypoint"
}

if (-not $text.Contains('self:关闭("')) {
    throw "character_status_bar.lua close interactions are not wired to 关闭()"
}

Write-Host "character_status_bar_explicit_close_test: ok"
