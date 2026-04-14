# Phase 6: Invert all remaining cn->en wrapper pairs
$allPairs = @()

# script/attribute_control/ (2)
$allPairs += @(
  @{dir="script\attribute_control"; cn="宝宝.lua"; en="pet.lua"},
  @{dir="script\attribute_control"; cn="队伍.lua"; en="team_memory.lua"}
)

# script/battle/ (8)
$allPairs += @(
  @{dir="script\battle"; cn="孩子动画类.lua"; en="child_animation.lua"},
  @{dir="script\battle"; cn="战斗动画类.lua"; en="battle_animation.lua"},
  @{dir="script\battle"; cn="战斗类.lua"; en="battle_scene.lua"},
  @{dir="script\battle"; cn="战斗类1.lua"; en="battle_scene_legacy.lua"},
  @{dir="script\battle"; cn="战斗命令类.lua"; en="battle_command.lua"},
  @{dir="script\battle"; cn="战斗命令类1.lua"; en="battle_command_legacy.lua"},
  @{dir="script\battle"; cn="战斗自动栏.lua"; en="battle_auto_bar.lua"},
  @{dir="script\battle"; cn="战斗自动栏1.lua"; en="battle_auto_bar_1.lua"}
)

# script/core_base/ (3)
$allPairs += @(
  @{dir="script\core_base"; cn="按钮类.lua"; en="button_class.lua"},
  @{dir="script\core_base"; cn="包围盒类.lua"; en="bounding_box_class.lua"},
  @{dir="script\core_base"; cn="遮罩类.lua"; en="mask_layer.lua"}
)

# script/data_center/ (13)
$allPairs += @(
  @{dir="script\data_center"; cn="场景.lua"; en="scene_library.lua"},
  @{dir="script\data_center"; cn="场景NPC.lua"; en="scene_npc.lua"},
  @{dir="script\data_center"; cn="传送表.lua"; en="teleport_table.lua"},
  @{dir="script\data_center"; cn="技能库.lua"; en="skill_library.lua"},
  @{dir="script\data_center"; cn="普通模型库.lua"; en="model_library.lua"},
  @{dir="script\data_center"; cn="染色.lua"; en="dyeing_library.lua"},
  @{dir="script\data_center"; cn="特效.lua"; en="effect.lua"},
  @{dir="script\data_center"; cn="特效库.lua"; en="effect_library.lua"},
  @{dir="script\data_center"; cn="头像库.lua"; en="portrait_library.lua"},
  @{dir="script\data_center"; cn="物品库.lua"; en="item_library.lua"},
  @{dir="script\data_center"; cn="战斗模型库.lua"; en="battle_model_library.lua"},
  @{dir="script\data_center"; cn="自动寻路表.lua"; en="auto_path_table.lua"}
)

# script/game_battle/ (9)
$allPairs += @(
  @{dir="script\game_battle"; cn="战斗单位类.lua"; en="battle_unit.lua"},
  @{dir="script\game_battle"; cn="战斗道具栏.lua"; en="battle_item_bar.lua"},
  @{dir="script\game_battle"; cn="战斗技能栏.lua"; en="battle_skill_bar.lua"},
  @{dir="script\game_battle"; cn="战斗人物抗性.lua"; en="battle_character_resistance.lua"},
  @{dir="script\game_battle"; cn="战斗人物栏.lua"; en="battle_character_panel.lua"},
  @{dir="script\game_battle"; cn="战斗召唤栏.lua"; en="battle_summon_bar.lua"},
  @{dir="script\game_battle"; cn="召唤兽.lua"; en="summon.lua"},
  @{dir="script\game_battle"; cn="召唤兽技能.lua"; en="summon_skill.lua"},
  @{dir="script\game_battle"; cn="召唤兽抗性.lua"; en="summon_resistance.lua"}
)

# script/game_battle_legacy/ (9)
$allPairs += @(
  @{dir="script\game_battle_legacy"; cn="战斗单位类.lua"; en="battle_unit.lua"},
  @{dir="script\game_battle_legacy"; cn="战斗道具栏.lua"; en="battle_item_bar.lua"},
  @{dir="script\game_battle_legacy"; cn="战斗技能栏.lua"; en="battle_skill_bar.lua"},
  @{dir="script\game_battle_legacy"; cn="战斗人物抗性.lua"; en="battle_character_resistance.lua"},
  @{dir="script\game_battle_legacy"; cn="战斗人物栏.lua"; en="battle_character_panel.lua"},
  @{dir="script\game_battle_legacy"; cn="战斗召唤栏.lua"; en="battle_summon_bar.lua"},
  @{dir="script\game_battle_legacy"; cn="召唤兽.lua"; en="summon.lua"},
  @{dir="script\game_battle_legacy"; cn="召唤兽技能.lua"; en="summon_skill.lua"},
  @{dir="script\game_battle_legacy"; cn="召唤兽抗性.lua"; en="summon_resistance.lua"}
)

