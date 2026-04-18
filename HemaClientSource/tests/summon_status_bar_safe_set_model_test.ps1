$path = Join-Path $PSScriptRoot "..\script\HMUI\summon_status_bar.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('function 场景类_召唤兽属性栏:安全置形象(来源)')) {
    throw "summon_status_bar.lua is missing safe set-model wrapper"
}

if (-not $text.Contains('local ok, err = pcall(function()')) {
    throw "summon_status_bar.lua safe wrapper does not use pcall"
}

if (-not $text.Contains('self:安全置形象("打开-首次")')) {
    throw "summon_status_bar.lua open path does not route through safe set-model wrapper"
}

Write-Host "summon_status_bar_safe_set_model_test: ok"
