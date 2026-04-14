return function(本地道具服务, _共享)

function 本地道具服务:处理召唤兽技能冲突选择(事件, 上下文)
  上下文 = type(上下文) == "table" and 上下文 or {}
  local 角色, 宝宝列表, 宝宝 = self:查找召唤兽(tonumber(上下文.宝宝编号 or 0) or 0, 上下文.认证码)
  local 当前账号 = self.状态:取账号()
  self.状态:清理对话上下文()
  if type(宝宝) ~= "table" then
    return {
      {序号 = 7, 内容 = "#Y/召唤兽状态已变化，请重新尝试。"}
    }
  end
  if 事件 == 上下文.事件替换 then
    local 冲突格子 = tonumber(上下文.冲突格子 or 0) or 0
    if 冲突格子 <= 0 or type(宝宝.技能) ~= "table" or type(宝宝.技能[冲突格子]) ~= "table" then
      return {
        {序号 = 7, 内容 = "#Y/技能位置已变化，请重新尝试。"}
      }
    end
    宝宝.技能[冲突格子] = {名称 = 上下文.新技能}
    if 上下文.新技能 == "？？？" then
      宝宝.问号修炼 = type(宝宝.问号修炼) == "table" and 宝宝.问号修炼 or {}
      宝宝.问号修炼[冲突格子] = 宝宝.问号修炼[冲突格子] or {经验 = 0}
    else
      if type(宝宝.问号修炼) == "table" then
        宝宝.问号修炼[冲突格子] = nil
      end
    end
    宝宝列表[tonumber(上下文.宝宝编号 or 0) or 0] = 宝宝
    角色.宝宝列表 = 宝宝列表
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#G/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/成功领悟了#G/" .. tostring(上下文.新技能 or "")},
      {序号 = 10, 内容 = 角色}
    }
    self:生成召唤兽刷新回包(角色, 宝宝, 回包)
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
  return {
    {序号 = 7, 内容 = "#Y/你保留了原有技能。"}
  }
end
end
