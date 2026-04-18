$path = Join-Path $PSScriptRoot "..\script\HMCJ\bottom_frame.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('keyaz(KEY.ALT) and keyax(KEY.J)')) {
    throw "bottom_frame.lua is missing Alt+J key chord"
}

if (-not $text.Contains('人物技能栏:打开()')) {
    throw "bottom_frame.lua is missing Alt+J hotkey path for skill panel"
}

Write-Host "bottom_frame_alt_j_hotkey_test: ok"
