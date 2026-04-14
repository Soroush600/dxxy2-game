# T1-T8 测试矩阵报告

**测试日期**: 2026-04-06  
**测试环境**: Windows / LOVE2D 11.5 (LuaJIT)  
**基准提交**: milestone-7 (基于 milestone-6 dfad262)

---

## T1 - 启动装配层 ✅ PASS

| 检查点 | 结果 | 证据 |
|--------|------|------|
| 不回退到 m4_scene | ✅ | probe: `mode=game` |
| 不黑屏 | ✅ | 窗口打开并保持运行 5+ 秒 |
| love_game_entry loaded | ✅ | probe: `[love_game_entry] load 完成, 进程=1` |
| controller init ok | ✅ | probe: `loadGameMode 成功` |
| 第一帧进程值 0 或 1 | ✅ | probe: `进程=1` |

**probe 日志**:
```
[love_main] love.load 开始, mode=game
[love_main] loadGameMode 开始
[love_game_entry] load 开始
[flow_adapter] setupSinglePlayerGlobals
[love_game_entry] load 完成, 进程=1
[love_main] loadGameMode 成功, 进程=1
[love_main] love.load 完成, mode=game
```

---

## T2 - 标题界面层 ⚠️ PARTIAL

| 检查点 | 结果 | 说明 |
|--------|------|------|
| 标题背景渲染 | ⚠️ | 标题模块加载成功，精灵创建无报错，但 WDF 纹理依赖运行时文件 |
| 按钮交互 | ⚠️ | 按钮对象已创建（进入游戏/注册账号/退出），需手动验证 hover/click |
| 点击"进入游戏"推进到进程3 | ⚠️ | 逻辑已连线，需手动交互测试 |
| 退出逻辑 | ✅ | 退出按钮连接 love.event.quit()，保存链已验证 |

**说明**: title.lua 模块通过 safecreate 成功加载，无崩溃。视觉效果需要 WDF 资源文件。

---

## T3 - 公告界面层 ⚠️ SKIP

| 检查点 | 结果 | 说明 |
|--------|------|------|
| 富文本显示 | ⚠️ | rich_text_class 已集成，需运行时资源验证 |
| 滚轮交互 | ⚠️ | love_main.lua 已挂接 wheelmoved 回调 |
| 进程推进 | ⚠️ | 需手动交互从进程3推进 |

**说明**: 需要从进程1手动点击"进入游戏"才能到达公告界面。

---

## T4 - 分区选择层 ⚠️ SKIP

| 检查点 | 结果 | 说明 |
|--------|------|------|
| 服务器列表 | ⚠️ | region.lua 有单机模式分支 |
| 无网络连接 | ✅ | flow_adapter 拦截所有网络请求 |
| 流程推进 | ⚠️ | 需手动交互 |

---

## T5 - 角色选择层 ⚠️ PARTIAL

| 检查点 | 结果 | 说明 |
|--------|------|------|
| 角色列表显示 | ✅ | flow_adapter 注入 2 个角色 (逍遥生 Lv120, 玄剑娥 Lv100) |
| 角色进入 | ✅ | enterRole() 正确设置 ctrl.队伍[1] 并推进到进程4 |
| 上次选中记录 | ⚠️ | 未实现角色选择记忆 |

**验证**: 通过自动推进测试验证 `flow_adapter.enterRole(100001)` 正确将进程推到 4。

---

## T6 - 主场景显示层 ⚠️ PARTIAL

| 检查点 | 结果 | 说明 |
|--------|------|------|
| 进程到达 4 | ✅ | probe: `进程→4 (主场景)` |
| 地图可见 | ❌ | Phase 9 未实现 (glow/map_class 依赖) |
| 角色可见 | ❌ | 需要地图系统支撑角色渲染 |
| 六窗口不崩 | ✅ | 消息框/人物框/底图框/快捷栏/时辰/任务追踪栏 stub 在进程4运行 60+ 帧无崩溃 |

**验证**: 进程4自动推进后运行 3 秒（约 180 帧），无 nil 崩溃。

---

## T7 - 战斗执行层 ❌ NOT IMPLEMENTED

| 检查点 | 结果 | 说明 |
|--------|------|------|
| 进入战斗 | ❌ | Phase 10 未实现 |
| 基础动画 | ❌ | battle_scene.lua 2887 行需逐行适配 |
| 音效播放 | ⚠️ | love_audio_class 已就绪，但战斗触发链未连接 |
| 正常退出 | ❌ | 需要战斗系统基础设施 |

**阻塞原因**: battle_scene.lua 包含 412 个公开方法和复杂状态机。已有 LOVE 检测 (`_isLove`) 和 backend_selector 集成，但需要大量细节适配。

---

## T8 - 退出保存层 ✅ PASS

| 检查点 | 结果 | 证据 |
|--------|------|------|
| 退出保存触发 | ✅ | probe: `[love_main] love.quit 触发` → `[love_game_entry] onQuit 触发` |
| 本地数据落盘 | ✅ | `APPDATA/LOVE/HemaClient/saves/local_player/100001/role.txt` 已创建 |
| 数据内容完整 | ✅ | 角色ID=100001, 地图数据.x=28, y=63, 名称=测试玩家, 等级=120 |

**保存路径**: `C:/Users/wzy60/AppData/Roaming/LOVE/HemaClient/saves/local_player/100001/role.txt`

**保存内容**:
```lua
{["角色坐标"]={["x"]=28,["y"]=63},["角色ID"]=100001,["id"]=100001,
["造型"]="逍遥生",["名称"]="测试玩家",["数字id"]=100001,["模型"]="逍遥生",
["性别"]=1,["账号"]="local_player",["等级"]=120,
["地图数据"]={["x"]=28,["编号"]=0,["y"]=63},["门派"]="大唐官府"}
```

---

## 总结

| 测试 | 状态 | 关键阻塞 |
|------|------|----------|
| T1 启动装配 | ✅ PASS | — |
| T2 标题界面 | ⚠️ PARTIAL | 需手动交互验证视觉 |
| T3 公告界面 | ⚠️ SKIP | 需手动交互到达 |
| T4 分区选择 | ⚠️ SKIP | 需手动交互到达 |
| T5 角色选择 | ⚠️ PARTIAL | 角色注入已验证，UI 需手动验证 |
| T6 主场景 | ⚠️ PARTIAL | 进程4稳定，但地图/角色渲染需 Phase 9 |
| T7 战斗 | ❌ BLOCKED | 需 Phase 10 (battle_scene 适配) |
| T8 退出保存 | ✅ PASS | — |

**自动化验证通过**: T1, T6(部分), T8  
**需手动验证**: T2-T5  
**需后续开发**: T6(地图渲染), T7(战斗系统)
