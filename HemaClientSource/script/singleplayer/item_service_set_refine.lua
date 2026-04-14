return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 取装备部位 = 共享.取装备部位
  local 生成套装炼化属性 = 共享.生成套装炼化属性
  local 构造炼化结果数据 = 共享.构造炼化结果数据
  local 深拷贝表 = 共享.深拷贝表

function 本地道具服务:处理套装合成(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = type(内容) == "table" and (tonumber(内容.格子 or 0) or 0) or 0
  local 套装名 = type(内容) == "table" and 内容.套装 or nil
  local 部位 = type(内容) == "table" and (tonumber(内容.部位 or 0) or 0) or 0
  local 品质 = type(内容) == "table" and (tonumber(内容.玉符 or 0) or 0) or 0
  if 格子 <= 0 or type(套装名) ~= "string" or 套装名 == "" or 部位 <= 0 or 品质 < 1 or 品质 > 5 then
    return {}
  end
  local 套装库 = 取套装库()
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 装备 = 道具列表[格子]
  local 品质名 = 套装品质名称[品质]
  if type(装备) ~= "table" or 装备.总类 ~= 2 then
    return {{序号 = 7, 内容 = "#Y/该道具不存在或不能用于套装合成。"}}
  elseif 装备.新手装备 ~= nil then
    return {{序号 = 7, 内容 = "#Y/新手装备不可以进行此操作！"}}
  elseif 装备.套装 ~= nil then
    return {{序号 = 7, 内容 = "#Y/请先拆除现有套装！"}}
  elseif type(套装库) ~= "table" or type(套装库[套装名]) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/当前套装数据不可用。"}}
  elseif (角色.积分组[品质名] or 0) < 套装拆除返还玉符[品质] then
    return {{序号 = 7, 内容 = "#Y/你没有那么多玉符！"}}
  elseif (tonumber(角色.银子 or 0) or 0) < 套装合成银子消耗[品质] then
    return {{序号 = 7, 内容 = "#Y/你没有那么多银两！"}}
  end
  local 装备部位 = 取装备部位(装备, 角色.装备)
  if 装备部位 ~= 部位 then
    return {{序号 = 7, 内容 = "#Y/请选择对应部位的装备合成！"}}
  end
  角色.积分组[品质名] = (角色.积分组[品质名] or 0) - 套装拆除返还玉符[品质]
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 套装合成银子消耗[品质]
  装备.套装 = {名称 = 套装名, 等级 = 品质}
  装备.套装属性 = nil
  道具列表[格子] = 装备
  self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 151, 内容 = {}},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 140, 内容 = 角色.玉符列表 or {}},
    {序号 = 7, 内容 = "#Y/套装合成成功。"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理套装炼化(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = type(内容) == "table" and (tonumber(内容.格子 or 0) or 0) or 0
  if 格子 <= 0 then
    return {}
  end
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 装备 = 道具列表[格子]
  if type(装备) ~= "table" or 装备.总类 ~= 2 or type(装备.套装) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/请先选择已经完成套装合成的装备。"}}
  end
  local 等级 = tonumber(装备.套装.等级 or 1) or 1
  local 银子消耗 = 套装炼化银子消耗[等级] or 15000
  local 九玄玉符消耗 = 套装炼化玉符消耗[等级] or 2
  if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/你没有那么多的银两！"}}
  elseif 统计指定名称道具数量(self.存档, 当前账号, 角色.数字id, "九玄玉符") < 九玄玉符消耗 then
    return {{序号 = 7, 内容 = "#Y/需要" .. tostring(九玄玉符消耗) .. "个九玄玉符才可以"}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  扣减指定名称道具(self.存档, 当前账号, 角色.数字id, "九玄玉符", 九玄玉符消耗)
  装备.套装属性 = 生成套装炼化属性(取装备部位(装备, 角色.装备), 等级)
  道具列表[格子] = 装备
  self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 156, 内容 = 装备.套装属性},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/套装炼化成功。"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理套装拆除(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = type(内容) == "table" and (tonumber(内容.格子 or 0) or 0) or 0
  if 格子 <= 0 then
    return {}
  end
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 装备 = 道具列表[格子]
  if type(装备) ~= "table" or 装备.总类 ~= 2 or type(装备.套装) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/没有套装效果"}}
  end
  local 等级 = tonumber(装备.套装.等级 or 1) or 1
  local 品质名 = 套装品质名称[等级]
  local 银子消耗 = 套装拆除银子消耗[等级] or 500000
  if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/你没有那么多银两！"}}
  end
  装备.套装 = nil
  装备.套装属性 = nil
  角色.积分组[品质名] = (tonumber(角色.积分组[品质名] or 0) or 0) + (套装拆除返还玉符[等级] or 0)
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  道具列表[格子] = 装备
  self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 151, 内容 = {}},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 140, 内容 = 角色.玉符列表 or {}},
    {序号 = 7, 内容 = "#Y/获得了" .. tostring(品质名) .. "玉符*" .. tostring(套装拆除返还玉符[等级] or 0)}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理普通装备炼化(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 装备 = 道具列表[格子]
  if 格子 <= 0 or type(装备) ~= "table" or 装备.总类 ~= 2 then
    return {{序号 = 7, 内容 = "#Y/请先放入需要炼化的装备。"}}
  end
  local 材料列表, 错误 = 取材料列表(self.存档, 当前账号, 角色.数字id, 内容)
  if 材料列表 == nil or #材料列表 == 0 then
    return {{序号 = 7, 内容 = 错误 or "#Y/炼化材料不足。"}}
  elseif (tonumber(角色.银子 or 0) or 0) < 10000 then
    return {{序号 = 7, 内容 = "#Y/银两不足，无法进行装备炼化。"}}
  end
  for i = 1, #材料列表 do
    扣减指定格子数量(self.存档, 当前账号, 角色.数字id, 材料列表[i].格子, 材料列表[i].消耗数量)
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 10000
  self.存档:保存角色(当前账号, 角色)
  local 待确认 = {
    类型 = "装备",
    格子 = 格子,
    新数据 = 构造炼化结果数据("装备", 装备, 材料列表)
  }
  if type(待确认.新数据) ~= "table" then
    self.状态:清理待确认炼化()
    return {{序号 = 7, 内容 = "#Y/当前炼化结果异常，请重新炼化后再试。"}}
  end
  self.状态:设置待确认炼化(待确认)
  local 回包 = {
    {序号 = 103, 内容 = 待确认.新数据},
    {序号 = 103.1, 内容 = 深拷贝表(待确认.新数据.特技 or {})},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end
end
