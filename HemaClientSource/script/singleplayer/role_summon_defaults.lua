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

local function 计算默认召唤兽属性(召唤兽)
  local 成长 = tonumber(召唤兽.成长 or 0) or 0
  local 等级 = tonumber(召唤兽.等级 or 0) or 0
  local 初血 = tonumber(召唤兽.初血 or 0) or 0
  local 初法 = tonumber(召唤兽.初法 or 0) or 0
  local 初攻 = tonumber(召唤兽.初攻 or 0) or 0
  local 初敏 = tonumber(召唤兽.初敏 or 0) or 0
  local 根骨 = tonumber(召唤兽.根骨 or 0) or 0
  local 灵性 = tonumber(召唤兽.灵性 or 0) or 0
  local 力量 = tonumber(召唤兽.力量 or 0) or 0
  local 敏捷 = tonumber(召唤兽.敏捷 or 0) or 0
  召唤兽.最大气血 = math.ceil(成长 * 等级 * (0.7 * 初血 + 根骨) + 初血)
  召唤兽.最大魔法 = math.ceil(成长 * 等级 * (0.7 * 初法 + 灵性) + 初法)
  召唤兽.伤害 = math.ceil(成长 * 0.2 * 等级 * (0.7 * 初攻 + 力量) + 初攻)
  召唤兽.速度 = math.ceil((敏捷 + 初敏) * 成长)
  召唤兽.气血 = 召唤兽.最大气血
  召唤兽.魔法 = 召唤兽.最大魔法
end

local function 构造默认内丹(类型)
  if 类型 == "法丹" then
    return {
      {技能 = "天魔解体", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0},
      {技能 = "分光化影", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0},
      {技能 = "青面獠牙", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0},
    }
  end
  return {
    {技能 = "浩然正气", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0},
    {技能 = "暗渡陈仓", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0},
    {技能 = "借力打力", 等级 = 3, 转生 = 3, 经验 = 0, 最大经验 = 0},
  }
end

local function 构造默认测试召唤兽(配置, 种子)
  local 模型 = tostring(配置.模型 or "")
  local 名称 = tostring(配置.名称 or 模型)
  local 召唤兽 = {
    名称 = 名称,
    模型 = 模型,
    认证码 = string.format("%s_%s", 配置.标识 or "summon", 计算种子文本(种子)),
    忠诚度 = 100,
    亲密度 = 500000,
    等级 = tonumber(配置.等级 or 120) or 120,
    转生 = tonumber(配置.转生 or 3) or 3,
    成长 = tonumber(配置.成长 or 1.275) or 1.275,
    初血 = tonumber(配置.初血 or 36) or 36,
    初法 = tonumber(配置.初法 or 160) or 160,
    初攻 = tonumber(配置.初攻 or 48) or 48,
    初敏 = tonumber(配置.初敏 or 60) or 60,
    根骨 = tonumber(配置.根骨 or 80) or 80,
    灵性 = tonumber(配置.灵性 or 0) or 0,
    力量 = tonumber(配置.力量 or 0) or 0,
    敏捷 = tonumber(配置.敏捷 or 80) or 80,
    金 = tonumber(配置.金 or 0) or 0,
    木 = tonumber(配置.木 or 0) or 0,
    水 = tonumber(配置.水 or 0) or 0,
    火 = tonumber(配置.火 or 0) or 0,
    土 = tonumber(配置.土 or 0) or 0,
    技能格子 = 8,
    已开格子 = 8,
    技能 = type(配置.技能) == "table" and 深拷贝数据(配置.技能) or {},
    内丹 = 构造默认内丹(配置.内丹类型),
    龙之骨 = {次数 = 0, 初血 = 0, 初法 = 0, 初攻 = 0, 初敏 = 0},
    天生技能 = type(配置.天生技能) == "table" and 深拷贝数据(配置.天生技能) or {},
    天生抗性 = type(配置.天生抗性) == "table" and 深拷贝数据(配置.天生抗性) or {},
    参战信息 = 0,
    染色方案 = 0,
    染色组 = {0, 0, 0},
    类型 = 1,
  }
  计算默认召唤兽属性(召唤兽)
  return 召唤兽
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

