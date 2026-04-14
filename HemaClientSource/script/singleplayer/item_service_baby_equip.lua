return function(本地道具服务, 共享)
  local 统计指定名称道具数量 = 共享.统计指定名称道具数量
  local 扣减指定名称道具 = 共享.扣减指定名称道具
  local 发放装备实例 = 共享.发放装备实例
  local 生成宝宝装备基础属性 = 共享.生成宝宝装备基础属性

  function 本地道具服务:处理打造宝宝装备(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 类型 = type(内容) == "table" and (tonumber(内容.类型 or 0) or 0) or 0
    local 名称池 = 宝宝装备打造范围[类型]
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(名称池) ~= "table" or #名称池 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选择要打造的宝宝装备部位。"}}
    elseif (tonumber(角色.银子 or 0) or 0) < 5000000 then
      return {{序号 = 7, 内容 = "#Y/你没有那么多银两！"}}
    elseif 统计指定名称道具数量(self.存档, 当前账号, 角色.数字id, "毓秀石") < 30 then
      return {{序号 = 7, 内容 = "#Y/你没有那么多毓秀石！"}}
    end
    local 名称 = 名称池[math.random(1, #名称池)]
    local 成功, 结果 = 发放装备实例(self.存档, 当前账号, 角色.数字id, {
      类型 = "宝宝装备",
      名称 = 名称
    }, 角色)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(结果 or "包裹空间不足，无法打造宝宝装备。")}}
    end
    扣减指定名称道具(self.存档, 当前账号, 角色.数字id, "毓秀石", 30)
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 5000000
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/成功打造出宝宝装备#R/" .. tostring(名称) .. "#Y/。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理分解宝宝装备(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子 = type(内容) == "table" and (tonumber(内容.格子 or 0) or 0) or 0
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 格子 <= 0 then
      return {}
    end
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[格子]
    if type(装备) ~= "table" or 装备.总类 ~= 12 then
      return {{序号 = 7, 内容 = "#Y/请选择需要分解的宝宝装备。"}}
    end
    local 返还数量 = 宝宝装备分解返还[tonumber(装备.等级 or 0) or 0] or 2
    local 成功 = self.存档:删除道具(当前账号, 角色.数字id, 格子)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/分解失败，请稍后再试。"}}
    end
    local 添加成功, 信息 = self.存档:添加道具(当前账号, 角色.数字id, {
      名称 = "毓秀石",
      总类 = 13,
      分类 = 0,
      子类 = 0,
      可叠加 = true,
      数量 = 返还数量
    })
    if not 添加成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法放入毓秀石。")}}
    end
    local 回包 = {
      {序号 = 7, 内容 = "#Y/分解成功，你获得了" .. tostring(返还数量) .. "个毓秀石！"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理宝宝装备重铸(内容)
    local 当前账号 = self.状态:取账号()
    local 格子 = type(内容) == "table" and (tonumber(内容.格子 or 0) or 0) or 0
    if type(当前账号) ~= "string" or 当前账号 == "" or 格子 <= 0 then
      return {}
    end
    local 角色 = self.状态:取角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 装备 = 道具列表[格子]
    if type(装备) ~= "table" or 装备.总类 ~= 12 then
      return {{序号 = 7, 内容 = "#Y/请选择需要重铸的宝宝装备。"}}
    elseif 统计指定名称道具数量(self.存档, 当前账号, 角色.数字id, "换骨丹") < 1 then
      return {{序号 = 7, 内容 = "#Y/你没有那么多换骨丹！"}}
    end
    扣减指定名称道具(self.存档, 当前账号, 角色.数字id, "换骨丹", 1)
    装备.基础属性 = 生成宝宝装备基础属性(装备.总和 or 0)
    道具列表[格子] = 装备
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/宝宝装备重铸成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
