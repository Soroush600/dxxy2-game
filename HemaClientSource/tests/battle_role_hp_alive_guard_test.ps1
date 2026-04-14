$servicePath = Join-Path $PSScriptRoot "..\script\singleplayer\battle_service.lua"
$serviceText = Get-Content $servicePath -Raw

if (-not $serviceText.Contains('local 角色最大气血 = math.max(1, tonumber(角色.最大气血 or 100) or 100)')) {
    throw "battle_service.lua is missing role max HP normalization guard"
}
if (-not $serviceText.Contains('local 角色当前气血 = math.max(0, math.min(角色最大气血, tonumber(角色.气血 or 100) or 100))')) {
    throw "battle_service.lua must allow role current HP to be 0 when entering battle"
}
if (-not $serviceText.Contains('气血 = 角色当前气血')) {
    throw "battle_service.lua role battle payload does not use normalized current HP"
}
if (-not $serviceText.Contains('local function 取单机战斗命令单位序号(战斗, 队伍)')) {
    throw "battle_service.lua is missing command unit selector"
}
if (-not $serviceText.Contains('if 气血 > 0 or 单位.来源 == "角色" then')) {
    throw "battle_service.lua command unit selector must include role when HP is 0"
}
if (-not $serviceText.Contains('return 取单机战斗命令单位序号(战斗, 1)')) {
    throw "battle_service.lua current command fallback must use command unit selector"
}
if (-not $serviceText.Contains('上下文.当前命令单位 = 取单机战斗命令单位序号(上下文, 1)')) {
    throw "battle_service.lua context init must use command unit selector"
}
if (-not $serviceText.Contains('战斗.当前命令单位 = 取单机战斗命令单位序号(战斗, 1)')) {
    throw "battle_service.lua round update must use command unit selector"
}

Write-Host "battle_role_hp_alive_guard_test: ok"
