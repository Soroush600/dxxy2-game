$path = Join-Path $PSScriptRoot "..\script\HMCJ\mini_map.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('wdf/scene/smap/smallmapbox.png')) {
    throw "mini_map.lua is not loading the PNG small-map frame"
}

if (-not $text.Contains('wdf/scene/smap/s')) {
    throw "mini_map.lua is not resolving per-scene PNG small maps"
}

if (-not $text.Contains('if self:检查点(x,y) and mouseb(1) then')) {
    throw "mini_map.lua is missing in-window right-click close behavior"
}

if (-not $text.Contains('if not self.使用场景小地图 then')) {
    throw "mini_map.lua is not gating legacy minimap controls in smap mode"
}

if (-not $text.Contains('function 场景类_小地图:确保打开(map,世界)')) {
    throw "mini_map.lua is missing the explicit ensure-open flow for smap mode"
}

if (-not $text.Contains('function 场景类_小地图:关闭()')) {
    throw "mini_map.lua is missing the explicit close flow for smap mode"
}

Write-Host "mini_map_smap_popup_test: ok"
