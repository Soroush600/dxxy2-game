return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 生成护身符洗练基础属性 = 共享.生成护身符洗练基础属性
  local 计算护身符属性数值 = 共享.计算护身符属性数值
  local 重新计算单机装备属性 = 共享.重新计算单机装备属性
  local 构造炼化结果数据 = 共享.构造炼化结果数据
  local 生成剩余次数数据 = 共享.生成剩余次数数据
  local 深拷贝表 = 共享.深拷贝表

  function 本地道具服务:处理护身符洗练(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料1格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 材料2格子 = type(内容) == "table" and (tonumber(内容.材料2 or 0) or 0) or 0
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 材料1 = 道具列表[材料1格子]
    local 材料2 = 道具列表[材料2格子]
    if 装备格子 <= 0 or type(装备) ~= "table" or 装备.总类 ~= 2 then
      return {{序号 = 7, 内容 = "#Y/请先放入需要洗练的护身符。"}}
    elseif 材料1格子 <= 0 or type(材料1) ~= "table" or 材料1.名称 ~= "补天神石" then
      return {{序号 = 7, 内容 = "#Y/洗练材料不足，缺少补天神石。"}}
    elseif 材料2格子 <= 0 or type(材料2) ~= "table" or 材料2.名称 ~= "内丹精华" then
      return {{序号 = 7, 内容 = "#Y/洗练材料不足，缺少内丹精华。"}}
    end
    local 品质上限 = tonumber(装备.品质 or 1) or 1
    local 品质下限 = math.max(1, 品质上限 - 200)
    local 新品质 = math.random(品质下限, 品质上限)
    if math.random(1, 100) <= 50 then
      新品质 = 品质上限
    end
    local 等级 = tonumber(装备.等级 or 1) or 1
    装备.基础属性 = 生成护身符洗练基础属性(等级, 新品质)
    if type(装备.附加属性) == "table" then
      for i = 1, #装备.附加属性 do
        local 属性 = 装备.附加属性[i]
        if type(属性) == "table" and 属性.类型 ~= nil and 属性.满属性基础 ~= nil then
          属性.数值 = 计算护身符属性数值(属性.类型, 属性.满属性基础, 等级, 新品质)
        end
      end
    end
    装备.品质 = 新品质
    self.存档:扣减道具(当前账号, 角色.数字id, 材料1格子, 1)
    self.存档:扣减道具(当前账号, 角色.数字id, 材料2格子, 1)
    道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    道具列表[装备格子] = 装备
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
    local 剩余次数 = {
      {序号 = 1, 次数 = type(道具列表[材料1格子]) == "table" and (tonumber(道具列表[材料1格子].数量 or 1) or 1) or 0},
      {序号 = 2, 次数 = type(道具列表[材料2格子]) == "table" and (tonumber(道具列表[材料2格子].数量 or 1) or 1) or 0}
    }
    table.sort(剩余次数, function(a, b)
      return (tonumber(a.次数 or 0) or 0) > (tonumber(b.次数 or 0) or 0)
    end)
    local 回包 = {
      {
        序号 = 103,
        内容 = {
          事件 = "护身符洗练",
          状态 = 1,
          剩余次数 = 剩余次数,
          新基础属性 = 深拷贝表(装备.基础属性 or {}),
          新附加属性 = 深拷贝表(装备.附加属性 or {}),
          品质 = 装备.品质
        }
      },
      {序号 = 7, 内容 = "#Y/护身符洗练成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理装备炼器(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料1格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 材料2格子 = type(内容) == "table" and (tonumber(内容.材料2 or 0) or 0) or 0
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 装备 = 道具列表[装备格子]
    local 材料1 = 道具列表[材料1格子]
    local 材料2 = 材料2格子 > 0 and 道具列表[材料2格子] or nil
    if 装备格子 <= 0 or type(装备) ~= "table" or 装备.总类 ~= 2 then
      return {{序号 = 7, 内容 = "#Y/请先放入需要炼器的装备。"}}
    elseif tonumber(装备.分类 or 0) ~= 3 or 装备.佩饰 ~= nil then
      return {{序号 = 7, 内容 = "#Y/当前装备无法进行炼器。"}}
    elseif (tonumber(装备.等级 or 0) or 0) < 11 then
      return {{序号 = 7, 内容 = "#Y/装备等级不足，无法进行炼器。"}}
    elseif 装备.开光 == nil then
      return {{序号 = 7, 内容 = "#Y/装备尚未开光，无法进行该操作！"}}
    elseif type(材料1) ~= "table" or 材料1.名称 ~= "落魂砂" then
      return {{序号 = 7, 内容 = "#Y/炼器材料不足，缺少落魂砂。"}}
    elseif (tonumber(材料1.数量 or 1) or 1) < 3 then
      return {{序号 = 7, 内容 = "#Y/落魂砂数量不足。"}}
    elseif 材料2格子 > 0 and (type(材料2) ~= "table" or 材料2.名称 ~= "神功笔录") then
      return {{序号 = 7, 内容 = "#Y/辅助材料不符，必须使用神功笔录。"}}
    end
    local 银子消耗 = 材料2格子 > 0 and 500000 or 100000
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/银两不足，无法进行装备炼器。"}}
    end
    self.存档:扣减道具(当前账号, 角色.数字id, 材料1格子, 3)
    if 材料2格子 > 0 then
      self.存档:扣减道具(当前账号, 角色.数字id, 材料2格子, 1)
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    self.存档:保存角色(当前账号, 角色)
    local 材料列表 = {
      {
        格子 = 材料1格子,
        消耗数量 = 3,
        剩余数量 = math.max(0, (tonumber(材料1.数量 or 1) or 1) - 3)
      }
    }
    if 材料2格子 > 0 then
      材料列表[#材料列表 + 1] = {
        格子 = 材料2格子,
        消耗数量 = 1,
        剩余数量 = math.max(0, (tonumber(材料2.数量 or 1) or 1) - 1)
      }
    end
    if 材料2格子 > 0 then
      local 待确认 = {
        类型 = "炼器",
        格子 = 装备格子,
        新数据 = 构造炼化结果数据("炼器", 装备, 材料列表)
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
    local 新属性 = 构造炼化结果数据("炼器", 装备, 材料列表).新属性 or {}
    装备.炼器属性 = 深拷贝表(新属性)
    道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    道具列表[装备格子] = 装备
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
      {
        序号 = 103,
        内容 = {
          新属性 = 深拷贝表(装备.炼器属性 or {}),
          状态 = 1,
          剩余次数 = 生成剩余次数数据(材料列表),
          事件 = "炼器"
        }
      },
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
