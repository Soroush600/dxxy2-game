local 存档接口 = class()

local function 深拷贝数据(数据, 已拷贝)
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
    副本[深拷贝数据(k, 已拷贝)] = 深拷贝数据(v, 已拷贝)
  end
  return setmetatable(副本, getmetatable(数据))
end

local function 标准化账号(账号)
  return tostring(账号 or "")
end

local table_unpack = table.unpack or unpack

local function 提取角色编号(方法, 参数)
  if 方法 == "保存角色" or 方法 == "保存角色与道具" then
    local 角色 = 参数[2]
    if type(角色) ~= "table" then
      return nil
    end
    return tonumber(角色.数字id or 角色.id or 角色.角色ID or 角色.ID)
  end
  if 方法 == "保存道具" or 方法 == "保存仓库" then
    return tonumber(参数[2]) or nil
  end
  return nil
end

local function 是否角色写入任务(方法)
  return 方法 == "保存角色" or 方法 == "保存道具" or 方法 == "保存角色与道具" or 方法 == "保存仓库"
end

function 存档接口:初始化()
  self.模式 = "sqlite"
  self.初始化提示 = nil
  self.后端 = nil
  self.任务队列 = {}
  self.任务索引 = {}
  self.任务批次 = 2
  self.后台线程 = nil
  if 单机存档模式 == "sqlite" then
    local ok, backendOrErr = pcall(function()
      return require("script/singleplayer/storage/sqlite_repository")()
    end)
    if ok and backendOrErr ~= nil then
      self.后端 = backendOrErr
      self.初始化提示 = "#Y/当前仅使用 SQLite 单机存档。"
    else
      self.后端 = require("script/singleplayer/storage/text_repository")()
      self.模式 = "text"
      self.初始化提示 = "#Y/SQLite 单机存档不可用，已自动切换到文本存档后端。"
      print("[singleplayer-storage] SQLite unavailable, fallback to text_repository: " .. tostring(backendOrErr))
    end
  else
    self.后端 = require("script/singleplayer/storage/text_repository")()
    self.模式 = "text"
    self.初始化提示 = "#Y/当前使用文本存档后端。"
  end
  self:启动后台线程()
end

function 存档接口:取模式()
  return self.模式
end

function 存档接口:弹出初始化提示()
  local 提示 = self.初始化提示
  self.初始化提示 = nil
  return 提示
end

function 存档接口:构建任务键(方法, 参数)
  if type(方法) ~= "string" then
    return nil
  end
  if 方法 == "保存角色" or 方法 == "保存道具" or 方法 == "保存仓库" or 方法 == "保存角色与道具" then
    local 账号 = 标准化账号(参数[1])
    local 角色编号 = 提取角色编号(方法, 参数)
    if 角色编号 ~= nil then
      return 方法 .. ":" .. 账号 .. ":" .. 角色编号
    end
    if 账号 ~= "" then
      return 方法 .. ":" .. 账号
    end
  end
  return nil
end

