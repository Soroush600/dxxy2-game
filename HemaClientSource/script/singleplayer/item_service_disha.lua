return function(本地道具服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据

  function 本地道具服务:处理恢复全体召唤兽()
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 宝宝列表 = 角色.宝宝列表 or {}
    if #宝宝列表 == 0 then
      return {
        {序号 = 7, 内容 = "#Y/当前单机角色还没有可恢复的召唤兽。"}
      }
    end
    local 银子消耗 = 0
    for i = 1, #宝宝列表 do
      local 宝宝 = 宝宝列表[i]
      if type(宝宝) == "table" then
        local 缺失气血 = math.max(0, (tonumber(宝宝.最大气血 or 0) or 0) - (tonumber(宝宝.气血 or 0) or 0))
        local 缺失魔法 = math.max(0, (tonumber(宝宝.最大魔法 or 0) or 0) - (tonumber(宝宝.魔法 or 0) or 0))
        local 缺失忠诚 = math.max(0, 100 - (tonumber(宝宝.忠诚度 or 100) or 100))
        银子消耗 = 银子消耗 + math.ceil(缺失气血 / 100 + 缺失魔法 / 100 + 缺失忠诚 * 450)
      end
    end
    if 银子消耗 <= 0 then
      return {
        {序号 = 7, 内容 = "#Y/你的宝贝可健康的不得了！"}
      }
    elseif (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {
        {序号 = 7, 内容 = "#Y/本次需要收费" .. tostring(银子消耗) .. "两银子，你没那么多的银子哟。"}
      }
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    local 回包 = {
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/本次收费" .. tostring(银子消耗) .. "两银子，你的所有召唤兽恢复到最佳状态。"}
    }
    for i = 1, #宝宝列表 do
      local 宝宝 = 宝宝列表[i]
      if type(宝宝) == "table" then
        宝宝.气血 = tonumber(宝宝.最大气血 or 宝宝.气血 or 0) or 0
        宝宝.魔法 = tonumber(宝宝.最大魔法 or 宝宝.魔法 or 0) or 0
        宝宝.忠诚度 = 100
        宝宝列表[i] = 宝宝
        回包[#回包 + 1] = {序号 = 20, 内容 = 深拷贝数据(宝宝)}
        if type(角色.参战宝宝) == "table" and 角色.参战宝宝.认证码 ~= nil and 角色.参战宝宝.认证码 == 宝宝.认证码 then
          角色.参战宝宝 = 深拷贝数据(宝宝)
          角色.参战宝宝.参战信息 = 1
          回包[#回包 + 1] = {序号 = 18, 内容 = 深拷贝数据(角色.参战宝宝)}
        end
      end
    end
    角色.宝宝列表 = 宝宝列表
    self.存档:保存角色(当前账号, 角色)
    return 回包
  end

  function 本地道具服务:处理打开地煞星()
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    if type(角色.地煞星) ~= "table" then
      角色.地煞星 = {星符 = {参战 = 0, 待机 = {}}}
    elseif type(角色.地煞星.星符) ~= "table" then
      角色.地煞星.星符 = {参战 = 0, 待机 = {}}
    else
      if 角色.地煞星.星符.参战 == nil then
        角色.地煞星.星符.参战 = 0
      end
      if type(角色.地煞星.星符.待机) ~= "table" then
        角色.地煞星.星符.待机 = {}
      end
    end
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 80, 内容 = 深拷贝数据(角色.地煞星)}
    }
  end

  function 本地道具服务:处理地煞星补充(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    if type(角色) ~= "table" then
      return {}
    elseif 编号 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选择要补充的地煞星。"}}
    elseif tp == nil or type(tp.星符数据) ~= "table" or type(tp.星符数据[编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前地煞星数据不存在。"}}
    end
    local 星符 = tp.星符数据[编号]
    local 上限 = (tonumber(星符.等级 or 0) or 0) * 200
    if 上限 <= 0 then
      上限 = 200
    end
    if (tonumber(星符.神力 or 0) or 0) >= 上限 then
      return {{序号 = 7, 内容 = "#Y/当前地煞星神力已满。"}}
    end
    星符.神力 = 上限
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 23, 内容 = {道具 = 深拷贝数据(tp.星符数据), 星芒 = tonumber(角色.积分组 and 角色.积分组.星芒 or 0) or 0}},
      {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
      {序号 = 7, 内容 = "#Y/当前地煞星神力已补充完成。"}
    }
  end

  function 本地道具服务:处理地煞星补充兼容()
    local 角色 = self.状态:取角色()
    if type(角色) ~= "table" or type(角色.地煞星) ~= "table" or type(角色.地煞星.星符) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前没有可补充的地煞星。"}}
    end
    local 星符 = 角色.地煞星.星符
    local 编号 = tonumber(星符.参战 or 0) or 0
    if 编号 == 0 and type(星符.待机) == "table" then
      for i = 1, #星符.待机 do
        if tonumber(星符.待机[i] or 0) ~= 0 then
          编号 = tonumber(星符.待机[i] or 0) or 0
          break
        end
      end
    end
    if 编号 == 0 then
      return {{序号 = 7, 内容 = "#Y/当前没有可补充的地煞星。"}}
    end
    return self:处理地煞星补充({编号 = 编号})
  end

  function 本地道具服务:处理地煞星参战切换(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    local 类型 = type(内容) == "table" and tostring(内容.类型 or "") or ""
    if type(角色) ~= "table" then
      return {}
    end
    if type(角色.地煞星) ~= "table" then
      角色.地煞星 = {星符 = {参战 = 0, 待机 = {}}}
    elseif type(角色.地煞星.星符) ~= "table" then
      角色.地煞星.星符 = {参战 = 0, 待机 = {}}
    end
    if 编号 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选中地煞星符。"}}
    end
    if 类型 == "待机" and (tonumber(角色.地煞星.星符.参战 or 0) or 0) == 编号 then
      角色.地煞星.星符.参战 = 0
      self.存档:保存角色(当前账号, 角色)
      return {
        {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
        {序号 = 7, 内容 = "#Y/当前地煞星已切换为待机状态。"}
      }
    end
    角色.地煞星.星符.参战 = 编号
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
      {序号 = 7, 内容 = "#Y/当前地煞星已设置为参战状态。"}
    }
  end

  function 本地道具服务:处理地煞星取出(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    if type(角色) ~= "table" then
      return {}
    end
    if type(角色.地煞星) ~= "table" then
      角色.地煞星 = {星符 = {参战 = 0, 待机 = {}}}
    elseif type(角色.地煞星.星符) ~= "table" then
      角色.地煞星.星符 = {参战 = 0, 待机 = {}}
    end
    local 星符 = 角色.地煞星.星符
    if 编号 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选中地煞星符。"}}
    end
    if (tonumber(星符.参战 or 0) or 0) == 编号 then
      星符.参战 = 0
    end
    if type(星符.待机) ~= "table" then
      星符.待机 = {}
    end
    local 新待机 = {}
    local 已移除 = false
    for i = 1, #星符.待机 do
      local 当前编号 = tonumber(星符.待机[i] or 0) or 0
      if 当前编号 ~= 0 and 当前编号 ~= 编号 then
        新待机[#新待机 + 1] = 当前编号
      elseif 当前编号 == 编号 then
        已移除 = true
      end
    end
    星符.待机 = 新待机
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
      {序号 = 7, 内容 = 已移除 and "#Y/当前地煞星已取出。" or "#Y/当前地煞星状态已重置。"}
    }
  end

  function 本地道具服务:处理地煞星魂归(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    if type(角色) ~= "table" then
      return {}
    end
    if type(角色.地煞星) ~= "table" then
      角色.地煞星 = {星符 = {参战 = 0, 待机 = {}}}
    elseif type(角色.地煞星.星符) ~= "table" then
      角色.地煞星.星符 = {参战 = 0, 待机 = {}}
    end
    local 星符 = 角色.地煞星.星符
    if 编号 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选中地煞星符。"}}
    end
    if (tonumber(星符.参战 or 0) or 0) == 编号 then
      星符.参战 = 0
    end
    if type(星符.待机) ~= "table" then
      星符.待机 = {}
    end
    local 新待机 = {}
    local 已处理 = false
    for i = 1, #星符.待机 do
      local 当前编号 = tonumber(星符.待机[i] or 0) or 0
      if 当前编号 ~= 0 and 当前编号 ~= 编号 then
        新待机[#新待机 + 1] = 当前编号
      elseif 当前编号 == 编号 then
        已处理 = true
      end
    end
    星符.待机 = 新待机
    if tp ~= nil and type(tp.星符数据) == "table" and type(tp.星符数据[编号]) == "table" then
      tp.星符数据[编号].神力 = 0
      tp.星符数据[编号].战力 = 0
    end
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 23, 内容 = {道具 = 深拷贝数据(tp ~= nil and tp.星符数据 or {}), 星芒 = tonumber(角色.积分组 and 角色.积分组.星芒 or 0) or 0}},
      {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
      {序号 = 7, 内容 = 已处理 and "#Y/当前地煞星已魂归重置。" or "#Y/当前地煞星魂归已完成。"}
    }
  end

  function 本地道具服务:处理地煞星培养(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    local 序列 = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
    if type(角色) ~= "table" then
      return {}
    elseif 编号 == 0 or 序列 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选择地煞星和培养材料。"}}
    elseif tp == nil or type(tp.星符数据) ~= "table" or type(tp.星符数据[编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前地煞星数据不存在。"}}
    elseif type(tp.道具列表) ~= "table" or type(tp.道具列表[序列]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前培养材料不存在。"}}
    end
    local 材料 = tp.道具列表[序列]
    local 神力增加 = 0
    local 金钱 = 1000000
    if 材料.名称 == "演星册" then
      神力增加 = 100
      金钱 = 2000000
    elseif 材料.名称 == "观星册" then
      神力增加 = 50
    else
      return {{序号 = 7, 内容 = "#Y/当前材料不能用于培养地煞星。"}}
    end
    if (tonumber(角色.银子 or 0) or 0) < 金钱 then
      return {{序号 = 7, 内容 = "#Y/银子不足，无法培养地煞星。"}}
    end
    local 星符 = tp.星符数据[编号]
    local 上限 = (tonumber(星符.等级 or 0) or 0) * 200
    if 上限 <= 0 then
      上限 = 200
    end
    local 当前神力 = tonumber(星符.神力 or 0) or 0
    if 当前神力 >= 上限 then
      return {{序号 = 7, 内容 = "#Y/当前地煞星神力已满，无需继续培养。"}}
    end
    self.存档:删除道具(当前账号, 角色.数字id, 序列)
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 金钱
    星符.神力 = math.min(上限, 当前神力 + 神力增加)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 10, 内容 = 角色},
      {序号 = 23, 内容 = {道具 = 深拷贝数据(tp.星符数据), 星芒 = tonumber(角色.积分组 and 角色.积分组.星芒 or 0) or 0}},
      {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
      {序号 = 7, 内容 = "#Y/地煞星培养成功，神力有所提升。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理地煞星升级(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    local 序列 = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
    if type(角色) ~= "table" then
      return {}
    elseif 编号 == 0 or 序列 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选择地煞星和升级材料。"}}
    elseif tp == nil or type(tp.星符数据) ~= "table" or type(tp.星符数据[编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前地煞星数据不存在。"}}
    elseif type(tp.道具列表) ~= "table" or type(tp.道具列表[序列]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前升级材料不存在。"}}
    end
    local 材料 = tp.道具列表[序列]
    local 允许材料 = {
      ["千年寒铁"] = true,
      ["天外飞石"] = true,
      ["盘古精铁"] = true,
      ["补天神石"] = true,
      ["六魂之玉"] = true
    }
    if not 允许材料[材料.名称] then
      return {{序号 = 7, 内容 = "#Y/当前材料不能用于升级地煞星。"}}
    end
    local 星符 = tp.星符数据[编号]
    local 当前等级 = tonumber(星符.等级 or 0) or 0
    local 上限等级 = tonumber(星符.上限等级 or 当前等级) or 当前等级
    if 当前等级 >= 上限等级 then
      return {{序号 = 7, 内容 = "#Y/当前地煞星已达到等级上限。"}}
    end
    local 金钱 = math.max(1, 当前等级) * 10000000
    if (tonumber(角色.银子 or 0) or 0) < 金钱 then
      return {{序号 = 7, 内容 = "#Y/银子不足，无法升级地煞星。"}}
    end
    self.存档:删除道具(当前账号, 角色.数字id, 序列)
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 金钱
    星符.等级 = 当前等级 + 1
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 10, 内容 = 角色},
      {序号 = 23, 内容 = {道具 = 深拷贝数据(tp.星符数据), 星芒 = tonumber(角色.积分组 and 角色.积分组.星芒 or 0) or 0}},
      {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
      {序号 = 7, 内容 = "#Y/地煞星升级成功，等级提升了。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理地煞星重洗神力(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    local 序列 = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
    if type(角色) ~= "table" then
      return {}
    elseif 编号 == 0 or 序列 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选择地煞星和重洗材料。"}}
    elseif tp == nil or type(tp.星符数据) ~= "table" or type(tp.星符数据[编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前地煞星数据不存在。"}}
    elseif type(tp.道具列表) ~= "table" or type(tp.道具列表[序列]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前重洗材料不存在。"}}
    end
    local 材料 = tp.道具列表[序列]
    if 材料.名称 ~= "浑天石" then
      return {{序号 = 7, 内容 = "#Y/当前材料不能用于重洗神力。"}}
    end
    local 金钱 = 1000000
    if (tonumber(角色.银子 or 0) or 0) < 金钱 then
      return {{序号 = 7, 内容 = "#Y/银子不足，无法重洗地煞星神力。"}}
    end
    local 星符 = tp.星符数据[编号]
    local 等级 = math.max(1, tonumber(星符.等级 or 0) or 0)
    local 上限 = 等级 * 200
    local 下限 = math.max(1, math.floor(上限 * 0.5))
    self.存档:扣减道具(当前账号, 角色.数字id, 序列, 1)
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 金钱
    星符.神力 = math.random(下限, 上限)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 10, 内容 = 角色},
      {序号 = 23, 内容 = {道具 = 深拷贝数据(tp.星符数据), 星芒 = tonumber(角色.积分组 and 角色.积分组.星芒 or 0) or 0}},
      {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
      {序号 = 7, 内容 = "#Y/地煞星神力已重洗完成。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理地煞星重洗战力(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    local 序列 = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
    if type(角色) ~= "table" then
      return {}
    elseif 编号 == 0 or 序列 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选择地煞星和重洗材料。"}}
    elseif tp == nil or type(tp.星符数据) ~= "table" or type(tp.星符数据[编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前地煞星数据不存在。"}}
    elseif type(tp.道具列表) ~= "table" or type(tp.道具列表[序列]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前重洗材料不存在。"}}
    end
    local 材料 = tp.道具列表[序列]
    if 材料.名称 ~= "易象符" then
      return {{序号 = 7, 内容 = "#Y/当前材料不能用于重洗战力。"}}
    end
    local 金钱 = 1000000
    if (tonumber(角色.银子 or 0) or 0) < 金钱 then
      return {{序号 = 7, 内容 = "#Y/银子不足，无法重洗地煞星战力。"}}
    end
    local 星符 = tp.星符数据[编号]
    local 等级 = math.max(1, tonumber(星符.等级 or 0) or 0)
    local 上限 = 等级 * 100
    local 下限 = math.max(1, math.floor(上限 * 0.5))
    self.存档:扣减道具(当前账号, 角色.数字id, 序列, 1)
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 金钱
    星符.战力 = math.random(下限, 上限)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 10, 内容 = 角色},
      {序号 = 23, 内容 = {道具 = 深拷贝数据(tp.星符数据), 星芒 = tonumber(角色.积分组 and 角色.积分组.星芒 or 0) or 0}},
      {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
      {序号 = 7, 内容 = "#Y/地煞星战力已重洗完成。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理地煞星炼星(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    local 序列 = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
    if type(角色) ~= "table" then
      return {}
    elseif 编号 == 0 or 序列 == 0 then
      return {{序号 = 7, 内容 = "#Y/请先选择地煞星和炼星材料。"}}
    elseif tp == nil or type(tp.星符数据) ~= "table" or type(tp.星符数据[编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前地煞星数据不存在。"}}
    elseif type(tp.道具列表) ~= "table" or type(tp.道具列表[序列]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前炼星材料不存在。"}}
    end
    local 材料 = tp.道具列表[序列]
    local 数量 = tonumber(材料.数量 or 1) or 1
    if 材料.名称 ~= "炼星石" then
      return {{序号 = 7, 内容 = "#Y/当前材料不能用于炼星。"}}
    elseif 数量 < 10 then
      return {{序号 = 7, 内容 = "#Y/炼星石不足10个，无法炼星。"}}
    end
    local 星符 = tp.星符数据[编号]
    local 当前上限等级 = math.max(tonumber(星符.上限等级 or 0) or 0, tonumber(星符.等级 or 0) or 0, 1)
    if 当前上限等级 >= 10 then
      return {{序号 = 7, 内容 = "#Y/当前地煞星最高等级已达上限。"}}
    end
    self.存档:扣减道具(当前账号, 角色.数字id, 序列, 10)
    local 成功 = math.random(1, 100) <= 35
    local 提示 = "#Y/炼星失败，本次未提升地煞星符最高等级。"
    if 成功 then
      星符.上限等级 = 当前上限等级 + 1
      提示 = "#Y/炼星成功，地煞星符最高等级提升了。"
    end
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 23, 内容 = {道具 = 深拷贝数据(tp.星符数据), 星芒 = tonumber(角色.积分组 and 角色.积分组.星芒 or 0) or 0}},
      {序号 = 24, 内容 = 深拷贝数据(角色.地煞星)},
      {序号 = 7, 内容 = 提示}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理打开星芒兑换()
    local 列表 = {
      {名称 = "随机地煞星符", 数量 = 1},
      {名称 = "炼星石", 数量 = 1},
      {名称 = "演星册", 数量 = 1},
      {名称 = "观星册", 数量 = 1},
      {名称 = "易象符", 数量 = 1},
      {名称 = "浑天石", 数量 = 1}
    }
    return {
      {序号 = 81, 内容 = 深拷贝数据(列表)}
    }
  end

  function 本地道具服务:处理星芒兑换(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    if type(角色) ~= "table" then
      return {}
    end
    local 兑换表 = {
      [1] = {名称 = "随机地煞星符", 价格 = 20, 道具 = "随机地煞星符"},
      [2] = {名称 = "炼星石", 价格 = 15, 道具 = "炼星石"},
      [3] = {名称 = "演星册", 价格 = 15, 道具 = "演星册"},
      [4] = {名称 = "观星册", 价格 = 10, 道具 = "观星册"},
      [5] = {名称 = "易象符", 价格 = 20, 道具 = "易象符"},
      [6] = {名称 = "浑天石", 价格 = 20, 道具 = "浑天石"}
    }
    local 目标 = 兑换表[编号]
    if 目标 == nil then
      return {{序号 = 7, 内容 = "#Y/请选择正确的兑换项目。"}}
    end
    local 星芒 = tonumber(角色.积分组 and 角色.积分组.星芒 or 0) or 0
    if 星芒 < 目标.价格 then
      return {{序号 = 7, 内容 = "#Y/你的星芒不足。"}}
    end
    角色.积分组 = 角色.积分组 or {}
    角色.积分组.星芒 = 星芒 - 目标.价格
    self.存档:保存角色(当前账号, 角色)
    local 成功, _, 信息 = self.存档:添加道具(当前账号, 角色.数字id, {名称 = 目标.道具, 数量 = 1})
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "兑换失败，包裹空间不足。")}}
    end
    local 回包 = {
      {序号 = 7, 内容 = "#Y/星芒兑换成功。"}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
