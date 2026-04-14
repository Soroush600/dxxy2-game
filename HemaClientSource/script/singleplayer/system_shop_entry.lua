return function(本地系统服务, 共享)
  local 确保单机点卡市场数据 = 共享.确保单机点卡市场数据
  local 构造单机点卡交易面板数据 = 共享.构造单机点卡交易面板数据
  local 确保变身卡数据 = 共享.确保变身卡数据
  local 构造单机卡片数据 = 共享.构造单机卡片数据
  local 计算卡册空位 = 共享.计算卡册空位
  local 构造单机月卡刷新数据 = 共享.构造单机月卡刷新数据
  local 读取当前账号安全码 = 共享.读取当前账号安全码
  local 构造月卡奖励配置 = 共享.构造月卡奖励配置

function 本地系统服务:处理点卡交易请求(内容)
  if type(内容) == "table" and next(内容) ~= nil then
    return self:处理寄售点卡(内容)
  end
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  return {
    {序号 = 1520, 内容 = 构造单机点卡交易面板数据(角色)}
  }
end

function 本地系统服务:处理寄售点卡(内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  确保单机点卡市场数据(角色)
  local 点数 = tonumber(type(内容) == "table" and 内容.点数 or 0) or 0
  local 单价 = tonumber(type(内容) == "table" and 内容.单价 or 0) or 0
  local 押金 = math.min(100000, tonumber(type(内容) == "table" and 内容.押金 or 0) or (点数 * 50))
  if 点数 <= 0 or 单价 <= 0 then
    return {{序号 = 7, 内容 = "#Y/请输入正确的寄售点数和单价。"}}
  elseif 点数 > (tonumber(角色.点卡点数 or 0) or 0) then
    return {{序号 = 7, 内容 = "#Y/当前可寄售点数不足。"}}
  elseif 押金 > (tonumber(角色.银子 or 0) or 0) then
    return {{序号 = 7, 内容 = "#Y/银子不足，无法支付寄售押金。"}}
  end
  角色.点卡点数 = (tonumber(角色.点卡点数 or 0) or 0) - 点数
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 押金
  角色.点卡寄售[#角色.点卡寄售 + 1] = {
    寄售点数 = 点数,
    寄售价格 = 单价,
    寄售时间 = os.time()
  }
  self:保存当前角色数据(角色)
  return {
    {序号 = 1520.1, 内容 = 构造单机点卡交易面板数据(角色)},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/点卡寄售成功，已支付押金#R/" .. tostring(押金) .. "#Y/两。"}
  }
end

function 本地系统服务:处理购买点卡(内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  确保单机点卡市场数据(角色)
  local 需求点数 = tonumber(type(内容) == "table" and 内容.点数 or 0) or 0
  if 需求点数 <= 0 then
    return {{序号 = 7, 内容 = "#Y/请输入要购买的点数。"}}
  end
  local 剩余需求 = 需求点数
  local 总价 = 0
  table.sort(角色.点卡市场, function(a, b)
    return (tonumber(a.寄售价格 or 0) or 0) < (tonumber(b.寄售价格 or 0) or 0)
  end)
  for i = 1, #角色.点卡市场 do
    local 条目 = 角色.点卡市场[i]
    local 可卖点数 = tonumber(条目.寄售点数 or 0) or 0
    local 单价 = tonumber(条目.寄售价格 or 0) or 0
    if 剩余需求 > 0 and 可卖点数 > 0 and 单价 > 0 then
      local 本次购买 = math.min(剩余需求, 可卖点数)
      总价 = 总价 + 本次购买 * 单价
      剩余需求 = 剩余需求 - 本次购买
    end
  end
  if 剩余需求 > 0 then
    return {{序号 = 7, 内容 = "#Y/当前寄售市场点数不足。"}}
  elseif 总价 > (tonumber(角色.银子 or 0) or 0) then
    return {{序号 = 7, 内容 = "#Y/银子不足，无法购买所选点数。"}}
  end
  local 待扣 = 需求点数
  for i = 1, #角色.点卡市场 do
    local 条目 = 角色.点卡市场[i]
    local 可卖点数 = tonumber(条目.寄售点数 or 0) or 0
    if 待扣 > 0 and 可卖点数 > 0 then
      local 本次购买 = math.min(待扣, 可卖点数)
      条目.寄售点数 = 可卖点数 - 本次购买
      待扣 = 待扣 - 本次购买
    end
  end
  local 新市场 = {}
  for i = 1, #角色.点卡市场 do
    if (tonumber(角色.点卡市场[i].寄售点数 or 0) or 0) > 0 then
      新市场[#新市场 + 1] = 角色.点卡市场[i]
    end
  end
  角色.点卡市场 = 新市场
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 总价
  角色.点卡点数 = (tonumber(角色.点卡点数 or 0) or 0) + 需求点数
  self:保存当前角色数据(角色)
  return {
    {序号 = 1520.1, 内容 = 构造单机点卡交易面板数据(角色)},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/成功购买#R/" .. tostring(需求点数) .. "#Y/点，花费#R/" .. tostring(总价) .. "#Y/两。"}
  }
end

function 本地系统服务:处理充值卡兑换(内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 卡号 = type(内容) == "table" and tostring(内容.卡号 or "") or ""
  local 卡密 = type(内容) == "table" and tostring(内容.卡密 or "") or ""
  local 类型 = tonumber(type(内容) == "table" and 内容.类型 or 1) or 1
  if 卡号 == "" or 卡密 == "" then
    return {{序号 = 7, 内容 = "#Y/请先输入卡号和卡密。"}}
  end
  local 奖励表 = {
    [1] = {累计 = 60000, 点数 = 600, 提示 = "#Y/充值成功，获得#R/600#Y/点数并累计#R/60#Y/元档位。"},
    [2] = {累计 = 100000, 点数 = 1000, 提示 = "#Y/充值成功，获得#R/1000#Y/点数并累计#R/100#Y/元档位。"}
  }
  local 奖励 = 奖励表[类型] or 奖励表[1]
  角色.累计充值 = (tonumber(角色.累计充值 or 0) or 0) + 奖励.累计
  角色.点数 = (tonumber(角色.点数 or 0) or 0) + 奖励.点数
  self:保存当前角色数据(角色)
  return {
    {序号 = 66.1, 内容 = {累计 = tonumber(角色.累计充值 or 0) or 0}},
    {序号 = 216.1, 内容 = {累计充值 = tonumber(角色.累计充值 or 0) or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = 奖励.提示}
  }
end

function 本地系统服务:处理打开打造界面(内容)
  local 事件 = "神兵升级"
  if type(内容) == "table" and 内容.事件 ~= nil and tostring(内容.事件) ~= "" then
    事件 = tostring(内容.事件)
  end
  return {
    {序号 = 111, 内容 = {事件 = 事件}}
  }
end

function 本地系统服务:处理打开解锁输入(内容)
  local 事件 = type(内容) == "table" and tostring(内容.事件 or "") or ""
  if 事件 == "" then
    事件 = "解锁"
  end
  return {
    {序号 = 130, 内容 = {事件 = 事件, 信息 = "请输入安全码！"}},
    {序号 = 38, 内容 = {内容 = "#Y/请输入账号安全码后确认。", 频道 = "xt"}}
  }
end

function 本地系统服务:处理提交解锁密码(内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 当前账号 = self.状态:取账号()
  local 事件 = type(内容) == "table" and tostring(内容.事件 or "") or ""
  local 密码 = type(内容) == "table" and tostring(内容.密码 or "") or ""
  if 事件 == "" then
    事件 = "解锁"
  end
  if 密码 == "" then
    return {
      {序号 = 38, 内容 = {内容 = "#Y/安全码不能为空。", 频道 = "xt"}}
    }
  end
  local 正确安全码 = 读取当前账号安全码(self.存档, 当前账号)
  if 正确安全码 ~= "0" and 密码 ~= 正确安全码 then
    return {
      {序号 = 38, 内容 = {内容 = "#Y/安全码错误，请重新输入。", 频道 = "xt"}}
    }
  end
  if 事件 == "解锁" then
    角色.不可交易 = nil
    self:保存当前角色数据(角色)
    return {
      {序号 = 10, 内容 = 角色},
      {序号 = 38, 内容 = {内容 = "#Y/解除账号保护状态成功！", 频道 = "xt"}}
    }
  end
  return {
    {序号 = 38, 内容 = {内容 = "#Y/单机已受理操作：" .. 事件, 频道 = "xt"}}
  }
end

function 本地系统服务:处理领取月卡类奖励(序号)
  local 角色 = self:取当前角色()
  local 奖励配置 = 构造月卡奖励配置(序号)
  if type(角色) ~= "table" or 奖励配置 == nil then
    return {}
  end
  local 当前账号 = self.状态:取账号()
  local 当前时间 = os.time()
  local 当前日期 = os.date("%Y-%m-%d", 当前时间)
  if (tonumber(角色.月卡时间限制 or 0) or 0) <= 当前时间 then
    return {{序号 = 7, 内容 = "#Y/当前月卡未激活或已过期。"}}
  end
  角色.月卡奖励记录 = type(角色.月卡奖励记录) == "table" and 角色.月卡奖励记录 or {}
  if 序号 == 104.3 and 角色.月卡奖励记录.月卡奖励 == 当前日期 then
    return {{序号 = 7, 内容 = "#Y/今日月卡奖励已经领取过了。"}}
  elseif 序号 ~= 104.3 and 角色.月卡奖励记录[tostring(序号)] == true then
    return {{序号 = 7, 内容 = "#Y/该月卡奖励已经领取过了。"}}
  end

  角色.银子 = (tonumber(角色.银子 or 0) or 0) + (tonumber(奖励配置.银子 or 0) or 0)
  local 回包 = {}
  local 添加成功, 信息
  if type(奖励配置.道具) == "table" then
    添加成功, 信息 = self.存档:添加道具(当前账号, 角色.数字id, 奖励配置.道具)
    if not 添加成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足。")}}
    end
  end

  if 序号 == 104.3 then
    角色.月卡奖励记录.月卡奖励 = 当前日期
    角色.月卡领取 = math.max(0, (tonumber(角色.月卡领取 or 0) or 0) - 1)
  else
    角色.月卡奖励记录[tostring(序号)] = true
  end
  self:保存当前角色数据(角色)

  回包[#回包 + 1] = {序号 = 133.1, 内容 = 构造单机月卡刷新数据(角色)}
  回包[#回包 + 1] = {序号 = 10, 内容 = 角色}
  回包[#回包 + 1] = {序号 = 7, 内容 = 奖励配置.提示}
  if type(奖励配置.道具) == "table" then
    local 道具服务 = require("script/singleplayer/item_service")(self.状态, self.存档)
    local 包裹回包 = 道具服务:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
  end
  return 回包
end

end
