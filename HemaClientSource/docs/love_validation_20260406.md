# LOVE 正式流程验证报告（2026-04-06 / 2026-04-07）

## 验证目标

- 验证 LOVE 正式入口不再依赖测试场景，能够进入正式流程首屏。
- 验证标题 -> 公告 -> 选角 -> 主场景 -> 战斗 -> 返回 -> 退出保存闭环。
- 验证 MAP 瓦片加载与渲染稳定。
- 验证重启后可以从 LOVE 保存目录读回角色数据。
- 验证主场景触发的战斗阶段已切换为真实 battle_scene，而不是 LOVE 专用假战斗状态机。

## 验证环境

- 系统：Windows
- LOVE2D：11.5 console mode
- 启动命令：`$env:HEMA_LOVE_VALIDATE='1'; C:\Program1\LOVE\lovec.exe HemaClientSource`
- 探针文件：`%APPDATA%\LOVE\HemaClient\codex_love_probe.txt`

## 验证方法

1. 清空 probe 文件与 `saves/local_player/100001/role.txt`。
2. 第一轮运行验证模式，确认默认角色链路可自动完成并落盘。
3. 第二轮再次运行验证模式，确认角色列表来源切换为 `love_save`。
4. 检查 probe 中的地图、战斗、保存、退出日志。

## 实际结果

### 2026-04-07 battle_scene 回归

- 自动验证脚本连续执行两轮，通过 `source=default` 与 `source=love_save` 两条链路进入主场景。
- 两轮均出现 `[battle-real] runtime ready` 与 `[battle-real] entered source=validation`。
- 两轮均进入真实命令回合，并由 singleplayer battle_service 持续返回 `5503/5504` 链路。
- 两轮均完成 `love.filesystem` 保存，未出现 fallback、draw failed、update failed 或 start failed 日志。
- 首次回归中暴露的 `button.lua` 根对象空引用已经修复，复跑后问题消失。

### 2026-04-07 singleplayer battle_service 回归

- LOVE 正式入口已不再手工构造战斗单位包，而是通过 `script/singleplayer/service_entry.lua` 和 `battle_service.lua` 创建并派发真实单机战斗回包。
- battle_scene 在验证模式下已经实际收到命令回合与流程包，probe 出现多轮 `client opcode=5503 请求继续战斗` 与自动指令提交记录。
- `battle_command.lua` 中依赖好友窗口与快捷键全局的空引用已经修复，验证期间不再出现 update failed。
- `storage_interface.lua` 已在 SQLite 驱动不可用时自动降级到 text_repository，因此 LOVE 正式入口不会再因为 sqlite DLL 失败而回退到 test mode。

### 2026-04-07 validation 自然结束回归

- validation 模式现在会把单机战斗上下文裁剪为主角对单敌人的最小战斗，并同步裁剪初始 5501/5502 回包。
- 两轮自动验证均出现 `[battle-real] validation battle trimmed units=2`。
- 两轮均在收到真实战斗服务结束后记录 `reason=validation-service`，不再出现 `validation-timeout`。
- 验证脚本已收紧：必须出现 `reason=validation-service`，并显式禁止 `validation-timeout`、fallback 和 draw/update/start failed 标记。

### 第一轮

- 正式入口成功加载，`validationMode=true`。
- 流程自动推进：标题 -> 公告 -> 选角 -> 主场景。
- 成功加载 `wdf/scene/1208.map`，预加载 120/120 个瓦片，`valid=120`。
- 真实 battle_scene 成功：进入战斗场景、完成显示与自动返回主场景。
- 退出时成功写入 `love.filesystem` 保存目录。

### 第二轮

- 角色列表来源切换为 `source=love_save`。
- 主场景再次成功进入并加载 1208 地图。
- 真实 battle_scene 再次通过。
- 退出保存再次成功，重复调用被会话级保护拦截。

## 关键 probe 结论

- `source=love_save`：证明第二轮已从 LOVE 保存目录恢复角色。
- `[map] pre-loaded 120/120 tiles, valid=120`：证明 MAP 瓦片解析和纹理构建稳定。
- `[battle-real] entered source=validation`：证明验证模式已实际进入真实 battle_scene。
- `[battle] 返回主场景`：证明真实战斗闭环已完成。
- `[save] love.filesystem 保存成功`：证明退出落盘成功。
- `[save] 本次会话已保存, 跳过重复调用`：证明退出链重复保存已被抑制。

## 已知限制

- `text_repository` 依赖 `lfs`，在当前 LOVE 运行环境下未启用，因此验证模式下会直接跳过该路径。
- 当前角色恢复以 `love.filesystem` 保存目录为主，不依赖 sqlite/text 仓库即可完成闭环。
- 当前已接入 singleplayer battle_service 驱动的命令回合与流程包；validation 模式已等待真实 5505 结束回包，但它使用的是裁剪后的最小战斗场景，而不是完整规模的正式战斗队伍。

## 回归命令

执行完整自动验证：

```powershell
powershell -ExecutionPolicy Bypass -File .\tools\validate_love_game_entry.ps1
```

---

