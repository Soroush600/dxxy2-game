return function(参数)
  local self = 参数.self
  local 角色 = 参数.角色
  local 事件 = 参数.事件
  local 清上下文 = 参数.清上下文

  if 事件 == "存入500两" or 事件 == "我要存款" then
    清上下文(self)
    return {
      {序号 = 216, 内容 = {银子 = 角色.银子 or 0, 存银 = 角色.存银 or 0, 类型 = 1}}
    }
  elseif 事件 == "取出500两" or 事件 == "我要取款" then
    清上下文(self)
    return {
      {序号 = 219, 内容 = {银子 = 角色.银子 or 0, 存银 = 角色.存银 or 0, 类型 = 2}}
    }
  end

  return nil
end
