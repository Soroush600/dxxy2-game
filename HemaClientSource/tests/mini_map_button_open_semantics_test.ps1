$miniMapPath = Join-Path $PSScriptRoot "..\script\HMCJ\mini_map.lua"
$timeIndicatorPath = Join-Path $PSScriptRoot "..\script\HMCJ\time_indicator.lua"

$miniMapText = Get-Content $miniMapPath -Raw
$timeIndicatorText = Get-Content $timeIndicatorPath -Raw

if (-not $miniMapText.Contains('function 场景类_小地图:确保打开(map,世界)')) {
    throw "mini_map.lua is missing an explicit ensure-open entrypoint"
}

if (-not $miniMapText.Contains('function 场景类_小地图:关闭()')) {
    throw "mini_map.lua is missing an explicit close entrypoint"
}

if (-not $timeIndicatorText.Contains('tp.窗口.小地图:确保打开(tp.当前地图)')) {
    throw "time_indicator.lua is still toggling the minimap instead of ensuring it opens"
}

Write-Host "mini_map_button_open_semantics_test: ok"
