$path = Join-Path $PSScriptRoot "..\script\HMCJ\mini_map.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('if 地图编号 == 1484 then')) {
    throw "mini_map.lua is missing the 1484 -> 1208 scene remap"
}

if (-not $text.Contains('return 1208')) {
    throw "mini_map.lua is not remapping the target scene to 1208"
}

Write-Host "mini_map_scene_id_remap_test: ok"
