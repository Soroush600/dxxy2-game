Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $PSScriptRoot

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

$entryPath = Join-Path $projectRoot "script\bootstrap\love_game_entry.lua"
$entryText = Get-Content $entryPath -Raw

Assert-Contains $entryText "function love_game_entry._drawLayerNPC(m, offsetX, offsetY, sw, sh, useAnimations)" "love_game_entry.lua missing table-bound NPC layer renderer function"
Assert-Contains $entryText "if _mapLayerState.显示NPC then love_game_entry._drawLayerNPC(m, offsetX, offsetY, sw, sh, true) end" "love_game_entry.lua missing NPC layer draw invocation"

Write-Host "love_map_layer_npc_function_binding_test: ok"
