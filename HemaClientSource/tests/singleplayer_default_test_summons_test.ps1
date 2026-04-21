$path = Join-Path $PSScriptRoot "..\script\singleplayer\role_summon_defaults.lua"
$text = Get-Content $path -Raw
$systemServicePath = Join-Path $PSScriptRoot "..\script\singleplayer\system_service.lua"
$systemServiceText = Get-Content $systemServicePath -Raw

if (-not $text.Contains('function role_summon_defaults.构造默认测试召唤兽列表')) {
    throw "role_summon_defaults.lua missing default test summon list constructor"
}

if (-not $text.Contains('模型 = "猴精"') -or -not $text.Contains('等级 = 120') -or -not $text.Contains('转生 = 3')) {
    throw "role_summon_defaults.lua missing 3转120级猴精 defaults"
}

if (-not $text.Contains('模型 = "飞鱼"')) {
    throw "role_summon_defaults.lua missing 飞鱼 defaults"
}

if (-not $text.Contains('模型 = "毒蛇"')) {
    throw "role_summon_defaults.lua missing 毒蛇 defaults"
}

if (-not $text.Contains('{技能 = "天魔解体", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0}')) {
    throw "role_summon_defaults.lua missing 法丹 baseline entry"
}

if (-not $text.Contains('{技能 = "浩然正气", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0}')) {
    throw "role_summon_defaults.lua missing 物理丹 baseline entry"
}

if (-not $text.Contains('function role_summon_defaults.补齐默认测试召唤兽(角色数据, 种子)')) {
    throw "role_summon_defaults.lua missing summon backfill helper for existing test players"
}

if (-not $systemServiceText.Contains('角色召唤默认.补齐默认测试召唤兽(角色数据, 角色数据.账号)')) {
    throw "system_service.lua missing default summon backfill hook"
}

Write-Host "singleplayer_default_test_summons_test: ok"
