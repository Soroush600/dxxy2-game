return function(本地系统服务, 共享)
  local 生成追踪回包 = 共享.生成追踪回包
  local 取单机任务内容 = 共享.取单机任务内容
  local 确保单机好友数据 = 共享.确保单机好友数据
  local 查找本地联系人 = 共享.查找本地联系人
  local 写入临时联系人 = 共享.写入临时联系人
  local 取单机商城分组 = 共享.取单机商城分组

  function 本地系统服务:处理取消任务(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 任务类型 = type(内容) == "table" and (tonumber(内容.类型 or 0) or 0) or 0
    local 任务数据 = 取单机任务内容(角色)
    local 回包 = {
      {序号 = 40, 内容 = 任务数据},
      {序号 = 47, 内容 = {}}
    }
    local 追踪回包 = 生成追踪回包(角色)
    for i = 1, #追踪回包 do
      回包[#回包 + 1] = 追踪回包[i]
    end
    if 任务类型 == 9997 then
      回包[#回包 + 1] = {序号 = 7, 内容 = "#Y/当前单机主线任务不支持取消。"}
    else
      回包[#回包 + 1] = {序号 = 7, 内容 = "#Y/当前没有可取消的单机任务。"}
    end
    return 回包
  end

  function 本地系统服务:处理打开转生窗口()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    return {
      {序号 = 107, 内容 = {}}
    }
  end

  function 本地系统服务:处理打开世界地图()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    return {
      {序号 = 121, 内容 = {}}
    }
  end

  function 本地系统服务:处理查找好友(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    确保单机好友数据(角色)
    local 查询ID = type(内容) == "table" and tostring(内容.id or "") or ""
    local 查询名称 = type(内容) == "table" and tostring(内容.名称 or "") or ""
    local function 构造查询结果(来源)
      local 基础 = type(来源) == "table" and 来源 or {}
      return {
        id = tonumber(基础.id or 角色.数字id or 0) or 0,
        名称 = tostring(基础.名称 or 角色.名称 or "单机好友"),
        转生 = tonumber(基础.转生 or 角色.转生 or 0) or 0,
        等级 = tonumber(基础.等级 or 角色.等级 or 0) or 0,
        种族 = tostring(基础.种族 or 角色.种族 or "人"),
        性别 = tostring(基础.性别 or 角色.性别 or "男"),
        模型 = tostring(基础.模型 or 角色.模型 or "逍遥生"),
        帮派 = tostring(基础.帮派 or ""),
        称谓 = tostring(基础.称谓 or "本地联系人"),
        好友度 = tonumber(基础.好友度 or 0) or 0
      }
    end
    local 搜索池 = {
      角色.好友数据.好友 or {},
      角色.好友数据.最近 or {},
      角色.好友数据.临时 or {},
      角色.好友数据.黑名单 or {}
    }
    local 命中 = nil
    if 查询ID ~= "" then
      local 目标id = tonumber(查询ID)
      if 目标id ~= nil then
        for i = 1, #搜索池 do
          命中 = 查找本地联系人(搜索池[i], 目标id)
          if type(命中) == "table" then
            break
          end
        end
        if 命中 == nil and 目标id == (tonumber(角色.数字id or 0) or 0) then
          命中 = 角色
        end
      end
    end
    if 命中 == nil and 查询名称 ~= "" then
      for i = 1, #搜索池 do
        local 列表 = 搜索池[i]
        for n = 1, #列表 do
          local 条目 = 列表[n]
          if type(条目) == "table" and tostring(条目.名称 or "") == 查询名称 then
            命中 = 条目
            break
          end
        end
        if 命中 ~= nil then
          break
        end
      end
      if 命中 == nil and 查询名称 == tostring(角色.名称 or "") then
        命中 = 角色
      end
    end
    local 结果 = nil
    if 命中 ~= nil then
      结果 = 构造查询结果(命中)
    else
      local 数字 = tonumber(查询ID)
      结果 = 构造查询结果({
        id = 数字 or 9527001,
        名称 = 查询名称 ~= "" and 查询名称 or ("玩家" .. tostring(数字 or 9527001)),
        转生 = 2,
        等级 = 118,
        种族 = "人",
        性别 = "男",
        模型 = "逍遥生",
        称谓 = "单机旅人",
        帮派 = "",
        好友度 = 0
      })
    end
    写入临时联系人(角色, 结果)
    self:保存当前角色数据(角色)
    return {
      {序号 = 157, 内容 = 结果}
    }
  end

  function 本地系统服务:处理确认购买(内容)
    if type(内容) ~= "table" then
      return {}
    end
    local 分组 = 取单机商城分组(内容.商品组号 or 内容.购买组 or 内容.分组)
    local 商品 = tonumber(内容.商品编号 or 内容.购买编号 or 内容.商品 or 0) or 0
    local 数量 = tonumber(内容.数量 or 1) or 1
    if 分组 == nil or 商品 <= 0 or 数量 <= 0 then
      return {{序号 = 7, 内容 = "#Y/确认购买参数无效。"}}
    end
    return self:处理商店购买({分组 = 分组, 商品 = 商品, 数量 = 数量})
  end
end
