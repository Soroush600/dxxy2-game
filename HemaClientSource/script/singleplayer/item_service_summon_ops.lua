return function(本地道具服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据
  local 刷新召唤兽基础属性 = 共享.刷新召唤兽基础属性
  local 取召唤兽技能名称 = 共享.取召唤兽技能名称
  local 构造普通道具 = 共享.构造普通道具
  local 构造可叠加普通道具 = 共享.构造可叠加普通道具

  local function 取召唤兽技能删除银子消耗(技能名)
    local 高级技能 = {
      ["？？？"] = true, ["炊金镶玉"] = true, ["枯木逢春"] = true, ["高级源泉万斛"] = true,
      ["高级帐饮东都"] = true, ["高级神工鬼力"] = true, ["高级倍道兼行"] = true, ["西天净土"] = true,
      ["如人饮水"] = true, ["烽火燎原"] = true, ["万籁俱寂"] = true, ["高级慈乌反哺"] = true,
      ["高级反哺之私"] = true, ["视死如归"] = true, ["妙手回春"] = true, ["春意盎然"] = true,
      ["扶伤"] = true, ["天地同寿"] = true, ["朗月清风"] = true, ["金铭诀"] = true,
      ["厚土诀"] = true, ["木灵诀"] = true, ["沧海诀"] = true, ["烈火诀"] = true,
      ["遗患"] = true, ["悬刃"] = true, ["取之有道"] = true, ["高级清明术"] = true,
      ["高级脱困术"] = true, ["高级强心术"] = true, ["讨命"] = true, ["回源"] = true,
      ["报复"] = true, ["进退自如"] = true, ["审时度势"] = true, ["吉人天相"] = true,
      ["牵制"] = true, ["恨仙"] = true, ["怒仙"] = true
    }
    local 终极技能 = {
      ["夺魂索命"] = true, ["绝境逢生"] = true, ["子虚乌有"] = true, ["春回大地"] = true,
      ["化无"] = true, ["将死"] = true, ["当头棒喝"] = true, ["明察秋毫"] = true,
      ["双管齐下"] = true, ["作鸟兽散"] = true
    }
    if 终极技能[技能名] then
      return 15000000
    elseif 高级技能[技能名] then
      return 1500000
    end
    return 150000
  end

  local function 取召唤兽炼妖加成(道具)
    if type(道具) ~= "table" or 道具.名称 == nil then
      return nil
    end
    local 数值 = tonumber(道具.参数 or 1) or 1
    if 道具.名称 == "武帝袍" then
      return "物理吸收", 数值
    elseif 道具.名称 == "云罗帐" then
      return "抗封印", 数值
    elseif 道具.名称 == "雪蟾蜍" then
      return "抗中毒", 数值
    elseif 道具.名称 == "灵犀角" then
      return "抗混乱", 数值
    elseif 道具.名称 == "五溪散" then
      return "抗昏睡", 数值
    elseif 道具.名称 == "烈焰砂" then
      return "抗火", 数值
    elseif 道具.名称 == "霄汉鼎" then
      return "抗风", 数值
    elseif 道具.名称 == "沧海珠" then
      return "抗水", 数值
    elseif 道具.名称 == "蓝田玉" then
      return "抗雷", 数值
    elseif 道具.名称 == "辟邪珠" then
      return "抗鬼火", 数值
    elseif 道具.名称 == "忆梦符" then
      return "抗遗忘", 数值
    elseif 道具.名称 == "盘古石" then
      return "抗仙法", math.max(1, tonumber(string.format("%.2f", math.max(0, 数值 - 2) * 0.5)) or 1)
    elseif 道具.名称 == "卧龙丹" then
      return "成长", 0.01
    end
    return nil
  end

  function 本地道具服务:处理召唤兽加点(内容)
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.编号 or 0) or 0) or 0
    local 认证码 = type(内容) == "table" and 内容.认证码 or nil
    local 点数 = type(内容) == "table" and 内容.点数 or nil
    local 角色, 宝宝列表, 宝宝 = self:查找召唤兽(编号, 认证码)
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(宝宝) ~= "table" or type(点数) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前召唤兽不存在。"}}
    end
    local 根骨 = math.max(0, tonumber(点数.根骨 or 0) or 0)
    local 灵性 = math.max(0, tonumber(点数.灵性 or 0) or 0)
    local 力量 = math.max(0, tonumber(点数.力量 or 0) or 0)
    local 敏捷 = math.max(0, tonumber(点数.敏捷 or 0) or 0)
    local 总点数 = 根骨 + 灵性 + 力量 + 敏捷
    local 可用潜力 = tonumber(宝宝.潜力 or 0) or 0
    if 总点数 <= 0 then
      return {{序号 = 7, 内容 = "#Y/请先分配潜力点。"}}
    elseif 总点数 > 可用潜力 then
      return {{序号 = 7, 内容 = "#Y/可分配的潜力点不足。"}}
    end
    宝宝.根骨 = (tonumber(宝宝.根骨 or 0) or 0) + 根骨
    宝宝.灵性 = (tonumber(宝宝.灵性 or 0) or 0) + 灵性
    宝宝.力量 = (tonumber(宝宝.力量 or 0) or 0) + 力量
    宝宝.敏捷 = (tonumber(宝宝.敏捷 or 0) or 0) + 敏捷
    宝宝.潜力 = 可用潜力 - 总点数
    刷新召唤兽基础属性(宝宝)
    宝宝.气血 = 宝宝.最大气血 or 宝宝.气血
    宝宝.魔法 = 宝宝.最大魔法 or 宝宝.魔法
    宝宝列表[编号] = 宝宝
    角色.宝宝列表 = 宝宝列表
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/加点完成。"},
      {序号 = 10, 内容 = 角色}
    }
    return self:生成召唤兽刷新回包(角色, 宝宝, 回包)
  end

  function 本地道具服务:处理放生召唤兽(内容)
    local 当前账号 = self.状态:取账号()
    local 认证码 = type(内容) == "table" and 内容.序列 or nil
    local 角色, 编号, 宝宝 = self:按认证码查找召唤兽(认证码)
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 编号 == nil or type(宝宝) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前召唤兽不存在。"}}
    end
    table.remove(角色.宝宝列表, 编号)
    if type(角色.参战宝宝) == "table" and tostring(角色.参战宝宝.认证码 or "") == tostring(宝宝.认证码 or "") then
      角色.参战宝宝 = {}
      角色.参战信息 = nil
    end
    if 角色.锁定首发 ~= nil and tostring(角色.锁定首发 or "") == tostring(宝宝.认证码 or "") then
      角色.锁定首发 = nil
    end
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/你放生了#R/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/。"},
      {序号 = 10, 内容 = 角色},
      {序号 = 16, 内容 = 深拷贝数据(角色.宝宝列表 or {})}
    }
    if type(角色.参战宝宝) ~= "table" or next(角色.参战宝宝) == nil then
      回包[#回包 + 1] = {序号 = 18, 内容 = {}}
    end
    return 回包
  end

  function 本地道具服务:处理删除召唤兽技能(内容)
    local 当前账号 = self.状态:取账号()
    local 编号 = type(内容) == "table" and (tonumber(内容.召唤兽 or 0) or 0) or 0
    local 技能编号 = type(内容) == "table" and (tonumber(内容.技能 or 0) or 0) or 0
    local 角色, 宝宝列表, 宝宝 = self:查找召唤兽(编号)
    if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or type(宝宝) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前召唤兽不存在。"}}
    elseif type(宝宝.技能) ~= "table" or type(宝宝.技能[技能编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前技能不存在。"}}
    end
    local 技能名 = 取召唤兽技能名称(宝宝.技能[技能编号]) or ""
    local 银子消耗 = 取召唤兽技能删除银子消耗(技能名)
    if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
      return {{序号 = 7, 内容 = "#Y/删除该技能需要#R/" .. tostring(math.floor(银子消耗 / 10000)) .. "#Y/万银两。"}}
    end
    角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
    table.remove(宝宝.技能, 技能编号)
    if type(宝宝.问号修炼) == "table" then
      table.remove(宝宝.问号修炼, 技能编号)
    end
    刷新召唤兽基础属性(宝宝)
    宝宝列表[编号] = 宝宝
    角色.宝宝列表 = 宝宝列表
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/你遗忘了#R/" .. tostring(技能名) .. "#Y/，消耗#R/" .. tostring(math.floor(银子消耗 / 10000)) .. "#Y/万银两。"},
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色}
    }
    return self:生成召唤兽刷新回包(角色, 宝宝, 回包)
  end

  function 本地道具服务:处理吐出召唤兽内丹(内容)
    local 编号 = type(内容) == "table" and (tonumber(内容.召唤兽编号 or 0) or 0) or 0
    local 内丹编号 = type(内容) == "table" and (tonumber(内容.内丹编号 or 0) or 0) or 0
    local 角色, 宝宝列表, 宝宝 = self:查找召唤兽(编号)
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or type(宝宝) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前召唤兽不存在。"}}
    elseif type(宝宝.内丹) ~= "table" or type(宝宝.内丹[内丹编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前内丹不存在。"}}
    elseif type(当前账号) ~= "string" or 当前账号 == "" then
      return {}
    end
    local 新道具, 信息 = 构造普通道具("召唤兽内丹")
    if 新道具 == nil then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "无法生成召唤兽内丹。")}}
    end
    新道具.参数 = 深拷贝数据(宝宝.内丹[内丹编号])
    local 成功, _, 添加信息 = self.存档:添加道具(当前账号, 角色.数字id, 新道具)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(添加信息 or "包裹空间不足。")}}
    end
    local 内丹名 = tostring(宝宝.内丹[内丹编号].技能 or "内丹")
    table.remove(宝宝.内丹, 内丹编号)
    刷新召唤兽基础属性(宝宝)
    宝宝列表[编号] = 宝宝
    角色.宝宝列表 = 宝宝列表
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/你吐出了#R/" .. 内丹名 .. "#Y/。"},
      {序号 = 10, 内容 = 角色}
    }
    self:生成召唤兽刷新回包(角色, 宝宝, 回包)
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理召唤兽内丹经验转换(内容)
    local 编号 = type(内容) == "table" and (tonumber(内容.召唤兽编号 or 0) or 0) or 0
    local 内丹编号 = type(内容) == "table" and (tonumber(内容.内丹编号 or 0) or 0) or 0
    local 角色, 宝宝列表, 宝宝 = self:查找召唤兽(编号)
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or type(宝宝) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前召唤兽不存在。"}}
    elseif type(宝宝.内丹) ~= "table" or type(宝宝.内丹[内丹编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前内丹不存在。"}}
    elseif type(当前账号) ~= "string" or 当前账号 == "" then
      return {}
    end
    local 内丹 = 宝宝.内丹[内丹编号]
    local 等级 = tonumber(内丹.等级 or 1) or 1
    local 转生 = tonumber(内丹.转生 or 0) or 0
    local 精华数量 = math.max(1, math.floor(等级 / 20) + 1 + 转生 * 2 + (内丹.点化 ~= nil and 3 or 0))
    local 新道具, 信息 = 构造可叠加普通道具("内丹精华", 精华数量)
    if 新道具 == nil then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(信息 or "无法生成内丹精华。")}}
    end
    local 成功, _, 添加信息 = self.存档:添加道具(当前账号, 角色.数字id, 新道具)
    if not 成功 then
      return {{序号 = 7, 内容 = "#Y/" .. tostring(添加信息 or "包裹空间不足。")}}
    end
    local 内丹名 = tostring(内丹.技能 or "内丹")
    table.remove(宝宝.内丹, 内丹编号)
    刷新召唤兽基础属性(宝宝)
    宝宝列表[编号] = 宝宝
    角色.宝宝列表 = 宝宝列表
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/你将#R/" .. 内丹名 .. "#Y/转换成了#R/" .. tostring(精华数量) .. "#Y/个内丹精华。"},
      {序号 = 10, 内容 = 角色}
    }
    self:生成召唤兽刷新回包(角色, 宝宝, 回包)
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理召唤兽炼妖(内容)
    local 格子 = type(内容) == "table" and (tonumber(内容.格子 or 0) or 0) or 0
    local 认证码 = type(内容) == "table" and 内容.验证码 or nil
    local 角色, 宝宝编号, 宝宝 = self:按认证码查找召唤兽(认证码)
    local 当前账号 = self.状态:取账号()
    if type(角色) ~= "table" or 宝宝编号 == nil or type(宝宝) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/当前召唤兽不存在。"}}
    elseif type(当前账号) ~= "string" or 当前账号 == "" then
      return {}
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 道具 = 道具列表[格子]
    if type(道具) ~= "table" or 道具.名称 == nil then
      return self:处理刷新道具()
    end
    local 属性名, 数值 = 取召唤兽炼妖加成(道具)
    if 属性名 == nil then
      return {{序号 = 7, 内容 = "#Y/该物品当前不能用于炼妖。"}}
    end
    宝宝.炼妖次数 = (tonumber(宝宝.炼妖次数 or 0) or 0) + 1
    if 属性名 == "成长" then
      宝宝.成长 = tonumber(string.format("%.3f", (tonumber(宝宝.成长 or 0) or 0) + 数值)) or (tonumber(宝宝.成长 or 0) or 0)
    else
      宝宝[属性名] = (tonumber(宝宝[属性名] or 0) or 0) + 数值
    end
    刷新召唤兽基础属性(宝宝)
    self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
    角色.宝宝列表[宝宝编号] = 宝宝
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/炼妖成功，#R/" .. tostring(属性名) .. "#Y/提升了#R/" .. tostring(数值) .. "#Y/。"},
      {序号 = 10, 内容 = 角色}
    }
    self:生成召唤兽刷新回包(角色, 宝宝, 回包)
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
