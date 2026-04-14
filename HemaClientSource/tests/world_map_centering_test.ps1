$path = Join-Path $PSScriptRoot "..\script\HMCJ\world_map.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('function 场景类_世界大地图:重新计算位置()')) {
    throw "world_map.lua is missing the centering helper"
}

if (-not $text.Contains('self.x = math.floor((全局游戏宽度 - 848) / 2 - 50)')) {
    throw "world_map.lua does not center horizontally using 全局游戏宽度"
}

if (-not $text.Contains('self.y = math.floor((全局游戏高度 - 465) / 2 - 25)')) {
    throw "world_map.lua does not center vertically using 全局游戏高度"
}

if (-not $text.Contains('self:重新计算位置()')) {
    throw "world_map.lua does not recenter when opening"
}

Write-Host "world_map_centering_test: ok"
