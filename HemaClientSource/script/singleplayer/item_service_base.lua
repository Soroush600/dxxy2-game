return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 写入当前道具缓存 = 共享.写入当前道具缓存
  local 取出售价格 = 共享.取出售价格
  local 执行穿戴事务 = 共享.执行穿戴事务
  local 执行卸下事务 = 共享.执行卸下事务
  local 更新武器数据 = 共享.更新武器数据
  local 重新计算单机装备属性 = 共享.重新计算单机装备属性
  local 生成任务刷新回包 = 共享.生成任务刷新回包 or 共享.任务刷新回包

  local function 深拷贝表(数据)
    if type(数据) ~= "table" then
      return 数据
    end
    local 已拷贝 = {}

    local function 递归拷贝(源)
      if type(源) ~= "table" then
        return 源
      end
      if 已拷贝[源] ~= nil then
        return 已拷贝[源]
      end
      local 副本 = {}
      已拷贝[源] = 副本
      for k, v in pairs(源) do
        副本[递归拷贝(k)] = 递归拷贝(v)
      end
      return setmetatable(副本, getmetatable(源))
    end

    return 递归拷贝(数据)
  end

  local function 补全道具唯一标识(道具)
    if type(道具) ~= "table" or 道具.名称 == nil then
      return 道具
    end
    local 标识 = tostring(道具.uuid or 道具.识别码 or "")
    if 标识 == "" then
      标识 = tostring(os.time() or 0) .. "_" .. tostring(math.random(100000, 9999999))
    end
    道具.uuid = 标识
    道具.识别码 = 标识
    return 道具
  end

  local function 取装备名称哈希(名称)
    local 文本 = tostring(名称 or "")
    local 哈希 = 0
    for i = 1, #文本 do
      哈希 = (哈希 * 131 + 文本:byte(i)) % 2147483647
    end
    return 哈希
  end

  local function 生成默认基础属性(名称, 分类, 等级, 阶数, 是否仙器, 是否神兵)
    local 当前分类 = tonumber(分类 or 0) or 0
    local 当前等级 = math.max(1, tonumber(等级 or 阶数 or 1) or 1)
    local 哈希 = 取装备名称哈希(名称)
    local function 取数值(倍率, 偏移)
      return math.max(1, math.floor(当前等级 * 倍率 + (哈希 % 偏移)))
    end

    if 当前分类 == 3 then
      local 攻击倍率 = 是否仙器 and 180 or (是否神兵 and 120 or 80)
      local 附加倍率 = 是否仙器 and 120 or (是否神兵 and 80 or 50)
      return {
        {类型 = "基础攻击", 数值 = 取数值(攻击倍率, 97)},
        {类型 = "命中", 数值 = 取数值(math.max(8, math.floor(攻击倍率 * 0.12)), 31)},
        {类型 = "附加攻击", 数值 = 取数值(附加倍率, 73)}
      }
    elseif 当前分类 == 2 then
      local 系数 = 是否仙器 and 4 or 2
      return {
        {类型 = "敏捷", 数值 = 取数值(系数, 9)},
        {类型 = "抗混乱", 数值 = 取数值(系数, 7)},
        {类型 = "抗封印", 数值 = 取数值(系数, 5)}
      }
    elseif 当前分类 == 4 then
      local 系数 = 是否仙器 and 4 or 2
      return {
        {类型 = "抗昏睡", 数值 = 取数值(系数, 9)},
        {类型 = "抗混乱", 数值 = 取数值(系数, 7)},
        {类型 = "抗火", 数值 = 取数值(系数, 5)}
      }
    elseif 当前分类 == 6 then
      local 系数 = 是否仙器 and 22 or (是否神兵 and 16 or 12)
      return {
        {类型 = "速度", 数值 = 取数值(系数, 41)},
        {类型 = "附加速度", 数值 = 取数值(math.max(1, math.floor(系数 * 0.6)), 29)},
        {类型 = "敏捷", 数值 = 取数值(math.max(2, math.floor(系数 * 0.2)), 11)}
      }
    elseif 当前分类 == 8 then
      local 系数 = 是否仙器 and 280 or (是否神兵 and 200 or 160)
      return {
        {类型 = "附加气血", 数值 = 取数值(系数, 211)},
        {类型 = "附加魔法", 数值 = 取数值(系数, 173)},
        {类型 = "速度", 数值 = 取数值(math.max(8, math.floor(系数 * 0.04)), 23)}
      }
    end

    local 系数 = 是否仙器 and 260 or (是否神兵 and 180 or 120)
    return {
      {类型 = "气血", 数值 = 取数值(系数, 199)},
      {类型 = "魔法", 数值 = 取数值(math.max(60, math.floor(系数 * 0.7)), 157)}
    }
  end

  local function 佩饰分类使用性别要求(分类)
    分类 = tonumber(分类 or 0) or 0
    return 分类 == 1 or 分类 == 7
  end

  local function 生成佩饰等级要求(等级)
    local 当前等级 = math.max(1, tonumber(等级 or 1) or 1)
    return {转 = math.max(0, math.floor((当前等级 - 1) / 3)), 等级 = math.max(0, 当前等级 * 15)}
  end

  local function 原型为未知占位数据(数据)
    return type(数据) ~= "table"
      or tonumber(数据[2] or 0) ~= 2
      or tonumber(数据[3] or 0) <= 0
      or (type(数据[1]) == "string" and 数据[1]:find("未知物品", 1, true) ~= nil)
  end

  local function 取本地佩饰护符兜底资源(名称, 分类, 类型)
    if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
      return nil
    end
    local 指定名称 = {
      ["九幽摄魂"] = "花旦面具",
      ["凤舞流纱"] = "蓝鸳披风",
      ["九曜护符"] = "护身符精华"
    }
    local 兜底名称 = 指定名称[tostring(名称 or "")]
    分类 = tonumber(分类 or 0) or 0
    if 兜底名称 == nil then
      if tostring(类型 or "") == "护符" or 分类 == 11 or 分类 == 12 or 分类 == 14 then
        兜底名称 = "护身符精华"
      elseif 分类 == 1 then
        兜底名称 = "蓝鸳披风"
      elseif 分类 == 5 then
        兜底名称 = "黄琅如意"
      elseif 分类 == 7 then
        兜底名称 = "花旦面具"
      elseif 分类 == 9 then
        兜底名称 = "黑木戒指"
      elseif 分类 == 10 then
        兜底名称 = "辟寒犀带"
      end
    end
    if 兜底名称 == nil then
      return nil
    end
    local 数据 = 引擎.取大话物品(兜底名称)
    if 原型为未知占位数据(数据) then
      return nil
    end
    return {资源 = 数据[11], 小模型资源 = 数据[12], 大模型资源 = 数据[13]}
  end

  local function 取神兵仙器名称性别要求(道具)
    if type(道具) ~= "table" then
      return nil
    end
    local 名称 = tostring(道具.名称 or "")
    local 分类 = tonumber(道具.分类 or 0) or 0
    if 分类 == 2 then
      if 名称 == "邀月" or 名称 == "凤翅瑶仙簪" then
        return 0
      elseif 名称 == "幻羽" or 名称 == "紫金七星冠" then
        return 1
      end
    elseif 分类 == 4 then
      if 名称 == "舞雪" or 名称 == "五彩宝莲衣" then
        return 0
      elseif 名称 == "轩辕" or 名称 == "锁子黄金甲" then
        return 1
      end
    end
    return nil
  end

  local function 同步装备原型性别要求(道具, 数据, 分类)
    if type(道具) ~= "table" then
      return
    end
    local 名称性别 = 取神兵仙器名称性别要求(道具)
    if (道具.佩饰 == true and not 佩饰分类使用性别要求(分类)) or 道具.护符 == true then
      道具.性别 = nil
      道具.性别要求 = nil
    elseif 名称性别 ~= nil then
      道具.性别 = 名称性别
      道具.性别要求 = 名称性别
    elseif 数据[8] ~= nil then
      道具.性别 = 数据[8]
      道具.性别要求 = 数据[8]
    end
  end

  local function 补全道具原型字段(道具)
    if type(道具) ~= "table" or 道具.名称 == nil then
      return 道具
    end
    补全道具唯一标识(道具)
    if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
      return 道具
    end
    local 数据 = 引擎.取大话物品(道具.名称)
    if type(数据) ~= "table" then
      return 道具
    end
    local 等级 = tonumber(道具.等级 or 数据[6] or 数据[5] or 0) or 0
    local 分类 = tonumber(道具.分类 or 数据[3] or 0) or 0
    local 阶数 = tonumber(道具.阶数 or 0) or 0
    local 是否仙器 = 道具.仙器 == true or 等级 >= 18
    local 是否神兵 = 道具.神兵 == true or (not 是否仙器 and 等级 >= 17)

    if 道具.总类 == nil then 道具.总类 = 数据[2] end
    道具.分类 = 分类
    if 道具.子类 == nil then 道具.子类 = 数据[4] end
    道具.等级 = 等级
    if 道具.级别限制 == nil then 道具.级别限制 = 等级 end
    if 道具.角色限制 == nil and type(数据[7]) == "table" then 道具.角色限制 = 深拷贝表(数据[7]) end
    if 道具.属性要求 == nil then
      if type(数据[9]) == "table" then
        道具.属性要求 = 深拷贝表(数据[9])
      else
        道具.属性要求 = {类型 = "力量", 数值 = 0}
      end
    end
    if 道具.拥有人 == nil then
      道具.拥有人 = ""
    end
    if 道具.ph == nil then
      道具.ph = ""
    end
    if 道具.佩饰 == true then
      道具.等级要求 = 生成佩饰等级要求(等级)
    elseif 道具.等级要求 == nil then
      if type(数据[10]) == "table" then
        道具.等级要求 = 深拷贝表(数据[10])
      else
        道具.等级要求 = {等级 = 0, 转 = 0}
      end
    end
    同步装备原型性别要求(道具, 数据, 分类)
    local 原型未知 = 原型为未知占位数据(数据)
    if 数据[11] ~= nil then 道具.资源 = 数据[11] end
    if 数据[12] ~= nil then 道具.小模型资源 = 数据[12] end
    if 数据[13] ~= nil then 道具.大模型资源 = 数据[13] end
    if (道具.佩饰 == true or 道具.护符 == true) and (原型未知 or 道具.资源 == nil or 道具.小模型资源 == nil or 道具.大模型资源 == nil) then
      local 兜底资源 = 取本地佩饰护符兜底资源(道具.名称, 分类, 道具.护符 == true and "护符" or "配饰")
      if type(兜底资源) == "table" then
        道具.资源 = 兜底资源.资源
        道具.小模型资源 = 兜底资源.小模型资源
        道具.大模型资源 = 兜底资源.大模型资源
      end
    end
    if 数据[14] ~= nil and 道具.可叠加 == nil then 道具.可叠加 = 数据[14] end
    if type(道具.基础属性) ~= "table" or #道具.基础属性 == 0 then
      if 是否仙器 then
        道具.基础属性 = 生成默认基础属性(道具.名称, 分类, 等级, 阶数, true, false)
      elseif 是否神兵 then
        道具.基础属性 = 生成默认基础属性(道具.名称, 分类, 等级, 阶数, false, true)
      end
    end
    if 道具.耐久 == nil then
      if 等级 == 18 and 阶数 > 0 then
        道具.耐久 = 阶数 * 1000
      elseif 等级 > 0 then
        道具.耐久 = 等级 * 100
      end
    end
    if 是否神兵 then
      道具.神兵 = true
      if 道具.灵气 == nil then
        道具.灵气 = 300
      end
    end
    if 是否仙器 then
      道具.仙器 = true
    end
    return 道具
  end

  local function 安全更新武器数据(角色)
    if type(更新武器数据) == "function" then
      更新武器数据(角色)
      return
    end
    local 武器 = type(角色) == "table" and type(角色.装备) == "table" and 角色.装备[3] or nil
    if type(武器) ~= "table" then
      角色.武器数据 = {名称 = "", 类型 = nil, 子类 = 0, 级别限制 = 0, 光效 = nil}
      return
    end
    角色.武器数据 = {
      名称 = 武器.名称 or "",
      类型 = 武器.种类 or 武器.类型,
      子类 = 武器.子类 or 0,
      级别限制 = 武器.级别限制 or 武器.等级 or 0,
      光效 = 武器.光效
    }
  end

  local function 安全重算装备属性(角色)
    if type(重新计算单机装备属性) == "function" then
      重新计算单机装备属性(角色)
    end
  end

  local function 保存角色与道具提交(self, 当前账号, 角色, 道具列表)
    if type(self) ~= "table" or type(self.存档) ~= "table" then
      return
    end
    if type(self.存档.保存角色与道具) == "function" then
      self.存档:保存角色与道具(当前账号, 角色, 道具列表)
      return
    end
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    self.存档:保存角色(当前账号, 角色)
  end

  function 本地道具服务:处理交换道具(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子1 = type(内容) == "table" and (tonumber(内容.格子1 or 0) or 0) or 0
    local 格子2 = type(内容) == "table" and (tonumber(内容.格子2 or 0) or 0) or 0
    if 格子1 <= 0 or 格子2 <= 0 then
      return {}
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 道具1 = 道具列表[格子1]
    local 道具2 = 道具列表[格子2]
    if type(道具1) ~= "table" or type(道具2) ~= "table" then
      return self:处理刷新道具()
    end
    道具列表[格子1], 道具列表[格子2] = 道具2, 道具1
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    写入当前道具缓存(self, 道具列表)
    return self:处理刷新道具()
  end

  function 本地道具服务:处理丢弃道具(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子 = 0
    if type(内容) == "table" then
      格子 = tonumber(内容.物品 or 内容.编号 or 内容.id) or 0
    end
    if 格子 <= 0 then
      return {}
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 道具 = 道具列表[格子]
    if type(道具) ~= "table" or 道具.名称 == nil then
      return self:处理刷新道具()
    end
    self.存档:删除道具(当前账号, 角色.数字id, 格子)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/你丢弃了#R/" .. 道具.名称 .. "#Y/。"}
    }
    local 包裹回包 = self:处理刷新道具(道具列表)
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理穿戴装备(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子 = 0
    if type(内容) == "table" then
      格子 = tonumber(内容.道具 or 内容.编号 or 内容.id) or 0
    end
    if 格子 <= 0 then
      return {}
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 道具 = 道具列表[格子]
    if type(道具) ~= "table" or 道具.名称 == nil then
      return self:处理刷新道具()
    end
    道具 = 补全道具原型字段(道具)
    补全道具唯一标识(道具)
    道具列表[格子] = 道具
    角色.装备 = type(角色.装备) == "table" and 角色.装备 or {}
    local 成功, 结果 = 执行穿戴事务(角色, 道具列表, 角色.装备, 格子)
    if not 成功 then
      return {
        {序号 = 7, 内容 = 结果}
      }
    end
    local 部位 = 结果.部位
    local 穿戴道具 = 结果.道具 or 道具
    安全更新武器数据(角色)
    安全重算装备属性(角色)
    local 任务阶段已变化 = false
    if 角色.单机任务 ~= nil and 角色.单机任务.阶段 == 10 then
      角色.单机任务.阶段 = 11
      任务阶段已变化 = true
    end
    self.状态:设置角色(角色)
    保存角色与道具提交(self, 当前账号, 角色, 道具列表)
    写入当前道具缓存(self, 道具列表)
    if type(self.存档.强制刷新) == "function" then
      self.存档:强制刷新()
    end
    local 回包 = {
      {序号 = 3503, 内容 = 角色.装备},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/你穿戴了#R/" .. 穿戴道具.名称 .. "#Y/。"}
    }
    if 部位 == 3 then
      回包[#回包 + 1] = {序号 = 3504, 内容 = {}}
    end
    local 包裹回包 = self:处理刷新道具(道具列表)
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    if 任务阶段已变化 then
      local 任务回包 = 生成任务刷新回包(角色)
      for i = 1, #任务回包 do
        回包[#回包 + 1] = 任务回包[i]
      end
    end
    return 回包
  end

  function 本地道具服务:处理卸下装备(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 部位 = 0
    if type(内容) == "table" then
      部位 = tonumber(内容.道具 or 内容.编号 or 内容.id) or 0
    end
    if 部位 <= 0 then
      return {}
    end
    角色.装备 = type(角色.装备) == "table" and 角色.装备 or {}
    local 装备 = 角色.装备[部位]
    if type(装备) ~= "table" or 装备.名称 == nil then
      return {}
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    补全道具唯一标识(装备)
    角色.装备[部位] = 装备
    local 成功, 结果 = 执行卸下事务(道具列表, 角色.装备, 部位)
    if not 成功 then
      return {
        {序号 = 7, 内容 = 结果}
      }
    end
    装备 = 结果.道具 or 装备
    安全更新武器数据(角色)
    安全重算装备属性(角色)
    self.状态:设置角色(角色)
    保存角色与道具提交(self, 当前账号, 角色, 道具列表)
    写入当前道具缓存(self, 道具列表)
    if type(self.存档.强制刷新) == "function" then
      self.存档:强制刷新()
    end
    local 回包 = {
      {序号 = 3503, 内容 = 角色.装备},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/你卸下了#R/" .. 装备.名称 .. "#Y/。"}
    }
    if 部位 == 3 then
      回包[#回包 + 1] = {序号 = 3505, 内容 = {}}
    end
    local 包裹回包 = self:处理刷新道具(道具列表)
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end

  function 本地道具服务:处理出售道具(内容)
    local 角色 = self.状态:取角色()
    local 当前账号 = self.状态:取账号()
    local 格子 = 0
    if type(内容) == "table" then
      格子 = tonumber(内容.道具 or 内容.格子 or 内容.编号 or 内容.id) or 0
    end
    if 格子 <= 0 then
      return {}
    end
    local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
    local 道具 = 道具列表[格子]
    if type(道具) ~= "table" or 道具.名称 == nil then
      return self:处理刷新道具()
    end
    if 道具.专用 or 道具.不可交易 then
      return {
        {序号 = 7, 内容 = "#Y/该物品为专用道具，无法出售。"}
      }
    end
    local 获得银子 = 取出售价格(道具)
    if 获得银子 <= 0 then
      return {
        {序号 = 7, 内容 = "#Y/这件物品当前不能出售。"}
      }
    end
    self.存档:删除道具(当前账号, 角色.数字id, 格子)
    角色.银子 = (角色.银子 or 0) + 获得银子
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/出售#R/" .. 道具.名称 .. "#Y/成功，获得了#R/" .. tostring(获得银子) .. "#Y/两银子。"},
      {序号 = 10, 内容 = 角色}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
end
