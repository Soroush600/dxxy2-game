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

Assert-Contains "tp.窗口.宝宝技能栏:打开(选中)" "summon_status_bar.lua missing skill popup linkage"
Assert-Contains "tp.窗口.宝宝抗性栏:打开(self.选中)" "summon_status_bar.lua missing resistance popup linkage"
Assert-Contains "tp.窗口.召唤兽物品栏:打开(self.选中)" "summon_status_bar.lua missing item popup linkage"
Assert-Contains "tp.窗口.内丹:打开(i,self.选中,当前内丹)" "summon_status_bar.lua missing inner-pill popup linkage"
Assert-Contains "tp.窗口.炼妖:打开()" "summon_status_bar.lua missing refine popup linkage"
Assert-Contains "tp.窗口.支援列表:打开()" "summon_status_bar.lua missing support-list popup linkage"

Write-Host "summon_status_bar_popup_linkage_test: ok"
