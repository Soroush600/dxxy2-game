return function(本地系统服务, 共享)
  local 构造单机好友条目 = 共享.构造单机好友条目
  local 构造本地联系人快照 = 共享.构造本地联系人快照
  local 查找本地联系人 = 共享.查找本地联系人
  local 移除本地联系人 = 共享.移除本地联系人
  local 写入最近联系人 = 共享.写入最近联系人
  local 确保单机好友数据 = 共享.确保单机好友数据

  function 本地系统服务:处理打开好友列表()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    确保单机好友数据(角色)
    return {
      {序号 = 50, 内容 = 角色.好友数据}
    }
  end

  function 本地系统服务:处理刷新好友列表()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    确保单机好友数据(角色)
    return {
      {序号 = 53, 内容 = 角色.好友数据}
    }
  end

  function 本地系统服务:处理添加好友(内容)
    local 角色 = self:取当前角色()
    local 目标id = type(内容) == "table" and (tonumber(内容.id or 0) or 0) or 0
    if type(角色) ~= "table" or 目标id <= 0 then
      return {{序号 = 7, 内容 = "#Y/未找到要添加的好友。"}}
    end
    确保单机好友数据(角色)
    if 目标id == (tonumber(角色.数字id or 0) or 0) then
      return {{序号 = 7, 内容 = "#Y/单机模式下不能把自己加为好友。"}}
    end
    for i = 1, #角色.好友数据.好友 do
      if tonumber(角色.好友数据.好友[i].id or 0) == 目标id then
        return {
          {序号 = 53, 内容 = 角色.好友数据},
          {序号 = 7, 内容 = "#Y/该联系人已经在你的本地好友列表中了。"}
        }
      end
    end
    local 名称 = "玩家" .. tostring(目标id)
    if type(内容) == "table" and type(内容.名称) == "string" and 内容.名称 ~= "" then
      名称 = 内容.名称
    end
    移除本地联系人(角色.好友数据.黑名单, 目标id)
    角色.好友数据.好友[#角色.好友数据.好友 + 1] = 构造单机好友条目(角色, 目标id, 名称)
    self:保存当前角色数据(角色)
    return {
      {序号 = 53, 内容 = 角色.好友数据},
      {序号 = 7, 内容 = "#Y/已将#R/" .. 名称 .. "#Y/加入本地好友列表。"}
    }
  end

  function 本地系统服务:处理删除好友(内容)
    local 角色 = self:取当前角色()
    local 目标id = type(内容) == "table" and (tonumber(内容.id or 0) or 0) or 0
    if type(角色) ~= "table" or 目标id <= 0 then
      return {{序号 = 7, 内容 = "#Y/未找到要删除的好友。"}}
    end
    确保单机好友数据(角色)
    local 删除名称 = nil
    for i = #角色.好友数据.好友, 1, -1 do
      if tonumber(角色.好友数据.好友[i].id or 0) == 目标id then
        删除名称 = 角色.好友数据.好友[i].名称 or ("玩家" .. tostring(目标id))
        table.remove(角色.好友数据.好友, i)
        break
      end
    end
    if 删除名称 == nil then
      return {{序号 = 7, 内容 = "#Y/该联系人当前不在本地好友列表中。"}}
    end
    self:保存当前角色数据(角色)
    return {
      {序号 = 53, 内容 = 角色.好友数据},
      {序号 = 7, 内容 = "#Y/你已与#R/" .. 删除名称 .. "#Y/解除本地好友关系。"}
    }
  end

  function 本地系统服务:处理发送好友消息(内容)
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" or type(内容) ~= "table" then
      return {}
    end
    local 目标id = tonumber(内容.id or 0) or 0
    local 文本 = tostring(内容.内容 or "")
    if 目标id <= 0 or 文本 == "" then
      return {{序号 = 7, 内容 = "#Y/消息内容不能为空。"}}
    end
    if utf8 ~= nil and utf8.len ~= nil and utf8.offset ~= nil then
      local 长度 = utf8.len(文本)
      if 长度 ~= nil and 长度 > 120 then
        local 截止 = utf8.offset(文本, 121)
        if 截止 ~= nil then
          文本 = string.sub(文本, 1, 截止 - 1)
        end
      end
    elseif #文本 > 360 then
      文本 = string.sub(文本, 1, 360)
    end
    local 目标名称 = "玩家" .. tostring(目标id)
    确保单机好友数据(角色)
    for i = 1, #角色.好友数据.好友 do
      if tonumber(角色.好友数据.好友[i].id or 0) == 目标id then
        目标名称 = 角色.好友数据.好友[i].名称 or 目标名称
        break
      end
    end
    local 消息回包 = {
      id = 目标id,
      信息 = (角色.名称 or "我") .. ":",
      内容 = 文本
    }
    写入最近联系人(角色, {
      id = 目标id,
      名称 = tostring(内容.名称 or 目标名称),
      模型 = 内容.模型,
      等级 = 内容.等级,
      转生 = 内容.转生,
      飞升 = 内容.飞升,
      种族 = 内容.种族,
      性别 = 内容.性别,
      称谓 = 内容.称谓,
      帮派 = 内容.帮派,
      好友度 = 内容.好友度
    })
    self:保存当前角色数据(角色)
    return {
      {序号 = 53, 内容 = 角色.好友数据},
      {序号 = 55, 内容 = 消息回包},
      {序号 = 7, 内容 = "#Y/你向#R/" .. 目标名称 .. "#Y/发送了一条本地留言。"}
    }
  end

  function 本地系统服务:处理好友分组登记(内容)
    local 角色 = self:取当前角色()
    local 目标id = type(内容) == "table" and (tonumber(内容.id or 0) or 0) or 0
    if type(角色) ~= "table" or 目标id <= 0 then
      return {{序号 = 7, 内容 = "#Y/未找到要整理的好友。"}}
    end
    确保单机好友数据(角色)
    local 条目 = 查找本地联系人(角色.好友数据.好友, 目标id)
    if type(条目) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/该联系人当前不在本地好友列表中。"}}
    end
    local 已存在 = 查找本地联系人(角色.好友数据.最近, 目标id) ~= nil
    local 快照 = 写入最近联系人(角色, 条目)
    self:保存当前角色数据(角色)
    return {
      {序号 = 53, 内容 = 角色.好友数据},
      {序号 = 7, 内容 = 已存在 and "#Y/已更新#R/" .. tostring(快照.名称 or "该联系人") .. "#Y/在最近联系人中的位置。" or "#Y/已将#R/" .. tostring(快照.名称 or "该联系人") .. "#Y/加入最近联系人分组。"}
    }
  end

  function 本地系统服务:处理好友举报(内容)
    local 角色 = self:取当前角色()
    local 目标id = type(内容) == "table" and (tonumber(内容.id or 0) or 0) or 0
    if type(角色) ~= "table" or 目标id <= 0 then
      return {{序号 = 7, 内容 = "#Y/未找到要举报的联系人。"}}
    end
    确保单机好友数据(角色)
    if 查找本地联系人(角色.好友数据.黑名单, 目标id) ~= nil then
      return {
        {序号 = 53, 内容 = 角色.好友数据},
        {序号 = 7, 内容 = "#Y/该联系人已经在本地黑名单中。"}
      }
    end
    local 条目 = 移除本地联系人(角色.好友数据.好友, 目标id)
    if type(条目) ~= "table" then
      条目 = 移除本地联系人(角色.好友数据.临时, 目标id)
    end
    if type(条目) ~= "table" then
      条目 = 移除本地联系人(角色.好友数据.最近, 目标id)
    else
      移除本地联系人(角色.好友数据.最近, 目标id)
    end
    if type(条目) ~= "table" then
      条目 = 构造本地联系人快照(角色, 内容)
    end
    角色.好友数据.黑名单[#角色.好友数据.黑名单 + 1] = 条目
    self:保存当前角色数据(角色)
    return {
      {序号 = 53, 内容 = 角色.好友数据},
      {序号 = 7, 内容 = "#Y/已将#R/" .. tostring(条目.名称 or "该联系人") .. "#Y/加入本地黑名单。"}
    }
  end
end
