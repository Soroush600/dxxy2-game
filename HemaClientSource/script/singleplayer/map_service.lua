local 本地地图服务 = class()
local floor = math.floor

local 可用地图 = {
  [1208] = true,
  [1209] = true,
  [1210] = true,
  [1211] = true
}

local 常用传送目标 = {
  ["东海渔村"] = {地图编号 = 1208, x = 76, y = 39},
  ["渔村"] = {地图编号 = 1208, x = 76, y = 39},
  ["药店"] = {地图编号 = 1210, x = 16, y = 18},
  ["草药店"] = {地图编号 = 1210, x = 16, y = 18},
  ["武器店"] = {地图编号 = 1211, x = 26, y = 19},
  ["樵夫家"] = {地图编号 = 1209, x = 23, y = 18}
}

local 渔村室内直连传送 = {
  [1210] = {[1] = {地图编号 = 1208, x = 130, y = 27}},
  [1211] = {[1] = {地图编号 = 1208, x = 130, y = 80}},
  [1209] = {[1] = {地图编号 = 1208, x = 68, y = 119}}
}

local 渔村主地图直连传送 = {
  [2] = {地图编号 = 1210, x = 16, y = 18},
  [3] = {地图编号 = 1211, x = 26, y = 19},
  [4] = {地图编号 = 1209, x = 17, y = 15},
  [5] = {地图编号 = 1208, x = 36, y = 8},
  [6] = {地图编号 = 1208, x = 33, y = 93}
}

local function 复制表(数据)
  if type(数据) ~= "table" then
    return nil
  end
  local 结果 = {}
  for k, v in pairs(数据) do
    结果[k] = v
  end
  return 结果
end

local function 取格子坐标值(数值)
  数值 = tonumber(数值 or 0) or 0
  return floor(数值 / 20)
end

local function 归一化地图编号(地图编号)
  地图编号 = tonumber(地图编号 or 0) or 0
  if 地图编号 == 14101 then
    return 1410
  end
  return 地图编号
end

function 本地地图服务:初始化(状态, 存档)
  self.状态 = 状态
  self.存档 = 存档
  self.上次遇怪坐标 = nil
  self.当前遇怪阈值 = nil
  self.上次处理地图编号 = nil
  self.地图落盘间隔 = 1
end

function 本地地图服务:清理地图临时状态()
  self.上次遇怪坐标 = nil
  self.当前遇怪阈值 = nil
  self.上次处理地图编号 = nil
end

function 本地地图服务:当前地图允许通行(角色)
  local 地图编号 = 角色 and 角色.地图数据 and 归一化地图编号(角色.地图数据.编号) or 0
  return 可用地图[地图编号] == true
end

function 本地地图服务:取当前角色()
  if type(self.状态) ~= "table" or self.状态.取角色 == nil then
    return nil
  end
  return self.状态:取角色()
end

function 本地地图服务:取当前账号()
  if type(self.状态) ~= "table" or self.状态.取账号 == nil then
    return nil
  end
  return self.状态:取账号()
end

