return function(本地道具服务)
  function 本地道具服务:处理切换召唤兽饰品(内容)
    local 认证码 = type(内容) == "table" and 内容.序列 or nil
    local 角色, 编号, 宝宝 = self:按认证码查找召唤兽(认证码)
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or 编号 == nil or type(宝宝) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前召唤兽不存在。"}}
    elseif type(当前账号) ~= "string" or 当前账号 == "" then
      return {}
    end
    if 宝宝.饰品 ~= nil then
      宝宝.饰品 = nil
    else
      宝宝.饰品 = 1
    end
    角色.宝宝列表[编号] = 宝宝
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = 宝宝.饰品 ~= nil and "#Y/召唤兽已切换到幻肤状态。" or "#Y/召唤兽已还原默认外观。"},
      {序号 = 10, 内容 = 角色}
    }
    return self:生成召唤兽刷新回包(角色, 宝宝, 回包)
  end
end