# script/game_data_center/ (11)
$allPairs += @(
  @{dir="script\game_data_center"; cn="变身卡属性库.lua"; en="transform_card_attributes.lua"},
  @{dir="script\game_data_center"; cn="表情数据库.lua"; en="emoji_database.lua"},
  @{dir="script\game_data_center"; cn="兑换数据库.lua"; en="exchange_database.lua"},
  @{dir="script\game_data_center"; cn="经验库.lua"; en="experience_library.lua"},
  @{dir="script\game_data_center"; cn="内丹库.lua"; en="neidan_database.lua"},
  @{dir="script\game_data_center"; cn="商城商品库.lua"; en="mall_products.lua"},
  @{dir="script\game_data_center"; cn="商店数据库.lua"; en="shop_database.lua"},
  @{dir="script\game_data_center"; cn="时装特效库.lua"; en="fashion_effect_database.lua"},
  @{dir="script\game_data_center"; cn="套装数据库.lua"; en="suit_database.lua"},
  @{dir="script\game_data_center"; cn="物品数据库.lua"; en="item_database.lua"},
  @{dir="script\game_data_center"; cn="音效库.lua"; en="sound_library.lua"}
)

# script/item_library/ (3)
$allPairs += @(
  @{dir="script\item_library"; cn="物品数据库_加载变身卡.lua"; en="item_database_load_transform_card.lua"},
  @{dir="script\item_library"; cn="物品数据库_加载道具.lua"; en="item_database_load_item.lua"},
  @{dir="script\item_library"; cn="物品数据库_加载装备.lua"; en="item_database_load_equipment.lua"}
)

# script/network/ (3)
$allPairs += @(
  @{dir="script\network"; cn="封包加密.lua"; en="packet_crypto.lua"},
  @{dir="script\network"; cn="数据交换.lua"; en="data_exchange.lua"},
  @{dir="script\network"; cn="HPClient类.lua"; en="hpclient_class.lua"}
)

# script/ui/ (1)
$allPairs += @(
  @{dir="script\ui"; cn="天梯.lua"; en="ladder.lua"}
)

# script/system_special/ (3)
$allPairs += @(
  @{dir="script\system_special"; cn="gge包围盒.lua"; en="gge_bounding_box.lua"},
  @{dir="script\system_special"; cn="gge精灵类.lua"; en="gge_sprite_class.lua"},
  @{dir="script\system_special"; cn="gge纹理类.lua"; en="gge_texture_class.lua"}
)

# Core/Game/ (3)
$allPairs += @(
  @{dir="Core\Game"; cn="丰富文本类.lua"; en="rich_text_class.lua"},
  @{dir="Core\Game"; cn="gge精灵类.lua"; en="gge_sprite_class.lua"},
  @{dir="Core\Game"; cn="ffi函数2.lua"; en="ffi_function_2.lua"}
)

$ok = 0; $fail = 0
foreach ($p in $allPairs) {
  $cnPath = Join-Path $p.dir $p.cn
  $enPath = Join-Path $p.dir $p.en
  if (!(Test-Path $cnPath)) { Write-Host "SKIP (no cn): $cnPath"; $fail++; continue }
  if (!(Test-Path $enPath)) { Write-Host "SKIP (no en): $enPath"; $fail++; continue }
  # Check cn file is not already a wrapper
  $line1 = Get-Content $cnPath -Encoding UTF8 -TotalCount 1
  if ($line1 -match '^return require\(') { Write-Host "SKIP (already wrapper): $cnPath"; $fail++; continue }
  Copy-Item $cnPath $enPath -Force
  $modBase = ($p.dir -replace '\\','/') + "/" + ($p.en -replace '\.lua$','')
  Set-Content $cnPath "return require(`"$modBase`")" -Encoding UTF8
  $ok++
}
Write-Host "Phase 6 inversions done: $ok OK, $fail skipped"
