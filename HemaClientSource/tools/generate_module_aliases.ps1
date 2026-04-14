param(
    [string]$Root = ".",
    [string]$Output = "./docs/module_alias_map.tsv"
)

$rootPath = (Resolve-Path $Root).Path

$manualOverrides = [ordered]@{
    "gge粒子类" = "gge_particle_class"
    "gge引擎" = "engine"
    "script/bootstrap/游戏更新说明" = "script/bootstrap/game_update_notes"
    "script/network/数据交换" = "script/network/data_exchange"
    "script/attribute_control/队伍" = "script/attribute_control/team_memory"
    "script/global/变量1" = "script/global/global_config"
    "script/global/主控" = "script/global/main_controller"
    "script/global/主显" = "script/global/main_scene"
    "script/global/自己_专用" = "script/global/self_only"
    "script/global/假人" = "script/global/dummy_role"
    "script/global/假人控制" = "script/global/dummy_role_control"
    "script/global/人物" = "script/global/character"
    "script/global/玩家" = "script/global/player"
    "script/global/天涯" = "script/global/tianya_companion"
    "script/global/变量2" = "script/global/global_config_2"
    "script/global/自动日常" = "script/global/auto_daily"
    "script/core_base/遮罩类" = "script/core_base/mask_layer"
    "script/game_data_center/变身卡属性库" = "script/game_data_center/transform_card_attributes"
    "script/game_data_center/商城商品库" = "script/game_data_center/mall_products"
    "script/game_data_center/物品数据库" = "script/game_data_center/item_database"
    "script/game_data_center/商店数据库" = "script/game_data_center/shop_database"
    "script/game_data_center/兑换数据库" = "script/game_data_center/exchange_database"
    "script/game_data_center/经验库" = "script/game_data_center/experience_library"
    "script/game_data_center/套装数据库" = "script/game_data_center/suit_database"
    "script/game_data_center/内丹库" = "script/game_data_center/neidan_database"
    "script/game_data_center/表情数据库" = "script/game_data_center/emoji_database"
    "script/game_data_center/时装特效库" = "script/game_data_center/fashion_effect_database"
    "script/game_data_center/音效库" = "script/game_data_center/sound_library"
    "script/data_center/物品库" = "script/data_center/item_library"
    "script/data_center/头像库" = "script/data_center/portrait_library"
    "script/data_center/技能库" = "script/data_center/skill_library"
    "script/data_center/特效库" = "script/data_center/effect_library"
    "script/data_center/普通模型库" = "script/data_center/model_library"
    "script/data_center/战斗模型库" = "script/data_center/battle_model_library"
    "script/data_center/传送表" = "script/data_center/teleport_table"
    "script/data_center/场景" = "script/data_center/scene_library"
    "script/data_center/染色" = "script/data_center/dyeing_library"
    "script/data_center/自动寻路表" = "script/data_center/auto_path_table"
    "script/item_library/物品数据库_加载变身卡" = "script/item_library/item_database_load_transform_card"
    "script/item_library/物品数据库_加载道具" = "script/item_library/item_database_load_item"
    "script/item_library/物品数据库_加载装备" = "script/item_library/item_database_load_equipment"
    "script/HMCJ/切换元素" = "script/HMCJ/element_switch"
    "script/HMCJ/人物框" = "script/HMCJ/character_frame"
    "script/HMCJ/时辰" = "script/HMCJ/time_indicator"
    "script/HMCJ/小地图" = "script/HMCJ/mini_map"
    "script/HMCJ/对话栏" = "script/HMCJ/dialog_bar"
    "script/HMCJ/聊天框" = "script/HMCJ/chat_box"
    "script/HMCJ/快捷技能栏" = "script/HMCJ/quick_skill_bar"
    "script/HMCJ/任务追踪栏" = "script/HMCJ/quest_tracker_bar"
    "script/HMCJ/底框图" = "script/HMCJ/bottom_frame"
    "script/HMCJ/世界大地图" = "script/HMCJ/world_map"
    "script/HMCJ/月卡" = "script/HMCJ/monthly_card"
    "script/HMUI/人物状态栏" = "script/HMUI/character_status_bar"
    "script/HMUI/抗性栏" = "script/HMUI/resistance_bar"
    "script/HMUI/道具行囊" = "script/HMUI/item_bag"
    "script/HMUI/召唤兽属性栏" = "script/HMUI/summon_status_bar"
    "script/HMUI/宝宝抗性栏" = "script/HMUI/pet_resistance_bar"
    "script/HMUI/宝宝装备打造" = "script/HMUI/pet_equipment_forge"
    "script/HMUI/宝宝装备重铸" = "script/HMUI/pet_equipment_recast"
    "script/HMUI/人物技能栏" = "script/HMUI/character_skill_bar"
    "script/HMUI/任务栏" = "script/HMUI/quest_bar"
    "script/HMUI/队伍申请列表类" = "script/HMUI/team_request_list"
    "script/HMUI/作坊总管" = "script/HMUI/workshop_manager"
    "script/HMUI/作坊" = "script/HMUI/workshop"
    "script/HMUI/炼化结果面板" = "script/HMUI/refining_result_panel"
    "script/HMUI/商城" = "script/HMUI/mall"
    "script/HMUI/七十二变" = "script/HMUI/transformation_panel"
    "script/HMUI/灵宝" = "script/HMUI/spirit_treasure"
    "script/HMUI/转生界面" = "script/HMUI/rebirth_ui"
    "script/HMUI/今世来生" = "script/HMUI/karma_panel"
    "script/HMUI/设置" = "script/HMUI/settings"
    "script/HMUI/内丹" = "script/HMUI/neidan_panel"
    "script/HMUI/退出游戏" = "script/HMUI/exit_game"
    "script/HMUI/仙器炼化" = "script/HMUI/celestial_refining"
    "script/HMUI/打造界面" = "script/HMUI/forge_ui"
    "script/HMUI/表情窗口" = "script/HMUI/emoji_window"
    "script/HMUI/确认购买" = "script/HMUI/confirm_purchase"
    "script/HMUI/给予" = "script/HMUI/give_item"
    "script/HMUI/变身卡商店" = "script/HMUI/transform_card_shop"
    "script/HMUI/商店" = "script/HMUI/shop"
    "script/HMUI/摊位出售类" = "script/HMUI/stall_sell_class"
    "script/HMUI/摊位购买类" = "script/HMUI/stall_buy_class"
    "script/HMUI/指定队长通知" = "script/HMUI/captain_notice"
    "script/HMUI/当铺" = "script/HMUI/pawn_shop"
    "script/HMUI/帮派" = "script/HMUI/guild"
    "script/HMUI/申请入帮" = "script/HMUI/guild_apply"
    "script/HMUI/炼妖" = "script/HMUI/alchemy_ui"
    "script/HMUI/支援列表" = "script/HMUI/support_list"
    "script/HMUI/王元宝商店" = "script/HMUI/wang_yuanbao_shop"
    "script/HMUI/称谓" = "script/HMUI/title_panel"
    "script/HMUI/好友查看" = "script/HMUI/friend_view"
    "script/HMUI/好友信息" = "script/HMUI/friend_info"
    "script/HMUI/屏蔽频道" = "script/HMUI/channel_block"
    "script/HMUI/兑换商店" = "script/HMUI/exchange_shop"
    "script/HMUI/拆分" = "script/HMUI/split_dialog"
    "script/HMUI/输入栏" = "script/HMUI/input_bar"
    "script/HMUI/输入栏2" = "script/HMUI/input_bar_2"
    "script/HMUI/提示确认" = "script/HMUI/prompt_confirm"
    "script/HMUI/皇宫挑战" = "script/HMUI/palace_challenge"
    "script/HMUI/查找好友" = "script/HMUI/find_friend"
    "script/HMUI/宝石处理" = "script/HMUI/gem_processing"
    "script/HMUI/装备镶嵌" = "script/HMUI/equipment_inlay"
    "script/HMUI/排行榜" = "script/HMUI/ranking_list"
    "script/HMUI/日历" = "script/HMUI/calendar"
    "script/HMUI/一键召唤" = "script/HMUI/one_click_summon"
    "script/HMUI/存款" = "script/HMUI/deposit"
    "script/HMUI/取款" = "script/HMUI/withdraw"
    "script/HMUI/飞行驭器" = "script/HMUI/flying_mount"
    "script/HMUI/累充界面" = "script/HMUI/cumulative_recharge_ui"
    "script/HMUI/设置修改名称" = "script/HMUI/rename_settings"
    "script/HMUI/帮派修正宗旨" = "script/HMUI/guild_notice_edit"
    "script/HMUI/地煞星" = "script/HMUI/evil_star"
    "script/HMUI/星符重铸" = "script/HMUI/star_talisman_recast"
    "script/HMUI/星芒兑换" = "script/HMUI/star_glow_exchange"
    "script/HMUI/快捷积分" = "script/HMUI/quick_points"
    "script/HMUI/快捷日常" = "script/HMUI/quick_daily"
    "script/HMUI/烧香界面" = "script/HMUI/incense_ui"
    "script/system_class/按钮" = "script/system_class/button"
    "script/system_class/滑块" = "script/system_class/slider"
    "script/system_class/列表" = "script/system_class/list_view"
    "script/system_class/小型选项栏" = "script/system_class/small_option_bar"
    "script/display/游戏提示类" = "script/display/game_prompt_class"
    "script/game_map/路径类" = "script/game_map/path_class"
    "script/game_map/屏幕" = "script/game_map/screen"
    "script/scene/传送点" = "script/scene/teleport_point"
    "script/scene/事件" = "script/scene/event"
    "script/scene/组合输入框" = "script/scene/composite_input_box"
    "script/scene/组合输入框1" = "script/scene/composite_input_box_1"
    "script/scene/第二场景" = "script/scene/second_scene"
    "script/scene/充值界面" = "script/scene/recharge_ui"
    "script/scene/点卡交易" = "script/scene/point_card_trade"
    "script/resources/动画类" = "script/resources/animation_resource"
    "script/resources/锦衣wdf" = "script/resources/brocade_wdf"
    "script/resources/路径类" = "script/resources/path_class"
    "script/role_handler/离线角色工具" = "script/role_handler/offline_role_tool"
    "script/display/游戏公告类" = "script/display/game_notice"
    "script/battle/战斗命令类" = "script/battle/battle_command"
    "script/battle/战斗类" = "script/battle/battle_scene"
    "script/battle/战斗命令类1" = "script/battle/battle_command_legacy"
    "script/battle/战斗类1" = "script/battle/battle_scene_legacy"
    "script/game_battle/战斗单位类" = "script/game_battle/battle_unit"
    "script/game_battle_legacy/战斗单位类" = "script/game_battle_legacy/battle_unit"
    "script/battle/战斗动画类" = "script/battle/battle_animation"
    "script/battle/孩子动画类" = "script/battle/child_animation"
}

