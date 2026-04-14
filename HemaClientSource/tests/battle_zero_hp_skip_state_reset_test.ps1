Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Assert-Contains {
    param(
        [string]$Text,
        [string]$Pattern,
        [string]$Message
    )
    if (-not $Text.Contains($Pattern)) {
        throw $Message
    }
}

$commandPath = Join-Path $PSScriptRoot "..\script\battle\battle_command.lua"
$legacyPath = Join-Path $PSScriptRoot "..\script\battle\battle_command_legacy.lua"
$commandText = Get-Content $commandPath -Raw
$legacyText = Get-Content $legacyPath -Raw

Assert-Contains $commandText "function 战斗命令类:检查人物零血出手并跳过()" "battle_command.lua missing zero-HP skip guard"
Assert-Contains $legacyText "function 战斗命令类:检查人物零血出手并跳过()" "battle_command_legacy.lua missing zero-HP skip guard"

Assert-Contains $commandText "if self.操作对象 > self.对象上限 then" "battle_command.lua missing skip round-end branch"
Assert-Contains $legacyText "if self.操作对象 > self.对象上限 then" "battle_command_legacy.lua missing skip round-end branch"
Assert-Contains $commandText "self.命令版面 = false" "battle_command.lua must hide panel when skip ends round"
Assert-Contains $legacyText "self.命令版面 = false" "battle_command_legacy.lua must hide panel when skip ends round"

Assert-Contains $commandText "self:关闭其它界面()" "battle_command.lua must close sub-panels after skip when round continues"
Assert-Contains $legacyText "self:关闭其它界面()" "battle_command_legacy.lua must close sub-panels after skip when round continues"
Assert-Contains $commandText "self.命令版面 = true" "battle_command.lua must re-open command panel for next unit after skip"
Assert-Contains $legacyText "self.命令版面 = true" "battle_command_legacy.lua must re-open command panel for next unit after skip"
Assert-Contains $commandText "self.命令类型 =" "battle_command.lua must reset command type after skip"
Assert-Contains $legacyText "self.命令类型 =" "battle_command_legacy.lua must reset command type after skip"
Assert-Contains $commandText 'self.命令参数 = ""' "battle_command.lua must clear command params after skip"
Assert-Contains $legacyText 'self.命令参数 = ""' "battle_command_legacy.lua must clear command params after skip"

Write-Host "battle_zero_hp_skip_state_reset_test: ok"
