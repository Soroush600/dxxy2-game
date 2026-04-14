local 本地队伍服务 = class()

local function 深拷贝(数据, 已拷贝)
  if type(数据) ~= "table" then
    return 数据
  end
  已拷贝 = 已拷贝 or {}
  if 已拷贝[数据] ~= nil then
    return 已拷贝[数据]
  end
  local 副本 = {}
  已拷贝[数据] = 副本
  for k, v in pairs(数据) do
    副本[深拷贝(k, 已拷贝)] = 深拷贝(v, 已拷贝)
  end
  return setmetatable(副本, getmetatable(数据))
end

local function 构造队员数据(来源, 覆盖)
  local 数据 = {
    id = tonumber(type(来源) == "table" and (来源.数字id or 来源.ID or 来源.id) or 0) or 0,
    数字id = tonumber(type(来源) == "table" and (来源.数字id or 来源.ID or 来源.id) or 0) or 0,
    名称 = tostring(type(来源) == "table" and (来源.名称 or "") or ""),
    等级 = tonumber(type(来源) == "table" and (来源.等级 or 0) or 0) or 0,
    模型 = tostring(type(来源) == "table" and (来源.模型 or 来源.造型 or "") or ""),
    种族 = tostring(type(来源) == "table" and (来源.种族 or "") or ""),
    性别 = tostring(type(来源) == "table" and (来源.性别 or "") or ""),
    转生 = tonumber(type(来源) == "table" and (来源.转生 or 0) or 0) or 0,
    飞升 = type(来源) == "table" and 来源.飞升 or nil
  }
  if type(覆盖) == "table" then
    for k, v in pairs(覆盖) do
      数据[k] = v
    end
  end
  return 数据
end

local function 确保单机好友数据(角色)
  角色.好友数据 = type(角色.好友数据) == "table" and 角色.好友数据 or {}
  角色.好友数据.好友 = type(角色.好友数据.好友) == "table" and 角色.好友数据.好友 or {}
  角色.好友数据.临时 = type(角色.好友数据.临时) == "table" and 角色.好友数据.临时 or {}
  角色.好友数据.最近 = type(角色.好友数据.最近) == "table" and 角色.好友数据.最近 or {}
  角色.好友数据.黑名单 = type(角色.好友数据.黑名单) == "table" and 角色.好友数据.黑名单 or {}
end

local function 写入最近联系人(角色, 内容)
  if type(角色) ~= "table" or type(内容) ~= "table" then
    return
  end
  确保单机好友数据(角色)
  local 目标id = tonumber(内容.id or 0) or 0
  if 目标id <= 0 then
    return
  end
  for i = #角色.好友数据.最近, 1, -1 do
    local 条目 = 角色.好友数据.最近[i]
    if type(条目) == "table" and (tonumber(条目.id or 0) or 0) == 目标id then
      table.remove(角色.好友数据.最近, i)
      break
    end
  end
  table.insert(角色.好友数据.最近, 1, {
    id = 目标id,
    名称 = tostring(内容.名称 or ("玩家" .. tostring(目标id))),
    等级 = tonumber(内容.等级 or 0) or 0,
    模型 = tostring(内容.模型 or "飞燕女"),
    种族 = tostring(内容.种族 or "人"),
    性别 = tostring(内容.性别 or "女"),
    转生 = tonumber(内容.转生 or 0) or 0,
    飞升 = 内容.飞升,
    称谓 = tostring(内容.称谓 or "本地联系人"),
    帮派 = tostring(内容.帮派 or ""),
    好友度 = tonumber(内容.好友度 or 0) or 0
  })
  while #角色.好友数据.最近 > 20 do
    table.remove(角色.好友数据.最近)
  end
end

function 本地队伍服务:初始化(状态, 存档)
  self.状态 = 状态
  self.存档 = 存档
end

function 本地队伍服务:取队伍状态()
  local 队伍 = self.状态:取或创建单机队伍()
  队伍.成员 = type(队伍.成员) == "table" and 队伍.成员 or {}
  队伍.申请 = type(队伍.申请) == "table" and 队伍.申请 or {}
  队伍.已组队 = 队伍.已组队 == true
  local 待移交 = tonumber(队伍.待移交 or 0) or 0
  if 待移交 <= 1 or 队伍.成员[待移交] == nil then
    队伍.待移交 = nil
  else
    队伍.待移交 = 待移交
  end
  return 队伍