function 本地地图服务:处理坐标同步(序号, 内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" or type(内容) ~= "table" then
    return {}
  end
  角色.地图数据 = type(角色.地图数据) == "table" and 角色.地图数据 or {}
  local 当前地图编号 = 归一化地图编号(角色.地图数据.编号)
  角色.地图数据.编号 = 当前地图编号
  if type(角色.角色坐标) ~= "table" then
    角色.角色坐标 = {}
  end
  if tonumber(内容.x) ~= nil then
    角色.地图数据.x = tonumber(内容.x)
    角色.角色坐标.x = 角色.地图数据.x
  end
  if tonumber(内容.y) ~= nil then
    角色.地图数据.y = tonumber(内容.y)
    角色.角色坐标.y = 角色.地图数据.y
  end

  local 回包 = {}
  local 当前格子X = type(角色.地图数据.x) == "number" and 取格子坐标值(角色.地图数据.x) or nil
  local 当前格子Y = type(角色.地图数据.y) == "number" and 取格子坐标值(角色.地图数据.y) or nil
  local 当前坐标键 = 当前地图编号 .. ":" .. tostring(当前格子X or "nil") .. ":" .. tostring(当前格子Y or "nil")
  local 地图已切换 = tonumber(self.上次处理地图编号 or -1) ~= 当前地图编号

  if 地图已切换 then
    self.上次处理地图编号 = 当前地图编号
    self.上次遇怪坐标 = nil
    self.当前遇怪阈值 = nil
  end

  if 当前地图编号 == 1208 then
    local 当前已有战斗 = type(self.状态.取单机战斗) == "function" and type(self.状态:取单机战斗()) == "table"
    if not 当前已有战斗 then
      self.当前遇怪阈值 = self.当前遇怪阈值 or math.random(8, 12)
      local 当前计数 = 0
      if type(self.状态.取遇怪计数) == "function" then
        当前计数 = tonumber(self.状态:取遇怪计数() or 0) or 0
      end
      当前计数 = 当前计数 + 1
      if type(self.状态.设置遇怪计数) == "function" then
        self.状态:设置遇怪计数(当前计数)
      end
      if 当前计数 >= self.当前遇怪阈值 then
        if type(self.状态.设置遇怪计数) == "function" then
          self.状态:设置遇怪计数(0)
        end
        self.当前遇怪阈值 = nil
        local 战斗服务 = require("script/singleplayer/battle_service")(self.状态, self.存档)
        local 战斗回包 = 战斗服务:创建地图遇怪回包(1208)
        if type(战斗回包) == "table" then
          for i = 1, #战斗回包 do
            回包[#回包 + 1] = 战斗回包[i]
          end
        end
      end
    end
  else
    if type(self.状态.设置遇怪计数) == "function" then
      self.状态:设置遇怪计数(0)
    end
  end

  return 回包
end

function 本地地图服务:处理直接传送(内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" or type(内容) ~= "table" or 内容.地图编号 == nil then
    self:清理地图临时状态()
    return {}
  end
  local 地图编号 = 归一化地图编号(内容.地图编号)
  if not 可用地图[地图编号] then
    self:清理地图临时状态()
    return {}
  end
  角色.地图数据 = type(角色.地图数据) == "table" and 角色.地图数据 or {}
  角色.地图数据.编号 = 地图编号
  角色.地图数据.x = (tonumber(内容.x or 0) or 0) * 20
  角色.地图数据.y = (tonumber(内容.y or 0) or 0) * 20
  if type(角色.角色坐标) ~= "table" then
    角色.角色坐标 = {}
  end
  角色.角色坐标.x = 角色.地图数据.x
  角色.角色坐标.y = 角色.地图数据.y
  self.上次遇怪坐标 = nil
  self.当前遇怪阈值 = nil
  if type(self.状态.设置遇怪计数) == "function" then
    self.状态:设置遇怪计数(0)
  end
  return {
    {序号 = 1005, 内容 = {地图编号, 角色.地图数据.x, 角色.地图数据.y}},
    {序号 = 1004, 内容 = {}}
  }
end

function 本地地图服务:处理传送点触发(内容)
  local 角色 = self:取当前角色()
  if type(角色) ~= "table" or type(内容) ~= "table" then
    return {}
  end
  local 当前地图编号 = 归一化地图编号(角色.地图数据 and 角色.地图数据.编号 or 0)
  local 传送编号 = tonumber(内容.id or 0) or 0
  if 当前地图编号 == 1208 and 渔村主地图直连传送[传送编号] ~= nil then
    return self:处理直接传送(复制表(渔村主地图直连传送[传送编号]))
  end
  local 回城目标表 = 渔村室内直连传送[当前地图编号]
  if type(回城目标表) == "table" and 回城目标表[传送编号] ~= nil then
    return self:处理直接传送(复制表(回城目标表[传送编号]))
  end
  return {}
end

function 本地地图服务:处理基础切换(内容)
  return {}
end

function 本地地图服务:处理(序号, 内容)
  if 序号 == 1001 or 序号 == 1004 then
    return self:处理坐标同步(序号, 内容)
  elseif 序号 == 1005 then
    return self:处理传送点触发(内容)
  elseif 序号 == 79 then
    return self:处理基础切换(内容)
  end
  return {}
end

return 本地地图服务
