return function(本地系统服务, 共享)
  local 构造单机可申请帮派列表 = 共享.构造单机可申请帮派列表
  local 确保单机帮派数据 = 共享.确保单机帮派数据
  local 构造单机好友条目 = 共享.构造单机好友条目
  local 构造本地联系人快照 = 共享.构造本地联系人快照
  local 查找本地联系人 = 共享.查找本地联系人
  local 移除本地联系人 = 共享.移除本地联系人
  local 写入最近联系人 = 共享.写入最近联系人

local function 构造单机可申请帮派列表(角色)
  local 当前名称 = tostring(角色.名称 or "主角")
  return {
    {
      编号 = 1,
      帮派名称 = "单机同盟",
      帮派等级 = 1,
      帮派人数 = {当前 = 3, 上限 = 50},
      现任帮主 = {名称 = 当前名称},
      帮派宗旨 = "轻量单机帮派，支持基础管理与本地成员操作。",
      公告 = "欢迎加入单机同盟，这里会优先开放可本地闭环的帮派功能。"
    },
    {
      编号 = 2,
      帮派名称 = "东海守备",
      帮派等级 = 2,
      帮派人数 = {当前 = 8, 上限 = 60},
      现任帮主 = {名称 = "守备统领"},
      帮派宗旨 = "以稳定发展为主，适合单机体验帮派基础玩法。",
      公告 = "加入后可体验本地帮派界面、宗旨修改、成员管理等功能。"
    },
    {
      编号 = 3,
      帮派名称 = "三界游盟",
      帮派等级 = 3,
      帮派人数 = {当前 = 12, 上限 = 70},
      现任帮主 = {名称 = "逍遥盟主"},
      帮派宗旨 = "面向单机角色的演示帮派，用于承接入帮与后续本地功能。",
      公告 = "当前为本地演示帮派列表，申请后会直接加入所选帮派。"
    }
  }
end

