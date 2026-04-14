return function(本地道具服务, 共享)
  local 构造神兵改造后装备 = 共享.构造神兵改造后装备
  local 发放装备实例 = 共享.发放装备实例
  local 构造炼化结果数据 = 共享.构造炼化结果数据
  local 生成剩余次数数据 = 共享.生成剩余次数数据
  local 重新计算单机装备属性 = 共享.重新计算单机装备属性
  local 深拷贝表 = 共享.深拷贝表

  function 本地道具服务:处理装备开光(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 限制 = type(内容) == "table" and (tonumber(内容.限制 or 0) or 0) or 0
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 材料 = 道具列表[材料格子]
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(装备) ~= "table" or 装备.总类 ~= 2 then
      return {{序号 = 7, 内容 = "#Y/请选择需要开光的装备。"}}
    elseif tonumber(装备.分类 or 0) ~= 3 or 装备.佩饰 ~= nil then
      return {{序号 = 7, 内容 = "#Y/材料不符。"}}
    elseif (tonumber(装备.等级 or 0) or 0) < 11 then
      return {{序号 = 7, 内容 = "#Y/材料不符。"}}
    elseif type(材料) ~= "table" or 材料.名称 ~= "九玄仙玉" then
      return {{序号 = 7, 内容 = "#Y/材料不符。"}}
    elseif (tonumber(装备.开光 or 0) or 0) >= 5 then
      return {{序号 = 7, 内容 = "#Y/当前装备已经达到开光上限。"}}
    elseif 装备.套装 ~= nil then
      return {{序号 = 7, 内容 = "#Y/请先拆除现有套装！"}}
    end
    local 提示 = "成功"
    local 几率 = math.random(1, 100)
    local 需要几率 = {[1] = 50, [2] = 25, [3] = 12.5, [4] = 7, [5] = 3}
    if 装备.开光 == nil then
      if 几率 <= 50 then
        装备.开光 = 1
      else
        提示 = "失败"
      end
    else
      local 当前 = tonumber(装备.开光 or 0) or 0
      if 几率 <= (需要几率[当前 + 1] or 0) then
        装备.开光 = 当前 + 1
      else
        提示 = "失败"
      end
    end
    self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
    道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    道具列表[装备格子] = 装备
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    if 角色.装备 ~= nil then
      for 部位, 穿戴装备 in pairs(角色.装备) do
        if type(穿戴装备) == "table" and 穿戴装备.识别码 ~= nil and 穿戴装备.识别码 == 装备.识别码 then
          角色.装备[部位] = 装备
          self.存档:保存角色(当前账号, 角色)
          break
        end
      end
    end
    local 回包 = {}
    if 限制 == 1 then
      回包[#回包 + 1] = {序号 = 102, 内容 = {}}
    else
      回包[#回包 + 1] = {序号 = 112, 内容 = {开光 = 装备.开光}}
    end
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    回包[#回包 + 1] = {序号 = 7, 内容 = "#Y/开光" .. 提示}
    return 回包
  end

  function 本地道具服务:处理神兵改造(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料格子 = type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 材料 = 道具列表[材料格子]
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(装备) ~= "table" or 装备.总类 ~= 2 then
      return {{序号 = 7, 内容 = "#Y/请选择需要改造的神兵。"}}
    elseif 装备.神兵 == nil then
      return {{序号 = 7, 内容 = "#Y/只有神兵才能进行改造。"}}
    elseif 装备.佩饰 ~= nil then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif 装备.套装 ~= nil then
      return {{序号 = 7, 内容 = "#Y/请先拆除现有套装！"}}
    elseif type(装备.宝石镶嵌) == "table" and #装备.宝石镶嵌 > 0 then
      return {{序号 = 7, 内容 = "#Y/请先拆除现有宝石！"}}
    elseif type(材料) ~= "table" or 材料.名称 ~= "神兵精华" then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    end
    local 阶数 = tonumber(装备.阶数 or 1) or 1
    local 消耗表 = {[1] = 20, [2] = 40, [3] = 80, [4] = 160, [5] = 640, [6] = 1460}
    local 银子消耗 = (消耗表[阶数] or 20) * 10000
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/你没有那么多银两。"}}
    end
    local 新装备 = 构造神兵改造后装备(装备)
    self.存档:删除道具(当前账号, 角色.数字id, 装备格子)
    self.存档:扣减道具(当前账号, 角色.数字id, 材料格子, 1)
    local 成功, 信息 = 发放装备实例(self.存档, 当前账号, 角色.数字id, {
      类型 = "神兵",
      名称 = 新装备.名称,
      原型 = 新装备
    }, 角色)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法放入改造后的神兵。")}}
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 102, 内容 = {}},
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/神兵改造成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理孔明灯合成(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子列表 = {
      type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0,
      type(内容) == "table" and (tonumber(内容.材料1 or 0) or 0) or 0,
      type(内容) == "table" and (tonumber(内容.材料2 or 0) or 0) or 0,
      type(内容) == "table" and (tonumber(内容.材料3 or 0) or 0) or 0,
      type(内容) == "table" and (tonumber(内容.材料4 or 0) or 0) or 0,
      type(内容) == "table" and (tonumber(内容.材料5 or 0) or 0) or 0
    }
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 主道具 = 道具列表[格子列表[1]]
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(主道具) ~= "table" or (主道具.名称 ~= "孔明灯" and 主道具.名称 ~= "高级孔明灯") then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    end
    local 添加次数 = 0
    for i = 2, #格子列表 do
      local 格子 = 格子列表[i]
      if 格子 ~= nil and 格子 > 0 then
        local 材料 = 道具列表[格子]
        if type(材料) ~= "table" or 材料.名称 ~= 主道具.名称 then
          return {{序号 = 7, 内容 = "#Y/材料不符！"}}
        end
        添加次数 = 添加次数 + (tonumber(材料.次数 or 0) or 0)
      end
    end
    for i = 2, #格子列表 do
      local 格子 = 格子列表[i]
      if 格子 ~= nil and 格子 > 0 then
        self.存档:删除道具(当前账号, 角色.数字id, 格子)
      end
    end
    道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    主道具 = 道具列表[格子列表[1]] or 主道具
    主道具.次数 = (tonumber(主道具.次数 or 0) or 0) + 添加次数
    道具列表[格子列表[1]] = 主道具
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    local 回包 = {
      {序号 = 102.1, 内容 = {}},
      {序号 = 7, 内容 = "#Y/培养成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理神兵炼化2(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 材料格子 = type(内容) == "table" and (tonumber(内容.材料格子 or 0) or 0) or 0
    local 保留 = type(内容) == "table" and 内容.保留 or nil
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[格子]
    local 材料 = 道具列表[材料格子]
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 格子 <= 0 or type(装备) ~= "table" or 装备.总类 ~= 2 then
      return {{序号 = 7, 内容 = "#Y/请先放入需要炼化的神兵。"}}
    elseif 装备.神兵 == nil then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif type(材料) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif 材料.神兵 == nil and 材料.名称 ~= "神兵石" then
      return {{序号 = 7, 内容 = "#Y/材料不符！"}}
    elseif 材料.神兵 ~= nil and (tonumber(材料.阶数 or 0) or 0) > 1 then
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
    local 需要确认 = type(装备.附加属性) == "table" and #装备.附加属性 > 0 and not (保留 == 0 or 保留 == "0" or 保留 == false)
    if 需要确认 then
      local 待确认 = {
        类型 = "神兵炼化2",
        格子 = 格子,
        新数据 = 构造炼化结果数据("神兵炼化2", 装备, 材料列表)
      }
      if type(待确认.新数据) ~= "table" or type(待确认.新数据.新属性) ~= "table" or type(待确认.新数据.新属性[1]) ~= "table" then
        self.状态:清理待确认炼化()
        return {{序号 = 7, 内容 = "#Y/当前炼化结果异常，请重新炼化后再试。"}}
      end
      待确认.新数据.新属性[1].位置 = 格子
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
    local 新数据 = 构造炼化结果数据("神兵炼化2", 装备, 材料列表)
    local 新附加 = {}
    for i = 2, #(新数据.新属性 or {}) do
      新附加[#新附加 + 1] = 深拷贝表(新数据.新属性[i])
    end
    装备.附加属性 = 新附加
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
      {序号 = 103, 内容 = {新属性 = 深拷贝表(装备.附加属性 or {}), 特技 = 深拷贝表(装备.特技 or {}), 状态 = 1, 剩余次数 = 生成剩余次数数据(材料列表), 事件 = "神兵炼化2"}},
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
end
