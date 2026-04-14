# Default Phoenix Summon Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make Phoenix the default battle summon for every role in the LOVE2D singleplayer flow, including existing saved roles.

**Architecture:** Add one shared helper module that can construct the default Phoenix summon and repair a role’s summon state in place. Use it in role creation so new archives are seeded correctly, then use the same helper during role entry so older archives are migrated once and persisted through the existing save path. Keep battle code unchanged unless verification shows a missing field; battle should continue to consume `宝宝列表` and `参战宝宝` normally.

**Tech Stack:** Lua, existing singleplayer role storage, existing summon template system, existing LOVE2D startup flow.

---

### Task 1: Add shared Phoenix helper

**Files:**
- Create: `script/singleplayer/role_summon_defaults.lua`
- Test: `love .`

- [ ] **Step 1: Create the shared helper module**

```lua
local role_summon_defaults = {}

local function 构造默认凤凰召唤兽()
  local 凤凰 = {
    名称 = "凤凰",
    模型 = "凤凰",
    认证码 = tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999999)),
    忠诚度 = 100,
    亲密度 = 500000,
    等级 = 160,
    转生 = 3,
    成长 = 1.275,
    初血 = 36,
    初法 = 180,
    初攻 = 48,
    初敏 = 60,
    根骨 = 60,
    灵性 = 260,
    力量 = 0,
    敏捷 = 80,
    金 = 0,
    木 = 0,
    水 = 0,
    火 = 95,
    土 = 5,
    技能格子 = 8,
    已开格子 = 8,
    技能 = {},
    内丹 = {
      {技能 = "浩然正气", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0},
      {技能 = "暗渡陈仓", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0},
      {技能 = "借力打力", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0},
    },
    龙之骨 = {次数 = 0, 初血 = 0, 初法 = 0, 初攻 = 0, 初敏 = 0},
    天生技能 = {"地狱烈火", "天雷怒火", "三味真火", "烈火骄阳"},
    天生抗性 = {{数值 = 30, 类型 = "物理吸收"}},
    参战信息 = 1,
    染色方案 = 0,
    染色组 = {0, 0, 0},
    类型 = 1,
  }
  local 成长 = 凤凰.成长
  凤凰.最大气血 = math.ceil(成长 * 凤凰.等级 * (0.7 * 凤凰.初血 + 凤凰.根骨) + 凤凰.初血)
  凤凰.最大魔法 = math.ceil(成长 * 凤凰.等级 * (0.7 * 凤凰.初法 + 凤凰.灵性) + 凤凰.初法)
  凤凰.伤害 = math.ceil(成长 * 0.2 * 凤凰.等级 * (0.7 * 凤凰.初攻 + 凤凰.力量) + 凤凰.初攻)
  凤凰.速度 = math.ceil((凤凰.敏捷 + 凤凰.初敏) * 成长)
  凤凰.气血 = 凤凰.最大气血
  凤凰.魔法 = 凤凰.最大魔法
  return 凤凰
end

local function 修复默认凤凰召唤兽(角色数据)
  if type(角色数据) ~= "table" then
    return false
  end
  local 凤凰 = 构造默认凤凰召唤兽()
  if type(凤凰) ~= "table" then
    return false
  end
  角色数据.宝宝列表 = type(角色数据.宝宝列表) == "table" and 角色数据.宝宝列表 or {}
  角色数据.宝宝列表[1] = 凤凰
  角色数据.参战宝宝 = 凤凰
  角色数据.参战宝宝.参战信息 = 1
  角色数据.参战信息 = 1
  角色数据.锁定首发 = 凤凰.认证码
  return true
end

role_summon_defaults.构造默认凤凰召唤兽 = 构造默认凤凰召唤兽
role_summon_defaults.修复默认凤凰召唤兽 = 修复默认凤凰召唤兽

return role_summon_defaults
```

- [ ] **Step 2: Run a startup check**

Run: `love .`
Expected: the game reaches the LOVE2D startup flow without Lua errors from the new module.

- [ ] **Step 3: Verify the helper file is reachable**

Run: `rg -n "role_summon_defaults|构造默认凤凰召唤兽|修复默认凤凰召唤兽" script/singleplayer/role_summon_defaults.lua`
Expected: the helper module exports both functions exactly once.

---

