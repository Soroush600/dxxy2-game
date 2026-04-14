local 本地玩家状态 = class()

local function 注册临时上下文方法组(类, 名称, 键, 需要清理)
  类["设置" .. 名称] = function(self, 数据)
    self:设置临时上下文(键, 数据)
  end
  类["取" .. 名称] = function(self)
    return self:取临时上下文(键)
  end
  if 需要清理 == true then
    类["清理" .. 名称] = function(self)
      self:清理临时上下文(键)
    end
  end
end

local function 注册镜像数值上下文访问器(类, 名称, 键, 字段名)
  类["设置" .. 名称] = function(self, 数值)
    local 结果 = tonumber(数值 or 0) or 0
    self:设置临时上下文(键, 结果)
    self[字段名] = 结果
  end
  类["取" .. 名称] = function(self)
    local 数值 = tonumber(self:取临时上下文(键)) or nil
    if 数值 ~= nil then
      self[字段名] = 数值
      return 数值
    end
    return tonumber(self[字段名] or 0) or 0
  end
end

local function 注册镜像布尔上下文访问器(类, 设置名, 读取名, 键, 字段名)
  类[设置名] = function(self, 值)
    local 状态 = 值 == true
    self:设置临时上下文(键, 状态)
    self[字段名] = 状态
  end
  类[读取名] = function(self)
    local 状态 = self:取临时上下文(键)
    if 状态 ~= nil then
      self[字段名] = 状态 == true
      return self[字段名]
    end
    return self[字段名] == true
  end
end

local function 注册镜像对象上下文访问器(类, 名称, 键, 字段名)
  类["设置" .. 名称] = function(self, 数据)
    self:设置临时上下文(键, 数据)
    self[字段名] = 数据
  end
  类["取" .. 名称] = function(self)
    local 数据 = self:取临时上下文(键)
    if 数据 ~= nil then
      self[字段名] = 数据
      return 数据
    end
    return self[字段名]
  end
  类["清理" .. 名称] = function(self)
    self:清理临时上下文(键)
    self[字段名] = nil
  end
end

local function 注册取或创建表上下文访问器(类, 名称, 键)
  类["取或创建" .. 名称] = function(self)
    local 数据 = self:取临时上下文(键)
    if type(数据) ~= "table" then
      数据 = {}
      self:设置临时上下文(键, 数据)
    end
    return 数据
  end
end

function 本地玩家状态:初始化()
  self:重置()
end

function 本地玩家状态:重置()
  self.当前账号 = nil
  self:清理角色上下文()
  self.已连接 = false
end

function 本地玩家状态:设置账号(账号)
  self.当前账号 = 账号
end

function 本地玩家状态:清理角色上下文()
  self.当前角色ID = nil
  self.当前角色数据 = nil
  self.临时上下文 = {}
  self.当前道具数据 = nil
  self.对话上下文 = nil
  self.单机战斗 = nil
  self.单机交易中 = false
  self.单机遇怪计数 = 0
end

function 本地玩家状态:取账号()
  if type(self.当前账号) ~= "string" or self.当前账号 == "" then
    return nil
  end
  return self.当前账号
end

function 本地玩家状态:设置角色(角色数据)
  self.当前角色数据 = 角色数据
  if 角色数据 ~= nil then
    self.当前角色ID = 角色数据.数字id or 角色数据.id
  else
    self.当前角色ID = nil
  end
end

function 本地玩家状态:取角色()
  local 当前账号 = self:取账号()
  if type(self.当前角色数据) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
    return nil
  end
  return self.当前角色数据
end

function 本地玩家状态:取角色ID()
  local 角色 = self:取角色()
  if type(角色) ~= "table" then
    return nil
  end
  local 角色ID = tonumber(self.当前角色ID or 角色.数字id or 角色.id or 0) or 0
  if 角色ID <= 0 then
    return nil
  end
  self.当前角色ID = 角色ID
  return 角色ID
end

function 本地玩家状态:设置临时上下文(键, 数据)
  if type(键) ~= "string" or 键 == "" then
    return
  end
  local 临时上下文 = type(self.临时上下文) == "table" and self.临时上下文 or {}
  临时上下文[键] = 数据
  self.临时上下文 = 临时上下文
end

function 本地玩家状态:取临时上下文(键)
  local 临时上下文 = self.临时上下文
  if type(键) ~= "string" or 键 == "" or type(临时上下文) ~= "table" then
    return nil
  end
  return 临时上下文[键]
end

function 本地玩家状态:清理临时上下文(键)
  local 临时上下文 = self.临时上下文
  if type(键) ~= "string" or 键 == "" or type(临时上下文) ~= "table" then
    return
  end
  临时上下文[键] = nil
end

注册临时上下文方法组(本地玩家状态, "单机购买摊位", "单机购买摊位", true)
注册临时上下文方法组(本地玩家状态, "当前浏览摊位", "当前浏览摊位", true)
注册临时上下文方法组(本地玩家状态, "单机给予目标", "单机给予目标", true)
注册临时上下文方法组(本地玩家状态, "单机交易目标", "单机交易目标", true)
注册临时上下文方法组(本地玩家状态, "单机交易锁定内容", "单机交易锁定内容", true)
注册临时上下文方法组(本地玩家状态, "待确认炼化", "待确认炼化", true)
注册临时上下文方法组(本地玩家状态, "凤凰羽宝箱上下文", "凤凰羽宝箱", true)
注册临时上下文方法组(本地玩家状态, "神秘宝箱上下文", "神秘宝箱", true)
注册临时上下文方法组(本地玩家状态, "仙玉宝箱上下文", "仙玉宝箱", true)
注册临时上下文方法组(本地玩家状态, "当前道具数据", "当前道具数据", false)
注册镜像布尔上下文访问器(本地玩家状态, "设置连接状态", "是否已连接", "已连接", "已连接")
注册镜像布尔上下文访问器(本地玩家状态, "设置单机交易中", "是否单机交易中", "单机交易中", "单机交易中")
注册镜像数值上下文访问器(本地玩家状态, "遇怪计数", "单机遇怪计数", "单机遇怪计数")
注册镜像对象上下文访问器(本地玩家状态, "单机战斗", "单机战斗", "单机战斗")
注册镜像对象上下文访问器(本地玩家状态, "对话上下文", "对话", "对话上下文")
注册取或创建表上下文访问器(本地玩家状态, "单机队伍", "单机队伍")

return 本地玩家状态
