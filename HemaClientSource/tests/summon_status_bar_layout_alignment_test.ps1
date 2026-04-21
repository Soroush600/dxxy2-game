Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$path = Join-Path $PSScriptRoot "..\script\HMUI\summon_status_bar.lua"
$text = Get-Content $path -Raw

function Assert-Contains {
    param(
        [string]$Pattern,
        [string]$Message
    )

    if (-not $text.Contains($Pattern)) {
        throw $Message
    }
}

Assert-Contains 'local 召唤兽弹窗布局 = {' "summon_status_bar.lua missing summon layout contract table"
Assert-Contains '关闭按钮 = {x =' "summon_status_bar.lua missing close button layout"
Assert-Contains '排列按钮 = {x =' "summon_status_bar.lua missing sort button layout"
Assert-Contains '上翻按钮 = {x =' "summon_status_bar.lua missing scroll-up button layout"
Assert-Contains '下翻按钮 = {x =' "summon_status_bar.lua missing scroll-down button layout"
Assert-Contains '还原按钮 = {x =' "summon_status_bar.lua missing restore button layout"
Assert-Contains '待机按钮 = {x =' "summon_status_bar.lua missing standby button layout"
Assert-Contains '改名按钮 = {x =' "summon_status_bar.lua missing rename button layout"
Assert-Contains '放生按钮 = {x =' "summon_status_bar.lua missing release button layout"
Assert-Contains '驯养按钮 = {x =' "summon_status_bar.lua missing tame button layout"
Assert-Contains '物品按钮 = {x =' "summon_status_bar.lua missing item button layout"
Assert-Contains '炼妖按钮 = {x =' "summon_status_bar.lua missing refine button layout"
Assert-Contains '抗性按钮 = {x =' "summon_status_bar.lua missing resistance button layout"
Assert-Contains '技能按钮 = {x =' "summon_status_bar.lua missing skill button layout"
Assert-Contains '列表起点 = {x =' "summon_status_bar.lua missing summon list origin"
Assert-Contains '列表可视数量 =' "summon_status_bar.lua missing summon list visible count"
Assert-Contains '名称输入 = {x =' "summon_status_bar.lua missing name input layout"
Assert-Contains '形象位置 = {x =' "summon_status_bar.lua missing model position layout"
Assert-Contains '经验条 = {x =' "summon_status_bar.lua missing exp bar layout"
Assert-Contains '内丹按钮 = {x =' "summon_status_bar.lua missing inner-pill button layout"

Write-Host "summon_status_bar_layout_alignment_test: ok"
