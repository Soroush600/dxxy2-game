local 本地系统服务 = class()
local 本地系统服务作坊 = require("script/singleplayer/system_workshop")
local 本地系统服务坐骑 = require("script/singleplayer/system_mount")
local 本地系统服务孩子登录 = require("script/singleplayer/system_child_login")
local 本地系统服务变身卡商店 = require("script/singleplayer/system_card_shop")
local 本地系统服务状态聊天 = require("script/singleplayer/system_status_chat")
local 本地系统服务帮派入口 = require("script/singleplayer/system_guild_entry")
local 本地系统服务好友入口 = require("script/singleplayer/system_friend_entry")
local 本地系统服务日常入口 = require("script/singleplayer/system_daily_entry")
local 本地系统服务界面入口 = require("script/singleplayer/system_ui_entry")
local 本地系统服务召唤仓库 = require("script/singleplayer/system_summon_storage")
local 本地系统服务社交入口 = require("script/singleplayer/system_social_entry")
local 本地系统服务活动入口 = require("script/singleplayer/system_activity_entry")
local 本地系统服务商城入口 = require("script/singleplayer/system_shop_entry")
local 本地系统服务日历宝箱 = require("script/singleplayer/system_calendar_chest")
local 本地系统服务分发 = require("script/singleplayer/system_service_dispatch")
local 角色召唤默认 = require("script/singleplayer/role_summon_defaults")
local 取单机任务内容
local 模型映射 = {
  ["逍遥生"] = {种族 = "人", 性别 = "男"},
  ["剑侠客"] = {种族 = "人", 性别 = "男"},
  ["猛壮士"] = {种族 = "人", 性别 = "男"},
  ["俏千金"] = {种族 = "人", 性别 = "女"},
  ["飞燕女"] = {种族 = "人", 性别 = "女"},
  ["英女侠"] = {种族 = "人", 性别 = "女"},
  ["巨魔王"] = {种族 = "魔", 性别 = "男"},
  ["夺命妖"] = {种族 = "魔", 性别 = "男"},
  ["虎头怪"] = {种族 = "魔", 性别 = "男"},
  ["狐美人"] = {种族 = "魔", 性别 = "女"},
  ["骨精灵"] = {种族 = "魔", 性别 = "女"},
  ["小蛮妖"] = {种族 = "魔", 性别 = "女"},
  ["神天兵"] = {种族 = "仙", 性别 = "男"},
  ["龙战将"] = {种族 = "仙", 性别 = "男"},
  ["智圣仙"] = {种族 = "仙", 性别 = "男"},
  ["舞天姬"] = {种族 = "仙", 性别 = "女"},
  ["精灵仙"] = {种族 = "仙", 性别 = "女"},
  ["玄剑娥"] = {种族 = "仙", 性别 = "女"},
  ["猎魂引"] = {种族 = "鬼", 性别 = "男"},
  ["无涯子"] = {种族 = "鬼", 性别 = "男"},
  ["祭剑魂"] = {种族 = "鬼", 性别 = "男"},
  ["夜溪灵"] = {种族 = "鬼", 性别 = "女"},
  ["幽梦影"] = {种族 = "鬼", 性别 = "女"},
  ["墨衣行"] = {种族 = "鬼", 性别 = "女"}
}