$translationPairs = @(
    @{ Source = "选择角色"; Target = "select_role" },
    @{ Source = "更新说明"; Target = "update_notes" },
    @{ Source = "启动界面适配"; Target = "start_ui_adapter" },
    @{ Source = "选择角色动画"; Target = "select_role_animation" },
    @{ Source = "游戏更新说明"; Target = "game_update_notes" },
    @{ Source = "提示类"; Target = "prompt_class" },
    @{ Source = "文本栏"; Target = "text_bar" },
    @{ Source = "道具栏"; Target = "item_bar" },
    @{ Source = "自动寻路表"; Target = "auto_path_table" },
    @{ Source = "变身卡属性库"; Target = "transform_card_attributes" },
    @{ Source = "商城商品库"; Target = "mall_products" },
    @{ Source = "商店数据库"; Target = "shop_database" },
    @{ Source = "兑换数据库"; Target = "exchange_database" },
    @{ Source = "时装特效库"; Target = "fashion_effect_database" },
    @{ Source = "战斗命令类"; Target = "battle_command" },
    @{ Source = "战斗动画类"; Target = "battle_animation" },
    @{ Source = "战斗模型库"; Target = "battle_model_library" },
    @{ Source = "战斗单位类"; Target = "battle_unit" },
    @{ Source = "战斗自动栏"; Target = "battle_auto_bar" },
    @{ Source = "战斗人物栏"; Target = "battle_character_panel" },
    @{ Source = "战斗人物抗性"; Target = "battle_character_resistance" },
    @{ Source = "战斗技能栏"; Target = "battle_skill_bar" },
    @{ Source = "战斗召唤栏"; Target = "battle_summon_bar" },
    @{ Source = "游戏公告类"; Target = "game_notice" },
    @{ Source = "丰富文本内部"; Target = "rich_text_inner" },
    @{ Source = "丰富文本类"; Target = "rich_text_class" },
    @{ Source = "丰富文本"; Target = "rich_text" },
    @{ Source = "基类"; Target = "base_class" },
    @{ Source = "对话框文本类"; Target = "dialog_text_class" },
    @{ Source = "召唤兽抗性"; Target = "summon_resistance" },
    @{ Source = "召唤兽技能"; Target = "summon_skill" },
    @{ Source = "召唤兽仓库"; Target = "summon_storage" },
    @{ Source = "召唤兽"; Target = "summon" },
    @{ Source = "普通模型库"; Target = "model_library" },
    @{ Source = "传送表"; Target = "teleport_table" },
    @{ Source = "表情数据库"; Target = "emoji_database" },
    @{ Source = "音效库"; Target = "sound_library" },
    @{ Source = "音效类"; Target = "audio_class" },
    @{ Source = "经验库"; Target = "experience_library" },
    @{ Source = "套装数据库"; Target = "suit_database" },
    @{ Source = "内丹库"; Target = "neidan_database" },
    @{ Source = "遮罩类"; Target = "mask_layer" },
    @{ Source = "孩子动画类"; Target = "child_animation" },
    @{ Source = "孩子"; Target = "child" },
    @{ Source = "好友列表"; Target = "friend_list" },
    @{ Source = "坐骑"; Target = "mount" },
    @{ Source = "交易"; Target = "trade" },
    @{ Source = "鼠标"; Target = "mouse" },
    @{ Source = "坐标类"; Target = "coordinate_class" },
    @{ Source = "坐标"; Target = "coordinate" },
    @{ Source = "包围盒"; Target = "bounding_box" },
    @{ Source = "字节集类"; Target = "byte_buffer_class" },
    @{ Source = "字节集"; Target = "byte_buffer" },
    @{ Source = "文本XOR加密"; Target = "text_xor_crypto" },
    @{ Source = "封包加密"; Target = "packet_crypto" },
    @{ Source = "文件类"; Target = "file_class" },
    @{ Source = "新输入类"; Target = "new_input_class" },
    @{ Source = "输入类"; Target = "input_class" },
    @{ Source = "多输入类"; Target = "multi_input_class" },
    @{ Source = "多列表类"; Target = "multi_list_class" },
    @{ Source = "列表类"; Target = "list_class" },
    @{ Source = "按钮类"; Target = "button_class" },
    @{ Source = "滑块类"; Target = "slider_class" },
    @{ Source = "进度类"; Target = "progress_class" },
    @{ Source = "控件类"; Target = "control_class" },
    @{ Source = "树形类"; Target = "tree_class" },
    @{ Source = "网格类"; Target = "grid_class" },
    @{ Source = "自适应类"; Target = "adaptive_class" },
    @{ Source = "管理器"; Target = "manager" },
    @{ Source = "加载类"; Target = "loader_class" },
    @{ Source = "纹理类"; Target = "texture_class" },
    @{ Source = "精灵类"; Target = "sprite_class" },
    @{ Source = "文字类"; Target = "text_class" },
    @{ Source = "图像类"; Target = "image_class" },
    @{ Source = "线程类"; Target = "thread_class" },
    @{ Source = "引擎类"; Target = "engine_class" },
    @{ Source = "引擎"; Target = "engine" },
    @{ Source = "界面"; Target = "ui" },
    @{ Source = "战斗"; Target = "battle" },
    @{ Source = "资源"; Target = "resource" },
    @{ Source = "特效"; Target = "effect" },
    @{ Source = "物品"; Target = "item" },
    @{ Source = "技能"; Target = "skill" },
    @{ Source = "头像"; Target = "portrait" },
    @{ Source = "模型"; Target = "model" },
    @{ Source = "公告"; Target = "notice" },
    @{ Source = "动画"; Target = "animation" },
    @{ Source = "标题"; Target = "title" },
    @{ Source = "登录"; Target = "login" },
    @{ Source = "登陆"; Target = "login" },
    @{ Source = "分区"; Target = "region" },
    @{ Source = "缓冲"; Target = "buffer" },
    @{ Source = "退出"; Target = "exit" },
    @{ Source = "注册"; Target = "register" },
    @{ Source = "启动"; Target = "start" },
    @{ Source = "适配"; Target = "adapter" },
    @{ Source = "创建"; Target = "create" },
    @{ Source = "角色"; Target = "role" },
    @{ Source = "格子"; Target = "slot" },
    @{ Source = "提示"; Target = "prompt" },
    @{ Source = "栏"; Target = "bar" },
    @{ Source = "地图"; Target = "map" },
    @{ Source = "说明"; Target = "notes" },
    @{ Source = "新"; Target = "new" },
    @{ Source = "多"; Target = "multi" },
    @{ Source = "类"; Target = "class" },
    @{ Source = "库"; Target = "library" },
    @{ Source = "表"; Target = "table" },
    @{ Source = "数据库"; Target = "database" },
    @{ Source = "队伍"; Target = "team" },
    @{ Source = "宝宝"; Target = "pet" },
    @{ Source = "喊话"; Target = "shout" },
    @{ Source = "聊天框外部"; Target = "external_chat_box" },
    @{ Source = "天梯"; Target = "ladder" },
    @{ Source = "敌人"; Target = "enemy" },
    @{ Source = "场景"; Target = "scene" },
    @{ Source = "染色"; Target = "dyeing" },
    @{ Source = "ffi函数"; Target = "ffi_function" },
    @{ Source = "函数"; Target = "function" },
    @{ Source = "文本"; Target = "text" },
    @{ Source = "控制"; Target = "control" },
    @{ Source = "通用"; Target = "common" },
    @{ Source = "引用"; Target = "reference" }
)

