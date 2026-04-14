return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 取恢复数值 = 共享.取恢复数值
  local 计算孩子评价 = 共享.计算孩子评价
  local 同步角色孩子参战数据 = 共享.同步角色孩子参战数据
  local 校验孩子装备穿戴条件 = 共享.校验孩子装备穿戴条件
  local 计算孩子装备属性 = 共享.计算孩子装备属性

  function 本地道具服务:处理孩子使用道具(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子 = 0
    local 孩子编号 = 0
    if type(内容) == "table" then
      格子 = tonumber(内容.编号 or 内容.道具 or 内容.id) or 0
      孩子编号 = tonumber(内容.选中 or 内容.序列 or 内容.编号1 or 内容.目标) or 0
    end
    if 格子 <= 0 or 孩子编号 <= 0 then
      return {}
    end
    local 孩子列表 = type(角色.孩子列表) == "table" and 角色.孩子列表 or {}
    local 孩子 = 孩子列表[孩子编号]
    if type(孩子) ~= "table" then
      return {
        {序号 = 7, 内容 = "#Y/当前选中的孩子不存在。"}
      }
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 道具 = 道具列表[格子]
    if type(道具) ~= "table" or 道具.名称 == nil then
      return self:处理刷新道具()
    end
    local 低级天资范围 = {"淘气", "天真", "好奇", "先发制人", "清风徐来", "激流暗涌", "江枫渔火", "紫电一闪", "震慑强化", "水系吸收", "火系吸收", "雷系吸收", "风系吸收", "破甲", "混乱术", "封印术", "猛毒术", "昏睡术", "清心咒", "破冰术", "解毒术", "定心咒", "铁布衫", "幽冥冷火", "玉枕尸虫", "忘川水煮", "鬼火吸收"}
    local 高级天资范围 = {"龙腾", "风卷残云", "排江倒海", "芳华绝代", "雷霆万钧", "摄气诀", "玄冰甲", "烈火甲", "天雷甲", "狂风甲", "嗜血狂攻", "孙子兵法", "千里冰封", "肝肠寸断", "摇篮曲", "莲台心法", "丹青妙手", "龙神心法", "金刚护体", "鬼火追人", "尾闾尸虫", "三生无石", "冥火甲", "飞龙在天"}
    local 引导属性表 = {
      玉佩 = {气质 = 3, 悟性 = 1, 内力 = 1},
      鬼谷子 = {智力 = 3, 悟性 = 1, 耐力 = 1},
      六韬三略 = {智力 = 3, 悟性 = 2},
      百年茯苓 = {耐力 = 3, 内力 = 2},
      戒指 = {气质 = 3, 智力 = 1, 耐力 = 1},
      千字文 = {悟性 = 3, 智力 = 1, 气质 = 1},
      百年雪莲 = {内力 = 3, 气质 = 2},
      内功心法 = {内力 = 3, 气质 = 1, 耐力 = 1},
      百年何首乌 = {智力 = 1, 气质 = 1, 耐力 = 3},
      三字经 = {悟性 = 3, 智力 = 2},
      高级玉佩 = {气质 = 3, 悟性 = 1, 内力 = 1},
      高级鬼谷子 = {智力 = 3, 悟性 = 1, 耐力 = 1},
      高级六韬三略 = {智力 = 3, 悟性 = 2},
      高级百年茯苓 = {耐力 = 3, 内力 = 2},
      高级戒指 = {气质 = 3, 智力 = 1, 耐力 = 1},
      高级千字文 = {悟性 = 3, 智力 = 1, 气质 = 1},
      高级百年雪莲 = {内力 = 3, 气质 = 2},
      高级内功心法 = {内力 = 3, 气质 = 1, 耐力 = 1},
      高级百年何首乌 = {智力 = 1, 气质 = 1, 耐力 = 3},
      高级三字经 = {悟性 = 3, 智力 = 2}
    }
    local function 孩子刷新回包(提示)
      计算孩子评价(孩子)
      同步角色孩子参战数据(角色)
      local 回包 = {
        {序号 = 7, 内容 = 提示},
        {序号 = 10, 内容 = 角色},
        {序号 = 168, 内容 = 角色.孩子列表},
        {序号 = 169, 内容 = {编号 = 孩子编号, 数据 = 孩子}}
      }
      local 包裹回包 = self:处理刷新道具()
      for i = 1, #包裹回包 do
        回包[#回包 + 1] = 包裹回包[i]
      end
      return 回包
    end
    local 增量 = nil
    if 道具.名称 == "仙童果" then
      增量 = 5
    elseif 道具.名称 == "小糖果" then
      增量 = 1
    elseif 道具.名称 == "无字天书" then
      孩子.疲劳 = tonumber(孩子.疲劳 or 0) or 0
      if 孩子.疲劳 <= 0 then
        return {
          {序号 = 7, 内容 = "#Y/该宝宝没有疲劳度可清除"}
        }
      end
      孩子.疲劳 = math.max(0, 孩子.疲劳 - 5)
      孩子列表[孩子编号] = 孩子
      角色.孩子列表 = 孩子列表
      self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
      self.存档:保存角色(当前账号, 角色)
      return 孩子刷新回包("#Y/宝宝清除了5点疲劳，神清气爽~~")
    elseif 道具.名称 == "琼浆玉液" or 道具.名称 == "猕猴桃" or 道具.名称 == "金丹" or 道具.名称 == "金丹一" or 道具.名称 == "金丹二" or 道具.名称 == "金丹三" then
      local 已有技能 = {}
      for i = 1, #(孩子.技能 or {}) do
        已有技能[tostring(孩子.技能[i])] = true
      end
      local 候选 = {}
      local 原始池 = 道具.名称 == "金丹" and 高级天资范围 or 低级天资范围
      for i = 1, #原始池 do
        if not 已有技能[原始池[i]] then
          候选[#候选 + 1] = 原始池[i]
        end
      end
      if 道具.名称 == "猕猴桃" and math.random(1, 100) <= 30 then
        local 高级候选 = {}
        for i = 1, #高级天资范围 do
          if not 已有技能[高级天资范围[i]] then
            高级候选[#高级候选 + 1] = 高级天资范围[i]
          end
        end
        if #高级候选 > 0 then
          候选 = 高级候选
        end
      end
      if #候选 == 0 then
        return {
          {序号 = 7, 内容 = "#Y/当前没有新的孩子天资可供领悟。"}
        }
      end
      local 技能 = 候选[math.random(1, #候选)]
      孩子.技能 = type(孩子.技能) == "table" and 孩子.技能 or {}
      local 技能编号 = #孩子.技能 < 3 and (#孩子.技能 + 1) or math.random(1, 3)
      孩子.技能[技能编号] = 技能
      孩子列表[孩子编号] = 孩子
      角色.孩子列表 = 孩子列表
      self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
      self.存档:保存角色(当前账号, 角色)
      return 孩子刷新回包("#Y/你的宝宝获得天资" .. tostring(技能))
    elseif 引导属性表[道具.名称] ~= nil then
      孩子.物品 = type(孩子.物品) == "table" and 孩子.物品 or {}
      孩子.物品.引导 = tonumber(孩子.物品.引导 or 0) or 0
      孩子.物品.修炼 = tonumber(孩子.物品.修炼 or 0) or 0
      孩子.阶段 = tonumber(孩子.阶段 or 2) or 2
      if type(孩子.职业) ~= "string" or 孩子.职业 == "" then
        return {
          {序号 = 7, 内容 = "#Y/请先带孩子加入一种职业！"}
        }
      elseif 孩子.阶段 > 2 then
        return {
          {序号 = 7, 内容 = "#Y/超过儿童期无法再使用引导物品哦！"}
        }
      elseif 孩子.阶段 == 2 and 孩子.物品.引导 >= 60 then
        return {
          {序号 = 7, 内容 = "#Y/该阶段使用引导物品次数已经达到上限！"}
        }
      end
      local 属性配置 = 引导属性表[道具.名称]
      for 属性, 数值 in pairs(属性配置) do
        孩子[属性] = (tonumber(孩子[属性] or 0) or 0) + 数值
      end
      孩子.物品.引导 = 孩子.物品.引导 + 1
      local 额外几率 = 道具.名称:find("高级", 1, true) ~= nil and 20 or 5
      if math.random(1, 100) <= 额外几率 then
        local 字段组 = {"亲密", "疲劳", "孝心"}
        local 字段 = 字段组[math.random(1, #字段组)]
        local 数值 = 道具.名称:find("高级", 1, true) ~= nil and math.random(1, 6) or math.random(1, 3)
        孩子[字段] = (tonumber(孩子[字段] or 0) or 0) + 数值
        if 字段 == "亲密" or 字段 == "孝心" then
          孩子[字段] = math.min(500, tonumber(孩子[字段] or 0) or 0)
        end
      end
      if 孩子.物品.引导 >= 16 and 孩子.阶段 == 1 then
        孩子.物品.引导 = 0
        孩子.阶段 = 2
      end
      孩子列表[孩子编号] = 孩子
      角色.孩子列表 = 孩子列表
      self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
      self.存档:保存角色(当前账号, 角色)
      local 剩余 = 孩子.阶段 == 1 and (16 - 孩子.物品.引导) or (60 - 孩子.物品.引导)
      if 剩余 < 0 then
        剩余 = 0
      end
      return 孩子刷新回包("#Y/使用成功，宝宝的属性发生了些许的变化！当前阶段还可以引导" .. tostring(剩余) .. "次！")
    else
      local 道具名称 = type(道具) == "table" and tostring(道具.名称 or "未知道具") or "未知道具"
      return {
        {序号 = 7, 内容 = "#Y/" .. 道具名称 .. " 的孩子道具逻辑当前还没接入完整处理。"}
      }
    end
    孩子.亲密 = tonumber(孩子.亲密 or 0) or 0
    孩子.孝心 = tonumber(孩子.孝心 or 0) or 0
    local 上限 = 500
    if 孩子.亲密 >= 上限 and 孩子.孝心 >= 上限 then
      return {
        {序号 = 7, 内容 = "#Y/亲密孝心已经达到上限"}
      }
    end
    local 增加字段 = "亲密"
    if math.random(1, 100) <= 50 then
      if 孩子.亲密 < 上限 then
        孩子.亲密 = math.min(上限, 孩子.亲密 + 增量)
        增加字段 = "亲密"
      else
        孩子.孝心 = math.min(上限, 孩子.孝心 + 增量)
        增加字段 = "孝心"
      end
    else
      if 孩子.孝心 < 上限 then
        孩子.孝心 = math.min(上限, 孩子.孝心 + 增量)
        增加字段 = "孝心"
      else
        孩子.亲密 = math.min(上限, 孩子.亲密 + 增量)
        增加字段 = "亲密"
      end
    end
    孩子列表[孩子编号] = 孩子
    角色.孩子列表 = 孩子列表
    同步角色孩子参战数据(角色)
    self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
    self.存档:保存角色(当前账号, 角色)
    return 孩子刷新回包("#Y/孩子增加了" .. tostring(增量) .. "点" .. tostring(增加字段))
  end

  function 本地道具服务:处理孩子穿戴装备(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子 = type(内容) == "table" and tonumber(内容.编号 or 0) or 0
    local 孩子编号 = type(内容) == "table" and tonumber(内容.选中 or 0) or 0
    if 格子 <= 0 or 孩子编号 <= 0 then
      return {}
    end
    local 孩子列表 = type(角色.孩子列表) == "table" and 角色.孩子列表 or {}
    local 孩子 = 孩子列表[孩子编号]
    if type(孩子) ~= "table" then
      return {
        {序号 = 7, 内容 = "#Y/当前选中的孩子不存在。"}
      }
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 道具 = 道具列表[格子]
    if type(道具) ~= "table" then
      return self:处理刷新道具()
    elseif (tonumber(道具.总类 or 0) or 0) ~= 12 then
      return {
        {序号 = 7, 内容 = "#Y/这不是可供孩子穿戴的装备。"}
      }
    end
    local 装备条件 = 校验孩子装备穿戴条件(道具, 孩子)
    if 装备条件 ~= true then
      return {
        {序号 = 7, 内容 = "#Y/" .. tostring(装备条件)}
      }
    end
    local 部位 = tonumber(道具.分类 or 0) or 0
    if 部位 < 1 or 部位 > 4 then
      return {
        {序号 = 7, 内容 = "#Y/当前孩子装备部位异常，单机里先不处理这类穿戴。"}
      }
    end
    孩子.装备数据 = type(孩子.装备数据) == "table" and 孩子.装备数据 or {}
    local 原装备 = 孩子.装备数据[部位]
    孩子.装备数据[部位] = 道具
    if 原装备 ~= nil then
      道具列表[格子] = 原装备
    else
      道具列表[格子] = nil
    end
    计算孩子装备属性(孩子)
    计算孩子评价(孩子)
    孩子列表[孩子编号] = 孩子
    角色.孩子列表 = 孩子列表
    同步角色孩子参战数据(角色)
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 169, 内容 = {编号 = 孩子编号, 数据 = 孩子}},
      {序号 = 170, 内容 = {}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/孩子成功穿戴了#R/" .. tostring(道具.名称 or "")}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理孩子卸下装备(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 部位 = type(内容) == "table" and tonumber(内容.编号 or 0) or 0
    local 孩子编号 = type(内容) == "table" and tonumber(内容.选中 or 0) or 0
    if 部位 <= 0 or 孩子编号 <= 0 then
      return {}
    end
    local 孩子列表 = type(角色.孩子列表) == "table" and 角色.孩子列表 or {}
    local 孩子 = 孩子列表[孩子编号]
    if type(孩子) ~= "table" then
      return {
        {序号 = 7, 内容 = "#Y/当前选中的孩子不存在。"}
      }
    end
    孩子.装备数据 = type(孩子.装备数据) == "table" and 孩子.装备数据 or {}
    local 装备 = 孩子.装备数据[部位]
    if type(装备) ~= "table" then
      return {}
    end
    local 成功, _, 信息 = self.存档:添加道具(当前账号, 角色.数字id, 装备)
    if not 成功 then
      return {
        {序号 = 7, 内容 = "#Y/" .. tostring(信息 or "您的道具栏物品已经满啦")}
      }
    end
    孩子.装备数据[部位] = nil
    计算孩子装备属性(孩子)
    计算孩子评价(孩子)
    孩子列表[孩子编号] = 孩子
    角色.孩子列表 = 孩子列表
    同步角色孩子参战数据(角色)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 169, 内容 = {编号 = 孩子编号, 数据 = 孩子}},
      {序号 = 170, 内容 = {}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/你取下了孩子装备#R/" .. tostring(装备.名称 or "")}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
