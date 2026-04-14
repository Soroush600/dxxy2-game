return function(本地系统服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据

  function 本地系统服务:处理打开坐骑()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    self:保存当前角色数据(角色)
    return {
      {序号 = 106, 内容 = 角色.坐骑列表}
    }
  end

  function 本地系统服务:处理坐骑骑乘(内容)
    local 角色 = self:取当前角色()
    local 编号 = type(内容) == "table" and tonumber(内容.序列 or 0) or 0
    if type(角色) ~= "table" or 编号 <= 0 or 角色.坐骑列表[编号] == nil then
      return {{序号 = 7, 内容 = "#Y/未找到要骑乘的坐骑。"}}
    end
    for i = 1, #角色.坐骑列表 do
      角色.坐骑列表[i].乘骑 = nil
    end
    角色.坐骑列表[编号].乘骑 = true
    角色.坐骑 = 深拷贝数据(角色.坐骑列表[编号])
    self:保存当前角色数据(角色)
    return {
      {序号 = 60, 内容 = {编号 = 编号}},
      {序号 = 122, 内容 = 深拷贝数据(角色.坐骑列表[编号])},
      {序号 = 10, 内容 = 角色}
    }
  end

  function 本地系统服务:处理坐骑下骑(内容)
    local 角色 = self:取当前角色()
    local 编号 = type(内容) == "table" and tonumber(内容.序列 or 0) or 0
    if type(角色) ~= "table" or 编号 <= 0 or 角色.坐骑列表[编号] == nil then
      return {{序号 = 7, 内容 = "#Y/未找到要取消骑乘的坐骑。"}}
    end
    角色.坐骑列表[编号].乘骑 = nil
    角色.坐骑 = nil
    self:保存当前角色数据(角色)
    return {
      {序号 = 60, 内容 = {编号 = 编号}},
      {序号 = 122, 内容 = 角色.坐骑列表[编号]},
      {序号 = 10, 内容 = 角色}
    }
  end

  function 本地系统服务:处理坐骑管制(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" or type(内容) ~= "table" then
      return {}
    end
    local 坐骑编号 = tonumber(内容.坐骑编号 or 0) or 0
    local 召唤兽编号 = tonumber(内容.召唤兽编号 or 0) or 0
    if 角色.坐骑列表[坐骑编号] == nil or 角色.宝宝列表[召唤兽编号] == nil then
      return {{序号 = 7, 内容 = "#Y/请先选择一个坐骑和一只召唤兽。"}}
    end
    角色.宝宝列表[召唤兽编号].管制 = {
      名称 = 角色.坐骑列表[坐骑编号].名称,
      编号 = 坐骑编号
    }
    self:保存当前角色数据(角色)
    return {
      {序号 = 123, 内容 = {编号 = 坐骑编号, 坐骑 = 角色.坐骑列表[坐骑编号]}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/已为召唤兽分配坐骑管制。"}
    }
  end

  function 本地系统服务:处理坐骑喂养(内容)
    local 角色 = self:取当前角色()
    local 编号 = type(内容) == "table" and tonumber(内容.序列 or 0) or 0
    if type(角色) ~= "table" or 编号 <= 0 or 角色.坐骑列表[编号] == nil then
      return {{序号 = 7, 内容 = "#Y/请先选择一个坐骑。"}}
    end
    local 坐骑 = 角色.坐骑列表[编号]
    坐骑.最大体力 = tonumber(坐骑.最大体力 or 100) or 100
    坐骑.当前体力 = tonumber(坐骑.当前体力 or 坐骑.最大体力) or 坐骑.最大体力
    if 坐骑.当前体力 >= 坐骑.最大体力 then
      坐骑.当前体力 = 坐骑.最大体力
      return {{序号 = 7, 内容 = "#Y/当前坐骑体力已满。"}}
    end
    坐骑.当前体力 = 坐骑.最大体力
    if 角色.坐骑 ~= nil and 角色.坐骑.名称 == 坐骑.名称 then
      角色.坐骑 = 深拷贝数据(坐骑)
    end
    self:保存当前角色数据(角色)
    return {
      {序号 = 123, 内容 = {编号 = 编号, 坐骑 = 坐骑}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/已完成本地坐骑喂养，体力已恢复。"}
    }
  end
end
