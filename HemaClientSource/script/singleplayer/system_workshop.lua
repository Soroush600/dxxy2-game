return function(本地系统服务, 共享)
  local 创建默认作坊数据 = 共享.创建默认作坊数据
  local 作坊名称组 = 共享.作坊名称组
  local 构造作坊总管回包数据 = 共享.构造作坊总管回包数据
  local 构造作坊界面回包数据 = 共享.构造作坊界面回包数据
  local 取作坊升段限制 = 共享.取作坊升段限制
function 本地系统服务:处理加入作坊(内容)
  local 角色 = self:取当前角色()
  local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
  if type(角色) ~= "table" or 编号 < 1 or 编号 > 5 then
    return {{序号 = 7, 内容 = "#Y/未找到可加入的作坊。"}}
  elseif 角色.作坊数据[编号].开关 then
    return {{序号 = 7, 内容 = "#Y/你已经加入了该作坊。"}}
  end
  角色.作坊数据[编号].开关 = true
  角色.作坊数据[编号].等级 = 1
  角色.作坊数据[编号].段位 = 0
  角色.作坊数据[编号].熟练 = 0
  self:保存当前角色数据(角色)
  return {
    {序号 = 100, 内容 = 构造作坊总管回包数据(角色)},
    {序号 = 101, 内容 = 构造作坊界面回包数据(角色)},
    {序号 = 140, 内容 = 角色.玉符列表 or {}},
    {序号 = 7, 内容 = "#Y/已加入#R/" .. 角色.作坊数据[编号].名称 .. "#Y/。"}
  }
end

function 本地系统服务:处理打开作坊护身符洗练()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 已变更 = false
  if type(角色.作坊数据) ~= "table" then
    角色.作坊数据 = 创建默认作坊数据()
    已变更 = true
  end
  if type(角色.作坊数据[1]) ~= "table" then
    角色.作坊数据[1] = {名称 = 作坊名称组[1], 等级 = 1, 段位 = 0, 熟练 = 0, 开关 = true}
    已变更 = true
  elseif not 角色.作坊数据[1].开关 then
    角色.作坊数据[1].开关 = true
    if (tonumber(角色.作坊数据[1].等级 or 0) or 0) <= 0 then
      角色.作坊数据[1].等级 = 1
    end
    已变更 = true
  end
  if 已变更 then
    self:保存当前角色数据(角色)
  end
  return {
    {序号 = 100, 内容 = 构造作坊总管回包数据(角色)},
    {序号 = 101, 内容 = 构造作坊界面回包数据(角色)},
    {序号 = 140, 内容 = 角色.玉符列表 or {}}
  }
end

function 本地系统服务:处理打开作坊神兵改造()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  return {
    {序号 = 100, 内容 = 构造作坊总管回包数据(角色)},
    {序号 = 101, 内容 = 构造作坊界面回包数据(角色)},
    {序号 = 113, 内容 = {}}
  }
end

function 本地系统服务:处理脱离作坊(内容)
  local 角色 = self:取当前角色()
  local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
  if type(角色) ~= "table" or 编号 < 1 or 编号 > 6 then
    return {{序号 = 7, 内容 = "#Y/未找到要脱离的作坊。"}}
  elseif not 角色.作坊数据[编号].开关 then
    return {{序号 = 7, 内容 = "#Y/你当前并未加入该作坊。"}}
  end
  角色.作坊数据[编号].开关 = false
  角色.作坊数据[编号].等级 = 1
  角色.作坊数据[编号].段位 = 0
  角色.作坊数据[编号].熟练 = 0
  self:保存当前角色数据(角色)
  return {
    {序号 = 100, 内容 = 构造作坊总管回包数据(角色)},
    {序号 = 7, 内容 = "#Y/你已脱离#R/" .. 角色.作坊数据[编号].名称 .. "#Y/。"}
  }
end

