return function(本地道具服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 取恢复数值 = 共享.取恢复数值

  function 本地道具服务:处理清空包裹范围(起始格子, 结束格子)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
      return {}
    end
    local 起始 = tonumber(起始格子 or 1) or 1
    local 结束 = tonumber(结束格子 or 起始) or 起始
    if 起始 < 1 then
      起始 = 1
    end
    if 结束 > 120 then
      结束 = 120
    end
    if 起始 > 结束 then
      return {}
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 已变更 = false
    for i = 起始, 结束 do
      if 道具列表[i] ~= nil then
        道具列表[i] = nil
        已变更 = true
      end
    end
    if 已变更 then
      self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    end
    return self:处理刷新道具()
  end

  function 本地道具服务:生成气血魔法回包(角色)
    local 内容 = {{
      气血 = tonumber(角色.气血 or 0) or 0,
      最大气血 = tonumber(角色.最大气血 or 0) or 0,
      魔法 = tonumber(角色.魔法 or 0) or 0,
      最大魔法 = tonumber(角色.最大魔法 or 0) or 0,
      愤怒 = tonumber(角色.愤怒 or 0) or 0
    }}
    if type(角色.参战宝宝) == "table" and 角色.参战宝宝.认证码 ~= nil then
      内容[2] = {
        气血 = tonumber(角色.参战宝宝.气血 or 0) or 0,
        最大气血 = tonumber(角色.参战宝宝.最大气血 or 0) or 0,
        魔法 = tonumber(角色.参战宝宝.魔法 or 0) or 0,
        最大魔法 = tonumber(角色.参战宝宝.最大魔法 or 0) or 0
      }
    end
    return {序号 = 5506, 内容 = 内容}
  end

  function 本地道具服务:处理快捷补给(内容, 子类, 动画)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 类型 = type(内容) == "table" and (tonumber(内容.类型 or 1) or 1) or 1
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
      return {}
    end
    local 当前值字段 = 子类 == 1 and "气血" or "魔法"
    local 最大值字段 = 子类 == 1 and "最大气血" or "最大魔法"
    local 目标 = 角色
    local 宝宝 = nil
    if 类型 ~= 1 then
      if type(角色.参战宝宝) ~= "table" or 角色.参战宝宝.认证码 == nil then
        return {
          {序号 = 7, 内容 = "#Y/当前没有参战召唤兽。"}
        }
      end
      for i = 1, #(角色.宝宝列表 or {}) do
        if type(角色.宝宝列表[i]) == "table" and tostring(角色.宝宝列表[i].认证码 or "") == tostring(角色.参战宝宝.认证码 or "") then
          宝宝 = 角色.宝宝列表[i]
          break
        end
      end
      if type(宝宝) ~= "table" then
        return {
          {序号 = 7, 内容 = "#Y/当前没有参战召唤兽。"}
        }
      end
      目标 = 宝宝
    end
    local 最大值 = tonumber(目标[最大值字段] or 0) or 0
    local 当前值 = tonumber(目标[当前值字段] or 0) or 0
    local 缺失 = math.max(0, 最大值 - 当前值)
    if 缺失 <= 0 then
      return {}
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 已消耗 = false
    for i = 1, 120 do
      if 缺失 <= 0 then
        break
      end
      local 道具 = 道具列表[i]
      if type(道具) == "table" and 道具.名称 ~= nil and 道具.总类 == 1 and 道具.分类 == 4 and 道具.子类 == 子类 then
        local 单次恢复 = math.max(1, tonumber(取恢复数值(道具) or 0) or 1)
        local 当前数量 = math.max(1, tonumber(道具.数量 or 1) or 1)
        local 需要数量 = math.min(当前数量, math.ceil(缺失 / 单次恢复))
        if 需要数量 > 0 then
          当前值 = math.min(最大值, 当前值 + 单次恢复 * 需要数量)
          缺失 = math.max(0, 最大值 - 当前值)
          if 当前数量 <= 需要数量 then
            道具列表[i] = nil
          else
            道具.数量 = 当前数量 - 需要数量
            道具列表[i] = 道具
          end
          已消耗 = true
        end
      end
    end
    if not 已消耗 then
      return {
        {序号 = 7, 内容 = 子类 == 1 and "#Y/包裹中没有可用的补血药品。" or "#Y/包裹中没有可用的补蓝药品。"}
      }
    end
    目标[当前值字段] = 当前值
    if 类型 ~= 1 then
      角色.参战宝宝 = 深拷贝数据(宝宝)
      角色.参战宝宝.参战信息 = 1
    end
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 36, 内容 = {动画 = 动画}},
      self:生成气血魔法回包(角色),
      {序号 = 10, 内容 = 角色}
    }
    if 类型 ~= 1 then
      self:生成召唤兽刷新回包(角色, 宝宝, 回包)
    end
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
