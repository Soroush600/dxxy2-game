# LOVE Player Animation State Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Upgrade the LOVE2D main-scene player renderer from a single looping animation to state-based `静立` / `行走` / `奔跑` playback that follows the current movement state.

**Architecture:** Keep the LOVE-side lightweight `_mapState` player model, but replace `playerAnim` with a small animation set and an explicit `currentPlayerAction`. Load player resources through `引擎.取大话模型()` using the classic stand/walk/run slots, derive action from the existing LOVE move-target speed, and render/update only the currently active action in proc4.

**Tech Stack:** Lua, LOVE2D, existing `引擎`/`tp.资源` animation loaders, PowerShell regex regression tests.

---

## File Structure

- Modify: `script/bootstrap/love_game_entry.lua`
  - Add a dedicated player animation-set loader separate from the NPC stand-animation helper.
  - Replace single-animation update/draw flow with action-aware state selection in proc4.
  - Synchronize direction across all loaded player animations when movement direction changes.
- Create: `tests/love_player_animation_loader_test.ps1`
  - Lock in stand/walk/run resource loading and stand fallback behavior.
- Create: `tests/love_player_animation_proc4_state_test.ps1`
  - Lock in proc4 update/draw path using `currentPlayerAction` and `playerAnims[...]` instead of a single `playerAnim`.
- Reuse: `tests/east_fishing_village_validation.ps1`
  - Verify LOVE still enters map 1464/proc4 cleanly after the player animation changes.

### Task 1: Create a Local Backup Commit

**Files:**
- Modify: none
- Test: none

- [ ] **Step 1: Check the current worktree state before the backup**

```bash
git -C d:\Code\10\HemaClientSource status --short
```

Expected: existing NPC animation changes and the player-animation spec commit are visible; no destructive cleanup is needed.

- [ ] **Step 2: Create the backup commit that snapshots the current state**

```bash
git -C d:\Code\10\HemaClientSource add -A
git -C d:\Code\10\HemaClientSource commit -m "backup: before love player animation states"
```

Expected: a new local commit is created before any player-animation code edits begin.

- [ ] **Step 3: Record the backup commit hash for later reference**

```bash
git -C d:\Code\10\HemaClientSource rev-parse --short HEAD
```

Expected: a short commit hash is printed and can be cited in the implementation notes.

### Task 2: Write the Failing Player Animation Loader Regression Test

**Files:**
- Create: `tests/love_player_animation_loader_test.ps1`
- Test: `tests/love_player_animation_loader_test.ps1`

- [ ] **Step 1: Write the failing loader test**

```powershell
$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -notmatch 'local function _createPlayerAnimationSet\(modelName, direction\)') {
    throw "love_game_entry.lua is missing _createPlayerAnimationSet"
}

if ($loveEntryText -notmatch 'return ctrl\.资源:载入\(modelData\[5\], "网易WDF动画", animId\)') {
    throw "love_game_entry.lua is missing 网易WDF动画 player animation loading"
}

if ($loveEntryText -notmatch 'playerAnims\["静立"\]') {
    throw "love_game_entry.lua is missing playerAnims[\"静立\"] assignment"
}

if ($loveEntryText -notmatch 'playerAnims\["行走"\]') {
    throw "love_game_entry.lua is missing playerAnims[\"行走\"] assignment"
}

if ($loveEntryText -notmatch 'playerAnims\["奔跑"\]') {
    throw "love_game_entry.lua is missing playerAnims[\"奔跑\"] assignment"
}

if ($loveEntryText -notmatch 'local walkId = modelData\[2\] or standId') {
    throw "love_game_entry.lua is missing stand fallback for walk animation"
}

if ($loveEntryText -notmatch 'local runId = modelData\[3\] or standId') {
    throw "love_game_entry.lua is missing stand fallback for run animation"
}

Write-Host "love_player_animation_loader_test: ok"
```

- [ ] **Step 2: Run the loader test to verify it fails first**

```bash
powershell -ExecutionPolicy Bypass -File d:\Code\10\HemaClientSource\tests\love_player_animation_loader_test.ps1
```

Expected: FAIL with messages indicating `_createPlayerAnimationSet` or `playerAnims[...]` does not exist yet.

- [ ] **Step 3: Implement the minimal player animation-set loader in `love_game_entry.lua`**

