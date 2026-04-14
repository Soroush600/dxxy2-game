local role_summon_defaults = {}

local function 深拷贝数据(数据, 已拷贝)
  if type(数据) ~= "table" then
    return 数据
  end
  已拷贝 = 已拷贝 or {}
  if 已拷贝[数据] ~= nil then
    return 已拷贝[数据]
  end
  local 副本 = {}
  已拷贝[数据] = 副本
  for 键, 值 in pairs(数据) do
    副本[深拷贝数据(键, 已拷贝)] = 深拷贝数据(值, 已拷贝)
  end
  return setmetatable(副本, getmetatable(数据))
end

local function 计算种子文本(种子)
  local 文本 = tostring(种子 or "")
  if 文本 ~= "" then
    return 文本
  end
  return tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999999))
end

local function 计算默认凤凰属性(凤凰)
  local 成长 = tonumber(凤凰.成长 or 0) or 0
  凤凰.最大气血 = math.ceil(成长 * 凤凰.等级 * (0.7 * 凤凰.初血 + 凤凰.根骨) + 凤凰.初血)
  凤凰.最大魔法 = math.ceil(成长 * 凤凰.等级 * (0.7 * 凤凰.初法 + 凤凰.灵性) + 凤凰.初法)
  凤凰.伤害 = math.ceil(成长 * 0.2 * 凤凰.等级 * (0.7 * 凤凰.初攻 + 凤凰.力量) + 凤凰.初攻)
  凤凰.速度 = math.ceil((凤凰.敏捷 + 凤凰.初敏) * 成长)
  凤凰.气血 = 凤凰.最大气血
  凤凰.魔法 = 凤凰.最大魔法
end

local function 构造默认凤凰召唤兽(种子)
  local 凤凰 = {
    名称 = "凤凰",
    模型 = "凤凰",
    认证码 = "phoenix_" .. 计算种子文本(种子),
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
  计算默认凤凰属性(凤凰)
  return 凤凰
end

local function 修复默认凤凰召唤兽(角色数据, 种子)
  if type(角色数据) ~= "table" then
    return false
  end
  local 凤凰 = 构造默认凤凰召唤兽(种子 or 角色数据.数字id or 角色数据.id or 角色数据.角色ID)
  if type(凤凰) ~= "table" then
    return false
  end
  角色数据.宝宝列表 = type(角色数据.宝宝列表) == "table" and 角色数据.宝宝列表 or {}
  角色数据.宝宝列表[1] = 凤凰
  角色数据.参战宝宝 = 深拷贝数据(凤凰)
  角色数据.参战宝宝.参战信息 = 1
  角色数据.参战信息 = 1
  角色数据.锁定首发 = 凤凰.认证码
  return true
end

role_summon_defaults.构造默认凤凰召唤兽 = 构造默认凤凰召唤兽
role_summon_defaults.修复默认凤凰召唤兽 = 修复默认凤凰召唤兽

return role_summon_defaults