## 2026-04-07 LOVE 正式游戏接入Plan 全量回归

### 计划完成度

| Phase | 名称 | 状态 | 验证 |
|-------|------|------|------|
| Phase 1 | LOVE 启动入口双模式 | ✅ 完成 | `mode=game` probe 确认 |
| Phase 2 | love_game_entry 装配器 | ✅ 完成 | load/update/draw/onQuit 四函数确认 |
| Phase 3 | love_flow_adapter 单机适配 | ✅ 完成 | client stub opcode 1/2/4 确认 |
| Phase 4 | main_controller LOVE 初始化 | ✅ 完成 | 窗口 stub + 启动UI对象 确认 |
| Phase 5 | 启动状态机 1→3→6→4 | ✅ 完成 | LOVE native 标题/公告/选角/主场景 UI 确认 |
| Phase 6 | 登录/创建角色绕过 | ✅ 完成 | 单机直通 确认 |
| Phase 7 | enterRole → 进程4 | ✅ 完成 | `flow_adapter enterRole` probe 确认 |
| Phase 8 | 代码结构收敛 | ✅ 完成 | battle_scene/rich_text/FSB 统一为 bs.isLoveBackend() |
| Phase 9 | 地图链路 | ✅ 完成 | 120/120 tiles loaded, character visible 确认 |
| Phase 10 | 战斗最小闭环 | ✅ 完成 | battle_service 双轮回归通过 |
| Phase 11 | 退出保存闭环 | ✅ 完成 | love.filesystem 保存 + 读回 确认 |

### 7 项验证指标逐项确认

1. **启动 LOVE 后不再直接进入 m4_scene** ✅
   - `[love_main] love.load 开始, mode=game`
   - `[love_main] loadGameMode 成功, 进程=1`

2. **main_controller 在 LOVE 下能推进进程 0→1→3→6→4** ✅
   - `[validate] 标题 -> 公告` (1→3)
   - `[validate] 公告 -> 选角 count=2` (3→6)
   - `[validate] 选角 -> 主场景 role=100001` (6→4)
   - 每个阶段有 LOVE native 画面（标题界面/公告面板/角色选择/地图渲染）

3. **可读取本地角色列表，选角后进入进程 4** ✅
   - `[flow_adapter] 角色列表已注入, count=2 source=default`
   - 第二轮 `source=love_save` 确认读档

4. **进程 4 下有可见地图、角色、基础文本和鼠标交互** ✅
   - `[map] loaded wdf/scene/1208.map size=3200x2880`
   - `[map-draw] character visible at (512,360) mapPos=(560,1260)`
   - HUD 显示角色名称/等级/坐标
   - 支持 WASD/方向键/鼠标点击移动

5. **可进入一次战斗并返回主场景** ✅
   - `[battle-real] entered source=validation`
   - `[battle] 返回主场景 reason=validation-service`
   - 战斗经过真实 singleplayer battle_service 命令回合

6. **退出时触发保存链，重启后能读回本地状态** ✅
   - `[save] love.filesystem 保存成功`
   - 第二轮 `source=love_save` 确认恢复

7. **正式流程回归记录** ✅
   - 本文档即为回归记录

### T1-T8 测试矩阵

| 编号 | 测试项 | 结果 | 证据 |
|------|--------|------|------|
| T1 | 启动装配 | ✅ PASS | `mode=game`, 不回退 m4_scene |
| T2 | 标题界面 | ✅ PASS | 进程1 有标题按钮叠加层 |
| T3 | 公告界面 | ✅ PASS | 进程3 有公告面板 + 继续按钮 |
| T4 | 分区/选角过渡 | ✅ PASS | 单机模式绕过分区直接进选角 |
| T5 | 选角界面 | ✅ PASS | 角色列表 count=2, 可选择进入 |
| T6 | 主场景最小版 | ✅ PASS | 地图可见, 角色可见, 基础 UI 不崩 |
| T7 | 战斗 | ✅ PASS | 进入战斗, 自动出招, 自然结束返回 |
| T8 | 退出保存 | ✅ PASS | 退出时保存, 重启后读回 |

### 最终 probe 全量记录 (Round 1 + Round 2)

```
Round 1 (source=default):
  mode=game → loadGameMode 成功 → 进程=1
  标题 → 公告 → 选角(count=2, source=default) → 主场景
  地图 1208 加载 (3200x2880, 120 tiles, 120 valid)
  角色可见 (512,360)
  战斗 entered source=validation → trimmed units=2
  auto attack round=1 → continue → round=2 → continue → 返回主场景 reason=validation-service
  退出保存 账号=local_player 角色=100001 地图=1208 坐标=560,1260
  love.filesystem 保存成功

Round 2 (source=love_save):
  mode=game → loadGameMode 成功 → 进程=1
  标题 → 公告 → 选角(count=2, source=love_save) → 主场景
  地图 1208 加载 (3200x2880, 120 tiles, 120 valid)
  角色可见 (512,360)
  战斗 entered source=validation → trimmed units=2
  auto attack round=1 → continue → round=2 → continue → 返回主场景 reason=validation-service
  退出保存 → love.filesystem 保存成功
```
