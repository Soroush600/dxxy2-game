$path = Join-Path $PSScriptRoot "..\script\HMCJ\time_indicator.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('function 系统类_时辰:更新当前时辰()')) {
    throw "time_indicator.lua is missing the local time fallback helper"
}

if (-not $text.Contains('self.序列 = math.floor(((小时 + 1) % 24) / 2) + 1')) {
    throw "time_indicator.lua is missing the local time fallback calculation"
}

if (-not $text.Contains('local 时辰偏移X = 10')) {
    throw "time_indicator.lua is missing the horizontal time-text offset"
}

if (-not $text.Contains('local 时辰偏移Y = -3')) {
    throw "time_indicator.lua is missing the vertical time-text offset"
}

if (-not $text.Contains('self:更新当前时辰()')) {
    throw "time_indicator.lua does not refresh the displayed time period"
}

Write-Host "time_indicator_time_and_offset_test: ok"