local function 纯文本分割(内容, 分隔符)
  local 结果 = {}
  local 文本 = tostring(内容 or "")
  local 标记 = tostring(分隔符 or "")
  if 标记 == "" then
    结果[1] = 文本
    return 结果
  end
  local 起点 = 1
  while true do
    local 开始位置, 结束位置 = string.find(文本, 标记, 起点, true)
    if 开始位置 == nil then
      结果[#结果 + 1] = 文本:sub(起点)
      break
    end
    结果[#结果 + 1] = 文本:sub(起点, 开始位置 - 1)
    起点 = 结束位置 + 1
  end
  return 结果
end

local function 清洗账号字段(文本)
  local 值 = tostring(文本 or "")
  值 = 值:gsub("^%s+", ""):gsub("%s+$", "")
  if fgc ~= nil and fgc ~= "" then
    local 标记 = tostring(fgc)
    while 值:sub(1, #标记) == 标记 do
      值 = 值:sub(#标记 + 1)
    end
    while 值:sub(-#标记) == 标记 do
      值 = 值:sub(1, #值 - #标记)
    end
  end
  值 = 值:gsub("^[@%+]+", ""):gsub("[@%+]+$", "")
  return 值
end

local function 解析账号串(内容)
  local 数据 = 纯文本分割(内容 or "", fgc)
  return {
    版本 = 数据[1],
    账号 = 清洗账号字段(数据[2] or ""),
    密码 = 清洗账号字段(数据[3] or ""),
    硬盘 = 清洗账号字段(数据[4] or "")
  }
end

local function 解析注册串(内容)
  local 数据 = 纯文本分割(内容 or "", fgc)
  return {
    版本 = 数据[1],
    账号 = 清洗账号字段(数据[2] or ""),
    密码 = 清洗账号字段(数据[3] or ""),
    硬盘 = 清洗账号字段(数据[4] or ""),
    代理标签 = 清洗账号字段(数据[5] or ""),
    qq = 清洗账号字段(数据[6] or ""),
    安全 = 清洗账号字段(数据[7] or "0")
  }
end

local function 解析创建角色串(内容)
  local 数据 = 分割文本(内容 or "", fgf)
  return {
    模型 = 数据[1],
    名称 = 数据[2],
    染色ID = tonumber(数据[3]) or 0
  }
end

local function 确保商店数据()
  if 商店数据 == nil then
    local 成功, 返回值 = pcall(require, "script/game_data_center/商店数据库")
    if not 成功 then
      成功, 返回值 = pcall(require, "script/game_data_center/shop_database")
    end
    if 商店数据 == nil and type(返回值) == "table" then
      商店数据 = 返回值
    end
  end
  return 商店数据
end

local function 确保兑换数据()
  if 兑换数据库 == nil then
    pcall(require, "script/game_data_center/兑换数据库")
  end
  return 兑换数据库
end

local function 生成购买道具数据(条目, 数量)
  if 条目 == nil or 条目.名称 == nil then
    return nil
  end
  local 道具 = {
    名称 = 条目.名称,
    总类 = 条目.总类,
    分类 = 条目.分类,
    子类 = 条目.子类,
    等级 = 条目.等级,
    级别限制 = 条目.等级,
    价格 = 条目.价格,
    可叠加 = 条目.可叠加 == true,
    数量 = 数量 or 1
  }
  local 扩展字段 = {"种类", "光效", "角色限制", "等级要求", "属性要求", "基础属性", "附加属性", "炼化属性", "炼器属性", "套装属性", "性别", "左右", "耐久", "拥有人", "新手装备"}
  for i = 1, #扩展字段 do
    local 键 = 扩展字段[i]
    if 条目[键] ~= nil then
      道具[键] = 深拷贝数据(条目[键])
    end
  end
  if 道具.耐久 == nil then
    local 等级 = tonumber(道具.等级 or 道具.级别限制 or 0) or 0
    local 阶数 = tonumber(道具.阶数 or 0) or 0
    if 等级 == 18 and 阶数 > 0 then
      道具.耐久 = 阶数 * 1000
    elseif 等级 > 0 then
      道具.耐久 = 等级 * 100
    end
  end
  return 道具
end

local function 初始化单机任务(角色数据)
  if 角色数据.单机任务 == nil then
    角色数据.单机任务 = {阶段 = 1}
  elseif 角色数据.单机任务.阶段 == nil then
    角色数据.单机任务.阶段 = 1
  end
end

local function 确保单机好友数据(角色数据)
  if type(角色数据) ~= "table" then
    return nil
  end
  if type(角色数据.好友数据) ~= "table" then
    角色数据.好友数据 = {}
  end
  local 数据 = 角色数据.好友数据
  if type(数据.好友) ~= "table" then
    数据.好友 = {}
  end
  if type(数据.临时) ~= "table" then
    数据.临时 = {}
  end
  if type(数据.最近) ~= "table" then
    数据.最近 = {}
  end
  if type(数据.黑名单) ~= "table" then
    数据.黑名单 = {}
  end
  return 数据
end

local function 补全装备耐久(装备)
  if type(装备) ~= "table" then
    return
  end
  local 当前耐久 = tonumber(装备.耐久 or 0) or 0
  if 当前耐久 > 0 then
    return
  end
  local 等级 = tonumber(装备.等级 or 装备.级别限制 or 0) or 0
  local 阶数 = tonumber(装备.阶数 or 0) or 0
  if 等级 == 18 and 阶数 > 0 then
    装备.耐久 = 阶数 * 1000
  elseif 等级 > 0 then
    装备.耐久 = 等级 * 100
  end
end

local function 规范化装备耐久(角色数据)
  if type(角色数据) ~= "table" or type(角色数据.装备) ~= "table" then
    return
  end
  for _, 装备 in pairs(角色数据.装备) do
    补全装备耐久(装备)
  end
end

local function 深拷贝数据(数据)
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

local function 确保变身卡数据()
  if type(变身卡属性库) == "table" and type(变身卡名称表) == "table" then
    return true
  end
  local 路径组 = {
    "script/data_center/变身卡",
    "script/game_data_center/变身卡属性库"
  }
  for i = 1, #路径组 do
    local 成功 = pcall(require, 路径组[i])
    if 成功 and type(变身卡属性库) == "table" and type(变身卡名称表) == "table" then
      return true
    end
  end
  return false
end

local function 取卡片基础模型(名称)
  if type(名称) ~= "string" or 名称 == "" then
    return ""
  end
  local 模型 = 名称:gsub("属性卡$", ""):gsub("卡$", "")
  return 模型
end

local function 构造单机卡片数据(名称, 属性引索, 序号, 数量)
  if not 确保变身卡数据() then
    return nil
  end
  local 卡片名称 = 名称 or ""
  local 属性键 = 属性引索 or 卡片名称
  if type(属性键) ~= "string" or 属性键 == "" then
    属性键 = 卡片名称:gsub("属性卡$", "卡")
  end
  local 属性序号 = tonumber(序号 or 1) or 1
  local 属性组 = 变身卡属性库[属性键]
  if type(属性组) ~= "table" or type(属性组[属性序号]) ~= "table" then
    return nil
  end
  local 模型 = 取卡片基础模型(卡片名称)
  return {
    名称 = 卡片名称,
    模型 = 模型,
    数量 = tonumber(数量 or 1) or 1,
    序号 = 属性序号,
    属性引索 = 属性键,
    属性 = 深拷贝数据(属性组[属性序号])
  }
end

local function 创建默认卡册列表()
  local 默认卡片 = {
    构造单机卡片数据("飞鱼卡", "飞鱼卡", 1, 3),
    构造单机卡片数据("海龟卡", "海龟卡", 5, 2),
    构造单机卡片数据("蜘蛛属性卡", "蜘蛛卡", 2, 1)
  }
  local 列表 = {}
  for i = 1, #默认卡片 do
    if 默认卡片[i] ~= nil then
      列表[#列表 + 1] = 默认卡片[i]
    end
  end
  return 列表
end

local function 计算卡册空位(角色数据)
  local 上限 = 20
  if type(角色数据.卡册容量) == "number" and 角色数据.卡册容量 > 0 then
    上限 = 角色数据.卡册容量
  end
  local 已占用 = type(角色数据.卡册列表) == "table" and #角色数据.卡册列表 or 0
  local 空位 = 上限 - 已占用
  if 空位 < 0 then
    空位 = 0
  end
  return 空位, 上限
end

local function 生成单机变身卡道具(名称, 数量)
  if type(名称) ~= "string" or 名称 == "" then
    return nil
  end
  return {
    名称 = 名称,
    总类 = 1,
    分类 = 1,
    子类 = 0,
    可叠加 = true,
    数量 = tonumber(数量 or 1) or 1
  }
end

local function 取当前时辰序列()
  local 小时 = tonumber(os.date("%H")) or 0
  return math.floor(((小时 + 1) % 24) / 2) + 1
end

local function 构造变身卡追踪数据(角色数据)
  local 状态 = type(角色数据) == "table" and 角色数据.变身卡状态 or nil
  if type(状态) ~= "table" then
    return nil
  end
  local 起始 = tonumber(状态.起始时间 or 0) or 0
  local 结束 = tonumber(状态.结束时间 or 0) or 0
  if 起始 <= 0 or 结束 <= 起始 then
    return nil
  end
  local 名称 = 状态.名称 or "变身卡"
  return {"变身卡", 名称 .. "剩余时间:", 起始, 结束, true}
end

local function 构造摄妖香追踪数据(角色数据)
  local 状态 = type(角色数据) == "table" and 角色数据.摄妖香状态 or nil
  if type(状态) ~= "table" then
    return nil
  end
  local 起始 = tonumber(状态.起始时间 or 0) or 0
  local 结束 = tonumber(状态.结束时间 or 0) or 0
  if 起始 <= 0 or 结束 <= 起始 then
    return nil
  end
  return {"摄妖香", "摄妖香剩余时间:", 起始, 结束, false}
end

local function 构造六脉追踪数据(角色数据)
  local 状态 = type(角色数据) == "table" and 角色数据.六脉化神丸状态 or nil
  if type(状态) ~= "table" then
    return nil
  end
  local 气血 = tonumber(状态.气血 or 0) or 0
  local 魔法 = tonumber(状态.魔法 or 0) or 0
  if 气血 <= 0 and 魔法 <= 0 then
    return nil
  end
  return {"六脉化神丸", "六脉化神丸剩余气血:", 气血, 魔法, false}
end

local function 构造符文追踪数据(角色数据, 状态键, 追踪名称, 介绍文本)
  local 状态 = type(角色数据) == "table" and 角色数据[状态键] or nil
  if type(状态) ~= "table" then
    return nil
  end
  local 起始 = tonumber(状态.起始时间 or 0) or 0
  local 结束 = tonumber(状态.结束时间 or 0) or 0
  if 起始 <= 0 or 结束 <= 起始 then
    return nil
  end
  return {追踪名称, 介绍文本, 起始, 结束, false}
end

local function 构造一倍经验追踪数据(角色数据)
  local 状态 = type(角色数据) == "table" and 角色数据.一倍经验丹状态 or nil
  if type(状态) ~= "table" then
    return nil
  end
  local 起始 = tonumber(状态.起始时间 or 0) or 0
  local 结束 = tonumber(状态.结束时间 or 0) or 0
  if 起始 <= 0 or 结束 <= 起始 then
    return nil
  end
  return {"一倍经验丹", "#L你的一倍经验丹效果还可持续", 起始, 结束, true}
end

local function 构造双倍时间追踪数据(角色数据)
  local 状态 = type(角色数据) == "table" and 角色数据.双倍时间状态 or nil
  if type(状态) ~= "table" then
    return nil
  end
  local 起始 = tonumber(状态.起始时间 or 0) or 0
  local 结束 = tonumber(状态.结束时间 or 0) or 0
  if 起始 <= 0 or 结束 <= 起始 then
    return nil
  end
  return {"双倍时间", "#L你的双倍时间还可持续", 起始, 结束, true}
end

local function 清理当前变身状态(角色数据)
  if type(角色数据) ~= "table" then
    return false
  end
  if 角色数据.变身卡状态 == nil and 角色数据.变身数据 == nil and 角色数据.还童丹 == nil then
    return false
  end
  角色数据.变身卡状态 = nil
  角色数据.变身数据 = nil
  角色数据.还童丹 = nil
  return true
end

local function 清理过期变身状态(角色数据)
  if type(角色数据) ~= "table" or type(角色数据.变身卡状态) ~= "table" then
    return false
  end
  local 结束 = tonumber(角色数据.变身卡状态.结束时间 or 0) or 0
  if 结束 > os.time() then
    return false
  end
  return 清理当前变身状态(角色数据)
end

local function 清理过期摄妖香状态(角色数据)
  if type(角色数据) ~= "table" or type(角色数据.摄妖香状态) ~= "table" then
    return false
  end
  local 结束 = tonumber(角色数据.摄妖香状态.结束时间 or 0) or 0
  if 结束 > os.time() then
    return false
  end
  角色数据.摄妖香状态 = nil
  return true
end

local function 清理无效六脉状态(角色数据)
  if type(角色数据) ~= "table" or type(角色数据.六脉化神丸状态) ~= "table" then
    return false
  end
  local 气血 = tonumber(角色数据.六脉化神丸状态.气血 or 0) or 0
  local 魔法 = tonumber(角色数据.六脉化神丸状态.魔法 or 0) or 0
  if 气血 > 0 or 魔法 > 0 then
    return false
  end
  角色数据.六脉化神丸状态 = nil
  return true
end

local function 清理过期符文状态(角色数据, 状态键, 角色键)
  if type(角色数据) ~= "table" then
    return false
  end
  local 状态 = 角色数据[状态键]
  if type(状态) ~= "table" then
    return false
  end
  local 结束 = tonumber(状态.结束时间 or 0) or 0
  if 结束 > os.time() then
    return false
  end
  角色数据[状态键] = nil
  if 角色键 ~= nil then
    角色数据[角色键] = nil
  end
  return true
end

local function 清理过期一倍经验状态(角色数据)
  if type(角色数据) ~= "table" or type(角色数据.一倍经验丹状态) ~= "table" then
    return false
  end
  local 结束 = tonumber(角色数据.一倍经验丹状态.结束时间 or 0) or 0
  if 结束 > os.time() then
    return false
  end
  角色数据.一倍经验丹状态 = nil
  角色数据.一倍经验丹 = nil
  return true
end

local function 清理过期双倍时间状态(角色数据)
  if type(角色数据) ~= "table" or type(角色数据.双倍时间状态) ~= "table" then
    return false
  end
  local 结束 = tonumber(角色数据.双倍时间状态.结束时间 or 0) or 0
  if 结束 > os.time() then
    return false
  end
  角色数据.双倍时间状态 = nil
  return true
end

local function 取双倍时间分钟数(角色数据)
  if type(角色数据) ~= "table" or type(角色数据.双倍时间状态) ~= "table" then
    return 0
  end
  local 当前 = os.time()
  local 结束 = tonumber(角色数据.双倍时间状态.结束时间 or 0) or 0
  if 结束 <= 当前 then
    return 0
  end
  return math.max(1, math.ceil((结束 - 当前) / 60))
end

local function 规范双倍时间数据(角色数据)
  if type(角色数据) ~= "table" then
    return
  end
  if type(角色数据.双倍时间数据) ~= "table" then
    角色数据.双倍时间数据 = {可领 = 12, 冻结 = 0, 间隔 = os.time()}
  end
  local 数据 = 角色数据.双倍时间数据
  数据.可领 = tonumber(数据.可领 or 12) or 12
  数据.冻结 = tonumber(数据.冻结 or 0) or 0
  数据.间隔 = tonumber(数据.间隔 or 0) or 0
  if 数据.可领 < 0 then
    数据.可领 = 0
  elseif 数据.可领 > 12 then
    数据.可领 = 12
  end
  if 数据.冻结 < 0 then
    数据.冻结 = 0
  end
  local 今天 = os.date("%Y%m%d")
  local 上次 = 数据.间隔 > 0 and os.date("%Y%m%d", 数据.间隔) or ""
  if 上次 ~= 今天 then
    数据.可领 = 12
    数据.冻结 = 0
    数据.间隔 = os.time()
  elseif 数据.间隔 <= 0 then
    数据.间隔 = os.time()
  end
end

local function 生成追踪回包(角色数据)
  local 回包 = {
    {序号 = 47, 内容 = {}}
  }
  local _, 主线追踪 = 取单机任务内容(角色数据)
  if 主线追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 主线追踪}
  end
  local 变身追踪 = 构造变身卡追踪数据(角色数据)
  if 变身追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 变身追踪}
  end
  local 摄妖香追踪 = 构造摄妖香追踪数据(角色数据)
  if 摄妖香追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 摄妖香追踪}
  end
  local 六脉追踪 = 构造六脉追踪数据(角色数据)
  if 六脉追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 六脉追踪}
  end
  local 强法符文追踪 = 构造符文追踪数据(角色数据, "强法符文状态", "强法符文", "强法符文剩余时间:")
  if 强法符文追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 强法符文追踪}
  end
  local 抗性符文追踪 = 构造符文追踪数据(角色数据, "抗性符文状态", "抗性符文", "抗性符剩余时间:")
  if 抗性符文追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 抗性符文追踪}
  end
  local 增益符文追踪 = 构造符文追踪数据(角色数据, "增益符文状态", "增益符文", "增益符文剩余时间:")
  if 增益符文追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 增益符文追踪}
  end
  local 一倍经验追踪 = 构造一倍经验追踪数据(角色数据)
  if 一倍经验追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 一倍经验追踪}
  end
  local 双倍时间追踪 = 构造双倍时间追踪数据(角色数据)
  if 双倍时间追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 双倍时间追踪}
  end
  return 回包
