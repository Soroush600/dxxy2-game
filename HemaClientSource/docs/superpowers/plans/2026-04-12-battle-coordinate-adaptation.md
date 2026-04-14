# Battle Coordinate Adaptation Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make battle unit positions, HP/MP bars, command buttons, and battle popup panels follow the existing adaptive coordinate system so they land correctly at `1024×720`.

**Architecture:** Keep the existing `840×620` battle coordinates as the canonical base layout. Wire the existing adaptation entrypoints in `script/battle/battle_scene.lua` and `script/battle/battle_ui_layout.lua` to apply `全局游戏x差` and `全局游戏y差` consistently, while leaving battle flow, formation logic, and panel internals intact.

**Tech Stack:** Lua, LOVE2D client runtime, existing battle UI layout helpers

---

### Task 1: Enable battle field position offsets

**Files:**
- Modify: `script/battle/battle_scene.lua`
- Reference: `docs/13自适应坐标系统.md`
- Test: manual battle entry at `1024×720`

- [ ] **Step 1: Record the current failing expectation**

```text
Current:
- 战斗单位站位虽然调用了适配函数，但 `偏移x/偏移y` 为 0
- 我方人物、我方召唤兽、敌方在 1024×720 下仍停留在 840×620 基准区域

Expected:
- 战斗单位初始站位按 `x差=184`、`y差=100` 迁移到 1024×720 对应区域
- 阵法、攻击、返回原位继续以新初始点工作
```

- [ ] **Step 2: Run a baseline startup check**

Run: `love .`

Expected:
- Client starts without Lua errors
- Entering battle shows the old `840×620` style unit placement

- [ ] **Step 3: Update battle layout parameter calculation**

Change `script/battle/battle_scene.lua` so `取战斗布局参数()` uses the existing global adaptive deltas instead of returning zero offsets.

Target shape:

```lua
local function 取战斗布局参数(战斗背景)
	local 可视宽度, 可视高度 = 取战斗可视宽高()
	local 背景宽度, 背景高度 = 取战斗背景宽高(战斗背景)
	local x差 = 可视宽度 - 战斗基准宽度
	local y差 = 可视高度 - 战斗基准高度
	return {
		偏移x = x差,
		偏移y = y差,
		可视宽度 = 可视宽度,
		可视高度 = 可视高度,
		背景宽度 = 背景宽度,
		背景高度 = 背景高度
	}
end
```

Implementation requirement:

```text
Do not rewrite `刷新阵法位置()`.
Do not touch `script/game_battle/battle_unit.lua`.
Let existing base positions continue to flow through `适配战斗坐标()`.
```

- [ ] **Step 4: Verify battlefield movement behavior manually**

Run: `love .`

Expected:
- 我方/敌方/召唤兽初始站位整体右移、下移
- 至少打一回合时，出手后能回到新的初始位置
- 不出现 Lua 报错

- [ ] **Step 5: Commit the battlefield offset change**

```bash
git add script/battle/battle_scene.lua
git commit -m "fix: enable adaptive battle unit offsets"
```

### Task 2: Centralize adaptive offsets for battle HUD anchors and command buttons

**Files:**
- Modify: `script/battle/battle_ui_layout.lua`
- Reference: `docs/13自适应坐标系统.md`
- Reference: `docs/03战斗场景页面控件和按钮详细分析.md`
- Test: manual battle HUD check at `1024×720`

- [ ] **Step 1: Record the failing HUD expectation**

```text
Current:
- `取命令面板坐标()` returns fixed base coordinates
- 主战斗区控件与命令按钮组没有统一吃到 x差/y差

Expected:
- 命令面板整体按差值平移
- 命令按钮继续保持原有排列，只是跟随面板锚点移动
- 怨气、怒气、回合标题、自动战斗按钮等主场景战斗控件落到 1024×720 对应位置
```

- [ ] **Step 2: Add reusable offset helpers inside `battle_ui_layout.lua`**

Introduce small helper functions to avoid duplicating `x差/y差` arithmetic.

Target shape:

```lua
local function 应用全局偏移(x, y)
	local x差, y差 = 战斗界面布局.取全局差值()
	return x + x差, y + y差
end

local function 应用横向偏移(x, y)
	local x差 = select(1, 战斗界面布局.取全局差值())
	return x + x差, y
end
```

Implementation requirement:

```text
Keep helpers local to `battle_ui_layout.lua`.
Prefer additive offset only; do not introduce scaling.
```

- [ ] **Step 3: Update main battle anchor functions**

Adjust these functions to use the offset helpers:

- `取命令面板坐标()`
- `取命令按钮坐标()`
- `取主场景控件坐标()`

Target behavior:

```lua
function 战斗界面布局.取命令面板坐标()
	return 应用全局偏移(730, 185)
end

function 战斗界面布局.取主场景控件坐标(名称)
	-- return adapted coordinates from the base table
end
```

Implementation requirement:

```text
For command buttons, remove duplicate extra offset math after the panel itself already moves.
Keep the current row ordering for 人物 and 召唤兽 buttons.
```

- [ ] **Step 4: Verify battle HUD anchor positions manually**

