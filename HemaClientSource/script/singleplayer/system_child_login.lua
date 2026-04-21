return function(本地系统服务, 共享)
  local 同步孩子参战数据 = 共享.同步孩子参战数据
  local 计算孩子评价 = 共享.计算孩子评价
  local 取参战孩子编号 = 共享.取参战孩子编号
  local 取孩子职业属性上限 = 共享.取孩子职业属性上限
  local 统计孩子已满属性数 = 共享.统计孩子已满属性数
  local 查找可消耗道具格子 = 共享.查找可消耗道具格子
  local 创建默认积分组 = 共享.创建默认积分组
  local 生成购买道具数据 = 共享.生成购买道具数据
  local 确保商店数据 = 共享.确保商店数据
  local 确保兑换数据 = 共享.确保兑换数据
  local 生成追踪回包 = 共享.生成追踪回包
  local 取单机任务内容 = 共享.取单机任务内容
  local 生成单机变身卡道具 = 共享.生成单机变身卡道具
  local 计算卡册空位 = 共享.计算卡册空位
  local 构造单机卡片数据 = 共享.构造单机卡片数据
  local 确保变身卡数据 = 共享.确保变身卡数据
  local 取卡片基础模型 = 共享.取卡片基础模型
  local 深拷贝数据 = 共享.深拷贝数据
  local 清理当前变身状态 = 共享.清理当前变身状态
  local 解析账号串 = 共享.解析账号串
  local 解析创建角色串 = 共享.解析创建角色串
  local 确保单机扩展数据 = 共享.确保单机扩展数据

  local function 生成物品唯一标识()
    return tostring(os.time() or 0) .. "_" .. tostring(math.random(100000, 9999999))
  end

  local function 补全物品唯一标识(道具)
    if type(道具) ~= "table" or 道具.名称 == nil then
      return false
    end
    local 标识 = tostring(道具.uuid or 道具.识别码 or "")
    if 标识 == "" then
      标识 = 生成物品唯一标识()
    end
    local 已修改 = false
    if tostring(道具.uuid or "") ~= 标识 then
      道具.uuid = 标识
      已修改 = true
    end
    if tostring(道具.识别码 or "") ~= 标识 then
      道具.识别码 = 标识
      已修改 = true
    end
    return 已修改
  end

  local function 回填包裹唯一标识(道具列表)
    if type(道具列表) ~= "table" then
      return false
    end
    local 已修改 = false
    for i = 1, 144 do
      if 补全物品唯一标识(道具列表[i]) then
        已修改 = true
      end
    end
    return 已修改
  end

  local function 回填装备唯一标识(装备表)
    if type(装备表) ~= "table" then
      return false
    end
    local 已修改 = false
    for _, 装备 in pairs(装备表) do
      if 补全物品唯一标识(装备) then
        已修改 = true
      end
    end
    return 已修改
  end

  local function 回填仓库唯一标识(仓库)
    if type(仓库) ~= "table" then
      return false
    end
    local 已修改 = false
    for i = 1, #仓库 do
      if type(仓库[i]) == "table" then
        for j = 1, 144 do
          if 补全物品唯一标识(仓库[i][j]) then
            已修改 = true
          end
        end
      end
    end
    return 已修改
  end

  local function 去重同uuid道具列表(道具列表, 已占用)
    if type(道具列表) ~= "table" then
      return false
    end
    local 已见 = {}
    if type(已占用) == "table" then
      for _, 项 in pairs(已占用) do
        local 标识 = tostring(type(项) == "table" and (项.uuid or 项.识别码) or "")
        if 标识 ~= "" then
          已见[标识] = true
        end
      end
    end
    local 已修改 = false
    for i = 1, 144 do
      local 道具 = 道具列表[i]
      local 标识 = tostring(type(道具) == "table" and (道具.uuid or 道具.识别码) or "")
      if 标识 ~= "" then
        if 已见[标识] then
          道具列表[i] = nil
          已修改 = true
        else
          已见[标识] = true
        end
      end
    end
    return 已修改
  end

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

  local function 补全装备实例字段(道具)
    if type(道具) ~= "table" or 道具.名称 == nil then
      return 道具
    end
    补全物品唯一标识(道具)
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

    道具.介绍 = 道具.介绍 or 数据[1]
    道具.总类 = 道具.总类 or 数据[2]
    道具.分类 = 分类
    道具.子类 = 道具.子类 or 数据[4]
    道具.等级 = 等级
    if 道具.级别限制 == nil then
      道具.级别限制 = 等级
    end
    if 道具.角色限制 == nil and type(数据[7]) == "table" then
      道具.角色限制 = 深拷贝表(数据[7])
    end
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
    if 道具.特技 == nil and (是否神兵 or 是否仙器) then
      道具.特技 = {}
    end
    return 道具
  end

  local function 取装备属性组(道具)
    local 列表 = {}
    local 来源 = {"基础属性", "附加属性", "炼化属性", "炼器属性", "套装属性"}
    for i = 1, #来源 do
      local 键 = 来源[i]
      if type(道具[键]) == "table" then
        for n = 1, #道具[键] do
          if type(道具[键][n]) == "table" then
            列表[#列表 + 1] = 道具[键][n]
          end
        end
      end
    end
    return 列表
  end

  local 装备属性别名映射 = {
    基础攻击 = "伤害",
    加成攻击 = "附加攻击",
    基础防御 = "防御",
    加成防御 = "防御值",
    基础气血 = "气血",
    加成气血 = "附加气血",
    基础魔法 = "魔法",
    加成魔法 = "附加魔法",
    基础速度 = "速度",
    加成速度 = "附加速度",
    基础灵力 = "灵力",
    加成灵力 = "灵力",
    基础命中 = "命中",
    加成命中 = "命中"
  }

  local function 累计装备属性(汇总, 类型, 数值)
    if type(汇总) ~= "table" or 类型 == nil then
      return
    end
    local 别名 = 装备属性别名映射[类型]
    if 别名 ~= nil then
      if 汇总[别名] == nil then
        汇总[别名] = 0
      end
      汇总[别名] = 汇总[别名] + 数值
    end
    if 汇总[类型] == nil then
      汇总[类型] = 0
    end
    汇总[类型] = 汇总[类型] + 数值
  end

  local function 重新计算登录装备属性(角色)
    if type(角色) ~= "table" then
      return
    end
    角色.装备属性 = 角色.装备属性 or {}
    角色.装备三围 = 角色.装备三围 or {根骨 = 0, 灵性 = 0, 力量 = 0, 敏捷 = 0}
    local 汇总 = {
      气血 = 0, 魔法 = 0, 命中 = 0, 伤害 = 0, 防御 = 0, 速度 = 0, 躲避 = 0, 灵力 = 0,
      体质 = 0, 魔力 = 0, 力量 = 0, 耐力 = 0, 敏捷 = 0, 根骨 = 0, 灵性 = 0, 附加气血 = 0, 附加魔法 = 0,
      附加攻击 = 0, 附加速度 = 0, 防御值 = 0
    }
    if type(角色.装备) == "table" then
      for _, 装备 in pairs(角色.装备) do
        if type(装备) == "table" then
          local 属性组 = 取装备属性组(装备)
          for i = 1, #属性组 do
            local 属性 = 属性组[i]
            local 类型 = 属性.类型
            local 数值 = tonumber(属性.数值 or 0) or 0
            if 类型 ~= nil then
              if 类型 == "根骨" then
                汇总.根骨 = 汇总.根骨 + 数值
                汇总.体质 = 汇总.体质 + 数值
              elseif 类型 == "灵性" then
                汇总.灵性 = 汇总.灵性 + 数值
                汇总.魔力 = 汇总.魔力 + 数值
              end
              累计装备属性(汇总, 类型, 数值)
            end
          end
        end
      end
    end
    for k, v in pairs(汇总) do
      角色.装备属性[k] = v
    end
    角色.装备三围.根骨 = 汇总.根骨 or 0
    角色.装备三围.灵性 = 汇总.灵性 or 0
    角色.装备三围.力量 = 汇总.力量 or 0
    角色.装备三围.敏捷 = 汇总.敏捷 or 0
    local 基础伤害 = 角色.单机基础伤害 or 20
    local 基础防御 = 角色.单机基础防御 or 10
    local 基础速度 = 角色.单机基础速度 or 10
    local 基础命中 = 角色.单机基础命中 or 5
    local 基础灵力 = 角色.单机基础灵力 or 10
    local 基础最大气血 = 角色.单机基础最大气血 or 100
    local 基础最大魔法 = 角色.单机基础最大魔法 or 100
    角色.伤害 = 基础伤害 + (汇总.伤害 or 0) + (汇总.附加攻击 or 0) + math.floor((汇总.力量 or 0) * 0.35)
    角色.防御 = 基础防御 + (汇总.防御 or 0) + (汇总.防御值 or 0)
    角色.速度 = 基础速度 + (汇总.速度 or 0) + (汇总.附加速度 or 0) + math.floor((汇总.敏捷 or 0) * 0.25)
    角色.命中 = 基础命中 + (汇总.命中 or 0)
    角色.灵力 = 基础灵力 + (汇总.灵力 or 0) + math.floor((汇总.灵性 or 0) * 0.3)
    角色.最大气血 = 基础最大气血 + (汇总.气血 or 0) + (汇总.附加气血 or 0) + math.floor((汇总.根骨 or 0) * 3)
    角色.最大魔法 = 基础最大魔法 + (汇总.魔法 or 0) + (汇总.附加魔法 or 0) + math.floor((汇总.灵性 or 0) * 3)
  end

  local function 回填包裹耐久(道具列表)
    if type(道具列表) ~= "table" then
      return false
    end
    local 已修改 = false
    for i, 道具 in pairs(道具列表) do
      if type(道具) == "table" then
        local 原耐久 = tonumber(道具.耐久 or 0) or 0
        local 原等级 = tonumber(道具.等级 or 0) or 0
        local 原基础条数 = type(道具.基础属性) == "table" and #道具.基础属性 or 0
        local 原属性要求 = type(道具.属性要求) == "table"
        local 原等级要求 = type(道具.等级要求) == "table"
        local 原神兵 = 道具.神兵 == true
        local 原仙器 = 道具.仙器 == true
        补全装备实例字段(道具)
        if 原耐久 ~= (tonumber(道具.耐久 or 0) or 0)
          or 原等级 ~= (tonumber(道具.等级 or 0) or 0)
          or 原基础条数 ~= (type(道具.基础属性) == "table" and #道具.基础属性 or 0)
          or not 原属性要求 and type(道具.属性要求) == "table"
          or not 原等级要求 and type(道具.等级要求) == "table"
          or 原神兵 ~= (道具.神兵 == true)
          or 原仙器 ~= (道具.仙器 == true) then
          已修改 = true
        end
      end
    end
    return 已修改
  end

  local 人物拜师技能表 = {
    ["方寸山"] = {"催眠咒", "瞌睡咒", "离魂咒", "迷魂醉", "百日眠"},
    ["化生寺"] = {"妙手回春", "泽披天下", "绝境逢生", "救死扶伤", "金刚护体"},
    ["大唐官府"] = {"横扫千军", "后发制人", "安神诀", "破釜沉舟", "反间之计"},
    ["魔王寨"] = {"三昧真火", "烈火骄阳", "九阴纯火", "飞火术", "火云术"},
    ["五庄观"] = {"日月乾坤", "烟雨剑法", "生命之泉", "乾坤袖", "天地同寿"},
    ["普陀山"] = {"杨柳甘露", "紧箍咒", "普渡众生", "灵动九天", "莲华妙法"},
    ["女儿村"] = {"红袖添香", "莲步轻舞", "楚楚可怜", "魔神护体", "含情脉脉"}
  }

  local function 构造人物师门技能组(门派)
    local 技能名称组 = 人物拜师技能表[门派]
    if type(技能名称组) ~= "table" then
      return nil
    end
    local 技能组 = {{}, {}, {}}
    for i = 1, #技能名称组 do
      local 分组 = math.floor((i - 1) / 5) + 1
      local 位置 = ((i - 1) % 5) + 1
      技能组[分组][位置] = {
        名称 = 技能名称组[i],
        学会 = i == 1,
        熟练度 = i == 1 and 120 or 0,
        熟练度上限 = 1200
      }
    end
    return 技能组
  end

  local function 规范人物技能组(门派, 技能组)
    local 模板 = 构造人物师门技能组(门派)
    if 模板 == nil then
      return nil
    end
    if type(技能组) ~= "table" then
      return 模板
    end
    for 分组 = 1, #模板 do
      if type(技能组[分组]) == "table" then
        for 位置 = 1, #模板[分组] do
          local 旧条目 = 技能组[分组][位置]
          if type(旧条目) == "table" then
            if type(旧条目.名称) ~= "string" or 旧条目.名称 == "" then
              旧条目.名称 = 模板[分组][位置].名称
            end
            if 旧条目.熟练度上限 == nil then
              旧条目.熟练度上限 = 1200
            end
            if 旧条目.学会 == nil then
              旧条目.学会 = false
            end
            if 旧条目.熟练度 == nil then
              旧条目.熟练度 = 0
            end
            模板[分组][位置] = 旧条目
          end
        end
      end
    end
    return 模板
  end

  local 单机可用登录地图 = {
    [1208] = {编号 = 1208, x = 34 * 20, y = 11 * 20},
    [1209] = {编号 = 1209, x = 23 * 20, y = 18 * 20},
    [1210] = {编号 = 1210, x = 16 * 20, y = 18 * 20},
    [1211] = {编号 = 1211, x = 26 * 20, y = 19 * 20}
  }

  local function 规范登录地图数据(角色数据)
    if type(角色数据) ~= "table" then
      return false
    end
    local 地图数据 = type(角色数据.地图数据) == "table" and 角色数据.地图数据 or {}
    local 地图编号 = tonumber(地图数据.编号 or 0) or 0
    local 默认落点 = 单机可用登录地图[1208]
    local 目标地图 = 单机可用登录地图[地图编号] or 默认落点
    local 已修复 = 单机可用登录地图[地图编号] == nil
    地图数据.编号 = 目标地图.编号
    地图数据.x = tonumber(地图数据.x or 0) or 0
    地图数据.y = tonumber(地图数据.y or 0) or 0
    if 地图数据.x <= 0 or 地图数据.y <= 0 then
      地图数据.x = 目标地图.x
      地图数据.y = 目标地图.y
      已修复 = true
    end
    角色数据.地图数据 = 地图数据
    角色数据.角色坐标 = type(角色数据.角色坐标) == "table" and 角色数据.角色坐标 or {}
    角色数据.角色坐标.x = 地图数据.x
    角色数据.角色坐标.y = 地图数据.y
    return 已修复
  end

  local function 取人物师门技能组索引(门派, 技能名称)
    local 技能名称组 = 人物拜师技能表[门派]
    if type(技能名称组) ~= "table" then
      return nil, nil
    end
    for i = 1, #技能名称组 do
      if 技能名称组[i] == 技能名称 then
        local 分组 = math.floor((i - 1) / 5) + 1
        local 位置 = ((i - 1) % 5) + 1
        return 分组, 位置
      end
    end
    return nil, nil
  end

  local function 取人物师门技能前置索引(门派, 技能名称)
    local 分组, 位置 = 取人物师门技能组索引(门派, 技能名称)
    if 分组 == nil or 位置 == nil then
      return nil
    end
    local 全序号 = (分组 - 1) * 5 + 位置
    if 全序号 <= 1 then
      return nil
    end
    local 前序号 = 全序号 - 1
    local 前分组 = math.floor((前序号 - 1) / 5) + 1
    local 前位置 = ((前序号 - 1) % 5) + 1
    return 前分组, 前位置
  end

  local function 取人物师门技能学习要求(门派, 技能名称)
    local 技能名称组 = 人物拜师技能表[门派]
    if type(技能名称组) ~= "table" then
      return nil
    end
    local 等级基础表 = {
      ["方寸山"] = {8, 28, 48, 68, 88},
      ["化生寺"] = {10, 30, 50, 70, 90},
      ["大唐官府"] = {10, 30, 50, 70, 90},
      ["魔王寨"] = {10, 35, 55, 75, 95},
      ["五庄观"] = {12, 32, 52, 72, 92},
      ["普陀山"] = {10, 30, 50, 70, 90},
      ["女儿村"] = {12, 32, 52, 72, 92}
    }
    local 银子基础表 = {
      ["方寸山"] = {1200, 2400, 3600, 5200, 7200},
      ["化生寺"] = {1200, 2600, 4000, 5600, 7600},
      ["大唐官府"] = {1200, 2600, 4000, 5600, 7600},
      ["魔王寨"] = {1500, 3000, 4500, 6500, 8500},
      ["五庄观"] = {1500, 2800, 4200, 6000, 8000},
      ["普陀山"] = {1300, 2700, 4100, 5900, 7900},
      ["女儿村"] = {1400, 2900, 4400, 6200, 8200}
    }
    for i = 1, #技能名称组 do
      if 技能名称组[i] == 技能名称 then
        local 等级表 = 等级基础表[门派] or {}
        local 银子表 = 银子基础表[门派] or {}
        local 等级要求 = tonumber(等级表[i] or (10 + (i - 1) * 20)) or 1
        local 银子消耗 = tonumber(银子表[i] or (1000 + i * 1500)) or 1000
        return {
          等级要求 = 等级要求,
          银子消耗 = 银子消耗
        }
      end
    end
    return nil
  end

  function 本地系统服务:处理打开孩子()
    local 角色 = self:取当前角色()
    if type(角色) ~= "table" then
      return {}
    end
    self:保存当前角色数据(角色)
    return {
      {序号 = 167, 内容 = 角色.孩子列表}
    }
  end

  function 本地系统服务:处理孩子参战(内容)
    local 角色 = self:取当前角色()
    local 编号 = type(内容) == "table" and tonumber(内容.序列 or 0) or 0
    if type(角色) ~= "table" or 编号 <= 0 or 角色.孩子列表[编号] == nil then
      return {{序号 = 7, 内容 = "#Y/未找到要参战的孩子。"}}
    end
    for i = 1, #角色.孩子列表 do
      角色.孩子列表[i].参战 = nil
    end
    角色.孩子列表[编号].参战 = true
    同步孩子参战数据(角色)
    self:保存当前角色数据(角色)
    return {
      {序号 = 168, 内容 = 角色.孩子列表},
      {序号 = 170, 内容 = true}
    }
  end

  function 本地系统服务:处理孩子休息(内容)
    local 角色 = self:取当前角色()
    local 编号 = type(内容) == "table" and tonumber(内容.序列 or 0) or 0
    if type(角色) ~= "table" or 编号 <= 0 or 角色.孩子列表[编号] == nil then
      return {{序号 = 7, 内容 = "#Y/未找到要休息的孩子。"}}
    end
    角色.孩子列表[编号].参战 = nil
    同步孩子参战数据(角色)
    self:保存当前角色数据(角色)
    return {
      {序号 = 168, 内容 = 角色.孩子列表},
      {序号 = 170, 内容 = true}
    }
  end

  function 本地系统服务:处理孩子改名(内容)
    local 角色 = self:取当前角色()
    local 编号 = type(内容) == "table" and tonumber(内容.序列 or 0) or 0
    local 名称 = type(内容) == "table" and tostring(内容.名称 or "") or ""
    if type(角色) ~= "table" or 编号 <= 0 or 角色.孩子列表[编号] == nil then
      return {{序号 = 7, 内容 = "#Y/未找到要改名的孩子。"}}
    elseif 名称 == "" then
      return {{序号 = 7, 内容 = "#Y/请输入孩子的新名字。"}}
    end
    角色.孩子列表[编号].名称 = 名称
    同步孩子参战数据(角色)
    self:保存当前角色数据(角色)
    return {
      {序号 = 169, 内容 = {编号 = 编号, 数据 = 角色.孩子列表[编号]}},
      {序号 = 170, 内容 = true},
      {序号 = 7, 内容 = "#Y/孩子改名成功。"}
    }
  end

  function 本地系统服务:处理孩子拜师(内容)
    local 角色 = self:取当前角色()
    local 职业 = type(内容) == "table" and tostring(内容.职业 or "") or tostring(内容 or "")
    if type(角色) ~= "table" then
      return {}
    elseif 职业 == "" then
      return {{序号 = 7, 内容 = "#Y/请先选择一种孩子职业。"}}
    end
    local 编号 = 0
    for i = 1, #(角色.孩子列表 or {}) do
      if type(角色.孩子列表[i]) == "table" and 角色.孩子列表[i].参战 ~= nil then
        编号 = i
        break
      end
    end
    if 编号 <= 0 or type(角色.孩子列表[编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/请先将要拜师的孩子设置为参战状态。"}}
    end
    local 孩子 = 角色.孩子列表[编号]
    if 孩子.性别 == "男" and 职业 == "剑舞" then
      return {{序号 = 7, 内容 = "#Y/该职业只有女孩才能学习呢"}}
    elseif 孩子.性别 == "女" and 职业 == "兵法" then
      return {{序号 = 7, 内容 = "#Y/该职业只有男孩才能学习呢"}}
    elseif type(孩子.职业) == "string" and 孩子.职业 ~= "" then
      if 孩子.职业 == 职业 then
        return {{序号 = 7, 内容 = "#Y/该孩子已经加入这个职业了。"}}
      end
      return {{序号 = 7, 内容 = "#Y/该孩子已经加入过其他职业了。"}}
    end
    孩子.职业 = 职业
    计算孩子评价(孩子)
    角色.孩子列表[编号] = 孩子
    同步孩子参战数据(角色)
    self:保存当前角色数据(角色)
    return {
      {序号 = 168, 内容 = 角色.孩子列表},
      {序号 = 169, 内容 = {编号 = 编号, 数据 = 孩子}},
      {序号 = 170, 内容 = true},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/加入职业成功！当前职业为#R/" .. 职业}
    }
  end

  function 本地系统服务:处理孩子修炼(内容)
    local 角色 = self:取当前角色()
    local 属性 = type(内容) == "table" and tostring(内容.属性 or "") or ""
    local 消耗物品 = type(内容) == "table" and tostring(内容.消耗物品 or "") or ""
    local 职业 = type(内容) == "table" and tostring(内容.职业 or "") or ""
    if type(角色) ~= "table" then
      return {}
    elseif 属性 == "" or 消耗物品 == "" or 职业 == "" then
      return {{序号 = 7, 内容 = "#Y/孩子修炼参数无效。"}}
    end
    local 当前账号 = self.状态:取账号()
    local 编号 = 取参战孩子编号(角色)
    if 编号 <= 0 or type(角色.孩子列表[编号]) ~= "table" then
      return {{序号 = 7, 内容 = "#Y/请先将要修炼的孩子设置为参战状态。"}}
    end
    local 孩子 = 角色.孩子列表[编号]
    if 孩子.职业 == nil then
      return {{序号 = 7, 内容 = "#Y/请先带孩子加入一种职业。"}}
    elseif 孩子.职业 ~= 职业 then
      return {{序号 = 7, 内容 = "#Y/当前参战孩子并不属于这个师门。"}}
    end
    孩子.阶段 = tonumber(孩子.阶段 or 2) or 2
    孩子.物品 = type(孩子.物品) == "table" and 孩子.物品 or {}
    孩子.物品.修炼 = tonumber(孩子.物品.修炼 or 0) or 0
    孩子.物品.引导 = tonumber(孩子.物品.引导 or 0) or 0
    if 孩子.阶段 == 1 then
      return {{序号 = 7, 内容 = "#Y/儿童期再来吧！"}}
    elseif 孩子.阶段 == 2 and 孩子.物品.修炼 >= 300 then
      return {{序号 = 7, 内容 = "#Y/已经达到修炼次数上限！无法修炼"}}
    elseif 孩子.阶段 == 3 and 孩子.物品.修炼 >= 420 then
      return {{序号 = 7, 内容 = "#Y/已经达到修炼次数上限！无法修炼"}}
    elseif 孩子.阶段 == 4 and 孩子.物品.修炼 >= 168 then
      return {{序号 = 7, 内容 = "#Y/已经达到修炼次数上限！无法修炼"}}
    end
    local 上限 = 取孩子职业属性上限(孩子.职业, 属性)
    if 上限 == nil then
      return {{序号 = 7, 内容 = "#Y/当前修炼属性无效。"}}
    end
    self.存档:保存角色(当前账号, 角色)
    return {
      {序号 = 7, 内容 = "#Y/孩子修炼成功。"},
      {序号 = 10, 内容 = 角色}
    }
  end

  function 本地系统服务:处理人物拜师(内容)
    local 角色 = self:取当前角色()
    local 门派 = type(内容) == "table" and tostring(内容.门派 or "") or tostring(内容 or "")
    if type(角色) ~= "table" then
      return {}
    elseif 门派 == "" then
      return {{序号 = 7, 内容 = "#Y/请先选择一个门派。"}}
    end
    local 当前门派 = tostring(角色.门派 or "无门派")
    if 当前门派 ~= "无门派" and 当前门派 ~= "" and 当前门派 ~= 门派 then
      return {{序号 = 7, 内容 = "#Y/当前单机版本暂不支持更换人物门派。"}}
    end
    local 技能组 = 规范人物技能组(门派, 角色.人物技能)
    if 技能组 == nil then
      return {{序号 = 7, 内容 = "#Y/当前门派还没有接入人物师门技能。"}}
    end
    角色.门派 = 门派
    角色.人物技能 = 技能组
    self.存档:保存角色(self.状态:取账号(), 角色)
    return {
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/人物拜师成功，当前门派为#R/" .. 门派}
    }
  end

  function 本地系统服务:处理人物学法术(内容)
    local 角色 = self:取当前角色()
    local 门派 = type(内容) == "table" and tostring(内容.门派 or "") or tostring(内容 or "")
    local 技能名称 = type(内容) == "table" and tostring(内容.技能 or "") or ""
    if type(角色) ~= "table" then
      return {}
    elseif 门派 == "" then
      return {{序号 = 7, 内容 = "#Y/请先选择要学习的门派法术。"}}
    end
    if tostring(角色.门派 or "无门派") ~= 门派 then
      return {{序号 = 7, 内容 = "#Y/请先拜入对应门派，再学习师门法术。"}}
    end
    local 技能组 = 规范人物技能组(门派, 角色.人物技能)
    if 技能组 == nil then
      return {{序号 = 7, 内容 = "#Y/当前门派还没有接入人物师门法术。"}}
    end
    if 技能名称 ~= "" then
      local 分组, 位置 = 取人物师门技能组索引(门派, 技能名称)
      if 分组 == nil or 位置 == nil then
        return {{序号 = 7, 内容 = "#Y/当前门派没有这门师门法术。"}}
      end
      local 学习要求 = 取人物师门技能学习要求(门派, 技能名称)
      local 当前等级 = tonumber(角色.等级 or 0) or 0
      if type(学习要求) ~= "table" then
        return {{序号 = 7, 内容 = "#Y/当前门派没有这门师门法术。"}}
      elseif 当前等级 < tonumber(学习要求.等级要求 or 0) then
        return {{序号 = 7, 内容 = "#Y/人物等级不足，学习#R/" .. 技能名称 .. "#Y/需要#R/" .. tostring(学习要求.等级要求 or 0) .. "#Y/级。"}}
      end
      local 当前银子 = tonumber(角色.银子 or 0) or 0
      if 当前银子 < tonumber(学习要求.银子消耗 or 0) then
        return {{序号 = 7, 内容 = "#Y/银子不足，学习#R/" .. 技能名称 .. "#Y/需要#R/" .. tostring(学习要求.银子消耗 or 0) .. "#Y/两。"}}
      end
      local 当前条目 = 技能组[分组][位置]
      if type(当前条目) ~= "table" then
        return {{序号 = 7, 内容 = "#Y/当前师门技能数据异常。"}}
      end
      local 前分组, 前位置 = 取人物师门技能前置索引(门派, 技能名称)
      if 前分组 ~= nil and 前位置 ~= nil then
        local 前条目 = type(技能组[前分组]) == "table" and 技能组[前分组][前位置] or nil
        if type(前条目) ~= "table" or 前条目.学会 ~= true then
          return {{序号 = 7, 内容 = "#Y/请先学会上一门师门法术，再学习#R/" .. 技能名称 .. "#Y/。"}}
        end
      end
      if 当前条目.学会 == true then
        return {{序号 = 7, 内容 = "#Y/这门师门法术你已经学会了。"}}
      end
      角色.银子 = 当前银子 - 学习要求.银子消耗
      当前条目.学会 = true
      当前条目.熟练度 = math.min(当前条目.熟练度上限 or 1200, math.max(120, tonumber(当前条目.熟练度 or 0) or 0))
      技能组[分组][位置] = 当前条目
    end
    角色.人物技能 = 技能组
    self.存档:保存角色(self.状态:取账号(), 角色)
    return {
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = 技能名称 ~= "" and ("#Y/师门法术已学会：#R/" .. 技能名称) or "#Y/师门法术已更新。"}
    }
  end

  function 本地系统服务:处理注册账号(内容)
    local 请求 = 解析注册串(内容)
    local 成功, 结果 = self.存档:创建账号(请求.账号, 请求.密码, 请求)
    if not 成功 then
      return {
        {序号 = 7, 内容 = "#Y/" .. (结果 or "注册失败")}
      }
    end
    self.状态:设置账号(请求.账号)
    return {
      {序号 = 7, 内容 = "#Y/账号注册成功！！！"},
      {序号 = 73, 内容 = {}}
    }
  end

  function 本地系统服务:处理登录(序号, 内容)
    local 请求 = 解析账号串(内容)
    local 成功, 提示 = self.存档:校验账号(请求.账号, 请求.密码)
    if not 成功 then
      return {
        {序号 = 7, 内容 = 提示}
      }
    end
    self.状态:清理角色上下文()
    self.状态:设置账号(请求.账号)
    系统参数.账号 = 请求.账号
    系统参数.密码 = 请求.密码
    系统参数.选中玩家id = nil
    local 回包 = {}
    local 初始化提示 = self.存档.弹出初始化提示 and self.存档:弹出初始化提示() or nil
    if 初始化提示 ~= nil and 初始化提示 ~= "" then
      回包[#回包 + 1] = {序号 = 7, 内容 = 初始化提示}
    end
    回包[#回包 + 1] = {序号 = 4, 内容 = self.存档:取角色列表(请求.账号)}
    return 回包
  end

  function 本地系统服务:处理校验角色名称(内容)
    local 角色 = self:取当前角色()
    local 名称 = type(内容) == "table" and tostring(内容.名称 or "") or ""
    if type(角色) ~= "table" then
      return {}
    end
    名称 = 名称:gsub("^%s+", ""):gsub("%s+$", "")
    local 重复 = false
    if 名称 == "" or 名称:find("#", 1, true) ~= nil then
      重复 = true
    else
      local 当前账号 = self.状态:取账号()
      重复 = 检查单机角色名是否重复(self.存档, 当前账号, 角色.数字id, 名称)
    end
    return {
      {序号 = 888, 内容 = {重复 = 重复}}
    }
  end

  function 本地系统服务:处理修改角色名称(内容)
    local 角色 = self:取当前角色()
    local 名称 = type(内容) == "table" and tostring(内容.名称 or "") or ""
    if type(角色) ~= "table" then
      return {}
    end
    local 当前账号 = self.状态:取账号()
    名称 = 名称:gsub("^%s+", ""):gsub("%s+$", "")
    if 名称 == "" then
      return {{序号 = 7, 内容 = "#Y/请输入正常的新昵称"}}
    elseif 名称:find("#", 1, true) ~= nil then
      return {{序号 = 7, 内容 = "#Y/名称不能含有特殊符号。"}}
    elseif 检查单机角色名是否重复(self.存档, 当前账号, 角色.数字id, 名称) then
      return {{序号 = 7, 内容 = "#Y/该名称已经被使用！"}}
    end
    local 格子 = 查找可消耗道具格子(self.存档, 当前账号, 角色.数字id, "改名卡")
    if 格子 <= 0 then
      return {{序号 = 7, 内容 = "#Y/改名需要改名卡！"}}
    end
    self.存档:扣减道具(当前账号, 角色.数字id, 格子, 1)
    角色.以前名称 = 角色.名称
    角色.名称 = 名称
    self:保存当前角色数据(角色)
    local 回包 = {
      {序号 = 7, 内容 = "#Y/改名成功！"},
      {序号 = 10, 内容 = 角色},
      {序号 = 153, 内容 = {}}
    }
    local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
    local 包裹 = {银子 = 角色.银子 or 0, 师贡 = 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 道具 = {}, 限制 = {}}
    for i = 1, 144 do
      包裹.道具[i] = 道具列表[i]
    end
    回包[#回包 + 1] = {序号 = 3501, 内容 = 包裹}
    回包[#回包 + 1] = {序号 = 3502, 内容 = {道具 = 包裹.道具}}
    return 回包
  end

  function 本地系统服务:处理申请创建角色()
    local 当前账号 = self.状态:取账号()
    local 账号 = (type(当前账号) == "string" and 当前账号 ~= "" and 当前账号)
      or (type(系统参数.账号) == "string" and 系统参数.账号 ~= "" and 系统参数.账号)
    if type(账号) ~= "string" or 账号 == "" then
      return {
        {序号 = 7, 内容 = "#Y/请先登录账号"}
      }
    end
    local 列表 = self.存档:取角色列表(账号)
    if #列表 >= 6 then
      return {
        {序号 = 7, 内容 = "#Y/您无法再创建更多的角色了"}
      }
    end
    return {
      {序号 = 3, 内容 = {}}
    }
  end

  function 本地系统服务:处理创建角色(内容)
    local 当前账号 = self.状态:取账号()
    local 账号 = (type(当前账号) == "string" and 当前账号 ~= "" and 当前账号)
      or (type(系统参数.账号) == "string" and 系统参数.账号 ~= "" and 系统参数.账号)
    if type(账号) ~= "string" or 账号 == "" then
      return {
        {序号 = 7, 内容 = "#Y/请先登录账号"}
      }
    end
    local 请求 = 解析创建角色串(内容)
    if 请求.名称 == nil or 请求.名称 == "" then
      return {
        {序号 = 7, 内容 = "#Y/请先输入角色名称"}
      }
    end
    local 现有列表 = self.存档:取角色列表(账号)
    if #现有列表 >= 6 then
      return {
        {序号 = 7, 内容 = "#Y/您无法再创建更多的角色了"}
      }
    end
    local 角色数据 = self:创建默认角色(账号, 请求)
    self.存档:创建角色(账号, 角色数据)
    系统参数.选中玩家id = 角色数据.数字id
    return {
      {序号 = 4, 内容 = self.存档:取角色列表(账号)}
    }
  end

  function 本地系统服务:处理进入游戏(内容)
    local 当前账号 = self.状态:取账号()
    local 账号 = (type(当前账号) == "string" and 当前账号 ~= "" and 当前账号)
      or (type(系统参数.账号) == "string" and 系统参数.账号 ~= "" and 系统参数.账号)
    local 角色ID = tonumber(内容)
      or (type(内容) == "table" and tonumber(内容.id or 内容.数字id or 内容.角色ID or 内容.ID))
      or tonumber(系统参数.选中玩家id)
    if type(账号) ~= "string" or 账号 == "" or 角色ID == nil then
      return {
        {序号 = 7, 内容 = "#Y/角色读取失败"}
      }
    end
    local 角色数据 = self.存档:读取角色(账号, 角色ID)
    if 角色数据 == nil then
      return {
        {序号 = 7, 内容 = "#Y/没有找到该角色"}
      }
    end
    if type(确保单机扩展数据) == "function" then
      确保单机扩展数据(角色数据)
    end
    if type(角色数据.门派) == "string" and 角色数据.门派 ~= "" and 角色数据.门派 ~= "无门派" then
      角色数据.人物技能 = 规范人物技能组(角色数据.门派, 角色数据.人物技能)
    end
    local 角色地图已修复 = 规范登录地图数据(角色数据)
    local 角色装备已修复 = false
    if type(角色数据.装备) == "table" then
      角色装备已修复 = 回填装备唯一标识(角色数据.装备) or 角色装备已修复
    end
    重新计算登录装备属性(角色数据)
    self.状态:清理角色上下文()
    self.状态:设置角色(角色数据)
    local 道具列表 = self.存档:读取道具(账号, 角色ID) or {}
    local 包裹已修复 = 回填包裹耐久(道具列表)
    包裹已修复 = 回填包裹唯一标识(道具列表) or 包裹已修复
    包裹已修复 = 去重同uuid道具列表(道具列表, 角色数据.装备) or 包裹已修复
    local 仓库已修复 = false
    if type(角色数据.道具仓库) == "table" then
      仓库已修复 = 回填仓库唯一标识(角色数据.道具仓库)
    end
    self.状态:设置当前道具数据(道具列表)
    if 包裹已修复 or 角色装备已修复 or 仓库已修复 then
      self.存档:保存道具(账号, 角色ID, 道具列表)
    end
    self.存档:保存角色(账号, 角色数据)
    if (包裹已修复 or 角色装备已修复 or 仓库已修复 or 角色地图已修复) and type(self.存档.强制刷新) == "function" then
      self.存档:强制刷新()
    end
    local 任务数据 = 取单机任务内容(角色数据)
    local 回包 = {
      {序号 = 4.9, 内容 = {id = 角色ID}},
      {序号 = 5, 内容 = 角色数据},
      {序号 = 1004, 内容 = {}},
      {序号 = 40, 内容 = 任务数据}
    }
    local 追踪回包 = 生成追踪回包(角色数据)
    for i = 1, #追踪回包 do
      回包[#回包 + 1] = 追踪回包[i]
    end
    系统参数.选中玩家id = 角色ID
    return 回包
  end
end
