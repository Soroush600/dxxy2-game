$path = Join-Path $PSScriptRoot "..\script\HMCJ\character_frame.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local function 打开参战召唤兽属性窗()')) {
    throw "character_frame.lua is missing summon-avatar open helper"
}

if (-not $text.Contains('打开编号 = i')) {
    throw "character_frame.lua does not resolve active summon to a numeric index"
}

if (-not $text.Contains('tp.窗口.召唤兽属性栏:打开(打开编号)')) {
    throw "character_frame.lua does not open summon status window by numeric summon index"
}

if (-not $text.Contains('打开参战召唤兽属性窗()')) {
    throw "character_frame.lua is not invoking summon status popup on summon-avatar click"
}

Write-Host "summon_avatar_click_opens_status_test: ok"
