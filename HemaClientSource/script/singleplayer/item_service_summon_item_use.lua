return function(本地道具服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 召唤兽已到等级上限 = 共享.召唤兽已到等级上限
  local 召唤兽增加经验 = 共享.召唤兽增加经验
  local 取元气丹成长值 = 共享.取元气丹成长值
  local 尝试更新召唤兽染色 = 共享.尝试更新召唤兽染色
  local 刷新召唤兽基础属性 = 共享.刷新召唤兽基础属性
  local 取召唤兽模板数据 = 共享.取召唤兽模板数据
  local 应用召唤兽模板重置 = 共享.应用召唤兽模板重置
  local 取召唤兽内丹经验需求 = 共享.取召唤兽内丹经验需求
  local 添加召唤兽内丹经验 = 共享.添加召唤兽内丹经验
  local 取召唤兽技能名称 = 共享.取召唤兽技能名称
  local 添加召唤兽普通技能 = 共享.添加召唤兽普通技能
  local 添加召唤兽天生技能 = 共享.添加召唤兽天生技能
  local 取召唤兽技能冲突组 = 共享.取召唤兽技能冲突组
  local 技能池排重 = 共享.技能池排重
  local 取随机高级兽诀技能 = 共享.取随机高级兽诀技能
  local 取随机低级兽诀技能 = 共享.取随机低级兽诀技能
  local 取随机终极兽诀技能 = 共享.取随机终极兽诀技能
  local 取五行要诀技能 = 共享.取五行要诀技能
  local 随机召唤兽道具池 = 共享.随机召唤兽道具池
  local 养育宝匣奖励池 = 共享.养育宝匣奖励池
  local 宝宝装备礼盒名称池 = 共享.宝宝装备礼盒名称池
  local 构造新召唤兽 = 共享.构造新召唤兽
  local 构造宝宝装备道具 = 共享.构造宝宝装备道具
  local 构造仙器道具 = 共享.构造仙器道具
  local 取随机仙器名称 = 共享.取随机仙器名称
  local 构造佩饰道具 = 共享.构造佩饰道具
  local 构造护身符道具 = 共享.构造护身符道具
  local 发放普通奖励列表 = 共享.发放普通奖励列表
  local 召唤兽道具后段 = 共享.召唤兽道具后段

  local function 取召唤兽可用染色列表(模型)
    if type(Q_染色信息) == "table" then
      if type(Q_染色信息[模型]) == "table" and #Q_染色信息[模型] > 0 then
        return Q_染色信息[模型]
      elseif type(Q_染色信息["通用"]) == "table" and #Q_染色信息["通用"] > 0 then
        return Q_染色信息["通用"]
      end
    end
    if type(染色信息) == "table" then
      if type(染色信息[模型]) == "table" then
        return {{
          方案 = 染色信息[模型].id or 染色信息[模型].方案,
          序号 = type(染色信息[模型].方案) == "table" and (染色信息[模型].方案[1] or 1) or 1
        }}
      elseif type(染色信息["通用"]) == "table" then
        return {{
          方案 = 染色信息["通用"].id or 染色信息["通用"].方案,
          序号 = type(染色信息["通用"].方案) == "table" and (染色信息["通用"].方案[1] or 1) or 1
        }}
      end
    end
    return nil
  end

function 本地道具服务:处理召唤兽使用道具(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = 0
  local 宝宝编号 = 0
  local 认证码 = nil
  if type(内容) == "table" then
    格子 = tonumber(内容.编号 or 内容.道具 or 内容.id) or 0
    宝宝编号 = tonumber(内容.选中召唤兽 or 内容.编号1 or 内容.宝宝 or 内容.目标) or 0
    认证码 = 内容.认证码
  end
  if 格子 <= 0 or 宝宝编号 <= 0 then
    return {}
  end
  local 宝宝列表 = 角色.宝宝列表 or {}
  local 宝宝 = 宝宝列表[宝宝编号]
  if type(宝宝) ~= "table" then
    return {
      {序号 = 7, 内容 = "#Y/当前选中的召唤兽不存在。"}
    }
  end
  if 认证码 ~= nil and 宝宝.认证码 ~= nil and 认证码 ~= 宝宝.认证码 then
    return {
      {序号 = 7, 内容 = "#Y/召唤兽状态已变更，请重新打开召唤兽物品栏。"}
    }
  end
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具 = 道具列表[格子]
  if type(道具) ~= "table" or 道具.名称 == nil then
    return self:处理刷新道具()
  end

  local 使用成功 = false
  local 提示 = "#Y/你给#R/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/使用了#R/" .. tostring(道具.名称) .. "#Y/。"
  if 道具.总类 == 1 and 道具.分类 == 4 and 道具.子类 == 1 then
    if (宝宝.气血 or 0) >= (宝宝.最大气血 or 0) then
      return {
        {序号 = 7, 内容 = "#Y/您的召唤兽气血已满，无法使用该物品。"}
      }
    end
    宝宝.气血 = math.min(宝宝.最大气血 or 0, (宝宝.气血 or 0) + 取恢复数值(道具))
    使用成功 = true
  elseif 道具.总类 == 1 and 道具.分类 == 4 and 道具.子类 == 2 then
    if (宝宝.魔法 or 0) >= (宝宝.最大魔法 or 0) then
      return {
        {序号 = 7, 内容 = "#Y/您的召唤兽魔法已满，无法使用该物品。"}
      }
    end
    宝宝.魔法 = math.min(宝宝.最大魔法 or 0, (宝宝.魔法 or 0) + 取恢复数值(道具))
    使用成功 = true
  elseif 道具.总类 == 1 and 道具.分类 == 4 and 道具.子类 == 3 then
    if (宝宝.气血 or 0) >= (宝宝.最大气血 or 0) and (宝宝.魔法 or 0) >= (宝宝.最大魔法 or 0) then
      return {
        {序号 = 7, 内容 = "#Y/您的召唤兽气血和魔法已满，无法使用该物品。"}
      }
    end
    宝宝.气血 = math.min(宝宝.最大气血 or 0, (宝宝.气血 or 0) + 取恢复数值(道具))
    宝宝.魔法 = math.min(宝宝.最大魔法 or 0, (宝宝.魔法 or 0) + 取恢复数值(道具))
    使用成功 = true
  elseif 道具.名称 == "枯荣丹" then
    local 回包 = {
      {序号 = 7, 内容 = "#Y/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/服下了#R/枯荣丹#Y/。"},
      {序号 = 10, 内容 = 角色}
    }
    for i = 1, #宝宝列表 do
      if i ~= 宝宝编号 and type(宝宝列表[i]) == "table" and 宝宝列表[i].枯荣丹 ~= nil then
        宝宝列表[i].枯荣丹 = nil
        self:生成召唤兽刷新回包(角色, 宝宝列表[i], 回包)
      end
    end
    宝宝.枯荣丹 = 1
    宝宝列表[宝宝编号] = 宝宝
    角色.宝宝列表 = 宝宝列表
    self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
    self.存档:保存角色(当前账号, 角色)
    self:生成召唤兽刷新回包(角色, 宝宝, 回包)
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  elseif 道具.名称 == "高级宠物口粮" or 道具.名称 == "宠物口粮" then
    if (宝宝.忠诚度 or 100) >= 100 then
      return {
        {序号 = 7, 内容 = "#Y/当前召唤兽忠诚已满！"}
      }
    end
    local 提升 = 道具.名称 == "高级宠物口粮" and 5 or 2
    宝宝.忠诚度 = math.min(100, (宝宝.忠诚度 or 0) + 提升)
    提示 = "#Y/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/的忠诚度提升了" .. tostring(提升) .. "点。"
    使用成功 = true
  elseif 道具.名称 == "亲密丹" or 道具.名称 == "高级亲密丹" then
    宝宝.亲密度 = tonumber(宝宝.亲密度 or 0) or 0
    if 宝宝.亲密度 >= 50000000 then
      宝宝.亲密度 = 50000000
      return {
        {序号 = 7, 内容 = "#Y/该召唤兽亲密度已达上限！#160"}
      }
    end
    if 道具.名称 == "亲密丹" and 宝宝.亲密度 >= 30000000 then
      return {
        {序号 = 7, 内容 = "#Y/普通的亲密丹已经不能使用了哦！"}
      }
    end
    local 提升 = tonumber(道具.参数 or 100000) or 100000
    宝宝.亲密度 = math.min(50000000, 宝宝.亲密度 + 提升)
    提示 = "#Y/你的" .. tostring(宝宝.名称 or "召唤兽") .. "提升了" .. tostring(提升) .. "点亲密度"
    使用成功 = true
  elseif 道具.名称 == "神兽丹" or 道具.名称 == "超级神兽丹" or 道具.名称 == "珍品神兽丹" or 道具.名称 == "测试神兽丹" then
    local 经验值映射 = {
      ["神兽丹"] = 1800000,
      ["超级神兽丹"] = 8880000,
      ["珍品神兽丹"] = 88888888,
      ["测试神兽丹"] = 100000000
    }
    local 当前道具名 = tostring(道具.名称 or "神兽丹")
    if 召唤兽已到等级上限(宝宝) then
      return {
        {序号 = 7, 内容 = "#Y/当前召唤兽已经无法使用" .. 当前道具名 .. "！"}
      }
    end
    local 成功, 增加经验, 升级次数 = 召唤兽增加经验(宝宝, 经验值映射[当前道具名] or 1800000)
    if not 成功 then
      return {
        {序号 = 7, 内容 = "#Y/当前召唤兽已经无法使用" .. 当前道具名 .. "！"}
      }
    end
    提示 = "#Y/你的" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/获得了#R/" .. tostring(增加经验) .. "#Y/点经验"
    if 升级次数 > 0 then
      提示 = 提示 .. "，并提升了#R/" .. tostring(升级次数) .. "#Y/级。"
    end
    使用成功 = true
  elseif 道具.名称 == "元气丹" or 道具.名称 == "超级元气丹" then
    if 道具.名称 == "元气丹" and 道具.参数 ~= nil and 宝宝.模型 ~= 道具.参数 then
      return {
        {序号 = 7, 内容 = "#Y/你的召唤兽闻了闻元气丹的气味，不愿意服用这元气丹。"}
      }
    end
    if (tonumber(宝宝.类型 or 0) or 0) == 5 then
      return {
        {序号 = 7, 内容 = "#Y/该类型唤兽不可使用！"}
      }
    end
    local 成长值 = 取元气丹成长值(宝宝, 道具.名称)
    if 成长值 == nil then
      return {
        {序号 = 7, 内容 = "#Y/该类型唤兽不可使用！"}
      }
    end
    宝宝.元气丹 = tonumber(宝宝.元气丹 or 0) or 0
    宝宝.成长 = tonumber(宝宝.成长 or 0) or 0
    宝宝.成长 = 宝宝.成长 - 宝宝.元气丹
    宝宝.元气丹 = 成长值
    宝宝.成长 = 宝宝.成长 + 宝宝.元气丹
    local 已染色 = 尝试更新召唤兽染色(宝宝, 50)
    提示 = 已染色 and "#Y/您的召唤兽一口吞下元气丹，身体发生了一些奇异的变化，颜色也变了。" or "#Y/您的召唤兽一口吞下元气丹，身体发生了一些奇异的变化。"
    使用成功 = true
  elseif 道具.名称 == "变色丹" or 道具.名称 == "超级变色丹" then
    if 道具.名称 == "变色丹" and 道具.参数 ~= nil and 宝宝.模型 ~= 道具.参数 then
      return {
        {序号 = 7, 内容 = "#Y/你的召唤兽闻了闻变色丹的气味，不愿意服用这颗变色丹。"}
      }
    end
    if 宝宝.元气丹 == nil then
      local 类型 = tonumber(宝宝.类型 or 0) or 0
      if 类型 ~= 5 and 宝宝.模型 ~= "吉祥果" then
        return {
          {序号 = 7, 内容 = "#Y/请先服用元气丹提高成长！"}
        }
      end
    end
    if (tonumber(宝宝.类型 or 0) or 0) == 6 then
      return {
        {序号 = 7, 内容 = "#Y/该类型唤兽不可使用！"}
      }
    end
    local 已染色 = 尝试更新召唤兽染色(宝宝, 50)
    if 已染色 and math.random(1, 100) <= 10 then
      宝宝.染色方案 = nil
      宝宝.染色组 = {}
      已染色 = false
    end
    提示 = 已染色 and "#Y/您的召唤兽一口吞下变色丹，召唤兽颜色发生了变化。" or "#Y/您的召唤兽一口吞下变色丹。"
    使用成功 = true
  elseif 道具.名称 == "九转易筋丸" then
    if (tonumber(宝宝.转生 or 0) or 0) ~= 0 then
      return {
        {序号 = 7, 内容 = "#Y/该召唤兽已转生，无法再使用九转易筋丸。"}
      }
    end
    宝宝.转生 = 1
    宝宝.等级 = 15
    宝宝.根骨 = 15
    宝宝.灵性 = 15
    宝宝.力量 = 15
    宝宝.敏捷 = 15
    宝宝.潜力 = 90
    宝宝.成长 = (tonumber(宝宝.成长 or 0) or 0) + 0.1
    宝宝.当前经验 = 0
    宝宝.最大经验 = 取召唤兽经验需求(宝宝.等级, 宝宝.点化, 宝宝.最大经验)
    提示 = "#Y/你的" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/成功服下九转易筋丸，已转生并重置为15级。"
    使用成功 = true
  elseif 道具.名称 == "龙涎丸" then
    if (tonumber(宝宝.类型 or 0) or 0) ~= 4 then
      return {
        {序号 = 7, 内容 = "#Y/该召唤兽无法使用龙涎丸。"}
      }
    end
    宝宝.龙涎丸 = tonumber(宝宝.龙涎丸 or 0) or 0
    if 宝宝.龙涎丸 >= 9 then
      return {
        {序号 = 7, 内容 = "#Y/当前已经使用了9次！"}
      }
    end
    宝宝.龙涎丸 = 宝宝.龙涎丸 + 1
    宝宝.成长 = (tonumber(宝宝.成长 or 0) or 0) + 0.02
    提示 = "#Y/你的" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/成功服下龙涎丸，成长率得到了提升。"
    使用成功 = true
  elseif 道具.名称 == "龙之骨" then
    if type(宝宝.龙之骨) ~= "table" then
      宝宝.龙之骨 = {次数 = 0, 初血 = 0, 初法 = 0, 初攻 = 0, 初敏 = 0}
    end
    宝宝.龙之骨.次数 = tonumber(宝宝.龙之骨.次数 or 0) or 0
    宝宝.龙之骨.初血 = tonumber(宝宝.龙之骨.初血 or 0) or 0
    宝宝.龙之骨.初法 = tonumber(宝宝.龙之骨.初法 or 0) or 0
    宝宝.龙之骨.初攻 = tonumber(宝宝.龙之骨.初攻 or 0) or 0
    宝宝.龙之骨.初敏 = tonumber(宝宝.龙之骨.初敏 or 0) or 0
    local 上限 = 宝宝.点化 ~= nil and 5 or 3
    if 宝宝.龙之骨.次数 >= 上限 then
      return {
        {序号 = 7, 内容 = "#Y/当前已经使用了" .. tostring(上限) .. "次！"}
      }
    end
    宝宝.龙之骨.次数 = 宝宝.龙之骨.次数 + 1
    宝宝.成长 = (tonumber(宝宝.成长 or 0) or 0) + 0.01
    local 奖励参数 = math.random(1, 100)
    if 奖励参数 <= 30 then
      宝宝.初血 = (tonumber(宝宝.初血 or 0) or 0) + 2
      宝宝.龙之骨.初血 = 宝宝.龙之骨.初血 + 2
      宝宝.初法 = (tonumber(宝宝.初法 or 0) or 0) + 2
      宝宝.龙之骨.初法 = 宝宝.龙之骨.初法 + 2
      宝宝.初攻 = (tonumber(宝宝.初攻 or 0) or 0) + 2
      宝宝.龙之骨.初攻 = 宝宝.龙之骨.初攻 + 2
      宝宝.初敏 = (tonumber(宝宝.初敏 or 0) or 0) + 2
      宝宝.龙之骨.初敏 = 宝宝.龙之骨.初敏 + 2
    elseif 奖励参数 <= 45 then
      宝宝.初敏 = (tonumber(宝宝.初敏 or 0) or 0) + 6
      宝宝.龙之骨.初敏 = 宝宝.龙之骨.初敏 + 6
    elseif 奖励参数 <= 70 then
      宝宝.初法 = (tonumber(宝宝.初法 or 0) or 0) + 6
      宝宝.龙之骨.初法 = 宝宝.龙之骨.初法 + 6
    elseif 奖励参数 <= 85 then
      宝宝.初攻 = (tonumber(宝宝.初攻 or 0) or 0) + 6
      宝宝.龙之骨.初攻 = 宝宝.龙之骨.初攻 + 6
    else
      宝宝.初血 = (tonumber(宝宝.初血 or 0) or 0) + 6
      宝宝.龙之骨.初血 = 宝宝.龙之骨.初血 + 6
    end
    刷新召唤兽基础属性(宝宝)
    提示 = "#Y/召唤兽能力提升！当前效果气血初值+" .. tostring(宝宝.龙之骨.初血) ..
      "魔法初值+" .. tostring(宝宝.龙之骨.初法) ..
      "攻击初值+" .. tostring(宝宝.龙之骨.初攻) ..
      "速度初值+" .. tostring(宝宝.龙之骨.初敏)
    使用成功 = true
  elseif 道具.名称 == "伐骨洗髓丹" then
    if type(宝宝.龙之骨) ~= "table" then
      return {
        {序号 = 7, 内容 = "#Y/当前召唤兽还没有龙之骨效果。"}
      }
    end
    local 龙之骨次数 = tonumber(宝宝.龙之骨.次数 or 0) or 0
    local 龙之骨初血 = tonumber(宝宝.龙之骨.初血 or 0) or 0
    local 龙之骨初法 = tonumber(宝宝.龙之骨.初法 or 0) or 0
    local 龙之骨初攻 = tonumber(宝宝.龙之骨.初攻 or 0) or 0
    local 龙之骨初敏 = tonumber(宝宝.龙之骨.初敏 or 0) or 0
    宝宝.成长 = (tonumber(宝宝.成长 or 0) or 0) - 龙之骨次数 * 0.01
    宝宝.初血 = (tonumber(宝宝.初血 or 0) or 0) - 龙之骨初血
    宝宝.初法 = (tonumber(宝宝.初法 or 0) or 0) - 龙之骨初法
    宝宝.初攻 = (tonumber(宝宝.初攻 or 0) or 0) - 龙之骨初攻
    宝宝.初敏 = (tonumber(宝宝.初敏 or 0) or 0) - 龙之骨初敏
    宝宝.龙之骨 = nil
    刷新召唤兽基础属性(宝宝)
    提示 = "#Y/你的龙之骨效果消失了"
    使用成功 = true
  elseif 道具.名称 == "混元丹" then
    local 等级 = tonumber(宝宝.等级 or 0) or 0
    local 转生 = tonumber(宝宝.转生 or 0) or 0
    local 轮回 = tonumber(宝宝.轮回 or 0) or 0
    宝宝.根骨 = 等级
    宝宝.灵性 = 等级
    宝宝.力量 = 等级
    宝宝.敏捷 = 等级
    宝宝.潜力 = 等级 * 4 + (转生 + 轮回) * 30
    if tonumber(宝宝.飞升 or 0) == 3 then
      宝宝.潜力 = 宝宝.潜力 + 60
    end
    if 宝宝.化形 ~= nil then
      宝宝.潜力 = 宝宝.潜力 + 60
    end
    if 宝宝.点化 ~= nil then
      宝宝.潜力 = 宝宝.潜力 + 60
    end
    刷新召唤兽基础属性(宝宝)
    宝宝.气血 = 宝宝.最大气血 or 宝宝.气血
    宝宝.魔法 = 宝宝.最大魔法 or 宝宝.魔法
    提示 = "#Y/你的" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/已经完成洗点。"
    使用成功 = true
  elseif 道具.名称 == "聚魄丹" then
    宝宝.技能 = type(宝宝.技能) == "table" and 宝宝.技能 or {}
    宝宝.已开格子 = tonumber(宝宝.已开格子 or 0) or 0
    if #宝宝.技能 < 宝宝.已开格子 then
      return {
        {序号 = 7, 内容 = "#Y/当前技能格子尚未学习技能！"}
      }
    end
    if 宝宝.已开格子 >= 8 then
      return {
        {序号 = 7, 内容 = "#Y/当前技能格子已达上限！"}
      }
    end
    宝宝.已开格子 = 宝宝.已开格子 + 1
    提示 = "#Y/你的" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/成功开启了一个新的技能格。"
    使用成功 = true
  elseif 道具.名称 == "神级变色丹" then
    local 模型 = 宝宝.模型
    if type(Q_元气丹成长1) ~= "table" or Q_元气丹成长1[模型] == nil then
      return {
        {序号 = 7, 内容 = "#Y/该类型唤兽不可使用！"}
      }
    elseif (tonumber(宝宝.类型 or 0) or 0) == 5 then
      return {
        {序号 = 7, 内容 = "#Y/该类型唤兽不可使用！"}
      }
    end
    宝宝.元气丹 = tonumber(宝宝.元气丹 or 0) or 0
    宝宝.成长 = (tonumber(宝宝.成长 or 0) or 0) - 宝宝.元气丹
    宝宝.元气丹 = tonumber(Q_元气丹成长1[模型]) or 宝宝.元气丹
    宝宝.成长 = (tonumber(宝宝.成长 or 0) or 0) + 宝宝.元气丹
    local 染色列表 = 取召唤兽可用染色列表(模型)
    local 已染色 = 尝试更新召唤兽染色(宝宝, type(染色列表) == "table" and 50 or 90)
    刷新召唤兽基础属性(宝宝)
    提示 = 已染色 and "#Y/您的召唤兽一口吞下神级变色丹，身体颜色发生了一些变化。" or "#Y/您的召唤兽一口吞下神级变色丹。"
    使用成功 = true
  elseif 道具.名称 == "天书幻色丹天" then
    if 宝宝.染色方案 == nil then
      return {
        {序号 = 7, 内容 = "#Y/您的召唤兽没有变色"}
      }
    end
    local 模型 = 宝宝.模型
    local 染色列表 = 取召唤兽可用染色列表(模型)
    if type(染色列表) ~= "table" or #染色列表 == 0 then
      return {
        {序号 = 7, 内容 = "#Y/该召唤兽当前没有可用的幻色配置。"}
      }
    end
    local 染色 = 染色列表[math.random(1, #染色列表)]
    if type(染色) == "table" then
      宝宝.染色方案 = 染色.方案
      宝宝.染色组 = {[1] = 染色.序号, [2] = 染色.序号, [3] = 染色.序号}
    end
    提示 = "#Y/你的" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/变换了新的幻色。"
    使用成功 = true
  elseif 道具.名称 == "化形丹神" then
    local 模型 = 宝宝.模型
    if type(Q_可化形) ~= "table" or Q_可化形[模型] == nil then
      return {
        {序号 = 7, 内容 = "#Y/该召唤兽不可使用"}
      }
    end
    宝宝.化形 = "土豪金" .. tostring(模型 or "")
    提示 = "#Y/你的召唤兽发生了奇异的变化！"
    使用成功 = true
  elseif 道具.名称 == "孟极化形丹" then
    local 模型 = 宝宝.模型
    if type(Q_可化形1) ~= "table" or Q_可化形1[模型] == nil then
      return {
        {序号 = 7, 内容 = "#Y/该召唤兽不可使用"}
      }
    end
    宝宝.饰品 = 1
    提示 = "#Y/你的召唤兽发生了奇异的变化！"
    使用成功 = true
  elseif 道具.名称 == "金柳露" or 道具.名称 == "高级金柳露" or 道具.名称 == "超级金柳露" then
    local 模板 = 取召唤兽模板数据(宝宝.模型)
    if type(模板) ~= "table" then
      return {
        {序号 = 7, 内容 = "#Y/当前单机缺少该召唤兽模板，先无法使用此道具。"}
      }
    end
    if 道具.名称 == "金柳露" then
      if (tonumber(宝宝.转生 or 0) or 0) ~= 0 then
        return {
          {序号 = 7, 内容 = "#Y/你的召唤兽已经超过1转，无法使用该道具"}
        }
      elseif (tonumber(模板.类型 or 0) or 0) > 4 then
        return {
          {序号 = 7, 内容 = "#Y/神兽不能使用金柳露"}
        }
      end
      应用召唤兽模板重置(宝宝, 模板)
      宝宝.初血 = math.floor(math.random(math.floor((tonumber(模板.初血 or 0) or 0) / 2), tonumber(模板.初血 or 0) or 0)) + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.初血 or 0) or 0)
      宝宝.初法 = math.floor(math.random(math.floor((tonumber(模板.初法 or 0) or 0) / 2), tonumber(模板.初法 or 0) or 0)) + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.初法 or 0) or 0)
      宝宝.初攻 = math.floor(math.random(math.floor((tonumber(模板.初攻 or 0) or 0) / 2), tonumber(模板.初攻 or 0) or 0)) + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.初攻 or 0) or 0)
      宝宝.初敏 = math.floor(math.random(math.floor((tonumber(模板.初敏 or 0) or 0) / 2), tonumber(模板.初敏 or 0) or 0)) + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.初敏 or 0) or 0)
      宝宝.成长 = tonumber(string.format("%.3f", math.random() * ((tonumber(模板.成长 or 0) or 0) / 2) + ((tonumber(模板.成长 or 0) or 0) / 2))) or (tonumber(模板.成长 or 0) or 0)
      宝宝.成长 = 宝宝.成长 + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.次数 or 0) or 0) * 0.01
      刷新召唤兽基础属性(宝宝)
      提示 = "#Y/你使用了金柳露，召唤兽发生了变化"
      使用成功 = true
    elseif 道具.名称 == "高级金柳露" then
      if (tonumber(模板.类型 or 0) or 0) > 4 then
        return {
          {序号 = 7, 内容 = "#Y/神兽不能使用金柳露"}
        }
      end
      应用召唤兽模板重置(宝宝, 模板)
      local x = math.random(1, 100)
      if x < 20 then
        local 成长 = type(Q_元气丹成长) == "table" and tonumber(Q_元气丹成长[宝宝.模型]) or nil
        if x < 10 and 成长 ~= nil then
          宝宝.元气丹 = 成长
          宝宝.成长 = (tonumber(模板.成长 or 0) or 0) + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.次数 or 0) or 0) * 0.01 + 成长
          提示 = "#Y/你使用了高级金柳露，召唤兽的成长突破了上限"
        else
          提示 = "#Y/你使用了高级金柳露，召唤兽的初值与成长已经达到了最大值"
        end
      else
        宝宝.初血 = math.floor(math.random(math.floor((tonumber(模板.初血 or 0) or 0) / 2), tonumber(模板.初血 or 0) or 0)) + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.初血 or 0) or 0)
        宝宝.初法 = math.floor(math.random(math.floor((tonumber(模板.初法 or 0) or 0) / 2), tonumber(模板.初法 or 0) or 0)) + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.初法 or 0) or 0)
        宝宝.初攻 = math.floor(math.random(math.floor((tonumber(模板.初攻 or 0) or 0) / 2), tonumber(模板.初攻 or 0) or 0)) + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.初攻 or 0) or 0)
        宝宝.初敏 = math.floor(math.random(math.floor((tonumber(模板.初敏 or 0) or 0) / 2), tonumber(模板.初敏 or 0) or 0)) + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.初敏 or 0) or 0)
        宝宝.成长 = tonumber(string.format("%.3f", math.random() * ((tonumber(模板.成长 or 0) or 0) / 2) + ((tonumber(模板.成长 or 0) or 0) / 2))) or (tonumber(模板.成长 or 0) or 0)
        宝宝.成长 = 宝宝.成长 + (tonumber(宝宝.龙之骨 and 宝宝.龙之骨.次数 or 0) or 0) * 0.01
        提示 = "#Y/你使用了高级金柳露，召唤兽的初值与成长发生了改变"
      end
      刷新召唤兽基础属性(宝宝)
      使用成功 = true
    else
      应用召唤兽模板重置(宝宝, 模板, {保留转生 = true, 保留轮回 = true, 保留飞升 = true, 保留点化 = true})
      local 成长 = type(Q_元气丹成长) == "table" and tonumber(Q_元气丹成长[宝宝.模型]) or nil
      local x = math.random(1, 100)
      if x < 20 and 成长 ~= nil then
        宝宝.元气丹 = 成长
        宝宝.成长 = (tonumber(宝宝.成长 or 0) or 0) + 成长
        提示 = "#Y/你使用了超级金柳露，召唤兽的成长突破了上限"
      else
        提示 = "#Y/你使用了超级金柳露，召唤兽的初值与成长已经达到了最大值"
      end
      刷新召唤兽基础属性(宝宝)
      使用成功 = true
    end
  elseif 道具.名称 == "凝精聚气丸" or 道具.名称 == "超级凝精聚气丸" or 道具.名称 == "测试凝精聚气丸" then
    if type(宝宝.内丹) ~= "table" or #宝宝.内丹 == 0 then
      return {
        {序号 = 7, 内容 = "#Y/您的召唤兽没有内丹！"}
      }
    end
    local 可培养目标 = {}
    for i = 1, #宝宝.内丹 do
      local 内丹 = 宝宝.内丹[i]
      if type(内丹) == "table" then
        local 内丹转生 = tonumber(内丹.转生 or 0) or 0
        local 宝宝转生 = tonumber(宝宝.转生 or 0) or 0
        if 宝宝.点化 == nil then
          if 内丹转生 < 宝宝转生 or ((tonumber(内丹.等级 or 0) or 0) < (tonumber(宝宝.等级 or 0) or 0) and 内丹转生 == 宝宝转生) then
            可培养目标[#可培养目标 + 1] = i
          end
        else
          if 内丹.点化 == nil or (tonumber(内丹.等级 or 0) or 0) < (tonumber(宝宝.等级 or 0) or 0) then
            可培养目标[#可培养目标 + 1] = i
          end
        end
      end
    end
    if #可培养目标 == 0 then
      return {
        {序号 = 7, 内容 = "#Y/内丹等级不能超过召唤兽等级"}
      }
    end
    local 经验值 = 8888888
    if 道具.名称 == "超级凝精聚气丸" then
      经验值 = 88888888
    elseif 道具.名称 == "测试凝精聚气丸" then
      经验值 = 1000000000
    end
    local 提示列表 = {}
    for i = 1, #可培养目标 do
      local 目标编号 = 可培养目标[i]
      local 成功, 提升次数, 内丹 = 添加召唤兽内丹经验(宝宝, 目标编号, 经验值)
      if 成功 and type(内丹) == "table" then
        local 文本 = "#Y/" .. tostring(宝宝.名称 or "召唤兽") .. "的" .. tostring(内丹.技能 or "内丹") .. "内丹获得#R/" .. tostring(经验值) .. "#Y/点经验"
        if 提升次数 > 0 then
          文本 = 文本 .. "，提升了#R/" .. tostring(提升次数) .. "#Y/级。"
        end
        提示列表[#提示列表 + 1] = 文本
      end
    end
    if #提示列表 == 0 then
      return {
        {序号 = 7, 内容 = "#Y/内丹等级不能超过召唤兽等级"}
      }
    end
    提示 = table.concat(提示列表, "\n")
    使用成功 = true
  elseif 道具.名称 == "召唤兽内丹" then
    local 内丹数据 = type(道具.参数) == "table" and 深拷贝数据(道具.参数) or nil
    if type(内丹数据) ~= "table" or 内丹数据.技能 == nil then
      return {
        {序号 = 7, 内容 = "#Y/当前内丹数据异常，单机里先不处理。"}
      }
    end
    宝宝.内丹 = type(宝宝.内丹) == "table" and 宝宝.内丹 or {}
    if #宝宝.内丹 >= 3 then
      return {
        {序号 = 7, 内容 = "#Y/召唤兽只可以学习三个内丹技能"}
      }
    elseif (tonumber(宝宝.转生 or 0) or 0) == 0 and #宝宝.内丹 >= 1 then
      return {
        {序号 = 7, 内容 = "#Y/未转生的召唤兽只可以学习一个内丹技能"}
      }
    elseif (tonumber(宝宝.转生 or 0) or 0) == 1 and #宝宝.内丹 >= 2 then
      return {
        {序号 = 7, 内容 = "#Y/1转的召唤兽只可以学习两个内丹技能"}
      }
    elseif (tonumber(宝宝.转生 or 0) or 0) == 2 and #宝宝.内丹 >= 3 then
      return {
        {序号 = 7, 内容 = "#Y/召唤兽只可以学习三个内丹技能"}
      }
    elseif (tonumber(内丹数据.转生 or 0) or 0) > (tonumber(宝宝.转生 or 0) or 0) then
      return {
        {序号 = 7, 内容 = "#Y/不可以服用超过自身转生的内丹"}
      }
    end
    for i = 1, #宝宝.内丹 do
      if type(宝宝.内丹[i]) == "table" and 宝宝.内丹[i].技能 == 内丹数据.技能 then
        return {
          {序号 = 7, 内容 = "#Y/你已经拥有改内丹技能了！"}
        }
      end
    end
    内丹数据.经验 = tonumber(内丹数据.经验 or 0) or 0
    内丹数据.等级 = tonumber(内丹数据.等级 or 1) or 1
    内丹数据.转生 = tonumber(内丹数据.转生 or 0) or 0
    内丹数据.最大经验 = 取召唤兽内丹经验需求(内丹数据.等级, 内丹数据.点化, 内丹数据.最大经验)
    宝宝.内丹[#宝宝.内丹 + 1] = 内丹数据
    刷新召唤兽基础属性(宝宝)
    宝宝.气血 = 宝宝.最大气血 or 宝宝.气血
    宝宝.魔法 = 宝宝.最大魔法 or 宝宝.魔法
    提示 = "#G/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/已经成功的学习了#R/" .. tostring(内丹数据.技能)
    使用成功 = true
  else
    local 后段回包 = 召唤兽道具后段(self, {
      角色 = 角色,
      当前账号 = 当前账号,
      格子 = 格子,
      宝宝编号 = 宝宝编号,
      宝宝 = 宝宝,
      道具 = 道具,
      宝宝列表 = 宝宝列表,
      提示 = 提示,
      使用成功 = 使用成功,
      认证码 = 认证码
    })
    if 后段回包 ~= nil then
      return 后段回包
    end
    local 道具名称 = type(道具) == "table" and tostring(道具.名称 or "未知道具") or "未知道具"
    return {
      {序号 = 7, 内容 = "#Y/" .. 道具名称 .. " 的召唤兽道具逻辑当前还没接入完整处理。"}
    }
  end

  if not 使用成功 then
    return {}
  end
  宝宝列表[宝宝编号] = 宝宝
  角色.宝宝列表 = 宝宝列表
  self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 7, 内容 = 提示},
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