function Get-FileText {
    param([string]$Path)
    $bytes = [System.IO.File]::ReadAllBytes($Path)
    if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
        return [System.Text.Encoding]::UTF8.GetString($bytes, 3, $bytes.Length - 3)
    }
    if ($bytes.Length -ge 2 -and $bytes[0] -eq 0xFF -and $bytes[1] -eq 0xFE) {
        return [System.Text.Encoding]::Unicode.GetString($bytes, 2, $bytes.Length - 2)
    }
    return [System.Text.Encoding]::Default.GetString($bytes)
}

function Convert-ToAliasSegment {
    param([string]$Segment)

    $result = $Segment
    foreach ($pair in $translationPairs) {
        $result = $result.Replace($pair.Source, "_" + $pair.Target + "_")
    }
    $result = [regex]::Replace($result, "[\p{IsCJKUnifiedIdeographs}]", {
        param($match)
        return "_u{0:X4}_" -f [int][char]$match.Value
    })
    $result = $result -replace "[^A-Za-z0-9/_]+", "_"
    $result = $result -replace "_+", "_"
    $result = $result.Trim("_")
    if ([string]::IsNullOrWhiteSpace($result)) {
        return "module"
    }
    return $result.ToLowerInvariant()
}

function Convert-ToAliasModule {
    param([string]$ModuleName)

    if ($manualOverrides.Contains($ModuleName)) {
        return $manualOverrides[$ModuleName]
    }

    $parts = $ModuleName -split "/"
    $aliasParts = @()
    foreach ($part in $parts) {
        if ($part -match "[\p{IsCJKUnifiedIdeographs}]") {
            $aliasParts += Convert-ToAliasSegment -Segment $part
        } else {
            $cleanPart = $part -replace "[^A-Za-z0-9_]+", "_"
            $cleanPart = $cleanPart -replace "_+", "_"
            $cleanPart = $cleanPart.Trim("_")
            if ([string]::IsNullOrWhiteSpace($cleanPart)) {
                $cleanPart = "module"
            }
            $aliasParts += $cleanPart
        }
    }
    return ($aliasParts -join "/")
}