end

local function 创建默认坐骑列表(角色数据)
  local 种族 = 角色数据.种族 or "人"
  return {
    {
      名称 = "小毛驴",
      模型 = "一坐骑",
      种族 = 种族,
      等级 = 1,
      当前体力 = 100,
      最大体力 = 100,
      灵性 = 6,
      初灵性 = 6,
      力量 = 18,
      初力量 = 18,
      根骨 = 6,
      初根骨 = 6,
      经验 = 0,
      认证码 = "mount_1",
      技能 = {}
    },
    {
      名称 = "枣红马",
      模型 = "二坐骑",
      种族 = 种族,
      等级 = 1,
      当前体力 = 100,
      最大体力 = 100,
      灵性 = 6,
      初灵性 = 6,
      力量 = 12,
      初力量 = 12,
      根骨 = 12,
      初根骨 = 12,
      经验 = 0,
      认证码 = "mount_2",
      技能 = {}
    },
    {
      名称 = "乌骓",
      模型 = "三坐骑",
      种族 = 种族,
      等级 = 1,
      当前体力 = 100,
      最大体力 = 100,
      灵性 = 18,
      初灵性 = 18,
      力量 = 6,
      初力量 = 6,
      根骨 = 6,
      初根骨 = 6,
      经验 = 0,
      认证码 = "mount_3",
      技能 = {}
    },
    {
      名称 = "踏雪",
      模型 = "四坐骑",
      种族 = 种族,
      等级 = 1,
      当前体力 = 100,
      最大体力 = 100,
      灵性 = 12,
      初灵性 = 12,
      力量 = 6,
      初力量 = 6,
      根骨 = 12,
      初根骨 = 12,
      经验 = 0,
      认证码 = "mount_4",
      技能 = {}
    },
    {
      名称 = "追云",
      模型 = "五坐骑",
      种族 = 种族,
      等级 = 1,
      当前体力 = 100,
      最大体力 = 100,
      灵性 = 6,
      初灵性 = 6,
      力量 = 6,
      初力量 = 6,
      根骨 = 18,
      初根骨 = 18,
      经验 = 0,
      认证码 = "mount_5",
      技能 = {}
    },
    {
      名称 = "凌霄",
      模型 = "六坐骑",
      种族 = 种族,
      等级 = 1,
      当前体力 = 100,
      最大体力 = 100,
      灵性 = 种族 == "仙" and 24 or (种族 == "人" and 6 or 0),
      初灵性 = 种族 == "仙" and 24 or (种族 == "人" and 6 or 0),
      力量 = (种族 == "魔" and 24) or ((种族 == "龙" or 种族 == "鬼") and 12 or 0),
      初力量 = (种族 == "魔" and 24) or ((种族 == "龙" or 种族 == "鬼") and 12 or 0),
      根骨 = (种族 == "人" and 24) or ((种族 == "龙" or 种族 == "鬼") and 18 or 6),
      初根骨 = (种族 == "人" and 24) or ((种族 == "龙" or 种族 == "鬼") and 18 or 6),
      经验 = 0,
      认证码 = "mount_6",
      技能 = {}
    }
  }
end

local function 创建默认孩子列表()
  return {
    {
      名称 = "小书童",
      性别 = "男",
      技能 = {"天资未启蒙", "陪伴成长", "尚未习得"},
      评价 = "平平无奇",
      气质 = 10,
      悟性 = 10,
      智力 = 10,
      耐力 = 10,
      内力 = 10,
      亲密 = 50,
      孝心 = 50,
      疲劳 = 0,
      阶段 = 2,
      状态 = "健康",
      装备数据 = {},
      装备属性 = {},
      参战 = true
    },
    {
      名称 = "小丫头",
      性别 = "女",
      技能 = {"天资未启蒙", "陪伴成长", "尚未习得"},
      评价 = "乖巧懂事",
      气质 = 12,
      悟性 = 11,
      智力 = 10,
      耐力 = 10,
      内力 = 10,
      亲密 = 45,
      孝心 = 55,
      疲劳 = 0,
      阶段 = 2,
      状态 = "健康",
      装备数据 = {},
      装备属性 = {}
    }
  }
end

