# Phase 1 执行与验证报告

## 本轮目标

1. 产出逐目录逐文件执行文档。
2. 补齐 README 和验证脚本。
3. 从启动链开始做首批真实英文化改造。
4. 完成至少一轮静态校验与运行时验证。

## 已完成改造

### 新增英文包装模块

- engine.lua
- script/network/data_exchange.lua
- script/attribute_control/team_memory.lua
- script/core_base/mask_layer.lua
- script/game_data_center/transform_card_attributes.lua
- script/game_data_center/mall_products.lua
- script/game_data_center/shop_database.lua
- script/game_data_center/exchange_database.lua
- script/game_data_center/experience_library.lua
- script/game_data_center/suit_database.lua
- script/game_data_center/neidan_database.lua
- script/game_data_center/emoji_database.lua
- script/game_data_center/fashion_effect_database.lua
- script/game_data_center/sound_library.lua
- script/data_center/item_library.lua
- script/data_center/portrait_library.lua
- script/data_center/skill_library.lua
- script/data_center/effect_library.lua
- script/data_center/model_library.lua
- script/data_center/battle_model_library.lua
- script/data_center/teleport_table.lua
- script/data_center/scene_library.lua
- script/data_center/dyeing_library.lua
- script/data_center/auto_path_table.lua
- script/HMCJ/element_switch.lua
- script/resources/animation_resource.lua
- script/display/game_notice.lua
- script/battle/battle_command.lua
- script/battle/battle_scene.lua
- script/battle/battle_command_legacy.lua
- script/battle/battle_scene_legacy.lua
- script/game_battle/battle_unit.lua
- script/game_battle_legacy/battle_unit.lua
- script/battle/battle_animation.lua
- script/battle/child_animation.lua
- script/global/global_config.lua
- script/global/main_controller.lua

### 新增自动化迁移工具

- tools/generate_module_aliases.ps1
- tools/rewrite_require_paths.ps1
- docs/module_alias_map.tsv

### 已切换到英文包装模块的调用方

- Main.lua
- Main/main.lua
- script/global/变量1.lua
- script/global/主控.lua
- script/network/hp.lua
- script/singleplayer/service_entry.lua

### 已完成的 Main.lua 直接依赖切换

- script/global/global_config
- script/global/main_controller
- script/core_base/mask_layer
- script/game_data_center/transform_card_attributes
- script/game_data_center/mall_products
- script/game_data_center/shop_database
- script/game_data_center/exchange_database
- script/game_data_center/experience_library
- script/game_data_center/suit_database
- script/game_data_center/neidan_database
- script/game_data_center/emoji_database
- script/game_data_center/fashion_effect_database
- script/game_data_center/sound_library
- script/data_center/item_library
- script/data_center/portrait_library
- script/data_center/skill_library
- script/data_center/effect_library
- script/HMCJ/element_switch
- script/data_center/model_library
- script/data_center/battle_model_library
- script/data_center/teleport_table
- script/data_center/scene_library
- script/data_center/dyeing_library
- script/data_center/auto_path_table
- script/resources/animation_resource
- script/display/game_notice
- script/battle/battle_command
- script/battle/battle_scene
- script/battle/battle_command_legacy
- script/battle/battle_scene_legacy
- script/game_battle/battle_unit
- script/game_battle_legacy/battle_unit
- script/battle/battle_animation
- script/battle/child_animation

### 已完成的核心别名可读化收敛

- script/global/变量1.lua
  - script/global/self_only
- script/global/主显.lua
  - script/global/dummy_role
  - script/global/player
  - script/scene/teleport_point
