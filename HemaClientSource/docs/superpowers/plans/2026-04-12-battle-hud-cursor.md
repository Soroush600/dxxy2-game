# Battle HUD Cursor Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Restore a visible mouse cursor in LOVE battle view and keep the main HUD visible during battle while preserving the summon portrait in the top-left and leaving battle input behavior unchanged as much as possible.

**Architecture:** Keep `love_game_entry._drawMainWindows(ctrl)` as the single HUD rendering entrypoint and fix the battle-only early return so the base HUD still draws before battle windows. Replace unconditional cursor hiding in the LOVE runtime compatibility layer with an explicit visible-by-default policy so battle view regains a usable cursor without touching battle flow code.

**Tech Stack:** Lua, LOVE2D runtime wrappers, existing HMCJ HUD modules

---

### Task 1: Make system cursor visible by default in LOVE runtime

**Files:**
- Modify: `script/runtime/love_runtime.lua`
- Modify: `script/runtime/engine_compat.lua`
- Test: manual smoke verification in LOVE runtime

- [ ] **Step 1: Write the failing smoke expectation**

Record the expected behavior before editing code:

```text
Current behavior:
- Enter LOVE main scene -> cursor hidden
- Enter battle scene -> cursor still hidden

Expected behavior after fix:
- LOVE main scene shows a system cursor
- Battle scene keeps the cursor visible
- Cursor style changes via `引擎.置鼠标样式(...)` still work
```

- [ ] **Step 2: Reproduce the failure**

Run the current client through the existing LOVE entry flow.

Run: `love .`

Expected:
- Client starts normally
- Moving the mouse in main scene or battle view shows no system cursor

- [ ] **Step 3: Change the runtime window bootstrap to respect visible-by-default cursor policy**

Update `script/runtime/love_runtime.lua` so `createWindow(...)` uses the `showMouse` argument instead of always hiding the cursor.

```lua
function love_runtime:createWindow(title, width, height, fps, showMouse)
    self._title = title or "LOVE2D Game"
    self._width = width or 800
    self._height = height or 600
    self._fps = fps or 60
    if showMouse == nil then
        self._showMouse = true
    else
        self._showMouse = showMouse and true or false
    end
    self._vsync = true

    love.window.setTitle(self._title)
    love.window.setMode(self._width, self._height, {
        resizable = false,
        vsync = self._vsync and 1 or 0,
        minwidth = 800,
        minheight = 600,
    })
    self:setIcon((love.filesystem.getSource() or ".") .. "/image/logo/logo.png")
    love.mouse.setVisible(self._showMouse)
end
```

- [ ] **Step 4: Change engine compatibility mouse control to stop re-hiding the cursor**

Update `script/runtime/engine_compat.lua` so `引擎.置鼠标(鼠标)` mirrors the requested visibility instead of unconditionally calling `love.mouse.setVisible(false)`.

```lua
function 引擎.置鼠标(鼠标)
    if 鼠标 == nil then
        love.mouse.setVisible(true)
        return
    end
    love.mouse.setVisible(鼠标 and true or false)
end
```

- [ ] **Step 5: Re-run the smoke verification**

Run: `love .`

Expected:
- Main scene shows a visible system cursor
- Entering battle keeps the cursor visible
- No startup error is introduced by the runtime change

- [ ] **Step 6: Commit the cursor-only change**

```bash
git add script/runtime/love_runtime.lua script/runtime/engine_compat.lua
git commit -m "fix: restore LOVE cursor visibility"
```

### Task 2: Reuse main-scene HUD rendering during battle

**Files:**
- Modify: `script/bootstrap/love_game_entry.lua`
- Reference: `script/HMCJ/character_frame.lua`
- Test: manual in-client battle HUD verification

- [ ] **Step 1: Write the failing battle HUD expectation**

Record the current failure and the target state:

```text
Current battle behavior:
- Only limited battle-side controls remain visible
- Main HUD chain does not stay on screen in battle

Expected battle behavior after fix:
- Main role portrait + HP/MP bar remain in original position
- Summon portrait + HP/MP bar remain in top-left battle position
- Chat box, bottom control group, quick-skill bar, and top-right status area remain visible
- Non-battle `窗口显示()` windows still do not open in battle
```

