$path = Join-Path $PSScriptRoot "..\script\HMCJ\mini_map.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('function 场景类_小地图:取玩家像素坐标()')) {
    throw "mini_map.lua is missing unified player-position resolver"
}

if (-not $text.Contains('if type(tp.队伍) == "table" and type(tp.队伍[1]) == "table" and type(tp.队伍[1].角色坐标) == "table" then')) {
    throw "mini_map.lua is missing fallback to tp.队伍[1].角色坐标 for LOVE map state"
}

if (-not $text.Contains('local 玩家坐标 = self:取玩家像素坐标()')) {
    throw "mini_map.lua is not using unified player-position resolver in minimap rendering"
}

Write-Host "mini_map_player_position_source_test: ok"
