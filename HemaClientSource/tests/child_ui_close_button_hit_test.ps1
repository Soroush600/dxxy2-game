$path = Join-Path $PSScriptRoot "..\script\HMUI\child_ui.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('self.资源组[2]:更新(x,y)')) {
    throw "child_ui.lua is missing close-button update call"
}

if (-not $text.Contains('local 关闭按钮命中 = 引擎.鼠标弹起(左键)')) {
    throw "child_ui.lua is missing explicit left-click hit test for close button"
}

if (-not $text.Contains('if 关闭按钮命中 or self.资源组[2]:事件判断() then')) {
    throw "child_ui.lua is missing close-button event branch"
}

if (-not $text.Contains('self:打开()')) {
    throw "child_ui.lua close-button branch does not close window"
}

Write-Host "child_ui_close_button_hit_test: ok"

