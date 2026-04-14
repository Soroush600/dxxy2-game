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

function Assert-NotContains {
    param(
        [string]$Text,
        [string]$Pattern,
        [string]$Message
    )
    if ($Text.Contains($Pattern)) {
        throw $Message
    }
}

$commandPath = Join-Path $PSScriptRoot "..\script\battle\battle_command.lua"
$legacyPath = Join-Path $PSScriptRoot "..\script\battle\battle_command_legacy.lua"
$commandText = Get-Content $commandPath -Raw
$legacyText = Get-Content $legacyPath -Raw

Assert-Contains $commandText "local 当前单位, 当前操作编号 = self:取当前操作单位()" "battle_command.lua must use current-unit helper in command panel update"
Assert-Contains $legacyText "local 当前单位, 当前操作编号 = self:取当前操作单位()" "battle_command_legacy.lua must use current-unit helper in command panel update"
Assert-Contains $commandText 'local 当前单位类型 = type(当前单位) == "table"' "battle_command.lua must derive panel type from current unit"
Assert-Contains $legacyText 'local 当前单位类型 = type(当前单位) == "table"' "battle_command_legacy.lua must derive panel type from current unit"
Assert-Contains $commandText 'if 当前单位类型=="角色" and not 当前单位自动 then' "battle_command.lua must route role buttons by current unit type"
Assert-Contains $legacyText 'if 当前单位类型=="角色" and not 当前单位自动 then' "battle_command_legacy.lua must route role buttons by current unit type"
Assert-Contains $commandText 'if 当前单位类型=="bb" and not 当前单位自动 then' "battle_command.lua must route pet buttons by current unit type"
Assert-Contains $legacyText 'if 当前单位类型=="bb" and not 当前单位自动 then' "battle_command_legacy.lua must route pet buttons by current unit type"
Assert-Contains $commandText "local 显示单位 = self:取当前操作单位()" "battle_command.lua draw path must use current-unit helper"
Assert-Contains $legacyText "local 显示单位 = self:取当前操作单位()" "battle_command_legacy.lua draw path must use current-unit helper"

Assert-NotContains $commandText 'if self.参战单位[self.单位编号[self.操作对象]] ~= nil and self.参战单位[self.单位编号[self.操作对象]].数据.类型=="角色"' "battle_command.lua must not hardcode role panel branch by direct index"
Assert-NotContains $legacyText 'if self.参战单位[self.单位编号[self.操作对象]] ~= nil and self.参战单位[self.单位编号[self.操作对象]].数据.类型=="角色"' "battle_command_legacy.lua must not hardcode role panel branch by direct index"

Write-Host "battle_command_current_unit_routing_test: ok"
