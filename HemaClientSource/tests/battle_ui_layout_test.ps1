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

$layoutPath = Join-Path $projectRoot "script\battle\battle_ui_layout.lua"
$layoutText = Get-Content $layoutPath -Raw
Assert-Contains $layoutText "function 战斗界面布局.取命令面板坐标()" "battle_ui_layout.lua missing command panel function"
Assert-Contains $layoutText "return 730, 185" "battle_ui_layout.lua missing command panel default"
Assert-Contains $layoutText "function 战斗界面布局.取命令按钮数量()" "battle_ui_layout.lua missing button count function"
Assert-Contains $layoutText "return 9, 5" "battle_ui_layout.lua missing button counts"
Assert-Contains $layoutText "return 172, 137" "battle_ui_layout.lua missing skill window default"
Assert-Contains $layoutText "return 158, 50" "battle_ui_layout.lua missing item window default"
Assert-Contains $layoutText "return 350, 230" "battle_ui_layout.lua missing auto window default"
Assert-Contains $layoutText "return 436, 64" "battle_ui_layout.lua missing character window default"
Assert-Contains $layoutText "math.floor(宽度 / 2 - 213), 30" "battle_ui_layout.lua missing summon window default"
Assert-Contains $layoutText "人物抗性栏" "battle_ui_layout.lua missing character resistance window default"
Assert-Contains $layoutText "function 战斗界面布局.取道具栏控件坐标(名称)" "battle_ui_layout.lua missing item control positions"
Assert-Contains $layoutText "function 战斗界面布局.取主场景控件坐标(名称)" "battle_ui_layout.lua missing battle scene control positions"
Assert-Contains $layoutText "function 战斗界面布局.取道具栏分页坐标(转生, 名称)" "battle_ui_layout.lua missing item page positions"
Assert-Contains $layoutText "function 战斗界面布局.取召唤栏控件坐标(名称)" "battle_ui_layout.lua missing summon control positions"
Assert-Contains $layoutText "function 战斗界面布局.取召唤栏显示坐标(名称, 序号)" "battle_ui_layout.lua missing summon display positions"
Assert-Contains $layoutText "function 战斗界面布局.取自动栏控件坐标(名称)" "battle_ui_layout.lua missing auto control positions"
Assert-Contains $layoutText "function 战斗界面布局.取自动栏显示坐标(名称)" "battle_ui_layout.lua missing auto text positions"
Assert-Contains $layoutText "function 战斗界面布局.取人物栏控件坐标(名称)" "battle_ui_layout.lua missing character control positions"
Assert-Contains $layoutText "function 战斗界面布局.取人物栏显示坐标(名称)" "battle_ui_layout.lua missing character display positions"

$commandPath = Join-Path $projectRoot "script\battle\battle_command.lua"
$commandText = Get-Content $commandPath -Raw
Assert-Contains $commandText "self.人物资源组[9]:更新1(x,y)" "battle_command.lua missing role auto update"
Assert-Contains $commandText "self.召唤兽资源组[5]:更新1(x,y)" "battle_command.lua missing pet auto update"
Assert-Contains $commandText "self.人物资源组[9]:事件判断()" "battle_command.lua missing role auto click"
Assert-Contains $commandText "self.召唤兽资源组[5]:事件判断()" "battle_command.lua missing pet auto click"
Assert-Contains $commandText "for i = 1, 9 do" "battle_command.lua missing role draw loop"
Assert-Contains $commandText "for i = 1, 5 do" "battle_command.lua missing pet draw loop"

$autoBarPath = Join-Path $projectRoot "script\battle\battle_auto_bar.lua"
$autoBarText = Get-Content $autoBarPath -Raw
Assert-Contains $autoBarText "function 场景类_战斗自动栏:取自动策略()" "battle_auto_bar.lua missing auto strategy function"
Assert-Contains $autoBarText "function 场景类_战斗自动栏:切换自动策略()" "battle_auto_bar.lua missing auto strategy toggle"
Assert-Contains $autoBarText "自动战斗已切换为快捷法术优先" "battle_auto_bar.lua missing skill-priority prompt"
Assert-Contains $autoBarText "自动战斗已切换为默认攻击" "battle_auto_bar.lua missing default-attack prompt"
Assert-Contains $autoBarText "取自动栏显示坐标" "battle_auto_bar.lua missing layout-driven text positions"

