$path = Join-Path $PSScriptRoot "..\script\HMUI\item_bag.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local 关闭按钮命中 = 引擎.鼠标弹起(左键)')) {
    throw "item_bag.lua is missing explicit left-click hit test for close button"
}

if (-not $text.Contains('if 关闭按钮命中 then')) {
    throw "item_bag.lua is missing explicit close-button hit branch"
}

if (-not $text.Contains('self:打开()')) {
    throw "item_bag.lua close-button hit branch does not close item bag"
}

Write-Host "item_bag_close_button_hit_test: ok"

