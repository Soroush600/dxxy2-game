local M = {}

function M.清上下文(self)
  self.状态:清理对话上下文()
end

function M.返回固定序号(self, 序号, 内容)
  M.清上下文(self)
  return {{序号 = 序号, 内容 = 内容 or {}}}
end

function M.返回提示(self, 文本)
  return M.返回固定序号(self, 7, 文本)
end

function M.调用系统服务(self, 事件, 映射表, 取本地系统服务)
  local 方法名 = 映射表 and 映射表[事件]
  if 方法名 == nil then
    return nil
  end
  M.清上下文(self)
  local 系统服务 = 取本地系统服务(self)
  local 方法 = 系统服务[方法名]
  if type(方法) ~= "function" then
    return nil
  end
  return 方法(系统服务)
end

function M.调用道具服务(self, 事件, 映射表, 取道具服务)
  local 方法名 = 映射表 and 映射表[事件]
  if 方法名 == nil then
    return nil
  end
  M.清上下文(self)
  local 道具服务 = 取道具服务(self)
  local 方法 = 道具服务[方法名]
  if type(方法) ~= "function" then
    return nil
  end
  return 方法(道具服务)
end

return M