$scenePath = Join-Path $projectRoot "script\battle\battle_scene.lua"
$sceneText = Get-Content $scenePath -Raw
Assert-Contains $sceneText 'local 战斗界面布局 = require("script/battle/battle_ui_layout")' "battle_scene.lua missing battle layout import"
Assert-Contains $sceneText "取主场景控件坐标" "battle_scene.lua missing layout-driven scene positions"

$characterPath = Join-Path $projectRoot "script\game_battle\battle_character_panel.lua"
$characterText = Get-Content $characterPath -Raw
Assert-Contains $characterText "取人物栏显示坐标" "battle_character_panel.lua missing layout-driven character positions"

$summonPath = Join-Path $projectRoot "script\game_battle\battle_summon_bar.lua"
$summonText = Get-Content $summonPath -Raw
Assert-Contains $summonText "取召唤栏显示坐标" "battle_summon_bar.lua missing layout-driven summon positions"

$itemPath = Join-Path $projectRoot "script\game_battle\battle_item_bar.lua"
$itemText = Get-Content $itemPath -Raw
Assert-Contains $itemText "取道具栏分页坐标" "battle_item_bar.lua missing layout-driven page positions"

$entryPath = Join-Path $projectRoot "script\bootstrap\love_game_entry.lua"
$entryText = Get-Content $entryPath -Raw
Assert-Contains $entryText "battleCommandRoleButtons=" "love_game_entry.lua missing role button export"
Assert-Contains $entryText "battleCommandPetButtons=" "love_game_entry.lua missing pet button export"
Assert-Contains $entryText "battleSkillWindow=" "love_game_entry.lua missing skill window export"
Assert-Contains $entryText "battleItemWindow=" "love_game_entry.lua missing item window export"
Assert-Contains $entryText "battleItemCloseButton=" "love_game_entry.lua missing item close export"
Assert-Contains $entryText "battleSummonWindow=" "love_game_entry.lua missing summon window export"
Assert-Contains $entryText "battleSummonConfirmButton=" "love_game_entry.lua missing summon confirm export"
Assert-Contains $entryText "battleAutoWindow=" "love_game_entry.lua missing auto window export"
Assert-Contains $entryText "battleAutoCancelButton=" "love_game_entry.lua missing auto cancel export"
Assert-Contains $entryText "battleAutoRoleAction=" "love_game_entry.lua missing auto role action export"
Assert-Contains $entryText "battleAutoPetAction=" "love_game_entry.lua missing auto pet action export"
Assert-Contains $entryText "battleAutoStrategy=" "love_game_entry.lua missing auto strategy export"
Assert-Contains $entryText "battleCharacterWindow=" "love_game_entry.lua missing character window export"
Assert-Contains $entryText "battleCharacterResistButton=" "love_game_entry.lua missing character resist export"
Assert-Contains $entryText "battleCharacterResistWindow=" "love_game_entry.lua missing character resist window export"
Assert-Contains $entryText "battleUnit.数据.自动指令 or nil" "love_game_entry.lua missing auto command bridge"
Assert-Contains $entryText "local function useLoveBattleOverlay()" "love_game_entry.lua missing battle overlay gate"
Assert-Contains $entryText "local function useClassicBattleAssist()" "love_game_entry.lua missing classic battle assist gate"
Assert-Contains $entryText "local function drawClassicBattleAssist()" "love_game_entry.lua missing classic battle assist draw function"
Assert-Contains $entryText "autoMode = false," "love_game_entry.lua missing manual-first battle default"
Assert-Contains $entryText "if not validationMode and useLoveBattleOverlay() then" "love_game_entry.lua missing overlay draw gate"
Assert-Contains $entryText "drawClassicBattleAssist()" "love_game_entry.lua missing classic battle assist draw hook"

Write-Host "battle_ui_layout_test: ok"