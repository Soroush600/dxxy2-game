$path = Join-Path $PSScriptRoot "..\script\HMCJ\character_frame.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local function 打开人物属性窗()')) {
    throw "character_frame.lua is missing person-avatar open helper"
}

if (-not $text.Contains('local 人物头像命中 = 引擎.鼠标弹起(左键)')) {
    throw "character_frame.lua is missing explicit left-click hit check for person avatar"
}

if (-not $text.Contains('打开人物属性窗()')) {
    throw "character_frame.lua is not invoking person status popup on avatar click"
}

Write-Host "person_avatar_click_opens_status_test: ok"