local function 确保单机帮派数据(角色)
  角色.单机帮派数据 = type(角色.单机帮派数据) == "table" and 角色.单机帮派数据 or {}
  local 帮派数据 = 角色.单机帮派数据
  if tostring(角色.帮派 or "") == "" then
    角色.帮派 = 帮派数据.帮派名称 or "单机同盟"
  end
  帮派数据.帮派名称 = tostring(帮派数据.帮派名称 or 角色.帮派 or "单机同盟")
  帮派数据.帮派规模 = tostring(帮派数据.帮派规模 or "初级")
  帮派数据.帮派资金 = type(帮派数据.帮派资金) == "table" and 帮派数据.帮派资金 or {当前 = 500000}
  帮派数据.帮派资金.当前 = tonumber(帮派数据.帮派资金.当前 or 500000) or 500000
  帮派数据.帮派宗旨 = tostring(帮派数据.帮派宗旨 or "单机模式下可查看本地帮派信息，联机型帮派操作将逐步迁移。")
  帮派数据.成员数据 = type(帮派数据.成员数据) == "table" and 帮派数据.成员数据 or {
    构造单机帮派成员(角色, 角色.名称 or "主角", "帮主", true, 角色.数字id),
    构造单机帮派成员(角色, "单机守卫", "副帮主", false, 900001),
    构造单机帮派成员(角色, "单机执事", "帮众", false, 900002)
  }
  local 当前名称 = tostring(角色.名称 or "主角")
  local 已有自己 = false
  for i = 1, #帮派数据.成员数据 do
    local 成员 = 帮派数据.成员数据[i]
    if type(成员) == "table" and tostring(成员.id or 0) == tostring(角色.数字id or 0) then
      成员.名称 = 当前名称
      成员.在线 = true
      成员.种族 = 角色.种族 or 成员.种族 or "人"
      成员.等级 = tonumber(角色.等级 or 成员.等级 or 0) or 0
      成员.成就 = tonumber(角色.成就 or 成员.成就 or 0) or 0
      已有自己 = true
    end
  end
  if not 已有自己 then
    table.insert(帮派数据.成员数据, 1, 构造单机帮派成员(角色, 当前名称, "帮主", true, 角色.数字id))
  end
  帮派数据.申请数据 = type(帮派数据.申请数据) == "table" and 帮派数据.申请数据 or {
    {id = 910001, 名称 = "青衫客", 种族 = "人", 等级 = 102, 成就 = 1280, 贡献 = 0, 战功 = 0, 在线 = false},
    {id = 910002, 名称 = "赤焰妖", 种族 = "魔", 等级 = 118, 成就 = 1640, 贡献 = 0, 战功 = 0, 在线 = false},
    {id = 910003, 名称 = "碧霄仙", 种族 = "仙", 等级 = 126, 成就 = 2010, 贡献 = 0, 战功 = 0, 在线 = false}
  }
  帮派数据.成员数量 = {当前 = #帮派数据.成员数据, 上限 = 50}
  帮派数据.现任帮主 = {名称 = 当前名称}
  return 帮派数据
end

local function 确保单机好友数据(角色)
  角色.好友数据 = type(角色.好友数据) == "table" and 角色.好友数据 or {}
  角色.好友数据.好友 = type(角色.好友数据.好友) == "table" and 角色.好友数据.好友 or {}
  角色.好友数据.临时 = type(角色.好友数据.临时) == "table" and 角色.好友数据.临时 or {}
  角色.好友数据.最近 = type(角色.好友数据.最近) == "table" and 角色.好友数据.最近 or {}
  角色.好友数据.黑名单 = type(角色.好友数据.黑名单) == "table" and 角色.好友数据.黑名单 or {}
end

local function 移除本地联系人(列表, 目标id)
  if type(列表) ~= "table" or 目标id <= 0 then
    return nil
  end
  for i = #列表, 1, -1 do
    local 条目 = 列表[i]
    if type(条目) == "table" and (tonumber(条目.id or 0) or 0) == 目标id then
      table.remove(列表, i)
      return 条目
    end
  end
end

local function 查找本地联系人(列表, 目标id)
  if type(列表) ~= "table" or 目标id <= 0 then
    return nil
  end
  for i = 1, #列表 do
    local 条目 = 列表[i]
    if type(条目) == "table" and (tonumber(条目.id or 0) or 0) == 目标id then
      return 条目
    end
  end
end

local function 构造本地联系人快照(角色, 内容)
  local 目标id = type(内容) == "table" and (tonumber(内容.id or 0) or 0) or 0
  if 目标id <= 0 then
    return nil
  end
  local 条目 = 构造单机好友条目(角色, 目标id, tostring(type(内容) == "table" and 内容.名称 or ("玩家" .. tostring(目标id))))
  if type(内容) == "table" then
    条目.名称 = tostring(内容.名称 or 条目.名称 or ("玩家" .. tostring(目标id)))
    条目.模型 = tostring(内容.模型 or 条目.模型 or "逍遥生")
    条目.等级 = tonumber(内容.等级 or 条目.等级 or 80) or 80
    条目.转生 = tonumber(内容.转生 or 条目.转生 or 0) or 0
    if 内容.飞升 ~= nil then
      条目.飞升 = 内容.飞升
    end
    条目.种族 = tostring(内容.种族 or 条目.种族 or "人")
    条目.称谓 = tostring(内容.称谓 or 条目.称谓 or "本地联系人")
    条目.帮派 = tostring(内容.帮派 or 条目.帮派 or "")
    条目.好友度 = tonumber(内容.好友度 or 条目.好友度 or 0) or 0
  end
  return 条目
end

local function 写入最近联系人(角色, 内容)
  local 条目 = 构造本地联系人快照(角色, 内容)
  if type(条目) ~= "table" then
    return nil
  end
  移除本地联系人(角色.好友数据.最近, tonumber(条目.id or 0) or 0)
  table.insert(角色.好友数据.最近, 1, 条目)
  while #角色.好友数据.最近 > 20 do
    table.remove(角色.好友数据.最近)
  end
  return 条目
end

local function 写入临时联系人(角色, 内容)
  local 条目 = 构造本地联系人快照(角色, 内容)
  if type(条目) ~= "table" then
    return nil
  end
  local 目标id = tonumber(条目.id or 0) or 0
  if 查找本地联系人(角色.好友数据.好友, 目标id) ~= nil then
    return 条目
  end
  if 查找本地联系人(角色.好友数据.黑名单, 目标id) ~= nil then
    return 条目
  end
  移除本地联系人(角色.好友数据.临时, 目标id)
  table.insert(角色.好友数据.临时, 1, 条目)
  while #角色.好友数据.临时 > 20 do
    table.remove(角色.好友数据.临时)
  end
  return 条目
end

end