### Task 2: Seed new roles with Phoenix

**Files:**
- Modify: `script/singleplayer/system_service.lua:1-1480`
- Modify: `script/singleplayer/system_service.lua:1379-1480`

- [ ] **Step 1: Require the shared helper**

```lua
local 角色召唤默认 = require("script/singleplayer/role_summon_defaults")
```

- [ ] **Step 2: Seed the default summon in `创建默认角色`**

```lua
local 凤凰 = 角色召唤默认.构造默认凤凰召唤兽()
角色.宝宝列表 = 凤凰 and {凤凰} or {}
角色.参战宝宝 = 凤凰 or {}
if type(角色.参战宝宝) == "table" then
  角色.参战宝宝.参战信息 = 1
end
```

- [ ] **Step 3: Keep role creation persistence unchanged**

Leave `self.存档:创建角色(账号, 角色数据)` untouched so the seeded Phoenix writes into the archive through the existing role save path.

- [ ] **Step 4: Verify new-role creation**

Run: `love .`
Expected: creating a fresh role writes a role archive whose first summon is Phoenix.

---

### Task 3: Migrate existing roles on login

**Files:**
- Modify: `script/bootstrap/love_flow_adapter.lua:1-360`

- [ ] **Step 1: Require the shared helper**

```lua
local 角色召唤默认 = require("script/singleplayer/role_summon_defaults")
```

- [ ] **Step 2: Repair the loaded role before runtime sync**

```lua
local roleData = readStoredRole(account, roleId) or findRole(roleId) or cloneTable(defaultRoles[1])
角色召唤默认.修复默认凤凰召唤兽(roleData)
```

- [ ] **Step 3: Persist the repaired role**

```lua
withRepository(function(repo)
  if type(repo.保存角色) == "function" then
    repo:保存角色(account, roleData)
  end
end)
```

- [ ] **Step 4: Preserve unrelated role fields**

Keep装备、地图、坐骑、任务、道具仓库和其他扩展字段 unchanged; only `宝宝列表[1]`, `参战宝宝`, `参战信息`, and `锁定首发` should be overwritten.

- [ ] **Step 5: Verify the migration is idempotent**

Run: `love .`
Expected: an older role is repaired once, saved, and later logins keep the same Phoenix without introducing duplicate summons.

---

### Task 4: Validate battle consumes the migrated role

**Files:**
- Modify only if verification exposes a missing field: `script/singleplayer/battle_service.lua`

- [ ] **Step 1: Confirm battle serialization still reads role summon data**

```lua
local function 创建召唤兽战斗数据(角色, 指定索引)
  local 召唤兽索引 = tonumber(指定索引 or 0) or 0
  if 召唤兽索引 <= 0 then
    召唤兽索引 = tonumber(取角色参战召唤兽索引(角色) or 0) or 0
  end
  local 召唤兽 = nil
  if 召唤兽索引 > 0 and type(角色.宝宝列表) == "table" and type(角色.宝宝列表[召唤兽索引]) == "table" then
    召唤兽 = 深拷贝数据(角色.宝宝列表[召唤兽索引])
  elseif type(角色.参战宝宝) == "table" and next(角色.参战宝宝) ~= nil then
    召唤兽 = 深拷贝数据(角色.参战宝宝)
  end
end
```

- [ ] **Step 2: Do not add battle-only Phoenix branches**

If the migrated archive reaches battle correctly, leave battle rendering and battle logic unchanged.

- [ ] **Step 3: Validate the LOVE2D battle test scene**

Run: `love .`
Expected: `battle_idle` opens and the first summon is Phoenix from the role archive.

---

### Task 5: Sync and regression check

**Files:**
- Sync changes into the main workspace copy under `D:\Code\10\HemaClientSource`

- [ ] **Step 1: Copy the edited files back to the main workspace**

Ensure the main workspace contains the same `role_summon_defaults.lua`, `system_service.lua`, and `love_flow_adapter.lua` changes so the IDE can show them.

- [ ] **Step 2: Check diff formatting**

Run: `git diff --check`
Expected: no patch-format errors.

- [ ] **Step 3: Check startup**

Run: `love .`
Expected: no startup error.

- [ ] **Step 4: Check persistence**

Open the same role twice and verify the first summon remains Phoenix and stays selected as the default battle summon.

