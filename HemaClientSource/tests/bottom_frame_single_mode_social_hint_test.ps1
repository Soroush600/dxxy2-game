$path = Join-Path $PSScriptRoot "..\script\HMCJ\bottom_frame.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('单机提示社交功能("单机模式下暂不支持好友功能")')) {
    throw "bottom_frame.lua is missing single-player hint for friend button"
}

if (-not $text.Contains('单机提示社交功能("单机模式下暂不支持组队功能")')) {
    throw "bottom_frame.lua is missing single-player hint for team button"
}

if (-not $text.Contains('单机提示社交功能("单机模式下暂不支持帮派功能")')) {
    throw "bottom_frame.lua is missing single-player hint for guild button"
}

Write-Host "bottom_frame_single_mode_social_hint_test: ok"

