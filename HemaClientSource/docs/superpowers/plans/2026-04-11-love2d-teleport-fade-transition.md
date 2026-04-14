# LOVE2D 传送淡入淡出实现计划

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** 给 LOVE2D 的地图传送增加一次局部淡入淡出过渡，传送触发后先淡出到黑，切图完成后再淡入回来。

**Architecture:** 只在 `script/bootstrap/love_game_entry.lua` 里加一个轻量传送过渡状态机，复用现有 `_pendingMapTransfer` 和 `executeMapTransfer()` 作为切图入口，不改服务端协议，不改地图数据结构。过渡层由 `draw()` 末尾的全屏黑色遮罩绘制，`update()` 负责推进淡出、执行切图、等待新地图加载并开始淡入。

**Tech Stack:** Lua, LOVE2D, 现有单机地图传送链路。

---

### Task 1: 在 LOVE2D 入口里加入传送过渡状态机

**Files:**
- Modify: `HemaClientSource/script/bootstrap/love_game_entry.lua`

- [ ] **Step 1: 设计状态字段和触发入口**

在文件顶部新增一个局部过渡状态表，包含 `phase`、`timer`、`duration`、`targetMapId`、`x`、`y`，并新增一个小型 helper，把传送请求统一写入 `_pendingMapTransfer` 和过渡状态。

- [ ] **Step 2: 验证传送请求仍然只进同一条链路**

Run: `rg -n "_pendingMapTransfer =|_mapTransition|executeMapTransfer" HemaClientSource/script/bootstrap/love_game_entry.lua`

Expected: 传送请求点、切图执行点、过渡状态都在同一个文件内，且没有新增别的传送入口。

- [ ] **Step 3: 让切图执行在过渡结束后才发生**

把 `update()` 里对 `_pendingMapTransfer` 的处理改成“先推进淡出，淡出结束后再执行 `executeMapTransfer(ctrl)`”，并在地图切换完成后切到等待新地图加载/淡入的阶段。

- [ ] **Step 4: 手工确认状态流**

Run: `rg -n "fade_out|fade_in|wait_load|_pendingMapTransfer" HemaClientSource/script/bootstrap/love_game_entry.lua`

Expected: 能看到完整状态流，且没有把黑屏保护、战斗结算或对话状态混进过渡逻辑里。

### Task 2: 绘制淡入淡出遮罩

**Files:**
- Modify: `HemaClientSource/script/bootstrap/love_game_entry.lua`

- [ ] **Step 1: 在 draw 尾部加入全屏遮罩**

在 `draw()` 的地图和 UI 绘制之后，根据过渡状态绘制一个黑色全屏矩形；淡出阶段从透明到不透明，淡入阶段从不透明到透明。

- [ ] **Step 2: 验证遮罩不影响普通渲染**

Run: `rg -n "setColor%(|rectangle%(%\"fill\"" HemaClientSource/script/bootstrap/love_game_entry.lua`

Expected: 遮罩绘制只出现在统一的过渡函数里，不会散落到地图/NPC/HUD 绘制分支中。

- [ ] **Step 3: 观察渲染顺序**

手动进一次东海渔村并触发任意传送阵，确认顺序是“当前画面 -> 逐渐变黑 -> 切图 -> 新地图逐渐恢复”。

### Task 3: 校验并备份

**Files:**
- Modify: `HemaClientSource/script/bootstrap/love_game_entry.lua`
- Add: `HemaClientSource/docs/superpowers/plans/2026-04-11-love2d-teleport-fade-transition.md`

- [ ] **Step 1: 跑一次语法/差异检查**

Run: `git -C HemaClientSource diff --check`

Expected: 没有空白符或补丁格式错误。

- [ ] **Step 2: 跑一次启动烟雾验证**

Run: `love.exe --console HemaClientSource`

Expected: 进入东海渔村后，传送阵触发时看到淡入淡出过渡，没有黑屏卡死。

- [ ] **Step 3: 做 git 备份提交**

Run:

```bash
git -C HemaClientSource add script/bootstrap/love_game_entry.lua docs/superpowers/plans/2026-04-11-love2d-teleport-fade-transition.md
git -C HemaClientSource commit -m "feat: add love2d teleport fade transition"
```

Expected: 提交里只包含这次传送过渡相关修改。
