return function(本地道具服务, 共享)
  local 构造重练后装备 = 共享.构造重练后装备
  local 构造打造后装备 = 共享.构造打造后装备
  local 发放装备实例 = 共享.发放装备实例
  local 取佩饰升级后名称 = 共享.取佩饰升级后名称
  local 生成佩饰等级要求 = 共享.生成佩饰等级要求
  local 重新计算单机装备属性 = 共享.重新计算单机装备属性
  local 提升属性组数值 = 共享.提升属性组数值
  local 深拷贝表 = 共享.深拷贝表

  function 本地道具服务:处理装备重练(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 材料 = 道具列表[材料格子]
    if 装备格子 <= 0 or type(装备) ~= "table" or 装备.总类 ~= 2 then
      return {{序号 = 7, 内容 = "#Y/请先放入需要重练的装备。"}}
    end
    local 等级 = tonumber(装备.等级 or 0) or 0
    if 等级 < 11 or 等级 > 16 then
      return {{序号 = 7, 内容 = "#Y/只有高级装备才可以在此重练！"}}
    end
    local 材料需求 = {
      [11] = "千年寒铁",
      [12] = "天外飞石",
      [13] = "盘古精铁",
      [14] = "补天神石",
      [15] = "六魂之玉",
      [16] = "无量琉璃"
    }
    if type(材料) ~= "table" or 材料.名称 ~= 材料需求[等级] then
      return {{序号 = 7, 内容 = "#Y/材料不符。"}}
    elseif 装备.套装 ~= nil then
      return {{序号 = 7, 内容 = "#Y/请先拆除现有套装！"}}
    elseif type(装备.宝石镶嵌) == "table" and #装备.宝石镶嵌 >= 1 then
      return {{序号 = 7, 内容 = "#Y/请先拆除现有宝石！"}}
    end
    local 银子消耗 = 等级 > 13 and 50000 or 20000
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/银子不足，无法重练。"}}
    end
    local 新装备 = 构造重练后装备(装备)
    self.存档:删除道具(当前账号, 角色.数字id, 装备格子)
    self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
    local 成功, 信息 = 发放装备实例(self.存档, 当前账号, 角色.数字id, {
      类型 = "普通装备",
      名称 = 新装备.名称,
      原型 = 新装备
    }, 角色)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法放入重练后的装备。")}}
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 102, 内容 = {}},
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/装备重练成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理打造装备(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料1格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 材料2格子 = type(内容) == "table" and (tonumber(内容.材料2 or 0) or 0) or 0
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 材料1 = 道具列表[材料1格子]
    local 材料2 = 道具列表[材料2格子]
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 装备格子 <= 0 or type(装备) ~= "table" or 装备.总类 ~= 2 then
      return {{序号 = 7, 内容 = "#Y/请先放入需要打造的装备。"}}
    elseif 装备.佩饰 ~= nil then
      return {{序号 = 7, 内容 = "#Y/只有装备才可以在此打造。"}}
    end
    local 等级 = tonumber(装备.等级 or 0) or 0
    local 材料需求 = 等级 <= 10 and "千年寒铁" or ({
      [11] = "天外飞石",
      [12] = "盘古精铁",
      [13] = "补天神石",
      [14] = "六魂之玉",
      [15] = "无量琉璃"
    })[等级]
    if 等级 > 15 then
      return {{序号 = 7, 内容 = "#Y/已经是当前可打造的最高等级了。"}}
    elseif type(材料1) ~= "table" or 材料1.名称 ~= 材料需求 then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif type(材料2) ~= "table" or 材料2.名称 == nil then
      return {{序号 = 7, 内容 = "#Y/请放入第二个打造材料。"}}
    end
    local 银子消耗 = 等级 <= 10 and 50000 or math.floor((2 ^ (等级 - 10)) * 50000)
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/你没有那么多的银两。"}}
    end
    local 新装备 = 构造打造后装备(装备)
    self.存档:删除道具(当前账号, 角色.数字id, 装备格子)
    self.存档:扣减道具(当前账号, 角色.数字id, 材料1格子, 1)
    self.存档:扣减道具(当前账号, 角色.数字id, 材料2格子, 1)
    local 成功, 信息 = 发放装备实例(self.存档, 当前账号, 角色.数字id, {
      类型 = "普通装备",
      名称 = 新装备.名称,
      原型 = 新装备
    }, 角色)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法放入打造后的装备。")}}
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 102, 内容 = {}},
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/打造成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理佩饰升级(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 材料 = 道具列表[材料格子]
    if type(装备) ~= "table" or 装备.佩饰 == nil then
      return {{序号 = 7, 内容 = "#Y/请选择需要升级的佩饰。"}}
    elseif type(材料) ~= "table" or 材料.名称 ~= "补天神石" then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif (tonumber(装备.默契值 or 0) or 0) < (tonumber(装备.默契值上限 or 0) or 0) then
      return {{序号 = 7, 内容 = "#Y/默契值没有达到上限！"}}
    elseif (tonumber(装备.等级 or 0) or 0) >= 7 then
      return {{序号 = 7, 内容 = "#Y/已经达到等级上限。"}}
    elseif 装备.套装 ~= nil then
      return {{序号 = 7, 内容 = "#Y/请先拆除现有套装！"}}
    end
    local 银子消耗 = (tonumber(装备.等级 or 1) or 1) * 400000
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/银子不足，无法升级。"}}
    end
    local 新等级 = (tonumber(装备.等级 or 0) or 0) + 1
    装备.名称 = 取佩饰升级后名称(装备, 新等级)
    装备.等级 = 新等级
    if type(装备.等级要求) ~= "table" then
      装备.等级要求 = {}
    end
    if type(Q_佩饰佩戴要求) == "table" then
      装备.等级要求.转 = Q_佩饰佩戴要求.转 and Q_佩饰佩戴要求.转[新等级] or 装备.等级要求.转
      装备.等级要求.等级 = Q_佩饰佩戴要求.级 and Q_佩饰佩戴要求.级[新等级] or 装备.等级要求.等级
      if tonumber(装备.分类 or 0) ~= 5 and type(装备.属性要求) == "table" and 装备.属性要求.类型 ~= nil then
        装备.属性要求.数值 = Q_佩饰佩戴要求[装备.属性要求.类型] and Q_佩饰佩戴要求[装备.属性要求.类型][新等级] or 装备.属性要求.数值
      end
    else
      装备.等级要求 = 生成佩饰等级要求(新等级)
    end
    装备.默契值 = 1
    装备.默契值上限 = 佩饰默契上限[新等级] or (tonumber(装备.默契值上限 or 0) or 0)
    提升属性组数值(装备.基础属性, 1.18, 1)
    提升属性组数值(装备.附加属性, 1.15, 1)
    self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
    道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    道具列表[装备格子] = 装备
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    self.存档:保存角色(当前账号, 角色)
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
      {序号 = 102, 内容 = {}},
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/佩饰升级成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
