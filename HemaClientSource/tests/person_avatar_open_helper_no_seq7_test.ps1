$path = Join-Path $PSScriptRoot "..\script\HMCJ\character_frame.lua"
$text = Get-Content $path -Raw

$start = $text.IndexOf('local function 打开人物属性窗()')
if ($start -lt 0) {
  throw "character_frame.lua missing 打开人物属性窗 helper"
}
$end = $text.IndexOf('end', $start)
if ($end -lt 0) {
  throw "character_frame.lua malformed 打开人物属性窗 helper"
}
$segment = $text.Substring($start, [Math]::Min(500, $text.Length - $start))

if ($segment.Contains('发送数据(7)')) {
  throw "character_frame.lua still sends packet 7 in 打开人物属性窗 helper"
}

if (-not $segment.Contains('tp.窗口.人物状态栏:打开()')) {
  throw "character_frame.lua helper does not directly open 人物状态栏"
}

Write-Host "person_avatar_open_helper_no_seq7_test: ok"
