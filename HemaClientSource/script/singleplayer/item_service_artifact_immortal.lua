return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 构造炼化结果数据 = 共享.构造炼化结果数据
  local 生成剩余次数数据 = 共享.生成剩余次数数据
  local 构造仙器道具 = 共享.构造仙器道具
  local 发放装备实例 = 共享.发放装备实例
  local 重新计算单机装备属性 = 共享.重新计算单机装备属性
  local 生成仙器附加属性 = 共享.生成仙器附加属性
  local 生成基础随机属性 = 共享.生成基础随机属性
  local 深拷贝表 = 共享.深拷贝表

function 本地道具服务:处理神兵炼化(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
  local 材料格子 = type(内容) == "table" and (tonumber(内容.材料格子 or 内容.材料1 or 0) or 0) or 0
  local 保留 = type(内容) == "table" and 内容.保留 or nil
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 装备 = 道具列表[格子]
  local 材料 = 道具列表[材料格子]
  if 格子 <= 0 or type(装备) ~= "table" or 装备.总类 ~= 2 then
    return {{序号 = 7, 内容 = "#Y/请先放入需要炼化的神兵。"}}
  elseif 装备.神兵 == nil then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif 装备.套装 ~= nil then
    return {{序号 = 7, 内容 = "#Y/请先拆除现有套装！"}}
  elseif 材料格子 <= 0 or type(材料) ~= "table" or 材料.名称 ~= "神兵石" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif (tonumber(角色.银子 or 0) or 0) < 150000 then
    return {{序号 = 7, 内容 = "#Y/银子不足，无法重练。"}}
  end
  self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 150000
  self.存档:保存角色(当前账号, 角色)
  local 材料列表 = {{
    格子 = 材料格子,
    消耗数量 = 1,
    剩余数量 = math.max(0, (tonumber(材料.数量 or 1) or 1) - 1)
  }}
  local 需要确认 = type(装备.炼化属性) == "table" and #装备.炼化属性 > 0 and (保留 == true or 保留 == 1 or 保留 == "1")
  if 需要确认 then
    local 待确认 = {
      类型 = "神兵",
      格子 = 格子,
      新数据 = 构造炼化结果数据("神兵", 装备, 材料列表)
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
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/炼化成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
  local 新数据 = 构造炼化结果数据("神兵", 装备, 材料列表)
  装备.炼化属性 = 深拷贝表(新数据.新属性 or {})
  道具列表[格子] = 装备
  self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
  if 角色.装备 ~= nil then
    for 部位, 穿戴装备 in pairs(角色.装备) do
      if type(穿戴装备) == "table" and 穿戴装备.识别码 ~= nil and 穿戴装备.识别码 == 装备.识别码 then
        角色.装备[部位] = 装备
        重新计算单机装备属性(角色)
        self.存档:保存角色(当前账号, 角色)
        break
      end
    end
  end
  local 回包 = {
    {序号 = 103, 内容 = {新属性 = 深拷贝表(装备.炼化属性 or {}), 特技 = 深拷贝表(装备.特技 or {}), 状态 = 1, 剩余次数 = 生成剩余次数数据(材料列表), 事件 = "神兵"}},
    {序号 = 103.1, 内容 = 深拷贝表(装备.特技 or {})},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/炼化成功。"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理灌输灵气(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 仙器格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
  local 八荒格子 = type(内容) == "table" and (tonumber(内容.材料格子 or 0) or 0) or 0
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 仙器 = 道具列表[仙器格子]
  local 八荒 = 道具列表[八荒格子]
  if type(八荒) ~= "table" or 八荒.名称 ~= "八荒遗风" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif type(仙器) ~= "table" or 仙器.总类 ~= 2 or 仙器.仙器 == nil or (tonumber(仙器.等级 or 0) or 0) ~= 18 then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif 仙器.新手装备 ~= nil then
    return {{序号 = 7, 内容 = "#Y/新手装备无法操作！"}}
  end
  八荒.阶数 = tonumber(八荒.阶数 or 0) or 0
  if 八荒.阶数 ~= 0 and 八荒.阶数 ~= (tonumber(仙器.阶数 or 0) or 0) then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  end
  local 灵气上限 = {[1] = 8, [2] = 8, [3] = 6, [4] = 5, [5] = 3}
  local 当前上限 = 灵气上限[八荒.阶数] or 8
  if 八荒.阶数 >= 6 or (tonumber(八荒.灵气 or 0) or 0) >= 当前上限 then
    return {{序号 = 7, 内容 = "#Y/当前八荒遗风无法继续灌输灵气。"}}
  end
  local 银子消耗 = ({[2] = 250000, [3] = 800000, [4] = 1600000, [5] = 3200000})[八荒.阶数] or 100000
  if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/你没有那么多的银两。"}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  if 八荒.灵气 == nil then
    八荒.灵气 = 1
    八荒.阶数 = tonumber(仙器.阶数 or 0) or 0
    八荒.ph = 仙器.ph
  else
    八荒.灵气 = (tonumber(八荒.灵气 or 0) or 0) + 1
  end
  道具列表[八荒格子] = 八荒
  道具列表[仙器格子] = nil
  self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 114, 内容 = {}},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/灌输灵气成功。"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理仙器重铸(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
  local 材料格子 = type(内容) == "table" and (tonumber(内容.材料格子 or 0) or 0) or 0
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 装备 = 道具列表[格子]
  local 材料 = 道具列表[材料格子]
  if type(装备) ~= "table" or 装备.总类 ~= 2 or 装备.仙器 == nil then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif type(材料) ~= "table" or (材料.名称 ~= "悔梦石" and 材料.名称 ~= "高级悔梦石") then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif 装备.套装 ~= nil then
    return {{序号 = 7, 内容 = "#Y/请先拆除现有套装！"}}
  elseif type(装备.宝石镶嵌) == "table" and #装备.宝石镶嵌 >= 1 then
    return {{序号 = 7, 内容 = "#Y/请先拆除现有宝石！"}}
  elseif 装备.新手装备 ~= nil then
    return {{序号 = 7, 内容 = "#Y/新手装备无法操作！"}}
  elseif (tonumber(角色.银子 or 0) or 0) < 200000 then
    return {{序号 = 7, 内容 = "#Y/你没有那么多的银两。"}}
  end
  local 名称 = 装备.名称
  if 材料.名称 == "悔梦石" then
    local 名称池 = Q_仙器名称表 or 本地仙器名称表
    if type(名称池) == "table" and #名称池 > 0 then
      名称 = 名称池[math.random(1, #名称池)]
    end
  end
  local 新仙器, 信息 = 构造仙器道具(名称, tonumber(装备.阶数 or 1) or 1)
  if 新仙器 == nil then
    return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "仙器重铸失败。")}}
  end
  新仙器.ph = 装备.ph or 新仙器.ph
  if 装备.不可交易 ~= nil then
    新仙器.不可交易 = 装备.不可交易
  end
  self.存档:删除道具(当前账号, 角色.数字id, 格子)
  self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
  local 成功, 结果 = 发放装备实例(self.存档, 当前账号, 角色.数字id, {
    类型 = "仙器",
    名称 = 新仙器.名称,
    阶数 = tonumber(新仙器.阶数 or 装备.阶数 or 1) or 1,
    不可交易 = 新仙器.不可交易,
    原型 = 新仙器
  }, 角色)
  if not 成功 then
    return {{序号 = 7, 内容 = "#Y/" .. tostring(结果 or "包裹空间不足，无法放入重铸后的仙器。")}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 200000
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 114, 内容 = {}},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/仙器重铸成功。"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理合成九煅毡(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子1 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
  local 格子2 = type(内容) == "table" and (tonumber(内容.材料格子 or 0) or 0) or 0
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具1 = 道具列表[格子1]
  local 道具2 = 道具列表[格子2]
  if type(道具1) ~= "table" or type(道具2) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  end
  local 名称 = 道具1.名称
  if 名称 ~= "破损九煅毡" and 名称 ~= "普通九煅毡" and 名称 ~= "优质九煅毡" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif 道具2.名称 ~= 名称 then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  end
  local 银子消耗 = ({["破损九煅毡"] = 50000, ["普通九煅毡"] = 100000, ["优质九煅毡"] = 200000})[名称] or 50000
  local 结果名称 = ({["破损九煅毡"] = "普通九煅毡", ["普通九煅毡"] = "优质九煅毡", ["优质九煅毡"] = "神品九煅毡"})[名称]
  if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/你没有那么多的银两。"}}
  elseif 结果名称 == nil then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  end
  self.存档:删除道具(当前账号, 角色.数字id, 格子1)
  self.存档:删除道具(当前账号, 角色.数字id, 格子2)
  local 添加成功, 信息 = self.存档:添加道具(当前账号, 角色.数字id, {
    名称 = 结果名称,
    总类 = 13,
    分类 = 0,
    子类 = 0,
    可叠加 = true,
    数量 = 1
  })
  if not 添加成功 then
    return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法放入合成后的九煅毡。")}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 114.1, 内容 = {}},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/九煅毡合成成功。"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理仙器炼化(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
  local 材料格子 = type(内容) == "table" and (tonumber(内容.材料格子 or 0) or 0) or 0
  local 保留 = type(内容) == "table" and 内容.保留 or nil
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 装备 = 道具列表[格子]
  local 材料 = 道具列表[材料格子]
  if 格子 <= 0 or type(装备) ~= "table" or 装备.总类 ~= 2 then
    return {{序号 = 7, 内容 = "#Y/请先放入需要炼化的仙器。"}}
  elseif 装备.仙器 == nil then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif 装备.新手装备 ~= nil then
    return {{序号 = 7, 内容 = "#Y/新手装备无法操作！"}}
  elseif type(材料) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif 材料.仙器 == nil and 材料.名称 ~= "仙器精华" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif 材料.仙器 ~= nil and (tonumber(材料.阶数 or 0) or 0) > 1 then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif (tonumber(角色.银子 or 0) or 0) < 100000 then
    return {{序号 = 7, 内容 = "#Y/你没有那么多的银两。"}}
  end
  self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 100000
  self.存档:保存角色(当前账号, 角色)
  local 材料列表 = {{
    格子 = 材料格子,
    消耗数量 = 1,
    剩余数量 = math.max(0, (tonumber(材料.数量 or 1) or 1) - 1)
  }}
  local 需要确认 = type(装备.炼化属性) == "table" and #装备.炼化属性 > 0 and not (保留 == 0 or 保留 == "0" or 保留 == false)
  if 需要确认 then
    local 待确认 = {
      类型 = "仙器",
      格子 = 格子,
      新数据 = 构造炼化结果数据("仙器", 装备, 材料列表)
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
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/炼化成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
  local 新数据 = 构造炼化结果数据("仙器", 装备, 材料列表)
  装备.炼化属性 = 深拷贝表(新数据.新属性 or {})
  装备.特技 = 深拷贝表(新数据.特技 or {})
  道具列表[格子] = 装备
  self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
  if 角色.装备 ~= nil then
    for 部位, 穿戴装备 in pairs(角色.装备) do
      if type(穿戴装备) == "table" and 穿戴装备.识别码 ~= nil and 穿戴装备.识别码 == 装备.识别码 then
        角色.装备[部位] = 装备
        重新计算单机装备属性(角色)
        self.存档:保存角色(当前账号, 角色)
        break
      end
    end
  end
  local 回包 = {
    {序号 = 103, 内容 = {新属性 = 深拷贝表(装备.炼化属性 or {}), 特技 = 深拷贝表(装备.特技 or {}), 状态 = 1, 剩余次数 = 生成剩余次数数据(材料列表), 事件 = "仙器"}},
    {序号 = 103.1, 内容 = 深拷贝表(装备.特技 or {})},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/炼化成功。"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理神兵升级(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
  local 材料格子 = type(内容) == "table" and (tonumber(内容.材料格子 or 0) or 0) or 0
  local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
  local 装备 = 道具列表[装备格子]
  local 材料 = 道具列表[材料格子]
  if type(装备) ~= "table" or 装备.神兵 == nil then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif type(材料) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif (tonumber(装备.阶数 or 0) or 0) >= 6 then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif (tonumber(装备.阶数 or 0) or 0) == 1 and 材料.名称 ~= "千年寒铁" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif (tonumber(装备.阶数 or 0) or 0) == 2 and 材料.名称 ~= "天外飞石" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif (tonumber(装备.阶数 or 0) or 0) == 3 and 材料.名称 ~= "盘古精铁" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif (tonumber(装备.阶数 or 0) or 0) == 4 and 材料.名称 ~= "补天神石" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif (tonumber(装备.阶数 or 0) or 0) == 5 and 材料.名称 ~= "六魂之玉" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif 装备.套装 ~= nil then
    return {{序号 = 7, 内容 = "#Y/请先拆除现有套装！"}}
  end
  local 原阶数 = tonumber(装备.阶数 or 0) or 0
  local 银子消耗 = 2 ^ math.max(0, 原阶数 - 1) * 100000
  if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/你没有那么多的银两。"}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
  local 升级后阶数 = 原阶数 + 1
  装备.阶数 = 升级后阶数
  for i = 1, #(装备.基础属性 or {}) do
    local 属性 = 装备.基础属性[i]
    local 当前值 = type(属性) == "table" and tonumber(属性.数值 or 0) or nil
    if 当前值 ~= nil and 原阶数 > 0 then
      if type(取数值类型) == "function" and 取数值类型(属性.类型) then
        属性.数值 = math.max(1, math.floor(当前值 / 原阶数) * 升级后阶数)
      else
        属性.数值 = 当前值 / 原阶数 * 升级后阶数
      end
    end
  end
  local 成功几率 = {[2] = 90, [3] = 80, [4] = 50, [5] = 40, [6] = 20}
  local 升级成功 = (math.random(100) <= (成功几率[升级后阶数] or 20))
  if 升级成功 then
    道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    道具列表[装备格子] = 装备
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    if 角色.装备 ~= nil then
      for 部位, 穿戴装备 in pairs(角色.装备) do
        if type(穿戴装备) == "table" and 穿戴装备.识别码 ~= nil and 穿戴装备.识别码 == 装备.识别码 then
          角色.装备[部位] = 装备
          重新计算单机装备属性(角色)
          break
        end
      end
    end
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 115, 内容 = {}},
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/升级成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
  self.存档:删除道具(当前账号, 角色.数字id, 装备格子)
  if 角色.装备 ~= nil then
    for 部位, 穿戴装备 in pairs(角色.装备) do
      if type(穿戴装备) == "table" and 穿戴装备.识别码 ~= nil and 穿戴装备.识别码 == 装备.识别码 then
        角色.装备[部位] = nil
        重新计算单机装备属性(角色)
        break
      end
    end
  end
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 115, 内容 = {}},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/由于你强行锻造神兵，使原来并不完美的神兵加速损坏，你的神兵消失了。"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

function 本地道具服务:处理佩饰重炼(内容)
end
end


