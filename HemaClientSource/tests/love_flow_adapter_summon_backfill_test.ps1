$path = Join-Path $PSScriptRoot "..\script\bootstrap\love_flow_adapter.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local 角色召唤默认 = require("script/singleplayer/role_summon_defaults")')) {
    throw "love_flow_adapter.lua missing summon defaults dependency"
}

if (-not $text.Contains('if type(角色召唤默认) == "table" and type(角色召唤默认.补齐默认测试召唤兽) == "function" then')) {
    throw "love_flow_adapter.lua missing summon backfill guard"
}

if (-not $text.Contains('角色召唤默认.补齐默认测试召唤兽(roleData, account .. ":" .. tostring(roleId))')) {
    throw "love_flow_adapter.lua missing summon backfill invocation in enterRole"
}

Write-Host "love_flow_adapter_summon_backfill_test: ok"
