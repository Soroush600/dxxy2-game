return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表

function 本地道具服务:处理凤凰羽宝箱领奖(内容)
  local 上下文 = self.状态:取凤凰羽宝箱上下文()
  self.状态:清理凤凰羽宝箱上下文()
  if type(上下文) ~= "table" then
    return {
      {序号 = 7, 内容 = "#Y/当前没有可领取的凤凰羽奖励。"}
    }
  end
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
    return {}
  end
  local 格子 = tonumber(上下文.格子 or 0) or 0
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具 = 道具列表[格子]
  if type(道具) ~= "table" or 道具.名称 ~= "凤凰羽" then
    return self:处理刷新道具()
  end
  local 序号 = tonumber(type(内容) == "table" and 内容.序号 or 上下文.中奖 or 0) or 0
  if 序号 <= 0 or 凤凰羽宝箱奖励池[序号] == nil then
    序号 = tonumber(上下文.中奖 or 1) or 1
  end
  local 奖励条目 = 凤凰羽宝箱奖励池[序号]
  self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
  local 成功, 信息 = 发放普通奖励列表(self, 角色, 奖励条目.奖励 or {})
  if not 成功 then
    return {
      {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法领取凤凰羽奖励。")}
    }
  end
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 7, 内容 = "#Y/你使用凤凰羽抽奖获得了#R/" .. tostring(奖励条目.名称 or "") .. "#Y/。"},
    {序号 = 10, 内容 = 角色}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  self.状态:清理单机给予目标()
  return 回包
end

function 本地道具服务:处理神秘宝箱领奖(内容)
  local 上下文 = self.状态:取神秘宝箱上下文()
  self.状态:清理神秘宝箱上下文()
  if type(上下文) ~= "table" then
    return {
      {序号 = 7, 内容 = "#Y/当前没有可领取的神秘宝箱奖励。"}
    }
  end
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
    return {}
  end
  local 序号 = tonumber(type(内容) == "table" and 内容.序号 or 上下文.中奖 or 0) or 0
  if 序号 <= 0 or 神秘宝箱奖励池[序号] == nil then
    序号 = tonumber(上下文.中奖 or 1) or 1
  end
  local 奖励条目 = 神秘宝箱奖励池[序号]
  local 成功, 信息 = 发放普通奖励列表(self, 角色, 奖励条目.奖励 or {})
  if not 成功 then
    return {
      {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法领取神秘宝箱奖励。")}
    }
  end
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 7, 内容 = "#Y/你使用神秘宝箱抽奖获得了#R/" .. tostring(奖励条目.名称 or "") .. "#Y/。"},
    {序号 = 10, 内容 = 角色}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理仙玉宝箱领奖(内容)
  local 上下文 = self.状态:取仙玉宝箱上下文()
  self.状态:清理仙玉宝箱上下文()
  if type(上下文) ~= "table" then
    return {
      {序号 = 7, 内容 = "#Y/当前没有可领取的仙玉宝箱奖励。"}
    }
  end
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
    return {}
  end
  local 序号 = tonumber(type(内容) == "table" and 内容.序号 or 上下文.中奖 or 0) or 0
  if 序号 <= 0 or 仙玉宝箱奖励池[序号] == nil then
    序号 = tonumber(上下文.中奖 or 1) or 1
  end
  local 奖励条目 = 仙玉宝箱奖励池[序号]
  local 成功, 信息 = 发放普通奖励列表(self, 角色, 奖励条目.奖励 or {})
  if not 成功 then
    return {
      {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法领取仙玉宝箱奖励。")}
    }
  end
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 7, 内容 = "#Y/你使用仙玉宝箱抽奖获得了#R/" .. tostring(奖励条目.名称 or "") .. "#Y/。"},
    {序号 = 10, 内容 = 角色}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end
end
