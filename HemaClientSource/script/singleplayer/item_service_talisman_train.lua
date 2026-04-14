return function(本地道具服务, 共享)
  local 重新计算单机装备属性 = 共享.重新计算单机装备属性
  local 按默契比例刷新附加属性 = 共享.按默契比例刷新附加属性
  local 计算护身符属性数值 = 共享.计算护身符属性数值
  local 深拷贝表 = 共享.深拷贝表

  function 本地道具服务:处理护身符升级(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料1格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 材料2格子 = type(内容) == "table" and (tonumber(内容.材料2 or 0) or 0) or 0
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 材料1 = 道具列表[材料1格子]
    local 材料2 = 道具列表[材料2格子]
    if type(装备) ~= "table" or 装备.护符 == nil then
      return {{序号 = 7, 内容 = "#Y/请选择需要升级的护身符。"}}
    elseif 装备.套装 ~= nil then
      return {{序号 = 7, 内容 = "#Y/请先拆除现有套装！"}}
    elseif (tonumber(装备.品质 or 0) or 0) < (tonumber(装备.等级 or 0) or 0) * 100 + 200 then
      return {{序号 = 7, 内容 = "#Y/品质没有达到要求！"}}
    elseif (tonumber(装备.等级 or 0) or 0) >= 9 then
      return {{序号 = 7, 内容 = "#Y/已经达到等级上限。"}}
    elseif type(材料2) ~= "table" or 材料2.名称 ~= "血玲珑" then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    end
    local 当前等级 = tonumber(装备.等级 or 0) or 0
    local 材料名称
    if 当前等级 < 3 then
      材料名称 = "补天神石"
    elseif 当前等级 < 6 then
      材料名称 = "六魂之玉"
    else
      材料名称 = "无量琉璃"
    end
    if type(材料1) ~= "table" or 材料1.名称 ~= 材料名称 then
      return {{序号 = 7, 内容 = "#Y/请使用" .. 材料名称 .. "进行升级。"}}
    end
    local 银子消耗 = 当前等级 * 400000
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/银子不足，无法升级。"}}
    end
    local 新等级 = 当前等级 + 1
    local 名称表 = 护身符名称表 or 护身符名称表_本地
    装备.名称 = 名称表[新等级] or 装备.名称
    装备.等级 = 新等级
    local 品质 = tonumber(装备.品质 or 1) or 1
    if type(装备.基础属性) == "table" then
      for i = 1, #装备.基础属性 do
        local 属性 = 装备.基础属性[i]
        if type(属性) == "table" and 属性.类型 ~= nil and 属性.满属性基础 ~= nil then
          属性.数值 = 计算护身符属性数值(属性.类型, 属性.满属性基础, 新等级, 品质)
        end
      end
    end
    if type(装备.附加属性) == "table" then
      for i = 1, #装备.附加属性 do
        local 属性 = 装备.附加属性[i]
        if type(属性) == "table" and 属性.类型 ~= nil and 属性.满属性基础 ~= nil then
          属性.数值 = 计算护身符属性数值(属性.类型, 属性.满属性基础, 新等级, 品质)
        end
      end
    end
    self.存档:扣减道具(当前账号, 角色.数字id, 材料1格子, 1)
    self.存档:扣减道具(当前账号, 角色.数字id, 材料2格子, 1)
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
      {序号 = 7, 内容 = "#Y/护身符升级成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理佩饰培养(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 次数 = type(内容) == "table" and (tonumber(内容.次数 or 1) or 1) or 1
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 材料 = 道具列表[材料格子]
    if type(装备) ~= "table" or 装备.佩饰 == nil then
      return {{序号 = 7, 内容 = "#Y/请选择需要培养的佩饰。"}}
    elseif (tonumber(装备.默契值 or 0) or 0) >= (tonumber(装备.默契值上限 or 0) or 0) then
      return {{序号 = 7, 内容 = "#Y/默契值已经达到上限！"}}
    elseif type(材料) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif 材料.佩饰 ~= nil and (tonumber(材料.等级 or 0) or 0) > 1 then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif 材料.佩饰 == nil and 材料.名称 ~= "佩饰精华" and 材料.名称 ~= "佩饰礼盒" then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    end
    if 材料.总类 == 2 then
      次数 = 1
    end
    local 反馈次数 = 0
    for i = 1, math.max(1, 次数) do
      local 当前材料 = (self.存档:读取道具(当前账号, 角色.数字id) or {})[材料格子]
      if type(当前材料) ~= "table" then
        break
      elseif (tonumber(角色.银子 or 0) or 0) < 20000 then
        if 反馈次数 == 0 then
          return {{序号 = 7, 内容 = "#Y/银子不足，无法培养。"}}
        end
        break
      end
      角色.银子 = (tonumber(角色.银子 or 0) or 0) - 20000
      装备.默契值 = math.min(tonumber(装备.默契值上限 or 0) or 0, (tonumber(装备.默契值 or 0) or 0) + 20)
      self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
      反馈次数 = 反馈次数 + 1
      if (tonumber(装备.默契值 or 0) or 0) >= (tonumber(装备.默契值上限 or 0) or 0) then
        break
      end
    end
    按默契比例刷新附加属性(装备.附加属性, 装备.默契值, 装备.默契值上限)
    道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    道具列表[装备格子] = 装备
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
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
      {序号 = 117, 内容 = {事件 = "佩饰培养", 数值 = 装备.默契值 or 0, 次数 = 反馈次数, 属性 = 深拷贝表(装备.附加属性 or {})}},
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/培养成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理护身符培养(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 次数 = type(内容) == "table" and (tonumber(内容.次数 or 1) or 1) or 1
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 材料 = 道具列表[材料格子]
    if type(装备) ~= "table" or 装备.护符 == nil then
      return {{序号 = 7, 内容 = "#Y/请选择需要培养的护身符。"}}
    elseif (tonumber(装备.品质 or 0) or 0) >= 1000 then
      return {{序号 = 7, 内容 = "#Y/品质已经达到上限！"}}
    elseif type(材料) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif 材料.护符 ~= nil and (tonumber(材料.等级 or 0) or 0) > 1 then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif 材料.护符 == nil and 材料.名称 ~= "护身符精华" then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    end
    if 材料.护符 ~= nil then
      次数 = 1
    end
    local 反馈次数 = 0
    for i = 1, math.max(1, 次数) do
      local 当前材料 = (self.存档:读取道具(当前账号, 角色.数字id) or {})[材料格子]
      if type(当前材料) ~= "table" then
        break
      elseif (tonumber(角色.银子 or 0) or 0) < 200000 then
        if 反馈次数 == 0 then
          return {{序号 = 7, 内容 = "#Y/银子不足，无法培养。"}}
        end
        break
      end
      local 提升力度 = 1
      local 随机 = math.random(1, 100)
      if 随机 <= 91 then
        提升力度 = 2
      elseif 随机 <= 95 then
        提升力度 = 3
      else
        提升力度 = 4
      end
      if (tonumber(装备.品质 or 0) or 0) > 500 then
        提升力度 = 1
      end
      角色.银子 = (tonumber(角色.银子 or 0) or 0) - 200000
      装备.品质 = math.min(1000, (tonumber(装备.品质 or 0) or 0) + 提升力度)
      self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
      反馈次数 = 反馈次数 + 1
      if (tonumber(装备.品质 or 0) or 0) >= 1000 then
        break
      end
    end
    local 等级 = tonumber(装备.等级 or 1) or 1
    local 品质 = tonumber(装备.品质 or 1) or 1
    if type(装备.基础属性) == "table" then
      for i = 1, #装备.基础属性 do
        local 属性 = 装备.基础属性[i]
        if type(属性) == "table" and 属性.类型 ~= nil and 属性.满属性基础 ~= nil then
          属性.数值 = 计算护身符属性数值(属性.类型, 属性.满属性基础, 等级, 品质)
        end
      end
    end
    if type(装备.附加属性) == "table" then
      for i = 1, #装备.附加属性 do
        local 属性 = 装备.附加属性[i]
        if type(属性) == "table" and 属性.类型 ~= nil and 属性.满属性基础 ~= nil then
          属性.数值 = 计算护身符属性数值(属性.类型, 属性.满属性基础, 等级, 品质)
        end
      end
    end
    道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    道具列表[装备格子] = 装备
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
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
      {序号 = 117.1, 内容 = {事件 = "护符培养", 数值 = 装备.品质 or 0, 次数 = 反馈次数, 附加属性 = 深拷贝表(装备.附加属性 or {}), 属性 = 深拷贝表(装备.基础属性 or {})}},
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/培养成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
