return function(本地系统服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据

local function 确保单机召唤兽仓库(角色)
  if type(角色.召唤兽仓库) ~= "table" then
    角色.召唤兽仓库 = {}
  end
  return 角色.召唤兽仓库
end

local function 构造一键召唤列表(角色)
  local 名单 = type(角色.一键召唤列表) == "table" and 角色.一键召唤列表 or nil
  if 名单 ~= nil and #名单 > 0 then
    return 名单
  end
  名单 = {
    {id = 1, 名称 = "青竹", 模型 = "逍遥生", 转生 = 1, 等级 = 102},
    {id = 2, 名称 = "惊鸿", 模型 = "飞燕女", 转生 = 1, 等级 = 104},
    {id = 3, 名称 = "长风", 模型 = "剑侠客", 转生 = 2, 等级 = 118},
    {id = 4, 名称 = "疏影", 模型 = "俏千金", 转生 = 2, 等级 = 121},
    {id = 5, 名称 = "流云", 模型 = "祭剑魂", 转生 = 3, 飞升 = 1, 等级 = 142}
  }
  角色.一键召唤列表 = 名单
  return 名单
end

local function 构造单机队友数据(来源)
  return {
    id = tonumber(type(来源) == "table" and (来源.id or 来源.数字id or 来源.ID) or 0) or 0,
    数字id = tonumber(type(来源) == "table" and (来源.id or 来源.数字id or 来源.ID) or 0) or 0,
    名称 = tostring(type(来源) == "table" and (来源.名称 or "") or ""),
    等级 = tonumber(type(来源) == "table" and (来源.等级 or 0) or 0) or 0,
    模型 = tostring(type(来源) == "table" and (来源.模型 or 来源.造型 or "") or ""),
    种族 = tostring(type(来源) == "table" and (来源.种族 or "") or ""),
    性别 = tostring(type(来源) == "table" and (来源.性别 or "") or ""),
    转生 = tonumber(type(来源) == "table" and (来源.转生 or 0) or 0) or 0,
    飞升 = type(来源) == "table" and 来源.飞升 or nil
  }
end

local function 同步一键召唤在队状态(状态, 名单)
  local 队伍
  if type(状态) == "table" and type(状态.取或创建单机队伍) == "function" then
    队伍 = 状态:取或创建单机队伍()
  end
  local 成员 = type(队伍) == "table" and type(队伍.成员) == "table" and 队伍.成员 or {}
  for i = 1, #名单 do
    名单[i].在队伍 = false
    for n = 1, #成员 do
      if tonumber(成员[n].id or 0) == tonumber(名单[i].id or 0) then
        名单[i].在队伍 = true
        break
      end
    end
  end
end

function 本地系统服务:重置系统遇怪计数()
  self.状态:设置遇怪计数(0)
end

function 本地系统服务:处理打开一键召唤()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 名单 = 构造一键召唤列表(角色)
  local 名单副本 = 深拷贝数据(名单)
  同步一键召唤在队状态(self.状态, 名单)
  self:保存当前角色数据(角色)
  return {
    {序号 = 127, 内容 = 名单副本}
  }
end

function 本地系统服务:处理一键召唤操作(序号, 内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 召唤id = type(内容) == "table" and (tonumber(内容.召唤id or 0) or 0) or 0
  local 名单 = 构造一键召唤列表(角色)
  同步一键召唤在队状态(self.状态, 名单)
  local 目标 = nil
  for i = 1, #名单 do
    if tonumber(名单[i].id or 0) == 召唤id then
      目标 = 名单[i]
      break
    end
  end
  if type(目标) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/当前目标不存在。"}}
  end
  local 队伍 = self.状态:取或创建单机队伍()
  队伍.成员 = type(队伍.成员) == "table" and 队伍.成员 or {}
  队伍.申请 = type(队伍.申请) == "table" and 队伍.申请 or {}
  队伍.已组队 = 队伍.已组队 == true
  local 文本 = "#Y/单机模式下暂不做真实联机同步，已记录该操作。"
  if 序号 == 112 then
    local 已存在 = false
    for i = 1, #队伍.成员 do
      if tonumber(队伍.成员[i].id or 0) == tonumber(目标.id or 0) then
        已存在 = true
        break
      end
    end
    if 已存在 then
      同步一键召唤在队状态(self.状态, 名单)
      local 名单副本 = 深拷贝数据(名单)
      local 队伍成员副本 = 深拷贝数据(队伍.成员)
      return {
        {序号 = 127, 内容 = 名单副本},
        {序号 = 4004, 内容 = 队伍成员副本},
        {序号 = 7, 内容 = "#Y/#R/" .. tostring(目标.名称 or "") .. "#Y/已经在当前单机队伍中了。"}
      }
    end
    if not 队伍.已组队 or #队伍.成员 == 0 then
      队伍.成员 = {构造单机队友数据(角色)}
      队伍.已组队 = true
      队伍.待移交 = nil
    end
    if #队伍.成员 >= 5 then
      return {{序号 = 7, 内容 = "#Y/当前队伍人数已满，无法继续召唤队友。"}}
    end
    队伍.成员[#队伍.成员 + 1] = 构造单机队友数据(目标)
    同步一键召唤在队状态(self.状态, 名单)
    local 名单副本 = 深拷贝数据(名单)
    local 队伍成员副本 = 深拷贝数据(队伍.成员)
    return {
      {序号 = 127, 内容 = 名单副本},
      {序号 = 4002, 内容 = 队伍成员副本},
      {序号 = 4006, 内容 = {逻辑 = true}},
      {序号 = 7, 内容 = "#Y/你已召唤#R/" .. tostring(目标.名称 or "") .. "#Y/加入当前单机队伍。"}
    }
  elseif 序号 == 113 then
    local 删除位置 = 0
    for i = #队伍.成员, 2, -1 do
      if tonumber(队伍.成员[i].id or 0) == tonumber(目标.id or 0) then
        删除位置 = i
        break
      end
    end
    if 删除位置 == 0 then
      return {{序号 = 7, 内容 = "#Y/#R/" .. tostring(目标.名称 or "") .. "#Y/当前不在队伍中。"}}
    end
    table.remove(队伍.成员, 删除位置)
    if #队伍.成员 <= 1 then
      队伍.已组队 = #队伍.成员 == 1
    end
    同步一键召唤在队状态(self.状态, 名单)
    local 名单副本 = 深拷贝数据(名单)
    local 队伍成员副本 = 深拷贝数据(队伍.成员)
    return {
      {序号 = 127, 内容 = 名单副本},
      {序号 = 4004, 内容 = 队伍成员副本},
      {序号 = 7, 内容 = "#Y/#R/" .. tostring(目标.名称 or "") .. "#Y/已从当前单机队伍中离开。"}
    }
  elseif 序号 == 114 then
    local 目标位置 = 0
    for i = 1, #队伍.成员 do
      if tonumber(队伍.成员[i].id or 0) == tonumber(目标.id or 0) then
        目标位置 = i
        break
      end
    end
    if 目标位置 == 0 then
      return {{序号 = 7, 内容 = "#Y/#R/" .. tostring(目标.名称 or "") .. "#Y/当前不在队伍中，无法切换。"}}
    elseif 目标位置 == 1 then
      return {{序号 = 7, 内容 = "#Y/当前已经是#R/" .. tostring(目标.名称 or "") .. "#Y/在带队。"}}
    end
    队伍.成员[1], 队伍.成员[目标位置] = 队伍.成员[目标位置], 队伍.成员[1]
    队伍.待移交 = nil
    同步一键召唤在队状态(self.状态, 名单)
    local 名单副本 = 深拷贝数据(名单)
    local 队伍成员副本 = 深拷贝数据(队伍.成员)
    return {
      {序号 = 127, 内容 = 名单副本},
      {序号 = 4004, 内容 = 队伍成员副本},
      {序号 = 7, 内容 = "#Y/当前已切换为#R/" .. tostring(目标.名称 or "") .. "#Y/带队。"}
    }
  end
  return {
    {序号 = 7, 内容 = 文本}
  }
end

function 本地系统服务:处理打开召唤兽仓库()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 仓库 = 确保单机召唤兽仓库(角色)
  local 仓库副本 = 深拷贝数据(仓库)
  self:保存当前角色数据(角色)
  return {
    {序号 = 158, 内容 = 仓库副本}
  }
end

function 本地系统服务:处理召唤兽寄存(内容)
  local 角色 = self:取当前角色()
  local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
  if type(角色) ~= "table" then
    return {}
  end
  local 仓库 = 确保单机召唤兽仓库(角色)
  if 编号 <= 0 or type(角色.宝宝列表) ~= "table" or type(角色.宝宝列表[编号]) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/当前召唤兽不存在。"}}
  elseif #仓库 >= 10 then
    return {{序号 = 7, 内容 = "#Y/召唤兽仓库已经满了。"}}
  end
  local 宝宝 = table.remove(角色.宝宝列表, 编号)
  仓库[#仓库 + 1] = 宝宝
  local 宝宝副本 = 深拷贝数据(宝宝)
  local 仓库副本 = 深拷贝数据(仓库)
  local 回包 = {
    {序号 = 159, 内容 = {编号 = 编号}},
    {序号 = 158, 内容 = 仓库副本},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/已寄存召唤兽#R/" .. tostring(宝宝.名称 or "")}
  }
  if type(角色.参战宝宝) == "table" and tostring(角色.参战宝宝.认证码 or "") == tostring(宝宝.认证码 or "") then
    角色.参战宝宝 = {}
    角色.参战信息 = nil
    回包[#回包 + 1] = {序号 = 18, 内容 = {}}
  end
  if 角色.锁定首发 ~= nil and tostring(角色.锁定首发 or "") == tostring(宝宝.认证码 or "") then
    角色.锁定首发 = nil
    回包[#回包 + 1] = {序号 = 154, 内容 = {首发 = nil}}
  end
  self:保存当前角色数据(角色)
  return 回包
end

function 本地系统服务:处理召唤兽取回(内容)
  local 角色 = self:取当前角色()
  local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
  if type(角色) ~= "table" then
    return {}
  end
  local 仓库 = 确保单机召唤兽仓库(角色)
  local 上限 = type(角色.上限限制) == "table" and (tonumber(角色.上限限制.召唤兽携带 or 12) or 12) or 12
  if 编号 <= 0 or type(仓库[编号]) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/仓库里没有这只召唤兽。"}}
  elseif #(角色.宝宝列表 or {}) >= 上限 then
    return {{序号 = 7, 内容 = "#Y/当前携带召唤兽数量已达上限。"}}
  end
  local 宝宝 = table.remove(仓库, 编号)
  角色.宝宝列表 = type(角色.宝宝列表) == "table" and 角色.宝宝列表 or {}
  角色.宝宝列表[#角色.宝宝列表 + 1] = 宝宝
  self:保存当前角色数据(角色)
  return {
    {序号 = 160, 内容 = {召唤兽 = 宝宝副本}},
    {序号 = 158, 内容 = 深拷贝数据(仓库)},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/你取回了召唤兽#R/" .. tostring(宝宝.名称 or "")}
  }
end

function 本地系统服务:处理召唤兽仓库交换(内容)
  local 角色 = self:取当前角色()
  local 取出编号 = type(内容) == "table" and (tonumber(内容.取出编号 or 0) or 0) or 0
  local 存入编号 = type(内容) == "table" and (tonumber(内容.存入编号 or 0) or 0) or 0
  if type(角色) ~= "table" then
    return {}
  end
  local 仓库 = 确保单机召唤兽仓库(角色)
  if type(仓库[取出编号]) ~= "table" or type(角色.宝宝列表) ~= "table" or type(角色.宝宝列表[存入编号]) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/当前交换目标不存在。"}}
  end
  local 仓库宝宝 = 仓库[取出编号]
  local 身上宝宝 = 角色.宝宝列表[存入编号]
  仓库[取出编号] = 身上宝宝
  角色.宝宝列表[存入编号] = 仓库宝宝
  if type(角色.参战宝宝) == "table" and tostring(角色.参战宝宝.认证码 or "") == tostring(身上宝宝.认证码 or "") then
    角色.参战宝宝 = {}
    角色.参战信息 = nil
  end
  if 角色.锁定首发 ~= nil and tostring(角色.锁定首发 or "") == tostring(身上宝宝.认证码 or "") then
    角色.锁定首发 = nil
  end
  self:保存当前角色数据(角色)
  local 仓库宝宝副本 = 深拷贝数据(仓库宝宝)
  local 仓库副本 = 深拷贝数据(仓库)
  local 回包 = {
    {序号 = 161, 内容 = {编号 = 存入编号, 召唤兽 = 仓库宝宝副本}},
    {序号 = 158, 内容 = 仓库副本},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/召唤兽仓库交换完成。"}
  }
  if type(角色.参战宝宝) ~= "table" or next(角色.参战宝宝) == nil then
    回包[#回包 + 1] = {序号 = 18, 内容 = {}}
  end
  if 角色.锁定首发 == nil then
    回包[#回包 + 1] = {序号 = 154, 内容 = {首发 = nil}}
  end
  return 回包
end

function 本地系统服务:处理查看仓库召唤兽(内容)
  local 角色 = self:取当前角色()
  local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
  if type(角色) ~= "table" then
    return {}
  end
  local 仓库 = 确保单机召唤兽仓库(角色)
  if 编号 <= 0 or type(仓库[编号]) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/仓库里没有这只召唤兽。"}}
  end
  local 仓库副本 = 深拷贝数据(仓库[编号])
  return {
    {序号 = 162, 内容 = 仓库副本}
  }
end

end