local 作坊名称组 = {"步摇坊", "湛卢坊", "七巧坊", "生莲坊", "同心坊", "炼器坊"}
local 玉符品质组 = {"把玩", "贴身", "珍藏", "无价", "传世"}

local function 创建默认作坊数据()
  local 列表 = {}
  for i = 1, #作坊名称组 do
    列表[i] = {名称 = 作坊名称组[i], 等级 = 0, 段位 = 0, 熟练 = 0, 开关 = false}
  end
  return 列表
end

local function 创建默认作坊主数据()
  local 列表 = {}
  for i = 1, #作坊名称组 do
    列表[i] = {id = 0, 名称 = "", 等级 = 0, 段位 = 0, 熟练 = 0}
  end
  return 列表
end

local function 创建默认积分组()
  return {把玩 = 20, 贴身 = 5, 珍藏 = 0, 无价 = 0, 传世 = 0}
end

local function 创建默认玉符列表()
  if type(Q_套装属性库) ~= "table" then
    pcall(require, "script/game_data_center/套装数据库")
  end
  local 列表 = {}
  if type(Q_套装属性库) ~= "table" then
    return 列表
  end
  for 套装名, 数据 in pairs(Q_套装属性库) do
    if type(套装名) == "string" and type(数据) == "table" and type(数据.部位) == "table" then
      列表[套装名] = {}
      for i = 1, #数据.部位 do
        列表[套装名][数据.部位[i]] = {0, 0, 0, 0, 0}
      end
    end
  end
  return 列表
end

local function 取作坊升段限制(段位)
  local 段位值 = tonumber(段位 or 0) or 0
  if 段位值 <= 0 then
    return 8
  elseif 段位值 == 1 then
    return 24
  elseif 段位值 == 2 then
    return 40
  elseif 段位值 == 3 then
    return 56
  elseif 段位值 == 4 then
    return 72
  elseif 段位值 == 5 then
    return 88
  elseif 段位值 == 6 then
    return 104
  end
  return 999999
end

local function 构造作坊总管回包数据(角色数据)
  return 深拷贝数据(角色数据.作坊数据 or 创建默认作坊数据())
end

local function 构造作坊界面回包数据(角色数据)
  return {
    作坊 = 深拷贝数据(角色数据.作坊数据 or 创建默认作坊数据()),
    作坊主 = 深拷贝数据(角色数据.作坊主数据 or 创建默认作坊主数据())
  }
end

local function 同步孩子参战数据(角色数据)
  if type(角色数据) ~= "table" then
    return
  end
  角色数据.孩子技能 = nil
  角色数据.孩子参战数据 = nil
  if type(角色数据.孩子列表) ~= "table" then
    return
  end
  for i = 1, #角色数据.孩子列表 do
    local 孩子 = 角色数据.孩子列表[i]
    if type(孩子) == "table" and 孩子.参战 ~= nil then
      角色数据.孩子技能 = type(孩子.技能) == "table" and 深拷贝数据(孩子.技能) or {}
      角色数据.孩子参战数据 = {
        性别 = 孩子.性别,
        名称 = 孩子.名称,
        评价 = 孩子.评价,
        亲密 = 孩子.亲密,
        孝心 = 孩子.孝心
      }
      if type(孩子.装备数据) == "table" and type(孩子.装备数据[1]) == "table" then
        角色数据.孩子参战数据.武器 = 孩子.装备数据[1].名称
      end
      return
    end
  end
end

local function 计算孩子评价(孩子)
  if type(孩子) ~= "table" then
    return
  end
  if type(孩子.装备属性) ~= "table" then
    孩子.装备属性 = {气质 = 0, 悟性 = 0, 智力 = 0, 耐力 = 0, 内力 = 0}
  end
  if type(孩子.职业) ~= "string" or 孩子.职业 == "" then
    return
  end
  local 属性值 = {
    气质 = tonumber(孩子.气质 or 0) or 0,
    悟性 = tonumber(孩子.悟性 or 0) or 0,
    智力 = tonumber(孩子.智力 or 0) or 0,
    耐力 = tonumber(孩子.耐力 or 0) or 0,
    内力 = tonumber(孩子.内力 or 0) or 0
  }
  local 装备值 = {
    气质 = tonumber(孩子.装备属性.气质 or 0) or 0,
    悟性 = tonumber(孩子.装备属性.悟性 or 0) or 0,
    智力 = tonumber(孩子.装备属性.智力 or 0) or 0,
    耐力 = tonumber(孩子.装备属性.耐力 or 0) or 0,
    内力 = tonumber(孩子.装备属性.内力 or 0) or 0
  }
  local 评价 = nil
  if 孩子.职业 == "琴" then
    评价 = math.floor(属性值.气质 * 6 + 属性值.悟性 + 属性值.智力 * 0.315 + 属性值.内力 + 属性值.耐力 * 0.315)
      + math.floor(装备值.气质 * 3.954 + 装备值.悟性 + 装备值.智力 * 0.315 + 装备值.内力 + 装备值.耐力 * 0.315)
  elseif 孩子.职业 == "书画" then
    评价 = math.floor(属性值.气质 * 0.315 + 属性值.悟性 + 属性值.智力 * 6 + 属性值.内力 * 0.315 + 属性值.耐力)
      + math.floor(装备值.气质 * 0.315 + 装备值.悟性 + 装备值.智力 * 3.954 + 装备值.内力 * 0.315 + 装备值.耐力)
  elseif 孩子.职业 == "剑舞" then
    评价 = math.floor(属性值.气质 + 属性值.悟性 + 属性值.智力 * 0.315 + 属性值.内力 * 6 + 属性值.耐力 * 0.315)
      + math.floor(装备值.气质 + 装备值.悟性 + 装备值.智力 * 0.315 + 装备值.内力 * 3.954 + 装备值.耐力 * 0.315)
  elseif 孩子.职业 == "兵法" then
    评价 = math.floor(属性值.气质 * 0.315 + 属性值.悟性 + 属性值.智力 + 属性值.内力 * 0.315 + 属性值.耐力 * 6)
      + math.floor(装备值.气质 * 0.315 + 装备值.悟性 + 装备值.智力 + 装备值.内力 * 0.315 + 装备值.耐力 * 3.954)
  end
  if 评价 ~= nil then
    评价 = 评价 - ((tonumber(孩子.疲劳 or 0) or 0) * 20)
    if 评价 > 5050 then
      评价 = 5050
    elseif 评价 < 0 then
      评价 = 0
    end
    孩子.评价 = 评价
  end
end

local function 取参战孩子编号(角色)
  if type(角色) ~= "table" or type(角色.孩子列表) ~= "table" then
    return 0
  end
  for i = 1, #角色.孩子列表 do
    if type(角色.孩子列表[i]) == "table" and 角色.孩子列表[i].参战 ~= nil then
      return i
    end
  end
  return 0
end

local function 取孩子职业属性上限(职业, 属性)
  local 上限表 = {
    琴 = {气质 = 631, 悟性 = 154, 智力 = 54, 内力 = 207, 耐力 = 54},
    书画 = {气质 = 54, 悟性 = 154, 智力 = 631, 内力 = 54, 耐力 = 207},
    剑舞 = {气质 = 207, 悟性 = 154, 智力 = 54, 内力 = 631, 耐力 = 54},
    兵法 = {气质 = 54, 悟性 = 154, 智力 = 207, 内力 = 54, 耐力 = 631}
  }
  return type(上限表[职业]) == "table" and tonumber(上限表[职业][属性] or 0) or nil
end

local function 统计孩子已满属性数(孩子)
  if type(孩子) ~= "table" or type(孩子.职业) ~= "string" or 孩子.职业 == "" then
    return 0
  end
  local 属性范围 = {"气质", "悟性", "智力", "耐力", "内力"}
  local 已满 = 0
  for i = 1, #属性范围 do
    local 属性 = 属性范围[i]
    local 上限 = 取孩子职业属性上限(孩子.职业, 属性)
    if 上限 ~= nil and (tonumber(孩子[属性] or 0) or 0) >= 上限 then
      已满 = 已满 + 1
    end
  end
  return 已满
end

local function 查找可消耗道具格子(存档, 账号, 角色ID, 道具名称)
  local 道具列表 = 存档:读取道具(账号, 角色ID) or {}
  for i = 1, 144 do
    local 道具 = 道具列表[i]
    if type(道具) == "table" and 道具.名称 == 道具名称 and (tonumber(道具.数量 or 1) or 1) > 0 then
      return i
    end
  end
  return 0
end

