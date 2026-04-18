$path = Join-Path $PSScriptRoot "..\script\HMUI\character_status_bar.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('self._打开冷却')) {
    throw "character_status_bar.lua missing open-click cooldown state"
}

if (-not $text.Contains('local 可处理点击 = (self._打开冷却 or 0) <= 0')) {
    throw "character_status_bar.lua missing click guard expression"
}

if (-not $text.Contains('写入人物状态探针("关闭 来源=')) {
    throw "character_status_bar.lua missing close-source probe logging"
}

Write-Host "character_status_bar_open_cooldown_probe_test: ok"
