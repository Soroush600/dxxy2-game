return function(本地系统服务, 共享)
  local 规范双倍时间数据 = 共享.规范双倍时间数据
  local 生成追踪回包 = 共享.生成追踪回包
  local 取双倍时间分钟数 = 共享.取双倍时间分钟数
  local 确保单机扩展数据 = 共享.确保单机扩展数据

function 本地系统服务:处理打开双倍时间()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    self.状态:清理对话上下文()
    return {}
  end
  规范双倍时间数据(角色)
  self.状态:设置对话上下文({类型 = "双倍时间领取"})
  self:保存当前角色数据(角色)
  return {{
    序号 = 1501,
    内容 = {
      名称 = "一品侍卫",
      模型 = "一品侍卫",
      对话 = "今日剩余双倍时间:#G/" .. tostring(角色.双倍时间数据.可领) .. "小时！#\n你要领取多少双倍时间？双倍时间宝贵，切勿浪费哦！",
      选项 = {"领取一小时双倍时间", "领取俩小时双倍时间", "领取四小时双倍时间", "我要冻结双倍时间（10000两）", "我要恢复双倍时间", "什么也不做"}
    }
  }}
end

function 本地系统服务:处理双倍时间选择(事件)
  local 角色 = self:取当前角色()
  self.状态:清理对话上下文()
  if type(角色) ~= "table" then
    return {}
  end
  规范双倍时间数据(角色)
  local 数据 = 角色.双倍时间数据
  local 请求时长 = ({
    ["领取一小时双倍时间"] = 1,
    ["领取俩小时双倍时间"] = 2,
    ["领取四小时双倍时间"] = 4
  })[事件]
  if 请求时长 ~= nil then
    if (tonumber(数据.冻结 or 0) or 0) > 0 then
      return {{序号 = 7, 内容 = "#Y/你还有冻结中的双倍时间，请先恢复后再领取。"}}
    end
    local 可领 = tonumber(数据.可领 or 0) or 0
    if 可领 <= 0 then
      return {{序号 = 7, 内容 = "#Y/你今天已经没有可领取的双倍时间了。"}}
    end
    local 实际领取 = math.min(请求时长, 可领)
    local 当前 = os.time()
    local 旧状态 = type(角色.双倍时间状态) == "table" and 角色.双倍时间状态 or nil
    local 起始 = 当前
    if type(旧状态) == "table" then
      local 原结束 = tonumber(旧状态.结束时间 or 0) or 0
      local 原起始 = tonumber(旧状态.起始时间 or 当前) or 当前
      if 原结束 > 当前 then
        起始 = 原起始 > 0 and 原起始 or 当前
        当前 = 原结束
      end
    end
    角色.双倍时间状态 = {
      起始时间 = 起始,
      结束时间 = 当前 + 实际领取 * 3600
    }
    数据.可领 = 可领 - 实际领取
    数据.间隔 = os.time()
    self:保存当前角色数据(角色)
    local 提示 = "#Y/你成功领取了#R/" .. tostring(实际领取) .. "#Y/小时双倍时间。"
    if 实际领取 < 请求时长 then
      提示 = "#Y/你今日剩余双倍时间不足，已自动为你领取#R/" .. tostring(实际领取) .. "#Y/小时。"
    end
    local 回包 = {
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = 提示}
    }
    local 追踪回包 = 生成追踪回包(角色)
    for i = 1, #追踪回包 do
      回包[#回包 + 1] = 追踪回包[i]
    end
    return 回包
  elseif 事件 == "我要冻结双倍时间（10000两）" then
    local 剩余分钟 = 取双倍时间分钟数(角色)
    if 剩余分钟 <= 0 then
      return {{
        序号 = 1501,
        内容 = {名称 = "一品侍卫", 模型 = "一品侍卫", 对话 = "你都没有领双，怎么给你冻结#24"}
      }}
    elseif (tonumber(角色.银子 or 0) or 0) < 10000 then
      return {{序号 = 7, 内容 = "#Y/没有钱，我很难为你办事啊"}}
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 10000
    数据.冻结 = 剩余分钟
    数据.间隔 = os.time()
    角色.双倍时间状态 = nil
    self:保存当前角色数据(角色)
    local 回包 = {
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/已经帮你冻结了#R/" .. tostring(数据.冻结) .. "#Y/分钟的双倍时间。记得在24点前解冻，否则所冻结的双倍时间将被直接清空。"}
    }
    local 追踪回包 = 生成追踪回包(角色)
    for i = 1, #追踪回包 do
      回包[#回包 + 1] = 追踪回包[i]
    end
    return 回包
  elseif 事件 == "我要恢复双倍时间" then
    local 冻结分钟 = tonumber(数据.冻结 or 0) or 0
    if 冻结分钟 <= 0 then
      return {{
        序号 = 1501,
        内容 = {名称 = "一品侍卫", 模型 = "一品侍卫", 对话 = "你都没有冻结双倍时间，怎么给你恢复#24"}
      }}
    end
    local 当前 = os.time()
    角色.双倍时间状态 = {
      起始时间 = 当前,
      结束时间 = 当前 + 冻结分钟 * 60
    }
    数据.冻结 = 0
    数据.间隔 = 当前
    self:保存当前角色数据(角色)
    local 回包 = {
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/已经为你恢复冻结的双倍时间。"}
    }
    local 追踪回包 = 生成追踪回包(角色)
    for i = 1, #追踪回包 do
      回包[#回包 + 1] = 追踪回包[i]
    end
    return 回包
  end
  return {}
end

function 本地系统服务:处理日历快捷传送(序号)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  return {}
end

function 本地系统服务:处理打开快捷日常()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 数据 = {
    小鬼 = tonumber(角色.每日小鬼 or 0) or 0,
    天庭 = tonumber(角色.每日天庭 or 0) or 0,
    鬼王 = tonumber(角色.每日鬼王 or 0) or 0,
    修罗 = tonumber(角色.每日修罗 or 0) or 0,
    降魔 = tonumber(角色.降魔次数 or 0) or 0
  }
  return {
    {序号 = 216.2, 内容 = 数据}
  }
end

function 本地系统服务:处理打开累计充值()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  return {
    {序号 = 216.1, 内容 = {累计充值 = tonumber(角色.累计充值 or 0) or 0}}
  }
end

function 本地系统服务:处理领取累计礼包(礼包序号)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 当前账号 = self.状态:取账号()
  local 条件 = {60000, 100000, 200000, 300000, 500000, 700000, 800000, 1000000, 1200000, 1500000, 1800000, 2000000, 2500000, 3000000}
  local 礼包名 = {"礼包60", "礼包100", "礼包200", "礼包300", "礼包500", "礼包700", "礼包800", "礼包1000", "礼包1200", "礼包1500", "礼包1800", "礼包2000", "礼包2500", "礼包3000"}
  local 需要积分 = 条件[礼包序号]
  local 名称 = 礼包名[礼包序号]
  if 需要积分 == nil or 名称 == nil then
    return {}
  end
  if 角色.累计礼包[礼包序号] == true then
    return {{序号 = 7, 内容 = "#Y/该礼包已被领取！"}}
  elseif (tonumber(角色.累计充值 or 0) or 0) < 需要积分 then
    return {{序号 = 7, 内容 = "#Y/该礼包需要积分" .. tostring(需要积分) .. "才能领取!"}}
  end
  local 成功, 信息 = self.存档:添加道具(当前账号, 角色.数字id, {名称 = 名称, 数量 = 1})
  if not 成功 then
    return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "物品已满，无法领取！")}}
  end
  角色.累计礼包[礼包序号] = true
  self:保存当前角色数据(角色)
  local 回包 = {
    {序号 = 7, 内容 = "#Y/领取成功！"},
    {序号 = 10, 内容 = 角色},
    {序号 = 216.1, 内容 = {累计充值 = tonumber(角色.累计充值 or 0) or 0}}
  }
  local 道具服务 = require("script/singleplayer/item_service")(self.状态, self.存档)
  local 包裹回包 = 道具服务:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地系统服务:处理打开快捷积分兑换(事件)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  return {
    {序号 = 128, 内容 = {事件 = 事件}},
    {序号 = 129, 内容 = 角色.积分组 or {}}
  }
end

function 本地系统服务:处理打开充值界面()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  return {
    {序号 = 66.1, 内容 = {累计 = tonumber(角色.累计充值 or 0) or 0}}
  }
end

function 本地系统服务:保存当前角色数据(角色数据)
  local 当前账号 = self.状态:取账号()
  if type(当前账号) ~= "string" or 当前账号 == "" then
    return
  end
  self.状态:设置角色(角色数据)
  self.存档:保存角色(当前账号, 角色数据)
end

function 本地系统服务:取当前角色()
  local 角色 = self.状态:取角色()
  if type(角色) ~= "table" then
    return nil
  end
  确保单机扩展数据(角色)
  return 角色
end

end