- script/global/主控.lua
  - script/system_class/slider
  - script/system_class/button
  - script/system_class/small_option_bar
  - script/system_class/list_view
  - script/global/dummy_role_control
  - script/game_data_center/item_database
  - script/HMCJ/character_frame
  - script/HMCJ/time_indicator
  - script/HMCJ/mini_map
  - script/HMCJ/dialog_bar
  - script/HMCJ/chat_box
  - script/HMCJ/quick_skill_bar
  - script/HMCJ/quest_tracker_bar
  - script/HMCJ/bottom_frame
  - script/HMCJ/world_map
  - script/HMCJ/monthly_card
  - script/HMUI/character_status_bar
  - script/HMUI/resistance_bar
  - script/HMUI/item_bag
  - script/HMUI/summon_status_bar
  - script/HMUI/pet_resistance_bar
  - script/HMUI/character_skill_bar
  - script/HMUI/team_request_list
  - script/HMUI/workshop_manager
  - script/HMUI/workshop
  - script/HMUI/refining_result_panel
  - script/HMUI/mall
  - script/HMUI/transformation_panel
  - script/HMUI/spirit_treasure
  - script/HMUI/rebirth_ui
  - script/HMUI/karma_panel
  - script/HMUI/settings
  - script/HMUI/neidan_panel
  - script/HMUI/exit_game
  - script/HMUI/quest_bar
  - script/HMUI/celestial_refining
  - script/HMUI/forge_ui
  - script/HMUI/emoji_window
  - script/HMUI/confirm_purchase
  - script/HMUI/give_item
  - script/HMUI/transform_card_shop
  - script/HMUI/shop
  - script/HMUI/stall_sell_class
  - script/HMUI/stall_buy_class
  - script/HMUI/captain_notice
  - script/HMUI/pawn_shop
  - script/HMUI/guild
  - script/HMUI/guild_apply
  - script/HMUI/alchemy_ui
  - script/HMUI/support_list
  - script/HMUI/wang_yuanbao_shop
  - script/HMUI/title_panel
  - script/HMUI/friend_view
  - script/HMUI/friend_info
  - script/HMUI/channel_block
  - script/HMUI/exchange_shop
  - script/HMUI/split_dialog
  - script/HMUI/input_bar
  - script/HMUI/input_bar_2
  - script/HMUI/palace_challenge
  - script/HMUI/find_friend
  - script/HMUI/gem_processing
  - script/HMUI/equipment_inlay
  - script/HMUI/ranking_list
  - script/HMUI/pet_equipment_forge
  - script/HMUI/pet_equipment_recast
  - script/HMUI/calendar
  - script/HMUI/one_click_summon
  - script/HMUI/deposit
  - script/HMUI/withdraw
  - script/HMUI/flying_mount
  - script/HMUI/prompt_confirm
  - script/HMUI/cumulative_recharge_ui
  - script/HMUI/rename_settings
  - script/HMUI/guild_notice_edit
  - script/HMUI/evil_star
  - script/HMUI/star_talisman_recast
  - script/HMUI/star_glow_exchange
  - script/HMUI/quick_points
  - script/HMUI/quick_daily
  - script/HMUI/incense_ui
  - script/scene/composite_input_box
- script/HMCJ/切换元素.lua
  - 与主控同批完成 HMCJ/HMUI 热点入口别名收敛

### 已完成的英文实现体承接

- script/scene/event.lua
  - 英文文件已承接原 script/scene/事件.lua 的实现体
  - script/scene/事件.lua 已降为兼容 wrapper
- script/scene/second_scene.lua
  - 英文文件已承接原 script/scene/第二场景.lua 的实现体
  - script/scene/第二场景.lua 已降为兼容 wrapper
- script/global/global_config.lua
  - 英文文件已承接原 script/global/变量1.lua 的实现体
  - script/global/变量1.lua 已降为兼容 wrapper
- script/resources/loader_class.lua
  - 英文文件已承接原 script/resources/加载类.lua 的实现体
  - script/resources/加载类.lua 已降为兼容 wrapper
- script/HMCJ/element_switch.lua
  - 英文文件已承接原 script/HMCJ/切换元素.lua 的实现体
  - script/HMCJ/切换元素.lua 已降为兼容 wrapper
- script/global/dummy_role_control.lua
  - 英文文件已承接原 script/global/假人控制.lua 的实现体
  - script/global/假人控制.lua 已降为兼容 wrapper

### 已完成的局部标识符英文化试点

- Main.lua
  - 写入Codex探针 -> writeCodexProbe
- script/network/数据交换.lua
  - 数据记录 -> dataRecord
  - 深拷贝数据 -> deepCopyData
  - 确保主队伍已初始化 -> ensurePrimaryTeamInitialized
  - 归一化召唤兽 -> normalizeSummon
  - 归一化召唤兽列表 -> normalizeSummonList
  - 记录战斗阶段错误 -> logBattleStageError
  - 安全执行战斗阶段 -> runBattleStageSafely
- script/attribute_control/队伍.lua
  - 深拷贝数据 -> deepCopyData
  - 临时技能 -> skillName

## 静态验证结果

### 代码搜索验证

已确认以下位置开始引用英文包装模块：

