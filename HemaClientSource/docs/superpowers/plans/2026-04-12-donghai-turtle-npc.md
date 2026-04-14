# 东海渔村大海龟 NPC Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add a clickable “大海龟” NPC to 东海渔村 and let its dialog open a “开始比试” entry that reuses the existing single-player trial battle flow.

**Architecture:** Keep the scene NPC data as the source of truth for placement and appearance. Add one NPC entry in the东海渔村 block, then extend the single-player dialog service with a name-based branch for `大海龟` that returns the new dialog options and routes `开始比试` into the existing `创建试炼战斗回包()` path. Avoid new battle systems or custom scene code.

**Tech Stack:** Lua, existing scene NPC table, single-player dialog service, single-player battle service.

---

### Task 1: Add the turtle NPC to scene data

**Files:**
- Modify: `script/data_center/scene_npc.lua:622-630`

- [ ] **Step 1: Add the new scene entry**

Insert a new East Sea Fish Village NPC entry in the `地图ID == 1464` block:

```lua
elseif 地图ID == 1464 then
	假人[1] = {名称="渔村村长",模型="黄大仙",分类="任务",X=58,Y=27,方向=0}
	假人[2] = {名称="渔夫",模型="老渔夫",分类="传送",X=25,Y=90,方向=0}
	假人[3] = {名称="江湖郎中",模型="药店老板",分类="商业",X=70,Y=40,方向=0}
	假人[4] = {名称="马面",模型="马面",分类="任务",X=105,Y=105,方向=0}
	假人[5] = {名称="乞丐",模型="乞丐",分类="任务",X=90,Y=70,方向=0}
	假人[6] = {名称="服装店老板",模型="服装店老板",分类="商业",X=47,Y=55,方向=0}
	假人[7] = {名称="樵夫",模型="樵夫",分类="普通",X=25,Y=15,方向=0}
	假人[8] = {名称="情花仙子",模型="情花仙子",分类="任务",X=40,Y=80,方向=0}
	假人[9] = {名称="天赎星君",模型="灵兽仙",分类="任务",X=108,Y=44,方向=0}
	假人[10] = {名称="大海龟",模型="海龟",分类="普通",X=264,Y=1548,方向=0}
end
```

Keep the new entry consistent with the rest of the East Sea Fish Village data and do not touch other maps.

- [ ] **Step 2: Run a quick data check**

Run:

```powershell
rg -n "地图ID == 1464|大海龟|X=264,Y=1548" script/data_center/scene_npc.lua
```

Expected: the new NPC line appears in the 1464 block and no other map is changed.

- [ ] **Step 3: Commit the data change**

```bash
git add script/data_center/scene_npc.lua
git commit -m "feat: add turtle npc to east sea village"
```

### Task 2: Add turtle dialog and battle entry

**Files:**
- Modify: `script/singleplayer/dialog_service.lua:102-130,191-217`
- Modify: `script/singleplayer/battle_service.lua:3362-3400`

- [ ] **Step 1: Add the turtle-specific dialog branch**

Extend `生成普通回复(NPC)` with a `大海龟` branch:

```lua
  elseif 名称 == "大海龟" then
    return "我是一只大海龟，生活在这片海域。", {"开始比试", "算了"}
```

This keeps the dialog flow inside the existing single-player dialog service and makes the option visible only for the turtle NPC.

- [ ] **Step 2: Route “开始比试” into battle**

Extend `处理选择对话(内容)` with a `大海龟`-specific path before the fallback cleanup:

```lua
  if 上下文.NPC名称 == "大海龟" and 事件 == "开始比试" then
    self.状态:清理对话上下文()
    local 战斗服务 = require("script/singleplayer/battle_service")(self.状态, self.存档)
    return 战斗服务:创建试炼战斗回包()
  end
```

Keep `算了` inside the existing early-return list so it just closes the dialog.

- [ ] **Step 3: Confirm the battle service path is reusable**

If the battle service needs a distinct helper for this NPC later, add a tiny wrapper that simply calls `创建试炼战斗回包()`. For this task, do not create a new battle mode; the direct reuse is the intended behavior.

- [ ] **Step 4: Run dialog and battle sanity checks**

Run:

```powershell
rg -n "大海龟|开始比试|创建试炼战斗回包" script/singleplayer/dialog_service.lua script/singleplayer/battle_service.lua
love .
```

Expected:
- `大海龟` appears in the dialog service branch.
- `开始比试` is routed into the existing trial battle entry.
- LOVE starts without script errors.

- [ ] **Step 5: Commit the dialog change**

```bash
git add script/singleplayer/dialog_service.lua script/singleplayer/battle_service.lua
git commit -m "feat: add turtle dialog battle entry"
```

### Task 3: Verify the full NPC flow in-game

**Files:**
- Test only: no file changes

- [ ] **Step 1: Enter East Sea Fish Village**

Launch the game and move to map `1464` so the new NPC is loaded through `script/data_center/scene_npc.lua`.

- [ ] **Step 2: Open the turtle dialog**

Click `大海龟` and confirm the dialog text and options are shown, especially `开始比试`.

- [ ] **Step 3: Start the battle**

Choose `开始比试` and confirm the existing single-player trial battle begins instead of dropping into a dead end.

- [ ] **Step 4: Verify cancel path**

Reopen the dialog and choose `算了`; confirm it closes cleanly and does not affect other East Sea Fish Village NPCs.

- [ ] **Step 5: Optional backup**

If the in-game flow is correct, create a git bundle backup of the repo state before moving on.
