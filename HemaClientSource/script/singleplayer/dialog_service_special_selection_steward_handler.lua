local 超级管家映射 = require("script/singleplayer/dialog_service_special_selection_steward_maps")
local 归一化事件 = 超级管家映射.归一化事件
local 固定序号事件 = 超级管家映射.固定序号事件
local 无参服务调用 = 超级管家映射.无参服务调用
local 上下文服务调用 = 超级管家映射.上下文服务调用
local 提示事件 = 超级管家映射.提示事件
local 自定义调用 = 超级管家映射.自定义调用
local 自定义处理器 = 超级管家映射.自定义处理器
local 服务字段映射 = {系统 = "取本地系统服务", 道具 = "取道具服务"}

local function 执行上下文调用(self, 清上下文, 取服务, 调用配置)
  清上下文(self)
  local 服务 = 取服务(self)
  local 处理函数 = 服务[调用配置.处理器]
  if type(处理函数) ~= "function" then
    return nil
  end
  if 调用配置.参数 ~= nil then
    return 处理函数(服务, 调用配置.参数)
  end
  return 处理函数(服务)
end

local function 执行服务调用(上下文, 调用配置)
  if type(调用配置) ~= "table" or type(调用配置.服务) ~= "string" then
    return nil
  end
  local 服务字段 = 服务字段映射[调用配置.服务]
  if type(服务字段) ~= "string" then
    return nil
  end
  local 取服务 = 上下文[服务字段]
  if type(取服务) ~= "function" then
    return nil
  end
  return 执行上下文调用(上下文.self, 上下文.清上下文, 取服务, 调用配置)
end

local function 执行固定序号调用(self, 返回固定序号, 固定序号配置)
  if type(固定序号配置) ~= "table" then
    return nil
  end
  return 返回固定序号(self, 固定序号配置.序号, 固定序号配置.内容)
end

local function 执行提示调用(self, 返回提示, 提示)
  if 提示 == nil then
    return nil
  end
  return 返回提示(self, 提示)
end

local function 执行服务规则(上下文, 调用配置)
  return 执行服务调用(上下文, 调用配置)
end

local function 执行上下文服务规则(上下文)
  local 调用配置 = 上下文服务调用[上下文.事件]
  return 执行服务规则(上下文, 调用配置)
end

local function 执行无参服务规则(上下文)
  local 调用配置 = 无参服务调用[上下文.事件]
  return 执行服务规则(上下文, 调用配置)
end

local function 创建映射规则(映射, 执行器)
  return function(上下文)
    return 执行器(上下文, 映射[上下文.事件])
  end
end

local function 执行固定序号规则(上下文, 固定序号配置)
  return 执行固定序号调用(上下文.self, 上下文.返回固定序号, 固定序号配置)
end

local function 执行提示规则(上下文, 提示)
  return 执行提示调用(上下文.self, 上下文.返回提示, 提示)
end

local 执行固定序号映射规则 = 创建映射规则(固定序号事件, 执行固定序号规则)
local 执行提示映射规则 = 创建映射规则(提示事件, 执行提示规则)
local 执行自定义映射规则 = 创建映射规则(自定义调用, function(上下文, 调用配置)
  if type(调用配置) ~= "table" or type(调用配置.处理器) ~= "string" then
    return nil
  end
  local 处理器 = 自定义处理器[调用配置.处理器]
  if type(处理器) ~= "function" then
    return nil
  end
  return 处理器(上下文)
end)

local 规则顺序 = {"上下文服务", "固定序号", "无参服务", "自定义", "提示"}
local 规则处理器 = {
  {规则顺序[1], 执行上下文服务规则},
  {规则顺序[2], 执行固定序号映射规则},
  {规则顺序[3], 执行无参服务规则},
  {规则顺序[4], 执行自定义映射规则},
  {规则顺序[5], 执行提示映射规则}
}

local function 执行规则链(上下文)
  for _, 规则 in ipairs(规则处理器) do
    local 规则名 = 规则[1]
    local 处理器 = 规则[2]
    local 回包 = 处理器(上下文)
    if 回包 ~= nil then
      上下文.命中规则名 = 规则名
      return 回包
    end
  end
  return nil
end

local function 构造处理上下文(参数)
  return {
    self = 参数.self,
    当前账号 = 参数.当前账号,
    角色 = 参数.角色,
    事件 = 归一化事件(参数.事件),
    清上下文 = 参数.清上下文,
    返回固定序号 = 参数.返回固定序号,
    返回提示 = 参数.返回提示,
    取本地系统服务 = 参数.取本地系统服务,
    取道具服务 = 参数.取道具服务
  }
end

return function(参数)
  if type(参数) ~= "table" then
    return nil
  end
  local 上下文 = 构造处理上下文(参数)
  return 执行规则链(上下文)
end