- Main.lua -> require("engine")
- Main/main.lua -> require("engine")
- script/global/变量1.lua -> require("engine")
- script/global/主控.lua -> require("script/attribute_control/team_memory")
- script/network/hp.lua -> require("script/network/data_exchange")
- script/singleplayer/service_entry.lua -> require("script/network/data_exchange")
- docs/module_reference_report.txt 已成功生成，确认 engine、script/network/data_exchange、script/attribute_control/team_memory 等入口引用已生效。
- docs/chinese_identifier_report.txt 已成功生成，可作为后续批次对比基线。
- docs/module_alias_map.tsv 最新已生成 265 条中文模块到英文别名映射。
- 已重新核查 Main.lua、script/global、script/network、script/scene、script/resources、script/game_map、script/bootstrap 等热点目录，活跃代码中的中文与 uXXXX require 已清零。
- 已确认 script/scene/剧情处理器.lua、script/scene/第二场景.lua、script/network/数据交换.lua 等调用链已转向 script/scene/event 与 script/scene/second_scene 英文入口。

### 编辑器诊断验证

- Main/main.lua、script/network/数据交换.lua、script/attribute_control/队伍.lua、script/global/变量1.lua、script/global/主控.lua、script/network/hp.lua、script/singleplayer/service_entry.lua 未发现新增语法错误。
- Main.lua 在当前诊断器下大量报告“包含了 Unicode 字符”，该问题属于原项目整体中文源码现状，不是本轮改造引入的语法错误。

## 运行时验证结果

### 已验证成功

- 直接后台启动 g2d_unpacked.exe 成功，进程已拉起。
- codex_unpacked_probe.txt 出现了 2026-04-05 19:32:32 之后的新记录，说明本次改造后的启动链至少成功进入 Main/main.lua 预加载阶段。
- codex_runtime_probe.txt 出现了 2026-04-05 19:37:09 和 2026-04-05 19:39:05 的新记录，说明后续两批入口切换后，启动链仍可进入 Main.lua 运行阶段。
- codex_unpacked_probe.txt 出现了 2026-04-05 19:37:09 和 2026-04-05 19:39:05 的新记录，说明第二批和第三批包装层接入后，Main/main.lua 预加载链保持可运行。
- 2026-04-05 19:37:28 的运行时探针记录包含 sqlite 退出保存成功，说明本轮包装层改造未破坏至少一条单机存档写入链。
- 最新一次实际启动回归中，codex_runtime_probe.txt 时间戳已刷新到 2026-04-05 20:09:07，codex_unpacked_probe.txt 时间戳已刷新到 2026-04-05 20:09:16，说明自动化别名收敛后主入口和预加载入口仍可执行。
- 再次执行最终回归后，codex_runtime_probe.txt 时间戳已刷新到 2026-04-05 20:25:58，codex_unpacked_probe.txt 时间戳已刷新到 2026-04-05 20:26:03，说明本轮尾部清理与注释收敛未破坏启动链。
- 在继续将 script/scene/event.lua 与 script/scene/second_scene.lua 切换为英文实现体后，codex_runtime_probe.txt 时间戳已刷新到 2026-04-05 20:53:35，codex_unpacked_probe.txt 时间戳已刷新到 2026-04-05 20:53:39，说明实现体倒置未破坏启动链。
- 在继续将 script/global/global_config.lua、script/resources/loader_class.lua、script/HMCJ/element_switch.lua、script/global/dummy_role_control.lua 切换为英文实现体后，codex_runtime_probe.txt 时间戳已刷新到 2026-04-05 21:23:06，codex_unpacked_probe.txt 时间戳已刷新到 2026-04-05 21:23:20，说明新增实现体倒置批次未破坏启动链。

### 当前限制

- PowerShell 报告脚本在当前 Windows 环境下存在无 BOM 脚本编码兼容问题，中文字面量会被误读，因此脚本已调整为优先验证英文包装模块；中文全量扫描报告仍需在后续阶段继续加固。
- Main.lua 的编辑器诊断仍持续把现存中文源码当作 Unicode 字符问题报告，因此当前不能把该诊断结果直接当作新增缺陷依据。

## 结论

本轮已经完成“计划文档 -> 执行基座 -> 启动链首批真实改造 -> Main.lua 直接依赖层包装 -> 自动化别名生成 -> 批量重写与规范化 -> 英文实现体承接 -> 静态验证 -> 运行时验证”的闭环。当前业务代码侧已完成英文别名切换，且已验证中文源文件可以逐步降为兼容 wrapper；下一阶段可以继续在 script/scene、script/global、script/resources 等目录按同样模式推进中文文件名、类名、函数名和变量名英文化。