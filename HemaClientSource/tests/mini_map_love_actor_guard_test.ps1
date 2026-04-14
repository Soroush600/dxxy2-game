$path = Join-Path $PSScriptRoot "..\script\HMCJ\mini_map.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local 当前人物对象 = (type(tp.场景) == "table" and type(tp.场景.人物) == "table") and tp.场景.人物 or nil')) {
    throw "mini_map.lua is missing the LOVE-safe actor guard"
}

if (-not $text.Contains('if 当前人物对象~=nil and type(当前人物对象.目标格子) == "table" then')) {
    throw "mini_map.lua is missing the guarded actor target-grid access"
}

Write-Host "mini_map_love_actor_guard_test: ok"