function 本地系统服务:处理提升作坊熟练(内容)
  local 角色 = self:取当前角色()
  local 编号 = type(内容) == "table" and (tonumber(内容.状态 or 0) or 0) or 0
  local 次数 = type(内容) == "table" and (tonumber(内容.次数 or 0) or 0) or 0
  if type(角色) ~= "table" or 编号 < 1 or 编号 > 6 or not 角色.作坊数据[编号].开关 then
    return {{序号 = 7, 内容 = "#Y/请先加入对应作坊。"}}
  elseif 次数 < 1 or 次数 > 99 then
    return {{序号 = 7, 内容 = "#Y/提升次数无效。"}}
  end
  local 银子消耗 = 次数 * 100000
  local 体力消耗 = 次数 * 10
  if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/银两不足，无法提升作坊熟练。"}}
  elseif (tonumber(角色.体力 or 0) or 0) < 体力消耗 then
    return {{序号 = 7, 内容 = "#Y/体力不足，无法提升作坊熟练。"}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  角色.体力 = (tonumber(角色.体力 or 0) or 0) - 体力消耗
  角色.作坊数据[编号].熟练 = math.min(100000, (tonumber(角色.作坊数据[编号].熟练 or 0) or 0) + 次数 * 15)
  self:保存当前角色数据(角色)
  return {
    {序号 = 100, 内容 = 构造作坊总管回包数据(角色)},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/作坊熟练度提升成功。"}
  }
end

function 本地系统服务:处理提升作坊等级(内容)
  local 角色 = self:取当前角色()
  local 编号 = type(内容) == "table" and (tonumber(内容.状态 or 0) or 0) or 0
  if type(角色) ~= "table" or 编号 < 1 or 编号 > 6 or not 角色.作坊数据[编号].开关 then
    return {{序号 = 7, 内容 = "#Y/请先加入对应作坊。"}}
  end
  local 消耗 = 0
  local 当前等级 = tonumber(角色.作坊数据[编号].等级 or 0) or 0
  for i = 1, 当前等级 + 1 do
    消耗 = 消耗 + i
  end
  消耗 = 消耗 - 1
  local 银子消耗 = 消耗 * 250
  if (tonumber(角色.作坊数据[编号].熟练 or 0) or 0) < 消耗 then
    return {{序号 = 7, 内容 = "#Y/熟练度不足，请先提升熟练度。"}}
  elseif (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/银两不足，无法提升作坊等级。"}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  角色.作坊数据[编号].熟练 = (tonumber(角色.作坊数据[编号].熟练 or 0) or 0) - 消耗
  角色.作坊数据[编号].等级 = 当前等级 + 1
  self:保存当前角色数据(角色)
  return {
    {序号 = 100, 内容 = 构造作坊总管回包数据(角色)},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/作坊等级提升成功。"}
  }
end

function 本地系统服务:处理提升作坊段位(内容)
  local 角色 = self:取当前角色()
  local 编号 = type(内容) == "table" and (tonumber(内容.状态 or 0) or 0) or 0
  if type(角色) ~= "table" or 编号 < 1 or 编号 > 6 or not 角色.作坊数据[编号].开关 then
    return {{序号 = 7, 内容 = "#Y/请先加入对应作坊。"}}
  end
  local 当前段位 = tonumber(角色.作坊数据[编号].段位 or 0) or 0
  local 等级限制 = 取作坊升段限制(当前段位)
  local 银子消耗 = (当前段位 + 1) * 250000
  if (tonumber(角色.作坊数据[编号].等级 or 0) or 0) < 等级限制 then
    return {{序号 = 7, 内容 = "#Y/作坊等级不足，请先提升作坊等级。"}}
  elseif (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/银两不足，无法提升作坊段位。"}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  角色.作坊数据[编号].段位 = 当前段位 + 1
  self:保存当前角色数据(角色)
  return {
    {序号 = 100, 内容 = 构造作坊总管回包数据(角色)},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/作坊段位提升成功。"}
  }
end

function 本地系统服务:处理加入炼器坊()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 可加入 = false
  for i = 1, 5 do
    if (tonumber(角色.作坊数据[i].段位 or 0) or 0) >= 7 then
      可加入 = true
      break
    end
  end
  if not 可加入 then
    return {{序号 = 7, 内容 = "#Y/加入炼器坊至少需要任意一个作坊达到7段。"}}
  elseif 角色.作坊数据[6].开关 then
    return {{序号 = 7, 内容 = "#Y/你已经加入炼器坊了。"}}
  elseif (tonumber(角色.银子 or 0) or 0) < 1000000 then
    return {{序号 = 7, 内容 = "#Y/银两不足，无法加入炼器坊。"}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 1000000
  角色.作坊数据[6].开关 = true
  if (tonumber(角色.作坊数据[6].等级 or 0) or 0) <= 0 then
    角色.作坊数据[6].等级 = 1
  end
  self:保存当前角色数据(角色)
  return {
    {序号 = 100, 内容 = 构造作坊总管回包数据(角色)},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/你已成功加入炼器坊。"}
  }
end

function 本地系统服务:处理切换锁定首发()
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" then
    return {}
  end
  local 首发认证码 = nil
  if 角色.锁定首发 ~= nil then
    角色.锁定首发 = nil
  elseif type(角色.参战宝宝) == "table" and 角色.参战宝宝.认证码 ~= nil then
    角色.锁定首发 = 角色.参战宝宝.认证码
    首发认证码 = 角色.锁定首发
  end
  self:保存当前角色数据(角色)
  return {
    {序号 = 154, 内容 = {首发 = 首发认证码}}
  }
end

function 本地系统服务:处理玉符升级(内容)
  local 角色 = self:取当前角色()
  local 玉符 = type(内容) == "table" and (tonumber(内容.玉符 or 0) or 0) or 0
  local 数量 = type(内容) == "table" and (tonumber(内容.数量 or 0) or 0) or 0
  if type(角色) ~= "table" then
    return {}
  elseif 玉符 < 1 or 玉符 > 5 or 数量 <= 0 then
    return {{序号 = 7, 内容 = "#Y/玉符升级参数无效。"}}
  elseif 玉符 == 1 then
    return {{序号 = 7, 内容 = "#Y/当前品质玉符无需再升级。"}}
  end
  local 银子消耗表 = {0, 10000, 20000, 30000, 50000}
  local 数量消耗表 = {0, 2, 4, 6, 10}
  local 当前品质 = 玉符品质组[玉符]
  local 扣除品质 = 玉符品质组[玉符 - 1]
  local 银子消耗 = 银子消耗表[玉符] * 数量
  local 数量消耗 = 数量消耗表[玉符] * 数量
  if (tonumber(角色.积分组[扣除品质] or 0) or 0) < 数量消耗 then
    return {{序号 = 7, 内容 = "#Y/你没有足够的玉符！"}}
  elseif (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/你没有足够银两！"}}
  end
  角色.积分组[扣除品质] = (tonumber(角色.积分组[扣除品质] or 0) or 0) - 数量消耗
  角色.积分组[当前品质] = (tonumber(角色.积分组[当前品质] or 0) or 0) + 数量
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  self:保存当前角色数据(角色)
  return {
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 140, 内容 = 角色.玉符列表 or {}},
    {序号 = 7, 内容 = "#Y/升级成功！"}
  }
end

end
