# HemaClientSource — GGE → LOVE2D 渲染迁移

## 项目概述

将大话西游Ⅱ经典版客户端从 GGE (自研C++引擎) 渲染后端迁移到 LOVE2D 11.5 (LuaJIT)，实现脱离原生 DLL 依赖的跨平台渲染。

## 架构

```
Main.lua (入口, 检测 love.graphics → 委托 love_main.lua)
  └─ love_main.lua (LOVE2D 回调挂接)
      ├─ conf.lua (窗口配置 800x600)
      ├─ script/bootstrap/bootstrap.lua (package.path/搜索器/class())
      ├─ script/runtime/love_runtime.lua (窗口帧循环)
      ├─ script/runtime/input_adapter.lua (事件→轮询适配)
      ├─ script/runtime/engine_compat.lua (引擎.XXX 兼容层)
      └─ script/resources/backend_selector.lua (工厂中枢)
           ├─ getTextureClass() → love_texture_class / gge_texture_class
           ├─ getSpriteClass()  → love_sprite_class / gge_sprite_class
           ├─ getTextClass()    → love_text_class / gge_text_class
           ├─ getAudioFactory() → love_audio_class / fmod_class
           ├─ getParticleClass()    → love_particle_class / gge_particle_class
           ├─ getBoundingBoxClass() → love_bounding_box / gge_bounding_box
           └─ getAnimationFactory() → animation_resource (通用)
```

**根文件自动重定向**：`gge_bounding_box.lua`、`gge_text_class.lua`、`gge_particle_class.lua` 等根文件在 LOVE 模式下自动 redirect 到 LOVE 实现，确保所有下游 require 自动兼容。

## 启动方式

```powershell
# 控制台版 (推荐调试)
C:\Program1\LOVE\lovec.exe "D:\...\HemaClientSource"

# 窗口版
C:\Program1\LOVE\love.exe "D:\...\HemaClientSource"
```

- LOVE2D 版本：11.5 (LuaJIT / Lua 5.1)
- 原 GGE 模式：不受影响（无 `love` 全局时走原有路径）

## 里程碑进度

