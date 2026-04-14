return function(本地系统服务, 共享)
  local 确保变身卡数据 = 共享.确保变身卡数据
  local 构造单机卡片数据 = 共享.构造单机卡片数据
  local 计算卡册空位 = 共享.计算卡册空位
  local 取卡片基础模型 = 共享.取卡片基础模型
  local 生成单机变身卡道具 = 共享.生成单机变身卡道具
  local 清理当前变身状态 = 共享.清理当前变身状态
  local 生成追踪回包 = 共享.生成追踪回包
  local 取单机任务内容 = 共享.取单机任务内容
  local 生成购买道具数据 = 共享.生成购买道具数据
  local 确保商店数据 = 共享.确保商店数据
  local 确保兑换数据 = 共享.确保兑换数据
  local 深拷贝数据 = 共享.深拷贝数据

  function 本地系统服务:处理打开变身卡商店()
    return {
      {序号 = 124, 内容 = {}}
    }
  end

  function 本地系统服务:处理购买变身卡(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    elseif not 确保变身卡数据() then
      return {{序号 = 7, 内容 = "#Y/变身卡数据尚未准备完成，请稍后再试。"}}
    elseif type(内容) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/变身卡购买参数无效。"}}
    end
    local 名称 = 内容.物品名称
    local 属性引索 = 内容.属性引索
    local 序号 = tonumber(内容.序号引索 or 0) or 0
    local 数量 = tonumber(内容.数量 or 1) or 1
    local 卡片 = 构造单机卡片数据(名称, 属性引索, 序号, 数量)
    if 卡片 == nil then
      return {{序号 = 7, 内容 = "#Y/当前变身卡数据不可用，无法购买。"}}
    elseif 数量 <= 0 then
      return {{序号 = 7, 内容 = "#Y/购买数量不正确。"}}
    end
    local 单价 = tonumber(卡片.属性[1] and 卡片.属性[1].数值 or 0) or 0
    local 总价 = 单价 * 数量
    if (角色.银子 or 0) < 总价 then
      return {{序号 = 7, 内容 = "#Y/你的银子不够，暂时买不起这些变身卡。"}}
    end
    local 现有编号 = 0
    for i = 1, #角色.卡册列表 do
      local 现有卡 = 角色.卡册列表[i]
      if 现有卡 ~= nil and 现有卡.名称 == 卡片.名称 and (现有卡.序号 or 0) == 卡片.序号 then
        现有编号 = i
        break
      end
    end
    local 空位 = 计算卡册空位(角色)
    if 现有编号 == 0 and 空位 <= 0 then
      return {{序号 = 7, 内容 = "#Y/你的卡册空位不足，无法继续购买。"}}
    end
    if 现有编号 > 0 then
      local 当前数量 = tonumber(角色.卡册列表[现有编号].数量 or 0) or 0
      角色.卡册列表[现有编号].数量 = 当前数量 + 数量
    else
      角色.卡册列表[#角色.卡册列表 + 1] = 卡片
    end
    角色.银子 = (角色.银子 or 0) - 总价
    角色.上限限制.卡集限制 = 计算卡册空位(角色)
    self:保存当前角色数据(角色)
    return {
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 118, 内容 = {空位 = 角色.上限限制.卡集限制}},
      {序号 = 119, 内容 = 角色.卡册列表},
      {序号 = 7, 内容 = "#Y/购买成功，已收录#R/" .. 卡片.名称 .. "#Y/ x" .. tostring(数量) .. "。"}
    }
  end

  function 本地系统服务:处理使用变身卡(内容)
    local 角色 = self:取当前角色()
    local 编号 = type(内容) == "table" and tonumber(内容.编号 or 0) or 0
    if type(角色) ~= "table" then
      return {}
    elseif 编号 <= 0 or 角色.卡册列表[编号] == nil then
      return {{序号 = 7, 内容 = "#Y/请选择要使用的变身卡。"}}
    end
    local 卡片 = 角色.卡册列表[编号]
    角色.变身数据 = 卡片.模型 ~= "" and 卡片.模型 or 取卡片基础模型(卡片.名称)
    角色.还童丹 = nil
    角色.变身卡状态 = {
      名称 = 卡片.名称,
      起始时间 = os.time(),
      结束时间 = os.time() + 3600
    }
    self:保存当前角色数据(角色)
    local 回包 = {
      {序号 = 108, 内容 = {变身数据 = 角色.变身数据}},
      {序号 = 7, 内容 = "#Y/你使用了#R/" .. tostring(卡片.名称) .. "#Y/。"}
    }
    local 追踪回包 = 生成追踪回包(角色)
    for i = 1, #追踪回包 do
      回包[#回包 + 1] = 追踪回包[i]
    end
    return 回包
  end

  function 本地系统服务:处理取出变身卡(内容)
    local 角色 = self:取当前角色()
    local 编号 = type(内容) == "table" and tonumber(内容.编号 or 0) or 0
    if type(角色) ~= "table" then
      return {}
    elseif 编号 <= 0 or 角色.卡册列表[编号] == nil then
      return {{序号 = 7, 内容 = "#Y/请选择要取出的变身卡。"}}
    end
    local 当前账号 = self.状态:取账号()
    local 卡片 = 角色.卡册列表[编号]
    local 道具 = 生成单机变身卡道具(卡片.名称, 1)
    local 成功, 信息 = self.存档:添加道具(当前账号, 角色.数字id, 道具)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法取出。")}}
    end
    local 当前数量 = tonumber(卡片.数量 or 0) or 0
    local 当前变身名称 = type(角色.变身卡状态) == "table" and 角色.变身卡状态.名称 or nil
    if 当前数量 <= 1 then
      table.remove(角色.卡册列表, 编号)
      if 当前变身名称 ~= nil and 当前变身名称 == 卡片.名称 then
        清理当前变身状态(角色)
      end
    else
      角色.卡册列表[编号].数量 = 当前数量 - 1
    end
    self:保存当前角色数据(角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/你取出了#R/" .. tostring(卡片.名称) .. "#Y/ x1。"},
      {序号 = 10, 内容 = 角色},
      {序号 = 118, 内容 = {空位 = 计算卡册空位(角色)}},
      {序号 = 119, 内容 = 角色.卡册列表}
    }
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 包裹 = {银子 = 角色.银子 or 0, 师贡 = 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 道具 = {}, 限制 = {}}
    for i = 1, 144 do
      包裹.道具[i] = 道具列表[i]
    end
    回包[#回包 + 1] = {序号 = 3501, 内容 = 包裹}
    回包[#回包 + 1] = {序号 = 3502, 内容 = {道具 = 包裹.道具}}
    return 回包
  end

  function 本地系统服务:处理解除变身卡()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 已解除 = 清理当前变身状态(角色)
    if not 已解除 then
      return {}
    end
    self:保存当前角色数据(角色)
    local 回包 = {
      {序号 = 108, 内容 = {变身数据 = nil}},
      {序号 = 7, 内容 = "#Y/当前变身状态已结束。"}
    }
    local 追踪回包 = 生成追踪回包(角色)
    for i = 1, #追踪回包 do
      回包[#回包 + 1] = 追踪回包[i]
    end
    return 回包
  end

  function 本地系统服务:处理商店购买(内容)
    local 角色 = self:取当前角色()
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(内容) ~= "table" then
      return {}
    end
    local 分组 = 内容.分组
    local 商品序号 = tonumber(内容.商品 or 0) or 0
    local 数量 = tonumber(内容.数量 or 1) or 1
    if type(分组) ~= "string" or 分组 == "" or 商品序号 <= 0 or 数量 <= 0 then
      return {{序号 = 7, 内容 = "#Y/商店购买参数无效。"}}
    end
    local 数据 = 确保商店数据()
    if type(数据) ~= "table" or type(数据[分组]) ~= "table" or type(数据[分组][商品序号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前商店数据不可用，请稍后再试。"}}
    end
    local 条目 = 数据[分组][商品序号]
    local 单价 = tonumber(条目.价格 or 0) or 0
    local 总价 = 单价 * 数量
    local 购买前任务阶段 = type(角色.单机任务) == "table" and 角色.单机任务.阶段 or nil
    local 购买前已购药品 = type(角色.单机任务) == "table" and 角色.单机任务.已购药品 or nil
    if (角色.银子 or 0) < 总价 then
      return {{序号 = 7, 内容 = "#Y/你的银子不够，暂时买不起这些道具。"}}
    end
    local 道具数据 = 生成购买道具数据(条目, 数量)
    local 成功, 信息
    if 道具数据.可叠加 then
      成功, 信息 = self.存档:添加道具(当前账号, 角色.数字id, 道具数据)
      if not 成功 then
        return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹已经满了。")}}
      end
    else
      for i = 1, 数量 do
        成功, 信息 = self.存档:添加道具(当前账号, 角色.数字id, 生成购买道具数据(条目, 1))
        if not 成功 then
          return {{序号 = 7, 内容 = "#Y/包裹空间不足，未能完成全部购买。"}}
        end
      end
    end
    角色.银子 = (角色.银子 or 0) - 总价
    if 角色.单机任务 ~= nil and 角色.单机任务.阶段 == 9 and 条目.总类 == 2 then
      角色.单机任务.阶段 = 10
    elseif 角色.单机任务 ~= nil and 角色.单机任务.阶段 == 11 and 条目.总类 == 1 and 条目.分类 == 4 then
      角色.单机任务.已购药品 = true
    end
    self.存档:保存角色(当前账号, 角色)
    local 任务数据, 追踪数据 = 取单机任务内容(角色)
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 包裹 = {银子 = 角色.银子 or 0, 师贡 = 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 道具 = {}, 限制 = {}}
    local 任务已变更 = false
    if type(角色.单机任务) == "table" then
      if 角色.单机任务.阶段 ~= 购买前任务阶段 or 角色.单机任务.已购药品 ~= 购买前已购药品 then
        任务已变更 = true
      end
    elseif 购买前任务阶段 ~= nil or 购买前已购药品 ~= nil then
      任务已变更 = true
    end
    for i = 1, 144 do
      包裹.道具[i] = 道具列表[i]
    end
    local 回包 = {
      {序号 = 7, 内容 = "#Y/购买成功，获得了#R/" .. 条目.名称 .. "#Y/ x" .. tostring(数量) .. "。"},
      {序号 = 10, 内容 = 角色},
      {序号 = 3501, 内容 = 包裹},
      {序号 = 3502, 内容 = {道具 = 包裹.道具}},
      {序号 = 46, 内容 = 追踪数据}
    }
    if 任务已变更 then
      回包[#回包 + 1] = {序号 = 40, 内容 = 任务数据}
    end
    return 回包
  end

  function 本地系统服务:处理兑换商店购买(内容)
    local 角色 = self:取当前角色()
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(内容) ~= "table" then
      return {}
    end
    local 分组 = 内容.分组
    local 商品序号 = tonumber(内容.商品 or 0) or 0
    local 数量 = tonumber(内容.数量 or 1) or 1
    if type(分组) ~= "string" or 分组 == "" or 商品序号 <= 0 or 数量 <= 0 then
      return {{序号 = 7, 内容 = "#Y/兑换参数无效。"}}
    end
    local 数据 = 确保兑换数据()
    if type(数据) ~= "table" or type(数据[分组]) ~= "table" or type(数据[分组][商品序号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前兑换数据不可用，请稍后再试。"}}
    end
    local 条目 = 深拷贝数据(数据[分组][商品序号])
    local 单价 = tonumber(条目.价格 or 0) or 0
    local 总价 = 单价 * 数量
    if (角色.积分组 and 角色.积分组[分组] or 0) < 总价 then
      return {{序号 = 7, 内容 = "#Y/兑换积分不足。"}}
    end
    return {}
  end
end
