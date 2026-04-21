$loginPath = Join-Path $PSScriptRoot "..\script\singleplayer\system_child_login.lua"
$loginText = Get-Content $loginPath -Raw
$servicePath = Join-Path $PSScriptRoot "..\script\singleplayer\system_service.lua"
$serviceText = Get-Content $servicePath -Raw

if (-not $serviceText.Contains('确保单机扩展数据 = 确保单机扩展数据')) {
    throw "system_service.lua missing ensure-extension dependency injection for child login module"
}

if (-not $loginText.Contains('local 确保单机扩展数据 = 共享.确保单机扩展数据')) {
    throw "system_child_login.lua missing ensure-extension import"
}

if (-not $loginText.Contains('if type(确保单机扩展数据) == "function" then')) {
    throw "system_child_login.lua missing ensure-extension guard"
}

if (-not $loginText.Contains('确保单机扩展数据(角色数据)')) {
    throw "system_child_login.lua missing ensure-extension invocation in login flow"
}

Write-Host "singleplayer_login_summon_backfill_hook_test: ok"