| 里程碑 | 状态 | Git | 测试 | 说明 |
|--------|------|-----|------|------|
| M1: 最小运行时循环 | ✅ | `d5a2170` | smoke_scene | 窗口/帧循环/输入/纹理/精灵/中文字体 |
| M2: 资源解析+GUI骨架 | ✅ | `bf133a5` | m2_scene | WDF/WAS/字体缓存/GUI管理器 |
| M3: 音频+输入+启动流程 | ✅ | `d2407c9` | m3_scene 12/12 | FMOD替代/输入控件/退出链/FSB/title |
| M4: 富文本+粒子+包围盒 | ✅ | `f4785c6` | m4_scene 16/16 | 粒子系统/包围盒/根文件重定向/富文本/地图FFI守卫 |
| M5: 交付文档 | ✅ | `7e6880e` | — | README/交付报告/运行手册/技术债清单 |
| M6: 正式游戏入口链路 | ✅ | `dfad262` | T1+T6+T8 | 标题→选角→进程4→退出保存 |
| M7: 退出保存落盘 | ✅ | `ea3a071` | T1+T8 | love.filesystem持久化/text_repository备用 |
| M8: 黑屏修复+回退UI | ✅ | `d8e278f` | T1+T6+T8 | 全局dt/metatable stubs/置拉伸/LOVE原生UI |
| M13: 正式流程自动验证闭环 | ✅ | `8a019ea` | validate_love_game_entry | 标题→公告→选角→地图→战斗→返回→love.filesystem读档 |
| M14: battle_scene 真实接入 | ✅ | `57e1db2` | validate_love_game_entry | 主场景触发真实 battle_scene，验证模式双轮回归通过 |
| M15: 单机战斗服务接入 | ✅ | `f239145` | validate_love_game_entry | battle_scene 通过 singleplayer battle_service 驱动命令回合与流程包 |
| M16: 真实战斗自然结束验证 | ✅ | `6f26cc2` | validate_love_game_entry | validation 裁剪为最小战斗并等待真实 5505 结束回包 |
| M17: 角色可见+地图交互+全量验证 | ✅ | `81f1235` | validate_love_game_entry | 地图上角色标记可见、鼠标点击移动、HUD 角色信息、验证覆盖全部 7 项计划指标 |
| M18: Phase 8 代码结构收敛 | ✅ | `687eecf` | validate_love_game_entry | battle_scene/rich_text/FSB 统一使用 bs.isLoveBackend() |
| M19: M9-M12 清理 + Phase 8 交付基线 | ✅ | — | validate_love_game_entry | 清理旧阶段遗留, 冻结 Phase 8 基线 |
| M20: 基线冻结与缺口矩阵 | ✅ | `0f1c8ab` | validate_love_game_entry | 完整子系统台账, 缺口分级, 验证矩阵产出 |
| M21: 平台层收敛 | ✅ | `b1ae1c2` | validate_love_game_entry | 统一坐标/分辨率、事件路由、鼠标光标、音视频抽象、输入法入口、资源生命周期 |
| M22: GUI 核心控件库 | ✅ | `55085dc` | validate_love_game_entry | 按钮/输入框/列表/滑块/进度条/模态弹窗/遮罩/拖拽窗口 |
| M23: 主场景窗口群 | ✅ | `d6effd8` | validate_love_game_entry | 人物框/道具栏/快捷栏/任务追踪/小地图/系统消息/对话栏/技能/召唤兽窗口 |
| M24: NPC/对话/地图传送/遇怪 | ✅ | `618f942` | validate_love_game_entry | NPC渲染/对话系统(1501/1502)/地图传送/遇怪触发/遮罩懒加载 |
| M25: 战斗系统正式化 | ✅ | `e535520` | validate_love_game_entry | 真实战斗UI(7按钮操作栏)/自动战斗/胜负检测/结算画面/遇怪战斗 |
| M26: 账号与持久化正式化 | ✅ | `ebbf411` | validate_love_game_entry | love.filesystem主存储/自动保存(120s)/退出保存/多账号角色切换 |
| M27: IME/视频/音频补完 | ✅ | `506a638` | validate_love_game_entry | love.textediting IME组合态/BGM+战斗音乐/音效安全包装/视频.ogv兼容 |
| M28: 最终门禁与发布 | ✅ | `8da8a12` | validate_love_game_entry (20/20) | 多场景回归(Smoke+Integration+E2E+Stability)全部通过 |
| M29: 战斗UI布局与命令栏补完 | ✅ | `5465508` | battle_ui_layout_test + validate_love_game_entry | 统一战斗UI默认坐标来源，补齐人物/召唤兽自动按钮，导出 battle_idle 状态快照 |
| M30: 战斗UI验证门禁补强 | ✅ | `1f1dc17` | battle_ui_layout_test + validate_love_game_entry | `battle_idle` 状态快照断言接入主验证脚本，形成战斗UI自动门禁 |
| M31: 战斗面板控件坐标覆盖扩展 | ✅ | `496ddef` | battle_ui_layout_test + validate_love_game_entry | 道具栏/召唤栏/自动栏/人物栏/人物抗性栏关键按钮坐标纳入统一布局与验证快照 |
| M32: 自动栏策略接入真实自动出手 | ✅ | `6e40bce` | battle_ui_layout_test + validate_love_game_entry | 自动栏“设置”切换为快捷法术优先/默认攻击，并驱动 LOVE 自动出手逻辑读取自动指令 |
| **GGE→LOVE2D 全功能完成Plan** | ✅ **M20-M28 全部完成** | — | validate_love_game_entry | 基线冻结→平台层→GUI→主场景→NPC/地图→战斗→持久化→IME/音频→门禁 |

## 战斗UI增量修复

### M29: 战斗UI布局与命令栏补完 (2026-04-09)
- 新增 `script/battle/battle_ui_layout.lua` 作为战斗界面默认坐标来源，覆盖命令栏、法术栏、道具栏、召唤栏、自动栏、人物栏。
- 战斗命令栏补齐第9个人物按钮和第5个召唤兽按钮的自动战斗入口，与战斗分析文档中的按钮全集保持一致。
- `battle_idle` 验证状态导出新增战斗命令栏按钮数量、自动按钮坐标、窗口默认坐标，便于后续门禁脚本断言。

### M30: 战斗UI验证门禁补强 (2026-04-09)
- 新增 `tests/battle_ui_layout_test.ps1`，对战斗布局模块、命令栏按钮数量、自动按钮点击链路、验证状态导出字段做快速静态断言。
- `tools/validate_love_game_entry.ps1` 在视觉回归阶段新增 `battle_idle` 状态文件校验，直接验证按钮数量与窗口坐标快照。