local function 检查单机角色名是否重复(存档, 当前账号, 当前角色ID, 名称)
  local 目标名称 = tostring(名称 or "")
  if 目标名称 == "" then
    return true
  end
  local function 检查账号(账号)
    local 列表 = 存档:取角色列表(账号) or {}
    for i = 1, #列表 do
      local 角色 = 列表[i]
      local 角色ID = tonumber(type(角色) == "table" and (角色.数字id or 角色.ID) or 0) or 0
      local 角色名 = type(角色) == "table" and tostring(角色.名称 or "") or ""
      if 角色名 == 目标名称 and not (账号 == 当前账号 and 角色ID == 当前角色ID) then
        return true
      end
    end
    return false
  end
  if 检查账号(当前账号) then
    return true
  end
  local 后端 = 存档.后端
  local 根目录 = nil
  if type(后端) == "table" then
    根目录 = 后端.根目录
    if 根目录 == nil and type(后端.回退仓库) == "table" then
      根目录 = 后端.回退仓库.根目录
    end
  end
  if lfs == nil or type(根目录) ~= "string" or 根目录 == "" then
    return false
  end
  for 目录名 in lfs.dir(根目录) do
    if 目录名 ~= "." and 目录名 ~= ".." and 目录名 ~= tostring(当前账号 or "") then
      local 完整路径 = 根目录 .. "\\" .. 目录名
      if lfs.attributes(完整路径, "mode") == "directory" and 检查账号(目录名) then
        return true
      end
    end
  end
  return false
end

local function 确保单机扩展数据(角色数据)
  角色召唤默认.补齐默认测试召唤兽(角色数据, 角色数据.账号)
  if type(角色数据.累计礼包) ~= "table" then
    角色数据.累计礼包 = {}
  end
  for i = 1, 14 do
    if 角色数据.累计礼包[i] == nil then
      角色数据.累计礼包[i] = false
    else
      角色数据.累计礼包[i] = 角色数据.累计礼包[i] == true
    end
  end
  if type(角色数据.累计充值) ~= "number" then
    角色数据.累计充值 = tonumber(角色数据.累计充值 or 0) or 0
  end
  规范双倍时间数据(角色数据)
  if type(角色数据.坐骑列表) ~= "table" or next(角色数据.坐骑列表) == nil then
    角色数据.坐骑列表 = 创建默认坐骑列表(角色数据)
  end
  if type(角色数据.孩子列表) ~= "table" or next(角色数据.孩子列表) == nil then
    角色数据.孩子列表 = 创建默认孩子列表()
  end
  if type(角色数据.卡册列表) ~= "table" or next(角色数据.卡册列表) == nil then
    角色数据.卡册列表 = 创建默认卡册列表()
  end
  if type(角色数据.上限限制) ~= "table" then
    角色数据.上限限制 = {}
  end
  if type(角色数据.玉符列表) ~= "table" or next(角色数据.玉符列表) == nil then
    角色数据.玉符列表 = 创建默认玉符列表()
  end
  同步孩子参战数据(角色数据)
  if type(角色数据.积分组) ~= "table" then
    角色数据.积分组 = 创建默认积分组()
  else
    local 默认积分组 = 创建默认积分组()
    for 品质, 数值 in pairs(默认积分组) do
      if type(角色数据.积分组[品质]) ~= "number" then
        角色数据.积分组[品质] = 数值
      end
    end
  end
  if type(角色数据.点数) ~= "number" then
    角色数据.点数 = tonumber(角色数据.点数 or 0) or 0
  end
  if type(角色数据.仙玉) ~= "number" then
    角色数据.仙玉 = tonumber(角色数据.仙玉 or 0) or 0
  end
  if type(角色数据.点卡点数) ~= "number" then
    角色数据.点卡点数 = tonumber(角色数据.点卡点数 or 0) or 200
  end
  if type(角色数据.点卡寄售) ~= "table" then
    角色数据.点卡寄售 = {}
  end
  if type(角色数据.点卡市场) ~= "table" then
    角色数据.点卡市场 = {}
  end
  if type(角色数据.作坊数据) ~= "table" then
    角色数据.作坊数据 = 创建默认作坊数据()
  else
    for i = 1, #作坊名称组 do
      if type(角色数据.作坊数据[i]) ~= "table" then
        角色数据.作坊数据[i] = {名称 = 作坊名称组[i], 等级 = 0, 段位 = 0, 熟练 = 0, 开关 = false}
      else
        角色数据.作坊数据[i].名称 = 角色数据.作坊数据[i].名称 or 作坊名称组[i]
        角色数据.作坊数据[i].等级 = tonumber(角色数据.作坊数据[i].等级 or 0) or 0
        角色数据.作坊数据[i].段位 = tonumber(角色数据.作坊数据[i].段位 or 0) or 0
        角色数据.作坊数据[i].熟练 = tonumber(角色数据.作坊数据[i].熟练 or 0) or 0
        角色数据.作坊数据[i].开关 = 角色数据.作坊数据[i].开关 == true
      end
    end
  end
  if type(角色数据.作坊主数据) ~= "table" then
    角色数据.作坊主数据 = 创建默认作坊主数据()
  else
    for i = 1, #作坊名称组 do
      if type(角色数据.作坊主数据[i]) ~= "table" then
        角色数据.作坊主数据[i] = {id = 0, 名称 = "", 等级 = 0, 段位 = 0, 熟练 = 0}
      else
        角色数据.作坊主数据[i].id = tonumber(角色数据.作坊主数据[i].id or 0) or 0
        角色数据.作坊主数据[i].名称 = 角色数据.作坊主数据[i].名称 or ""
        角色数据.作坊主数据[i].等级 = tonumber(角色数据.作坊主数据[i].等级 or 0) or 0
        角色数据.作坊主数据[i].段位 = tonumber(角色数据.作坊主数据[i].段位 or 0) or 0
        角色数据.作坊主数据[i].熟练 = tonumber(角色数据.作坊主数据[i].熟练 or 0) or 0
      end
    end
  end
  if type(角色数据.卡册容量) ~= "number" or 角色数据.卡册容量 <= 0 then
    角色数据.卡册容量 = 20
  end
  if type(角色数据.上限限制.召唤兽携带) ~= "number" then
    角色数据.上限限制.召唤兽携带 = 12
  end
  角色数据.上限限制.卡集限制 = 计算卡册空位(角色数据)
  if 角色数据.坐骑 ~= nil and 角色数据.坐骑 ~= "1" and 角色数据.坐骑.认证码 ~= nil then
    for i = 1, #角色数据.坐骑列表 do
      角色数据.坐骑列表[i].乘骑 = 角色数据.坐骑列表[i].认证码 == 角色数据.坐骑.认证码 or nil
    end
  end
end

