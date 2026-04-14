$path = Join-Path $PSScriptRoot "..\script\HMCJ\time_indicator.lua"
$text = Get-Content $path -Raw

if ($text -notmatch 'function 系统类_时辰:收起礼包面板\(\)') {
    throw "time_indicator.lua is missing the panel reset helper"
}

if (-not $text.Contains('self:收起礼包面板()')) {
    throw "time_indicator.lua does not call 收起礼包面板() during initialization or refresh"
}

if (-not $text.Contains('btn.显示进程 = 1')) {
    throw "time_indicator.lua does not reset button state"
}

Write-Host "time_indicator_default_collapsed_test: ok"