end

function 本地队伍服务:确保默认申请列表(角色)
  local 队伍 = self:取队伍状态()
  if #队伍.申请 > 0 then
    return
  end
  local 模板 = {
    {id = 90001, 名称 = "单机甲", 等级 = math.max(1, (tonumber(角色.等级 or 0) or 0) - 3), 模型 = "逍遥生", 种族 = "人", 性别 = "男", 转生 = tonumber(角色.转生 or 0) or 0},
    {id = 90002, 名称 = "单机乙", 等级 = math.max(1, (tonumber(角色.等级 or 0) or 0) - 1), 模型 = "狐美人", 种族 = "魔", 性别 = "女", 转生 = tonumber(角色.转生 or 0) or 0},
    {id = 90003, 名称 = "单机丙", 等级 = math.max(1, tonumber(角色.等级 or 0) or 0), 模型 = "神天兵", 种族 = "仙", 性别 = "男", 转生 = tonumber(角色.转生 or 0) or 0}
  }
  队伍.申请 = {}
  for i = 1, #模板 do
    队伍.申请[#队伍.申请 + 1] = 构造队员数据(模板[i])
  end
end

function 本地队伍服务:构造队伍成员列表()
  local 队伍 = self:取队伍状态()
  return 深拷贝(队伍.成员)
end

function 本地队伍服务:清理待移交()
  local 队伍 = self:取队伍状态()
  队伍.待移交 = nil
  return 队伍
end

function 本地队伍服务:处理切换组队鼠标()
  local 队伍 = self:取队伍状态()
  if 队伍.已组队 and #队伍.成员 > 0 then
    return {
      {序号 = 4002, 内容 = self:构造队伍成员列表()}
    }
  end
  return {
    {序号 = 4001, 内容 = {}}
  }
end

function 本地队伍服务:处理创建或加入队伍(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  if type(角色) ~= "table" or type(当前账号) ~= "string" then
    self:清理待移交()
    return {}
  end
  local 队伍 = self:取队伍状态()
  local 目标id = type(内容) == "table" and (tonumber(内容.id or 0) or 0) or 0
  local 目标名称 = type(内容) == "table" and tostring(内容.名称 or "") or ""
  local 目标等级 = type(内容) == "table" and (tonumber(内容.等级 or 0) or 0) or 0
  local 目标模型 = type(内容) == "table" and tostring(内容.模型 or "") or ""
  local 目标种族 = type(内容) == "table" and tostring(内容.种族 or "") or ""
  local 目标性别 = type(内容) == "table" and tostring(内容.性别 or "") or ""
  local 目标转生 = type(内容) == "table" and (tonumber(内容.转生 or 0) or 0) or 0
  local 目标飞升 = type(内容) == "table" and 内容.飞升 or nil
  if 目标id > 0 and 目标名称 ~= "" then
    队伍.成员 = type(队伍.成员) == "table" and 队伍.成员 or {}
    if not 队伍.已组队 or #队伍.成员 == 0 then
      队伍.已组队 = true
      self:清理待移交()
      队伍.成员 = {构造队员数据(角色)}
    end
    for i = 1, #队伍.成员 do
      if (tonumber(队伍.成员[i].id or 0) or 0) == 目标id then
        self:清理待移交()
        return {
          {序号 = 4002, 内容 = self:构造队伍成员列表()},
          {序号 = 7, 内容 = "#Y/#R/" .. 目标名称 .. "#Y/已在当前队伍中。"}
        }
      end
    end
    if #队伍.成员 >= 5 then
      self:清理待移交()
      return {
        {序号 = 4002, 内容 = self:构造队伍成员列表()},
        {序号 = 7, 内容 = "#Y/当前队伍人数已满。"}
      }
    end
    队伍.成员[#队伍.成员 + 1] = 构造队员数据({
      id = 目标id,
      名称 = 目标名称,
      等级 = math.max(1, 目标等级 > 0 and 目标等级 or (tonumber(角色.等级 or 0) or 0)),
      模型 = 目标模型 ~= "" and 目标模型 or "飞燕女",
      种族 = 目标种族 ~= "" and 目标种族 or "人",
      性别 = 目标性别 ~= "" and 目标性别 or "女",
      转生 = 目标转生 > 0 and 目标转生 or (tonumber(角色.转生 or 0) or 0),
      飞升 = 目标飞升
    })
    self:确保默认申请列表(角色)
    写入最近联系人(角色, {
      id = 目标id,
      名称 = 目标名称,
      等级 = math.max(1, 目标等级 > 0 and 目标等级 or (tonumber(角色.等级 or 0) or 0)),
      模型 = 目标模型 ~= "" and 目标模型 or "飞燕女",
      种族 = 目标种族 ~= "" and 目标种族 or "人",
      性别 = 目标性别 ~= "" and 目标性别 or "女",
      转生 = 目标转生 > 0 and 目标转生 or (tonumber(角色.转生 or 0) or 0),
      飞升 = 目标飞升
    })
    if self.存档 ~= nil and type(self.存档.保存角色) == "function" then
      self.存档:保存角色(当前账号, 角色)
    end
    return {
      {序号 = 4002, 内容 = self:构造队伍成员列表()},
      {序号 = 4006, 内容 = {逻辑 = true}},
      {序号 = 7, 内容 = "#Y/已邀请#R/" .. 目标名称 .. "#Y/加入当前单机队伍。"}
    }
  end
  队伍.已组队 = true
  self:清理待移交()
  队伍.成员 = {
    构造队员数据(角色),
    构造队员数据({id = 91001, 名称 = "单机队友一", 等级 = math.max(1, (tonumber(角色.等级 or 0) or 0) - 2), 模型 = "飞燕女", 种族 = "人", 性别 = "女", 转生 = tonumber(角色.转生 or 0) or 0}),
    构造队员数据({id = 91002, 名称 = "单机队友二", 等级 = math.max(1, tonumber(角色.等级 or 0) or 0), 模型 = "巨魔王", 种族 = "魔", 性别 = "男", 转生 = tonumber(角色.转生 or 0) or 0})
  }
  self:确保默认申请列表(角色)
  return {
    {序号 = 4002, 内容 = self:构造队伍成员列表()},
    {序号 = 4006, 内容 = {逻辑 = true}}
  }
end

function 本地队伍服务:处理打开申请列表()
  local 角色 = self.状态:取角色()
  if type(角色) ~= "table" then
    self:清理待移交()
    return {}
  end
  self:确保默认申请列表(角色)
  local 队伍 = self:取队伍状态()
  return {
    {序号 = 4010, 内容 = 深拷贝(队伍.申请)}
  }
end

function 本地队伍服务:处理同意申请(内容)
  local 队伍 = self:取队伍状态()
  local 序列 = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
  if 序列 <= 0 or type(队伍.申请[序列]) ~= "table" then
    self:清理待移交()
    return {}
  end
  if not 队伍.已组队 then
    队伍.已组队 = true
  end
  if #队伍.成员 >= 5 then
    self:清理待移交()
    return {
      {序号 = 7, 内容 = "#Y/当前队伍人数已满。"}
    }
  end
  队伍.成员[#队伍.成员 + 1] = 深拷贝(队伍.申请[序列])
  table.remove(队伍.申请, 序列)
  self:清理待移交()
  return {
    {序号 = 4004, 内容 = self:构造队伍成员列表()},
    {序号 = 4013, 内容 = 深拷贝(队伍.申请)}
  }
end

function 本地队伍服务:处理拒绝申请(内容)
  local 队伍 = self:取队伍状态()
  local 序列 = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
  if 序列 <= 0 or 队伍.申请[序列] == nil then
    self:清理待移交()
    return {}
  end
  table.remove(队伍.申请, 序列)
  return {
    {序号 = 4013, 内容 = 深拷贝(队伍.申请)}
  }
end

function 本地队伍服务:处理退出或解散队伍()
  local 队伍 = self:取队伍状态()
  队伍.成员 = {}
  队伍.申请 = {}
  队伍.已组队 = false
  self:清理待移交()
  return {
    {序号 = 4012, 内容 = {}},
    {序号 = 4008, 内容 = {逻辑 = false}}
  }
end

function 本地队伍服务:处理请离队伍(内容)
  local 队伍 = self:取队伍状态()
  local 序列 = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
  if 序列 <= 1 or 队伍.成员[序列] == nil then
    self:清理待移交()
    return {
      {序号 = 7, 内容 = "#Y/您不能将自己请离队伍"}
    }
  end
  table.remove(队伍.成员, 序列)
  self:清理待移交()
  return {
    {序号 = 4004, 内容 = self:构造队伍成员列表()}
  }
end

function 本地队伍服务:处理移交队长(内容)
  local 队伍 = self:取队伍状态()
  local 序列 = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
  if 序列 <= 1 or 队伍.成员[序列] == nil then
    self:清理待移交()
    return {
      {序号 = 7, 内容 = "#Y/您不能将自己提升为队长"}
    }
  end
  队伍.待移交 = 序列
  return {
    {序号 = 4016, 内容 = {}}
  }
end

function 本地队伍服务:处理调整队伍位置(内容)
  local 队伍 = self:取队伍状态()
  local a = type(内容) == "table" and (tonumber(内容.序列 or 0) or 0) or 0
  local b = type(内容) == "table" and (tonumber(内容.目标 or 0) or 0) or 0
  if a <= 0 or b <= 0 or 队伍.成员[a] == nil or 队伍.成员[b] == nil or a == b then
    self:清理待移交()
    return {}
  end
  队伍.成员[a], 队伍.成员[b] = 队伍.成员[b], 队伍.成员[a]
  self:清理待移交()
  return {
    {序号 = 4004, 内容 = self:构造队伍成员列表()}
  }
end

function 本地队伍服务:处理清空申请列表()
  local 队伍 = self:取队伍状态()
  队伍.申请 = {}
  self:清理待移交()
  return {
    {序号 = 4013, 内容 = {}}
  }
end

function 本地队伍服务:处理确认移交队长()
  local 队伍 = self:取队伍状态()
  local 序列 = tonumber(队伍.待移交 or 0) or 0
  if 序列 <= 1 or 队伍.成员[序列] == nil then
    self:清理待移交()
    return {}
  end
  队伍.成员[1], 队伍.成员[序列] = 队伍.成员[序列], 队伍.成员[1]
  self:清理待移交()
  return {
    {序号 = 4004, 内容 = self:构造队伍成员列表()}
  }
end

function 本地队伍服务:处理查看队员()
  local 队伍 = self:取队伍状态()
  local 队长 = 队伍.成员[1]
  if type(队长) ~= "table" then
    self:清理待移交()
    return {}
  end
  return {
    {序号 = 4015, 内容 = 深拷贝(队长)}
  }
end

function 本地队伍服务:处理(序号, 内容)
  if self.状态:取角色() == nil then
    self:清理待移交()
    return {}
  end
  if 序号 == 4001 then
    return self:处理切换组队鼠标()
  elseif 序号 == 4002 then
    return self:处理创建或加入队伍(内容)
  elseif 序号 == 4003 then
    return self:处理打开申请列表()
  elseif 序号 == 4004 then
    return self:处理同意申请(内容)
  elseif 序号 == 4005 then
    return self:处理拒绝申请(内容)
  elseif 序号 == 4006 then
    return self:处理退出或解散队伍()
  elseif 序号 == 4007 then
    return self:处理请离队伍(内容)
  elseif 序号 == 4010 then
    return self:处理移交队长(内容)
  elseif 序号 == 4013 then
    return self:处理调整队伍位置(内容)
  elseif 序号 == 4014 then
    return self:处理清空申请列表()
  elseif 序号 == 4015 then
    return self:处理确认移交队长()
  elseif 序号 == 4011 then
    return self:处理查看队员()
  end
  self:清理待移交()
  return {}
end

return 本地队伍服务
