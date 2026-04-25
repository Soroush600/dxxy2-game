return function(本地系统服务, 共享)
  local 确保商店数据 = 共享.确保商店数据
  local 构造单机排行榜数据 = 共享.构造单机排行榜数据
  local 构造单机天梯数据 = 共享.构造单机天梯数据
  local 构造单机月卡刷新数据 = 共享.构造单机月卡刷新数据

local function 取可用商店名称(数据, 原名称)
  if type(数据) ~= "table" then
    return nil
  end
  if type(数据[原名称]) == "table" then
    return 原名称
  end
  local 兼容映射 = {
    ["长安杂货店"] = {"东海渔村杂货店", "杂货店"},
    ["长安药店"] = {"东海渔村药店"},
    ["东海渔村杂货店"] = {"长安杂货店", "杂货店"},
    ["东海渔村药店"] = {"长安药店"}
  }
  local 候选列表 = 兼容映射[原名称]
  if type(候选列表) ~= "table" then
    return nil
  end
  for i = 1, #候选列表 do
    local 名称 = 候选列表[i]
    if type(数据[名称]) == "table" then
      return 名称
    end
  end
  return nil
end

function 本地系统服务:处理打开排行榜(内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 分类 = type(内容) == "table" and (tonumber(内容.分类 or 1) or 1) or 1
  if 分类 < 1 or 分类 > 4 then
    分类 = 1
  end
  return {
    {序号 = 165, 内容 = 构造单机排行榜数据(角色, 分类)}
  }
end

function 本地系统服务:处理打开便捷商店(商店名称)
  local 角色 = self:取当前角色()
  local 名称 = tostring(商店名称 or "")
  if type(角色) ~= "table" or 名称 == "" then
    return {}
  end
  local 数据 = 确保商店数据()
  local 可用名称 = 取可用商店名称(数据, 名称)
  if 可用名称 == nil then
    return {{序号 = 7, 内容 = "#Y/当前商店暂未开放：" .. 名称}}
  end
  return {
    {序号 = 120, 内容 = {事件 = 可用名称}}
  }
end

function 本地系统服务:处理打开天梯()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  return {
    {序号 = 100.43, 内容 = 构造单机天梯数据(角色)},
    {序号 = 100.47, 内容 = {}},
    {序号 = 100.48, 内容 = {模式 = 0}}
  }
end

function 本地系统服务:处理切换天梯模式(内容)
  local 模式 = type(内容) == "table" and (tonumber(内容.模式 or 0) or 0) or 0
  if 模式 ~= 1 and 模式 ~= 3 and 模式 ~= 5 then
    模式 = 0
  end
  return {
    {序号 = 100.48, 内容 = {模式 = 模式}},
    {序号 = 7, 内容 = 模式 == 0 and "#Y/当前已切回默认天梯模式。" or ("#Y/已切换到#R/" .. tostring(模式) .. "#Y/人天梯模式。")}
  }
end

function 本地系统服务:处理切换天梯匹配(内容)
  local 开始匹配 = type(内容) == "table" and (tonumber(内容.匹配 or 0) or 0) == 1 or false
  if 开始匹配 then
    return {
      {序号 = 100.46, 内容 = {}},
      {序号 = 7, 内容 = "#Y/已进入单机匹配状态。"}
    }
  end
  return {
    {序号 = 100.47, 内容 = {}},
    {序号 = 7, 内容 = "#Y/已取消当前匹配。"}
  }
end

function 本地系统服务:处理提交皇宫挑战(内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" or type(内容) ~= "table" then
    return {}
  end
  local 类型 = tonumber(内容.类型 or 1) or 1
  local 数额 = tonumber(内容.数额 or 0) or 0
  local 邀战id = tostring(内容.邀战id or "")
  local 战书内容 = tostring(内容.战书内容 or "")
  if 邀战id == "" then
    return {{序号 = 7, 内容 = "#Y/请输入正确的玩家ID。"}}
  end
  if 数额 <= 0 then
    return {{序号 = 7, 内容 = "#Y/请输入下注数额。"}}
  end
  if 战书内容 == "" then
    战书内容 = "尔等敢应战否？"
  end
  if utf8 ~= nil and utf8.len ~= nil and utf8.offset ~= nil then
    local 长度 = utf8.len(战书内容)
    if 长度 ~= nil and 长度 > 40 then
      local 截止 = utf8.offset(战书内容, 41)
      if 截止 ~= nil then
        战书内容 = string.sub(战书内容, 1, 截止 - 1)
      end
    end
  elseif #战书内容 > 120 then
    战书内容 = string.sub(战书内容, 1, 120)
  end
  if 类型 == 2 then
    角色.当前经验 = tonumber(角色.当前经验 or 0) or 0
    if 角色.当前经验 < 数额 then
      return {{序号 = 7, 内容 = "#Y/当前经验不足，无法发起皇宫挑战。"}}
    end
    角色.当前经验 = 角色.当前经验 - 数额
  else
    类型 = 1
    角色.银子 = tonumber(角色.银子 or 0) or 0
    if 角色.银子 < 数额 then
      return {{序号 = 7, 内容 = "#Y/当前银两不足，无法发起皇宫挑战。"}}
    end
    角色.银子 = 角色.银子 - 数额
  end
  角色.单机皇宫挑战记录 = {
    类型 = 类型,
    数额 = 数额,
    邀战id = 邀战id,
    战书内容 = 战书内容,
    时间 = os.time()
  }
  self:保存当前角色数据(角色)
  return {
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/你已向#R/" .. 邀战id .. "#Y/发出本地皇宫挑战。"}
  }
end

function 本地系统服务:处理刷新天梯排行()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  return {
    {序号 = 49.1, 内容 = 构造单机天梯排行数据(角色)}
  }
end

function 本地系统服务:处理刷新月卡界面()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  return {
    {序号 = 133.1, 内容 = 构造单机月卡刷新数据(角色)}
  }
end

end
