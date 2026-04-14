return function(本地道具服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据

  function 本地道具服务:处理法宝补充灵气()
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
      return {}
    end
    角色.法宝 = type(角色.法宝) == "table" and 角色.法宝 or {}
    local 已补充 = 0
    for i = 1, 3 do
      local 法宝 = 角色.法宝[i]
      if type(法宝) == "table" and 法宝.名称 ~= nil then
        local 当前灵气 = tonumber(法宝.灵气 or 0) or 0
        local 最大灵气 = tonumber(法宝.最大灵气 or 300) or 300
        if 当前灵气 < 最大灵气 then
          法宝.灵气 = 最大灵气
          已补充 = 已补充 + 1
        end
      end
    end
    if 已补充 <= 0 then
      return {{序号 = 7, 内容 = "#Y/当前佩戴法宝灵气已满。"}}
    end
    self:重算法宝抗性(角色)
    self.存档:保存角色(当前账号, 角色)
    return {
      self:生成法宝佩戴回包(角色),
      {序号 = 3712, 内容 = {抗性 = 深拷贝数据(角色.法宝抗性 or {})}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/已完成本地灵宝补充灵气。"}
    }
  end
end