function 取单机任务内容(角色数据)
  初始化单机任务(角色数据)
  local 阶段 = 角色数据.单机任务.阶段
  local 当前任务 = {"单机新手引导", "先在东海渔村熟悉一下环境。", "和渔村村长聊聊，确认周围有哪些可互动 NPC。", 0, 9997}
  local 追踪 = {"单机新手引导", "和渔村村长聊聊", 0, 0, nil}
  if 阶段 == 2 then
    当前任务 = {"单机新手引导", "渔村村长建议你多在附近转转。", "去找渔夫聊聊，看看能不能离开东海渔村。", 0, 9997}
    追踪 = {"单机新手引导", "去找渔夫聊聊", 0, 0, nil}
  elseif 阶段 == 3 then
    当前任务 = {"单机新手引导", "你已经知道离开渔村的路了。", "去找江湖郎中试试基础恢复功能。", 0, 9997}
    追踪 = {"单机新手引导", "去找江湖郎中恢复状态", 0, 0, nil}
  elseif 阶段 == 4 then
    当前任务 = {"单机新手引导", "江湖郎中已经把你的状态恢复好了。", "如果愿意，可以给乞丐100两银子试试本地扣款与刷新。", 0, 9997}
    追踪 = {"单机新手引导", "给乞丐100两银子", 0, 0, nil}
  elseif 阶段 == 5 then
    当前任务 = {"单机新手引导", "东海渔村的基础交互已经体验过一遍。", "去找渔夫并选择返回渔村。", 0, 9997}
    追踪 = {"单机新手引导", "通过渔夫返回渔村", 0, 0, nil}
  elseif 阶段 == 6 then
    当前任务 = {"单机新手引导", "你已经完成了基础渔村闭环。", "继续和渔村周围的 NPC 互动。", 0, 9997}
    追踪 = {"单机新手引导", "继续渔村互动", 0, 0, nil}
  elseif 阶段 == 7 then
    当前任务 = {"单机新手引导", "渔村已能提供基础商店与恢复功能。", "继续熟悉渔村周边交互。", 0, 9997}
    追踪 = {"单机新手引导", "熟悉渔村周边交互", 0, 0, nil}
  elseif 阶段 == 8 then
    当前任务 = {"单机新手引导", "当前版本不再推进其它地图。", "继续在渔村自由探索。", 0, 9997}
    追踪 = {"单机新手引导", "继续渔村探索", 0, 0, nil}
  elseif 阶段 == 9 then
    当前任务 = {"单机新手引导", "当前版本只保留基础商店。", "去武器店买一件基础装备。", 0, 9997}
    追踪 = {"单机新手引导", "购买一件基础装备", 0, 0, nil}
  elseif 阶段 == 10 then
    当前任务 = {"单机新手引导", "你已经买到了第一件装备。", "打开包裹，把刚买的装备穿到身上。", 0, 9997}
    追踪 = {"单机新手引导", "穿上一件装备", 0, 0, nil}
  elseif 阶段 == 11 then
    当前任务 = {"单机新手引导", "装备已经穿好了。", "去药店买一份药，再实际使用一次。", 0, 9997}
    追踪 = {"单机新手引导", "买药并使用一次", 0, 0, nil}
  elseif 阶段 == 12 then
    当前任务 = {"单机新手引导", "当前版本仅保留渔村基础交互。", "继续在渔村收集基础资源。", 0, 9997}
    追踪 = {"单机新手引导", "继续收集基础资源", 0, 0, nil}
  elseif 阶段 == 13 then
    当前任务 = {"单机新手引导", "当前版本只保留基础商店与恢复。", "继续在渔村使用基础功能。", 0, 9997}
    追踪 = {"单机新手引导", "使用基础功能", 0, 0, nil}
  elseif 阶段 == 14 then
    当前任务 = {"单机新手引导", "当前版本不再提供其他地图仓库流程。", "继续在渔村熟悉基础交互。", 0, 9997}
    追踪 = {"单机新手引导", "熟悉基础交互", 0, 0, nil}
  elseif 阶段 >= 15 then
    当前任务 = {"单机新手引导", "你已经完成了渔村当前版本的基础闭环。", "继续自由探索渔村、商店和恢复功能。", 0, 9997}
    追踪 = {"单机新手引导", "渔村基础闭环已完成", 0, 0, nil}
  end
  return {当前任务}, 追踪
end

local function 确保单机日历数据(角色数据)
  if type(角色数据.日历数据) ~= "table" then
    角色数据.日历数据 = {}
  end
  if type(角色数据.日历数据.宝箱) ~= "table" then
    角色数据.日历数据.宝箱 = {[1] = false, [2] = false, [3] = false, [4] = false, [5] = false, [6] = false}
  else
    for i = 1, 6 do
      角色数据.日历数据.宝箱[i] = 角色数据.日历数据.宝箱[i] == true
    end
  end
  if type(角色数据.日历数据.活跃度) ~= "number" then
    角色数据.日历数据.活跃度 = 180
  end
end

local function 构造单机日历面板数据(角色数据)
  确保单机日历数据(角色数据)
  return {
    活跃度 = tonumber(角色数据.日历数据.活跃度 or 0) or 0,
    宝箱 = 深拷贝数据(角色数据.日历数据.宝箱 or {}),
    灵猴 = 0,
    帮派 = 12,
    前殿 = 0,
    移山 = 0,
    客栈 = 0,
    基础 = 0,
    地宫 = 0,
    寻芳 = 0,
    孤竹 = 0,
    明堂 = 0,
    秦陵 = 0
  }
end

local function 构造单机排行榜数据(角色数据, 分类)
  local 结果 = {}
  local 玩家名称 = 角色数据.名称 or "单机玩家"
  local 玩家id = tonumber(角色数据.数字id or 0) or 0
  local 玩家等级 = tonumber(角色数据.等级 or 0) or 0
  local 玩家转生 = tonumber(角色数据.转生 or 0) or 0
  if 分类 == 4 then
    结果[1] = {
      id = 玩家id,
      主人 = 玩家名称,
      名称 = ((角色数据.宝宝列表 or {})[1] and 角色数据.宝宝列表[1].名称) or "本地神兽",
      评价 = 9800
    }
    for i = 2, 15 do
      结果[i] = {
        id = 990000 + i,
        主人 = "玩家" .. tostring(i),
        名称 = "召唤兽" .. tostring(i),
        评价 = 9800 - i * 120
      }
    end
    return 结果
  end
  结果[1] = {
    id = 玩家id,
    名称 = 玩家名称,
    等级 = 玩家等级,
    转生 = 玩家转生
  }
  if 角色数据.飞升 ~= nil then
    结果[1].飞升 = 角色数据.飞升
  end
  if 分类 == 2 then
    结果[1].银子 = tonumber(角色数据.银子 or 0) or 0
  elseif 分类 == 3 then
    结果[1].次数 = 0
  end
  for i = 2, 15 do
    结果[i] = {
      id = 880000 + i,
      名称 = "玩家" .. tostring(i),
      等级 = math.max(80, 玩家等级 - i + 3),
      转生 = math.max(1, 玩家转生)
    }
    if 分类 == 3 then
      结果[i].次数 = math.max(1, 36 - i * 2)
    end
  end
  return 结果
end

local function 构造单机天梯数据(角色数据)
  local 积分组 = type(角色数据.积分组) == "table" and 角色数据.积分组 or 创建默认积分组()
  return {
    积分 = tonumber(积分组.天梯 or 0) or 0
  }
end

local function 构造单机天梯排行数据(角色数据)
  local 列表 = {}
  local 积分组 = type(角色数据.积分组) == "table" and 角色数据.积分组 or 创建默认积分组()
  列表[1] = {
    名称 = 角色数据.名称 or "单机玩家",
    等级 = tostring((tonumber(角色数据.转生 or 0) or 0)) .. "转" .. tostring(tonumber(角色数据.等级 or 0) or 0),
    积分 = tonumber(积分组.天梯 or 0) or 0,
    模型 = 角色数据.模型 or "逍遥生"
  }
  for i = 2, 5 do
    列表[i] = {
      名称 = "天梯玩家" .. tostring(i),
      等级 = "3转" .. tostring(150 - i),
      积分 = math.max(100, (tonumber(积分组.天梯 or 0) or 0) - i * 120),
      模型 = "逍遥生"
    }
  end
  return {天梯 = 列表}
end

local function 构造单机月卡刷新数据(角色)
  local 截止 = tonumber(type(角色) == "table" and 角色.月卡时间限制 or 0) or 0
  return {
    每日月卡奖励 = tonumber(type(角色) == "table" and 角色.月卡领取 or 0) or 0,
    修罗 = tonumber(type(角色) == "table" and (角色.修罗 or 角色.每日修罗) or 0) or 0,
    寻芳 = tonumber(type(角色) == "table" and 角色.寻芳 or 0) or 0,
    地宫 = tonumber(type(角色) == "table" and 角色.地宫 or 0) or 0,
    基础 = 0,
    孤竹 = tonumber(type(角色) == "table" and 角色.孤竹 or 0) or 0,
    日期提示 = 截止 > 0 and (os.date("%Y", 截止) .. "年" .. os.date("%m", 截止) .. "月" .. os.date("%d", 截止) .. "日 ") or "",
    时间提示 = 截止 > 0 and os.date("%X", 截止) or "",
    月卡时间限制 = 截止,
    当前时间 = os.time()
  }
end

local function 确保单机点卡市场数据(角色)
  if type(角色.点卡市场) ~= "table" then
    角色.点卡市场 = {}
  end
  if #角色.点卡市场 == 0 then
    local 当前时间 = os.time()
    角色.点卡市场 = {
      {寄售点数 = 50, 寄售价格 = 42, 寄售时间 = 当前时间 - 900},
      {寄售点数 = 80, 寄售价格 = 43, 寄售时间 = 当前时间 - 1800},
      {寄售点数 = 100, 寄售价格 = 45, 寄售时间 = 当前时间 - 2700},
      {寄售点数 = 150, 寄售价格 = 46, 寄售时间 = 当前时间 - 3600}
    }
  end
  if type(角色.点卡寄售) ~= "table" then
    角色.点卡寄售 = {}
  end
  if type(角色.点卡点数) ~= "number" then
    角色.点卡点数 = tonumber(角色.点卡点数 or 0) or 200
  end