function role_summon_defaults.构造默认测试召唤兽列表(种子)
  local 默认配置 = {
    {标识 = "phoenix", 名称 = "凤凰", 模型 = "凤凰", 等级 = 160, 转生 = 3, 成长 = 1.275, 初血 = 36, 初法 = 180, 初攻 = 48, 初敏 = 60, 根骨 = 60, 灵性 = 260, 力量 = 0, 敏捷 = 80, 火 = 95, 土 = 5, 内丹类型 = "物理丹", 天生技能 = {"地狱烈火", "天雷怒火", "三味真火", "烈火骄阳"}, 天生抗性 = {{数值 = 30, 类型 = "物理吸收"}}},
    {标识 = "monkey", 名称 = "猴精", 模型 = "猴精", 等级 = 120, 转生 = 3, 成长 = 1.23, 初血 = 40, 初法 = 190, 初攻 = 52, 初敏 = 72, 根骨 = 80, 灵性 = 210, 力量 = 0, 敏捷 = 120, 内丹类型 = "法丹"},
    {标识 = "flying_fish", 名称 = "飞鱼", 模型 = "飞鱼", 等级 = 120, 转生 = 3, 成长 = 1.22, 初血 = 42, 初法 = 180, 初攻 = 50, 初敏 = 70, 根骨 = 90, 灵性 = 200, 力量 = 0, 敏捷 = 115, 内丹类型 = "法丹"},
    {标识 = "snake", 名称 = "毒蛇", 模型 = "毒蛇", 等级 = 120, 转生 = 3, 成长 = 1.21, 初血 = 44, 初法 = 120, 初攻 = 68, 初敏 = 68, 根骨 = 110, 灵性 = 40, 力量 = 230, 敏捷 = 100, 内丹类型 = "物理丹"},
  }
  local 列表 = {}
  local 基础种子 = 计算种子文本(种子)
  for i = 1, #默认配置 do
    列表[#列表 + 1] = 构造默认测试召唤兽(默认配置[i], 基础种子 .. "_" .. tostring(i))
  end
  if type(列表[1]) == "table" then
    列表[1].参战信息 = 1
  end
  return 列表
end

function role_summon_defaults.补齐默认测试召唤兽(角色数据, 种子)
  if type(角色数据) ~= "table" then
    return false
  end
  角色数据.宝宝列表 = type(角色数据.宝宝列表) == "table" and 角色数据.宝宝列表 or {}
  local 默认列表 = role_summon_defaults.构造默认测试召唤兽列表(种子 or 角色数据.数字id or 角色数据.id or 角色数据.角色ID)
  if type(默认列表) ~= "table" or #默认列表 == 0 then
    return false
  end
  local 现有模型 = {}
  for i = 1, #角色数据.宝宝列表 do
    local 宝宝 = 角色数据.宝宝列表[i]
    if type(宝宝) == "table" then
      现有模型[tostring(宝宝.模型 or "")] = true
    end
  end
  for i = 1, #默认列表 do
    local 默认宝宝 = 默认列表[i]
    local 模型 = tostring(type(默认宝宝) == "table" and 默认宝宝.模型 or "")
    if 模型 ~= "" and not 现有模型[模型] then
      角色数据.宝宝列表[#角色数据.宝宝列表 + 1] = 深拷贝数据(默认宝宝)
      现有模型[模型] = true
    end
  end
  if type(角色数据.参战宝宝) ~= "table" and type(角色数据.宝宝列表[1]) == "table" then
    角色数据.参战宝宝 = 深拷贝数据(角色数据.宝宝列表[1])
    角色数据.参战宝宝.参战信息 = 1
  end
  if 角色数据.锁定首发 == nil and type(角色数据.宝宝列表[1]) == "table" then
    角色数据.锁定首发 = 角色数据.宝宝列表[1].认证码
  end
  return true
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
