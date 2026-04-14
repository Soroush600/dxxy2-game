return function(本地道具服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据

  local function 归一化召唤兽(宝宝)
    local 结果 = type(宝宝) == "table" and 深拷贝数据(宝宝) or {}
    结果.名称 = tostring(结果.名称 or "")
    结果.等级 = tonumber(结果.等级 or 0) or 0
    结果.转生 = tonumber(结果.转生 or 0) or 0
    结果.忠诚度 = tonumber(结果.忠诚度 or 0) or 0
    结果.亲密度 = tonumber(结果.亲密度 or 0) or 0
    结果.气血 = tonumber(结果.气血 or 0) or 0
    结果.最大气血 = tonumber(结果.最大气血 or 0) or 0
    结果.魔法 = tonumber(结果.魔法 or 0) or 0
    结果.最大魔法 = tonumber(结果.最大魔法 or 0) or 0
    结果.伤害 = tonumber(结果.伤害 or 0) or 0
    结果.速度 = tonumber(结果.速度 or 0) or 0
    结果.当前经验 = tonumber(结果.当前经验 or 0) or 0
    结果.最大经验 = tonumber(结果.最大经验 or 0) or 0
    结果.潜力 = tonumber(结果.潜力 or 0) or 0
    结果.根骨 = tonumber(结果.根骨 or 0) or 0
    结果.灵性 = tonumber(结果.灵性 or 0) or 0
    结果.力量 = tonumber(结果.力量 or 0) or 0
    结果.敏捷 = tonumber(结果.敏捷 or 0) or 0
    if type(结果.内丹) ~= "table" then
      结果.内丹 = {}
    end
    if type(结果.染色组) ~= "table" then
      结果.染色组 = {0,0,0}
    end
    return 结果
  end

  function 本地道具服务:处理打开召唤兽列表()
    local 角色 = self.状态:取角色()
    if type(角色) ~= "table" then
      return {}
    end
    local 宝宝列表 = type(角色.宝宝列表) == "table" and 角色.宝宝列表 or {}
    local 回包列表 = {}
    for i = 1, #宝宝列表 do
      回包列表[i] = 归一化召唤兽(宝宝列表[i])
    end
    return {
      {序号 = 17, 内容 = 深拷贝数据(回包列表)}
    }
  end

  function 本地道具服务:处理召唤兽参战切换(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 认证码 = type(内容) == "table" and 内容.序列 or nil
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(角色.宝宝列表) ~= "table" then
      return {}
    end
    local 当前宝宝 = nil
    for i = 1, #角色.宝宝列表 do
      local 宝宝 = 角色.宝宝列表[i]
      if type(宝宝) == "table" and tostring(宝宝.认证码 or "") == tostring(认证码 or "") then
        当前宝宝 = 宝宝
        break
      end
    end
    if type(当前宝宝) ~= "table" then
      return {
        {序号 = 7, 内容 = "#Y/你没有这只召唤兽。"}
      }
    end
    local 当前参战认证码 = type(角色.参战宝宝) == "table" and 角色.参战宝宝.认证码 or nil
    if 当前参战认证码 ~= nil and tostring(当前参战认证码) == tostring(当前宝宝.认证码 or "") then
      角色.参战宝宝 = {}
      当前宝宝.参战信息 = nil
      角色.参战信息 = nil
    else
      for i = 1, #角色.宝宝列表 do
        if type(角色.宝宝列表[i]) == "table" then
          角色.宝宝列表[i].参战信息 = nil
        end
      end
      当前宝宝.参战信息 = 1
      角色.参战宝宝 = 归一化召唤兽(当前宝宝)
      角色.参战宝宝.参战信息 = 1
      角色.参战信息 = 1
      if 角色.锁定首发 ~= nil then
        角色.锁定首发 = 当前宝宝.认证码
      end
    end
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 18, 内容 = 深拷贝数据(归一化召唤兽(角色.参战宝宝 or {}))}
    }
  end

  function 本地道具服务:处理召唤兽改名(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 认证码 = type(内容) == "table" and 内容.序列 or nil
    local 名称 = type(内容) == "table" and tostring(内容.名称 or "") or ""
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(角色.宝宝列表) ~= "table" then
      return {}
    end
    名称 = 名称:gsub("^%s+", ""):gsub("%s+$", "")
    if 名称 == "" then
      return {
        {序号 = 7, 内容 = "#Y/名称不能为空。"}
      }
    elseif #名称 > 16 then
      return {
        {序号 = 7, 内容 = "#Y/名称太长了，换个试试！"}
      }
    end
    for i = 1, #角色.宝宝列表 do
      local 宝宝 = 角色.宝宝列表[i]
      if type(宝宝) == "table" and tostring(宝宝.认证码 or "") == tostring(认证码 or "") then
        宝宝.名称 = 名称
        if type(角色.参战宝宝) == "table" and tostring(角色.参战宝宝.认证码 or "") == tostring(宝宝.认证码 or "") then
          角色.参战宝宝 = 归一化召唤兽(宝宝)
          角色.参战宝宝.参战信息 = 宝宝.参战信息
        end
        self.存档:保存角色(当前账号, 角色)
        return {
          {序号 = 19, 内容 = {序列 = i, 名称 = 名称}}
        }
      end
    end
    return {
      {序号 = 7, 内容 = "#Y/你没有这只召唤兽。"}
    }
  end

  function 本地道具服务:处理召唤兽排序(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local a = type(内容) == "table" and (tonumber(内容.a or 0) or 0) or 0
    local b = type(内容) == "table" and (tonumber(内容.b or 0) or 0) or 0
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(角色.宝宝列表) ~= "table" then
      return {}
    elseif a <= 0 or b <= 0 then
      return {}
    elseif type(角色.宝宝列表[a]) ~= "table" or type(角色.宝宝列表[b]) ~= "table" then
      return {}
    end
    local 宝宝a = 角色.宝宝列表[a]
    local 宝宝b = 角色.宝宝列表[b]
    角色.宝宝列表[a] = 宝宝b
    角色.宝宝列表[b] = 宝宝a
    if type(角色.参战宝宝) == "table" and 角色.参战宝宝.认证码 ~= nil then
      for i = 1, #角色.宝宝列表 do
        if type(角色.宝宝列表[i]) == "table" then
          if tostring(角色.宝宝列表[i].认证码 or "") == tostring(角色.参战宝宝.认证码 or "") then
            角色.宝宝列表[i].参战信息 = 1
            角色.参战宝宝 = 归一化召唤兽(角色.宝宝列表[i])
            角色.参战宝宝.参战信息 = 1
            if 角色.锁定首发 ~= nil then
              角色.锁定首发 = 角色.宝宝列表[i].认证码
            end
          else
            角色.宝宝列表[i].参战信息 = nil
          end
        end
      end
    end
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 20, 内容 = 深拷贝数据(角色.宝宝列表[a])},
      {序号 = 20, 内容 = 深拷贝数据(角色.宝宝列表[b])}
    }
    if type(角色.参战宝宝) == "table" and 角色.参战宝宝.认证码 ~= nil then
      回包[#回包 + 1] = {序号 = 18, 内容 = 深拷贝数据(归一化召唤兽(角色.参战宝宝))}
    end
    return 回包
  end
end