end

local function 构造单机点卡交易面板数据(角色)
  确保单机点卡市场数据(角色)
  local 寄售数据 = {}
  for i = 1, #角色.点卡市场 do
    local 条目 = 角色.点卡市场[i]
    if type(条目) == "table" and (tonumber(条目.寄售点数 or 0) or 0) > 0 then
      寄售数据[#寄售数据 + 1] = {
        寄售点数 = tonumber(条目.寄售点数 or 0) or 0,
        寄售价格 = tonumber(条目.寄售价格 or 0) or 0,
        寄售时间 = tonumber(条目.寄售时间 or os.time()) or os.time()
      }
    end
  end
  local 我的寄售 = {}
  for i = 1, #角色.点卡寄售 do
    local 条目 = 角色.点卡寄售[i]
    if type(条目) == "table" and (tonumber(条目.寄售点数 or 0) or 0) > 0 then
      我的寄售[#我的寄售 + 1] = {
        寄售点数 = tonumber(条目.寄售点数 or 0) or 0,
        寄售价格 = tonumber(条目.寄售价格 or 0) or 0,
        寄售时间 = tonumber(条目.寄售时间 or os.time()) or os.time()
      }
    end
  end
  return {
    寄售数据 = 寄售数据,
    点卡数据 = {
      点数 = tonumber(角色.点卡点数 or 0) or 0,
      寄售 = 我的寄售
    }
  }
end

local function 读取当前账号安全码(存档, 账号)
  local 当前账号 = tostring(账号 or "")
  if 当前账号 == "" then
    return "0"
  end
  local 后端 = type(存档) == "table" and 存档.后端 or nil
  if type(后端) == "table" and type(后端.读取账号安全码) == "function" then
    local 安全码 = 后端:读取账号安全码(当前账号)
    if 安全码 ~= nil and tostring(安全码) ~= "" then
      return tostring(安全码)
    end
  end
  if type(存档) == "table" and type(存档.读取账号安全码) == "function" then
    local 安全码 = 存档:读取账号安全码(当前账号)
    if 安全码 ~= nil and tostring(安全码) ~= "" then
      return tostring(安全码)
    end
  end
  return "0"
end

local function 构造单机今世来生数据()
  return {
    抗混乱 = 0,
    抗封印 = 0,
    抗昏睡 = 0,
    抗中毒 = 0,
    抗中毒伤害 = 0,
    抗震慑 = 0,
    物理吸收 = 0,
    抗风 = 0,
    抗火 = 0,
    抗水 = 0,
    抗雷 = 0,
    HP成长 = 0,
    MP成长 = 0,
    SP成长 = 0
  }
end

local function 构造月卡奖励配置(序号)
  local 配置 = {
    [104.3] = {名称 = "月卡奖励", 银子 = 100000, 道具 = {名称 = "神兽丹", 数量 = 1}, 提示 = "#Y/你领取了今日月卡奖励。"},
    [105.1] = {名称 = "修罗奖励", 银子 = 120000, 道具 = {名称 = "聚魄丹", 数量 = 1}, 提示 = "#Y/你领取了修罗奖励。"},
    [105.2] = {名称 = "寻芳奖励", 银子 = 80000, 道具 = {名称 = "亲密丹", 数量 = 1}, 提示 = "#Y/你领取了寻芳奖励。"},
    [105.3] = {名称 = "地宫奖励", 银子 = 100000, 道具 = {名称 = "九彩云龙珠", 数量 = 1}, 提示 = "#Y/你领取了地宫奖励。"},
    [105.4] = {名称 = "雁塔奖励", 银子 = 90000, 道具 = {名称 = "悔梦石", 数量 = 2}, 提示 = "#Y/你领取了雁塔奖励。"},
    [105.5] = {名称 = "孤竹奖励", 银子 = 150000, 道具 = {名称 = "落魂砂", 数量 = 3}, 提示 = "#Y/你领取了孤竹奖励。"}
  }
  return 配置[序号]
end

function 本地系统服务:初始化(状态, 存档)
  self.状态 = 状态
  self.存档 = 存档
end

function 本地系统服务:创建默认角色(账号, 请求)
  local 模型信息 = 模型映射[请求.模型] or {种族 = "人", 性别 = "男"}
  local 角色ID = self.存档:取下一个角色ID()
  local 默认召唤兽列表 = 角色召唤默认.构造默认测试召唤兽列表(账号 .. ":" .. tostring(角色ID))
  local 凤凰 = type(默认召唤兽列表) == "table" and 默认召唤兽列表[1] or nil
  local 参战凤凰 = 凤凰 and 深拷贝数据(凤凰) or 角色召唤默认.构造默认凤凰召唤兽(账号 .. ":" .. tostring(角色ID))
  local 角色 = {
    名称 = 请求.名称,
    模型 = 请求.模型,
    造型 = 请求.模型,
    model_name = 请求.模型,
    shape_name = 请求.模型,
    种族 = 模型信息.种族,
    性别 = 模型信息.性别,
    ID = 角色ID,
    数字id = 角色ID,
    账号 = 账号,
    等级 = 0,
    转生 = 0,
    飞升 = nil,
    染色方案 = 请求.染色ID,
    染色组 = 0,
    当前称谓 = "无称谓",
    称谓 = {"无称谓"},
    帮派 = "无帮派",
    门派 = "无门派",
    累计充值 = 0,
    累计礼包 = {},
    活力 = 10,
    体力 = 10,
    最大体力 = 100,
    最大活力 = 100,
    气血 = 100,
    最大气血 = 100,
    魔法 = 100,
    最大魔法 = 100,
    伤害 = 20,
    防御 = 10,
    速度 = 10,
    命中 = 5,
    灵力 = 10,
    躲避 = 0,
    单机基础伤害 = 20,
    单机基础防御 = 10,
    单机基础速度 = 10,
    单机基础命中 = 5,
    单机基础灵力 = 10,
    单机基础最大气血 = 100,
    单机基础最大魔法 = 100,
    愤怒 = 0,
    当前经验 = 0,
    最大经验 = 80,
    人气 = 600,
    门贡 = 0,
    帮贡 = 0,
    点数 = 0,
    仙玉 = 0,
    点卡点数 = 200,
    点卡寄售 = {},
    点卡市场 = {},
    储备 = 0,
    银子 = 1000,
    存银 = 0,
    根骨 = 0,
    灵性 = 0,
    力量 = 0,
    敏捷 = 0,
    潜力 = 0,
    参战宝宝 = 参战凤凰,
    任务 = {},
    装备 = {},
    装备2 = {},
    武器数据 = {名称 = "", 类型 = nil, 子类 = 0, 级别限制 = 0, 光效 = nil},
    装备属性 = {气血 = 0, 魔法 = 0, 命中 = 0, 伤害 = 0, 防御 = 0, 速度 = 0, 躲避 = 0, 灵力 = 0, 体质 = 0, 魔力 = 0, 力量 = 0, 耐力 = 0, 敏捷 = 0, 月饼 = 0, 乾元丹 = 0, 附加乾元丹 = 0, 剩余乾元丹 = 0, 可换乾元丹 = 0},
    技能属性 = {气血 = 0, 魔法 = 0, 命中 = 0, 伤害 = 0, 防御 = 0, 速度 = 0, 躲避 = 0, 灵力 = 0, 体质 = 0, 魔力 = 0, 力量 = 0, 耐力 = 0, 敏捷 = 0},
    临时属性 = {气血 = 0, 魔法 = 0, 命中 = 0, 伤害 = 0, 防御 = 0, 速度 = 0, 躲避 = 0, 灵力 = 0, 体质 = 0, 魔力 = 0, 力量 = 0, 耐力 = 0, 敏捷 = 0},
    宠物 = {模型 = "", 名称 = "", 等级 = 1, 最大等级 = 120, 耐力 = 5, 最大耐力 = 5, 经验 = 1, 最大经验 = 10, 领养次数 = 0, 扩展 = 0},
    宝宝列表 = type(默认召唤兽列表) == "table" and 默认召唤兽列表 or (凤凰 and {凤凰} or {}),
    坐骑列表 = {},
    卡册列表 = {},
    玉符列表 = {},
    孩子列表 = {},
    法宝列表 = {},
    法宝 = {},
    人物技能 = {},
    特殊技能 = {},
    快捷技能 = {},
    好友数据 = {好友 = {}, 临时 = {}, 最近 = {}, 黑名单 = {}},
    积分组 = 创建默认积分组(),
    作坊数据 = 创建默认作坊数据(),
    作坊主数据 = 创建默认作坊主数据(),
    道具仓库 = {{}, {}, {}, {}, {}},
    人物状态 = {},
    变身 = {},
    时装 = {},
    坐骑 = nil,
    地图数据 = {编号 = 1208, x = 34 * 20, y = 11 * 20},
    自动遇怪 = false,
    单机任务 = {阶段 = 1},
    角色数据 = nil
  }
  if type(角色.参战宝宝) == "table" then
    角色.参战宝宝.参战信息 = 1
  end
  角色.锁定首发 = 凤凰 and 凤凰.认证码 or nil
  确保单机扩展数据(角色)
  return 角色