function 存档接口:入队任务(方法, ...)
  if self.模式 ~= "sqlite" then
    local 后端方法 = self.后端[方法]
    if type(后端方法) ~= "function" then
      return nil
    end
    return 后端方法(self.后端, ...)
  end
  if type(方法) ~= "string" then
    return nil
  end
  local 参数 = 深拷贝数据({ ... })
  local 键 = self:构建任务键(方法, 参数)
  local 任务 = {
    方法 = 方法,
    参数 = 参数,
    键 = 键
  }
  if 键 ~= nil and self.任务索引[键] ~= nil then
    self.任务索引[键].参数 = 参数
    return true
  end
  if 键 ~= nil then
    self.任务索引[键] = 任务
  end
  self.任务队列[#self.任务队列 + 1] = 任务
  return true
end

function 存档接口:执行任务(任务)
  if type(任务) ~= "table" then
    return
  end
  local 方法 = 任务.方法
  local 参数 = 任务.参数
  local 后端方法 = self.后端[方法]
  if type(后端方法) ~= "function" then
    return
  end
  local 成功, 错误 = pcall(function()
    后端方法(self.后端, table_unpack(参数))
  end)
  if not 成功 then
    print("存档异步任务失败: " .. tostring(方法) .. " " .. tostring(错误))
  end
end

function 存档接口:清理角色相关任务(账号, 角色编号)
  local 当前账号 = 标准化账号(账号)
  local 当前角色编号 = tonumber(角色编号) or nil
  if 当前账号 == "" or 当前角色编号 == nil then
    return 0
  end
  local 已移除 = 0
  for i = #self.任务队列, 1, -1 do
    local 任务 = self.任务队列[i]
    if type(任务) == "table" and 是否角色写入任务(任务.方法) then
      local 任务账号 = 标准化账号(type(任务.参数) == "table" and 任务.参数[1] or "")
      local 任务角色编号 = 提取角色编号(任务.方法, type(任务.参数) == "table" and 任务.参数 or {})
      if 任务账号 == 当前账号 and tonumber(任务角色编号) == 当前角色编号 then
        if 任务.键 ~= nil then
          self.任务索引[任务.键] = nil
        end
        table.remove(self.任务队列, i)
        已移除 = 已移除 + 1
      end
    end
  end
  return 已移除
end

function 存档接口:处理任务队列(次数)
  local 剩余 = tonumber(次数) or self.任务批次 or 1
  if 剩余 <= 0 then
    return 0
  end
  local 已处理 = 0
  while #self.任务队列 > 0 and 已处理 < 剩余 do
    local 任务 = self.任务队列[1]
    table.remove(self.任务队列, 1)
    if 任务 ~= nil then
      if 任务.键 ~= nil then
        self.任务索引[任务.键] = nil
      end
      self:执行任务(任务)
    end
    已处理 = 已处理 + 1
  end
  return 已处理
end

function 存档接口:启动后台线程()
  if self.模式 ~= "sqlite" or self.后台线程 ~= nil then
    return
  end
  self.后台线程 = coroutine.create(function()
    while true do
      local 次数 = coroutine.yield()
      if 次数 == "__停止__" then
        return
      end
      if 次数 ~= nil then
        self:处理任务队列(tonumber(次数) or self.任务批次 or 1)
      else
        self:处理任务队列(self.任务批次 or 1)
      end
    end
  end)
  coroutine.resume(self.后台线程)
end

function 存档接口:更新()
  if self.模式 ~= "sqlite" or self.后台线程 == nil then
    return
  end
  local 状态 = coroutine.status(self.后台线程)
  if 状态 == "dead" then
    self.后台线程 = nil
    self:启动后台线程()
    if self.后台线程 == nil then
      return
    end
    状态 = coroutine.status(self.后台线程)
  end
  if 状态 ~= "suspended" then
    return
  end
  local 成功, 错误 = coroutine.resume(self.后台线程, self.任务批次)
  if not 成功 then
    print("存档后台线程恢复失败: " .. tostring(错误))
    self.后台线程 = nil
    self.启动后台线程()
  end
end

function 存档接口:强制刷新()
  if self.模式 ~= "sqlite" then
    return 0
  end
  local 总计 = 0
  while #self.任务队列 > 0 do
    总计 = 总计 + self:处理任务队列(math.huge)
  end
  return 总计
end

function 存档接口:账号存在(...)
  return self.后端:账号存在(...)
end

function 存档接口:创建账号(...)
  return self.后端:创建账号(...)
end

function 存档接口:校验账号(...)
  return self.后端:校验账号(...)
end

function 存档接口:取角色列表(...)
  return self.后端:取角色列表(...)
end

function 存档接口:创建角色(...)
  return self.后端:创建角色(...)
end

function 存档接口:读取角色(...)
  return self.后端:读取角色(...)
end

function 存档接口:保存角色(...)
  return self.入队任务(self, "保存角色", ...)
end

function 存档接口:读取道具(...)
  return self.后端:读取道具(...)
end

function 存档接口:保存道具(...)
  return self.入队任务(self, "保存道具", ...)
end

function 存档接口:保存角色与道具(...)
  if self.模式 ~= "sqlite" then
    return self.后端:保存角色与道具(...)
  end
  local 参数 = 深拷贝数据({ ... })
  local 账号 = 标准化账号(参数[1])
  local 角色编号 = 提取角色编号("保存角色与道具", 参数)
  if 角色编号 ~= nil then
    self:清理角色相关任务(账号, 角色编号)
  end
  return self.后端:保存角色与道具(table_unpack(参数))
end

function 存档接口:读取仓库(...)
  return self.后端:读取仓库(...)
end

function 存档接口:保存仓库(...)
  return self.入队任务(self, "保存仓库", ...)
end

function 存档接口:添加道具(...)
  return self.后端:添加道具(...)
end

function 存档接口:扣减道具(...)
  return self.后端:扣减道具(...)
end

function 存档接口:交换道具位置(...)
  return self.后端:交换道具位置(...)
end

function 存档接口:删除道具(...)
  return self.后端:删除道具(...)
end

function 存档接口:取下一个角色ID(...)
  return self.后端:取下一个角色ID(...)
end

return 存档接口
