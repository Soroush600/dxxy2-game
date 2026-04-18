$path = Join-Path $PSScriptRoot "..\script\HMCJ\bottom_frame.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local function 打开孩子界面()')) {
    throw "bottom_frame.lua is missing child window open helper"
}

if (-not $text.Contains('self.孩子界面待打开帧数 = 0')) {
    throw "bottom_frame.lua is missing deferred open state for child ui"
}

if (-not $text.Contains('self.孩子界面待打开帧数 = 8')) {
    throw "bottom_frame.lua is missing deferred retry scheduling for child ui"
}

if (-not $text.Contains('local function 确保孩子窗口可用()')) {
    throw "bottom_frame.lua is missing child window ensure helper"
}

if (-not $text.Contains('pcall(require, "script/HMUI/child_ui")')) {
    throw "bottom_frame.lua does not attempt to recreate child window in LOVE mode"
}

if (-not $text.Contains('__bottomframe_child_direct = true')) {
    throw "bottom_frame.lua does not mark stable direct child window instance"
}

if (-not $text.Contains('if type(tp.道具列表) ~= "table" then')) {
    throw "bottom_frame.lua does not guard item list before opening child ui"
}

if (-not $text.Contains('keyax(KEY.Y)')) {
    throw "bottom_frame.lua is missing Alt+Y key chord"
}

if (-not $text.Contains('keytq(KEY.Y)')) {
    throw "bottom_frame.lua is missing Alt+Y key-up fallback"
}

if (-not $text.Contains('打开孩子界面()')) {
    throw "bottom_frame.lua does not open child ui from baby button branch"
}

if (-not $text.Contains('鼠标弹起(左键)')) {
    throw "bottom_frame.lua is missing explicit left-click hit test for baby button"
}

Write-Host "bottom_frame_child_button_opens_ui_test: ok"
