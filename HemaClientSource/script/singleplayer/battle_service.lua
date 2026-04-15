local 本地战斗服务 = class()
local 深拷贝数据
local 取单机法术熟练度

local function 记录单机战斗探针(文本)
  local 文件 = io.open("./codex_runtime_probe.txt", "a")
  if 文件 ~= nil then
    文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
    文件:close()
  end
end

local function 创建单机试炼技能组()
  return {
    {名称 = "雷霆霹雳", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "日照光华", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "雷神怒击", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "电闪雷鸣", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "天诛地灭", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "夺命勾魂", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "追神摄魄", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "魔音摄心", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "销魂蚀骨", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "阎罗追命", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "妙手回春", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "泽披天下", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "绝境逢生", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "封印术", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "作茧自缚", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "金蛇缠丝", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "作壁上观", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "天罗地网", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "四面楚歌", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "混乱术", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "中毒术", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "遗忘术", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "催眠咒", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "瞌睡咒", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "离魂咒", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "迷魂醉", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "百日眠", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "隐身", 熟练度 = 120, 熟练度上限 = 1200},
    {名称 = "大隐于朝", 熟练度 = 120, 熟练度上限 = 1200}
  }
end

local function 取角色参战召唤兽索引(角色)
  if type(角色) ~= "table" or type(角色.宝宝列表) ~= "table" then
    return nil
  end
  if type(角色.参战宝宝) == "table" and 角色.参战宝宝.认证码 ~= nil then
    for i = 1, #角色.宝宝列表 do
      local 召唤兽 = 角色.宝宝列表[i]
      if type(召唤兽) == "table" and 召唤兽.认证码 == 角色.参战宝宝.认证码 then
        return i
      end
    end
  end
  if type(角色.宝宝列表[1]) == "table" then
    return 1
  end
  return nil
end

local function 取单机技能名称(技能)
  if type(技能) == "table" then
    local 名称 = 技能.名称 or 技能.技能 or 技能[1]
    if type(名称) == "string" and 名称 ~= "" then
      return 名称
    end
  elseif type(技能) == "string" and 技能 ~= "" then
    return 技能
  end
  return nil
end

local function 取单机技能定义(技能名称)
  if type(技能名称) ~= "string" or 技能名称 == "" or type(引擎) ~= "table" or 引擎.取大话技能 == nil then
    return nil
  end
  local 成功, 数据 = pcall(function()
    return 引擎.取大话技能(技能名称)
  end)
  if 成功 and type(数据) == "table" then
    return 数据
  end
  return nil
end

local function 单机召唤兽技能可施放(技能名称, 来源类型)
  if type(技能名称) ~= "string" or 技能名称 == "" then
    return false
  end
  if 来源类型 == "主动技能" then
    return true
  end
  local 技能定义 = 取单机技能定义(技能名称)
  local 目标控制 = tonumber(type(技能定义) == "table" and 技能定义[10] or 0) or 0
  return 目标控制 ~= 0
end

local function 创建召唤兽技能组(召唤兽)
  local 技能组 = {}
  local 已有技能 = {}
  local function 添加技能(技能, 来源类型)
    local 名称 = 取单机技能名称(技能)
    if 名称 == nil or 已有技能[名称] ~= nil or not 单机召唤兽技能可施放(名称, 来源类型) then
      return
    end
    local 条目 = {名称 = 名称}
    if type(技能) == "table" then
      if 技能.熟练度 ~= nil then
        条目.熟练度 = tonumber(技能.熟练度 or 0) or 0
      end
      if 技能.熟练度上限 ~= nil then
        条目.熟练度上限 = tonumber(技能.熟练度上限 or 0) or 0
      end
    end
    已有技能[名称] = 条目
    技能组[#技能组 + 1] = 条目
  end
  local function 追加技能来源(技能列表, 来源类型)
    if type(技能列表) ~= "table" then
      return
    end
    for i = 1, #技能列表 do
      添加技能(技能列表[i], 来源类型)
    end
  end
  if type(召唤兽) ~= "table" then
    return 技能组
  end
  追加技能来源(召唤兽.主动技能, "主动技能")
  追加技能来源(召唤兽.技能, "技能")
  追加技能来源(召唤兽.天生技能, "天生技能")
  添加技能(召唤兽.神兽技能, "神兽技能")
  local 内丹列表 = type(召唤兽) == "table" and (召唤兽.内丹 or 召唤兽.内丹数据) or nil
  if type(内丹列表) == "table" then
    for i = 1, #内丹列表 do
      local 内丹技能 = type(内丹列表[i]) == "table" and tostring(内丹列表[i].技能 or "") or ""
      if 内丹技能 == "天魔解体" or 内丹技能 == "分光化影" or 内丹技能 == "青面獠牙" or 内丹技能 == "小楼夜哭" then
        添加技能(内丹技能, "内丹")
      end
    end
  end
  return 技能组
end

local function 单机战斗数据拥有技能(战斗数据, 技能名称)
  if type(战斗数据) ~= "table" or tostring(技能名称 or "") == "" then
    return false
  end
  local function 检查技能组(技能组)
    if type(技能组) ~= "table" then
      return false
    end
    if 技能组[技能名称] ~= nil then
      return true
    end
    for i = 1, #技能组 do
      local 技能 = 技能组[i]
      if type(技能) == "table" then
        if tostring(技能.名称 or 技能.技能 or "") == 技能名称 then
          return true
        end
      elseif type(技能) == "string" and 技能 == 技能名称 then
        return true
      end
    end
    return false
  end
  return 检查技能组(战斗数据.技能) or 检查技能组(战斗数据.主动技能) or 检查技能组(战斗数据.被动技能)
end

local function 单机战斗存在双管齐下(战斗)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  if type(单位组) ~= "table" then
    return false
  end
  for i = 1, #单位组 do
    local 单位 = 单位组[i]
    if type(单位) == "table"
      and 单位.来源 == "召唤兽"
      and 单位.离场 ~= true
      and (单位.气血 or 0) > 0
      and 单机战斗数据拥有技能(单位.数据, "双管齐下") then
      return true
    end
  end
  return false
end

local function 归一化单机标记(值)
  if 值 == true or 值 == 1 or 值 == "1" then
    return 1
  end
  return nil
end

local function 解析单机召唤兽复活标记(战斗数据)
  if type(战斗数据) ~= "table" then
    return nil, nil, nil
  end
  local 复活 = 归一化单机标记(战斗数据.复活 or 战斗数据.复活技能)
  local 吉人天相 = 归一化单机标记(战斗数据.吉人天相)
  local 涅槃 = 归一化单机标记(战斗数据.涅槃)
  if 吉人天相 ~= 1 and 单机战斗数据拥有技能(战斗数据, "吉人天相") then
    吉人天相 = 1
  end
  if 涅槃 ~= 1 and 单机战斗数据拥有技能(战斗数据, "涅槃") then
    涅槃 = 1
  end
  if 复活 ~= 1 and (吉人天相 == 1 or 涅槃 == 1) then
    复活 = 1
  end
  return 复活, 吉人天相, 涅槃
end

local function 创建单机复活流程(目标序号, 特效, 恢复气血, 恢复魔法)
  local 序号 = tonumber(目标序号 or 0) or 0
  if 序号 <= 0 then
    return nil
  end
  return {
    流程 = 438,
    挨打方 = 序号,
    特效 = tostring(特效 or "涅槃"),
    恢复气血 = math.max(0, math.floor(tonumber(恢复气血 or 0) or 0)),
    恢复魔法 = math.max(0, math.floor(tonumber(恢复魔法 or 0) or 0)),
    解除异常 = true
  }
end

local function 追加单机结果复活流程(流程组, 结果)
  if type(流程组) ~= "table" or type(结果) ~= "table" or type(结果.复活流程组) ~= "table" then
    return
  end
  for i = 1, #结果.复活流程组 do
    local 流程 = 结果.复活流程组[i]
    if type(流程) == "table" then
      流程组[#流程组 + 1] = 流程
    end
  end
end

local function 尝试单机被动复活(战斗, 单位序号)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 单位 = type(单位组) == "table" and 单位组[单位序号] or nil
  if type(单位) ~= "table" or 单位.离场 == true or (单位.气血 or 0) > 0 then
    return nil
  end
  local 回合数 = tonumber(type(战斗) == "table" and 战斗.回合数 or 0) or 0
  local 特效 = nil
  if 单位.吉人天相 == 1 and 回合数 > 3 then
    特效 = "吉人天相"
  elseif 单位.涅槃 == 1 then
    特效 = "涅槃"
  elseif 单位.复活 == 1 then
    特效 = "涅槃"
  end
  if 特效 == nil then
    return nil
  end
  local 最大气血 = math.max(1, tonumber(单位.最大气血 or 0) or 0)
  local 恢复气血 = math.max(1, math.min(10, 最大气血))
  单位.气血 = 恢复气血
  单位.魔法 = math.max(0, tonumber(单位.魔法 or 0) or 0)
  单位.防御中 = false
  单位.法术状态 = {}
  单位.状态特效 = type(单位.状态特效) == "table" and 单位.状态特效 or {}
  单位.状态特效["隐身"] = nil
  单位.复活 = nil
  单位.吉人天相 = nil
  单位.涅槃 = nil
  return 创建单机复活流程(单位序号, 特效, 恢复气血, 0)
end

local function 解析单机召唤兽被动技能(战斗数据)
  if type(战斗数据) ~= "table" then
    return {}
  end
  local 效果 = {}
  if type(战斗数据.追亡逐北) == "table" then
    效果.追亡逐北 = {
      几率 = math.max(1, tonumber(战斗数据.追亡逐北.几率 or 20) or 20),
      次数 = math.max(1, tonumber(战斗数据.追亡逐北.次数 or 1) or 1)
    }
  elseif 单机战斗数据拥有技能(战斗数据, "追亡逐北") then
    效果.追亡逐北 = {几率 = 20, 次数 = 1}
  end
  if type(战斗数据.慈乌反哺) == "table" then
    效果.慈乌反哺 = {
      几率 = math.max(1, tonumber(战斗数据.慈乌反哺.几率 or 20) or 20),
      效果 = math.max(1, tonumber(战斗数据.慈乌反哺.效果 or 25) or 25)
    }
  elseif 单机战斗数据拥有技能(战斗数据, "慈乌反哺") or 单机战斗数据拥有技能(战斗数据, "高级慈乌反哺") then
    效果.慈乌反哺 = {几率 = 单机战斗数据拥有技能(战斗数据, "高级慈乌反哺") and 30 or 20, 效果 = 单机战斗数据拥有技能(战斗数据, "高级慈乌反哺") and 35 or 25}
  end
  if type(战斗数据.反哺之私) == "table" then
    效果.反哺之私 = {
      几率 = math.max(1, tonumber(战斗数据.反哺之私.几率 or 20) or 20),
      效果 = math.max(1, tonumber(战斗数据.反哺之私.效果 or 20) or 20)
    }
  elseif 单机战斗数据拥有技能(战斗数据, "反哺之私") or 单机战斗数据拥有技能(战斗数据, "高级反哺之私") then
    效果.反哺之私 = {几率 = 单机战斗数据拥有技能(战斗数据, "高级反哺之私") and 30 or 20, 效果 = 单机战斗数据拥有技能(战斗数据, "高级反哺之私") and 28 or 20}
  end
  return 效果
end

local function 取单机被动技能效果(单位, 技能名称)
  if type(单位) ~= "table" or tostring(技能名称 or "") == "" then
    return nil
  end
  local 被动技能 = type(单位.被动技能) == "table" and 单位.被动技能 or nil
  if 被动技能 == nil then
    return nil
  end
  return 被动技能[tostring(技能名称)]
end

local function 取包裹回包(存档, 账号, 角色)
  local 道具 = 存档:读取道具(账号, 角色.数字id) or {}
  local 包裹 = {银子 = 角色.银子 or 0, 师贡 = 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 道具 = {}, 限制 = {}}
  for i = 1, 144 do
    包裹.道具[i] = 道具[i]
  end
  return {
    {序号 = 3501, 内容 = 包裹},
    {序号 = 3502, 内容 = {道具 = 包裹.道具}}
  }
end

local function 创建人物属性回包(角色)
  return {
    名称 = 角色.名称 or "少侠",
    数字id = 角色.数字id or 0,
    当前称谓 = 角色.当前称谓 or "无称谓",
    帮派 = 角色.帮派 or "无帮派",
    声望 = 角色.声望 or 0,
    战绩 = 角色.战绩 or 0,
    潜力 = 角色.潜力 or 0,
    等级 = 角色.等级 or 0,
    当前经验 = 角色.当前经验 or 0,
    最大经验 = 角色.最大经验 or 0,
    根骨 = 角色.根骨 or 0,
    灵性 = 角色.灵性 or 0,
    力量 = 角色.力量 or 0,
    敏捷 = 角色.敏捷 or 0,
    气血 = 角色.气血 or 0,
    最大气血 = 角色.最大气血 or 0,
    魔法 = 角色.魔法 or 0,
    最大魔法 = 角色.最大魔法 or 0,
    伤害 = 角色.伤害 or 0,
    防御 = 角色.防御 or 0,
    速度 = 角色.速度 or 0,
    命中 = 角色.命中 or 0,
    躲避 = 角色.躲避 or 0,
    灵力 = 角色.灵力 or 0
  }
end

local function 创建人物抗性回包(角色)
  local 抗性 = 创建人物属性回包(角色)
  local 默认抗性 = {
    "抗风","抗火","抗水","抗雷","抗混乱","抗封印","抗昏睡","抗中毒","抗遗忘","抗鬼火","抗震慑",
    "附加攻击","基础攻击","物理吸收","防御值","加成攻击","反击次数","反击率","连击次数","连击率","致命几率","狂暴几率","命中率",
    "金","木","水","火","土","强力克金","强力克木","强力克水","强力克火","强力克土",
    "加强雷","加强风","加强火","加强水","加强封印","加强混乱","加强昏睡","加强遗忘","加强鬼火","加强震慑",
    "躲闪率","反震率","反震程度","每回合HP","每回合MP"
  }
  for i = 1, #默认抗性 do
    if 抗性[默认抗性[i]] == nil then
      抗性[默认抗性[i]] = 0
    end
  end
  return 抗性
end

local function 创建召唤列表回包(角色, 战斗)
  local 已出战 = {}
  if type(战斗) == "table" and type(战斗.已召唤宝宝) == "table" then
    已出战 = 深拷贝数据(战斗.已召唤宝宝)
  end
  return {深拷贝数据(角色.宝宝列表 or {}), 已出战}
end

local function 创建召唤兽属性回包(角色)
  local 宝宝列表 = 角色.宝宝列表 or {}
  if #宝宝列表 == 0 then
    return nil
  end
  local 召唤兽 = 深拷贝数据(宝宝列表[1])
  召唤兽.认证码 = 召唤兽.认证码 or 10001
  召唤兽.名称 = 召唤兽.名称 or "小精灵"
  召唤兽.模型 = 召唤兽.模型 or "蝴蝶仙子"
  召唤兽.等级 = 召唤兽.等级 or 1
  召唤兽.最大等级 = 召唤兽.最大等级 or 120
  召唤兽.气血 = 召唤兽.气血 or 120
  召唤兽.最大气血 = 召唤兽.最大气血 or 120
  召唤兽.魔法 = 召唤兽.魔法 or 80
  召唤兽.最大魔法 = 召唤兽.最大魔法 or 80
  召唤兽.攻击 = 召唤兽.攻击 or 18
  召唤兽.速度 = 召唤兽.速度 or 12
  召唤兽.灵性 = 召唤兽.灵性 or 0
  召唤兽.根骨 = 召唤兽.根骨 or 0
  召唤兽.力量 = 召唤兽.力量 or 0
  召唤兽.敏捷 = 召唤兽.敏捷 or 0
  return 召唤兽
end

深拷贝数据 = function(数据, 已拷贝)
  if type(数据) ~= "table" then
    return 数据
  end
  已拷贝 = 已拷贝 or {}
  if 已拷贝[数据] ~= nil then
    return 已拷贝[数据]
  end
  local 副本 = {}
  已拷贝[数据] = 副本
  for k, v in pairs(数据) do
    副本[深拷贝数据(k, 已拷贝)] = 深拷贝数据(v, 已拷贝)
  end
  return setmetatable(副本, getmetatable(数据))
end

local function 过滤单机技能冷却(技能冷却)
  if type(技能冷却) ~= "table" then
    return {}
  end
  local 结果 = {}
  for i = 1, #技能冷却 do
    local 条目 = 技能冷却[i]
    if type(条目) == "table" then
      local 名称 = tostring(条目.名称 or "")
      local 剩余回合 = tonumber(条目.剩余回合 or 0) or 0
      local 结束回合 = tonumber(条目.结束回合 or 0) or 0
      if 名称 ~= "" and 结束回合 > 0 and 剩余回合 > 0 then
        结果[#结果 + 1] = 深拷贝数据(条目)
      end
    end
  end
  return 结果
end

local function 过滤单机内丹数据(内丹列表)
  if type(内丹列表) ~= "table" then
    return {}
  end
  local 结果 = {}
  for i = 1, #内丹列表 do
    local 内丹 = 内丹列表[i]
    if type(内丹) == "table" then
      结果[#结果 + 1] = {
        技能 = 内丹.技能,
        等级 = tonumber(内丹.等级 or 0) or 0,
        转生 = tonumber(内丹.转生 or 0) or 0,
        点化 = 内丹.点化,
        经验 = tonumber(内丹.经验 or 0) or 0,
        最大经验 = tonumber(内丹.最大经验 or 0) or 0
      }
    end
  end
  if #结果 <= 0 then
    return nil
  end
  return 结果
end

local function 创建角色战斗数据(角色)
  local 角色最大气血 = math.max(1, tonumber(角色.最大气血 or 100) or 100)
  local 角色当前气血 = math.max(0, math.min(角色最大气血, tonumber(角色.气血 or 100) or 100))
  local 角色最大魔法 = math.max(0, tonumber(角色.最大魔法 or 100) or 100)
  local 角色当前魔法 = math.max(0, math.min(角色最大魔法, tonumber(角色.魔法 or 100) or 100))
  return {
    名称 = 角色.名称 or "少侠",
    模型 = 角色.模型 or 角色.造型 or "逍遥生",
    类型 = "角色",
    门派 = 角色.门派 or "渔村",
    转生 = 角色.转生 or 0,
    飞升 = 角色.飞升,
    气血 = 角色当前气血,
    最大气血 = 角色最大气血,
    魔法 = 角色当前魔法,
    最大魔法 = 角色最大魔法,
    队伍 = 1,
    id = 角色.数字id or 1,
    位置 = 1,
    武器 = 角色.武器数据,
    染色方案 = 角色.染色方案 or 0,
    染色组 = 角色.染色组 or 0,
    主动技能 = 创建单机试炼技能组(),
    主动技能2 = {},
    主动技能3 = {},
    自动战斗 = false
  }
end

local function 创建敌人战斗数据()
  return {
    名称 = "索命鬼幻影",
    模型 = "剑侠客",
    类型 = "怪物",
    门派 = "无门派",
    转生 = 0,
    飞升 = nil,
    气血 = 180,
    最大气血 = 180,
    魔法 = 80,
    最大魔法 = 80,
    队伍 = 2,
    id = 900001,
    位置 = 1,
    染色方案 = 0,
    染色组 = 0,
    自动战斗 = false
  }
end

local function 创建试炼敌方队伍()
  local 队伍 = {
    创建敌人战斗数据(),
    {
      名称 = "勾魂魅影",
      模型 = "剑侠客",
      类型 = "怪物",
      门派 = "无门派",
      转生 = 0,
      飞升 = nil,
      气血 = 150,
      最大气血 = 150,
      魔法 = 70,
      最大魔法 = 70,
      队伍 = 2,
      id = 900002,
      位置 = 2,
      染色方案 = 0,
      染色组 = 0,
      自动战斗 = false
    },
    {
      名称 = "塔中怨影",
      模型 = "骨精灵",
      类型 = "怪物",
      门派 = "无门派",
      转生 = 0,
      飞升 = nil,
      气血 = 130,
      最大气血 = 130,
      魔法 = 65,
      最大魔法 = 65,
      队伍 = 2,
      id = 900003,
      位置 = 3,
      染色方案 = 0,
      染色组 = 0,
      自动战斗 = false
    }
  }
  local 扩展模型 = {"剑侠客", "骨精灵", "逍遥生", "飞剑侠", "狐美人", "神天兵", "虎头怪"}
  local 扩展名称 = {"幽魂", "怨影", "妖灵", "煞星", "魔兵", "邪祟", "残像"}
  while #队伍 < 10 do
    local 序号 = #队伍 + 1
    local 基准 = 队伍[((序号 - 1) % 3) + 1]
    local 气血 = math.max(100, (tonumber(基准.最大气血 or 150) or 150) + (序号 - 5) * 12)
    local 魔法 = math.max(40, (tonumber(基准.最大魔法 or 70) or 70) + (序号 - 5) * 6)
    队伍[序号] = {
      名称 = "试炼" .. 扩展名称[((序号 - 1) % #扩展名称) + 1] .. tostring(序号),
      模型 = 扩展模型[((序号 - 1) % #扩展模型) + 1],
      类型 = "怪物",
      门派 = "无门派",
      转生 = 0,
      飞升 = nil,
      气血 = 气血,
      最大气血 = 气血,
      魔法 = 魔法,
      最大魔法 = 魔法,
      队伍 = 2,
      id = 900000 + 序号,
      位置 = 序号,
      染色方案 = 0,
      染色组 = 0,
      自动战斗 = false
    }
  end
  for i = 1, #队伍 do
    队伍[i].位置 = i
    队伍[i].id = 900000 + i
  end
  return 队伍
end

local function 创建召唤兽战斗数据(角色, 指定索引)
  if type(角色) ~= "table" then
    return nil
  end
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
  if type(召唤兽) ~= "table" then
    return nil
  end
  local 复活, 吉人天相, 涅槃 = 解析单机召唤兽复活标记(召唤兽)
  return {
    名称 = 召唤兽.名称 or "召唤兽",
    模型 = 召唤兽.模型 or "蝴蝶仙子",
    类型 = "bb",
    门派 = "无门派",
    转生 = 召唤兽.转生 or 0,
    点化 = 召唤兽.点化,
    飞升 = 召唤兽.飞升,
    等级 = 召唤兽.等级 or 1,
    最大等级 = 召唤兽.最大等级 or 120,
    亲密度 = 召唤兽.亲密度 or 0,
    气血 = 召唤兽.气血 or 120,
    最大气血 = 召唤兽.最大气血 or 120,
    魔法 = 召唤兽.魔法 or 80,
    最大魔法 = 召唤兽.最大魔法 or 80,
    攻击 = 召唤兽.攻击 or 18,
    防御 = 召唤兽.防御 or 8,
    速度 = 召唤兽.速度 or 12,
    灵性 = 召唤兽.灵性 or 0,
    根骨 = 召唤兽.根骨 or 0,
    力量 = 召唤兽.力量 or 0,
    敏捷 = 召唤兽.敏捷 or 0,
    队伍 = 1,
    id = 角色.数字id or 1,
    位置 = 2,
    染色方案 = 召唤兽.染色方案 or 0,
    染色组 = 召唤兽.染色组 or 0,
    变异 = 召唤兽.变异,
    化形 = 召唤兽.化形,
    饰品 = 召唤兽.饰品,
    复活 = 复活,
    吉人天相 = 吉人天相,
    涅槃 = 涅槃,
    被动技能 = 解析单机召唤兽被动技能(召唤兽),
    内丹数据 = 过滤单机内丹数据(召唤兽.内丹 or 召唤兽.内丹数据),
    主动技能 = 创建召唤兽技能组(召唤兽),
    技能冷却 = 过滤单机技能冷却(召唤兽.技能冷却),
    主动技能2 = {},
    主动技能3 = {},
    自动战斗 = false
  }
end

local function 计算单机内丹基础值(单位数据, 内丹数据, 等级系数, 亲密系数, 转生系数, 上限)
  local 单位等级 = tonumber(type(单位数据) == "table" and 单位数据.等级 or 0) or 0
  local 内丹等级 = tonumber(type(内丹数据) == "table" and 内丹数据.等级 or 0) or 0
  local 转生 = tonumber(type(内丹数据) == "table" and 内丹数据.转生 or 0) or 0
  local 亲密度 = tonumber(type(单位数据) == "table" and 单位数据.亲密度 or 0) or 0
  local 数值 = (单位等级 + 内丹等级) * (tonumber(等级系数 or 0) or 0)
  数值 = 数值 + math.sqrt(math.max(0, 亲密度)) * (tonumber(亲密系数 or 0) or 0)
  数值 = 数值 + 转生 * (tonumber(转生系数 or 0) or 0)
  if tonumber(上限 or 0) ~= nil and tonumber(上限 or 0) > 0 then
    数值 = math.min(tonumber(上限 or 0) or 数值, 数值)
  end
  return math.max(0, 数值)
end

local function 解析单机召唤兽内丹效果(战斗数据)
  local 内丹列表 = type(战斗数据) == "table" and 战斗数据.内丹数据 or nil
  if type(内丹列表) ~= "table" or #内丹列表 == 0 then
    return {}
  end
  local 效果 = {}
  for i = 1, #内丹列表 do
    local 内丹 = 内丹列表[i]
    local 技能 = tostring(type(内丹) == "table" and 内丹.技能 or "")
    if 技能 == "凌波微步" then
      效果.躲闪率 = math.min(35, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.12, 0.02, 2.5, 35)))
    elseif 技能 == "浩然正气" then
      效果.浩然正气 = {
        几率 = math.min(40, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.11, 0.018, 2.8, 40))),
        伤害系数 = math.min(26, math.max(8, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.08, 0.012, 1.8, 26))))
      }
    elseif 技能 == "隔山打牛" then
      效果.隔山打牛 = {
        几率 = math.min(35, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.08, 0.012, 1.6, 35))),
        伤害系数 = math.min(45, math.max(15, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.16, 0.018, 2.4, 45))))
      }
    elseif 技能 == "万佛朝宗" then
      效果.万佛朝宗 = {
        几率 = math.min(30, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.08, 0.012, 1.6, 30))),
        程度 = math.min(36, math.max(12, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.12, 0.018, 2.2, 36))))
      }
    elseif 技能 == "借力打力" then
      效果.借力打力 = {
        几率 = math.min(34, math.max(10, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.08, 0.013, 1.8, 34)))),
        伤害系数 = math.min(42, math.max(18, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.14, 0.018, 2.3, 42)))),
        次数 = math.min(3, math.max(1, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.015, 0.002, 0.25, 3))))
      }
    elseif 技能 == "红颜白发" then
      效果.红颜白发 = {
        几率 = math.min(32, math.max(10, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.08, 0.012, 1.7, 32)))),
        程度 = math.min(38, math.max(12, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.12, 0.018, 2.0, 38))))
      }
    elseif 技能 == "梅花三弄" then
      效果.梅花三弄 = {
        几率 = math.min(30, math.max(8, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.07, 0.011, 1.5, 30)))),
        系数 = math.min(72, math.max(38, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.10, 0.015, 1.8, 72)))),
        次数 = math.min(3, math.max(2, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.012, 0.002, 0.2, 3))))
      }
    elseif 技能 == "暗渡陈仓" then
      效果.暗渡陈仓 = math.min(36, math.max(8, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.10, 0.012, 1.8, 36))))
    elseif 技能 == "开天辟地" then
      效果.开天辟地 = math.min(28, math.max(6, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.09, 0.015, 2.0, 28))))
    elseif 技能 == "乘风破浪" or 技能 == "霹雳流星" or 技能 == "大海无量" or 技能 == "祝融取火" then
      效果[技能] = {
        几率 = math.min(28, math.max(8, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.08, 0.010, 1.5, 28)))),
        伤害系数 = math.min(32, math.max(12, math.floor(计算单机内丹基础值(战斗数据, 内丹, 0.10, 0.015, 1.8, 32))))
      }
    end
  end
  return 效果
