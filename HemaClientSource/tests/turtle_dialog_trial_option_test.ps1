$path = Join-Path $PSScriptRoot "..\script\singleplayer\dialog_service.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('elseif 名称 == "大海龟" then')) {
    throw "dialog_service.lua is missing turtle dialog branch"
}

if (-not $text.Contains('return "要不要来一场比试？", {"开始比试", "我只是看看"}')) {
    throw "dialog_service.lua turtle dialog branch is missing trial option button"
}

Write-Host "turtle_dialog_trial_option_test: ok"
