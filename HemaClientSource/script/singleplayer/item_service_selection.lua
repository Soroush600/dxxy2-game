return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 深拷贝数据 = 共享.深拷贝数据
  local 发放装备实例 = 共享.发放装备实例

function 本地道具服务:处理终极宝宝自选选择(事件, 上下文)
  上下文 = type(上下文) == "table" and 上下文 or {}
  self.状态:清理对话上下文()
  if 事件 == 上下文.取消事件 then
    return {}
  end
  local 模型 = 终极召唤兽自选映射[事件]
  if 模型 == nil then
    return {
      {序号 = 7, 内容 = "#Y/当前没有对应的召唤兽可供选择。"}
    }
  end
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 宝宝列表 = 角色.宝宝列表 or {}
  if #宝宝列表 >= 18 then
    return {
      {序号 = 7, 内容 = "#Y/请预留1个召唤兽空位"}
    }
  end
  local 格子 = tonumber(上下文.格子 or 0) or 0
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具 = 道具列表[格子]
  if type(道具) ~= "table" or 道具.名称 ~= 上下文.道具名 then
    return self:处理刷新道具()
  end
  local 新宝宝, 信息 = 构造新召唤兽(模型)
  if 新宝宝 == nil then
    return {
      {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "召唤兽生成失败。")}
    }
  end
  if 道具.不可交易 ~= nil then
    新宝宝.不可交易 = 道具.不可交易
  end
  宝宝列表[#宝宝列表 + 1] = 新宝宝
  角色.宝宝列表 = 宝宝列表
  self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 7, 内容 = "#Y/你打开了#R/" .. tostring(道具.名称 or 上下文.道具名 or "召唤兽自选") .. "#Y/，获得了#R/" .. tostring(模型) .. "#Y/。"},
    {序号 = 10, 内容 = 角色},
    {序号 = 16, 内容 = 深拷贝数据(角色.宝宝列表)}
  }
  self:生成召唤兽刷新回包(角色, 新宝宝, 回包)
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理终极技能自选选择(事件, 上下文)
  上下文 = type(上下文) == "table" and 上下文 or {}
  self.状态:清理对话上下文()
  if 事件 == 上下文.取消事件 then
    return {}
  end
  local 技能名 = 终极技能自选映射[事件]
  if 技能名 == nil then
    return {
      {序号 = 7, 内容 = "#Y/当前没有对应的技能可供选择。"}
    }
  end
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = tonumber(上下文.格子 or 0) or 0
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具 = 道具列表[格子]
  if type(道具) ~= "table" or 道具.名称 ~= 上下文.道具名 then
    return self:处理刷新道具()
  end
  local 新道具, 信息 = 构造普通道具("自选终极技能书")
  if 新道具 == nil then
    return {
      {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "无法生成自选终极技能书。")}
    }
  end
  新道具.参数 = 技能名
  if 道具.不可交易 ~= nil then
    新道具.不可交易 = 道具.不可交易
  end
  self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
  local 成功, _, 添加信息 = self.存档:添加道具(当前账号, 角色.数字id, 新道具)
  if not 成功 then
    return {
      {序号 = 7, 内容 = "#Y/" .. tostring(添加信息 or "包裹空间不足，无法放入技能书。")}
    }
  end
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 7, 内容 = "#Y/你打开了#R/" .. tostring(道具.名称 or 上下文.道具名 or "技能自选") .. "#Y/，获得了#R/自选终极技能书#Y/（#G/" .. tostring(技能名) .. "#Y/）。"},
    {序号 = 10, 内容 = 角色}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理六级神兵自选选择(事件, 上下文)
  上下文 = type(上下文) == "table" and 上下文 or {}
  self.状态:清理对话上下文()
  if 事件 == 上下文.取消事件 then
    return {}
  end
  local 分类 = 六级神兵自选映射[事件]
  if 分类 == nil or type(神兵礼盒名称池[分类]) ~= "table" or #神兵礼盒名称池[分类] == 0 then
    return {
      {序号 = 7, 内容 = "#Y/当前没有对应的六级神兵可供选择。"}
    }
  end
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = tonumber(上下文.格子 or 0) or 0
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具 = 道具列表[格子]
  if type(道具) ~= "table" or 道具.名称 ~= 上下文.道具名 then
    return self:处理刷新道具()
  end
  if (统计包裹空位(道具列表) <= 0) and (tonumber(道具.数量 or 1) or 1) > 1 then
    return {
      {序号 = 7, 内容 = "#Y/您的道具栏物品已经满啦"}
    }
  end
  local 名称池 = 神兵礼盒名称池[分类]
  local 神兵名称 = 名称池[math.random(1, #名称池)]
  self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
  local 成功, 结果 = 发放装备实例(self.存档, 当前账号, 角色.数字id, {
    类型 = "神兵",
    名称 = 神兵名称,
    阶数 = 6,
    不可交易 = 道具.不可交易
  }, 角色)
  if not 成功 then
    return {
      {序号 = 7, 内容 = "#Y/" .. tostring(结果 or "包裹空间不足，无法放入六级神兵。")}
    }
  end
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 7, 内容 = "#Y/你打开了#R/" .. tostring(道具.名称 or 上下文.道具名 or "任选六级神兵") .. "#Y/，获得了#R/" .. tostring(神兵名称) .. "#Y/。"},
    {序号 = 10, 内容 = 角色}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理封印卡使用选择(事件, 上下文)
  上下文 = type(上下文) == "table" and 上下文 or {}
  self.状态:清理对话上下文()
  if 事件 == 上下文.取消事件 then
    return {}
  end
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = tonumber(上下文.格子 or 0) or 0
  local 模型 = tostring(上下文.模型 or "") or ""
  if 格子 <= 0 or 模型 == "" then
    return {
      {序号 = 7, 内容 = "#Y/当前封印卡数据异常，请重新尝试。"}
    }
  end
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具 = 道具列表[格子]
  if type(道具) ~= "table" or 道具.名称 ~= 上下文.道具名 then
    return self:处理刷新道具()
  end
  if 事件 == "我要放入变身卡册" then
    if type(角色.卡册列表) ~= "table" then
      角色.卡册列表 = {}
    end
    local 卡片名称 = 取封印卡片名称(模型)
    local 卡片 = 构造单机卡片数据(卡片名称, nil, 1, 1)
    if 卡片 == nil then
      卡片 = {名称 = 卡片名称, 模型 = 模型, 数量 = 1, 序号 = 1, 属性引索 = 卡片名称:gsub("属性卡$", "卡"), 属性 = {}}
    end
    local 现有编号 = 0
    for i = 1, #角色.卡册列表 do
      local 现有卡 = 角色.卡册列表[i]
      if type(现有卡) == "table" and 现有卡.名称 == 卡片.名称 and (tonumber(现有卡.序号 or 1) or 1) == (tonumber(卡片.序号 or 1) or 1) then
        现有编号 = i
        break
      end
    end
    if 现有编号 == 0 and 计算卡册空位(角色) <= 0 then
      return {
        {序号 = 7, 内容 = "#Y/你的卡册空位不足，无法继续放入。"}
      }
    end
    if 现有编号 > 0 then
      角色.卡册列表[现有编号].数量 = (tonumber(角色.卡册列表[现有编号].数量 or 0) or 0) + 1
    else
      角色.卡册列表[#角色.卡册列表 + 1] = 卡片
    end
    角色.上限限制 = type(角色.上限限制) == "table" and 角色.上限限制 or {}
    角色.上限限制.卡集限制 = 计算卡册空位(角色)
    self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/你将#R/" .. tostring(卡片.名称) .. "#Y/收录进了变身卡册。"},
      {序号 = 10, 内容 = 角色},
      {序号 = 118, 内容 = {空位 = 角色.上限限制.卡集限制}},
      {序号 = 119, 内容 = 角色.卡册列表}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  elseif 事件 == "我要使用变身卡" then
    角色.变身数据 = 模型
    角色.还童丹 = nil
    角色.变身卡状态 = {
      名称 = 取封印卡片名称(模型),
      起始时间 = os.time(),
      结束时间 = os.time() + 3600
    }
    self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 108, 内容 = {变身数据 = 角色.变身数据}},
      {序号 = 7, 内容 = "#Y/你使用了#R/" .. tostring(模型) .. "#Y/封印卡。"},
      {序号 = 10, 内容 = 角色}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
  return {}
end

function 本地道具服务:处理终极技能修炼丹选择(事件, 上下文)
  上下文 = type(上下文) == "table" and 上下文 or {}
  self.状态:清理对话上下文()
  if 事件 == 上下文.取消事件 then
    return {}
  end
  local 角色, 宝宝列表, 宝宝 = self:查找召唤兽(tonumber(上下文.宝宝编号 or 0) or 0, 上下文.认证码)
  local 当前账号 = self.状态:取账号()
  if type(宝宝) ~= "table" then
    return {
      {序号 = 7, 内容 = "#Y/召唤兽状态已变化，请重新尝试。"}
    }
  end
  local 技能位置 = type(上下文.选项映射) == "table" and tonumber(上下文.选项映射[事件] or 0) or 0
  if 技能位置 <= 0 or type(宝宝.技能) ~= "table" or 取召唤兽技能名称(宝宝.技能[技能位置]) ~= "？？？" then
    return {
      {序号 = 7, 内容 = "#Y/当前没有可修炼的问号技能。"}
    }
  elseif (tonumber(角色.银子 or 0) or 0) < 200000 then
    return {
      {序号 = 7, 内容 = "#Y/没有钱,我很难为你办事啊！#160"}
    }
  end
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具 = 道具列表[tonumber(上下文.格子 or 0) or 0]
  if type(道具) ~= "table" or 道具.名称 ~= "终极技能修炼丹" then
    return self:处理刷新道具()
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 200000
  local 进度 = math.random(5, 6)
  if math.random(1, 100) < 3 then
    进度 = math.random(10, 20)
  elseif math.random(1, 100) < 8 then
    进度 = math.random(10, 15)
  elseif math.random(1, 100) < 10 then
    进度 = math.random(8, 10)
  elseif math.random(1, 100) < 25 then
    进度 = math.random(5, 7)
  end
  宝宝.问号修炼 = type(宝宝.问号修炼) == "table" and 宝宝.问号修炼 or {}
  宝宝.问号修炼[技能位置] = type(宝宝.问号修炼[技能位置]) == "table" and 宝宝.问号修炼[技能位置] or {经验 = 0}
  宝宝.问号修炼[技能位置].经验 = (tonumber(宝宝.问号修炼[技能位置].经验 or 0) or 0) + 进度
  local 继续修炼 = true
  if (tonumber(宝宝.问号修炼[技能位置].经验 or 0) or 0) >= 999 then
    local 技能池 = {"夺魂索命", "绝境逢生", "子虚乌有", "春回大地", "化无", "将死", "当头棒喝", "明察秋毫", "双管齐下", "作鸟兽散"}
    if (tonumber(宝宝.根骨 or 0) or 0) < 450 then
      技能池 = {"绝境逢生", "子虚乌有", "春回大地", "化无", "将死", "当头棒喝", "明察秋毫", "双管齐下", "作鸟兽散"}
    end
    local 可选 = 技能池排重(技能池, 宝宝)
    local 领悟技能 = #可选 > 0 and 可选[math.random(1, #可选)] or "绝境逢生"
    宝宝.技能[技能位置] = {名称 = 领悟技能}
    宝宝.问号修炼[技能位置] = nil
    继续修炼 = false
  end
  宝宝列表[tonumber(上下文.宝宝编号 or 0) or 0] = 宝宝
  角色.宝宝列表 = 宝宝列表
  self.存档:扣减道具(当前账号, 角色.数字id, tonumber(上下文.格子 or 0) or 0, 1)
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = 继续修炼 and ("#Y/修炼度增加" .. tostring(进度)) or ("#R/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/灵光一闪，顿时领悟了一个技能#G/" .. tostring(取召唤兽技能名称(宝宝.技能[技能位置]) or ""))}
  }
  self:生成召唤兽刷新回包(角色, 宝宝, 回包)
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  if 继续修炼 then
    local 新道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    if type(新道具列表[tonumber(上下文.格子 or 0) or 0]) == "table" and 新道具列表[tonumber(上下文.格子 or 0) or 0].名称 == "终极技能修炼丹" then
      local 继续回包 = self:打开终极技能修炼丹对话(tonumber(上下文.宝宝编号 or 0) or 0, 宝宝, tonumber(上下文.格子 or 0) or 0)
      for i = 1, #继续回包 do
        回包[#回包 + 1] = 继续回包[i]
      end
    end
  end
  return 回包
end
end
