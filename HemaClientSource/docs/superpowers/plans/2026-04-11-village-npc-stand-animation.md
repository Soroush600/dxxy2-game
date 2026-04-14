# Village NPC Stand Animation Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make map NPCs render as looping stand animations instead of single-frame images, matching the documented 1464 fishing village behavior.

**Architecture:** Keep the existing map and scene NPC data sources, but change map-side NPC rendering to use the existing fake-character animation object pattern instead of directly loading one animation handle. Correct the 1464 model mapping that currently points `樵夫` at the wrong resource so the map loads the documented WAS asset.

**Tech Stack:** Lua, LOVE2D/GGE resource loader, WDF/WAS animation resources, git

---

### Task 1: Backup Current Branch State

**Files:**
- Modify: `d:/Code/10/HemaClientSource` git history only

- [ ] **Step 1: Inspect worktree before backup**

Run: `git status --short --branch`
Expected: shows current branch and pending tracked/untracked files

- [ ] **Step 2: Create the backup commit**

Run: `git add -A`

Run: `git commit -m "backup: before village npc stand animation"`

Expected: one local backup commit created on `master`

### Task 2: Add a Failing Regression Test for Animated Map NPC Creation

**Files:**
- Create: `d:/Code/10/HemaClientSource/tests/map_npc_animation_test.lua`

- [ ] **Step 1: Write the failing test**

```lua
local function 创建假资源()
  local calls = {}
  return {
    calls = calls,
    载入 = function(_, 包, 类型, id)
      local obj = {
        包 = 包,
        类型 = 类型,
        id = id,
        方向数 = 4,
        更新次数 = 0,
        显示次数 = 0,
        置方向 = function(self, dir) self.方向 = dir end,
        更新 = function(self) self.更新次数 = self.更新次数 + 1 end,
        显示 = function(self) self.显示次数 = self.显示次数 + 1 end,
        是否选中 = function() return false end,
        置高亮 = function() end,
        取消高亮 = function() end,
      }
      table.insert(calls, obj)
      return obj
    end,
  }
end

local test = {}

function test.map_npc_uses_fake_role_animation()
  local 假资源 = 创建假资源()
  local 假场景 = {
    资源 = 假资源,
    字体表 = {人物字体_ = {取宽度 = function() return 0 end}},
    场景 = {人物 = {id = 1}},
    窗口 = {对话栏 = {可视 = false}},
    可操作 = function() return false end,
  }
  引擎 = 引擎 or {}
  引擎.场景 = 假场景

  local 假人类 = require("script/global/dummy_role")
  local npc = 假人类.创建({名称 = "渔村村长", 模型 = "黄大仙", X = 37, Y = 25, 方向 = 0})

  assert(npc.假人 ~= nil, "expected fake role animation container")
  assert(npc.假人["静立"] ~= nil, "expected stand animation")
  assert(npc.假人["静立"].类型 == "网易假人动画", "expected fake-role animation loader")
end

return test
```

- [ ] **Step 2: Run test to verify it fails**

Run: `lua tests/map_npc_animation_test.lua`
Expected: FAIL because the test file returns functions but no runner exists yet, or because setup dependencies are still missing

- [ ] **Step 3: Add the minimal test harness needed by this repository**

```lua
local suite = require("tests/map_npc_animation_test")
for name, fn in pairs(suite) do
  local ok, err = pcall(fn)
  if not ok then
    io.stderr:write(name .. ": " .. tostring(err) .. "\n")
    os.exit(1)
  end
end
print("ok")
```

- [ ] **Step 4: Run test to verify it fails for the right reason**

Run: `lua tests/run_map_npc_animation_test.lua`
Expected: FAIL from real NPC creation wiring mismatch, not syntax/setup errors

### Task 3: Route Map NPC Rendering Through Animated Fake-Role Objects

**Files:**
- Modify: `d:/Code/10/HemaClientSource/script/game_map/map_class.lua`
- Modify: `d:/Code/10/HemaClientSource/script/data_center/model_library.lua`

- [ ] **Step 1: Replace direct map NPC resource loading with fake-role creation**

```lua
local 地图假人类 = require("script/global/dummy_role")

function 地图类:添加npc(数据)
  if #数据 == 0 then
    return
  end
  self.npc = {}
  for n = 1, #数据 do
    self.npc[n] = 地图假人类.创建({
      名称 = 数据[n].名称,
      称谓 = 数据[n].称谓,
      模型 = 数据[n].动画,
      X = 数据[n].x,
      Y = 数据[n].y,
      方向 = 数据[n].方向,
      编号 = n,
      id = n,
    })
  end
end
```

- [ ] **Step 2: Update map NPC render/update path to call the object API**

```lua
for n = 1, #self.npc do
  local npc = self.npc[n]
  if npc ~= nil then
    npc:显示(dt, 鼠标.x, 鼠标.y, 偏移)
  end
end
```

- [ ] **Step 3: Correct the `樵夫` model mapping to the documented stand animation resource**

```lua
elseif ch == "樵夫" then
  chs[1] = 0x00256001
  chs[5] = "zhsmx.wdf"
```

- [ ] **Step 4: Run the focused test to verify it passes**

Run: `lua tests/run_map_npc_animation_test.lua`
Expected: PASS with `ok`

### Task 4: Verify Fishing Village Behavior and Prevent Regressions

**Files:**
- Modify: `d:/Code/10/HemaClientSource/tests/map_npc_animation_test.lua`

- [ ] **Step 1: Add a regression assertion for the 1464 `樵夫` resource mapping**

```lua
function test.qiaofu_uses_documented_special_resource()
  local 数据 = 引擎.取大话模型("樵夫")
  assert(数据[1] == 0x00256001, "expected documented stand animation id")
  assert(数据[5] == "zhsmx.wdf", "expected documented zhsmx.wdf package")
end
```

- [ ] **Step 2: Run the focused test suite**

Run: `lua tests/run_map_npc_animation_test.lua`
Expected: PASS with `ok`

- [ ] **Step 3: Run a repository-level smoke verification relevant to LOVE entry**

Run: `git diff -- script/game_map/map_class.lua script/data_center/model_library.lua tests/map_npc_animation_test.lua tests/run_map_npc_animation_test.lua`
Expected: only the intended NPC animation changes appear