```lua
local function _createPlayerAnimationSet(modelName, direction)
    local engine = rawget(_G, "引擎")
    local ctrl = rawget(_G, "tp")
    if type(engine) ~= "table" or type(ctrl) ~= "table" or type(ctrl.资源) ~= "table" then
        return nil
    end
    local modelResolver = engine.取大话模型
    if type(modelResolver) ~= "function" or type(ctrl.资源.载入) ~= "function" then
        return nil
    end

    local candidates = {modelName, "逍遥生", "剑侠客"}
    for i = 1, #candidates do
        local name = tostring(candidates[i] or "")
        if name ~= "" then
            local okModel, modelData = pcall(modelResolver, name)
            if okModel and type(modelData) == "table" and modelData[5] and modelData[1] then
                local standId = modelData[1]
                local walkId = modelData[2] or standId
                local runId = modelData[3] or standId
                local playerAnims = {}

                local function loadAnim(animId)
                    local okAnim, anim = pcall(function()
                        return ctrl.资源:载入(modelData[5], "网易WDF动画", animId)
                    end)
                    if okAnim and type(anim) == "table" and type(anim.置方向) == "function" then
                        pcall(anim.置方向, anim, tonumber(direction) or 0)
                    end
                    return okAnim and type(anim) == "table" and anim or nil
                end

                playerAnims["静立"] = loadAnim(standId)
                playerAnims["行走"] = loadAnim(walkId) or playerAnims["静立"]
                playerAnims["奔跑"] = loadAnim(runId) or playerAnims["静立"]

                if playerAnims["静立"] or playerAnims["行走"] or playerAnims["奔跑"] then
                    return playerAnims
                end
            end
        end
    end
    return nil
end
```

- [ ] **Step 4: Re-run the loader test to verify it passes**

```bash
powershell -ExecutionPolicy Bypass -File d:\Code\10\HemaClientSource\tests\love_player_animation_loader_test.ps1
```

Expected: `love_player_animation_loader_test: ok`

- [ ] **Step 5: Commit the loader/test checkpoint**

```bash
git -C d:\Code\10\HemaClientSource add tests/love_player_animation_loader_test.ps1 script/bootstrap/love_game_entry.lua
git -C d:\Code\10\HemaClientSource commit -m "test: cover love player animation loading"
```

### Task 3: Write the Failing Proc4 Player State Regression Test

**Files:**
- Create: `tests/love_player_animation_proc4_state_test.ps1`
- Test: `tests/love_player_animation_proc4_state_test.ps1`

- [ ] **Step 1: Write the failing proc4 state test**

```powershell
$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -match '_mapState\.playerAnim and type\(_mapState\.playerAnim\.更新\) == "function"') {
    throw "love_game_entry.lua still updates a single playerAnim in proc4"
}

if ($loveEntryText -notmatch '_mapState\.currentPlayerAction = "静立"') {
    throw "love_game_entry.lua is missing default currentPlayerAction initialization"
}

if ($loveEntryText -notmatch 'local action = \(_mapState\.moveTargetSpeed or 180\) >= 300 and "奔跑" or "行走"') {
    throw "love_game_entry.lua is missing speed-based walk/run action selection"
}

if ($loveEntryText -notmatch '_mapState\.currentPlayerAction = action') {
    throw "love_game_entry.lua does not persist the resolved player action"
}

if ($loveEntryText -notmatch 'local activeAnim = m\.playerAnims and m\.playerAnims\[m\.currentPlayerAction or "静立"\]') {
    throw "love_game_entry.lua does not draw the active action animation"
}

Write-Host "love_player_animation_proc4_state_test: ok"
```

- [ ] **Step 2: Run the proc4 state test to verify it fails first**

```bash
powershell -ExecutionPolicy Bypass -File d:\Code\10\HemaClientSource\tests\love_player_animation_proc4_state_test.ps1
```

Expected: FAIL because the runtime still references `_mapState.playerAnim` and has no `currentPlayerAction`.

- [ ] **Step 3: Implement the minimal proc4 state model and update flow**

```lua
local function _setPlayerAnimationDirection(playerAnims, direction)
    if type(playerAnims) ~= "table" then
        return
    end
    local dir = tonumber(direction) or 0
    for _, action in ipairs({"静立", "行走", "奔跑"}) do
        local anim = playerAnims[action]
        if type(anim) == "table" and type(anim.置方向) == "function" then
            pcall(anim.置方向, anim, dir)
        end
    end
end

local function _resolvePlayerAction(m)
    if type(m) ~= "table" then
        return "静立"
    end
    if m.moveTargetX and m.moveTargetY then
        local action = (m.moveTargetSpeed or 180) >= 300 and "奔跑" or "行走"
        m.currentPlayerAction = action
        return action
    end
    m.currentPlayerAction = "静立"
    return "静立"
end
```

And replace the proc4 player animation update block with:

```lua
if proc == 4 and _mapState and type(_mapState) == "table" then
    local activeAction = _resolvePlayerAction(_mapState)
    local activeAnim = _mapState.playerAnims and _mapState.playerAnims[activeAction]
    if activeAnim and type(activeAnim.更新) == "function" then
        pcall(activeAnim.更新, activeAnim, dt)
    end
    if type(_mapState.npcs) == "table" then
        for i = 1, #_mapState.npcs do
            local npc = _mapState.npcs[i]
            if type(npc) == "table" and npc.anim and type(npc.anim.更新) == "function" then
                pcall(npc.anim.更新, npc.anim, dt)
            end
        end
    end
end
```

- [ ] **Step 4: Re-run the proc4 state test to verify it passes**

```bash
powershell -ExecutionPolicy Bypass -File d:\Code\10\HemaClientSource\tests\love_player_animation_proc4_state_test.ps1
```