### M31: 战斗面板控件坐标覆盖扩展 (2026-04-09)
- `script/battle/battle_ui_layout.lua` 新增道具栏、召唤栏、自动栏、人物栏、人物抗性栏的关键控件坐标函数。
- 战斗道具栏、召唤栏、自动栏、人物栏、人物抗性栏改为复用统一布局坐标，减少散落硬编码。
- `battle_idle` 状态快照新增关闭、整理、存款、召唤确认、自动栏按钮、人物栏按钮、人物抗性栏窗口等字段，并由主验证脚本直接断言。

### M32: 自动栏策略接入真实自动出手 (2026-04-09)
- 自动栏“设置”按钮改为切换“快捷法术优先 / 默认攻击”两种本地策略，不再与“取消”按钮表现重叠。
- `script/bootstrap/love_game_entry.lua` 的 `submitAutoBattleCommand` 开始读取战斗单位的 `数据.自动指令`，让 LOVE 单机战斗自动出手真正消费自动栏配置。
- `battle_idle` 状态快照新增自动栏当前人物操作、召唤兽操作与自动策略字段，静态测试与主验证脚本同步覆盖。

## Sprint 1-6 架构增强 (2026-04-07)

### Sprint 1: 渲染契约层
- 逻辑视口系统 (1024×720 固定分辨率, 坐标变换)
- 像素对齐 (nearest-neighbor 采样, math.floor 对齐)
- `renderState` 全局状态, F6 调试信息切换

### Sprint 2: GUI 协议层
- GUI 控件协议 (zIndex/focus/hover/pressed/clipChildren/modal/事件处理)
- GUI 管理器 (窗口栈/模态/capture/焦点管理/事件分发)
- 按钮增强 (双击/重复按下/快捷键/音效)
- 列表增强 (双击/hover/事件分发)
- 窗口增强 (模态/活动状态/关闭按钮)

### Sprint 3: 窗口注册系统
- 工厂注册表模式 (`self.窗口系统`)
- 6个LOVE窗口转换为注册工厂 (人物框/快捷技能栏/小地图/消息框/任务追踪栏/对话栏)
- 向后兼容别名

### Sprint 4: 地图分层渲染
- 5层渲染函数 (地面/角色/遮罩/NPC/HUD)
- 共享摄像机计算 (`_calcCamera`/`_calcTileRange`)
- F7 调试面板 + 1-5 层级开关
- `getMapRenderState()` 导出API

### Sprint 5: 战斗UI状态机
- 阶段映射 (`_battlePhaseMap`: 等待→idle, 命令→select_command, 执行→executing, 结算→settlement)
- 命令构造API (`_battleCommandAPI`: 攻击/法术/道具/召唤/逃跑/保护)
- `getBattleState()` / `getBattlePhase()` 导出API

### Sprint 6: 视觉回归门禁
- 验证场景停帧点 (env `HEMA_LOVE_VALIDATE_SCENE`=title/role_select/main_city/battle_idle)
- 场景截图自动导出 (`captureValidationSnapshot`)
- 渲染状态dump (`exportValidationState`)
- PowerShell 视觉比对报告 (基线/当前/MATCH/DIFF/NEW/MISSING)
- 缺口矩阵三列扩展 (视觉基线/自动回归/责任文件)

### Phase 1 复刻修复 (2026-04-07)
**目标**: 修复回归 bug，将前台界面从 LOVE stub 收回到真实 bootstrap 模块

**修复项**:
- `pauseBGM nil crash`: BGM 函数从 `function NAME()` 改为 `NAME = function()` 显式赋值 + rawset 全局
- `标题/分区/选角闪烁`: 恢复 draw 管线 (procs 1/3/6 先绘制 fallback, 跳过 ctrl.显示)
- `整秒处理崩溃`: 添加 `tp.窗口.人物框` 存在性检查守护
- `rich_text UTF-8`: `_取文本左边()` 从 2 字节 GBK 改为 UTF-8 多字节解码 (3/4字节)
- `region bounds`: `加载默认选区` 添加 `默认状态`/`默认选区` 范围检查