$modulePattern = [regex]'require\((?:"|\'')(?<name>[^"\'']*[\p{IsCJKUnifiedIdeographs}][^"\'']*)(?:"|\'')\)'
$discoveredModules = New-Object System.Collections.Generic.HashSet[string]

Get-ChildItem -Path $rootPath -Recurse -File -Filter *.lua | ForEach-Object {
    $text = Get-FileText -Path $_.FullName
    foreach ($match in $modulePattern.Matches($text)) {
        [void]$discoveredModules.Add($match.Groups["name"].Value)
    }
}

foreach ($moduleName in $manualOverrides.Keys) {
    [void]$discoveredModules.Add($moduleName)
}

$usedAliases = @{}
$rows = New-Object System.Collections.Generic.List[string]
$rows.Add("original`talias")

foreach ($moduleName in ($discoveredModules | Sort-Object)) {
    $aliasName = Convert-ToAliasModule -ModuleName $moduleName
    if ($aliasName -eq $moduleName) {
        continue
    }

    if ($usedAliases.ContainsKey($aliasName) -and $usedAliases[$aliasName] -ne $moduleName) {
        $suffix = 2
        while ($usedAliases.ContainsKey("${aliasName}_$suffix")) {
            $suffix += 1
        }
        $aliasName = "${aliasName}_$suffix"
    }

    $usedAliases[$aliasName] = $moduleName
    $rows.Add("$moduleName`t$aliasName")

    $aliasFilePath = Join-Path $rootPath (($aliasName -replace "/", "\") + ".lua")
    $aliasDir = Split-Path -Parent $aliasFilePath
    if (-not [string]::IsNullOrWhiteSpace($aliasDir) -and -not (Test-Path -LiteralPath $aliasDir)) {
        [void](New-Item -ItemType Directory -Path $aliasDir -Force)
    }
    $wrapperContent = "return require(`"$moduleName`")`r`n"
    [System.IO.File]::WriteAllText($aliasFilePath, $wrapperContent, [System.Text.UTF8Encoding]::new($false))
}

[System.IO.File]::WriteAllLines((Join-Path $rootPath ($Output -replace "^\.\\", "")), $rows, [System.Text.UTF8Encoding]::new($false))
Write-Output ("Alias map written to {0} with {1} entries" -f $Output, ($rows.Count - 1))