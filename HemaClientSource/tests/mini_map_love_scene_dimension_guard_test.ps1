$path = Join-Path $PSScriptRoot "..\script\HMCJ\mini_map.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local 当前地图尺寸 = (self.地图编号==tp.当前地图 and type(tp.场景) == "table" and type(tp.场景.地图) == "table") and tp.场景.地图 or 地图宽高表[self.地图编号]')) {
    throw "mini_map.lua is missing the LOVE-safe scene dimension guard"
}

if (-not $text.Contains('if type(当前地图尺寸) ~= "table" then')) {
    throw "mini_map.lua is missing fallback protection when scene dimensions are unavailable"
}

Write-Host "mini_map_love_scene_dimension_guard_test: ok"
