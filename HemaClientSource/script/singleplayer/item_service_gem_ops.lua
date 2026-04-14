return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 取宝石可镶嵌部位 = 共享.取宝石可镶嵌部位
  local 统计指定名称道具数量 = 共享.统计指定名称道具数量
  local 扣减指定名称道具 = 共享.扣减指定名称道具
  local 重新计算单机装备属性 = 共享.重新计算单机装备属性
  local 取随机宝石名称 = 共享.取随机宝石名称
  local 取宝石随机属性 = 共享.取宝石随机属性
  local 计算宝石数值 = 共享.计算宝石数值

  function 本地道具服务:处理一键宝石合成()
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 合成次数 = 0
    local 成功次数 = 0
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
      return {}
    end
    local 继续查找 = true
    while 继续查找 do
      继续查找 = false
      local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
      for i = 1, 144 do
        local 宝石1 = 道具列表[i]
        if type(宝石1) == "table" and 宝石1.总类 == 7 and (tonumber(宝石1.等级 or 0) or 0) < 10 then
          for j = i + 1, 144 do
            local 宝石2 = 道具列表[j]
            if type(宝石2) == "table"
              and 宝石2.总类 == 7
              and tonumber(宝石1.等级 or 0) == tonumber(宝石2.等级 or 0)
              and ((宝石1.不可交易 and true or false) == (宝石2.不可交易 and true or false))
              and (tonumber(角色.银子 or 0) or 0) >= ((tonumber(宝石1.等级 or 0) or 0) * 100000) then
              合成次数 = 合成次数 + 1
              local 回包 = self:处理宝石合成({格子1 = i, 格子2 = j})
              for n = 1, #回包 do
                if 回包[n].序号 == 7 and type(回包[n].内容) == "string" and 回包[n].内容:find("成功合成", 1, true) then
                  成功次数 = 成功次数 + 1
                  break
                end
              end
              继续查找 = true
              break
            end
          end
        end
        if 继续查找 then
          break
        end
      end
    end
    if 合成次数 == 0 then
      return {{序号 = 7, 内容 = "#Y/当前没有可继续一键合成的宝石。"}}
    end
    local 回包 = {
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/一键合成完成，本次共处理#R/" .. tostring(合成次数) .. "#Y/组宝石，成功#R/" .. tostring(成功次数) .. "#Y/次。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理宝石炼化(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子1 = type(内容) == "table" and (tonumber(内容.格子1 or 0) or 0) or 0
    local 格子2 = type(内容) == "table" and (tonumber(内容.格子2 or 0) or 0) or 0
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 宝石1 = 道具列表[格子1]
    local 宝石2 = 道具列表[格子2]
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 格子1 <= 0 or 格子2 <= 0 or 格子1 == 格子2 then
      return {}
    elseif type(宝石1) ~= "table" or type(宝石2) ~= "table" or 宝石1.总类 ~= 7 or 宝石2.总类 ~= 7 then
      return {{序号 = 7, 内容 = "#Y/材料不符"}}
    elseif tonumber(宝石1.等级 or 0) ~= tonumber(宝石2.等级 or 0) then
      return {{序号 = 7, 内容 = "#Y/需要同等级的宝石"}}
    end
    local 当前等级 = tonumber(宝石1.等级 or 0) or 0
    local 银子消耗 = 当前等级 * 100000
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/你的银两不足！"}}
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    道具列表[格子2] = nil
    local 下限 = math.min(120, tonumber(宝石1.价值 or 95) or 95)
    local 上限 = math.random(下限 + 5, math.random(下限 + 5, 下限 + 15))
    if 上限 > 120 then
      上限 = 120
    end
    local 新价值
    local 价值参数 = math.random(1, 100)
    if 当前等级 == 10 then
      新价值 = math.random(math.min(下限 + 5, 120), 上限)
    elseif 当前等级 == 9 then
      新价值 = math.random(95, 110)
      if 价值参数 <= 1 + 当前等级 then
        新价值 = math.random(110, 120)
      elseif 价值参数 <= 21 + 当前等级 then
        新价值 = math.random(102, 115)
      end
    else
      新价值 = math.random(95, 110)
      if 价值参数 <= 1 + 当前等级 then
        新价值 = math.random(110, 120)
      elseif 价值参数 <= 21 + 当前等级 then
        新价值 = math.random(102, 109)
      end
    end
    local 保留负数 = (tonumber(宝石1.数值 or 0) or 0) < 0
    宝石1.价值 = 新价值
    宝石1.数值 = 计算宝石数值(宝石1.属性, 当前等级, 新价值, 保留负数)
    道具列表[格子1] = 宝石1
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/炼化成功！" .. tostring(宝石1.名称) .. "的价值发生些许变化！"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理宝石重铸(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子1 = type(内容) == "table" and (tonumber(内容.格子1 or 0) or 0) or 0
    local 格子2 = type(内容) == "table" and (tonumber(内容.格子2 or 0) or 0) or 0
    local 指定类型 = type(内容) == "table" and (tonumber(内容.指定 or 0) or 0) or 0
    local 指定名称表 = {"赤焰石", "紫烟石", "孔雀石", "落星石", "沐阳石", "芙蓉石", "琉璃石", "寒山石"}
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 宝石1 = 道具列表[格子1]
    local 宝石2 = 道具列表[格子2]
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 格子1 <= 0 or 格子2 <= 0 or 格子1 == 格子2 then
      return {}
    elseif type(宝石1) ~= "table" or type(宝石2) ~= "table" or 宝石1.总类 ~= 7 or 宝石2.总类 ~= 7 then
      return {{序号 = 7, 内容 = "#Y/材料不符"}}
    elseif (tonumber(宝石1.等级 or 0) or 0) - (tonumber(宝石2.等级 or 0) or 0) > 4 then
      return {{序号 = 7, 内容 = "#Y/材料不符"}}
    elseif (tonumber(宝石1.等级 or 0) or 0) < (tonumber(宝石2.等级 or 0) or 0) then
      return {{序号 = 7, 内容 = "#Y/副宝石不能高于主宝石等级哦"}}
    elseif 指定类型 ~= 0 and tonumber(宝石1.等级 or 0) ~= tonumber(宝石2.等级 or 0) then
      return {{序号 = 7, 内容 = "#Y/指定类型需要同等级的宝石"}}
    elseif (tonumber(宝石1.等级 or 0) or 0) < 5 then
      return {{序号 = 7, 内容 = "#Y/只有>=5级的宝石才可以重铸！"}}
    end
    local 银子消耗 = (tonumber(宝石1.等级 or 0) or 0) * 100000
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/你的银两不足！"}}
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    道具列表[格子2] = nil
    local 新宝石名称 = 指定类型 ~= 0 and 指定名称表[指定类型] or 取随机宝石名称()
    local 新属性 = 取宝石随机属性(新宝石名称)
    local 保留负数 = 新宝石名称 == "琉璃石" and 新属性 == "速度" and (tonumber(宝石1.数值 or 0) or 0) < 0
    宝石1.名称 = 新宝石名称
    宝石1.属性 = 新属性
    宝石1.数值 = 计算宝石数值(新属性, tonumber(宝石1.等级 or 1) or 1, tonumber(宝石1.价值 or 100) or 100, 保留负数)
    道具列表[格子1] = 宝石1
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/宝石重铸成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理宝石镶嵌(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 宝石格子 = type(内容) == "table" and (tonumber(内容.宝石格子 or 0) or 0) or 0
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 装备格子 <= 0 or 宝石格子 <= 0 then
      return {}
    end
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    local 宝石 = 道具列表[宝石格子]
    if type(装备) ~= "table" or 装备.总类 ~= 2 then
      return {{序号 = 7, 内容 = "#Y/请选择可镶嵌的装备。"}}
    elseif type(宝石) ~= "table" or 宝石.总类 ~= 7 then
      return {{序号 = 7, 内容 = "#Y/请选择可用的宝石。"}}
    end
    装备.宝石镶嵌 = 装备.宝石镶嵌 or {}
    local 宝石上限 = (tonumber(装备.分类 or 0) or 0) == 3 and 3 or 2
    if #装备.宝石镶嵌 >= 宝石上限 then
      return {{序号 = 7, 内容 = "#Y/这件装备已经没有更多宝石位置了。"}}
    end
    local 可镶嵌部位 = 取宝石可镶嵌部位(宝石.名称)
    local 装备分类 = tonumber(装备.分类 or 0) or 0
    local 部位符合 = false
    if type(可镶嵌部位) == "table" then
      for i = 1, #可镶嵌部位 do
        if 可镶嵌部位[i] == 装备分类 then
          部位符合 = true
          break
        end
      end
    end
    if not 部位符合 then
      return {{序号 = 7, 内容 = "#Y/宝石与装备部位不符合。"}}
    end
    for i = 1, #装备.宝石镶嵌 do
      if type(装备.宝石镶嵌[i]) == "table" and 装备.宝石镶嵌[i].名称 == 宝石.名称 then
        return {{序号 = 7, 内容 = "#Y/不能重复镶嵌同类型宝石。"}}
      end
    end
    local 宝石等级 = tonumber(宝石.等级 or 1) or 1
    local 银子消耗 = 宝石等级 * 1000000
    local 精华消耗 = 宝石等级 * 10
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/银两不足！"}}
    elseif 统计指定名称道具数量(self.存档, 当前账号, 角色.数字id, "宝石精华") < 精华消耗 then
      return {{序号 = 7, 内容 = "#Y/你没有足够的宝石精华！"}}
    end
    local 新宝石 = {
      名称 = 宝石.名称,
      属性 = 宝石.属性,
      数值 = 宝石.数值,
      价值 = 宝石.价值,
      等级 = 宝石等级
    }
    if 宝石.不可交易 or 宝石.专用 then
      新宝石.不可交易 = 1
    end
    装备.宝石镶嵌[#装备.宝石镶嵌 + 1] = 新宝石
    道具列表[装备格子] = 装备
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    self.存档:扣减道具(当前账号, 角色.数字id, 宝石格子, 1)
    扣减指定名称道具(self.存档, 当前账号, 角色.数字id, "宝石精华", 精华消耗)
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    重新计算单机装备属性(角色)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/宝石镶嵌成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理宝石拆除(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 装备格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
    local 宝石位置 = type(内容) == "table" and (tonumber(内容.宝石位置 or 0) or 0) or 0
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 装备格子 <= 0 or 宝石位置 <= 0 then
      return {}
    end
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[装备格子]
    if type(装备) ~= "table" or 装备.总类 ~= 2 then
      return {{序号 = 7, 内容 = "#Y/请选择需要拆除宝石的装备。"}}
    end
    装备.宝石镶嵌 = 装备.宝石镶嵌 or {}
    local 宝石 = 装备.宝石镶嵌[宝石位置]
    if type(宝石) ~= "table" or 宝石.名称 == nil then
      return {{序号 = 7, 内容 = "#Y/未找到对应的宝石位置。"}}
    end
    local 银子消耗 = (tonumber(宝石.等级 or 1) or 1) * 1000000
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/你没有那么多银两！"}}
    end
    local 新道具 = {
      名称 = 宝石.名称,
      总类 = 7,
      分类 = 0,
      子类 = 0,
      可叠加 = false,
      数量 = 1,
      等级 = 宝石.等级,
      价值 = 宝石.价值,
      属性 = 宝石.属性,
      数值 = 宝石.数值
    }
    if 宝石.不可交易 then
      新道具.不可交易 = true
    end
    local 成功, 信息 = self.存档:添加道具(当前账号, 角色.数字id, 新道具)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法拆除宝石。")}}
    end
    table.remove(装备.宝石镶嵌, 宝石位置)
    道具列表[装备格子] = 装备
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    重新计算单机装备属性(角色)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/宝石拆除成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