**Bootstrap 模块加载** (5/5):
- `tryLoadBootstrap()` 使用 pcall 保护加载真实 bootstrap 模块
- ✅ title — WDF 背景 + 视频 + 3 按钮
- ✅ notice — 公告文本 + 丰富文本渲染
- ✅ region — 分区选择 + 服务器列表
- ✅ select_role — 角色列表 + 头像
- ✅ exit — 退出对话框
- ctrl.显示() 已启用，bootstrap 模块直接渲染 WDF 资源
- LOVE overlay 仅在 ctrl.显示 失败时绘制 (条件化兜底)

## LOVE2D 新增文件清单

### 运行时层
| 文件 | 职责 |
|------|------|
| `love_main.lua` | LOVE2D 入口 |
| `conf.lua` | 窗口配置 |
| `script/bootstrap/bootstrap.lua` | 脚本环境初始化 |
| `script/runtime/love_runtime.lua` | 帧循环 |
| `script/runtime/input_adapter.lua` | 事件→轮询 |
| `script/runtime/engine_compat.lua` | 引擎.XXX 兼容 (~500行) |

### 资源层
| 文件 | 职责 |
|------|------|
| `script/resources/backend_selector.lua` | 工厂中枢 (7个factory) |
| `script/resources/love_texture_class.lua` | 纹理 (含FFI指针锁定) |
| `script/resources/love_sprite_class.lua` | 精灵 (Quad/Canvas) |
| `script/resources/love_text_class.lua` | 字体 (缓存/置内容/置颜色) |
| `script/resources/love_audio_class.lua` | 音频 (love.audio) |
| `script/resources/love_particle_class.lua` | 粒子 (love.graphics.newParticleSystem) |
| `script/resources/love_bounding_box.lua` | 包围盒 (碰撞检测) |
| `script/resources/path_resolver.lua` | 路径归一化 |
| `script/resources/resource_provider.lua` | 统一资源访问 |
| `script/resources/wdf_provider.lua` | WDF资源包读取 |
| `script/resources/map_tile_cache.lua` | 地图瓦片缓存 |

### GUI层
| 文件 | 职责 |
|------|------|
| `script/gui/love_gui_control.lua` | GUI基础控件 (zIndex/focus/hover/pressed/clipChildren/modal/事件协议) |
| `script/gui/love_gui_manager.lua` | GUI管理器 (窗口栈/模态/capture/焦点/事件分发) |
| `script/gui/love_input_control.lua` | 文本输入控件 |
| `script/gui/love_button_class.lua` | 按钮控件 (双击/重复按下/快捷键/音效) |
| `script/gui/love_list_class.lua` | 列表控件 (双击/hover/事件分发) |
| `script/gui/love_window_class.lua` | 拖拽窗口 (模态/活动/关闭按钮) |
| `script/gui/love_dialog_class.lua` | 模态对话框 |
| `script/gui/love_slider_class.lua` | 滑块控件 |
| `script/gui/love_scroll_class.lua` | 滚动区域 |
| `script/gui/love_progress_class.lua` | 进度条控件 |

### 测试层
| 文件 | 职责 |
|------|------|
| `script/test/smoke_scene.lua` | M1 冒烟场景 |
| `script/test/m2_scene.lua` | M2 验证 |
| `script/test/m3_scene.lua` | M3 验证 (12项) |
| `script/test/m4_scene.lua` | M4 验证 (16项) |

### 正式游戏流程层 (M6+)
| 文件 | 职责 |
|------|------|
| `script/bootstrap/love_game_entry.lua` | 正式游戏装配器 (启动链/更新循环/战斗/地图/截图/退出保存) |
| `script/bootstrap/love_flow_adapter.lua` | 单机流程适配器 (网络客户端替代/角色注入) |

### 验证层
| 文件 | 职责 |
|------|------|
| `tools/validate_love_game_entry.ps1` | M28 20点回归 + 视觉回归 (截图比对/基线管理) |

**修改的核心文件**：
| 文件 | 修改说明 |
|------|----------|
| `love_main.lua` | 双模式调度 (game/test)，game 模式加载 love_game_entry |
| `script/global/main_controller.lua` | LOVE 分支: tryLoadBootstrap 加载真实 bootstrap 模块 (5/5)，窗口系统注册 |
| `script/global/global_config.lua` | f函数.读配置/写配置 stub + 整秒处理 guard |
| `script/bootstrap/love_game_entry.lua` | BGM 函数显式赋值修复, ctrl.显示 启用, overlay 条件化 |
| `script/bootstrap/region.lua` | 默认状态/选区 bounds checking |
| `script/system_class/rich_text.lua` | _取文本左边 UTF-8 多字节解码修复 (GBK→UTF-8) |
| `script/resources/love_sprite_class.lua` | GGE 兼容属性 (宽度/高度/纹理/_obj stub) |
| `script/resources/loader_class.lua` | nil 安全打印修复 |

