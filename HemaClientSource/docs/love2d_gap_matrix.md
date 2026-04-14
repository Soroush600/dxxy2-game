# LOVE2D 全功能迁移 — 缺口矩阵 (M20)

> 基线日期：2026-04-07  
> 基线提交：`05b0809` (M20-prep)

## 子系统状态总表

| # | 子系统 | 当前状态 | GGE依赖点 | LOVE替代点 | 阻塞等级 | 验证方式 | 视觉基线 | 自动回归 | 责任文件 |
|---|--------|----------|-----------|------------|----------|----------|----------|----------|----------|
| 1 | 窗口/帧循环 | ✅ 发布级 | 引擎.创建/关闭 | love.window + engine_compat | — | smoke | — | ✅ probe | love_main.lua |
| 2 | 纹理加载 | ✅ 发布级 | gge_texture_class | love_texture_class (Canvas/FFI) | — | smoke | — | ✅ probe | love_texture_class.lua |
| 3 | 精灵渲染 | ✅ 发布级 | gge_sprite_class | love_sprite_class (Quad) | — | smoke | title | ✅ visual | love_sprite_class.lua |
| 4 | 中文字体 | ✅ 发布级 | gge_text_class (WDF) | love_text_class (TTF缓存) | — | smoke | title | ✅ visual | love_text_class.lua |
| 5 | 音频播放 | ✅ 演示级 | FMOD (fmod_class) | love_audio_class (love.audio) | P2 | integration | — | ✅ probe | love_audio_class.lua |
| 6 | 粒子系统 | ✅ 演示级 | gge_particle_class | love_particle_class | P2 | smoke | — | ✅ probe | love_particle_class.lua |
| 7 | 包围盒 | ✅ 发布级 | gge_bounding_box | love_bounding_box | — | smoke | — | ✅ probe | gge_bounding_box.lua |
| 8 | 键鼠输入 | ✅ 发布级 | 引擎.鼠标/按键 | input_adapter (事件→轮询) | — | smoke | — | ✅ probe | engine_compat.lua |
| 9 | INI配置 | ✅ 发布级 | 读配置 native | engine_compat 读配置 | — | smoke | — | ✅ probe | engine_compat.lua |
| 10 | WDF/WAS解析 | ✅ 发布级 | glow/wdf | MAP/wdf_provider | — | smoke | — | ✅ probe | wdf_provider.lua |
| 11 | 地图基础渲染 | ✅ 演示级 | glow/map_class | map_class + MAP + tile_cache | P1 | integration | main_city | ✅ visual | love_game_entry.lua |
| 12 | 地图遮罩/云雾/天气 | ❌ 未实现 | FFI缓冲区 | 需新实现 | P1 | e2e | main_city | ❌ | — |
| 13 | 地图分层遮挡 | ❌ 未实现 | 原生层级 | Canvas层级 | P1 | e2e | main_city | ❌ | love_game_entry.lua |
| 14 | 多地图切换 | ❌ 未实现 | 场景管理器 | love_game_entry过渡 | P1 | e2e | — | ❌ | love_game_entry.lua |
| 15 | 自动寻路 | ⚠️ stub | astart_class | 需集成到LOVE事件 | P1 | e2e | — | ❌ | astart_class.lua |
| 16 | 角色渲染 | ✅ 演示级 | 精灵+动画 | 圆形标记+名称 | P2 | integration | main_city | ✅ visual | love_game_entry.lua |
| 17 | NPC显示/对话 | ❌ 未实现 | 场景对象 | 需UI+对话系统 | P0 | e2e | main_city | ❌ | love_game_entry.lua |
| 18 | 任务系统 | ⚠️ 逻辑有 | dialog_service | 需表现层 | P0 | e2e | — | ❌ | dialog_service.lua |
| 19 | 漫游系统 | ❌ 未实现 | 移动+碰撞 | click-to-move基础有 | P1 | e2e | — | ❌ | love_game_entry.lua |
| 20 | **按钮控件** | ❌ 未实现 | button_class (ggeui) | 需love_button_class | **P0** | integration | title | ✅ visual | love_button_class.lua |
| 21 | **列表控件** | ❌ 未实现 | list_class (ggeui) | 需love_list_class | **P0** | integration | role_select | ✅ visual | love_list_class.lua |
| 22 | **滑块控件** | ❌ 未实现 | slider_class (ggeui) | 需love_slider_class | P1 | integration | — | ❌ | love_slider_class.lua |
| 23 | **进度条控件** | ❌ 未实现 | progress_class (ggeui) | 需love_progress_class | P1 | integration | — | ❌ | love_progress_class.lua |
| 24 | **输入框控件** | ✅ 发布级 | input_class (ggeui) | love_input_control | — | smoke | — | ✅ probe | love_input_control.lua |
| 25 | **多列表控件** | ❌ 未实现 | multi_list_class | 需love_multi_list_class | P1 | integration | — | ❌ | — |
| 26 | **弹窗/对话框** | ❌ 未实现 | 控件组合 | 需love_dialog_class | **P0** | integration | — | ❌ | love_dialog_class.lua |
| 27 | **模态遮罩** | ❌ 未实现 | GUI遮罩层 | love_gui_manager扩展 | P1 | integration | — | ❌ | love_gui_manager.lua |
| 28 | **拖拽窗口** | ❌ 未实现 | 窗口管理 | 需love_window_class | P1 | integration | — | ❌ | love_window_class.lua |
| 29 | **自适应容器** | ❌ 未实现 | adaptive_class | 需love_adaptive_class | P2 | integration | — | ❌ | — |
| 30 | **树控件** | ❌ 未实现 | tree_class | 需love_tree_class | P2 | integration | — | ❌ | — |
| 31 | **网格控件** | ❌ 未实现 | grid_class | 需love_grid_class | P2 | integration | — | ❌ | — |
| 32 | **滚动区域** | ❌ 未实现 | 容器 | 需love_scroll_class | P1 | integration | — | ❌ | love_scroll_class.lua |
| 33 | GUI事件分发 | ❌ 未实现 | 消息循环 | love_gui_manager扩展 | **P0** | integration | — | ❌ | love_gui_manager.lua |
| 34 | 主场景窗口群 | ⚠️ stub | main_controller 窗口 | 需真实窗口替换stub | **P0** | e2e | main_city | ✅ visual | main_controller.lua |
| 35 | 人物框 | ⚠️ stub | 窗口系统 | 需LOVE窗口 | P1 | e2e | main_city | ✅ visual | main_controller.lua |
| 36 | 道具栏/背包 | ⚠️ stub | 窗口系统 | 需LOVE窗口 | P1 | e2e | — | ❌ | — |
| 37 | 技能栏 | ⚠️ stub | 窗口系统 | 需LOVE窗口 | P1 | e2e | — | ❌ | — |
| 38 | 快捷栏 | ⚠️ stub | 窗口系统 | 需LOVE窗口 | P1 | e2e | main_city | ✅ visual | main_controller.lua |
| 39 | 系统消息 | ⚠️ stub | 窗口系统 | 需LOVE窗口 | P1 | e2e | — | ❌ | — |
| 40 | 任务追踪 | ⚠️ stub | 窗口系统 | 需LOVE窗口 | P1 | e2e | main_city | ✅ visual | main_controller.lua |
| 41 | 小地图 | ❌ 未实现 | 地图渲染 | Canvas缩略图 | P1 | e2e | main_city | ❌ | — |
| 42 | 对话栏 | ❌ 未实现 | 窗口系统 | 需LOVE窗口+富文本 | P1 | e2e | — | ❌ | — |
| 43 | 战斗-最小闭环 | ✅ 演示级 | battle_scene | service驱动 | — | validation | battle_idle | ✅ visual | love_game_entry.lua |
| 44 | 战斗-完整UI | ❌ 未实现 | game_battle 19文件 | 需LOVE包围盒适配 | P0 | e2e | battle_idle | ❌ | love_game_entry.lua |
| 45 | 战斗-技能/法术 | ⚠️ 部分 | battle_skill_bar | 需UI面板 | P1 | e2e | battle_idle | ❌ | — |
| 46 | 战斗-道具 | ⚠️ 部分 | battle_item_bar | 需UI面板 | P1 | e2e | — | ❌ | — |
| 47 | 战斗-召唤兽 | ⚠️ 部分 | battle_summon_bar | 需UI面板 | P1 | e2e | — | ❌ | — |
| 48 | 战斗-结算 | ✅ 演示级 | 5505回包 | service结束 | — | validation | — | ✅ probe | love_game_entry.lua |
| 49 | 登录/注册 | ❌ 未实现 | 网络协议 | 单机直通可用 | P2 | e2e | — | ❌ | — |
| 50 | 创建角色 | ❌ 未实现 | 网络协议 | flow_adapter有默认 | P2 | e2e | role_select | ❌ | love_flow_adapter.lua |
| 51 | 多账号切换 | ❌ 未实现 | 账号系统 | 需扩展 | P2 | e2e | — | ❌ | — |
| 52 | 数据保存 | ✅ 演示级 | love.filesystem | saves/目录 | P2 | validation | — | ✅ probe | love_game_entry.lua |
| 53 | 数据恢复 | ✅ 演示级 | love.filesystem | role.txt读取 | P2 | validation | — | ✅ probe | love_game_entry.lua |
| 54 | SQLite | ⚠️ 降级 | sqlite DLL | text_repository备用 | P2 | integration | — | ✅ probe | text_repository.lua |
| 55 | 视频播放 | ❌ 未实现 | GGE原生 | 需方案决策 | P1 | e2e | — | ❌ | — |
| 56 | 中文输入法(IME) | ❌ 未实现 | OS原生 | love.textinput+扩展 | P1 | e2e | — | ❌ | — |
| 57 | 过场动画 | ❌ 未实现 | 视频+特效 | 需方案 | P2 | e2e | — | ❌ | — |
| 58 | BGM完整覆盖 | ⚠️ 部分 | FMOD | love.audio | P2 | integration | — | ✅ probe | love_audio_class.lua |
| 59 | 音效完整覆盖 | ⚠️ 部分 | FMOD/FSB | love.audio | P2 | integration | — | ❌ | — |
| 60 | 坐标系统一 | ⚠️ 部分 | 引擎坐标 | engine_compat | P1 | smoke | — | ✅ probe | engine_compat.lua |
| 61 | 分辨率缩放 | ⚠️ 部分 | 引擎.置宽高 | conf.lua固定 | P1 | smoke | title | ✅ visual | love_main.lua |
| 62 | 鼠标光标 | ⚠️ 部分 | 引擎.鼠标 | love.mouse基础 | P2 | smoke | — | ❌ | — |
| 63 | 资源生命周期 | ⚠️ 部分 | 手动释放 | GC+缓存 | P2 | integration | — | ❌ | — |

## 风险分级

### P0 — 阻塞级 (必须先解决)
1. GUI控件库缺失 (按钮/列表/弹窗)
2. GUI事件分发缺失
3. 主场景窗口群仍是stub
4. 战斗完整UI未接入
5. NPC/任务表现层缺失

### P1 — 高优先级
1. 地图高级效果 (遮罩/天气/分层)
2. 多地图切换
3. 自动寻路集成
4. 拖拽窗口/滚动区域
5. 视频播放方案
6. 中文输入法
7. 坐标系/分辨率统一

### P2 — 中优先级
1. 音效完整覆盖
2. 角色完整动画
3. 自适应/树/网格控件
4. 登录注册流程
5. SQLite稳定性
6. 鼠标光标样式
7. 资源生命周期优化

## 验证矩阵

| 层级 | 测试类型 | 覆盖范围 | 当前状态 |
|------|----------|----------|----------|
| L1 | smoke | 启动/渲染/输入/音频 | ✅ 已有 |
| L2 | integration | GUI控件/地图/战斗/存档 | ⚠️ 需扩展 |
| L3 | e2e | 启动→登录→主城→NPC→任务→战斗→保存→恢复 | ❌ 需新建 |