Run: `love .`

Expected:
- 怨气、怒气、回合文本、观战按钮、自动战斗按钮位置正确
- 战斗命令按钮组整体落位正确
- 不出现按钮堆叠或多次偏移

- [ ] **Step 5: Commit the anchor adaptation change**

```bash
git add script/battle/battle_ui_layout.lua
git commit -m "fix: adapt battle command and hud anchors"
```

### Task 3: Adapt battle popup panel windows without changing panel internals

**Files:**
- Modify: `script/battle/battle_ui_layout.lua`
- Reference: `script/game_battle/battle_item_bar.lua`
- Reference: `script/game_battle/battle_summon_bar.lua`
- Reference: `script/game_battle/battle_character_panel.lua`
- Reference: `script/battle/battle_auto_bar.lua`
- Test: manual panel-by-panel inspection at `1024×720`

- [ ] **Step 1: Record the failing panel expectation**

```text
Current:
- 法术栏、道具栏、自动栏、人物栏、召唤栏等窗口仍大量使用 840×620 基准坐标

Expected:
- 窗口整体在 1024×720 下落位正确
- 面板内部排版关系不变
- 不做比例缩放，不改面板业务逻辑
```

- [ ] **Step 2: Adapt window origin functions**

Update `取窗口默认位置()` to add adaptive offsets while preserving special centering logic for `召唤栏`.

Target shape:

```lua
function 战斗界面布局.取窗口默认位置(名称)
	if 名称 == "召唤栏" then
		local 宽度 = 取数值(rawget(_G, "全局游戏宽度"), 840)
		local x = math.floor(宽度 / 2 - 213)
		local _, y差 = 战斗界面布局.取全局差值()
		return x, 30 + y差
	end
	return 应用全局偏移(baseX, baseY)
end
```

- [ ] **Step 3: Adapt panel control/display coordinate functions**

Update these functions so absolute screen-anchored panel coordinates receive the proper offset:

- `取道具栏控件坐标()`
- `取道具栏分页坐标()`
- `取召唤栏控件坐标()`
- `取召唤栏显示坐标()`
- `取自动栏控件坐标()`
- `取自动栏显示坐标()`
- `取人物栏控件坐标()`
- `取人物栏显示坐标()`

Implementation rule:

```text
If a value represents a point inside a panel texture and the panel object already moves as a whole, keep it unchanged.
If a value is used directly as a screen-space anchor by the battle UI code, apply the same additive offset strategy.
Verify each callsite before adding offsets to avoid double-shifting.
```

- [ ] **Step 4: Inspect panel callsites for double-offset risk**

Check these files before finalizing the offset decision:

- `script/game_battle/battle_item_bar.lua`
- `script/game_battle/battle_summon_bar.lua`
- `script/game_battle/battle_character_panel.lua`
- `script/battle/battle_auto_bar.lua`
- `script/bootstrap/love_game_entry.lua`

Expected:
- Confirm whether each returned coordinate is panel-local or screen-space
- Only offset screen-space uses

- [ ] **Step 5: Verify every battle popup panel manually**

Run: `love .`

Expected:
- 法术栏打开位置正确
- 道具栏打开位置正确，翻页/按钮文字仍对齐
- 自动栏打开位置正确，标题和按钮不漂移
- 人物栏打开位置正确，头像/标签/数值对齐
- 召唤栏打开位置正确，列表、高亮、名称、技能图标不乱

- [ ] **Step 6: Commit the popup panel adaptation change**

```bash
git add script/battle/battle_ui_layout.lua
git commit -m "fix: adapt battle popup panel coordinates"
```

### Task 4: Final regression and documentation sync

**Files:**
- Modify: `docs/superpowers/specs/2026-04-12-battle-coordinate-adaptation-design.md` (only if implementation differs)
- Test: full regression commands

- [ ] **Step 1: Run diff hygiene check**

Run: `git diff --check`

Expected:
- No new diff format errors
- If CRLF warnings appear, verify they are warnings only and not broken hunks

- [ ] **Step 2: Run startup verification**

Run: `love .`

Expected:
- No startup Lua error within the first few seconds
- Can enter battle and open the target battle panels

- [ ] **Step 3: Run full manual regression checklist**

Verify:

```text
- 战斗单位站位在 1024×720 下正确
- 血法条跟随站位移动
- 战斗命令按钮组位置正确
- 法术栏 / 道具栏 / 自动栏 / 人物栏 / 召唤栏位置正确
- 打一回合后单位返回原位正常
- 未引入新的战斗界面错位
```

- [ ] **Step 4: Sync spec only if implementation diverged**

If any callsite analysis showed a different boundary than the spec assumed, update:

`docs/superpowers/specs/2026-04-12-battle-coordinate-adaptation-design.md`

Otherwise leave the spec unchanged.

- [ ] **Step 5: Commit the final verification pass**

```bash
git add script/battle/battle_scene.lua script/battle/battle_ui_layout.lua docs/superpowers/specs/2026-04-12-battle-coordinate-adaptation-design.md
git commit -m "chore: verify adaptive battle coordinate update"
```