end

本地系统服务分发(本地系统服务)

local 本地系统服务日历入口 = require("script/singleplayer/system_calendar_entry")

local function 构造单机好友条目(角色, 目标id, 名称)
  return {
    id = tonumber(目标id or 0) or 0,
    名称 = 名称 or ("玩家" .. tostring(目标id or "")),
    模型 = 角色.模型 or "逍遥生",
    称谓 = 角色.称谓 or "",
    帮派 = 角色.帮派 or "",
    好友度 = 0,
    转生 = 2,
    等级 = 118,
    种族 = "人",
    性别 = "男",
    在线 = false
  }
end

local function 构造单机帮派成员(角色, 名称, 职务, 在线, id)
  return {
    id = tonumber(id or 0) or 0,
    名称 = 名称 or "成员",
    职务 = 职务 or "帮众",
    种族 = 角色.种族 or "人",
    等级 = tonumber(角色.等级 or 0) or 0,
    成就 = tonumber(角色.成就 or 0) or 0,
    贡献 = 0,
    战功 = 0,
    在线 = 在线 == true
  }
end

local function 取单机商城分组(商品组号)
  local 分组表 = {
    [1] = "推荐",
    [2] = "综合",
    [3] = "座驾",
    [4] = "召唤兽",
    [5] = "材料",
    [6] = "礼包",
    [7] = "养育",
    [8] = "测试"
  }
  if type(商品组号) == "string" and 商品组号 ~= "" then
    return 商品组号
  end
  商品组号 = tonumber(商品组号 or 0) or 0
  return 分组表[商品组号]
end

本地系统服务作坊(本地系统服务, {
  创建默认作坊数据 = 创建默认作坊数据,
  作坊名称组 = 作坊名称组,
  构造作坊总管回包数据 = 构造作坊总管回包数据,
  构造作坊界面回包数据 = 构造作坊界面回包数据,
  取作坊升段限制 = 取作坊升段限制
})

本地系统服务坐骑(本地系统服务, {
  深拷贝数据 = 深拷贝数据
})

本地系统服务孩子登录(本地系统服务, {
  同步孩子参战数据 = 同步孩子参战数据,
  计算孩子评价 = 计算孩子评价,
  取参战孩子编号 = 取参战孩子编号,
  取孩子职业属性上限 = 取孩子职业属性上限,
  统计孩子已满属性数 = 统计孩子已满属性数,
  查找可消耗道具格子 = 查找可消耗道具格子,
  创建默认积分组 = 创建默认积分组,
  生成购买道具数据 = 生成购买道具数据,
  确保商店数据 = 确保商店数据,
  确保兑换数据 = 确保兑换数据,
  生成追踪回包 = 生成追踪回包,
  取单机任务内容 = 取单机任务内容,
  生成单机变身卡道具 = 生成单机变身卡道具,
  计算卡册空位 = 计算卡册空位,
  构造单机卡片数据 = 构造单机卡片数据,
  确保变身卡数据 = 确保变身卡数据,
  取卡片基础模型 = 取卡片基础模型,
  深拷贝数据 = 深拷贝数据,
  清理当前变身状态 = 清理当前变身状态,
  检查单机角色名是否重复 = 检查单机角色名是否重复,
  解析注册串 = 解析注册串,
  解析账号串 = 解析账号串,
  解析创建角色串 = 解析创建角色串,
  确保单机扩展数据 = 确保单机扩展数据
})

本地系统服务变身卡商店(本地系统服务, {
  确保变身卡数据 = 确保变身卡数据,
  构造单机卡片数据 = 构造单机卡片数据,
  计算卡册空位 = 计算卡册空位,
  取卡片基础模型 = 取卡片基础模型,
  生成单机变身卡道具 = 生成单机变身卡道具,
  清理当前变身状态 = 清理当前变身状态,
  生成追踪回包 = 生成追踪回包,
  取单机任务内容 = 取单机任务内容,
  生成购买道具数据 = 生成购买道具数据,
  确保商店数据 = 确保商店数据,
  确保兑换数据 = 确保兑换数据,
  深拷贝数据 = 深拷贝数据
})

本地系统服务状态聊天(本地系统服务, {
  生成追踪回包 = 生成追踪回包,
  取单机任务内容 = 取单机任务内容,
  清理过期变身状态 = 清理过期变身状态,
  清理过期摄妖香状态 = 清理过期摄妖香状态,
  清理无效六脉状态 = 清理无效六脉状态,
  清理过期符文状态 = 清理过期符文状态,
  清理过期一倍经验状态 = 清理过期一倍经验状态,
  清理过期双倍时间状态 = 清理过期双倍时间状态,
  取当前时辰序列 = 取当前时辰序列
})

本地系统服务日常入口(本地系统服务, {
  规范双倍时间数据 = 规范双倍时间数据,
  生成追踪回包 = 生成追踪回包,
  取双倍时间分钟数 = 取双倍时间分钟数,
  确保单机扩展数据 = 确保单机扩展数据
})

本地系统服务界面入口(本地系统服务, {
  生成追踪回包 = 生成追踪回包,
  取单机任务内容 = 取单机任务内容,
  确保单机好友数据 = 确保单机好友数据,
  查找本地联系人 = 查找本地联系人,
  写入临时联系人 = 写入临时联系人,
  取单机商城分组 = 取单机商城分组
})

本地系统服务召唤仓库(本地系统服务, {
  深拷贝数据 = 深拷贝数据
})

本地系统服务社交入口(本地系统服务, {
  构造单机可申请帮派列表 = 构造单机可申请帮派列表,
  确保单机帮派数据 = 确保单机帮派数据,
  构造单机好友条目 = 构造单机好友条目,
  构造本地联系人快照 = 构造本地联系人快照,
  查找本地联系人 = 查找本地联系人,
  移除本地联系人 = 移除本地联系人,
  写入最近联系人 = 写入最近联系人
})

本地系统服务帮派入口(本地系统服务, {
  构造单机可申请帮派列表 = 构造单机可申请帮派列表,
  确保单机帮派数据 = 确保单机帮派数据
})

本地系统服务好友入口(本地系统服务, {
  构造单机好友条目 = 构造单机好友条目,
  构造本地联系人快照 = 构造本地联系人快照,
  查找本地联系人 = 查找本地联系人,
  移除本地联系人 = 移除本地联系人,
  写入最近联系人 = 写入最近联系人,
  确保单机好友数据 = 确保单机好友数据
})

本地系统服务活动入口(本地系统服务, {
  确保商店数据 = 确保商店数据,
  构造单机排行榜数据 = 构造单机排行榜数据,
  构造单机天梯数据 = 构造单机天梯数据,
  构造单机月卡刷新数据 = 构造单机月卡刷新数据
})

本地系统服务商城入口(本地系统服务, {
  确保单机点卡市场数据 = 确保单机点卡市场数据,
  构造单机点卡交易面板数据 = 构造单机点卡交易面板数据,
  确保变身卡数据 = 确保变身卡数据,
  构造单机卡片数据 = 构造单机卡片数据,
  计算卡册空位 = 计算卡册空位,
  构造单机月卡刷新数据 = 构造单机月卡刷新数据,
  读取当前账号安全码 = 读取当前账号安全码,
  构造月卡奖励配置 = 构造月卡奖励配置
})

本地系统服务日历入口(本地系统服务, {
  确保单机日历数据 = 确保单机日历数据,
  构造单机日历面板数据 = 构造单机日历面板数据
})

本地系统服务日历宝箱(本地系统服务, {
  深拷贝数据 = 深拷贝数据,
  确保单机日历数据 = 确保单机日历数据
})

return 本地系统服务