Expected: `love_player_animation_proc4_state_test: ok`

- [ ] **Step 5: Commit the proc4 state checkpoint**

```bash
git -C d:\Code\10\HemaClientSource add tests/love_player_animation_proc4_state_test.ps1 script/bootstrap/love_game_entry.lua
git -C d:\Code\10\HemaClientSource commit -m "feat: add love player action state switching"
```

### Task 4: Switch the Draw Path to Action-Aware Player Rendering

**Files:**
- Modify: `script/bootstrap/love_game_entry.lua`
- Test: `tests/love_player_animation_proc4_state_test.ps1`

- [ ] **Step 1: Initialize the player animation set in `_drawLayerCharacter()`**

```lua
if not m.playerAnims then
    local modelName = ctrl and ctrl.队伍 and ctrl.队伍[1]
        and (ctrl.队伍[1].模型 or ctrl.队伍[1].造型 or ctrl.队伍[1].model_name)
    m.playerAnims = _createPlayerAnimationSet(modelName, m.playerDirection or 0)
    m.currentPlayerAction = m.currentPlayerAction or "静立"
end
```

- [ ] **Step 2: Draw only the current action animation with fallback to stand**

```lua
local activeAnim = m.playerAnims and m.playerAnims[m.currentPlayerAction or "静立"]
if not activeAnim and m.playerAnims then
    activeAnim = m.playerAnims["静立"]
end

local drawnByAnim = false
if activeAnim and type(activeAnim.显示) == "function" then
    local ok = pcall(activeAnim.显示, activeAnim, charScreenX, charScreenY)
    drawnByAnim = ok and true or false
end
```

- [ ] **Step 3: Update direction for all three player animations when movement heading changes**

```lua
if _mapState.moveTargetX and _mapState.moveTargetY then
    local dx = _mapState.moveTargetX - _mapState.camX
    local dy = _mapState.moveTargetY - _mapState.camY
    local direction = _mapState.playerDirection or 0
    if math.abs(dx) > math.abs(dy) then
        direction = dx >= 0 and 2 or 6
    elseif math.abs(dy) > 0 then
        direction = dy >= 0 and 4 or 0
    end
    if direction ~= _mapState.playerDirection then
        _mapState.playerDirection = direction
        _setPlayerAnimationDirection(_mapState.playerAnims, direction)
    end
end
```

- [ ] **Step 4: Re-run the proc4 state regression after the draw-path change**

```bash
powershell -ExecutionPolicy Bypass -File d:\Code\10\HemaClientSource\tests\love_player_animation_proc4_state_test.ps1
```

Expected: PASS with no fallback to the deprecated single `playerAnim` path.

- [ ] **Step 5: Commit the draw-path checkpoint**

```bash
git -C d:\Code\10\HemaClientSource add script/bootstrap/love_game_entry.lua
git -C d:\Code\10\HemaClientSource commit -m "feat: render love player by action state"
```

### Task 5: Run End-to-End Regression Verification

**Files:**
- Test: `tests/love_player_animation_loader_test.ps1`
- Test: `tests/love_player_animation_proc4_state_test.ps1`
- Test: `tests/east_fishing_village_validation.ps1`

- [ ] **Step 1: Run the focused player animation regressions**

```bash
powershell -ExecutionPolicy Bypass -File d:\Code\10\HemaClientSource\tests\love_player_animation_loader_test.ps1
powershell -ExecutionPolicy Bypass -File d:\Code\10\HemaClientSource\tests\love_player_animation_proc4_state_test.ps1
```

Expected:

```text
love_player_animation_loader_test: ok
love_player_animation_proc4_state_test: ok
```

- [ ] **Step 2: Run the existing LOVE East Fishing Village validation**

```bash
powershell -ExecutionPolicy Bypass -File d:\Code\10\HemaClientSource\tests\east_fishing_village_validation.ps1
```

Expected: `east_fishing_village_validation: ok`

- [ ] **Step 3: Run a final git diff review before the finish commit**

```bash
git -C d:\Code\10\HemaClientSource diff -- script/bootstrap/love_game_entry.lua tests/love_player_animation_loader_test.ps1 tests/love_player_animation_proc4_state_test.ps1
```

Expected: diff shows only the player animation-set loader, proc4 state switching, and the two new tests.

- [ ] **Step 4: Commit the verified feature**

```bash
git -C d:\Code\10\HemaClientSource add script/bootstrap/love_game_entry.lua tests/love_player_animation_loader_test.ps1 tests/love_player_animation_proc4_state_test.ps1
git -C d:\Code\10\HemaClientSource commit -m "feat: add love player stand walk run animations"
```

- [ ] **Step 5: Capture the verification evidence for the final report**

```bash
git -C d:\Code\10\HemaClientSource rev-parse --short HEAD
git -C d:\Code\10\HemaClientSource status --short
```

Expected: the feature commit hash is available, and `git status --short` is clean or only contains unrelated user changes that were not touched by this work.
