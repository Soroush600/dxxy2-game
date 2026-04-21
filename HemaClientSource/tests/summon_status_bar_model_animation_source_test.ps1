$path = Join-Path $PSScriptRoot "..\script\HMUI\summon_status_bar.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local qmx =')) {
    throw "summon_status_bar.lua missing normal-model lookup binding"
}

if (-not $text.Contains('local function getModelResourceKey(modelData)')) {
    throw "summon_status_bar.lua missing model resource key resolver"
}

if (-not ($text.Contains('local modelLookupChain = {ani, qmx}') -or $text.Contains('local modelLookupChain = {qmx, ani}'))) {
    throw "summon_status_bar.lua missing dual model lookup fallback chain"
}

Write-Host "summon_status_bar_model_animation_source_test: ok"