end

local function 创建野怪战斗数据(名称, 模型, 气血, 魔法)
  return {
    名称 = 名称,
    模型 = 模型,
    类型 = "怪物",
    门派 = "无门派",
    转生 = 0,
    飞升 = nil,
    气血 = 气血,
    最大气血 = 气血,
    魔法 = 魔法,
    最大魔法 = 魔法,
    队伍 = 2,
    id = 900001,
    位置 = 1,
    染色方案 = 0,
    染色组 = 0,
    自动战斗 = false
  }
end

local function 创建地图遇怪敌方队伍(配置)
  if type(配置) ~= "table" then
    return {}
  end
  if type(配置.敌方队伍) == "table" and #配置.敌方队伍 > 0 then
    local 队伍 = {}
    for i = 1, #配置.敌方队伍 do
      local 单位配置 = 配置.敌方队伍[i]
      if type(单位配置) == "table" then
        local 单位名称 = tostring(单位配置.名称 or 单位配置.模型 or 配置.名称 or "野怪")
        local 单位模型 = tostring(单位配置.模型 or 单位配置.名称 or 配置.模型 or "兔妖")
        local 单位气血 = tonumber(单位配置.气血 or 配置.气血 or 180) or 180
        local 单位魔法 = tonumber(单位配置.魔法 or 配置.魔法 or 80) or 80
        队伍[#队伍 + 1] = 创建野怪战斗数据(单位名称, 单位模型, 单位气血, 单位魔法)
      end
    end
    for i = 1, #队伍 do
      队伍[i].位置 = i
      队伍[i].id = 900000 + i
    end
    if tostring(配置.地图名 or "") == "东海渔村" then
      return 队伍
    end
    while #队伍 < 10 do
      local 序号 = #队伍 + 1
      local 参考 = 队伍[((序号 - 1) % math.max(1, #队伍)) + 1]
      local 气血 = math.max(80, math.floor((tonumber(参考.最大气血 or 180) or 180) * (0.90 + (序号 % 3) * 0.05)))
      local 魔法 = math.max(30, math.floor((tonumber(参考.最大魔法 or 80) or 80) * (0.90 + (序号 % 2) * 0.08)))
      队伍[序号] = 创建野怪战斗数据(tostring(参考.名称 or "野怪") .. "分身" .. tostring(序号), 参考.模型, 气血, 魔法)
      队伍[序号].位置 = 序号
      队伍[序号].id = 900000 + 序号
    end
    return 队伍
  end
  local 主怪气血 = tonumber(配置.气血 or 180) or 180
  local 主怪魔法 = tonumber(配置.魔法 or 80) or 80
  local 队伍 = {
    创建野怪战斗数据(配置.名称, 配置.模型, 主怪气血, 主怪魔法),
    创建野怪战斗数据(tostring(配置.名称 or "野怪") .. "侍从", 配置.模型, math.max(80, math.floor(主怪气血 * 0.78)), math.max(30, math.floor(主怪魔法 * 0.80))),
    创建野怪战斗数据(tostring(配置.名称 or "野怪") .. "残影", 配置.模型, math.max(70, math.floor(主怪气血 * 0.62)), math.max(25, math.floor(主怪魔法 * 0.65)))
  }
  for i = 1, #队伍 do
    队伍[i].位置 = i
    队伍[i].id = 900000 + i
  end
  while #队伍 < 10 do
    local 序号 = #队伍 + 1
    local 参考 = 队伍[((序号 - 1) % #队伍) + 1]
    local 气血 = math.max(80, math.floor((tonumber(参考.最大气血 or 主怪气血) or 主怪气血) * (0.88 + (序号 % 4) * 0.04)))
    local 魔法 = math.max(30, math.floor((tonumber(参考.最大魔法 or 主怪魔法) or 主怪魔法) * (0.86 + (序号 % 3) * 0.05)))
    队伍[序号] = 创建野怪战斗数据(tostring(配置.名称 or "野怪") .. "分身" .. tostring(序号), 配置.模型, 气血, 魔法)
    队伍[序号].位置 = 序号
    队伍[序号].id = 900000 + 序号
  end
  return 队伍
end

local function 归一化单机遇怪地图编号(地图编号)
  local 编号 = tonumber(地图编号 or 0) or 0
  local 映射 = {
    [6004] = 1004,
    [6005] = 1005,
    [6006] = 1006,
    [6007] = 1007,
    [6008] = 1008,
    [6090] = 1090
  }
  return 映射[编号] or 编号
end

local function 取地图遇怪配置(地图编号)
  地图编号 = 归一化单机遇怪地图编号(地图编号)
  local function 深拷贝掉落道具(道具)
    if type(道具) ~= "table" then
      return nil
    end
    local 新道具 = {}
    for k, v in pairs(道具) do
      新道具[k] = v
    end
    return 新道具
  end
  local function 取地图掉落道具(配置模块, 地图编号值)
    if type(配置模块) ~= "table" then
      return nil
    end
    local 概率 = tonumber(配置模块.默认掉落概率 or 0.30) or 0.30
    if math.random() > math.max(0, math.min(1, 概率)) then
      return nil
    end
    local 掉落池 = type(配置模块.地图掉落池) == "table" and 配置模块.地图掉落池[tonumber(地图编号值 or 0)] or nil
    if type(掉落池) ~= "table" or #掉落池 <= 0 then
      return nil
    end
    local 候选 = 掉落池[math.random(1, #掉落池)]
    return 深拷贝掉落道具(候选)
  end
  local function 创建地图遇怪配置(地图名, 怪物池, 气血, 魔法, 经验, 银子)
    怪物池 = type(怪物池) == "table" and 怪物池 or {"野怪"}
    local 队伍 = {}
    local 是否东海渔村 = tostring(地图名 or "") == "东海渔村"
    local 队伍规模 = 是否东海渔村 and math.random(1, 10) or math.min(5, math.max(3, #怪物池))
    for i = 1, 队伍规模 do
      local 怪名 = 怪物池[((i - 1) % #怪物池) + 1]
      if 是否东海渔村 then
        怪名 = 怪物池[math.random(1, #怪物池)]
      end
      local 系数 = (i == 1 and 1.0) or (i == 2 and 0.9) or 0.78
      if 是否东海渔村 then
        local 系数表 = {1.0, 0.94, 0.90, 0.86, 0.82, 0.78, 0.76, 0.74, 0.72, 0.70}
        系数 = 系数表[i] or 0.70
      end
      队伍[#队伍 + 1] = {
        名称 = 怪名,
        模型 = 怪名,
        气血 = math.max(80, math.floor(气血 * 系数)),
        魔法 = math.max(30, math.floor(魔法 * 系数))
      }
    end
    return {
      名称 = tostring(地图名 or "野外暗雷") .. "暗雷",
      气血 = 气血,
      魔法 = 魔法,
      经验 = 经验,
      银子 = 银子,
      敌方队伍 = 队伍
    }
  end

  local 遇怪配置模块 = require("script/singleplayer/runtime/encounter_config")
  local 地图参数 = 遇怪配置模块.地图战斗参数
  local 地图怪物池 = 遇怪配置模块.地图怪物池
  local 配置 = type(地图参数) == "table" and 地图参数[tonumber(地图编号 or 0)] or nil
  if type(配置) ~= "table" then
    return nil
  end
  local 怪物池 = type(地图怪物池) == "table" and 地图怪物池[tonumber(地图编号 or 0)] or nil
  local 结果 = 创建地图遇怪配置(配置.地图名, 怪物池, 配置.气血, 配置.魔法, 配置.经验, 配置.银子)
  if type(结果) == "table" then
    结果.奖励道具 = 取地图掉落道具(遇怪配置模块, 地图编号)
  end
  return 结果
end

local function 取单机战斗降级提示文本(名称)
  local 映射 = {
    ["保护"] = "保护指令在当前单机流程里未成功接入",
    ["捕捉"] = "捕捉指令在当前单机流程里未成功接入",
    ["召还失败"] = "召还当前召唤兽在当前单机流程里未成功接入",
    ["召还"] = "召还当前召唤兽在当前单机流程里未成功接入",
    ["召唤"] = "召唤当前召唤兽在当前单机流程里未成功接入",
    ["道具"] = "战斗中使用道具在当前单机流程里未成功接入",
    ["道具扣减失败"] = "战斗中道具扣减在当前单机流程里未成功接入",
    ["道具效果"] = "战斗中道具效果在当前单机流程里未成功接入",
    ["法术"] = "部分法术在当前单机流程里未成功接入",
    ["双管齐下"] = "双管齐下相关回包在当前单机流程里未成功接入"
  }
  local 文本 = 映射[名称]
  if 文本 ~= nil then
    return 文本
  end
  if type(名称) ~= "string" or 名称 == "" then
    return nil
  end
  if 名称:sub(1, #"捕捉-") == "捕捉-" then
    return "捕捉流程失败：" .. 名称:sub(#"捕捉-" + 1)
  elseif 名称:sub(1, #"召唤-") == "召唤-" then
    return "召唤流程失败：" .. 名称:sub(#"召唤-" + 1)
  elseif 名称:sub(1, #"法术-") == "法术-" then
    return "法术流程失败：" .. 名称:sub(#"法术-" + 1)
  elseif 名称:sub(1, #"双管齐下-") == "双管齐下-" then
    return "双管齐下流程失败：" .. 名称:sub(#"双管齐下-" + 1)
  elseif 名称:sub(1, #"法术缺蓝") == "法术缺蓝" then
    return "法术资源不足：" .. 名称:gsub("^法术缺蓝%-?", "")
  end
  return tostring(名称)
end

local function 取单机法术配置(技能名称)
  local 配置 = {
    雷霆霹雳 = {类别 = "法攻", 特效 = "雷霆霹雳", 系数 = 1.00, 消耗系数 = 0.107},
    日照光华 = {类别 = "法攻", 特效 = "日照光华", 系数 = 1.12, 消耗系数 = 0.123, 目标数 = 2},
    雷神怒击 = {类别 = "法攻", 特效 = "雷神怒击", 系数 = 1.26, 消耗系数 = 0.178, 目标数 = 3},
    电闪雷鸣 = {类别 = "法攻", 特效 = "电闪雷鸣", 系数 = 1.42, 消耗系数 = 0.318, 目标数 = 4},
    天诛地灭 = {类别 = "法攻", 特效 = "天诛地灭", 系数 = 1.60, 消耗系数 = 0.737, 目标数 = 5},
    飞砂走石 = {类别 = "法攻", 特效 = "飞砂走石", 系数 = 1.00, 消耗系数 = 0.107},
    乘风破浪 = {类别 = "法攻", 特效 = "乘风破浪", 系数 = 1.12, 消耗系数 = 0.123, 目标数 = 2},
    太乙生风 = {类别 = "法攻", 特效 = "太乙生风", 系数 = 1.26, 消耗系数 = 0.178, 目标数 = 3},
    风雷涌动 = {类别 = "法攻", 特效 = "风雷涌动", 系数 = 1.42, 消耗系数 = 0.318, 目标数 = 4},
    袖里乾坤 = {类别 = "法攻", 特效 = "袖里乾坤", 系数 = 1.60, 消耗系数 = 0.737, 目标数 = 5},
    龙卷雨击 = {类别 = "法攻", 特效 = "龙卷雨击", 系数 = 1.00, 消耗系数 = 0.107},
    龙腾水溅 = {类别 = "法攻", 特效 = "龙腾水溅", 系数 = 1.12, 消耗系数 = 0.123, 目标数 = 2},
    龙啸九天 = {类别 = "法攻", 特效 = "龙啸九天", 系数 = 1.26, 消耗系数 = 0.178, 目标数 = 3},
    蛟龙出海 = {类别 = "法攻", 特效 = "蛟龙出海", 系数 = 1.42, 消耗系数 = 0.318, 目标数 = 4},
    九龙冰封 = {类别 = "法攻", 特效 = "九龙冰封", 系数 = 1.60, 消耗系数 = 0.737, 目标数 = 5},
    地狱烈火 = {类别 = "法攻", 特效 = "地狱烈火", 系数 = 1.00, 消耗系数 = 0.107},
    天雷怒火 = {类别 = "法攻", 特效 = "天雷怒火", 系数 = 1.12, 消耗系数 = 0.123, 目标数 = 2},
    三味真火 = {类别 = "法攻", 特效 = "三味真火", 系数 = 1.26, 消耗系数 = 0.178, 目标数 = 3},
    烈火骄阳 = {类别 = "法攻", 特效 = "烈火骄阳", 系数 = 1.42, 消耗系数 = 0.318, 目标数 = 4},
    九阴纯火 = {类别 = "法攻", 特效 = "九阴纯火", 系数 = 1.60, 消耗系数 = 0.737, 目标数 = 5},
    幽冥鬼火 = {类别 = "法攻", 特效 = "幽冥鬼火", 系数 = 1.00, 消耗系数 = 0.107},
    火影迷踪 = {类别 = "法攻", 特效 = "火影迷踪", 系数 = 1.12, 消耗系数 = 0.123, 目标数 = 2},
    冥烟销骨 = {类别 = "法攻", 特效 = "冥烟销骨", 系数 = 1.26, 消耗系数 = 0.178, 目标数 = 3},
    落日熔金 = {类别 = "法攻", 特效 = "落日熔金", 系数 = 1.42, 消耗系数 = 0.318, 目标数 = 4},
    血海深仇 = {类别 = "法攻", 特效 = "血海深仇", 系数 = 1.60, 消耗系数 = 0.737, 目标数 = 5},
    夺命勾魂 = {类别 = "震慑", 特效 = "夺命勾魂", 消耗系数 = 0.123, 目标数 = 1, 震慑基础 = 15, 震慑成长 = 0.3, 掉蓝基础 = 20, 掉蓝成长 = 0.4},
    追神摄魄 = {类别 = "震慑", 特效 = "追神摄魄", 消耗系数 = 0.178, 目标数 = 2, 震慑基础 = 20, 震慑成长 = 0.4, 掉蓝基础 = 25, 掉蓝成长 = 0.5},
    魔音摄心 = {类别 = "震慑", 特效 = "魔音摄心", 消耗系数 = 0.237, 目标数 = 3, 震慑基础 = 20, 震慑成长 = 0.4, 掉蓝基础 = 25, 掉蓝成长 = 0.5},
    销魂蚀骨 = {类别 = "震慑", 特效 = "销魂蚀骨", 消耗系数 = 0.398, 目标数 = 4, 震慑基础 = 25, 震慑成长 = 0.5, 掉蓝基础 = 30, 掉蓝成长 = 0.6},
    阎罗追命 = {类别 = "震慑", 特效 = "阎罗追命", 消耗系数 = 0.737, 目标数 = 5, 震慑基础 = 25, 震慑成长 = 0.5, 掉蓝基础 = 30, 掉蓝成长 = 0.6},
    天魔解体 = {类别 = "内丹主动", 特效 = "天魔解体", 系数 = 1.35, 消耗比例 = 0.28, 消耗类型 = "气血", 结算类型 = "气血"},
    分光化影 = {类别 = "内丹主动", 特效 = "分光化影", 系数 = 1.22, 消耗比例 = 0.24, 消耗类型 = "气血", 结算类型 = "魔法"},
    青面獠牙 = {类别 = "内丹主动", 特效 = "青面獠牙", 系数 = 1.08, 消耗比例 = 0.18, 消耗类型 = "魔法", 结算类型 = "气血"},
    小楼夜哭 = {类别 = "内丹主动", 特效 = "小楼夜哭", 系数 = 1.15, 消耗比例 = 0.22, 消耗类型 = "魔法", 结算类型 = "魔法"},
    春回大地 = {类别 = "恢复", 特效 = "加血", 恢复类型 = "气血", 系数 = 1.00, 消耗系数 = 0.107},
    春意盎然 = {类别 = "恢复", 特效 = "加血", 恢复类型 = "气血", 系数 = 1.15, 消耗系数 = 0.123},
    春暖花开 = {类别 = "恢复", 特效 = "加血", 恢复类型 = "气血", 系数 = 1.28, 消耗系数 = 0.178},
    妙手回春 = {类别 = "恢复", 特效 = "加血", 恢复类型 = "气血", 系数 = 1.45, 消耗系数 = 0.123, 可复活 = true, 复活系数 = 0.42},
    回光返照 = {类别 = "恢复", 特效 = "加血", 恢复类型 = "气血", 系数 = 1.58, 消耗系数 = 0.178},
    子虚乌有 = {类别 = "恢复", 特效 = "加蓝", 恢复类型 = "魔法", 系数 = 1.00, 消耗系数 = 0.107},
    炊金镶玉 = {类别 = "恢复", 特效 = "加蓝", 恢复类型 = "魔法", 系数 = 1.15, 消耗系数 = 0.123},
    绝境逢生 = {类别 = "恢复", 特效 = "双加", 恢复类型 = "双加", 系数 = 1.62, 消耗系数 = 0.737, 可复活 = true, 复活系数 = 0.58, 复活蓝系数 = 0.36, 目标数 = 5},
    泽披天下 = {类别 = "恢复", 特效 = "双加", 恢复类型 = "双加", 系数 = 1.15, 消耗系数 = 0.737, 目标数 = 2},
    枯木逢春 = {类别 = "恢复", 特效 = "双加", 恢复类型 = "双加", 系数 = 1.28, 消耗系数 = 0.737, 目标数 = 3},
    西天净土 = {类别 = "恢复", 特效 = "双加", 恢复类型 = "双加", 系数 = 1.40, 消耗系数 = 0.737, 目标数 = 4},
    封印术 = {类别 = "状态", 特效 = "封印", 状态 = "封印", 回合 = 2, 消耗系数 = 0.133},
    作茧自缚 = {类别 = "状态", 特效 = "作茧自缚", 状态 = "封印", 回合 = 2, 消耗系数 = 0.133, 命中基础 = 18},
    金蛇缠丝 = {类别 = "状态", 特效 = "金蛇缠丝", 状态 = "封印", 回合 = 3, 消耗系数 = 0.148, 命中基础 = 46},
    作壁上观 = {类别 = "状态", 特效 = "作壁上观", 状态 = "封印", 回合 = 4, 消耗系数 = 0.237, 命中基础 = 94},
    天罗地网 = {类别 = "状态", 特效 = "天罗地网", 状态 = "封印", 回合 = 2, 消耗系数 = 0.178, 目标数 = 2, 命中基础 = 32},
    四面楚歌 = {类别 = "状态", 特效 = "四面楚歌", 状态 = "封印", 回合 = 3, 消耗系数 = 0.398, 目标数 = 5, 命中基础 = 86},
    催眠咒 = {类别 = "状态", 特效 = "催眠咒", 状态 = "昏睡", 回合 = 2, 消耗系数 = 0.133, 命中基础 = 18},
    瞌睡咒 = {类别 = "状态", 特效 = "瞌睡咒", 状态 = "昏睡", 回合 = 3, 消耗系数 = 0.148, 命中基础 = 46},
    离魂咒 = {类别 = "状态", 特效 = "离魂咒", 状态 = "昏睡", 回合 = 2, 消耗系数 = 0.178, 目标数 = 2, 命中基础 = 32},
    迷魂醉 = {类别 = "状态", 特效 = "迷魂醉", 状态 = "昏睡", 回合 = 4, 消耗系数 = 0.237, 命中基础 = 94},
    百日眠 = {类别 = "状态", 特效 = "百日眠", 状态 = "昏睡", 回合 = 3, 消耗系数 = 0.398, 目标数 = 5, 命中基础 = 86},
    混乱术 = {类别 = "状态", 特效 = "混乱", 状态 = "混乱", 回合 = 2, 消耗系数 = 0.148},
    中毒术 = {类别 = "状态", 特效 = "中毒", 状态 = "中毒", 回合 = 3, 消耗系数 = 0.122, 伤害系数 = 0.08},
    遗忘术 = {类别 = "状态", 特效 = "遗忘", 状态 = "遗忘", 回合 = 2, 消耗系数 = 0.152},
    隐身 = {类别 = "增益", 特效 = "隐身", 状态 = "隐身", 回合 = 3, 消耗系数 = 0.133},
    大隐于朝 = {类别 = "增益", 特效 = "隐身", 状态 = "隐身", 回合 = 4, 消耗系数 = 0.178, 目标数 = 2}
  }
  return 配置[tostring(技能名称 or "")]
end

local function 取单机战斗道具配置(道具)
  if type(道具) ~= "table" then
    return nil
  end
  local 名称 = tostring(道具.名称 or "")
  local 总类 = tonumber(道具.总类 or 0) or 0
  local 分类 = tonumber(道具.分类 or 0) or 0
  local 子类 = tonumber(道具.子类 or 0) or 0
  local 配置 = {
    黑山药 = {类别 = "恢复", 特效 = "加血", 恢复类型 = "气血", 数值 = 180},
    金创药 = {类别 = "恢复", 特效 = "加血", 恢复类型 = "气血", 数值 = 120},
    小还丹 = {类别 = "恢复", 特效 = "加血", 恢复类型 = "气血", 数值 = 240},
    香草 = {类别 = "恢复", 特效 = "加蓝", 恢复类型 = "魔法", 数值 = 140},
    女儿红 = {类别 = "恢复", 特效 = "加蓝", 恢复类型 = "魔法", 数值 = 200},
    佛跳墙 = {类别 = "恢复", 特效 = "双加", 恢复类型 = "双加", 气血 = 220, 魔法 = 160}
  }
  if 配置[名称] ~= nil then
    return 配置[名称]
  end
  if 总类 == 1 and 分类 == 4 then
    if 子类 == 1 then
      return {类别 = "恢复", 特效 = "加血", 恢复类型 = "气血", 数值 = 160}
    elseif 子类 == 2 then
      return {类别 = "恢复", 特效 = "加蓝", 恢复类型 = "魔法", 数值 = 120}
    else
      return {类别 = "恢复", 特效 = "双加", 恢复类型 = "双加", 气血 = 150, 魔法 = 100}
    end
  end
  return nil
end

local function 创建单机单位状态(战斗数据, 附加数据)
  战斗数据 = type(战斗数据) == "table" and 战斗数据 or {}
  附加数据 = type(附加数据) == "table" and 附加数据 or {}
  local 最大气血 = tonumber(战斗数据.最大气血 or 附加数据.最大气血 or 战斗数据.气血 or 100) or 100
  local 最大魔法 = tonumber(战斗数据.最大魔法 or 附加数据.最大魔法 or 战斗数据.魔法 or 0) or 0
  local 气血 = tonumber(战斗数据.气血 or 附加数据.气血 or 最大气血) or 最大气血
  local 魔法 = tonumber(战斗数据.魔法 or 附加数据.魔法 or 最大魔法) or 最大魔法
  return {
    编号 = tonumber(附加数据.编号 or 0) or 0,
    名称 = 战斗数据.名称 or 附加数据.名称 or "单位",
    模型 = 战斗数据.模型 or 附加数据.模型 or "剑侠客",
    类型 = 战斗数据.类型 or 附加数据.类型 or "怪物",
    队伍 = tonumber(战斗数据.队伍 or 附加数据.队伍 or 1) or 1,
    位置 = tonumber(战斗数据.位置 or 附加数据.位置 or 1) or 1,
    气血 = math.max(0, math.floor(气血)),
    最大气血 = math.max(1, math.floor(最大气血)),
    魔法 = math.max(0, math.floor(魔法)),
    最大魔法 = math.max(0, math.floor(最大魔法)),
    攻击 = tonumber(附加数据.攻击 or 战斗数据.伤害 or 战斗数据.攻击 or 30) or 30,
    防御 = tonumber(附加数据.防御 or 战斗数据.防御 or 0) or 0,
    速度 = tonumber(附加数据.速度 or 战斗数据.速度 or 0) or 0,
    命中率 = tonumber(附加数据.命中率 or 战斗数据.命中率 or 战斗数据.命中 or 0) or 0,
    躲闪率 = tonumber(附加数据.躲闪率 or 战斗数据.躲闪率 or 战斗数据.躲避 or 0) or 0,
    抗封印 = tonumber(附加数据.抗封印 or 战斗数据.抗封印 or 0) or 0,
    抗混乱 = tonumber(附加数据.抗混乱 or 战斗数据.抗混乱 or 0) or 0,
    抗遗忘 = tonumber(附加数据.抗遗忘 or 战斗数据.抗遗忘 or 0) or 0,
    抗昏睡 = tonumber(附加数据.抗昏睡 or 战斗数据.抗昏睡 or 0) or 0,
    加强封印 = tonumber(附加数据.加强封印 or 战斗数据.加强封印 or 0) or 0,
    加强混乱 = tonumber(附加数据.加强混乱 or 战斗数据.加强混乱 or 0) or 0,
    加强遗忘 = tonumber(附加数据.加强遗忘 or 战斗数据.加强遗忘 or 0) or 0,
    加强昏睡 = tonumber(附加数据.加强昏睡 or 战斗数据.加强昏睡 or 0) or 0,
    忽视抗封 = tonumber(附加数据.忽视抗封 or 战斗数据.忽视抗封 or 0) or 0,
    忽视抗混 = tonumber(附加数据.忽视抗混 or 战斗数据.忽视抗混 or 0) or 0,
    忽视遗忘 = tonumber(附加数据.忽视遗忘 or 战斗数据.忽视遗忘 or 0) or 0,
    忽视抗睡 = tonumber(附加数据.忽视抗睡 or 战斗数据.忽视抗睡 or 0) or 0,
    抗震慑 = tonumber(附加数据.抗震慑 or 战斗数据.抗震慑 or 0) or 0,
    加强震慑 = tonumber(附加数据.加强震慑 or 战斗数据.加强震慑 or 0) or 0,
    忽视抗震慑 = tonumber(附加数据.忽视抗震慑 or 战斗数据.忽视抗震慑 or 0) or 0,
    连击率 = tonumber(附加数据.连击率 or 战斗数据.连击率 or 0) or 0,
    抗连击率 = tonumber(附加数据.抗连击率 or 战斗数据.抗连击率 or 0) or 0,
    连击次数 = math.max(1, tonumber(附加数据.连击次数 or 战斗数据.连击次数 or 1) or 1),
    反击率 = tonumber(附加数据.反击率 or 战斗数据.反击率 or 0) or 0,
    忽视反击率 = tonumber(附加数据.忽视反击率 or 战斗数据.忽视反击率 or 0) or 0,
    反击次数 = math.max(0, tonumber(附加数据.反击次数 or 战斗数据.反击次数 or 0) or 0),
    回合反击次数 = math.max(0, tonumber(附加数据.反击次数 or 战斗数据.反击次数 or 0) or 0),
    反震率 = tonumber(附加数据.反震率 or 战斗数据.反震率 or 0) or 0,
    反震程度 = tonumber(附加数据.反震程度 or 战斗数据.反震程度 or 0) or 0,
    抗反震 = tonumber(附加数据.抗反震 or 战斗数据.抗反震 or 0) or 0,
    致命几率 = tonumber(附加数据.致命几率 or 战斗数据.致命几率 or 0) or 0,
    抗致命几率 = tonumber(附加数据.抗致命几率 or 战斗数据.抗致命几率 or 0) or 0,
    狂暴几率 = tonumber(附加数据.狂暴几率 or 战斗数据.狂暴几率 or 0) or 0,
    雷系狂暴几率 = tonumber(附加数据.雷系狂暴几率 or 战斗数据.雷系狂暴几率 or 0) or 0,
    雷系狂暴程度 = tonumber(附加数据.雷系狂暴程度 or 战斗数据.雷系狂暴程度 or 0) or 0,
    抗雷法狂暴率 = tonumber(附加数据.抗雷法狂暴率 or 战斗数据.抗雷法狂暴率 or 0) or 0,
    风系狂暴几率 = tonumber(附加数据.风系狂暴几率 or 战斗数据.风系狂暴几率 or 0) or 0,
    风系狂暴程度 = tonumber(附加数据.风系狂暴程度 or 战斗数据.风系狂暴程度 or 0) or 0,
    抗风法狂暴率 = tonumber(附加数据.抗风法狂暴率 or 战斗数据.抗风法狂暴率 or 0) or 0,
    水系狂暴几率 = tonumber(附加数据.水系狂暴几率 or 战斗数据.水系狂暴几率 or 0) or 0,
    水系狂暴程度 = tonumber(附加数据.水系狂暴程度 or 战斗数据.水系狂暴程度 or 0) or 0,
    抗水法狂暴率 = tonumber(附加数据.抗水法狂暴率 or 战斗数据.抗水法狂暴率 or 0) or 0,
    火系狂暴几率 = tonumber(附加数据.火系狂暴几率 or 战斗数据.火系狂暴几率 or 0) or 0,
    火系狂暴程度 = tonumber(附加数据.火系狂暴程度 or 战斗数据.火系狂暴程度 or 0) or 0,
    抗火法狂暴率 = tonumber(附加数据.抗火法狂暴率 or 战斗数据.抗火法狂暴率 or 0) or 0,
    鬼火狂暴几率 = tonumber(附加数据.鬼火狂暴几率 or 战斗数据.鬼火狂暴几率 or 0) or 0,
    鬼火狂暴程度 = tonumber(附加数据.鬼火狂暴程度 or 战斗数据.鬼火狂暴程度 or 0) or 0,
    抗鬼火狂暴率 = tonumber(附加数据.抗鬼火狂暴率 or 战斗数据.抗鬼火狂暴率 or 0) or 0,
    防御中 = false,
    离场 = false,
    技能冷却 = 过滤单机技能冷却(战斗数据.技能冷却 or 附加数据.技能冷却),
    复活 = 归一化单机标记(战斗数据.复活 or 附加数据.复活),
    吉人天相 = 归一化单机标记(战斗数据.吉人天相 or 附加数据.吉人天相),
    涅槃 = 归一化单机标记(战斗数据.涅槃 or 附加数据.涅槃),
    被动技能 = 解析单机召唤兽被动技能(战斗数据),
    内丹效果 = 解析单机召唤兽内丹效果(战斗数据),
    来源 = 附加数据.来源,
    来源索引 = 附加数据.来源索引,
    主人序号 = tonumber(附加数据.主人序号 or 0) or 0,
    数据 = 深拷贝数据(战斗数据)
  }
end

local 单机单位处于隐身
local 单机单位可作为攻击目标

local function 取单机战斗存活单位序号(战斗, 队伍)
  local 结果 = {}
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  if type(单位组) ~= "table" then
    return 结果
  end
  for i = 1, #单位组 do
    local 单位 = 单位组[i]
    if type(单位) == "table" and 单位.队伍 == 队伍 and 单位.离场 ~= true and (单位.气血 or 0) > 0 then
      结果[#结果 + 1] = i
    end
  end
  return 结果
end

local function 取单机战斗命令单位序号(战斗, 队伍)
  local 结果 = {}
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  if type(单位组) ~= "table" then
    return 结果
  end
  for i = 1, #单位组 do
    local 单位 = 单位组[i]
    if type(单位) == "table" and 单位.队伍 == 队伍 and 单位.离场 ~= true then
      local 气血 = tonumber(单位.气血 or 0) or 0
      if 气血 > 0 or 单位.来源 == "角色" then
        结果[#结果 + 1] = i
      end
    end
  end
  return 结果
end

local function 取单机战斗首个存活单位(战斗, 队伍, 优先来源)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  if type(单位组) ~= "table" then
    return nil
  end
  if type(优先来源) == "string" and 优先来源 ~= "" then
    for i = 1, #单位组 do
      local 单位 = 单位组[i]
      if type(单位) == "table" and 单位.来源 == 优先来源 and 单机单位可作为攻击目标(单位, 队伍, false) then
        return i
      end
    end
  end
  for i = 1, #单位组 do
    local 单位 = 单位组[i]
    if 单机单位可作为攻击目标(单位, 队伍, false) then
      return i
    end
  end
  return nil
end

local function 取单机战斗多目标序号(战斗, 队伍, 首目标序号, 数量, 优先来源)
  local 结果 = {}
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 目标数 = math.max(1, math.floor(tonumber(数量 or 1) or 1))
  if type(单位组) ~= "table" then
    return 结果
  end
  local function 可加入(编号)
    if tonumber(编号 or 0) <= 0 then
      return false
    end
    for i = 1, #结果 do
      if 结果[i] == 编号 then
        return false
      end
    end
    local 单位 = 单位组[编号]
    return 单机单位可作为攻击目标(单位, 队伍, false)
  end
  首目标序号 = tonumber(首目标序号 or 0) or 0
  if 可加入(首目标序号) then
    结果[#结果 + 1] = 首目标序号
  end
  if #结果 < 目标数 and type(优先来源) == "string" and 优先来源 ~= "" then
    for i = 1, #单位组 do
      local 单位 = 单位组[i]
      if type(单位) == "table" and 单位.来源 == 优先来源 and 可加入(i) then
        结果[#结果 + 1] = i
        if #结果 >= 目标数 then
          return 结果
        end
      end
    end
  end
  for i = 1, #单位组 do
    if 可加入(i) then
      结果[#结果 + 1] = i
      if #结果 >= 目标数 then
        break
      end
    end
  end
  return 结果
end

local function 取单机战斗首个死亡单位(战斗, 队伍, 优先来源)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  if type(单位组) ~= "table" then
    return nil
  end
  if type(优先来源) == "string" and 优先来源 ~= "" then
    for i = 1, #单位组 do
      local 单位 = 单位组[i]
      if type(单位) == "table"
        and 单位.队伍 == 队伍
        and 单位.来源 == 优先来源
        and 单位.离场 ~= true
        and (单位.气血 or 0) <= 0 then
        return i
      end
    end
  end
  for i = 1, #单位组 do
    local 单位 = 单位组[i]
    if type(单位) == "table"
      and 单位.队伍 == 队伍
      and 单位.离场 ~= true
      and (单位.气血 or 0) <= 0 then
      return i
    end
  end
  return nil
end

local function 取单机恢复目标序号(战斗, 队伍, 目标序号, 可复活)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 目标单位 = type(单位组) == "table" and 单位组[tonumber(目标序号 or 0) or 0] or nil
  if type(目标单位) == "table" and 目标单位.队伍 == 队伍 and 目标单位.离场 ~= true then
    if 可复活 == true or (目标单位.气血 or 0) > 0 then
      return tonumber(目标序号 or 0) or 0
    end
  end
  if 可复活 == true then
    if 队伍 == 1 then
      目标序号 = 取单机战斗首个死亡单位(战斗, 1, "角色") or 取单机战斗首个死亡单位(战斗, 1)
    else
      目标序号 = 取单机战斗首个死亡单位(战斗, 2)
    end
    if tonumber(目标序号 or 0) > 0 then
      return tonumber(目标序号 or 0) or 0
    end
  end
  if 队伍 == 1 then
    return 取单机战斗首个存活单位(战斗, 1, "角色") or 取单机战斗首个存活单位(战斗, 1)
  end
  return 取单机战斗首个存活单位(战斗, 2)
end

local function 取单机恢复多目标序号(战斗, 队伍, 首目标序号, 数量, 可复活)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 结果 = {}
  local 目标数 = math.max(1, math.floor(tonumber(数量 or 1) or 1))
  if type(单位组) ~= "table" then
    return 结果
  end
  local function 可加入(编号)
    编号 = tonumber(编号 or 0) or 0
    if 编号 <= 0 then
      return false
    end
    for i = 1, #结果 do
      if 结果[i] == 编号 then
        return false
      end
    end
    local 单位 = 单位组[编号]
    if type(单位) ~= "table" or 单位.队伍 ~= 队伍 or 单位.离场 == true then
      return false
    end
    if 可复活 == true then
      return true
    end
    return (单位.气血 or 0) > 0
  end
  local function 加入(编号)
    if 可加入(编号) then
      结果[#结果 + 1] = tonumber(编号 or 0) or 0
      return #结果 >= 目标数
    end
    return false
  end
  local function 按条件加入(优先来源, 需要死亡)
    for i = 1, #单位组 do
      local 单位 = 单位组[i]
      if type(单位) == "table"
        and 单位.队伍 == 队伍
        and 单位.离场 ~= true
        and (优先来源 == nil or 单位.来源 == 优先来源)
        and (((单位.气血 or 0) <= 0) == (需要死亡 == true)) then
        if 加入(i) then
          return true
        end
      end
    end
    return false
  end
  if 加入(首目标序号) then
    return 结果
  end
  if 可复活 == true then
    if 队伍 == 1 then
      if 按条件加入("角色", true) or 按条件加入(nil, true) or 按条件加入("角色", false) or 按条件加入(nil, false) then
        return 结果
      end
    else
      if 按条件加入(nil, true) or 按条件加入(nil, false) then
        return 结果
      end
    end
    return 结果
  end
  if 队伍 == 1 then
    if 按条件加入("角色", false) or 按条件加入(nil, false) then
      return 结果
    end
  else
    按条件加入(nil, false)
  end
  return 结果
end

local function 取单机单位状态(单位, 状态名)
  if type(单位) ~= "table" or type(单位.法术状态) ~= "table" then
    return nil
  end
  local 状态 = 单位.法术状态[状态名]
  if type(状态) ~= "table" then
    return nil
  end
  if (tonumber(状态.回合 or 0) or 0) <= 0 then
    return nil
  end
  return 状态
end

单机单位处于隐身 = function(单位)
  return 取单机单位状态(单位, "隐身") ~= nil
end

单机单位可作为攻击目标 = function(单位, 队伍, 允许隐身)
  if type(单位) ~= "table" or 单位.队伍 ~= 队伍 or 单位.离场 == true or (单位.气血 or 0) <= 0 then
    return false
  end
  if 允许隐身 == true then
    return true
  end
  return not 单机单位处于隐身(单位)
end

local function 取单机随机存活单位(战斗, 队伍, 排除序号, 允许隐身)
  local 候选 = {}
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  if type(单位组) ~= "table" then
    return nil
  end
  for i = 1, #单位组 do
    local 单位 = 单位组[i]
    if i ~= 排除序号 and 单机单位可作为攻击目标(单位, 队伍, 允许隐身) then
      候选[#候选 + 1] = i
    end
  end
  if #候选 <= 0 then
    return nil
  end
  return 候选[math.random(1, #候选)]
end

local function 取单机内丹效果(单位, 名称)
  if type(单位) ~= "table" or type(单位.内丹效果) ~= "table" then
    return nil
  end
  return 单位.内丹效果[名称]
end

local function 计算单机浩然伤害(攻击方, 挨打方, 效果)
  if type(攻击方) ~= "table" or type(效果) ~= "table" then
    return 0
  end
  local 最大魔法 = tonumber(攻击方.最大魔法 or 0) or 0
  local 伤害系数 = tonumber(效果.伤害系数 or 0) or 0
  local 伤害 = math.floor(最大魔法 * 伤害系数 * 0.01)
  if type(挨打方) == "table" and 挨打方.防御中 == true then
    伤害 = math.floor(伤害 * 0.7)
  end
  return math.max(1, 伤害)
end

local function 计算单机隔山伤害(主伤害, 效果)
  local 系数 = tonumber(type(效果) == "table" and 效果.伤害系数 or 0) or 0
  return math.max(1, math.floor((tonumber(主伤害 or 0) or 0) * 系数 * 0.01))
end

local function 计算单机附仙法伤害(攻击方, 挨打方, 效果)
  local 最大魔法 = tonumber(type(攻击方) == "table" and 攻击方.最大魔法 or 0) or 0
  local 灵力 = tonumber(type(攻击方) == "table" and ((攻击方.数据 and 攻击方.数据.灵力) or 攻击方.灵力) or 0) or 0
  local 防御 = tonumber(type(挨打方) == "table" and 挨打方.防御 or 0) or 0
  local 系数 = tonumber(type(效果) == "table" and 效果.伤害系数 or 0) or 0
  local 基础 = math.floor(最大魔法 * 0.12) + math.floor(灵力 * 0.45) + math.floor(最大魔法 ^ 0.58) + math.random(8, 18)
  基础 = math.floor(基础 * math.max(0.8, 系数 * 0.035))
  local 伤害 = math.max(1, 基础 - math.floor(防御 * 0.06))
  if type(挨打方) == "table" and 挨打方.防御中 == true then
    伤害 = math.max(1, math.floor(伤害 * 0.7))
  end
  return 伤害
end

local function 计算单机借力反击伤害(攻击方, 挨打方, 效果)
  local 系数 = tonumber(type(效果) == "table" and 效果.伤害系数 or 0) or 0
  local 攻击 = tonumber(type(挨打方) == "table" and 挨打方.攻击 or 0) or 0
  local 防御 = tonumber(type(攻击方) == "table" and 攻击方.防御 or 0) or 0
  local 基础 = math.floor(math.max(1, 攻击) * math.max(0.2, 系数 * 0.01)) + math.random(6, 14)
  return math.max(1, 基础 - math.floor(防御 * 0.08))
end

local function 应用单机吸血吸蓝结果(战斗, 结果, 攻击方, 主伤害)
  if type(战斗) ~= "table" or type(结果) ~= "table" or type(攻击方) ~= "table" then
    return
  end
  local 主人序号 = tonumber(攻击方.主人序号 or 0) or 0
  local 单位组 = type(战斗.单位组) == "table" and 战斗.单位组 or nil
  local 受益方 = nil
  if 主人序号 > 0 and type(单位组) == "table" and type(单位组[主人序号]) == "table" then
    受益方 = 单位组[主人序号]
  else
    受益方 = 攻击方
  end
  if type(受益方) ~= "table" or 受益方.离场 == true then
    return
  end
  local 慈乌反哺 = 取单机被动技能效果(攻击方, "慈乌反哺")
  if type(慈乌反哺) == "table" and math.random(1, 100) <= (tonumber(慈乌反哺.几率 or 0) or 0) then
    local 缺口 = math.max(0, (tonumber(受益方.最大气血 or 0) or 0) - (tonumber(受益方.气血 or 0) or 0))
    if 缺口 > 0 then
      local 恢复 = math.min(缺口, math.max(1, math.floor((tonumber(主伤害 or 0) or 0) * (tonumber(慈乌反哺.效果 or 0) or 0) * 0.01)))
      if 恢复 > 0 then
        受益方.气血 = math.min(tonumber(受益方.最大气血 or 0) or 0, (tonumber(受益方.气血 or 0) or 0) + 恢复)
        结果.吸血伤害 = {
          挨打方 = tonumber(受益方.编号 or 0) or 0,
          气血 = 恢复,
          复活 = false
        }
      end
    end
  end
  local 反哺之私 = 取单机被动技能效果(攻击方, "反哺之私")
  if type(反哺之私) == "table" and math.random(1, 100) <= (tonumber(反哺之私.几率 or 0) or 0) then
    local 缺口 = math.max(0, (tonumber(受益方.最大魔法 or 0) or 0) - (tonumber(受益方.魔法 or 0) or 0))
    if 缺口 > 0 then
      local 恢复 = math.min(缺口, math.max(1, math.floor((tonumber(主伤害 or 0) or 0) * (tonumber(反哺之私.效果 or 0) or 0) * 0.01)))
      if 恢复 > 0 then
        受益方.魔法 = math.min(tonumber(受益方.最大魔法 or 0) or 0, (tonumber(受益方.魔法 or 0) or 0) + 恢复)
        结果.吸蓝伤害 = {
          挨打方 = tonumber(受益方.编号 or 0) or 0,
          魔法 = 恢复
        }
      end
    end
  end
end

local function 取单机受控状态名称(单位)
  if 取单机单位状态(单位, "封印") ~= nil then
    return "封印"
  end
  if 取单机单位状态(单位, "昏睡") ~= nil then
    return "昏睡"
  end
  return nil
end

local function 计算单机状态命中率(攻击方, 挨打方, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  if type(配置) ~= "table" or (配置.类别 ~= "状态" and 配置.类别 ~= "增益") then
    return nil
  end
  if 配置.类别 == "增益" then
    return 100
  end
  local 熟练度 = 取单机法术熟练度(攻击方, 技能名称)
  local 命中基础 = tonumber(配置.命中基础 or 28) or 28
  local 基础几率 = 命中基础 + 3.6 * (熟练度 ^ 0.3)
  local 状态名称 = tostring(配置.状态 or "")
  local 忽视 = 0
  local 抗性 = 0
  local 加强 = 0
  if 状态名称 == "封印" then
    忽视 = tonumber(type(攻击方) == "table" and 攻击方.忽视抗封 or 0) or 0
    抗性 = tonumber(type(挨打方) == "table" and 挨打方.抗封印 or 0) or 0
    加强 = tonumber(type(攻击方) == "table" and 攻击方.加强封印 or 0) or 0
  elseif 状态名称 == "混乱" then
    忽视 = tonumber(type(攻击方) == "table" and 攻击方.忽视抗混 or 0) or 0
    抗性 = tonumber(type(挨打方) == "table" and 挨打方.抗混乱 or 0) or 0
    加强 = tonumber(type(攻击方) == "table" and 攻击方.加强混乱 or 0) or 0
  elseif 状态名称 == "遗忘" then
    忽视 = tonumber(type(攻击方) == "table" and 攻击方.忽视遗忘 or 0) or 0
    抗性 = tonumber(type(挨打方) == "table" and 挨打方.抗遗忘 or 0) or 0
    加强 = tonumber(type(攻击方) == "table" and 攻击方.加强遗忘 or 0) or 0
  elseif 状态名称 == "昏睡" then
    忽视 = tonumber(type(攻击方) == "table" and 攻击方.忽视抗睡 or 0) or 0
    抗性 = tonumber(type(挨打方) == "table" and 挨打方.抗昏睡 or 0) or 0
    加强 = tonumber(type(攻击方) == "table" and 攻击方.加强昏睡 or 0) or 0
  end
  基础几率 = (基础几率 + 忽视 - 抗性) * (1 + 加强 * 0.01)
  基础几率 = 基础几率 * (math.random(70, 100) * 0.01)
  return math.max(5, math.min(100, 基础几率))
end

local function 取单机战斗当前召唤兽序号(战斗, 主人序号)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  if type(单位组) ~= "table" then
    return nil
  end
  for i = 1, #单位组 do
    local 单位 = 单位组[i]
    if type(单位) == "table"
      and 单位.来源 == "召唤兽"
      and 单位.主人序号 == 主人序号
      and 单位.离场 ~= true
      and (单位.气血 or 0) > 0 then
      return i
    end
  end
  return nil
end

local function 取单机战斗保护者序号(战斗, 行动顺序, 被保护目标序号, 攻击方序号)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 被保护目标 = type(单位组) == "table" and 单位组[被保护目标序号] or nil
  if type(单位组) ~= "table" or type(被保护目标) ~= "table" then
    return nil
  end
  if type(行动顺序) ~= "table" then
    return nil
  end
  for i = 1, #行动顺序 do
    local 行动 = 行动顺序[i]
    local 指令 = type(行动) == "table" and 行动.指令 or nil
    local 保护者序号 = tonumber(type(行动) == "table" and 行动.编号 or 0) or 0
    local 保护者 = 单位组[保护者序号]
    if type(指令) == "table"
      and 指令.类型 == "保护"
      and 保护者序号 ~= 攻击方序号
      and 保护者序号 ~= 被保护目标序号
      and tonumber(指令.目标 or 0) == 被保护目标序号
      and type(保护者) == "table"
      and 保护者.离场 ~= true
      and 保护者.队伍 == 被保护目标.队伍
      and (保护者.气血 or 0) > 0 then
      return 保护者序号
    end
  end
  return nil
end

local function 取单机战斗当前命令单位序号(战斗)
  if type(战斗) == "table" and type(战斗.当前命令单位) == "table" and #战斗.当前命令单位 > 0 then
    return 深拷贝数据(战斗.当前命令单位)
  end
  return 取单机战斗命令单位序号(战斗, 1)
end

local function 单机战斗队伍是否全灭(战斗, 队伍)
  return #取单机战斗存活单位序号(战斗, 队伍) == 0
end

local function 取单机战斗死亡编号(单位)
  if type(单位) ~= "table" or (单位.气血 or 0) > 0 then
    return 0
  end
  if 单位.类型 == "角色" then
    return 2
  end
  return 1
end

local function 计算单机普攻伤害(攻击方, 挨打方)
  local 攻击 = tonumber(type(攻击方) == "table" and 攻击方.攻击 or 0) or 0
  local 防御 = tonumber(type(挨打方) == "table" and 挨打方.防御 or 0) or 0
  if 攻击 <= 0 then
    攻击 = 30
  end
  local 下限 = math.max(8, math.floor(攻击 * 0.45))
  local 上限 = math.max(下限, math.floor(攻击 * 0.7))
  local 基础伤害 = math.random(下限, 上限)
  local 减伤 = math.max(0, math.floor(防御 * 0.12))
  local 最终伤害 = math.max(1, 基础伤害 - 减伤)
  if type(挨打方) == "table" and 挨打方.防御中 == true then
    最终伤害 = math.max(1, math.floor(最终伤害 * 0.55))
  end
  return 最终伤害
end

local function 计算单机物理伤害类型(攻击方, 挨打方, 基础伤害)
  local 致命 = false
  local 狂暴 = false
  local 致命几率 = math.max(0, (tonumber(type(攻击方) == "table" and 攻击方.致命几率 or 0) or 0) - (tonumber(type(挨打方) == "table" and 挨打方.抗致命几率 or 0) or 0))
  local 狂暴几率 = math.max(0, tonumber(type(攻击方) == "table" and 攻击方.狂暴几率 or 0) or 0)
  if 致命几率 > 0 and math.random(1, 100) <= 致命几率 then
    致命 = true
  end
  if 狂暴几率 > 0 and math.random(1, 100) <= 狂暴几率 then
    if 致命 then
      if math.random(1, 100) <= 50 then
        致命 = false
        狂暴 = true
      end
    else
      狂暴 = true
    end
  end
  local 伤害 = math.max(1, tonumber(基础伤害 or 0) or 1)
  local 伤害类型 = 1
  if 狂暴 then
    伤害 = math.max(1, math.floor(伤害 * 1.5))
    伤害类型 = 4
  elseif 致命 then
    local 致命加成 = math.floor((tonumber(type(挨打方) == "table" and 挨打方.最大气血 or 0) or 0) * 0.05)
    伤害 = math.max(1, math.floor(伤害 * 1.5) + 致命加成)
    伤害类型 = 3
  end
  return 伤害, 伤害类型, 致命, 狂暴
end

local function 取单机法术狂暴字段(技能名称)
  local 法术 = tostring(技能名称 or "")
  if 法术 == "雷霆霹雳" or 法术 == "日照光华" or 法术 == "雷神怒击" or 法术 == "电闪雷鸣" or 法术 == "天诛地灭" then
    return "雷"
  elseif 法术 == "飞砂走石" or 法术 == "乘风破浪" or 法术 == "太乙生风" or 法术 == "风雷涌动" or 法术 == "袖里乾坤" then
    return "风"
  elseif 法术 == "龙卷雨击" or 法术 == "龙腾水溅" or 法术 == "龙啸九天" or 法术 == "蛟龙出海" or 法术 == "九龙冰封" then
    return "水"
  elseif 法术 == "三味真火" or 法术 == "烈火骄阳" or 法术 == "九阴纯火" or 法术 == "火影迷踪" or 法术 == "落日熔金" then
    return "火"
  elseif 法术 == "幽冥鬼火" or 法术 == "冥烟销骨" or 法术 == "血海深仇" then
    return "鬼火"
  end
  return nil
end

local function 计算单机法术伤害类型(攻击方, 挨打方, 技能名称, 基础伤害)
  local 系别 = 取单机法术狂暴字段(技能名称)
  local 伤害 = math.max(1, tonumber(基础伤害 or 0) or 1)
  if 系别 == nil then
    return 伤害, 1, false
  end
  local 狂暴几率 = tonumber(type(攻击方) == "table" and 攻击方[系别 .. "系狂暴几率"] or 0) or 0
  local 抗狂暴率 = tonumber(type(挨打方) == "table" and 挨打方["抗" .. 系别 .. "法狂暴率"] or 0) or 0
  local 实际几率 = math.max(0, 狂暴几率 - 抗狂暴率)
  if 实际几率 > 0 and math.random(1, 100) <= 实际几率 then
    local 程度 = tonumber(type(攻击方) == "table" and 攻击方[系别 .. "系狂暴程度"] or 0) or 0
    伤害 = math.max(1, math.floor(伤害 * (1.5 + 程度 * 0.01)))
    return 伤害, 4, true
  end
  return 伤害, 1, false
end

local function 计算单机普通反击伤害(攻击方, 挨打方)
  local 基础 = 计算单机普攻伤害(攻击方, 挨打方)
  local 伤害, 伤害类型 = 计算单机物理伤害类型(攻击方, 挨打方, 基础)
  return math.max(1, 伤害), 伤害类型 or 1
end

local function 计算单机反震伤害(基础伤害, 攻击方, 挨打方)
  local 数额 = math.max(1, tonumber(基础伤害 or 0) or 1)
  local 程度 = tonumber(type(挨打方) == "table" and 挨打方.反震程度 or 0) or 0
  local 抗性 = tonumber(type(攻击方) == "table" and 攻击方.抗反震 or 0) or 0
  return math.max(0, math.floor(数额 * 程度 * 0.01 - 抗性))
end

local function 追加单机反击结果(结果, 攻击方, 挨打方, 次数)
  if type(结果) ~= "table" or type(攻击方) ~= "table" or type(挨打方) ~= "table" then
    return
  end
  次数 = math.max(1, math.floor(tonumber(次数 or 1) or 1))
  结果.反击伤害 = type(结果.反击伤害) == "table" and 结果.反击伤害 or {}
  for i = 1, 次数 do
    if (攻击方.气血 or 0) <= 0 or (挨打方.气血 or 0) <= 0 then
      break
    end
    local 反击伤害, 伤害类型 = 计算单机普通反击伤害(挨打方, 攻击方)
    if i > 1 then
      反击伤害 = math.max(1, math.floor(反击伤害 * (0.75 ^ (i - 1))))
    end
    攻击方.气血 = math.max(0, (攻击方.气血 or 0) - 反击伤害)
    结果.反击伤害[#结果.反击伤害 + 1] = {
      反击伤害 = 反击伤害,
      伤害类型 = 伤害类型 or 1
    }
  end
  结果.反击死亡 = 取单机战斗死亡编号(攻击方)
end

local 应用单机物理结果

local function 计算单机连击次数(攻击方, 挨打方, 命令类型)
  if 命令类型 ~= "攻击" or type(攻击方) ~= "table" or type(挨打方) ~= "table" then
    return 0
  end
  local 连击几率 = math.max(0, (tonumber(攻击方.连击率 or 0) or 0) - (tonumber(挨打方.抗连击率 or 0) or 0))
  if 连击几率 <= 0 or math.random(1, 100) > 连击几率 then
    return 0
  end
  local 连击次数 = math.max(1, math.floor(tonumber(攻击方.连击次数 or 1) or 1))
  return math.min(3, 连击次数)
end

local function 应用单机伤害结果(战斗, 攻击方序号, 挨打方序号, 命令类型, 连击序号)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 挨打方 = type(单位组) == "table" and 单位组[挨打方序号] or nil
  if type(攻击方) ~= "table" or type(挨打方) ~= "table" or (攻击方.气血 or 0) <= 0 or (挨打方.气血 or 0) <= 0 then
    return nil
  end
  local 躲避 = false
  if 命令类型 == "攻击" then
    local 内丹躲闪 = tonumber(取单机内丹效果(挨打方, "躲闪率") or 挨打方.躲闪率 or 0) or 0
    local 暗渡陈仓 = tonumber(取单机内丹效果(攻击方, "暗渡陈仓") or 0) or 0
    local 命中修正 = tonumber(攻击方.命中率 or 0) or 0
    local 躲避阈值 = math.max(2, math.min(42, 8 + math.floor(((挨打方.速度 or 0) - (攻击方.速度 or 0)) / 80) + math.floor(内丹躲闪 / 6) - math.floor(暗渡陈仓 / 5) - math.floor(命中修正 / 8)))
    躲避 = math.random(1, 100) <= 躲避阈值
  end
  local 伤害 = 0
  local 伤害类型 = 1
  if not 躲避 then
    伤害 = 计算单机普攻伤害(攻击方, 挨打方)
    伤害, 伤害类型 = 计算单机物理伤害类型(攻击方, 挨打方, 伤害)
    if tonumber(连击序号 or 0) > 0 then
      伤害 = math.max(1, math.floor(伤害 * (0.75 ^ tonumber(连击序号))))
    end
    挨打方.气血 = math.max(0, (挨打方.气血 or 0) - 伤害)
  end
  local 结果 = {
    挨打方 = 挨打方序号,
    伤害 = 伤害,
    伤害类型 = 伤害类型,
    死亡 = 取单机战斗死亡编号(挨打方),
    躲避 = 躲避
  }
  if tonumber(连击序号 or 0) > 0 then
    结果.连击 = tonumber(连击序号 or 0) + 1
  end
  if 命令类型 == "攻击" and not 躲避 and 伤害 > 0 and (挨打方.气血 or 0) > 0 then
    local 浩然正气 = 取单机内丹效果(攻击方, "浩然正气")
    if type(浩然正气) == "table" and math.random(1, 100) <= (tonumber(浩然正气.几率 or 0) or 0) then
      local 浩然伤害 = 计算单机浩然伤害(攻击方, 挨打方, 浩然正气)
      挨打方.气血 = math.max(0, (挨打方.气血 or 0) - 浩然伤害)
      结果.浩然正气 = true
      结果.浩然伤害 = 浩然伤害
      结果.死亡 = 取单机战斗死亡编号(挨打方)
    end
    local 隔山打牛 = 取单机内丹效果(攻击方, "隔山打牛")
    if type(隔山打牛) == "table" and math.random(1, 100) <= (tonumber(隔山打牛.几率 or 0) or 0) then
      local 隔山目标序号 = 取单机随机存活单位(战斗, 挨打方.队伍, 挨打方序号)
      local 隔山目标 = type(单位组) == "table" and 单位组[隔山目标序号] or nil
      if type(隔山目标) == "table" and (隔山目标.气血 or 0) > 0 then
        local 隔山伤害 = 计算单机隔山伤害(伤害 + (tonumber(结果.浩然伤害 or 0) or 0), 隔山打牛)
        隔山目标.气血 = math.max(0, (隔山目标.气血 or 0) - 隔山伤害)
        结果.隔山 = {
          挨打方 = 隔山目标序号,
          伤害 = 隔山伤害,
          死亡 = 取单机战斗死亡编号(隔山目标)
        }
      end
    end
    local 附仙法顺序 = {"乘风破浪", "霹雳流星", "大海无量", "祝融取火"}
    for i = 1, #附仙法顺序 do
      local 内丹名称 = 附仙法顺序[i]
      local 附仙法 = 取单机内丹效果(攻击方, 内丹名称)
      if type(附仙法) == "table" and math.random(1, 100) <= (tonumber(附仙法.几率 or 0) or 0) then
        local 仙法伤害 = 计算单机附仙法伤害(攻击方, 挨打方, 附仙法)
        挨打方.气血 = math.max(0, (挨打方.气血 or 0) - 仙法伤害)
        结果.附仙法攻击 = true
        结果.仙法 = 内丹名称
        结果.仙法伤害 = 仙法伤害
        结果.仙法伤害类型 = 1
        结果.死亡 = 取单机战斗死亡编号(挨打方)
        break
      end
    end
    应用单机吸血吸蓝结果(战斗, 结果, 攻击方, 伤害)
    local 反震伤害 = 0
    if (tonumber(挨打方.反震率 or 0) or 0) > 0 and math.random(1, 100) <= (tonumber(挨打方.反震率 or 0) or 0) then
      反震伤害 = 反震伤害 + 计算单机反震伤害(伤害, 攻击方, 挨打方)
    end
    local 万佛朝宗 = 取单机内丹效果(挨打方, "万佛朝宗")
    if type(万佛朝宗) == "table" and math.random(1, 100) <= (tonumber(万佛朝宗.几率 or 0) or 0) then
      反震伤害 = 反震伤害 + math.max(1, math.floor(伤害 * (tonumber(万佛朝宗.程度 or 0) or 0) * 0.01))
    end
    if 反震伤害 > 0 then
      攻击方.气血 = math.max(0, (攻击方.气血 or 0) - 反震伤害)
      结果.反震伤害 = {
        伤害 = 反震伤害,
        死亡 = 取单机战斗死亡编号(攻击方)
      }
    end
    local 普通反击几率 = math.max(0, (tonumber(挨打方.反击率 or 0) or 0) - (tonumber(攻击方.忽视反击率 or 0) or 0))
    if (挨打方.气血 or 0) > 0
      and (攻击方.气血 or 0) > 0
      and (tonumber(挨打方.回合反击次数 or 0) or 0) > 0
      and 普通反击几率 > 0
      and math.random(1, 100) <= 普通反击几率 then
      local 可反击次数 = math.max(1, math.floor(tonumber(挨打方.回合反击次数 or 0) or 1))
      local 次数 = math.min(3, 可反击次数)
      if 次数 > 1 then
        次数 = math.random(1, 次数)
      end
      追加单机反击结果(结果, 攻击方, 挨打方, 次数)
      挨打方.回合反击次数 = math.max(0, 可反击次数 - 次数)
    end
    local 借力打力 = 取单机内丹效果(挨打方, "借力打力")
    if type(借力打力) == "table"
      and (挨打方.气血 or 0) > 0
      and (攻击方.气血 or 0) > 0
      and math.random(1, 100) <= (tonumber(借力打力.几率 or 0) or 0) then
      local 次数 = math.max(1, math.floor(tonumber(借力打力.次数 or 1) or 1))
      结果.反击伤害 = type(结果.反击伤害) == "table" and 结果.反击伤害 or {}
      for i = 1, 次数 do
        if (攻击方.气血 or 0) <= 0 then
          break
        end
        local 反击伤害 = 计算单机借力反击伤害(攻击方, 挨打方, 借力打力)
        攻击方.气血 = math.max(0, (攻击方.气血 or 0) - 反击伤害)
        结果.反击伤害[#结果.反击伤害 + 1] = {
          反击伤害 = 反击伤害,
          伤害类型 = 1
        }
      end
      结果.反击死亡 = 取单机战斗死亡编号(攻击方)
    end
  end
  local 复活流程组 = {}
  local 挨打方复活流程 = 尝试单机被动复活(战斗, 挨打方序号)
  if type(挨打方复活流程) == "table" then
    结果.死亡 = 2
    复活流程组[#复活流程组 + 1] = 挨打方复活流程
  end
  if type(结果.隔山) == "table" then
    local 隔山目标序号 = tonumber(结果.隔山.挨打方 or 0) or 0
    local 隔山目标复活流程 = 尝试单机被动复活(战斗, 隔山目标序号)
    if type(隔山目标复活流程) == "table" then
      结果.隔山.死亡 = 2
      复活流程组[#复活流程组 + 1] = 隔山目标复活流程
    end
  end
  local 攻击方复活流程 = 尝试单机被动复活(战斗, 攻击方序号)
  if type(攻击方复活流程) == "table" then
    if type(结果.反震伤害) == "table" then
      结果.反震伤害.死亡 = 2
    end
    if type(结果.反击伤害) == "table" then
      结果.反击死亡 = 2
    end
    复活流程组[#复活流程组 + 1] = 攻击方复活流程
  end
  if #复活流程组 > 0 then
    结果.复活流程组 = 复活流程组
  end
  return 结果
end

local function 创建单机普攻流程(攻击方序号, 结果)
  if type(结果) ~= "table" then
    return nil
  end
  local 挨打方 = {}
  if type(结果.挨打方列表) == "table" and #结果.挨打方列表 > 0 then
    for i = 1, #结果.挨打方列表 do
      挨打方[#挨打方 + 1] = 深拷贝数据(结果.挨打方列表[i])
    end
  else
    挨打方[1] = {
      挨打方 = 结果.挨打方,
      伤害 = 结果.伤害 or 0,
      伤害类型 = 结果.伤害类型 or 1,
      死亡 = 结果.死亡 or 0
    }
    if 结果.浩然正气 ~= nil then
      挨打方[1].浩然正气 = true
      挨打方[1].浩然伤害 = 结果.浩然伤害 or 0
    end
    if type(结果.隔山) == "table" then
      挨打方[1].隔山 = 深拷贝数据(结果.隔山)
    end
    if 结果.附仙法攻击 ~= nil then
      挨打方[1].附仙法攻击 = true
      挨打方[1].仙法 = 结果.仙法
      挨打方[1].仙法伤害 = 结果.仙法伤害 or 0
      挨打方[1].仙法伤害类型 = 结果.仙法伤害类型 or 1
    end
    if type(结果.反震伤害) == "table" then
      挨打方[1].反震伤害 = 深拷贝数据(结果.反震伤害)
    end
  end
  local 流程 = {
    流程 = 1,
    攻击方 = 攻击方序号,
    挨打方 = 挨打方,
    返回 = true,
    躲避 = 结果.躲避 == true,
    保护数据 = 深拷贝数据(结果.保护数据)
  }
  if tonumber(结果.连击 or 0) > 0 then
    流程.连击 = tonumber(结果.连击 or 0)
  end
  local 首目标 = 挨打方[1]
  if type(首目标) == "table" then
    if 首目标.浩然正气 ~= nil then
      流程.浩然正气 = true
    end
    if 首目标.反震伤害 ~= nil then
      流程.反震伤害 = 首目标.反震伤害.伤害
      流程.反震死亡 = 首目标.反震伤害.死亡
    end
  end
  if type(结果.吸血伤害) == "table" then
    流程.吸血伤害 = 深拷贝数据(结果.吸血伤害)
  end
  if type(结果.吸蓝伤害) == "table" then
    流程.吸蓝伤害 = 深拷贝数据(结果.吸蓝伤害)
  end
  if type(结果.反击伤害) == "table" and #结果.反击伤害 > 0 then
    流程.反击伤害 = 深拷贝数据(结果.反击伤害)
    流程.反击死亡 = tonumber(结果.反击死亡 or 0) or 0
  end
  return 流程
end

local function 创建单机保护流程(保护者序号, 被保护目标序号)
  local 保护者 = tonumber(保护者序号 or 0) or 0
  local 目标 = tonumber(被保护目标序号 or 0) or 0
  if 保护者 <= 0 or 目标 <= 0 then
    return nil
  end
  return {
    流程 = 1,
    攻击方 = 保护者,
    挨打方 = {
      {
        挨打方 = 目标
      }
    },
    返回 = true,
    保护数据 = {
      编号 = 保护者,
      被保护编号 = 目标
    }
  }
end

local function 创建单机物理流程组(战斗, 行动顺序, 攻击方序号, 挨打方序号, 命令类型)
  local 流程组 = {}
  local 首次结果 = 应用单机物理结果(战斗, 行动顺序, 攻击方序号, 挨打方序号, 命令类型)
  if type(首次结果) ~= "table" then
    return 流程组
  end
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 挨打方 = type(单位组) == "table" and 单位组[挨打方序号] or nil
  local 连击次数 = 0
  local 当前目标序号 = 挨打方序号
  local 追击效果 = nil
  local 剩余追击次数 = 0
  if type(攻击方) == "table"
    and type(挨打方) == "table"
    and 命令类型 == "攻击"
    and 首次结果.保护数据 == nil
    and type(首次结果.挨打方列表) ~= "table"
    and 首次结果.躲避 ~= true
    and (攻击方.气血 or 0) > 0
    and (挨打方.气血 or 0) > 0 then
    连击次数 = 计算单机连击次数(攻击方, 挨打方, 命令类型)
    追击效果 = 取单机被动技能效果(攻击方, "追亡逐北")
    if type(追击效果) == "table" and math.random(1, 100) <= (tonumber(追击效果.几率 or 0) or 0) then
      剩余追击次数 = math.max(1, tonumber(追击效果.次数 or 1) or 1)
    end
  end
  if 连击次数 > 0 then
    首次结果.连击 = 1
  end
  local 首流程 = 创建单机普攻流程(攻击方序号, 首次结果)
  if 首流程 ~= nil then
    流程组[#流程组 + 1] = 首流程
    追加单机结果复活流程(流程组, 首次结果)
  end
  for i = 1, 连击次数 do
    if type(攻击方) ~= "table" or type(挨打方) ~= "table" then
      break
    end
    if (攻击方.气血 or 0) <= 0 then
      break
    end
    if (挨打方.气血 or 0) <= 0 then
      if 剩余追击次数 > 0 then
        local 新目标序号 = 取单机随机存活单位(战斗, 挨打方.队伍, 当前目标序号)
        if tonumber(新目标序号 or 0) > 0 then
          当前目标序号 = 新目标序号
          挨打方 = type(单位组) == "table" and 单位组[当前目标序号] or nil
          剩余追击次数 = 剩余追击次数 - 1
        else
          break
        end
      else
        break
      end
    end
    local 连击结果 = 应用单机伤害结果(战斗, 攻击方序号, 当前目标序号, 命令类型, i)
    if type(连击结果) == "table" and 当前目标序号 ~= 挨打方序号 then
      连击结果.追击 = true
    end
    local 连击流程 = 创建单机普攻流程(攻击方序号, 连击结果)
    if 连击流程 ~= nil then
      流程组[#流程组 + 1] = 连击流程
      追加单机结果复活流程(流程组, 连击结果)
    end
    挨打方 = type(单位组) == "table" and 单位组[当前目标序号] or nil
    攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  end
  return 流程组
end

local function 创建单机扣蓝流程(攻击方序号, 当前魔法)
  return {
    流程 = 16,
    攻击方 = 攻击方序号,
    魔法 = math.max(0, math.floor(tonumber(当前魔法 or 0) or 0)),
    挨打方 = {}
  }
end

local function 创建单机掉血流程(攻击方序号, 掉血)
  return {
    流程 = 1002,
    攻击方 = 攻击方序号,
    掉血 = math.max(0, math.floor(tonumber(掉血 or 0) or 0)),
    挨打方 = {}
  }
end

local function 创建单机法攻流程(攻击方序号, 技能名称, 结果)
  if type(结果) ~= "table" then
    return nil
  end
  local 挨打方 = {}
  if type(结果.挨打方列表) == "table" and #结果.挨打方列表 > 0 then
    for i = 1, #结果.挨打方列表 do
      local 条目 = 深拷贝数据(结果.挨打方列表[i])
      条目.特效 = {技能名称}
      条目.类型 = 条目.类型 or 1
      挨打方[#挨打方 + 1] = 条目
    end
  else
    挨打方[1] = {
      挨打方 = 结果.挨打方,
      特效 = {技能名称},
      伤害 = 结果.伤害 or 0,
      类型 = 1,
      死亡 = 结果.死亡 or 0
    }
    if 结果.魔法伤害 ~= nil then
      挨打方[1].魔法伤害 = 结果.魔法伤害
    end
    if 结果.掉蓝 ~= nil then
      挨打方[1].掉蓝 = 结果.掉蓝
    end
  end
  local 流程 = {
    流程 = 200,
    攻击方 = 攻击方序号,
    挨打方 = 挨打方,
    提示 = {允许 = true, 类型 = "法术", 名称 = tostring(技能名称 or "")}
  }
  if 结果.扣蓝模式 == true then
    流程.扣蓝模式 = true
  end
  return 流程
end

local function 创建单机状态流程(攻击方序号, 技能名称, 结果)
  if type(结果) ~= "table" then
    return nil
  end
  local 列表 = type(结果.挨打方列表) == "table" and 结果.挨打方列表 or {结果}
  local 挨打方 = {}
  for i = 1, #列表 do
    local 条目 = 列表[i]
    if type(条目) == "table" then
      local 数据 = {
        挨打方 = 条目.挨打方,
        解除状态 = 深拷贝数据(条目.解除状态 or {}),
        特效 = {条目.特效 or 技能名称}
      }
      if 条目.躲避 == true then
        数据.躲避 = true
      end
      if 条目.添加状态 ~= nil then
        数据.添加状态 = 条目.添加状态
      end
      挨打方[#挨打方 + 1] = 数据
    end
  end
  if #挨打方 <= 0 then
    return nil
  end
  return {
    流程 = 60,
    施法动作 = true,
    攻击方 = 攻击方序号,
    挨打方 = 挨打方,
    提示 = {允许 = true, 类型 = "法术", 名称 = tostring(技能名称 or "")}
  }
end

local function 创建单机状态伤害流程(目标序号, 状态名称, 伤害, 死亡)
  if tonumber(目标序号 or 0) <= 0 or tonumber(伤害 or 0) <= 0 then
    return nil
  end
  return {
    流程 = 200,
    攻击方 = 目标序号,
    挨打方 = {
      {
        挨打方 = 目标序号,
        特效 = {tostring(状态名称 or "中毒")},
        伤害 = tonumber(伤害 or 0) or 0,
        类型 = 1,
        死亡 = tonumber(死亡 or 0) or 0
      }
    },
    提示 = {允许 = true, 类型 = "状态", 名称 = tostring(状态名称 or "状态伤害")}
  }
end

local function 创建单机状态移除流程(目标序号, 状态名称)
  if tonumber(目标序号 or 0) <= 0 or tostring(状态名称 or "") == "" then
    return nil
  end
  return {
    流程 = 60,
    施法动作 = true,
    攻击方 = 目标序号,
    挨打方 = {
      {
        挨打方 = 目标序号,
        解除状态 = {tostring(状态名称)},
        特效 = {tostring(状态名称)}
      }
    },
    提示 = {允许 = true, 类型 = "状态", 名称 = tostring(状态名称) .. "解除"}
  }
end

local function 创建单机恢复流程(攻击方序号, 技能名称, 结果)
  if type(结果) ~= "table" then
    return nil
  end
  local 列表 = type(结果.挨打方列表) == "table" and 结果.挨打方列表 or {结果}
  local 挨打方组 = {}
  for i = 1, #列表 do
    local 条目 = 列表[i]
    if type(条目) == "table" then
      local 挨打方数据 = {
        挨打方 = 条目.挨打方,
        解除状态 = {},
        特效 = {条目.特效 or "加血"}
      }
      if 条目.恢复气血 ~= nil and 条目.恢复气血 > 0 then
        挨打方数据.恢复气血 = 条目.恢复气血
      end
      if 条目.恢复魔法 ~= nil then
        挨打方数据.恢复魔法 = 条目.恢复魔法
      end
      if 条目.复活 == true then
        挨打方数据.复活 = true
      end
      挨打方组[#挨打方组 + 1] = 挨打方数据
    end
  end
  if #挨打方组 <= 0 then
    return nil
  end
  return {
    流程 = 60,
    施法动作 = true,
    攻击方 = 攻击方序号,
    挨打方 = 挨打方组,
    提示 = {允许 = true, 类型 = "法术", 名称 = tostring(技能名称 or "")}
  }
end

local function 创建单机道具恢复流程(攻击方序号, 道具名称, 结果)
  if type(结果) ~= "table" then
    return nil
  end
  local 挨打方数据 = {
    挨打方 = 结果.挨打方,
    解除状态 = {},
    特效 = {结果.特效 or "加血"}
  }
  if 结果.恢复气血 ~= nil and 结果.恢复气血 > 0 then
    挨打方数据.恢复气血 = 结果.恢复气血
  end
  if 结果.恢复魔法 ~= nil then
    挨打方数据.恢复魔法 = 结果.恢复魔法
  end
  return {
    流程 = 60,
    施法动作 = true,
    攻击方 = 攻击方序号,
    挨打方 = {挨打方数据},
    提示 = {允许 = true, 类型 = "道具", 名称 = tostring(道具名称 or "")}
  }
end

local function 创建单机召唤流程(攻击方序号, 新单位序号, 队伍, 战斗数据)
  if tonumber(新单位序号 or 0) <= 0 or type(战斗数据) ~= "table" then
    return nil
  end
  return {
    流程 = 607,
    攻击方 = 攻击方序号,
    挨打方 = {
      {
        挨打方 = 新单位序号,
        队伍 = 队伍 or 1,
        数据 = 深拷贝数据(战斗数据)
      }
    }
  }
end

local function 创建单机换宠流程(攻击方序号, 单位序号, 队伍, 战斗数据)
  if tonumber(单位序号 or 0) <= 0 or type(战斗数据) ~= "table" then
    return nil
  end
  return {
    流程 = 600,
    攻击方 = 攻击方序号,
    挨打方 = {
      {
        挨打方 = 单位序号,
        队伍 = 队伍 or 1,
        数据 = 深拷贝数据(战斗数据)
      }
    }
  }
end

local function 创建单机召还流程(攻击方序号, 挨打方序号)
  if tonumber(挨打方序号 or 0) <= 0 then
    return nil
  end
  return {
    流程 = 456,
    攻击方 = 攻击方序号,
    挨打方 = 挨打方序号
  }
end

local function 清理单机回合状态(战斗)
  if type(战斗) ~= "table" or type(战斗.单位组) ~= "table" then
    return
  end
  for i = 1, #战斗.单位组 do
    local 单位 = 战斗.单位组[i]
    if type(单位) == "table" then
      单位.防御中 = false
      单位.回合反击次数 = math.max(0, tonumber(单位.反击次数 or 0) or 0)
    end
  end
end

local function 整理单机提交指令(内容)
  if type(内容) ~= "table" then
    return {}
  end
  if #内容 > 0 then
    return 内容
  end
  local 结果 = {}
  for k, v in pairs(内容) do
    local 序号 = tonumber(k)
    if 序号 ~= nil and math.floor(序号) == 序号 then
      结果[序号] = v
    end
  end
  return 结果
end

local function 归一化单机指令(指令, 攻击方序号)
  local 结果 = {
    编号 = 攻击方序号,
    类型 = "攻击",
    目标 = 0,
    参数 = "",
    附加 = 0,
    降级提示 = nil
  }
  if type(指令) ~= "table" then
    return 结果
  end
  local 类型 = tostring(指令.类型 or "攻击")
  if 类型 == "" then
    类型 = "攻击"
  end
  结果.类型 = 类型
  结果.目标 = tonumber(指令.目标 or 0) or 0
  结果.参数 = tostring(指令.参数 or "")
  结果.附加 = tonumber(指令.附加 or 0) or 0
  if 类型 == "防御" or 类型 == "攻击" or 类型 == "逃跑" or 类型 == "法术" or 类型 == "道具" or 类型 == "召唤" or 类型 == "召还" or 类型 == "保护" or 类型 == "捕捉" then
    return 结果
  end
  结果.降级提示 = 类型
  结果.类型 = "攻击"
  return 结果
end

local function 生成单机行动顺序(战斗, 玩家指令组)
  local 行动组 = {}
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  if type(单位组) ~= "table" then
    return 行动组
  end
  玩家指令组 = type(玩家指令组) == "table" and 玩家指令组 or {}
  local 当前命令单位 = 取单机战斗当前命令单位序号(战斗)
  for i = 1, #当前命令单位 do
    local 编号 = 当前命令单位[i]
    local 单位 = 单位组[编号]
    if type(单位) == "table" and (单位.气血 or 0) > 0 then
      行动组[#行动组 + 1] = {
        编号 = 编号,
        队伍 = 单位.队伍,
        速度 = tonumber(单位.速度 or 0) or 0,
        指令 = 归一化单机指令(玩家指令组[i], 编号)
      }
    end
  end
  local 敌方单位 = 取单机战斗存活单位序号(战斗, 2)
  for i = 1, #敌方单位 do
    local 编号 = 敌方单位[i]
    local 单位 = 单位组[编号]
    if type(单位) == "table" and (单位.气血 or 0) > 0 then
      行动组[#行动组 + 1] = {
        编号 = 编号,
        队伍 = 单位.队伍,
        速度 = tonumber(单位.速度 or 0) or 0,
        指令 = {编号 = 编号, 类型 = "攻击", 目标 = 0, 参数 = "", 附加 = 0}
      }
    end
  end
  table.sort(行动组, function(a, b)
    if (a.速度 or 0) ~= (b.速度 or 0) then
      return (a.速度 or 0) > (b.速度 or 0)
    end
    if (a.队伍 or 0) ~= (b.队伍 or 0) then
      return (a.队伍 or 0) < (b.队伍 or 0)
    end
    return (a.编号 or 0) < (b.编号 or 0)
  end)
  return 行动组
end

local function 计算单机法术消耗(攻击方, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  if type(配置) ~= "table" then
    return nil
  end
  local 技能组 = type(攻击方) == "table" and type(攻击方.数据) == "table" and 攻击方.数据.主动技能 or nil
  local 熟练度 = 120
  if type(技能组) == "table" then
    for i = 1, #技能组 do
      local 技能 = 技能组[i]
      if type(技能) == "table" and 技能.名称 == 技能名称 then
        熟练度 = tonumber(技能.熟练度 or 熟练度) or 熟练度
        break
      end
    end
  end
  return math.max(1, math.floor(熟练度 * (tonumber(配置.消耗系数 or 0.1) or 0.1)))
end

取单机法术熟练度 = function(攻击方, 技能名称)
  local 技能组 = type(攻击方) == "table" and type(攻击方.数据) == "table" and 攻击方.数据.主动技能 or nil
  local 熟练度 = 120
  if type(技能组) ~= "table" then
    return 熟练度
  end
  for i = 1, #技能组 do
    local 技能 = 技能组[i]
    if type(技能) == "table" and 技能.名称 == 技能名称 then
      return tonumber(技能.熟练度 or 熟练度) or 熟练度
    end
  end
  return 熟练度
end

local function 计算单机主动内丹消耗(攻击方, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  if type(配置) ~= "table" or 配置.类别 ~= "内丹主动" then
    return nil, nil
  end
  local 消耗类型 = tostring(配置.消耗类型 or "魔法")
  if 消耗类型 == "" then
    消耗类型 = "魔法"
  end
  local 当前数值 = tonumber(type(攻击方) == "table" and 攻击方[消耗类型] or 0) or 0
  if 当前数值 <= 0 then
    return 消耗类型, 0
  end
  local 比例 = tonumber(配置.消耗比例 or 0.2) or 0.2
  local 消耗 = math.floor(当前数值 * 比例)
  if 消耗类型 == "气血" then
    local 最大可消耗 = math.max(0, 当前数值 - 1)
    if 最大可消耗 <= 0 then
      return 消耗类型, 0
    end
    消耗 = math.max(1, math.min(最大可消耗, 消耗))
  else
    消耗 = math.max(1, math.min(当前数值, 消耗))
  end
  return 消耗类型, 消耗
end

local function 计算单机主动内丹伤害(攻击方, 挨打方, 技能名称, 消耗值)
  local 配置 = 取单机法术配置(技能名称)
  if type(配置) ~= "table" or 配置.类别 ~= "内丹主动" then
    return nil
  end
  local 等级 = tonumber(type(攻击方) == "table" and ((攻击方.数据 and 攻击方.数据.等级) or 0) or 0) or 0
  local 最大魔法 = tonumber(type(攻击方) == "table" and 攻击方.最大魔法 or 0) or 0
  local 灵力 = tonumber(type(攻击方) == "table" and ((攻击方.数据 and 攻击方.数据.灵力) or 攻击方.灵力) or 0) or 0
  local 防御 = tonumber(type(挨打方) == "table" and 挨打方.防御 or 0) or 0
  local 消耗 = math.max(1, tonumber(消耗值 or 0) or 0)
  local 基础 = math.floor(消耗 * (tonumber(配置.系数 or 1) or 1))
  基础 = 基础 + math.floor(最大魔法 * 0.08) + math.floor(等级 * 1.1) + math.floor(灵力 * 0.35) + math.random(10, 24)
  local 减伤 = math.max(0, math.floor(防御 * 0.08))
  local 最终伤害 = math.max(1, 基础 - 减伤)
  if type(挨打方) == "table" and 挨打方.防御中 == true then
    最终伤害 = math.max(1, math.floor(最终伤害 * 0.7))
  end
  return 最终伤害
end

local function 计算单机法攻伤害(攻击方, 挨打方, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  if type(配置) ~= "table" then
    return nil
  end
  local 灵力 = tonumber(type(攻击方) == "table" and ((攻击方.数据 and 攻击方.数据.灵力) or 攻击方.灵力) or 0) or 0
  local 等级 = tonumber(type(攻击方) == "table" and ((攻击方.数据 and 攻击方.数据.等级) or 0) or 0) or 0
  local 熟练度 = 取单机法术熟练度(攻击方, 技能名称)
  local 防御 = tonumber(type(挨打方) == "table" and 挨打方.防御 or 0) or 0
  local 基础 = 45 + math.max(0, math.floor(灵力 * 0.9)) + math.max(0, math.floor(等级 * 1.4)) + math.max(0, math.floor(熟练度 * 0.22))
  基础 = 基础 + math.random(12, 28)
  基础 = math.floor(基础 * (tonumber(配置.系数 or 1) or 1))
  local 开天辟地 = tonumber(取单机内丹效果(攻击方, "开天辟地") or 0) or 0
  if 开天辟地 > 0 then
    基础 = math.floor(基础 * (1 + 开天辟地 * 0.01))
  end
  local 减伤 = math.max(0, math.floor(防御 * 0.08))
  local 最终伤害 = math.max(1, 基础 - 减伤)
  if type(挨打方) == "table" and 挨打方.防御中 == true then
    最终伤害 = math.max(1, math.floor(最终伤害 * 0.7))
  end
  return 最终伤害
end

local function 计算单机震慑比例(攻击方, 挨打方, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  if type(配置) ~= "table" or 配置.类别 ~= "震慑" then
    return nil
  end
  local 熟练度 = 取单机法术熟练度(攻击方, 技能名称)
  local 基础 = tonumber(配置.震慑基础 or 15) or 15
  local 成长 = tonumber(配置.震慑成长 or 0.3) or 0.3
  local 抗震慑 = tonumber(type(挨打方) == "table" and 挨打方.抗震慑 or 0) or 0
  local 忽视抗震慑 = tonumber(type(攻击方) == "table" and 攻击方.忽视抗震慑 or 0) or 0
  local 加强震慑 = tonumber(type(攻击方) == "table" and 攻击方.加强震慑 or 0) or 0
  local 震慑 = (基础 + 成长 * (熟练度 ^ 0.35)) - 抗震慑 + 忽视抗震慑
  震慑 = 震慑 * (1 + 加强震慑 * 0.01)
  return math.max(0, math.min(55, 震慑))
end

local function 计算单机震慑掉蓝值(攻击方, 挨打方, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  if type(配置) ~= "table" or 配置.类别 ~= "震慑" then
    return nil
  end
  local 当前魔法 = tonumber(type(挨打方) == "table" and 挨打方.魔法 or 0) or 0
  if 当前魔法 <= 0 then
    return 0
  end
  local 熟练度 = 取单机法术熟练度(攻击方, 技能名称)
  local 比例 = (tonumber(配置.掉蓝基础 or 20) or 20) + (tonumber(配置.掉蓝成长 or 0.4) or 0.4) * (熟练度 ^ 0.35)
  return math.max(0, math.min(当前魔法, math.floor(当前魔法 * 比例 * 0.01)))
end

local function 应用单机群法结果(战斗, 攻击方序号, 首目标序号, 技能名称)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 配置 = 取单机法术配置(技能名称)
  if type(单位组) ~= "table" or type(攻击方) ~= "table" or (攻击方.气血 or 0) <= 0 or type(配置) ~= "table" then
    return nil
  end
  local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
  local 目标列表 = 取单机战斗多目标序号(战斗, 目标队伍, 首目标序号, 配置.目标数 or 1, 目标队伍 == 1 and "角色" or nil)
  if #目标列表 == 0 then
    return nil
  end
  local 结果 = {挨打方列表 = {}}
  local 红颜白发 = 取单机内丹效果(攻击方, "红颜白发")
  local 红颜触发 = type(红颜白发) == "table" and math.random(1, 100) <= (tonumber(红颜白发.几率 or 0) or 0)
  local 梅花三弄 = 取单机内丹效果(攻击方, "梅花三弄")
  local 梅花触发 = type(梅花三弄) == "table" and math.random(1, 100) <= (tonumber(梅花三弄.几率 or 0) or 0)
  local 梅花次数 = math.max(2, math.floor(tonumber(type(梅花三弄) == "table" and 梅花三弄.次数 or 2) or 2))
  local 复活流程组 = {}
  for i = 1, #目标列表 do
    local 目标序号 = 目标列表[i]
    local 挨打方 = 单位组[目标序号]
    if type(挨打方) == "table" and (挨打方.气血 or 0) > 0 then
      local 目标结果起始序号 = #结果.挨打方列表 + 1
      local 伤害 = 计算单机法攻伤害(攻击方, 挨打方, 技能名称)
      if type(伤害) == "number" then
        if 红颜触发 then
          伤害 = math.max(1, math.floor(伤害 * (1 + (tonumber(红颜白发.程度 or 0) or 0) * 0.01)))
        end
        local 衰减系数 = math.max(0.58, 1 - (i - 1) * 0.12)
        local 最终伤害, 伤害类型 = 计算单机法术伤害类型(攻击方, 挨打方, 技能名称, math.max(1, math.floor(伤害 * 衰减系数)))
        挨打方.气血 = math.max(0, (挨打方.气血 or 0) - 最终伤害)
        结果.挨打方列表[#结果.挨打方列表 + 1] = {
          挨打方 = 目标序号,
          伤害 = 最终伤害,
          类型 = 伤害类型 or 1,
          死亡 = 取单机战斗死亡编号(挨打方)
        }
        if i == 1 and 梅花触发 then
          for n = 2, 梅花次数 do
            if (挨打方.气血 or 0) <= 0 then
              break
            end
            local 连击伤害 = math.max(1, math.floor(最终伤害 * (tonumber(梅花三弄.系数 or 50) or 50) * 0.01))
            挨打方.气血 = math.max(0, (挨打方.气血 or 0) - 连击伤害)
            结果.挨打方列表[#结果.挨打方列表 + 1] = {
              挨打方 = 目标序号,
              伤害 = 连击伤害,
              类型 = 伤害类型 or 1,
              死亡 = 取单机战斗死亡编号(挨打方)
            }
          end
        end
      end
      local 目标复活流程 = 尝试单机被动复活(战斗, 目标序号)
      if type(目标复活流程) == "table" then
        if #结果.挨打方列表 >= 目标结果起始序号 then
          结果.挨打方列表[#结果.挨打方列表].死亡 = 2
        end
        复活流程组[#复活流程组 + 1] = 目标复活流程
      end
    end
  end
  if #结果.挨打方列表 == 0 then
    return nil
  end
  if #复活流程组 > 0 then
    结果.复活流程组 = 复活流程组
  end
  return 结果
end

local function 应用单机法攻结果(战斗, 攻击方序号, 挨打方序号, 技能名称)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 挨打方 = type(单位组) == "table" and 单位组[挨打方序号] or nil
  if type(攻击方) ~= "table" or type(挨打方) ~= "table" or (攻击方.气血 or 0) <= 0 or (挨打方.气血 or 0) <= 0 then
    return nil
  end
  local 伤害 = 计算单机法攻伤害(攻击方, 挨打方, 技能名称)
  if type(伤害) ~= "number" then
    return nil
  end
  local 红颜白发 = 取单机内丹效果(攻击方, "红颜白发")
  if type(红颜白发) == "table" and math.random(1, 100) <= (tonumber(红颜白发.几率 or 0) or 0) then
    伤害 = math.max(1, math.floor(伤害 * (1 + (tonumber(红颜白发.程度 or 0) or 0) * 0.01)))
  end
  local 伤害类型 = 1
  伤害, 伤害类型 = 计算单机法术伤害类型(攻击方, 挨打方, 技能名称, 伤害)
  挨打方.气血 = math.max(0, (挨打方.气血 or 0) - 伤害)
  local 结果 = {
    挨打方列表 = {
      {
        挨打方 = 挨打方序号,
        伤害 = 伤害,
        类型 = 伤害类型 or 1,
        死亡 = 取单机战斗死亡编号(挨打方)
      }
    }
  }
  local 梅花三弄 = 取单机内丹效果(攻击方, "梅花三弄")
  if type(梅花三弄) == "table" and (挨打方.气血 or 0) > 0 and math.random(1, 100) <= (tonumber(梅花三弄.几率 or 0) or 0) then
    local 次数 = math.max(2, math.floor(tonumber(梅花三弄.次数 or 2) or 2))
    for i = 2, 次数 do
      if (挨打方.气血 or 0) <= 0 then
        break
      end
      local 连击伤害 = math.max(1, math.floor(伤害 * (tonumber(梅花三弄.系数 or 50) or 50) * 0.01))
      挨打方.气血 = math.max(0, (挨打方.气血 or 0) - 连击伤害)
      结果.挨打方列表[#结果.挨打方列表 + 1] = {
        挨打方 = 挨打方序号,
        伤害 = 连击伤害,
        类型 = 伤害类型 or 1,
        死亡 = 取单机战斗死亡编号(挨打方)
      }
    end
  end
  local 复活流程 = 尝试单机被动复活(战斗, 挨打方序号)
  if type(复活流程) == "table" then
    if #结果.挨打方列表 > 0 then
      结果.挨打方列表[#结果.挨打方列表].死亡 = 2
    end
    结果.复活流程组 = {复活流程}
  end
  return 结果
end

local function 应用单机震慑结果(战斗, 攻击方序号, 首目标序号, 技能名称)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 配置 = 取单机法术配置(技能名称)
  if type(单位组) ~= "table" or type(攻击方) ~= "table" or type(配置) ~= "table" or 配置.类别 ~= "震慑" then
    return nil
  end
  if (攻击方.气血 or 0) <= 0 then
    return nil
  end
  local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
  local 目标列表 = 取单机战斗多目标序号(战斗, 目标队伍, 首目标序号, 配置.目标数 or 1, 目标队伍 == 1 and "角色" or nil)
  if #目标列表 <= 0 then
    return nil
  end
  local 攻击方等级 = tonumber(type(攻击方.数据) == "table" and 攻击方.数据.等级 or 0) or 0
  local 结果 = {挨打方列表 = {}}
  for i = 1, #目标列表 do
    local 目标序号 = 目标列表[i]
    local 挨打方 = 单位组[目标序号]
    if type(挨打方) == "table" and 挨打方.离场 ~= true and (挨打方.气血 or 0) > 0 then
      local 震慑比例 = tonumber(计算单机震慑比例(攻击方, 挨打方, 技能名称) or 0) or 0
      local 当前气血 = tonumber(挨打方.气血 or 0) or 0
      local 当前魔法 = tonumber(挨打方.魔法 or 0) or 0
      local 气血伤害 = 0
      if 当前气血 > 1 and 震慑比例 > 0 then
        气血伤害 = math.floor(当前气血 * 震慑比例 * 0.01) + math.floor(攻击方等级 * 3)
        气血伤害 = math.max(0, math.min(math.max(0, 当前气血 - 1), 气血伤害))
      end
      local 魔法伤害 = 计算单机震慑掉蓝值(攻击方, 挨打方, 技能名称) or 0
      魔法伤害 = math.max(0, math.min(当前魔法, math.floor(tonumber(魔法伤害 or 0) or 0)))
      if 气血伤害 > 0 then
        挨打方.气血 = math.max(1, 当前气血 - 气血伤害)
      end
      if 魔法伤害 > 0 then
        挨打方.魔法 = math.max(0, 当前魔法 - 魔法伤害)
      end
      if 气血伤害 > 0 or 魔法伤害 > 0 then
        结果.挨打方列表[#结果.挨打方列表 + 1] = {
          挨打方 = 目标序号,
          伤害 = 气血伤害,
          魔法伤害 = 魔法伤害,
          类型 = 1,
          死亡 = 0
        }
      end
    end
  end
  if #结果.挨打方列表 <= 0 then
    return nil
  end
  return 结果
end

local function 应用单机主动内丹结果(战斗, 攻击方序号, 挨打方序号, 技能名称, 消耗值)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 挨打方 = type(单位组) == "table" and 单位组[挨打方序号] or nil
  if type(攻击方) ~= "table" or type(挨打方) ~= "table" or (攻击方.气血 or 0) <= 0 or (挨打方.气血 or 0) <= 0 then
    return nil
  end
  local 配置 = 取单机法术配置(技能名称)
  if type(配置) ~= "table" or 配置.类别 ~= "内丹主动" then
    return nil
  end
  local 伤害 = 计算单机主动内丹伤害(攻击方, 挨打方, 技能名称, 消耗值)
  if type(伤害) ~= "number" then
    return nil
  end
  if 配置.结算类型 == "魔法" then
    挨打方.魔法 = math.max(0, (挨打方.魔法 or 0) - 伤害)
    return {
      挨打方 = 挨打方序号,
      伤害 = 伤害,
      掉蓝 = 伤害,
      扣蓝模式 = true,
      死亡 = 0
    }
  end
  挨打方.气血 = math.max(0, (挨打方.气血 or 0) - 伤害)
  local 结果 = {
    挨打方 = 挨打方序号,
    伤害 = 伤害,
    死亡 = 取单机战斗死亡编号(挨打方)
  }
  local 复活流程 = 尝试单机被动复活(战斗, 挨打方序号)
  if type(复活流程) == "table" then
    结果.死亡 = 2
    结果.复活流程组 = {复活流程}
  end
  return 结果
end

local function 计算单机恢复数值(攻击方, 挨打方, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  if type(配置) ~= "table" or 配置.类别 ~= "恢复" then
    return nil
  end
  local 灵力 = tonumber(type(攻击方) == "table" and ((攻击方.数据 and 攻击方.数据.灵力) or 攻击方.灵力) or 0) or 0
  local 等级 = tonumber(type(攻击方) == "table" and ((攻击方.数据 and 攻击方.数据.等级) or 0) or 0) or 0
  local 熟练度 = 取单机法术熟练度(攻击方, 技能名称)
  local 系数 = tonumber(配置.系数 or 1) or 1
  local 气血恢复 = 0
  local 魔法恢复 = 0
  local 复活 = false
  if (挨打方.气血 or 0) <= 0 then
    if 配置.可复活 ~= true then
      return 0, 0, false
    end
    复活 = true
    local 最大气血 = math.max(1, tonumber(挨打方.最大气血 or 0) or 0)
    local 最大魔法 = math.max(0, tonumber(挨打方.最大魔法 or 0) or 0)
    local 基础气血 = 30 + math.floor(等级 * 1.0) + math.floor(灵力 * 0.70) + math.floor(熟练度 * 0.18)
    local 复活系数 = tonumber(配置.复活系数 or 系数) or 系数
    气血恢复 = math.max(math.floor(最大气血 * 0.22), math.floor(基础气血 * 复活系数))
    气血恢复 = math.min(最大气血, math.max(1, 气血恢复))
    if 配置.恢复类型 == "双加" or tonumber(配置.复活蓝系数 or 0) > 0 then
      local 基础魔法 = 18 + math.floor(等级 * 0.55) + math.floor(灵力 * 0.40) + math.floor(熟练度 * 0.10)
      local 复活蓝系数 = tonumber(配置.复活蓝系数 or 0.18) or 0.18
      魔法恢复 = math.max(math.floor(最大魔法 * 复活蓝系数), math.floor(基础魔法 * 复活蓝系数))
      魔法恢复 = math.min(最大魔法, math.max(0, 魔法恢复))
    end
    return 气血恢复, 魔法恢复, 复活
  end
  if 配置.恢复类型 == "气血" or 配置.恢复类型 == "双加" then
    local 缺口 = math.max(0, (挨打方.最大气血 or 0) - (挨打方.气血 or 0))
    if 缺口 > 0 then
      local 基础 = 35 + math.floor(等级 * 1.1) + math.floor(灵力 * 0.75) + math.floor(熟练度 * 0.16)
      气血恢复 = math.min(缺口, math.max(1, math.floor(基础 * 系数)))
    end
  end
  if 配置.恢复类型 == "魔法" or 配置.恢复类型 == "双加" then
    local 缺口 = math.max(0, (挨打方.最大魔法 or 0) - (挨打方.魔法 or 0))
    if 缺口 > 0 then
      local 基础 = 28 + math.floor(等级 * 0.9) + math.floor(灵力 * 0.55) + math.floor(熟练度 * 0.14)
      魔法恢复 = math.min(缺口, math.max(1, math.floor(基础 * 系数)))
    end
  end
  return 气血恢复, 魔法恢复, 复活
end

local function 应用单机恢复结果(战斗, 攻击方序号, 挨打方序号, 技能名称)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 挨打方 = type(单位组) == "table" and 单位组[挨打方序号] or nil
  local 配置 = 取单机法术配置(技能名称)
  if type(攻击方) ~= "table" or type(挨打方) ~= "table" or type(配置) ~= "table" or 配置.类别 ~= "恢复" then
    return nil
  end
  if (攻击方.气血 or 0) <= 0 then
    return nil
  end
  if (挨打方.气血 or 0) <= 0 and 配置.可复活 ~= true then
    return nil
  end
  local 恢复气血, 恢复魔法, 复活 = 计算单机恢复数值(攻击方, 挨打方, 技能名称)
  if (恢复气血 or 0) <= 0 and (恢复魔法 or 0) <= 0 then
    return {
      挨打方 = 挨打方序号,
      特效 = 配置.特效 or "加血",
      恢复气血 = 0,
      恢复魔法 = 挨打方.魔法 or 0,
      复活 = 复活 == true or nil
    }
  end
  if 复活 == true then
    挨打方.气血 = math.min(挨打方.最大气血 or 恢复气血 or 0, math.max(1, 恢复气血 or 1))
    挨打方.魔法 = math.min(挨打方.最大魔法 or 恢复魔法 or 0, math.max(0, 恢复魔法 or 0))
  elseif (恢复气血 or 0) > 0 then
    挨打方.气血 = math.min(挨打方.最大气血 or 挨打方.气血 or 0, (挨打方.气血 or 0) + 恢复气血)
  end
  if 复活 ~= true and (恢复魔法 or 0) > 0 then
    挨打方.魔法 = math.min(挨打方.最大魔法 or 挨打方.魔法 or 0, (挨打方.魔法 or 0) + 恢复魔法)
  end
  return {
    挨打方 = 挨打方序号,
    特效 = 配置.特效 or "加血",
    恢复气血 = 恢复气血 or 0,
    恢复魔法 = 挨打方.魔法 or 0,
    复活 = 复活 == true or nil,
    解除异常 = 复活 == true or nil
  }
end

local function 应用单机群体恢复结果(战斗, 攻击方序号, 首目标序号, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  if type(配置) ~= "table" or 配置.类别 ~= "恢复" or type(攻击方) ~= "table" then
    return nil
  end
  local 目标列表 = 取单机恢复多目标序号(战斗, 攻击方.队伍 or 1, 首目标序号, 配置.目标数 or 1, 配置.可复活 == true)
  local 结果 = {挨打方列表 = {}}
  for i = 1, #目标列表 do
    local 单体结果 = 应用单机恢复结果(战斗, 攻击方序号, 目标列表[i], 技能名称)
    if type(单体结果) == "table" then
      结果.挨打方列表[#结果.挨打方列表 + 1] = 单体结果
    end
  end
  if #结果.挨打方列表 <= 0 then
    return nil
  end
  return 结果
end

local function 应用单机状态结果(战斗, 攻击方序号, 挨打方序号, 技能名称)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 挨打方 = type(单位组) == "table" and 单位组[挨打方序号] or nil
  local 配置 = 取单机法术配置(技能名称)
  if type(攻击方) ~= "table" or type(挨打方) ~= "table" or type(配置) ~= "table" or 配置.类别 ~= "状态" then
    return nil
  end
  if (攻击方.气血 or 0) <= 0 or (挨打方.气血 or 0) <= 0 or 攻击方.队伍 == 挨打方.队伍 then
    return nil
  end
  local 状态名称 = tostring(配置.状态 or 配置.特效 or 技能名称)
  local 命中率 = tonumber(计算单机状态命中率(攻击方, 挨打方, 技能名称) or 0) or 0
  if math.random(1, 100) > 命中率 then
    return {
      挨打方 = 挨打方序号,
      特效 = 配置.特效 or 状态名称,
      躲避 = true
    }
  end
  挨打方.法术状态 = type(挨打方.法术状态) == "table" and 挨打方.法术状态 or {}
  local 状态 = {
    名称 = 状态名称,
    回合 = math.max(1, math.floor(tonumber(配置.回合 or 2) or 2)),
    跳过结算 = true,
    技能名称 = 技能名称,
    来源编号 = 攻击方序号
  }
  if 状态名称 == "中毒" then
    local 灵力 = tonumber(type(攻击方.数据) == "table" and 攻击方.数据.灵力 or 攻击方.灵力 or 0) or 0
    local 毒伤 = math.floor((挨打方.最大气血 or 0) * (tonumber(配置.伤害系数 or 0.08) or 0.08)) + math.floor(灵力 * 0.15)
    状态.伤害 = math.max(8, math.min(math.max(8, math.floor((挨打方.最大气血 or 0) * 0.18)), 毒伤))
  end
  挨打方.法术状态[状态名称] = 状态
  return {
    挨打方 = 挨打方序号,
    添加状态 = 状态名称,
    特效 = 配置.特效 or 状态名称
  }
end

local function 应用单机群体状态结果(战斗, 攻击方序号, 首目标序号, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  if type(配置) ~= "table" or 配置.类别 ~= "状态" or type(攻击方) ~= "table" then
    return nil
  end
  local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
  local 目标列表 = 取单机战斗多目标序号(战斗, 目标队伍, 首目标序号, 配置.目标数 or 1, 目标队伍 == 1 and "角色" or nil)
  local 结果 = {挨打方列表 = {}}
  for i = 1, #目标列表 do
    local 单体结果 = 应用单机状态结果(战斗, 攻击方序号, 目标列表[i], 技能名称)
    if type(单体结果) == "table" then
      结果.挨打方列表[#结果.挨打方列表 + 1] = 单体结果
    end
  end
  if #结果.挨打方列表 <= 0 then
    return nil
  end
  return 结果
end

local function 应用单机增益结果(战斗, 攻击方序号, 首目标序号, 技能名称)
  local 配置 = 取单机法术配置(技能名称)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  if type(配置) ~= "table" or 配置.类别 ~= "增益" or type(攻击方) ~= "table" then
    return nil
  end
  local 目标列表 = 取单机恢复多目标序号(战斗, 攻击方.队伍 or 1, 首目标序号, 配置.目标数 or 1, false)
  local 结果 = {挨打方列表 = {}}
  for i = 1, #目标列表 do
    local 目标序号 = 目标列表[i]
    local 挨打方 = 单位组[目标序号]
    if type(挨打方) == "table" and 挨打方.离场 ~= true and (挨打方.气血 or 0) > 0 then
      挨打方.法术状态 = type(挨打方.法术状态) == "table" and 挨打方.法术状态 or {}
      挨打方.法术状态[配置.状态] = {
        名称 = 配置.状态,
        回合 = math.max(1, math.floor(tonumber(配置.回合 or 3) or 3)),
        跳过结算 = true,
        技能名称 = 技能名称,
        来源编号 = 攻击方序号
      }
      结果.挨打方列表[#结果.挨打方列表 + 1] = {
        挨打方 = 目标序号,
        添加状态 = 配置.状态,
        特效 = 配置.特效 or 配置.状态
      }
    end
  end
  if #结果.挨打方列表 <= 0 then
    return nil
  end
  return 结果
end

local function 单机指令是否解除隐身(指令)
  if type(指令) ~= "table" then
    return false
  end
  if 指令.类型 == "防御" or 指令.类型 == "逃跑" then
    return false
  end
  if 指令.类型 == "法术" then
    local 配置 = 取单机法术配置(指令.参数)
    if type(配置) == "table" and 配置.类别 == "增益" and tostring(配置.状态 or "") == "隐身" then
      return false
    end
  end
  return true
end

local function 结算单机回合状态(战斗)
  local 流程组 = {}
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  if type(单位组) ~= "table" then
    return 流程组
  end
  for i = 1, #单位组 do
    local 单位 = 单位组[i]
    if type(单位) == "table" and type(单位.法术状态) == "table" then
      local 待移除 = {}
      local 最后状态伤害流程 = nil
      for 状态名称, 状态 in pairs(单位.法术状态) do
        if type(状态) == "table" then
          if 状态.跳过结算 == true then
            状态.跳过结算 = false
          else
            if 状态名称 == "中毒" and 单位.离场 ~= true and (单位.气血 or 0) > 0 then
              local 伤害 = math.max(1, math.floor(tonumber(状态.伤害 or 0) or 0))
              if 伤害 > 0 then
                单位.气血 = math.max(0, (单位.气血 or 0) - 伤害)
                local 流程 = 创建单机状态伤害流程(i, 状态名称, 伤害, 取单机战斗死亡编号(单位))
                if 流程 ~= nil then
                  流程组[#流程组 + 1] = 流程
                  最后状态伤害流程 = 流程
                end
              end
            end
            状态.回合 = (tonumber(状态.回合 or 0) or 0) - 1
            if 状态.回合 <= 0 or (单位.气血 or 0) <= 0 then
              待移除[#待移除 + 1] = 状态名称
            end
          end
        else
          待移除[#待移除 + 1] = 状态名称
        end
      end
      local 复活流程 = 尝试单机被动复活(战斗, i)
      if type(复活流程) == "table" then
        if type(最后状态伤害流程) == "table" and type(最后状态伤害流程.挨打方) == "table" and type(最后状态伤害流程.挨打方[1]) == "table" then
          最后状态伤害流程.挨打方[1].死亡 = 2
        end
        流程组[#流程组 + 1] = 复活流程
      end
      for n = 1, #待移除 do
        local 状态名称 = 待移除[n]
        单位.法术状态[状态名称] = nil
        if (单位.气血 or 0) > 0 then
          local 流程 = 创建单机状态移除流程(i, 状态名称)
          if 流程 ~= nil then
            流程组[#流程组 + 1] = 流程
          end
        end
      end
    end
  end
  return 流程组
end

local function 应用单机道具恢复结果(战斗, 攻击方序号, 挨打方序号, 道具)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 挨打方 = type(单位组) == "table" and 单位组[挨打方序号] or nil
  local 配置 = 取单机战斗道具配置(道具)
  if type(攻击方) ~= "table" or type(挨打方) ~= "table" or type(配置) ~= "table" then
    return nil
  end
  if (攻击方.气血 or 0) <= 0 or (挨打方.气血 or 0) <= 0 then
    return nil
  end
  local 恢复气血 = 0
  local 恢复魔法 = 0
  if 配置.恢复类型 == "气血" or 配置.恢复类型 == "双加" then
    local 缺口 = math.max(0, (挨打方.最大气血 or 0) - (挨打方.气血 or 0))
    local 数值 = tonumber(配置.数值 or 配置.气血 or 0) or 0
    if 缺口 > 0 and 数值 > 0 then
      恢复气血 = math.min(缺口, 数值)
      挨打方.气血 = math.min(挨打方.最大气血 or 挨打方.气血 or 0, (挨打方.气血 or 0) + 恢复气血)
    end
  end
  if 配置.恢复类型 == "魔法" or 配置.恢复类型 == "双加" then
    local 缺口 = math.max(0, (挨打方.最大魔法 or 0) - (挨打方.魔法 or 0))
    local 数值 = tonumber(配置.数值 or 配置.魔法 or 0) or 0
    if 缺口 > 0 and 数值 > 0 then
      恢复魔法 = math.min(缺口, 数值)
      挨打方.魔法 = math.min(挨打方.最大魔法 or 挨打方.魔法 or 0, (挨打方.魔法 or 0) + 恢复魔法)
    end
  end
  return {
    挨打方 = 挨打方序号,
    特效 = 配置.特效 or "加血",
    恢复气血 = 恢复气血 or 0,
    恢复魔法 = 挨打方.魔法 or 0,
    解除异常 = 复活 == true or nil
  }
end

local function 添加单机召唤单位(战斗, 角色, 主人序号, 宝宝索引)
  if type(战斗) ~= "table" or type(角色) ~= "table" then
    return nil, nil, nil, "状态无效"
  end
  local 主人单位 = type(战斗.单位组) == "table" and 战斗.单位组[主人序号] or nil
  if type(主人单位) ~= "table" or (主人单位.气血 or 0) <= 0 then
    return nil, nil, nil, "人物无法召唤"
  end
  local 索引 = tonumber(宝宝索引 or 0) or 0
  if 索引 <= 0 or type(角色.宝宝列表) ~= "table" or type(角色.宝宝列表[索引]) ~= "table" then
    return nil, nil, nil, "召唤兽不存在"
  end
  if type(战斗.已召唤宝宝) == "table" then
    for i = 1, #战斗.已召唤宝宝 do
      if 战斗.已召唤宝宝[i] == 索引 then
        return nil, nil, nil, "该召唤兽已参战"
      end
    end
  end
  local 当前召唤兽序号 = 取单机战斗当前召唤兽序号(战斗, 主人序号)
  local 战斗数据 = 创建召唤兽战斗数据(角色, 索引)
  if type(战斗数据) ~= "table" or (tonumber(战斗数据.气血 or 0) or 0) <= 0 then
    return nil, nil, nil, "召唤兽气血不足"
  end
  local 新序号 = 当前召唤兽序号 or (#战斗.单位组 + 1)
  local 流程类型 = 当前召唤兽序号 ~= nil and "换宠" or "召唤"
  战斗数据.队伍 = 主人单位.队伍
  战斗数据.位置 = 2
  if 当前召唤兽序号 ~= nil then
    local 旧单位 = 战斗.单位组[当前召唤兽序号]
    if type(旧单位) == "table" and type(角色.宝宝列表[旧单位.来源索引]) == "table" then
      角色.宝宝列表[旧单位.来源索引].气血 = 旧单位.气血
      角色.宝宝列表[旧单位.来源索引].魔法 = 旧单位.魔法
      角色.宝宝列表[旧单位.来源索引].技能冷却 = 过滤单机技能冷却(旧单位.技能冷却)
    end
  end
  战斗.单位组[新序号] = 创建单机单位状态(战斗数据, {
    编号 = 新序号,
    队伍 = 主人单位.队伍,
    位置 = 2,
    来源 = "召唤兽",
    来源索引 = 索引,
    主人序号 = 主人序号
  })
  战斗.已召唤宝宝 = type(战斗.已召唤宝宝) == "table" and 战斗.已召唤宝宝 or {}
  战斗.已召唤宝宝[#战斗.已召唤宝宝 + 1] = 索引
  角色.参战宝宝 = 深拷贝数据(角色.宝宝列表[索引])
  return 新序号, 战斗数据, 流程类型, nil
end

local function 单机召还当前召唤兽(战斗, 主人序号)
  local 召唤兽序号 = 取单机战斗当前召唤兽序号(战斗, 主人序号)
  local 单位 = type(战斗) == "table" and type(战斗.单位组) == "table" and 战斗.单位组[召唤兽序号] or nil
  if type(单位) ~= "table" then
    return nil
  end
  单位.离场 = true
  单位.防御中 = false
  return 召唤兽序号
end

应用单机物理结果 = function(战斗, 行动顺序, 攻击方序号, 挨打方序号, 命令类型)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 挨打方 = type(单位组) == "table" and 单位组[挨打方序号] or nil
  if type(攻击方) ~= "table" or type(挨打方) ~= "table" then
    return nil
 end
  local 保护者序号 = nil
  if 命令类型 == "攻击" then
    保护者序号 = 取单机战斗保护者序号(战斗, 行动顺序, 挨打方序号, 攻击方序号)
  end
  if 保护者序号 == nil then
    return 应用单机伤害结果(战斗, 攻击方序号, 挨打方序号, 命令类型)
  end
  local 保护者 = 单位组[保护者序号]
  if type(保护者) ~= "table" or (保护者.气血 or 0) <= 0 then
    return 应用单机伤害结果(战斗, 攻击方序号, 挨打方序号, 命令类型)
  end
  local 总伤害 = 计算单机普攻伤害(攻击方, 挨打方)
  local 保护伤害 = math.max(1, math.floor(总伤害 * 0.7))
  local 目标伤害 = math.max(0, 总伤害 - 保护伤害)
  if 挨打方.防御中 == true then
    目标伤害 = math.max(0, math.floor(目标伤害 * 0.55))
  end
  if 保护者.防御中 == true then
    保护伤害 = math.max(1, math.floor(保护伤害 * 0.55))
  end
  挨打方.气血 = math.max(0, (挨打方.气血 or 0) - 目标伤害)
  保护者.气血 = math.max(0, (保护者.气血 or 0) - 保护伤害)
  return {
    挨打方列表 = {
      {
        挨打方 = 挨打方序号,
        伤害 = 目标伤害,
        伤害类型 = 1,
        死亡 = 取单机战斗死亡编号(挨打方)
      },
      {
        挨打方 = 保护者序号,
        伤害 = 保护伤害,
        伤害类型 = 1,
        死亡 = 取单机战斗死亡编号(保护者)
      }
    },
    保护数据 = {
      编号 = 保护者序号,
      伤害 = 保护伤害,
      被保护编号 = 挨打方序号
    }
  }
end

local function 构造单机捕捉召唤兽(目标单位)
  if type(目标单位) ~= "table" then
    return nil
  end
  local 模型 = tostring(目标单位.模型 or "蝴蝶仙子")
  local 名称 = tostring(目标单位.名称 or 模型)
  return {
    名称 = 名称,
    模型 = 模型,
    认证码 = tonumber(tostring(os.time()) .. tostring(math.random(1000, 9999))) or math.random(100000, 999999),
    忠诚度 = 100,
    亲密度 = 0,
    技能 = {},
    内丹 = {},
    龙之骨 = {次数 = 0, 初血 = 0, 初法 = 0, 初攻 = 0, 初敏 = 0},
    等级 = math.max(1, tonumber((目标单位.数据 and 目标单位.数据.等级) or 1) or 1),
    最大等级 = 120,
    转生 = 0,
    气血 = math.max(80, tonumber(目标单位.最大气血 or 120) or 120),
    最大气血 = math.max(80, tonumber(目标单位.最大气血 or 120) or 120),
    魔法 = math.max(40, tonumber(目标单位.最大魔法 or 80) or 80),
    最大魔法 = math.max(40, tonumber(目标单位.最大魔法 or 80) or 80),
    攻击 = math.max(18, tonumber(目标单位.攻击 or 24) or 24),
    伤害 = math.max(18, tonumber(目标单位.攻击 or 24) or 24),
    防御 = math.max(8, tonumber(目标单位.防御 or 8) or 8),
    速度 = math.max(8, tonumber(目标单位.速度 or 8) or 8),
    灵性 = 0,
    根骨 = 0,
    力量 = 0,
    敏捷 = 0
  }
end

local function 执行单机捕捉(战斗, 角色, 攻击方序号, 目标序号)
  local 单位组 = type(战斗) == "table" and 战斗.单位组 or nil
  local 攻击方 = type(单位组) == "table" and 单位组[攻击方序号] or nil
  local 挨打方 = type(单位组) == "table" and 单位组[目标序号] or nil
  if type(攻击方) ~= "table" or type(挨打方) ~= "table" then
    return nil, nil, "目标无效"
  elseif 战斗.类型 ~= "地图遇怪" then
    return nil, nil, "当前战斗不可捕捉"
  elseif type(角色.宝宝列表) == "table" and #角色.宝宝列表 >= 18 then
    return nil, nil, "召唤兽已满"
  elseif 挨打方.队伍 == 攻击方.队伍 or 挨打方.来源 ~= "敌方" or (挨打方.气血 or 0) <= 0 then
    return nil, nil, "目标无法捕捉"
  end
  local 流程 = {
    流程 = 300,
    攻击方 = 攻击方序号,
    挨打方 = {{挨打方 = 目标序号}},
    名称 = 挨打方.名称 or 挨打方.模型 or "未知召唤兽"
  }
  local 成功 = math.random(1, 100) <= 70
  流程.捕捉成功 = 成功
  if 成功 then
    local 新宝宝 = 构造单机捕捉召唤兽(挨打方)
    if type(新宝宝) ~= "table" then
      流程.捕捉成功 = false
      return 流程, nil, "捕捉生成失败"
    end
    角色.宝宝列表 = type(角色.宝宝列表) == "table" and 角色.宝宝列表 or {}
    角色.宝宝列表[#角色.宝宝列表 + 1] = 新宝宝
    挨打方.气血 = 0
    挨打方.离场 = true
    return 流程, 新宝宝, nil
  end
  return 流程, nil, nil
end

local function 同步单机战斗结果到角色(战斗, 角色)
  if type(战斗) ~= "table" or type(角色) ~= "table" then
    return
  end
  local 单位组 = 战斗.单位组
  if type(单位组) ~= "table" then
    return
  end
  for i = 1, #单位组 do
    local 单位 = 单位组[i]
    if type(单位) == "table" then
      if 单位.来源 == "角色" then
        角色.气血 = 单位.气血
        角色.魔法 = 单位.魔法
      elseif 单位.来源 == "召唤兽" then
        if type(角色.宝宝列表) == "table" and type(角色.宝宝列表[单位.来源索引]) == "table" then
          角色.宝宝列表[单位.来源索引].气血 = 单位.气血
          角色.宝宝列表[单位.来源索引].魔法 = 单位.魔法
          if type(角色.参战宝宝) == "table"
            and 角色.宝宝列表[单位.来源索引].认证码 ~= nil
            and 角色.参战宝宝.认证码 == 角色.宝宝列表[单位.来源索引].认证码 then
            角色.参战宝宝.气血 = 单位.气血
            角色.参战宝宝.魔法 = 单位.魔法
          end
        elseif type(角色.宝宝列表) == "table" and type(角色.宝宝列表[1]) == "table" then
          角色.宝宝列表[1].气血 = 单位.气血
          角色.宝宝列表[1].魔法 = 单位.魔法
          if type(角色.参战宝宝) == "table" then
            角色.参战宝宝.气血 = 单位.气血
            角色.参战宝宝.魔法 = 单位.魔法
          end
        end
      end
    end
  end
end

local function 创建单机命令回合回包(战斗)
  local 可操作单位 = 取单机战斗当前命令单位序号(战斗)
  if #可操作单位 == 0 then
    return {}
  end
  return {
    {序号 = 5503, 内容 = 可操作单位}
  }
end

local function 创建单机战斗上下文(角色, 敌方战斗数据, 基础数据)
  if type(角色) ~= "table" or type(敌方战斗数据) ~= "table" then
    return nil
  end
  local 上下文 = 深拷贝数据(基础数据 or {})
  local 单位组 = {}
  local 初始召唤兽索引 = 取角色参战召唤兽索引(角色)
  local 人物战斗数据 = 创建角色战斗数据(角色)
  单位组[#单位组 + 1] = 创建单机单位状态(人物战斗数据, {
    编号 = #单位组 + 1,
    来源 = "角色",
    攻击 = 角色.伤害 or 45,
    防御 = 角色.防御 or 10,
    速度 = 角色.速度 or 10
  })
  local 参战召唤兽战斗数据 = 创建召唤兽战斗数据(角色, 初始召唤兽索引)
  if type(参战召唤兽战斗数据) == "table" then
    单位组[#单位组 + 1] = 创建单机单位状态(参战召唤兽战斗数据, {
      编号 = #单位组 + 1,
      来源 = "召唤兽",
      来源索引 = 初始召唤兽索引 or 1,
      主人序号 = 1,
      攻击 = (角色.参战宝宝 and 角色.参战宝宝.攻击) or (角色.宝宝列表 and 角色.宝宝列表[1] and 角色.宝宝列表[1].攻击) or 35,
      防御 = (角色.参战宝宝 and 角色.参战宝宝.防御) or (角色.宝宝列表 and 角色.宝宝列表[1] and 角色.宝宝列表[1].防御) or 8,
      速度 = (角色.参战宝宝 and 角色.参战宝宝.速度) or (角色.宝宝列表 and 角色.宝宝列表[1] and 角色.宝宝列表[1].速度) or 8
    })
  end
  local 敌方列表 = 敌方战斗数据.名称 ~= nil and {敌方战斗数据} or 敌方战斗数据
  for i = 1, #敌方列表 do
    local 敌方单位 = 敌方列表[i]
    if type(敌方单位) == "table" then
      单位组[#单位组 + 1] = 创建单机单位状态(敌方单位, {
        编号 = #单位组 + 1,
        来源 = "敌方",
        位置 = i,
        攻击 = math.max(25, math.floor((敌方单位.气血 or 120) * 0.22)),
        防御 = math.max(8, math.floor((敌方单位.气血 or 120) * 0.06)),
        速度 = math.max(10, 14 - i)
      })
    end
  end
  上下文.单位组 = 单位组
  上下文.回合数 = 0
  上下文.当前命令单位 = 取单机战斗命令单位序号(上下文, 1)
  上下文.行动顺序 = {}
  上下文.最近流程 = {}
  上下文.待处理结果 = nil
  上下文.已召唤宝宝 = 初始召唤兽索引 ~= nil and {初始召唤兽索引} or {}
  return 上下文
end

local function 初始化单机任务(角色数据)
  if 角色数据.单机任务 == nil then
    角色数据.单机任务 = {阶段 = 1}
  elseif 角色数据.单机任务.阶段 == nil then
    角色数据.单机任务.阶段 = 1
  end
end

local function 取单机任务内容(角色数据)
  初始化单机任务(角色数据)
  local 阶段 = 角色数据.单机任务.阶段
  local 当前任务 = {"单机新手引导", "先在东海渔村熟悉一下环境。", "和渔村村长聊聊，确认周围有哪些可互动 NPC。", 0, 9997}
  local 追踪 = {"单机新手引导", "和渔村村长聊聊", 0, 0, nil}
  if 阶段 == 2 then
    当前任务 = {"单机新手引导", "渔村村长建议你多在附近转转。", "去找渔夫聊聊，熟悉东海渔村的传送。", 0, 9997}
    追踪 = {"单机新手引导", "去找渔夫聊聊", 0, 0, nil}
  elseif 阶段 == 3 then
    当前任务 = {"单机新手引导", "你已经知道渔村的路了。", "去找江湖郎中试试基础恢复功能。", 0, 9997}
    追踪 = {"单机新手引导", "去找江湖郎中恢复状态", 0, 0, nil}
  elseif 阶段 == 4 then
    当前任务 = {"单机新手引导", "江湖郎中已经把你的状态恢复好了。", "如果愿意，可以给乞丐100两银子试试本地扣款与刷新。", 0, 9997}
    追踪 = {"单机新手引导", "给乞丐100两银子", 0, 0, nil}
  elseif 阶段 == 5 then
    当前任务 = {"单机新手引导", "东海渔村的基础交互已经体验过一遍。", "继续和渔村里的 NPC 聊聊，熟悉基础买卖和传送。", 0, 9997}
    追踪 = {"单机新手引导", "熟悉渔村基础交互", 0, 0, nil}
  elseif 阶段 >= 6 then
    当前任务 = {"单机新手引导", "渔村基础流程已经完成。", "继续自由探索渔村、商店和恢复功能。", 0, 9997}
    追踪 = {"单机新手引导", "自由探索渔村", 0, 0, nil}
  end
  return {当前任务}, 追踪
end

local function 生成任务刷新回包(角色数据)
  local 任务数据, 追踪数据 = 取单机任务内容(角色数据)
  return {
    {序号 = 40, 内容 = 任务数据},
    {序号 = 46, 内容 = 追踪数据}
  }
end

function 本地战斗服务:初始化(状态, 存档)
  self.状态 = 状态
  self.存档 = 存档
end

function 本地战斗服务:创建战斗异常恢复回包(原因)
  local 回包 = {}
  local 战斗 = self.状态:取单机战斗()
  local 角色 = self.状态:取角色()
  local 提示文本 = "#Y/单机战斗状态异常：" .. tostring(原因 or "未知原因") .. "，已尝试恢复界面。"
  if type(战斗) == "table" then
    local 命令回包 = 创建单机命令回合回包(战斗)
    for i = 1, #命令回包 do
      回包[#回包 + 1] = 命令回包[i]
    end
  end
  if #回包 <= 0 then
    回包[#回包 + 1] = {序号 = 5505, 内容 = {}}
    if type(角色) == "table" then
      local 结束数据 = {
        {气血 = 角色.气血 or 0, 最大气血 = 角色.最大气血 or 0, 魔法 = 角色.魔法 or 0, 最大魔法 = 角色.最大魔法 or 0, 愤怒 = 角色.愤怒 or 0}
      }
      if type(角色.参战宝宝) == "table" then
        结束数据[2] = {
          气血 = 角色.参战宝宝.气血 or 0,
          最大气血 = 角色.参战宝宝.最大气血 or 0,
          魔法 = 角色.参战宝宝.魔法 or 0,
          最大魔法 = 角色.参战宝宝.最大魔法 or 0
        }
      end
      回包[#回包 + 1] = {序号 = 5506, 内容 = 结束数据}
    end
  end
  回包[#回包 + 1] = {序号 = 7, 内容 = 提示文本}
  return 回包
end

function 本地战斗服务:处理(序号, 内容)
  if 序号 == 5502 or 序号 == 5503 then
    记录单机战斗探针("battle_service 开始处理 序号=" .. tostring(序号) .. " 角色=" .. tostring(type(self.状态:取角色()) == "table") .. " 账号=" .. tostring(self.状态:取账号()) .. " 战斗=" .. tostring(type(self.状态:取单机战斗()) == "table"))
  end
  if type(self.状态:取角色()) ~= "table" then
    self.状态:清理单机战斗()
    return self:创建战斗异常恢复回包("缺少角色状态")
  end
  if type(self.状态:取账号()) ~= "string" then
    self.状态:清理单机战斗()
    return self:创建战斗异常恢复回包("缺少账号状态")
  end
  if type(self.状态:取单机战斗()) ~= "table" then
    self.状态:清理单机战斗()
    return self:创建战斗异常恢复回包("缺少战斗上下文")
  end
  if 序号 == 5501 or 序号 == 5507 then
    return {}
  elseif 序号 == 5508 then
    return self:处理防御提示(内容)
  elseif 序号 == 5503 then
    return self:处理继续战斗()
  elseif 序号 == 5504 then
    return self:处理打开道具()
  elseif 序号 == 5505 then
    return self:处理打开召唤()
  elseif 序号 == 5502 then
    local 成功, 结果 = pcall(function()
      return self:处理提交指令(内容)
    end)
    记录单机战斗探针("battle_service 处理5502完成 成功=" .. tostring(成功) .. " 结果类型=" .. tostring(type(结果)))
    if 成功 then
      return 结果
    end
    local 战斗 = self.状态:取单机战斗()
    local 回包 = {}
    if type(战斗) == "table" then
      回包 = 创建单机命令回合回包(战斗)
    end
    回包[#回包 + 1] = {序号 = 7, 内容 = "#Y/单机战斗指令处理失败：" .. tostring(结果)}
    return 回包
  elseif 序号 == 5510 then
    return self:处理打开召唤()
  elseif 序号 == 5522 then
    return self:处理查看人物属性()
  elseif 序号 == 5523 then
    return self:处理查看人物抗性()
  elseif 序号 == 5524 then
    return self:处理查看召唤兽属性()
  end
  self.状态:清理单机战斗()
  return {}
end

function 本地战斗服务:创建试炼战斗回包()
  local 角色 = self.状态:取角色()
  if type(角色) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  local 敌方队伍 = 创建试炼敌方队伍()
  local 战斗 = 创建单机战斗上下文(角色, 敌方队伍, {
    类型 = "索命鬼试炼",
    队伍id = 1,
    奖励经验 = 50,
    奖励银子 = 200,
    奖励道具 = {名称 = "黑山药", 总类 = 1, 分类 = 4, 子类 = 1, 可叠加 = true, 数量 = 1}
  })
  if type(战斗) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  self.状态:设置单机战斗(战斗)
  local 回包 = {}
  local 参战召唤兽 = 创建召唤兽战斗数据(角色)
  local 总数 = 1 + #敌方队伍
  if 参战召唤兽 ~= nil then
    总数 = 总数 + 1
  end
  回包[#回包 + 1] = {序号 = 5501, 内容 = {id = 1, 总数 = 总数, 音乐 = 1}}
  回包[#回包 + 1] = {序号 = 5502, 内容 = 创建角色战斗数据(角色)}
  if 参战召唤兽 ~= nil then
    回包[#回包 + 1] = {序号 = 5502, 内容 = 参战召唤兽}
  end
  for i = 1, #敌方队伍 do
    回包[#回包 + 1] = {序号 = 5502, 内容 = 敌方队伍[i]}
  end
  local 命令回包 = 创建单机命令回合回包(战斗)
  for i = 1, #命令回包 do
    回包[#回包 + 1] = 命令回包[i]
  end
  回包[#回包 + 1] = {序号 = 7, 内容 = "#Y/单机试炼战斗已开始，先完成这一版最小战斗闭环。"}
  return 回包
end

function 本地战斗服务:创建地图遇怪回包(地图编号)
  local 角色 = self.状态:取角色()
  local 配置 = 取地图遇怪配置(地图编号)
  if type(角色) ~= "table" or type(配置) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  local 敌方队伍 = 创建地图遇怪敌方队伍(配置)
  local 战斗 = 创建单机战斗上下文(角色, 敌方队伍, {
    类型 = "地图遇怪",
    地图编号 = 地图编号,
    队伍id = 1,
    奖励经验 = 配置.经验,
    奖励银子 = 配置.银子,
    奖励道具 = 配置.奖励道具
  })
  if type(战斗) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  self.状态:设置单机战斗(战斗)
  local 回包 = {}
  local 参战召唤兽 = 创建召唤兽战斗数据(角色)
  local 总数 = 1 + #敌方队伍
  if 参战召唤兽 ~= nil then
    总数 = 总数 + 1
  end
  回包[#回包 + 1] = {序号 = 5501, 内容 = {id = 1, 总数 = 总数, 音乐 = 1}}
  回包[#回包 + 1] = {序号 = 5502, 内容 = 创建角色战斗数据(角色)}
  if 参战召唤兽 ~= nil then
    回包[#回包 + 1] = {序号 = 5502, 内容 = 参战召唤兽}
  end
  for i = 1, #敌方队伍 do
    回包[#回包 + 1] = {序号 = 5502, 内容 = 敌方队伍[i]}
  end
  local 命令回包 = 创建单机命令回合回包(战斗)
  for i = 1, #命令回包 do
    回包[#回包 + 1] = 命令回包[i]
  end
  回包[#回包 + 1] = {序号 = 7, 内容 = "#Y/你在地图中遭遇了#R/" .. 配置.名称 .. "#Y/。"}
  return 回包
end

function 本地战斗服务:处理提交指令(内容)
  if type(self.状态:取角色()) ~= "table" or type(self.状态:取单机战斗()) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  内容 = 整理单机提交指令(内容)
  记录单机战斗探针("battle_service 整理后指令数=" .. tostring(type(内容) == "table" and #内容 or -1))
  if type(内容) ~= "table" or next(内容) == nil then
    return 创建单机命令回合回包(self.状态:取单机战斗())
  end
  local 战斗 = self.状态:取单机战斗()
  local 可操作单位 = 取单机战斗当前命令单位序号(战斗)
  if #可操作单位 <= 0 then
    战斗.待处理结果 = "失败"
    self.状态:设置单机战斗(战斗)
    return self:处理继续战斗()
  end
  清理单机回合状态(战斗)
  local 流程组 = {}
  local 额外回包 = {}
  local 降级指令类型 = {}
  local 有效指令 = false
  if 单机战斗存在双管齐下(战斗) and 战斗.双管齐下特效提示 ~= true then
    战斗.双管齐下特效提示 = true
    额外回包[#额外回包 + 1] = {序号 = 5521, 内容 = {}}
  end
  local 当前账号 = self.状态:取账号()
  local 角色 = self.状态:取角色()
  local 行动顺序 = 生成单机行动顺序(战斗, 内容)
  记录单机战斗探针("battle_service 生成行动顺序 数量=" .. tostring(#行动顺序))
  战斗.行动顺序 = 深拷贝数据(行动顺序)
  for i = 1, #行动顺序 do
    local 行动 = 行动顺序[i]
    local 攻击方序号 = tonumber(行动.编号 or 0) or 0
    local 指令 = type(行动.指令) == "table" and 行动.指令 or {}
    local 攻击方 = 战斗.单位组[攻击方序号]
    if type(攻击方) == "table" and 攻击方.离场 ~= true and (攻击方.气血 or 0) > 0 then
      有效指令 = true
      if 指令.降级提示 ~= nil then
        降级指令类型[指令.降级提示] = true
      end
      local 受控状态 = 取单机受控状态名称(攻击方)
      if 受控状态 ~= nil then
        if 攻击方.队伍 == 1 then
          额外回包[#额外回包 + 1] = {序号 = 7, 内容 = "#Y/" .. tostring(攻击方.名称 or "单位") .. "受到" .. 受控状态 .. "影响，本回合无法行动。"}
        end
      else
        if 取单机单位状态(攻击方, "混乱") ~= nil then
          local 混乱目标 = 取单机随机存活单位(战斗, 攻击方.队伍, 攻击方序号)
          if 混乱目标 == nil then
            混乱目标 = 取单机随机存活单位(战斗, 攻击方.队伍 == 1 and 2 or 1, 攻击方序号)
          end
          指令 = {类型 = "攻击", 目标 = 混乱目标 or 0, 参数 = "", 附加 = 0}
          if 攻击方.队伍 == 1 then
            额外回包[#额外回包 + 1] = {序号 = 7, 内容 = "#Y/" .. tostring(攻击方.名称 or "单位") .. "受到混乱影响，出手目标失控。"}
          end
        elseif 取单机单位状态(攻击方, "遗忘") ~= nil and 指令.类型 == "法术" then
          指令 = {类型 = "攻击", 目标 = tonumber(指令.目标 or 0) or 0, 参数 = "", 附加 = 0}
          if 攻击方.队伍 == 1 then
            额外回包[#额外回包 + 1] = {序号 = 7, 内容 = "#Y/" .. tostring(攻击方.名称 or "单位") .. "受到遗忘影响，无法施法。"}
          end
        end
      end
      if 单机单位处于隐身(攻击方) and 单机指令是否解除隐身(指令) then
        攻击方.法术状态["隐身"] = nil
        local 解除流程 = 创建单机状态移除流程(攻击方序号, "隐身")
        if 解除流程 ~= nil then
          流程组[#流程组 + 1] = 解除流程
        end
      end
      if 指令.类型 == "逃跑" and 攻击方.队伍 == 1 then
        return self:处理结束请求(true)
      elseif 指令.类型 == "防御" then
        攻击方.防御中 = true
      elseif 指令.类型 == "保护" then
        local 目标序号 = tonumber(指令.目标 or 0) or 0
        local 目标单位 = 战斗.单位组[目标序号]
        if type(目标单位) ~= "table"
          or 目标单位.队伍 ~= 攻击方.队伍
          or 目标单位.离场 == true
          or (目标单位.气血 or 0) <= 0
          or 目标序号 == 攻击方序号 then
          降级指令类型["保护"] = true
        else
          local 流程 = 创建单机保护流程(攻击方序号, 目标序号)
          if 流程 ~= nil then
            流程组[#流程组 + 1] = 流程
          else
            降级指令类型["保护"] = true
          end
        end
      elseif 指令.类型 == "捕捉" then
        if 攻击方.队伍 == 1 and 攻击方.来源 == "角色" then
          local 流程, 新宝宝, 失败原因 = 执行单机捕捉(战斗, 角色, 攻击方序号, tonumber(指令.目标) or 0)
          if 流程 ~= nil then
            流程组[#流程组 + 1] = 流程
            if type(新宝宝) == "table" then
              额外回包[#额外回包 + 1] = {序号 = 7, 内容 = "#Y/你成功捕捉到了#R/" .. tostring(新宝宝.名称 or 新宝宝.模型 or "召唤兽") .. "#Y/。"}
            end
          else
            降级指令类型["捕捉-" .. tostring(失败原因 or "失败")] = true
          end
        else
          降级指令类型["捕捉"] = true
        end
      elseif 指令.类型 == "召还" then
        if 攻击方.队伍 == 1 and 攻击方.来源 == "角色" then
          local 召还序号 = 单机召还当前召唤兽(战斗, 攻击方序号)
          local 流程 = 创建单机召还流程(攻击方序号, 召还序号)
          if 流程 ~= nil then
            流程组[#流程组 + 1] = 流程
          else
            降级指令类型["召还失败"] = true
          end
        else
          降级指令类型["召还"] = true
        end
      elseif 指令.类型 == "召唤" then
        if 攻击方.队伍 == 1 and 攻击方.来源 == "角色" then
          local 新序号, 战斗数据, 流程类型, 失败原因 = 添加单机召唤单位(战斗, 角色, 攻击方序号, 指令.目标)
          if 新序号 ~= nil and type(战斗数据) == "table" then
            local 流程 = nil
            if 流程类型 == "换宠" then
              流程 = 创建单机换宠流程(攻击方序号, 新序号, 攻击方.队伍, 战斗数据)
            else
              流程 = 创建单机召唤流程(攻击方序号, 新序号, 攻击方.队伍, 战斗数据)
            end
            if 流程 ~= nil then
              流程组[#流程组 + 1] = 流程
            end
          else
            降级指令类型["召唤-" .. tostring(失败原因 or "失败")] = true
          end
        else
          降级指令类型["召唤"] = true
        end
      elseif 指令.类型 == "道具" then
        local 道具格子 = tonumber(指令.参数 or 0) or 0
        local 道具列表 = type(self.存档) == "table" and self.存档:读取道具(当前账号, 角色.数字id) or {}
        local 道具 = 道具列表[道具格子]
        local 道具配置 = 取单机战斗道具配置(道具)
        if type(道具配置) ~= "table" then
          降级指令类型["道具"] = true
        else
          local 目标序号 = tonumber(指令.目标) or 0
          local 目标单位 = 战斗.单位组[目标序号]
          if type(目标单位) ~= "table" or 目标单位.队伍 ~= 攻击方.队伍 or 目标单位.离场 == true or (目标单位.气血 or 0) <= 0 then
            if 攻击方.队伍 == 1 then
              目标序号 = 取单机战斗首个存活单位(战斗, 1, "角色") or 取单机战斗首个存活单位(战斗, 1)
            else
              目标序号 = 取单机战斗首个存活单位(战斗, 2)
            end
          end
          local 扣减成功 = type(self.存档) == "table" and self.存档:扣减道具(当前账号, 角色.数字id, 道具格子, 1)
          if 扣减成功 ~= true then
            降级指令类型["道具扣减失败"] = true
          else
            local 结果 = 应用单机道具恢复结果(战斗, 攻击方序号, 目标序号, 道具)
            local 流程 = 创建单机道具恢复流程(攻击方序号, 道具.名称, 结果)
            if 流程 ~= nil then
              流程组[#流程组 + 1] = 流程
              local 包裹回包 = 取包裹回包(self.存档, 当前账号, 角色)
              for j = 1, #包裹回包 do
                额外回包[#额外回包 + 1] = 包裹回包[j]
              end
            else
              降级指令类型["道具效果"] = true
            end
          end
        end
      elseif 指令.类型 == "法术" then
        local 技能名称 = tostring(指令.参数 or "")
        local 技能配置 = 取单机法术配置(技能名称)
        if type(技能配置) ~= "table" then
          if 技能名称 ~= "" then
            降级指令类型["法术-" .. 技能名称] = true
          else
            降级指令类型["法术"] = true
          end
          local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
          local 目标序号 = 目标队伍 == 1 and (取单机战斗首个存活单位(战斗, 1, "角色") or 取单机战斗首个存活单位(战斗, 1)) or 取单机战斗首个存活单位(战斗, 2)
          local 物理流程组 = 创建单机物理流程组(战斗, 行动顺序, 攻击方序号, 目标序号, "攻击")
          for j = 1, #物理流程组 do
            流程组[#流程组 + 1] = 物理流程组[j]
          end
        else
          local 消耗类型 = "魔法"
          local 消耗 = nil
          local 当前资源 = 0
          local 双管齐下税 = 0
          if 单机战斗存在双管齐下(战斗) and 攻击方.来源 ~= "召唤兽" then
            双管齐下税 = 20000
          end
          if 技能配置.类别 == "内丹主动" then
            消耗类型, 消耗 = 计算单机主动内丹消耗(攻击方, 技能名称)
            当前资源 = tonumber(攻击方[消耗类型] or 0) or 0
          else
            消耗 = 计算单机法术消耗(攻击方, 技能名称)
            当前资源 = tonumber(攻击方.魔法 or 0) or 0
          end
          local 资源不足 = tonumber(消耗 or 0) <= 0
          if 资源不足 ~= true then
            if 消耗类型 == "气血" then
              if 当前资源 < (双管齐下税 + (消耗 or 0)) then
                资源不足 = true
              end
            else
              if 当前资源 < (消耗 or 0) or (攻击方.气血 or 0) < 双管齐下税 then
                资源不足 = true
              end
            end
          end
          if 资源不足 == true then
            if 双管齐下税 > 0 then
              降级指令类型["双管齐下-" .. 技能名称] = true
              if 攻击方.队伍 == 1 then
                额外回包[#额外回包 + 1] = {
                  序号 = 7,
                  内容 = "#Y/" .. tostring(攻击方.名称 or "单位") .. "受到#R/双管齐下#Y/影响，气血不足，无法施法。"
                }
              end
            else
              降级指令类型["法术缺蓝-" .. 技能名称] = true
            end
            local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
            local 目标序号 = 目标队伍 == 1 and (取单机战斗首个存活单位(战斗, 1, "角色") or 取单机战斗首个存活单位(战斗, 1)) or 取单机战斗首个存活单位(战斗, 2)
            local 物理流程组 = 创建单机物理流程组(战斗, 行动顺序, 攻击方序号, 目标序号, "攻击")
            for j = 1, #物理流程组 do
              流程组[#流程组 + 1] = 物理流程组[j]
            end
          else
            if 双管齐下税 > 0 then
              攻击方.气血 = math.max(0, (攻击方.气血 or 0) - 双管齐下税)
              流程组[#流程组 + 1] = {
                流程 = 405,
                攻击方 = 攻击方序号,
                挨打方 = {
                  {
                    挨打方 = 攻击方序号,
                    气血 = 双管齐下税
                  }
                }
              }
            end
            if 技能配置.类别 == "内丹主动" and 消耗类型 == "气血" then
              攻击方.气血 = math.max(1, (攻击方.气血 or 0) - 消耗)
              流程组[#流程组 + 1] = 创建单机掉血流程(攻击方序号, 消耗)
            else
              攻击方.魔法 = math.max(0, (攻击方.魔法 or 0) - 消耗)
              流程组[#流程组 + 1] = 创建单机扣蓝流程(攻击方序号, 攻击方.魔法)
            end
            if 技能配置.类别 == "恢复" then
              local 结果 = nil
              if tonumber(技能配置.目标数 or 1) > 1 then
                结果 = 应用单机群体恢复结果(战斗, 攻击方序号, 指令.目标, 技能名称)
              else
                local 目标队伍 = 攻击方.队伍
                local 目标序号 = 取单机恢复目标序号(战斗, 目标队伍, 指令.目标, 技能配置.可复活 == true)
                结果 = 应用单机恢复结果(战斗, 攻击方序号, 目标序号, 技能名称)
              end
              local 流程 = 创建单机恢复流程(攻击方序号, 技能名称, 结果)
              if 流程 ~= nil then
                流程组[#流程组 + 1] = 流程
              end
            elseif 技能配置.类别 == "震慑" then
              local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
              local 目标序号 = tonumber(指令.目标) or 0
              local 目标单位 = 战斗.单位组[目标序号]
              if type(目标单位) ~= "table" or 目标单位.队伍 ~= 目标队伍 or (目标单位.气血 or 0) <= 0 then
                if 目标队伍 == 1 then
                  目标序号 = 取单机战斗首个存活单位(战斗, 1, "角色") or 取单机战斗首个存活单位(战斗, 1)
                else
                  目标序号 = 取单机战斗首个存活单位(战斗, 2)
                end
              end
              local 结果 = 应用单机震慑结果(战斗, 攻击方序号, 目标序号, 技能名称)
              local 流程 = 创建单机法攻流程(攻击方序号, 技能名称, 结果)
              if 流程 ~= nil then
                流程组[#流程组 + 1] = 流程
                追加单机结果复活流程(流程组, 结果)
              end
            elseif 技能配置.类别 == "内丹主动" then
              local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
              local 目标序号 = tonumber(指令.目标) or 0
              local 目标单位 = 战斗.单位组[目标序号]
              if type(目标单位) ~= "table" or 目标单位.队伍 ~= 目标队伍 or (目标单位.气血 or 0) <= 0 then
                if 目标队伍 == 1 then
                  目标序号 = 取单机战斗首个存活单位(战斗, 1, "角色") or 取单机战斗首个存活单位(战斗, 1)
                else
                  目标序号 = 取单机战斗首个存活单位(战斗, 2)
                end
              end
              local 结果 = 应用单机主动内丹结果(战斗, 攻击方序号, 目标序号, 技能名称, 消耗)
              local 流程 = 创建单机法攻流程(攻击方序号, 技能名称, 结果)
              if 流程 ~= nil then
                流程组[#流程组 + 1] = 流程
                追加单机结果复活流程(流程组, 结果)
              end
            elseif 技能配置.类别 == "状态" then
              local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
              local 目标序号 = tonumber(指令.目标) or 0
              local 目标单位 = 战斗.单位组[目标序号]
              if type(目标单位) ~= "table" or 目标单位.队伍 ~= 目标队伍 or (目标单位.气血 or 0) <= 0 then
                if 目标队伍 == 1 then
                  目标序号 = 取单机战斗首个存活单位(战斗, 1, "角色") or 取单机战斗首个存活单位(战斗, 1)
                else
                  目标序号 = 取单机战斗首个存活单位(战斗, 2)
                end
              end
              local 结果 = nil
              if tonumber(技能配置.目标数 or 1) > 1 then
                结果 = 应用单机群体状态结果(战斗, 攻击方序号, 目标序号, 技能名称)
              else
                结果 = 应用单机状态结果(战斗, 攻击方序号, 目标序号, 技能名称)
              end
              local 流程 = 创建单机状态流程(攻击方序号, 技能名称, 结果)
              if 流程 ~= nil then
                流程组[#流程组 + 1] = 流程
              end
            elseif 技能配置.类别 == "增益" then
              local 目标序号 = tonumber(指令.目标) or 0
              local 目标单位 = 战斗.单位组[目标序号]
              if type(目标单位) ~= "table" or 目标单位.队伍 ~= 攻击方.队伍 or 目标单位.离场 == true or (目标单位.气血 or 0) <= 0 then
                if 攻击方.队伍 == 1 then
                  目标序号 = 取单机恢复目标序号(战斗, 1, 攻击方序号, false)
                else
                  目标序号 = 取单机恢复目标序号(战斗, 2, 攻击方序号, false)
                end
              end
              local 结果 = 应用单机增益结果(战斗, 攻击方序号, 目标序号, 技能名称)
              local 流程 = 创建单机状态流程(攻击方序号, 技能名称, 结果)
              if 流程 ~= nil then
                流程组[#流程组 + 1] = 流程
              end
            else
              local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
              local 目标序号 = tonumber(指令.目标) or 0
              local 目标单位 = 战斗.单位组[目标序号]
              if type(目标单位) ~= "table" or 目标单位.队伍 ~= 目标队伍 or (目标单位.气血 or 0) <= 0 then
                if 目标队伍 == 1 then
                  目标序号 = 取单机战斗首个存活单位(战斗, 1, "角色") or 取单机战斗首个存活单位(战斗, 1)
                else
                  目标序号 = 取单机战斗首个存活单位(战斗, 2)
                end
              end
              local 结果 = nil
              if tonumber(技能配置.目标数 or 1) > 1 then
                结果 = 应用单机群法结果(战斗, 攻击方序号, 目标序号, 技能名称)
              else
                结果 = 应用单机法攻结果(战斗, 攻击方序号, 目标序号, 技能名称)
              end
              local 流程 = 创建单机法攻流程(攻击方序号, 技能名称, 结果)
              if 流程 ~= nil then
                流程组[#流程组 + 1] = 流程
                追加单机结果复活流程(流程组, 结果)
              end
            end
          end
        end
      else
        local 目标队伍 = 攻击方.队伍 == 1 and 2 or 1
        if not 单机战斗队伍是否全灭(战斗, 目标队伍) then
          local 目标序号 = tonumber(指令.目标) or 0
          local 目标单位 = 战斗.单位组[目标序号]
          if type(目标单位) ~= "table" or 目标单位.队伍 ~= 目标队伍 or (目标单位.气血 or 0) <= 0 then
            if 目标队伍 == 1 then
              目标序号 = 取单机战斗首个存活单位(战斗, 1, "角色") or 取单机战斗首个存活单位(战斗, 1)
            else
              目标序号 = 取单机战斗首个存活单位(战斗, 2)
            end
          end
          local 物理流程组 = 创建单机物理流程组(战斗, 行动顺序, 攻击方序号, 目标序号, 指令.类型)
          for j = 1, #物理流程组 do
            流程组[#流程组 + 1] = 物理流程组[j]
          end
        end
      end
      if 单机战斗队伍是否全灭(战斗, 2) or 单机战斗队伍是否全灭(战斗, 1) then
        break
      end
    end
  end
  if 单机战斗队伍是否全灭(战斗, 2) then
    战斗.待处理结果 = "胜利"
  elseif 单机战斗队伍是否全灭(战斗, 1) then
    战斗.待处理结果 = "失败"
  else
    战斗.待处理结果 = nil
  end
  战斗.回合数 = (tonumber(战斗.回合数 or 0) or 0) + 1
  local 状态流程组 = 结算单机回合状态(战斗)
  for i = 1, #状态流程组 do
    流程组[#流程组 + 1] = 状态流程组[i]
  end
  if 单机战斗队伍是否全灭(战斗, 2) then
    战斗.待处理结果 = "胜利"
  elseif 单机战斗队伍是否全灭(战斗, 1) then
    战斗.待处理结果 = "失败"
  end
  战斗.最近流程 = 深拷贝数据(流程组)
  战斗.当前命令单位 = 取单机战斗命令单位序号(战斗, 1)
  self.状态:设置单机战斗(战斗)
  if not 有效指令 or #流程组 <= 0 then
    if 战斗.待处理结果 ~= nil then
      return self:处理继续战斗()
    end
    local 回包 = 创建单机命令回合回包(战斗)
    if next(降级指令类型) ~= nil then
      local 提示组 = {}
      for 名称 in pairs(降级指令类型) do
        local 提示文本 = 取单机战斗降级提示文本(名称)
        if 提示文本 ~= nil then
          提示组[#提示组 + 1] = 提示文本
        end
      end
      table.sort(提示组)
      回包[#回包 + 1] = {序号 = 7, 内容 = "#Y/当前单机战斗仍有少量未接入项：" .. table.concat(提示组, "；") .. "。"}
    end
    return 回包
  end
  local 回包 = {
    {序号 = 5504, 内容 = 流程组}
  }
  记录单机战斗探针("battle_service 返回5504 流程数=" .. tostring(#流程组) .. " 额外回包=" .. tostring(#额外回包))
  for i = 1, #额外回包 do
    回包[#回包 + 1] = 额外回包[i]
  end
  if next(降级指令类型) ~= nil then
    local 提示组 = {}
    for 名称 in pairs(降级指令类型) do
      local 提示文本 = 取单机战斗降级提示文本(名称)
      if 提示文本 ~= nil then
        提示组[#提示组 + 1] = 提示文本
      end
    end
    table.sort(提示组)
    回包[#回包 + 1] = {序号 = 7, 内容 = "#Y/当前单机战斗已接入普攻/防御/逃跑/群体与单体法术/恢复与复活/状态法术/道具/召唤/召还/换宠/保护/捕捉/部分内丹主动与被动。未成功接入的流程：" .. table.concat(提示组, "；") .. "。"}
  end
  return 回包
end

function 本地战斗服务:处理继续战斗()
  local 战斗 = self.状态:取单机战斗()
  if type(战斗) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  if 单机战斗队伍是否全灭(战斗, 2) then
    战斗.待处理结果 = "胜利"
    self.状态:设置单机战斗(战斗)
    return self:处理结束请求(false, false)
  elseif 单机战斗队伍是否全灭(战斗, 1) then
    战斗.待处理结果 = "失败"
    self.状态:设置单机战斗(战斗)
    return self:处理结束请求(false, true)
  elseif 战斗.待处理结果 == "胜利" then
    return self:处理结束请求(false, false)
  elseif 战斗.待处理结果 == "失败" then
    return self:处理结束请求(false, true)
  end
  return 创建单机命令回合回包(战斗)
end

function 本地战斗服务:处理防御提示(内容)
  if type(self.状态:取单机战斗()) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  local 位置 = type(内容) == "table" and tonumber(内容.操作对象 or 内容.位置 or 0) or 0
  if 位置 <= 0 then
    return {}
  end
  return {
    {序号 = 5518, 内容 = {位置 = 位置}}
  }
end

function 本地战斗服务:处理打开道具()
  if type(self.状态:取角色()) ~= "table" or type(self.状态:取单机战斗()) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 道具列表 = type(self.存档) == "table" and self.存档:读取道具(当前账号, 角色.数字id) or {}
  local 内容 = {道具 = {}}
  for i = 1, 120 do
    内容.道具[i] = 道具列表[i]
  end
  return {
    {序号 = 5509, 内容 = 内容}
  }
end

function 本地战斗服务:处理打开召唤()
  if type(self.状态:取角色()) ~= "table" or type(self.状态:取单机战斗()) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  local 角色 = self.状态:取角色()
  if #(角色.宝宝列表 or {}) == 0 then
    return {
      {序号 = 7, 内容 = "#Y/当前单机角色还没有可参战的召唤兽。"}
    }
  end
  return {
    {序号 = 5510, 内容 = 创建召唤列表回包(角色, self.状态:取单机战斗())}
  }
end

function 本地战斗服务:处理查看人物属性()
  if type(self.状态:取角色()) ~= "table" or type(self.状态:取单机战斗()) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  local 角色 = self.状态:取角色()
  return {
    {序号 = 5522, 内容 = 创建人物属性回包(角色)}
  }
end

function 本地战斗服务:处理查看人物抗性()
  if type(self.状态:取角色()) ~= "table" or type(self.状态:取单机战斗()) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  local 角色 = self.状态:取角色()
  return {
    {序号 = 5523, 内容 = 创建人物抗性回包(角色)}
  }
end

function 本地战斗服务:处理查看召唤兽属性()
  if type(self.状态:取角色()) ~= "table" or type(self.状态:取单机战斗()) ~= "table" then
    self.状态:清理单机战斗()
    return {}
  end
  local 角色 = self.状态:取角色()
  local 内容 = 创建召唤兽属性回包(角色)
  if 内容 == nil then
    self.状态:清理单机战斗()
    return {
      {序号 = 7, 内容 = "#Y/当前单机角色还没有召唤兽属性可查看。"}
    }
  end
  return {
    {序号 = 5524, 内容 = 内容}
  }
end

function 本地战斗服务:处理结束请求(是否逃跑, 是否失败)
  local 当前账号 = self.状态:取账号()
  local 角色 = self.状态:取角色()
  local 战斗 = self.状态:取单机战斗()
  同步单机战斗结果到角色(战斗, 角色)
  self.状态:清理单机战斗()
  if type(当前账号) ~= "string" or 当前账号 == "" then
    return {}
  elseif type(角色) ~= "table" then
    return {}
  elseif type(战斗) ~= "table" then
    return {}
  end
  if 是否逃跑 then
    local 提示文本 = "#Y/你结束了这场单机战斗。"
    if 战斗.类型 == "索命鬼试炼" then
      提示文本 = "#Y/你结束了这场单机试炼。"
    elseif 战斗.类型 == "地图遇怪" then
      提示文本 = "#Y/你已脱离当前地图遇怪战斗。"
    end
    return {
      {序号 = 5505, 内容 = {}},
      {序号 = 5506, 内容 = {{气血 = 角色.气血 or 0, 最大气血 = 角色.最大气血 or 0, 魔法 = 角色.魔法 or 0, 最大魔法 = 角色.最大魔法 or 0, 愤怒 = 角色.愤怒 or 0}}},
      {序号 = 7, 内容 = 提示文本}
    }
  end
  if 是否失败 then
    if type(角色) == "table" then
      if (角色.气血 or 0) <= 0 then
        角色.气血 = 1
      end
      if type(角色.参战宝宝) == "table" and (角色.参战宝宝.气血 or 0) < 0 then
        角色.参战宝宝.气血 = 0
      end
      if type(角色.宝宝列表) == "table" and type(角色.宝宝列表[1]) == "table" and (角色.宝宝列表[1].气血 or 0) < 0 then
        角色.宝宝列表[1].气血 = 0
      end
      self.存档:保存角色(当前账号, 角色)
    end
    return {
      {序号 = 5505, 内容 = {}},
      {序号 = 5506, 内容 = {{气血 = 角色.气血 or 0, 最大气血 = 角色.最大气血 or 0, 魔法 = 角色.魔法 or 0, 最大魔法 = 角色.最大魔法 or 0, 愤怒 = 角色.愤怒 or 0}}},
      {序号 = 7, 内容 = "#Y/你在这场单机战斗中落败了。"}
    }
  end
  if 角色.单机奖励 == nil then
    角色.单机奖励 = {}
  end
  local 首次完成 = true
  if 战斗.类型 == "索命鬼试炼" then
    首次完成 = 角色.单机奖励.渔村试炼战斗 ~= true
  end
  local 获得经验 = (战斗.奖励经验 or 0)
  local 获得银子 = (战斗.奖励银子 or 0)
  local 奖励道具已发放 = false
  local 奖励道具失败信息 = nil
  if 战斗.类型 == "索命鬼试炼" and not 首次完成 then
    获得经验 = math.max(10, math.floor((战斗.奖励经验 or 0) * 0.4))
    获得银子 = math.max(20, math.floor((战斗.奖励银子 or 0) * 0.4))
  end
  角色.当前经验 = (角色.当前经验 or 0) + 获得经验
  角色.银子 = (角色.银子 or 0) + 获得银子
  if 首次完成 and 战斗.奖励道具 ~= nil then
    local 发放成功, _, 发放信息 = self.存档:添加道具(当前账号, 角色.数字id, 战斗.奖励道具)
    奖励道具已发放 = 发放成功 == true
    奖励道具失败信息 = 发放信息
    if 战斗.类型 == "索命鬼试炼" and 奖励道具已发放 then
      角色.单机奖励.渔村试炼战斗 = true
    end
  end
  if 角色.单机任务 ~= nil and 角色.单机任务.阶段 == 12 then
    角色.单机任务.阶段 = 13
  end
  self.存档:保存角色(当前账号, 角色)
  local 提示文本 = "#Y/你完成了一场单机战斗，获得了经验和银子。"
  if 战斗.类型 == "索命鬼试炼" then
    if 首次完成 and 战斗.奖励道具 ~= nil then
      if 奖励道具已发放 then
        提示文本 = "#Y/你完成了单机试炼战斗，获得经验、银子和一份基础药品奖励。"
      else
        提示文本 = "#Y/你完成了单机试炼战斗，获得经验和银子，但奖励道具发放失败：" .. tostring(奖励道具失败信息 or "包裹空间不足。")
      end
    else
      提示文本 = "#Y/你再次完成了单机试炼，获得了少量经验和银子。"
    end
  elseif 战斗.类型 == "地图遇怪" then
    if 战斗.奖励道具 ~= nil then
      if 奖励道具已发放 then
        提示文本 = "#Y/你击退了当前地图遇怪，获得了经验、银子和#R/" .. tostring(战斗.奖励道具.名称 or "战利品") .. "#Y/。"
      else
        提示文本 = "#Y/你击退了当前地图遇怪，获得了经验和银子，但战利品发放失败：" .. tostring(奖励道具失败信息 or "包裹空间不足。")
      end
    else
      提示文本 = "#Y/你击退了当前地图遇怪，获得了经验和银子。"
    end
  end
  local 回包 = {
    {序号 = 5505, 内容 = {}},
    {序号 = 5506, 内容 = {{气血 = 角色.气血 or 0, 最大气血 = 角色.最大气血 or 0, 魔法 = 角色.魔法 or 0, 最大魔法 = 角色.最大魔法 or 0, 愤怒 = 角色.愤怒 or 0}}},
    {序号 = 7, 内容 = 提示文本},
    {序号 = 10, 内容 = 角色}
  }
  local 包裹回包 = 取包裹回包(self.存档, 当前账号, 角色)
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  local 任务回包 = 生成任务刷新回包(角色)
  for i = 1, #任务回包 do
    回包[#回包 + 1] = 任务回包[i]
  end
  return 回包
end

return 本地战斗服务
