return function(本地道具服务, 共享)
  local 生成状态追踪回包 = 共享.生成状态追踪回包
  local 深拷贝数据 = 共享.深拷贝数据
  local 读取当前道具列表 = 共享.读取当前道具列表

  local function 生成物品唯一标识()
    return tostring(os.time() or 0) .. "_" .. tostring(math.random(100000, 9999999))
  end

function 本地道具服务:处理开始烧香供奉()
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
    return {}
  end
  角色.单机活动 = type(角色.单机活动) == "table" and 角色.单机活动 or {}
  角色.单机活动.烧香次数 = tonumber(角色.单机活动.烧香次数 or 0) or 0
  if 角色.单机活动.烧香次数 >= 3 then
    return {
      {序号 = 7, 内容 = "#Y/供奉活动每日最多领取3次！"}
    }
  elseif (tonumber(角色.等级 or 0) or 0) < 80 then
    return {
      {序号 = 7, 内容 = "#Y/供奉活动等级要求最少80级！"}
    }
  elseif 统计指定名称道具数量(self.存档, 当前账号, 角色.数字id, "香火") < 10 then
    return {
      {序号 = 7, 内容 = "#Y/准备携带够10根#G香火#Y/再来吧！"}
    }
  end
  扣减指定名称道具(self.存档, 当前账号, 角色.数字id, "香火", 10)
  角色.单机活动.烧香次数 = 角色.单机活动.烧香次数 + 1
  角色.单机烧香 = {起始 = os.time(), 次数 = 角色.单机活动.烧香次数}
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 178.2, 内容 = {任务数据 = {起始 = 角色.单机烧香.起始}, 道具 = 统计指定名称道具数量(self.存档, 当前账号, 角色.数字id, "香火"), 烧香开关 = true, 烧香次数 = 角色.单机活动.烧香次数}},
    {序号 = 10, 内容 = 角色}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理取消烧香供奉()
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
    return {}
  end
  if type(角色.单机烧香) == "table" then
    角色.单机烧香.已取消 = true
    self.存档:保存角色(当前账号, 角色)
  end
  return {}
end

function 本地道具服务:处理快捷日常前往(活动键)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
    return {}
  end
  local 配置 = {
    小鬼 = {次数字段 = "每日小鬼", 上限 = 1000, 地图编号 = 1208, x = 76, y = 39, 提示 = "#Y/已为你前往东海渔村。"},
    天庭 = {次数字段 = "每日天庭", 上限 = 600, 地图编号 = 1208, x = 76, y = 39, 提示 = "#Y/已为你前往东海渔村。"},
    鬼王 = {次数字段 = "每日鬼王", 上限 = 800, 地图编号 = 1208, x = 76, y = 39, 提示 = "#Y/已为你前往东海渔村。"},
    修罗 = {次数字段 = "每日修罗", 上限 = 1200, 地图编号 = 1208, x = 76, y = 39, 提示 = "#Y/已为你前往东海渔村。"},
    降魔 = {次数字段 = "降魔次数", 上限 = 1200, 地图编号 = 1208, x = 76, y = 39, 提示 = "#Y/已为你前往东海渔村。"}
  }
  local 当前配置 = 配置[活动键]
  if 当前配置 == nil then
    return {}
  end
  local 已完成 = tonumber(角色[当前配置.次数字段] or 0) or 0
  if 已完成 >= 当前配置.上限 then
    return {
      {序号 = 7, 内容 = "#Y/你今日的该项自动次数已经用完了。"}
    }
  end
  角色.地图数据 = type(角色.地图数据) == "table" and 角色.地图数据 or {}
  角色.地图数据.编号 = 当前配置.地图编号
  角色.地图数据.x = 当前配置.x * 20
  角色.地图数据.y = 当前配置.y * 20
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 7, 内容 = 当前配置.提示},
    {序号 = 10, 内容 = 角色},
    {序号 = 1005, 内容 = {当前配置.地图编号, 角色.地图数据.x, 角色.地图数据.y}},
    {序号 = 1004, 内容 = {}},
    {序号 = 216.2, 内容 = {小鬼 = tonumber(角色.每日小鬼 or 0) or 0, 天庭 = tonumber(角色.每日天庭 or 0) or 0, 鬼王 = tonumber(角色.每日鬼王 or 0) or 0, 修罗 = tonumber(角色.每日修罗 or 0) or 0, 降魔 = tonumber(角色.降魔次数 or 0) or 0}}
  }
  local 追踪回包 = 生成状态追踪回包(角色)
  for i = 1, #追踪回包 do
    回包[#回包 + 1] = 追踪回包[i]
  end
  return 回包
end

function 本地道具服务:处理拆分道具(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 数量 = type(内容) == "table" and (tonumber(内容.数量 or 0) or 0) or 0
  local 格子 = type(内容) == "table" and (tonumber(内容.格子 or 0) or 0) or 0
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 数量 < 1 or 格子 <= 0 then
    return {}
  end
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具 = 道具列表[格子]
  if type(道具) ~= "table" or 道具.名称 == nil then
    return self:处理刷新道具()
  end
  local 当前数量 = tonumber(道具.数量 or 0) or 0
  if 当前数量 <= 数量 or 当前数量 < 1 then
    return {}
  end
  local 空位 = 0
  for i = 1, 144 do
    if 道具列表[i] == nil then
      空位 = i
      break
    end
  end
  if 空位 <= 0 then
    return {
      {序号 = 7, 内容 = "#Y/您身上最少要留1个可用空间"}
    }
  end
  local 新道具 = 深拷贝数据(道具)
  新道具.数量 = 数量
  local 标识 = 生成物品唯一标识()
  新道具.uuid = 标识
  新道具.识别码 = 标识
  道具.数量 = 当前数量 - 数量
  道具列表[格子] = 道具
  道具列表[空位] = 新道具
  self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
  return self:处理刷新道具()
end

function 本地道具服务:处理修改角色名称(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 名称 = type(内容) == "table" and tostring(内容.名称 or 内容.文本 or "") or ""
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
    return {}
  end
  名称 = 名称:gsub("^%s+", ""):gsub("%s+$", "")
  if 名称 == "" then
    return {{序号 = 7, 内容 = "#Y/请输入正常的新昵称"}}
  elseif 名称:find("#", 1, true) ~= nil then
    return {{序号 = 7, 内容 = "#Y/名称不能含有特殊符号。"}}
  elseif 检查单机名称是否重复(self.存档, 当前账号, 角色.数字id, 名称) then
    return {{序号 = 7, 内容 = "#Y/该名称已经被使用！"}}
  end
  local 格子 = 查找单机可消耗道具格子(self.存档, 当前账号, 角色.数字id, "改名卡")
  if 格子 <= 0 then
    return {{序号 = 7, 内容 = "#Y/改名需要改名卡！"}}
  end
  self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
  角色.以前名称 = 角色.名称
  角色.名称 = 名称
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 7, 内容 = "#Y/改名成功！"},
    {序号 = 10, 内容 = 角色},
    {序号 = 153, 内容 = {}}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end
end