## 正式游戏启动流程

```
love.load
  └─ love_game_entry.load()
      ├─ global_config (全局变量/颜色常量)
      ├─ f函数 stub (读配置/写配置)
      ├─ global_config_2 (系统参数)
      ├─ globals (共用函数/引擎兼容)
      ├─ 19个数据模块 (via safecreate)
      ├─ main_controller
      │   ├─ 资源层初始化 (loader_class, backend_selector)
      │   ├─ tryLoadBootstrap → title/notice/region/select_role/exit (5/5 成功)
      │   └─ 窗口系统注册 (人物框/快捷技能栏/小地图/消息框/任务追踪/对话栏)
      ├─ flow_adapter (单机模式/角色数据)
      ├─ 单机保存退出位置 注册
      └─ 进程 = 1 (标题界面)

进程状态机:
  1(标题) → 3(分区) → 6(选角) → 4(主场景) → quit(退出保存)

love.update → ctrl.更新(dt)
love.draw   → _drawFallback(兜底) → ctrl.显示(bootstrap WDF渲染) → overlay(仅在ctrl.显示失败时)
love.quit   → onQuit() → 引擎关闭开始 → 单机保存退出位置
```

## 已验证功能

- ✅ 窗口创建 + 60FPS 帧循环
- ✅ 纹理加载 (磁盘/内存/Canvas)
- ✅ 精灵渲染 (置区域/置颜色/链式调用)
- ✅ 中文字体 (TTF缓存/置内容/取宽高)
- ✅ WDF 资源包解析 (40+文件)
- ✅ WAS 动画帧解码 (8帧/7方向)
- ✅ 键鼠输入 (事件转轮询)
- ✅ 音频播放 (love.audio替代FMOD)
- ✅ 文本输入控件 (UTF-8/密码模式)
- ✅ 退出链 (引擎关闭/保存/音效)
- ✅ 富文本渲染 (颜色/下划线/删除线/背景)
- ✅ 粒子系统 (LOVE2D ParticleSystem)
- ✅ 包围盒碰撞检测
- ✅ 画线/画矩形
- ✅ INI配置读取兼容
- ✅ 正式游戏模式启动 (标题界面)
- ✅ 标题/公告/选角正式流程闭环
- ✅ 单机选角流程 (角色注入/flow_adapter)
- ✅ 进程4主场景骨架 (6窗口stub无崩溃)
- ✅ MAP 1208 瓦片预加载与主场景渲染
- ✅ 真实 battle_scene 接入闭环 (进入/显示/返回)
- ✅ 单机 battle_service 驱动的命令回合/流程包回归
- ✅ validation 通过真实 service 结束战斗 (非 timeout)
- ✅ 地图上角色可见 (圆形标记+名称标签+阴影)
- ✅ 鼠标点击移动 (点击地图平滑移动角色到目标位置)
- ✅ HUD 角色信息显示 (名称/等级/坐标)
- ✅ 退出保存落盘 (love.filesystem → APPDATA/LOVE/HemaClient/saves/)
- ✅ 重启读档回灌 (love.filesystem → flow_adapter)
- ✅ 逻辑视口 (1024×720 固定分辨率, nearest-neighbor 采样, 像素对齐)
- ✅ GUI控件协议 (zIndex/focus/hover/pressed/模态/事件分发)
- ✅ 窗口注册系统 (工厂模式, 6个窗口注册)
- ✅ 地图分层渲染 (5层/F7调试/层级开关)
- ✅ 战斗状态机 (阶段映射/命令构造API)
- ✅ 视觉回归门禁 (4场景截图/基线比对/状态dump)

## 已知限制 & 降级表现

