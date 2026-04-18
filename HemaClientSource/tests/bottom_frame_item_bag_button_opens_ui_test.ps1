$path = Join-Path $PSScriptRoot "..\script\HMCJ\bottom_frame.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local function 确保道具行囊窗口可用()')) {
    throw "bottom_frame.lua is missing item bag ensure helper"
}

if (-not $text.Contains('local function 打开道具行囊()')) {
    throw "bottom_frame.lua is missing item bag open helper"
}

if (-not $text.Contains('pcall(require, "script/HMUI/item_bag")')) {
    throw "bottom_frame.lua does not attempt to recreate item bag window in LOVE mode"
}

if (-not $text.Contains('self.道具行囊待打开帧数 = 8')) {
    throw "bottom_frame.lua is missing deferred retry scheduling for item bag"
}

if (-not $text.Contains('elseif self.UI_道具:事件判断() or (keyaz(KEY.ALT) and keyax(KEY.E))or (keyaz(KEY.ALT) and keyax(KEY.I)) and not tp.消息栏焦点  then')) {
    throw "bottom_frame.lua is missing item button / Alt+E branch"
}

if (-not $text.Contains('if not 打开道具行囊() then')) {
    throw "bottom_frame.lua does not open item bag directly from item button branch"
}

Write-Host "bottom_frame_item_bag_button_opens_ui_test: ok"

