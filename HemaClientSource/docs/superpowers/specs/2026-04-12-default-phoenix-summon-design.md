# Default Phoenix Summon Migration Design

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this spec task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make Phoenix the default battle summon for every role, including roles that already exist in storage.

**Architecture:** Add one shared summon-default module that can build the Phoenix record and repair a role’s summon state in place. Use it in role creation so new archives are seeded correctly, and use it again during role entry so older archives are migrated once and then persisted through the existing save path. Do not add battle-only special cases; battle should keep consuming `宝宝列表` and `参战宝宝` exactly as it does now. Here, “满法术” means the Phoenix’s innate skill set plus all summon skill slots opened; we do not fabricate a learned-skill loadout.

**Tech Stack:** Lua, existing singleplayer role storage, existing summon template and battle serialization code.

---

### Task 1: Add shared Phoenix helper

**Files:**
- Create: `script/singleplayer/role_summon_defaults.lua`

- [ ] **Step 1: Add a pure helper for the default Phoenix**

```lua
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
```

- [ ] **Step 2: Add an in-place role repair helper**

The same module must export `修复默认凤凰召唤兽(角色数据)`, and it must overwrite `宝宝列表[1]`, `参战宝宝`, `参战信息`, and `锁定首发` with the default Phoenix when called.

- [ ] **Step 3: Export both helpers**

Return a module table so `system_service.lua` and `love_flow_adapter.lua` can require the same logic.

---

### Task 2: Seed new roles with Phoenix

**Files:**
- Modify: `script/singleplayer/system_service.lua:1379-1480`

- [ ] **Step 1: Require the shared helper module**

```lua
local 角色召唤默认 = require("script/singleplayer/role_summon_defaults")
```

- [ ] **Step 2: Seed the default summon fields during role creation**

```lua
local 凤凰 = 角色召唤默认.构造默认凤凰召唤兽()
角色.宝宝列表 = 凤凰 and {凤凰} or {}
角色.参战宝宝 = 凤凰 or {}
if type(角色.参战宝宝) == "table" then
  角色.参战宝宝.参战信息 = 1
end
```

- [ ] **Step 3: Keep the existing save path unchanged**

Leave `self.存档:创建角色(账号, 角色数据)` as-is so the seeded 凤凰 is written into the role archive with the rest of the role blob.

---

### Task 3: Migrate existing roles on login

**Files:**
- Modify: `script/bootstrap/love_flow_adapter.lua:1-240`
- Modify: `script/bootstrap/love_flow_adapter.lua:240-360`

- [ ] **Step 1: Require the same helper module**

```lua
local 角色召唤默认 = require("script/singleplayer/role_summon_defaults")
```

- [ ] **Step 2: Repair the loaded role before syncing it into runtime**

```lua
local roleData = readStoredRole(account, roleId) or findRole(roleId) or cloneTable(defaultRoles[1])
local repaired = 角色召唤默认.修复默认凤凰召唤兽(roleData)
if repaired then
  withRepository(function(repo)
    if type(repo.保存角色) == "function" then
      repo:保存角色(account, roleData)
    end
  end)
end
```

- [ ] **Step 3: Preserve all other role fields**

Do not replace装备、地图、坐骑、任务或其他角色扩展字段. Only touch `宝宝列表[1]`, `参战宝宝`, `参战信息`, and `锁定首发`.

- [ ] **Step 4: Verify the migration is one-way**

Once the repaired role is saved, later logins should read the already-repaired archive and no longer need special handling beyond the same idempotent helper.

---

### Task 4: Verify battle consumes the migrated role

**Files:**
- No code changes expected unless verification exposes a missing field

- [ ] **Step 1: Confirm battle summon serialization already uses the role data**

The existing battle builder in `script/singleplayer/battle_service.lua` should keep reading `角色.宝宝列表` and `角色.参战宝宝` without any special Phoenix branch.

- [ ] **Step 2: Do not add battle-specific Phoenix branching**

If the repaired archive reaches battle correctly, leave battle rendering and battle logic untouched.

- [ ] **Step 3: Validate the LOVE2D battle test scene**

Run: `love .`
Expected: the `battle_idle` test scene opens and the first summon is Phoenix with the migrated archive data.

---

### Task 5: Regression check

**Files:**
- None

- [ ] **Step 1: Check diff formatting**

Run: `git diff --check`
Expected: no patch-format errors.

- [ ] **Step 2: Check startup**

Run: `love .`
Expected: no startup error.

- [ ] **Step 3: Check persistence**

Open the same role twice and verify the first summon remains Phoenix and stays selected as the default battle summon.