| 功能 | 状态 | 说明 |
|------|------|------|
| 前台 bootstrap 模块 | ✅ 真实加载 | 5/5 模块通过 pcall 加载并渲染 WDF 资源 |
| 前台按钮交互 | 降级 | bootstrap 按钮渲染正常，点击通过 overlay 兜底路径或 引擎.鼠标弹起 处理 |
| 地图遮罩/云雾 | 降级 | FFI缓冲区跳过，地图基本可加载 |
| 全屏战斗法术 | 降级 | 使用占位粒子效果替代原生特效 |
| FMOD高级音效 | 降级 | love.audio 单声道替代 |
| 网络通信 | 未实现 | 单机模式下不需要 |
| 视频播放 | 降级 | 引擎.载入视频/播放视频 有 stub，实际视频不显示 |
| 地图完整渲染 | 未实现 | 需替换 glow/map_class 原生依赖 (Phase 9) |
| GUI 管理器集成 | 未集成 | love_gui_manager 功能完整但未连接 proc 4 窗口群 |
| 原始战斗命令/流程全量状态机 | 部分实现 | 已接入 singleplayer battle_service 驱动的命令回合与流程包；联网同步与更多战斗玩法分支仍未接管 |
| SQLite 单机仓库 | 降级 | LOVE 下 sqlite DLL 不可用时自动退回 text_repository，正式入口不再因驱动失败回退测试模式 |
| validation 战斗场景 | 降级 | 自动回归会裁剪为主角对单敌人的最小战斗，以保证在固定验证窗口内自然收到 5505 结束回包 |
| text_repository | 降级 | LOVE 环境缺少 lfs 时自动跳过，保存主路径为 love.filesystem |

## 存档说明

退出时角色位置通过 `love.filesystem` 保存到：
```
%APPDATA%/LOVE/HemaClient/saves/<账号>/<角色ID>/role.txt
```
格式：Lua table 序列化（`table.tostring`），包含角色ID、地图编号、坐标等。备用方案：text_repository（需lfs支持）。

## 文档索引

- [迁移计划](docs/GGE%20解析迁移到%20LOVE2D%20渲染Plan.md)
- [最终交付报告](docs/love2d_migration_delivery_report.md)
- [运行与验证手册](docs/love2d_runbook.md)
- [正式流程验证报告](docs/love_validation_20260406.md)
- [阶段交付报告](docs/delivery_report_20260405.md)
- [缺口矩阵](docs/love2d_gap_matrix.md)
- [Sprint计划](docs/LOVE2D版游戏复刻路线2026年4月7日.md)

## 视觉回归

运行视觉回归截图 (单场景):
```powershell
$env:HEMA_LOVE_VALIDATE="1"
$env:HEMA_LOVE_VALIDATE_SCENE="main_city"  # title / role_select / main_city / battle_idle
C:\Program1\LOVE\lovec.exe HemaClientSource
```

截图输出:
```
%APPDATA%/LOVE/HemaClient/validation_snapshots/
  ├─ current/    # 当前截图
  ├─ baseline/   # 基线截图
  └─ state/      # 渲染状态dump
```

完整回归 (含视觉比对):
```powershell
.\tools\validate_love_game_entry.ps1
```

---

## 中文英文化与编码治理 (历史工作)

### 允许改造

- 目录名
- 文件名
- 模块名
- 类名
- 函数名
- 变量名
- 全局表字段名
- 序列化字段名
- 相关编码治理脚本和文档

### 禁止改造

- 游戏内按钮文案
- NPC、人物、物品、剧情等面向玩家展示的中文文本
- 音频、图片、WDF 等二进制资源内容

## 命名约定

- 文件名与模块名：snake_case
- 类名：PascalCase
- 局部函数与局部变量：camelCase
- 兼容层文件：保留原中文文件名，仅作为过渡包装层，内部转发到英文模块

## 执行策略

1. 先建立映射清单与扫描基线。
2. 先改启动链，再改 Core 基础层，再改公共数据层，再改网络/存档层，最后改业务层。
3. 每批改动都保留兼容包装层，避免全仓同时失效。
4. 每批改动后都运行扫描与验证脚本，记录结果。

## 当前阶段产物

