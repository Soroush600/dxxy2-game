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

Assert-Contains $commandText "if self.操作对象>=self.对象上限 then" "battle_command.lua missing final-submit branch"
Assert-Contains $legacyText "if self.操作对象>=self.对象上限 then" "battle_command_legacy.lua missing final-submit branch"
if (($commandText.Split("self.命令版面=false").Count - 1) -lt 2) {
    throw "battle_command.lua must hide command panel in both final-submit branches"
}
if (($legacyText.Split("self.命令版面=false").Count - 1) -lt 2) {
    throw "battle_command_legacy.lua must hide command panel in both final-submit branches"
}
Assert-Contains $commandText "if self.操作对象 > self.对象上限 then" "battle_command.lua missing zero-HP round-end branch"
Assert-Contains $legacyText "if self.操作对象 > self.对象上限 then" "battle_command_legacy.lua missing zero-HP round-end branch"
Assert-Contains $commandText "self.命令版面 = false" "battle_command.lua must hide command panel when zero-HP role skip ends round"
Assert-Contains $legacyText "self.命令版面 = false" "battle_command_legacy.lua must hide command panel when zero-HP role skip ends round"

Write-Host "battle_command_panel_transition_test: ok"