- [ ] **Step 2: Reproduce the HUD failure**

Run: `love .`

Expected:
- Enter battle from the main scene
- Confirm the requested HUD elements are missing except for current battle leftovers

- [ ] **Step 3: Adjust `love_game_entry._drawMainWindows(ctrl)` render order**

Edit `script/bootstrap/love_game_entry.lua` so the base HUD always draws first, and battle mode only swaps the trailing window chain.

Target control flow:

```lua
function love_game_entry._drawMainWindows(ctrl)
    if not ctrl or ctrl.进程 ~= 4 or not ctrl.窗口 then
        return
    end

    local dt = rawget(_G, "全局dt") or 0
    local mx, my = love.mouse.getPosition()
    if 引擎 and type(引擎.取鼠标坐标) == "function" then
        mx, my = 引擎.取鼠标坐标()
    end

    ctrl.隐藏UI = false
    ctrl.选中UI = ctrl.下一次确定 and true or false
    ctrl.禁止通行 = false
    ctrl.按钮焦点 = false
    ctrl.禁止关闭 = false
    ctrl.消息栏焦点 = false

    -- existing focus/window detection stays in place
    -- existing message box / item focus / character frame / bottom frame / quick bar draws stay in place

    if ctrl.战斗中 then
        if type(ctrl.窗口显示2) == "function" then
            pcall(ctrl.窗口显示2, ctrl, dt, mx, my)
        end
        return
    end

    if type(ctrl.窗口显示) == "function" then
        pcall(ctrl.窗口显示, ctrl, dt, mx, my)
    end
end
```

Implementation requirement:

```text
Do not move battle flow into `battle_scene.lua`.
Do not replace `character_frame.lua` battle layout logic.
Only ensure the shared HUD draw calls happen before the battle-only branch returns.
```

- [ ] **Step 4: Verify that summon HUD placement still comes from `character_frame.lua`**

Check `script/HMCJ/character_frame.lua` and confirm the battle branch remains the source of truth:

```lua
if tp.战斗中 then
    self.bb背景:显示(0,0)
else
    self.bb背景:显示(596+全局游戏x差,0)
end

if tp.战斗中 then
    宝宝头像显示x, 宝宝头像显示y = 3, 3
end
```

If the battle branch still matches the confirmed spec, do not edit this file.

- [ ] **Step 5: Re-run battle HUD verification**

Run: `love .`

Expected:
- Main role portrait and HP/MP bars remain in the original top-right position
- Summon portrait and HP/MP bars appear in the top-left during battle
- Chat box, bottom controls, quick-skill bar, and top-right status area remain visible in battle
- No obvious non-battle popup windows appear automatically

- [ ] **Step 6: Commit the HUD reuse change**

```bash
git add script/bootstrap/love_game_entry.lua
git commit -m "fix: keep shared HUD visible in battle"
```

### Task 3: Run full regression check and document any residual risk

**Files:**
- Modify: `docs/superpowers/specs/2026-04-12-battle-hud-cursor-design.md` only if implementation differs
- Test: full manual regression

- [ ] **Step 1: Run end-to-end regression**

Run: `love .`

Expected verification route:

```text
1. Enter main scene
2. Confirm cursor is visible
3. Enter battle
4. Confirm cursor remains visible
5. Confirm main portrait HP/MP area is still in its original position
6. Confirm summon portrait HP/MP area is in the top-left
7. Confirm chat box, left-bottom controls, right-bottom quick bar, and top-right status area are visible
8. Exit battle and confirm main scene HUD still looks normal
```

- [ ] **Step 2: Check for residual regressions**

Capture outcomes for these specific risks:

```text
- Double-cursor symptom in any scene
- HUD covered by battle overlays or effects
- HUD clicks unexpectedly interrupt battle input
```

- [ ] **Step 3: Update spec only if implementation needed a deviation**

If no deviation was needed:

```text
Leave the approved spec unchanged.
```

If a deviation was required:

```text
Amend the spec with the exact implementation difference and why it was necessary.
```

- [ ] **Step 4: Commit the verified result**

If code changed in this task:

```bash
git add <changed-files>
git commit -m "test: verify battle HUD cursor regression"
```

If no files changed in this task:

```text
No commit needed.
```
