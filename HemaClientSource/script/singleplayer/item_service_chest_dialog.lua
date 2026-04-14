return function(本地道具服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据
  local 发放普通奖励列表 = 共享.发放普通奖励列表
  local 取召唤兽技能名称 = 共享.取召唤兽技能名称

  function 本地道具服务:打开凤凰羽宝箱(格子)
    local 奖励 = math.random(1, 260)
    local 中奖 = 25
    if 奖励 <= 10 then
      中奖 = 1
    elseif 奖励 <= 20 then
      中奖 = 4
    elseif 奖励 <= 30 then
      中奖 = 10
    elseif 奖励 <= 40 then
      中奖 = 22
    elseif 奖励 <= 50 then
      中奖 = 21
    elseif 奖励 <= 60 then
      中奖 = 15
    elseif 奖励 <= 70 then
      中奖 = 3
    elseif 奖励 <= 80 then
      中奖 = 7
    elseif 奖励 <= 90 then
      中奖 = 12
    elseif 奖励 <= 100 then
      中奖 = 8
    elseif 奖励 <= 110 then
      中奖 = 13
    elseif 奖励 <= 120 then
      中奖 = 14
    elseif 奖励 <= 130 then
      中奖 = 16
    elseif 奖励 <= 140 then
      中奖 = 20
    elseif 奖励 <= 150 then
      中奖 = 25
    elseif 奖励 <= 160 then
      中奖 = 23
    elseif 奖励 <= 170 then
      中奖 = 24
    elseif 奖励 <= 180 then
      中奖 = 18
    elseif 奖励 <= 190 then
      中奖 = 19
    elseif 奖励 <= 200 then
      中奖 = 17
    elseif 奖励 <= 210 then
      中奖 = 9
    elseif 奖励 <= 220 then
      中奖 = 6
    elseif 奖励 <= 230 then
      中奖 = 5
    elseif 奖励 <= 240 then
      中奖 = 11
    elseif 奖励 <= 250 then
      中奖 = 2
    end
    local 内容 = {中奖 = 中奖}
    for i = 1, 25 do
      local 条目 = 凤凰羽宝箱奖励池[i]
      内容[i] = {名称 = 条目.名称, 说明 = 条目.说明, 备注 = 条目.备注}
    end
    self.状态:设置凤凰羽宝箱上下文({
      格子 = 格子,
      中奖 = 中奖
    })
    return {
      {序号 = 82.2, 内容 = {道具 = 内容, 停止时间 = os.time()}}
    }
  end

  function 本地道具服务:打开神秘宝箱()
    local 奖励 = math.random(1, 260)
    local 中奖 = 25
    if 奖励 <= 10 then
      中奖 = 18
    elseif 奖励 <= 20 then
      中奖 = 17
    elseif 奖励 <= 30 then
      中奖 = 16
    elseif 奖励 <= 40 then
      中奖 = 15
    elseif 奖励 <= 50 then
      中奖 = 13
    elseif 奖励 <= 60 then
      中奖 = 10
    elseif 奖励 <= 70 then
      中奖 = 9
    elseif 奖励 <= 80 then
      中奖 = 8
    elseif 奖励 <= 90 then
      中奖 = 6
    elseif 奖励 <= 100 then
      中奖 = 5
    elseif 奖励 <= 110 then
      中奖 = 4
    elseif 奖励 <= 120 then
      中奖 = 3
    elseif 奖励 <= 130 then
      中奖 = 1
    elseif 奖励 <= 140 then
      中奖 = 7
    elseif 奖励 <= 150 then
      中奖 = 12
    elseif 奖励 <= 160 then
      中奖 = 14
    elseif 奖励 <= 170 then
      中奖 = 22
    elseif 奖励 <= 180 then
      中奖 = 21
    elseif 奖励 <= 190 then
      中奖 = 23
    elseif 奖励 <= 200 then
      中奖 = 2
    elseif 奖励 <= 210 then
      中奖 = 11
    elseif 奖励 <= 220 then
      中奖 = 19
    elseif 奖励 <= 230 then
      中奖 = 20
    elseif 奖励 <= 240 then
      中奖 = 24
    elseif 奖励 <= 250 then
      中奖 = 25
    end
    local 内容 = {中奖 = 中奖}
    for i = 1, 25 do
      local 条目 = 神秘宝箱奖励池[i]
      内容[i] = {名称 = 条目.名称, 说明 = 条目.说明, 备注 = 条目.备注}
    end
    self.状态:设置神秘宝箱上下文({中奖 = 中奖})
    return {
      {序号 = 82, 内容 = {道具 = 内容, 停止时间 = os.time()}}
    }
  end

  function 本地道具服务:打开仙玉宝箱()
    local 奖励 = math.random(1, 260)
    local 中奖 = 25
    if 奖励 <= 10 then
      中奖 = 1
    elseif 奖励 <= 20 then
      中奖 = 10
    elseif 奖励 <= 30 then
      中奖 = 6
    elseif 奖励 <= 40 then
      中奖 = 13
    elseif 奖励 <= 50 then
      中奖 = 15
    elseif 奖励 <= 60 then
      中奖 = 18
    elseif 奖励 <= 70 then
      中奖 = 22
    elseif 奖励 <= 80 then
      中奖 = 21
    elseif 奖励 <= 90 then
      中奖 = 7
    elseif 奖励 <= 100 then
      中奖 = 3
    elseif 奖励 <= 110 then
      中奖 = 12
    elseif 奖励 <= 120 then
      中奖 = 23
    elseif 奖励 <= 130 then
      中奖 = 25
    elseif 奖励 <= 140 then
      中奖 = 20
    elseif 奖励 <= 150 then
      中奖 = 19
    elseif 奖励 <= 160 then
      中奖 = 14
    elseif 奖励 <= 170 then
      中奖 = 11
    elseif 奖励 <= 180 then
      中奖 = 9
    elseif 奖励 <= 190 then
      中奖 = 8
    elseif 奖励 <= 200 then
      中奖 = 5
    elseif 奖励 <= 210 then
      中奖 = 4
    elseif 奖励 <= 220 then
      中奖 = 2
    elseif 奖励 <= 230 then
      中奖 = 24
    elseif 奖励 <= 240 then
      中奖 = 16
    elseif 奖励 <= 250 then
      中奖 = 17
    end
    local 内容 = {中奖 = 中奖}
    for i = 1, 25 do
      local 条目 = 仙玉宝箱奖励池[i]
      内容[i] = {名称 = 条目.名称, 说明 = 条目.说明, 备注 = 条目.备注}
    end
    self.状态:设置仙玉宝箱上下文({中奖 = 中奖})
    return {
      {序号 = 82.1, 内容 = {道具 = 内容, 停止时间 = os.time()}}
    }
  end

  function 本地道具服务:检查烧香供奉结算()
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(角色.单机烧香) ~= "table" then
      return {}
    end
    if 角色.单机烧香.已取消 then
      角色.单机烧香 = nil
      self.存档:保存角色(当前账号, 角色)
      return {}
    end
    local 起始 = tonumber(角色.单机烧香.起始 or 0) or 0
    if 起始 <= 0 or (os.time() - 起始) < 900 then
      return {}
    end
    local 几率 = math.random(1, 200)
    local 奖励配置 = 香火供奉奖励表[#香火供奉奖励表]
    for i = 1, #香火供奉奖励表 do
      if 几率 <= 香火供奉奖励表[i].上限 then
        奖励配置 = 香火供奉奖励表[i]
        break
      end
    end
    local 成功, 信息 = 发放普通奖励列表(self, 角色, 奖励配置.奖励 or {})
    角色.单机烧香 = nil
    if not 成功 then
      self.存档:保存角色(当前账号, 角色)
      return {
        {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "包裹空间不足，暂时无法领取香火供奉奖励。")}
      }
    end
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/供奉香火得到神明庇护，获得赏赐#R/" .. tostring(奖励配置.名称 or "") .. "#Y/一件。"},
      {序号 = 10, 内容 = 角色}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:按认证码查找召唤兽(认证码)
    local 角色 = self.状态:取角色()
    if type(角色) ~= "table" or type(角色.宝宝列表) ~= "table" then
      return 角色, nil, nil
    end
    for i = 1, #角色.宝宝列表 do
      local 宝宝 = 角色.宝宝列表[i]
      if type(宝宝) == "table" and tostring(宝宝.认证码 or "") == tostring(认证码 or "") then
        return 角色, i, 宝宝
      end
    end
    return 角色, nil, nil
  end

  function 本地道具服务:生成召唤兽刷新回包(角色, 宝宝, 额外回包)
    local 回包 = type(额外回包) == "table" and 额外回包 or {}
    if type(宝宝) ~= "table" then
      return 回包
    end
    local 宝宝副本 = 深拷贝数据(宝宝)
    回包[#回包 + 1] = {序号 = 20, 内容 = 宝宝副本}
    if type(角色.参战宝宝) == "table" and 角色.参战宝宝.认证码 ~= nil and 角色.参战宝宝.认证码 == 宝宝.认证码 then
      角色.参战宝宝 = 深拷贝数据(宝宝)
      角色.参战宝宝.参战信息 = 1
      回包[#回包 + 1] = {序号 = 18, 内容 = 深拷贝数据(角色.参战宝宝)}
    end
    return 回包
  end

  function 本地道具服务:查找召唤兽(宝宝编号, 认证码)
    local 角色 = self.状态:取角色()
    if type(角色) ~= "table" then
      return nil, nil, nil
    end
    local 宝宝列表 = 角色.宝宝列表 or {}
    local 宝宝 = 宝宝列表[宝宝编号]
    if type(宝宝) ~= "table" then
      return 角色, 宝宝列表, nil
    elseif 认证码 ~= nil and 宝宝.认证码 ~= nil and 宝宝.认证码 ~= 认证码 then
      return 角色, 宝宝列表, nil
    end
    return 角色, 宝宝列表, 宝宝
  end

  function 本地道具服务:打开召唤兽技能冲突对话(宝宝编号, 宝宝, 格子, 技能名, 冲突格子, 冲突旧技能)
    local 事件替换 = "我要替换新技能"
    local 事件保留 = "我要保留原技能"
    local 对话上下文 = {
      类型 = "召唤兽技能冲突",
      宝宝编号 = 宝宝编号,
      认证码 = 宝宝.认证码,
      格子 = 格子,
      新技能 = 技能名,
      冲突格子 = 冲突格子,
      冲突旧技能 = 冲突旧技能,
      事件替换 = 事件替换,
      事件保留 = 事件保留
    }
    self.状态:设置对话上下文(对话上下文)
    local 回包 = {
      {
        序号 = 1501,
        内容 = {
          模型 = "",
          名称 = 宝宝.名称 or "召唤兽",
          对话 = string.format("当前召唤兽领悟的技能#G/%s#W/与#Y/%s#W/拥有的#G/%s#W/存在覆盖关系，两者只能保留一个，#R/是否替换召唤兽技能？#55", tostring(技能名), tostring(宝宝.名称 or "召唤兽"), tostring(冲突旧技能 or "")),
          选项 = {事件替换, 事件保留}
        }
      }
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:打开终极宝宝自选对话(格子, 道具名)
    local 取消事件 = "什么也不做"
    local 对话上下文 = {
      类型 = "终极宝宝自选",
      格子 = 格子,
      道具名 = 道具名,
      取消事件 = 取消事件
    }
    self.状态:设置对话上下文(对话上下文)
    return {
      {
        序号 = 1501,
        内容 = {
          模型 = "",
          名称 = 道具名 or "召唤兽自选",
          对话 = "你要选择哪一种宝宝？只能选择其中之一！",
          选项 = {"我要选择神·冥灵妃子", "我要选择神·剑精灵", "我要选择心猿", "我要选择兔小厨", "我要选择素衣仙子", 取消事件}
        }
      }
    }
  end

  function 本地道具服务:打开终极技能自选对话(格子, 道具名)
    local 取消事件 = "什么也不做"
    local 对话上下文 = {
      类型 = "终极技能自选",
      格子 = 格子,
      道具名 = 道具名,
      取消事件 = 取消事件
    }
    self.状态:设置对话上下文(对话上下文)
    return {
      {
        序号 = 1501,
        内容 = {
          模型 = "",
          名称 = 道具名 or "技能自选",
          对话 = "你要选择哪一种技能？只能选择其中之一！",
          选项 = {"化无", "子虚乌有", "绝境逢生", "春回大地", "当头棒喝", "将死", "作鸟兽散", "明察秋毫", 取消事件}
        }
      }
    }
  end

  function 本地道具服务:打开六级神兵自选对话(格子, 道具名)
    local 取消事件 = "什么也不做"
    local 对话上下文 = {
      类型 = "六级神兵自选",
      格子 = 格子,
      道具名 = 道具名,
      取消事件 = 取消事件
    }
    self.状态:设置对话上下文(对话上下文)
    return {
      {
        序号 = 1501,
        内容 = {
          模型 = "",
          名称 = 道具名 or "六级神兵自选",
          对话 = "你要选择哪一类六级神兵？只能选择其中之一！",
          选项 = {"我要选择六级神兵武器", "我要选择六级神兵衣服", "我要选择六级神兵帽子", "我要选择六级神兵项链", "我要选择六级神兵鞋子", 取消事件}
        }
      }
    }
  end

  function 本地道具服务:打开封印卡使用对话(格子, 道具)
    local 模型 = tostring(type(道具) == "table" and 道具.参数 or "") or ""
    if 模型 == "" then
      return {
        {序号 = 7, 内容 = "#Y/当前封印卡缺少召唤兽参数，暂时无法使用。"}
      }
    end
    local 取消事件 = "什么也不做"
    local 对话上下文 = {
      类型 = "封印卡使用",
      格子 = 格子,
      道具名 = 道具.名称,
      模型 = 模型,
      不可交易 = 道具.不可交易,
      取消事件 = 取消事件
    }
    self.状态:设置对话上下文(对话上下文)
    return {
      {
        序号 = 1501,
        内容 = {
          模型 = "",
          名称 = 道具.名称 or "封印卡",
          对话 = "你要如何使用这张封印卡？",
          选项 = {"我要放入变身卡册", "我要使用变身卡", 取消事件}
        }
      }
    }
  end

  function 本地道具服务:打开终极技能修炼丹对话(宝宝编号, 宝宝, 格子)
    local 选项 = {}
    local 映射 = {}
    for i = 1, #(宝宝.技能 or {}) do
      local 技能名称 = 取召唤兽技能名称(宝宝.技能[i])
      if 技能名称 == "？？？" then
        local 经验 = 0
        if type(宝宝.问号修炼) == "table" and type(宝宝.问号修炼[i]) == "table" then
          经验 = tonumber(宝宝.问号修炼[i].经验 or 0) or 0
        end
        local 事件 = "我要修炼" .. tostring(宝宝.名称 or "召唤兽") .. "的第" .. tostring(i) .. "个技能，目前修炼度" .. tostring(经验) .. "/999"
        选项[#选项 + 1] = 事件
        映射[事件] = i
      end
    end
    if #选项 == 0 then
      return {
        {序号 = 7, 内容 = "#Y/该召唤兽中没有可以修炼的技能！"}
      }
    end
    local 想想 = "我想想"
    选项[#选项 + 1] = 想想
    local 对话上下文 = {
      类型 = "终极技能修炼丹",
      宝宝编号 = 宝宝编号,
      认证码 = 宝宝.认证码,
      格子 = 格子,
      选项映射 = 映射,
      取消事件 = 想想
    }
    self.状态:设置对话上下文(对话上下文)
    return {
      {
        序号 = 1501,
        内容 = {
          模型 = "",
          名称 = 宝宝.名称 or "召唤兽",
          对话 = "修炼一次需要花费#R/200000#W/两银子，请问你要修炼这个召唤兽吗？",
          选项 = 选项
        }
      }
    }
  end
end