- 逐目录逐文件执行文档：[docs/directory_execution_plan.md](docs/directory_execution_plan.md)
- 中文标识扫描脚本：[tools/scan_chinese_identifiers.ps1](tools/scan_chinese_identifiers.ps1)
- 模块引用验证脚本：[tools/verify_module_references.ps1](tools/verify_module_references.ps1)
- 汇总验证脚本：[tools/run_migration_checks.ps1](tools/run_migration_checks.ps1)
- 模块别名生成脚本：[tools/generate_module_aliases.ps1](tools/generate_module_aliases.ps1)
- require 路径重写脚本：[tools/rewrite_require_paths.ps1](tools/rewrite_require_paths.ps1)
- require 路径完整性验证：[tools/check_require_paths.ps1](tools/check_require_paths.ps1)
- 首批执行与验证报告：[docs/phase1_execution_report.md](docs/phase1_execution_report.md)
- 阶段交付报告：[docs/delivery_report_20260405.md](docs/delivery_report_20260405.md)

## 验证入口

- 启动验证：启动_未打包客户端.bat
- 主入口代码：Main.lua
- 预加载入口：Main/main.lua
- 自动扫描：tools/run_migration_checks.ps1
- LOVE 正式流程自动验证：tools/validate_love_game_entry.ps1

## 当前已识别高风险区域

- 启动链：Main.lua、gge引擎.lua、Main/main.lua
- Core 基础库：Core/Game、Core/Server
- 公共数据层：script/global、script/game_data_center、script/data_center
- 数据兼容层：script/network、script/attribute_control、script/singleplayer

## 阶段性交付要求

- 保持可启动或可验证的中间状态
- 更新 README 与执行文档
- 运行扫描脚本并输出结果
- 记录仍未处理的风险与阻塞项

## 当前执行进度

- 已完成首批英文包装模块：engine.lua、script/network/data_exchange.lua、script/attribute_control/team_memory.lua。
- 已切换首批调用方到英文包装模块：Main.lua、Main/main.lua、script/global/变量1.lua、script/global/主控.lua、script/network/hp.lua、script/singleplayer/service_entry.lua。
- 已完成局部标识符英文化试点：Main.lua、script/network/数据交换.lua、script/attribute_control/队伍.lua。
- 已完成 Main.lua 直接依赖的数据层英文包装模块切换，覆盖 script/game_data_center、script/data_center、script/core_base、script/HMCJ 的首批入口文件。
- 已完成 Main.lua 直接依赖的战斗、资源、公告和 global 入口包装模块切换，进一步缩减顶层中文 require 路径。
- 已建立自动化别名生成与重写流程，最新 module_alias_map 已覆盖 265 个中文模块入口。
- 已完成 script/global/主控.lua、script/HMCJ/切换元素.lua、script/global/主显.lua、script/global/变量1.lua 的一轮核心别名可读化收敛，大量 uXXXX 过渡路径已切换为可读英文别名。
- 已完成活跃业务代码中的中文与 uXXXX require 清零；当前残留主要存在于兼容 wrapper 文件，用于维持旧中文源文件的过渡加载。
- 已开始将中文源文件本体迁移到英文实现文件，当前已完成 script/scene/event.lua 与 script/scene/second_scene.lua 的实现体承接，原中文文件降为兼容 wrapper。
- 已将 script/global/global_config.lua 与 script/resources/loader_class.lua 升级为英文真实实现体，对应的 script/global/变量1.lua 与 script/resources/加载类.lua 已降为兼容 wrapper。
- 已将 script/HMCJ/element_switch.lua 升级为英文真实实现体，对应的 script/HMCJ/切换元素.lua 已降为兼容 wrapper。
- 已将 script/global/dummy_role_control.lua 升级为英文真实实现体，对应的 script/global/假人控制.lua 已降为兼容 wrapper。
- 已稳定生成扫描与引用报告：docs/chinese_identifier_report.txt、docs/module_reference_report.txt。
- 已完成多轮静态校验和多次运行时启动验证；最新一次验证中 codex_runtime_probe.txt 与 codex_unpacked_probe.txt 的时间戳已刷新到 2026-04-05 22:57。
- 已完成 133 个 uXXXX 冗余中间文件的全量清理，详见 docs/deleted_uxxxx_files.txt。
- 已修复 glow/map_class.lua 断裂引用（改为正确路径 script/resources/Glow/MAP类）。
- 已从 ggedebug.lua 清理全部 codex_error_trace 调试代码。
- 已审计确认无循环 require 依赖。
- 新建 require 路径完整性验证工具 tools/check_require_paths.ps1，最新验证结果：1237 条 require 全部解析成功，0 缺失。
- 阶段交付报告：docs/delivery_report_20260405.md。