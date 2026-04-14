$path = Join-Path $PSScriptRoot "..\script\HMCJ\mini_map.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('function 场景类_小地图:绘制玩家蓝色呼吸灯(角色坐标x, 角色坐标y)')) {
    throw "mini_map.lua is missing the blue breathing marker renderer"
}

$callToken = 'self:绘制玩家蓝色呼吸灯(角色坐标x, 角色坐标y)'
if (-not $text.Contains($callToken)) {
    throw "mini_map.lua is not drawing the player blue breathing marker"
}

$callPos = $text.IndexOf($callToken)
$gatePos = $text.IndexOf('if 当前人物对象~=nil and type(当前人物对象.目标格子) == "table" then')
if ($callPos -lt 0 -or $gatePos -lt 0) {
    throw "mini_map.lua is missing required marker call or target-grid guard"
}

if ($callPos -gt $gatePos) {
    throw "mini_map.lua still gates player marker drawing behind target-grid availability"
}

Write-Host "mini_map_player_marker_breathing_test: ok"
