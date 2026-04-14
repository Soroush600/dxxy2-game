return function(本地道具服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据
  local 读取当前道具列表 = 共享.读取当前道具列表

  function 本地道具服务:取单机摆摊数据(角色)
    角色.单机摆摊 = type(角色.单机摆摊) == "table" and 角色.单机摆摊 or {}
    角色.单机摆摊.名称 = tostring(角色.单机摆摊.名称 or (tostring(角色.名称 or "单机角色") .. "的摊位"))
    角色.单机摆摊.物品 = type(角色.单机摆摊.物品) == "table" and 角色.单机摆摊.物品 or {}
    角色.单机摆摊.bb = type(角色.单机摆摊.bb) == "table" and 角色.单机摆摊.bb or {}
    return 角色.单机摆摊
  end

  function 本地道具服务:构造摆摊出售回包(角色, 序号)
    local 摊位 = self:取单机摆摊数据(角色)
    local 物品 = type(摊位.物品) == "table" and 摊位.物品 or {}
    local bb = type(摊位.bb) == "table" and 摊位.bb or {}
    local function 复制表(数据)
      return 深拷贝数据(数据)
    end
    return {
      序号 = 序号 or 3515,
      内容 = {
        名称 = 摊位.名称,
        摊主名称 = 角色.名称,
        id = 角色.数字id,
        物品 = 复制表(物品),
        bb = 复制表(bb),
        制造 = {}
      }
    }
  end

  function 本地道具服务:构造摆摊购买商品数据(角色, 摊位)
    local 当前账号 = self.状态:取账号()
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 物品 = {}
    local bb = {}
    local 摊位物品 = type(摊位.物品) == "table" and 摊位.物品 or {}
    local 摊位宝宝 = type(摊位.bb) == "table" and 摊位.bb or {}
    local function 复制并设置价格(数据, 价格)
      local 副本 = 深拷贝数据(数据)
      副本.价格 = tonumber(价格 or 0) or 0
      return 副本
    end
    for 格子, 价格 in pairs(摊位物品) do
      格子 = tonumber(格子 or 0) or 0
      local 道具 = 道具列表[格子]
      if 格子 > 0 and type(道具) == "table" and 道具.名称 ~= nil then
        物品[格子] = 复制并设置价格(道具, 价格)
      end
    end
    for 编号, 价格 in pairs(摊位宝宝) do
      编号 = tonumber(编号 or 0) or 0
      local 宝宝 = type(角色.宝宝列表) == "table" and 角色.宝宝列表[编号] or nil
      if 编号 > 0 and type(宝宝) == "table" and 宝宝.名称 ~= nil then
        bb[编号] = 复制并设置价格(宝宝, 价格)
      end
    end
    return {
      名称 = tostring(摊位.名称 or ""),
      摊主名称 = tostring(角色.名称 or ""),
      id = tonumber(角色.数字id or 0) or 0,
      物品 = 物品,
      bb = bb,
      摊主模型 = tostring(角色.模型 or 角色.造型 or "")
    }
  end

  function 本地道具服务:取默认单机购买摊位(角色)
    local 缓存摊位 = self.状态:取单机购买摊位()
    if type(缓存摊位) == "table" then
      return 缓存摊位
    end
    local 默认摊位 = {
      名称 = "单机便民摊位",
      摊主名称 = "单机旅人",
      id = -1,
      摊主模型 = tostring(type(角色) == "table" and (角色.模型 or 角色.造型 or "") or ""),
      物品 = {
        [1] = 构造简易摊位商品("黑山药", 500, 50, {总类 = 1, 分类 = 4, 子类 = 1, 可叠加 = true}),
        [2] = 构造简易摊位商品("香草", 500, 50, {总类 = 1, 分类 = 4, 子类 = 2, 可叠加 = true}),
        [3] = 构造简易摊位商品("随机双加药品", 3000, 10, {可叠加 = true}),
        [4] = 构造简易摊位商品("随机百分比药品", 3000, 10, {可叠加 = true}),
        [5] = 构造简易摊位商品("补天神石", 500000, 3),
        [6] = 构造简易摊位商品("神兵石", 300000, 10, {可叠加 = true}),
        [7] = 构造简易摊位商品("香火", 20000, 20, {可叠加 = true})
      },
      bb = {}
    }
    self.状态:设置单机购买摊位(默认摊位)
    return 默认摊位
  end

  function 本地道具服务:处理打开自己摊位()
    local 角色 = self.状态:取角色()
    if type(角色) ~= "table" then
      self:清理摊位浏览状态()
      return {}
    end
    self:清理摊位浏览状态()
    return {
      self:构造摆摊出售回包(角色, 3515)
    }
  end

  function 本地道具服务:处理摊位改名(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 名称 = type(内容) == "table" and tostring(内容.名称 or "") or ""
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
      self:清理摊位浏览状态()
      return {}
    end
    名称 = 名称:gsub("^%s+", ""):gsub("%s+$", "")
    if 名称 == "" then
      return {{序号 = 7, 内容 = "#Y/摊位名称不能为空。"}}
    end
    local 摊位 = self:取单机摆摊数据(角色)
    摊位.名称 = 名称
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 3516, 内容 = 名称},
      self:构造摆摊出售回包(角色, 3517)
    }
  end

  function 本地道具服务:处理摊位上架(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 价格 = type(内容) == "table" and (tonumber(内容.价格 or 0) or 0) or 0
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
      self:清理摊位浏览状态()
      return {}
    elseif 价格 <= 0 then
      return {{序号 = 7, 内容 = "#Y/请先设置商品的单价。"}}
    end
    self:清理摊位浏览状态()
    local 摊位 = self:取单机摆摊数据(角色)
    if type(内容) == "table" and 内容.bb ~= nil then
      local 编号 = tonumber(内容.bb or 0) or 0
      local 宝宝 = type(角色.宝宝列表) == "table" and 角色.宝宝列表[编号] or nil
      if 编号 <= 0 or type(宝宝) ~= "table" then
        return {{序号 = 7, 内容 = "#Y/未找到要上架的召唤兽。"}}
      elseif type(角色.参战宝宝) == "table" and tostring(角色.参战宝宝.认证码 or "") == tostring(宝宝.认证码 or "") then
        return {{序号 = 7, 内容 = "#Y/参战的召唤兽无法上架！"}}
      end
      摊位.bb[编号] = 价格
    else
      local 格子 = type(内容) == "table" and (tonumber(内容.道具 or 0) or 0) or 0
      local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
      local 道具 = 道具列表[格子]
      if 格子 <= 0 or type(道具) ~= "table" or 道具.名称 == nil then
        return self:处理刷新道具()
      elseif 道具.不可交易 ~= nil or 道具.新手装备 == true then
        return {{序号 = 7, 内容 = "#Y/该物品禁止交易"}}
      end
      摊位.物品[格子] = 价格
    end
    self.存档:保存角色(当前账号, 角色)
    return {
      self:构造摆摊出售回包(角色, 3517)
    }
  end

  function 本地道具服务:处理摊位下架(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" then
      self:清理摊位浏览状态()
      return {}
    end
    self:清理摊位浏览状态()
    local 摊位 = self:取单机摆摊数据(角色)
    if type(内容) == "table" and 内容.bb ~= nil then
      摊位.bb[tonumber(内容.bb or 0) or 0] = nil
    else
      摊位.物品[tonumber(type(内容) == "table" and 内容.道具 or 0) or 0] = nil
    end
    self.存档:保存角色(当前账号, 角色)
    return {
      self:构造摆摊出售回包(角色, 3517)
    }
  end

  function 本地道具服务:处理收摊()
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" then
      self:清理摊位浏览状态()
      return {}
    end
    self:清理摊位浏览状态()
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 3518, 内容 = {}}
    }
  end

  function 本地道具服务:处理查看摊位(内容)
    local 角色 = self.状态:取角色()
    if type(角色) ~= "table" then
      self:清理摊位浏览状态()
      return {}
    end
    local 摊位 = 深拷贝数据(self:取默认单机购买摊位(角色))
    if type(内容) == "table" and tonumber(内容.id or 0) == tonumber(角色.数字id or 0) then
      local 自己摊位 = self:取单机摆摊数据(角色)
      local 数据 = self:构造摆摊购买商品数据(角色, 自己摊位)
      self:清理摊位浏览状态()
      self.状态:设置当前浏览摊位({
        类型 = "自己",
        数据 = 数据
      })
      return {
        {序号 = 3521, 内容 = 数据}
      }
    end
    if type(内容) == "table" then
      self:清理摊位浏览状态()
      if tostring(内容.名称 or "") ~= "" then
        摊位.摊主名称 = tostring(内容.名称)
      end
      if tostring(内容.模型 or "") ~= "" then
        摊位.摊主模型 = tostring(内容.模型)
      end
      if tonumber(内容.id or 0) ~= 0 then
        摊位.id = tonumber(内容.id or 0) or 摊位.id
      end
    end
    local 当前浏览数据 = 深拷贝数据(摊位)
    self.状态:设置当前浏览摊位({
      类型 = "单机商贩",
      数据 = 当前浏览数据
    })
    return {
      {序号 = 3521, 内容 = 当前浏览数据}
    }
  end

  function 本地道具服务:处理购买摊位商品(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 浏览 = self.状态:取当前浏览摊位()
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(浏览) ~= "table" or type(浏览.数据) ~= "table" then
      self:清理摊位浏览状态()
      return {{序号 = 7, 内容 = "#Y/当前没有可购买的摊位商品。"}}
    elseif 浏览.类型 == "自己" then
      self:清理摊位浏览状态()
      return {{序号 = 7, 内容 = "#Y/当前正在查看自己的摊位，请使用下架或收摊操作。"}}
    end
    local 是否召唤兽 = type(内容) == "table" and 内容.bb ~= nil
    local 编号 = 是否召唤兽 and (tonumber(内容.bb or 0) or 0) or (type(内容) == "table" and (tonumber(内容.道具 or 0) or 0) or 0)
    local 数量 = type(内容) == "table" and math.max(1, tonumber(内容.数量 or 1) or 1) or 1
    local 商品 = 是否召唤兽 and (type(浏览.数据.bb) == "table" and 浏览.数据.bb[编号] or nil) or (type(浏览.数据.物品) == "table" and 浏览.数据.物品[编号] or nil)
    if 编号 <= 0 or type(商品) ~= "table" or 商品.名称 == nil then
      if 浏览.类型 == "单机商贩" then
        self:清理摊位浏览状态()
      else
        self:清理摊位浏览状态(true)
      end
      return {{序号 = 7, 内容 = 是否召唤兽 and "#Y/该召唤兽已下架。" or "#Y/该商品已下架。"}}
    end
    if 是否召唤兽 then
      local 总价 = tonumber(商品.价格 or 0) or 0
      if (tonumber(角色.银子 or 0) or 0) < 总价 then
        return {{序号 = 7, 内容 = "#Y/你没有那么多银子。"}}
      end
      local 宝宝列表 = type(角色.宝宝列表) == "table" and 角色.宝宝列表 or {}
      if #宝宝列表 >= 18 then
        return {{序号 = 7, 内容 = "#Y/请预留1个召唤兽空位"}}
      end
      local 新宝宝 = 深拷贝数据(商品)
      新宝宝.价格 = nil
      新宝宝.参战信息 = nil
      宝宝列表[#宝宝列表 + 1] = 新宝宝
      角色.宝宝列表 = 宝宝列表
      角色.银子 = (tonumber(角色.银子 or 0) or 0) - 总价
      浏览.数据.bb[编号] = nil
      local 当前浏览数据 = 深拷贝数据(浏览.数据)
      if 浏览.类型 == "单机商贩" then
        self.状态:设置单机购买摊位(当前浏览数据)
      end
      if (type(浏览.数据.bb) ~= "table" or next(浏览.数据.bb) == nil) and (type(浏览.数据.物品) ~= "table" or next(浏览.数据.物品) == nil) then
        if 浏览.类型 == "单机商贩" then
          self:清理摊位浏览状态()
        else
          self:清理摊位浏览状态(true)
        end
      end
      self.存档:保存角色(当前账号, 角色)
      local 回包 = {
        {序号 = 7, 内容 = "#Y/你购买了#R/" .. tostring(商品.名称) .. "#Y/。"},
        {序号 = 3520, 内容 = 角色.银子},
        {序号 = 3522, 内容 = 当前浏览数据},
        {序号 = 10, 内容 = 角色},
        {序号 = 16, 内容 = 深拷贝数据(角色.宝宝列表)}
      }
      local 召唤兽回包 = self:生成召唤兽刷新回包(角色, 新宝宝, {})
      for i = 1, #召唤兽回包 do
        回包[#回包 + 1] = 召唤兽回包[i]
      end
      return 回包
    end
    local 可购数量 = math.max(1, tonumber(商品.数量 or 1) or 1)
    if 商品.可叠加 ~= true then
      数量 = 1
    elseif 数量 > 可购数量 then
      数量 = 可购数量
    end
    local 总价 = (tonumber(商品.价格 or 0) or 0) * 数量
    if (tonumber(角色.银子 or 0) or 0) < 总价 then
      return {{序号 = 7, 内容 = "#Y/你没有那么多银子。"}}
    end
    local 新道具 = 深拷贝数据(商品)
    新道具.价格 = nil
    if 商品.可叠加 == true then
      新道具.数量 = 数量
    else
      新道具.数量 = 1
    end
    local 成功, _, 信息 = self.存档:添加道具(当前账号, 角色.数字id, 新道具)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，无法购买。")}}
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 总价
    if 商品.可叠加 == true and 可购数量 > 数量 then
      商品.数量 = 可购数量 - 数量
      浏览.数据.物品[编号] = 商品
    else
      浏览.数据.物品[编号] = nil
    end
    local 当前浏览数据 = 深拷贝数据(浏览.数据)
    if 浏览.类型 == "单机商贩" then
      self.状态:设置单机购买摊位(当前浏览数据)
    end
    if type(浏览.数据.物品) ~= "table" or next(浏览.数据.物品) == nil then
      if 浏览.类型 == "单机商贩" then
        self:清理摊位浏览状态()
      else
        self:清理摊位浏览状态(true)
      end
    end
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/你购买了#R/" .. tostring(商品.名称) .. "#Y/。"},
      {序号 = 3520, 内容 = 角色.银子},
      {序号 = 3522, 内容 = 当前浏览数据},
      {序号 = 10, 内容 = 角色}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
