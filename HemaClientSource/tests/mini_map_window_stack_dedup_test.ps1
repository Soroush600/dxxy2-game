$path = Join-Path $PSScriptRoot "..\script\HMCJ\mini_map.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('function 场景类_小地图:从窗口栈移除()')) {
    throw "mini_map.lua is missing a window-stack cleanup helper"
}

if (-not $text.Contains('self:从窗口栈移除()')) {
    throw "mini_map.lua is not cleaning itself out of tp.窗口_ before reuse"
}

Write-Host "mini_map_window_stack_dedup_test: ok"
