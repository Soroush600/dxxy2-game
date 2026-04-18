$path = Join-Path $PSScriptRoot "..\script\HMCJ\character_frame.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('tp.窗口.人物状态栏:确保打开()')) {
    throw "character_frame.lua does not use 人物状态栏:确保打开() for avatar click"
}

Write-Host "person_avatar_uses_ensure_open_test: ok"
