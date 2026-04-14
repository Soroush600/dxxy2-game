local 本地道具服务 = class()
local 深拷贝数据
local 穿脱事务 = require("script/singleplayer/runtime/equip_transaction")
require("script/singleplayer/runtime/equipment_grant")
local 本地道具服务模块 = {
  分发 = require("script/singleplayer/item_service_dispatch"),
  基础操作 = require("script/singleplayer/item_service_base"),
  道具使用前半 = require("script/singleplayer/item_service_use_early"),
  道具使用后半 = require("script/singleplayer/item_service_use_late"),
  礼包 = require("script/singleplayer/item_service_gift"),
  宝箱领奖 = require("script/singleplayer/item_service_chest_reward"),
  日常杂项 = require("script/singleplayer/item_service_daily_misc"),
  日常消耗 = require("script/singleplayer/item_service_daily_consumable"),
  物品中段 = require("script/singleplayer/item_service_item_mid"),
  道具使用尾巴 = require("script/singleplayer/item_service_use_tail"),
  召唤兽对话 = require("script/singleplayer/item_service_summon_dialog"),
  召唤兽技能选择 = require("script/singleplayer/item_service_summon_skill_select"),
  道具选择 = require("script/singleplayer/item_service_selection"),
  道具使用杂项 = require("script/singleplayer/item_service_use_misc"),
  召唤兽列表 = require("script/singleplayer/item_service_summon_list"),
  召唤兽操作 = require("script/singleplayer/item_service_summon_ops"),
  孩子 = require("script/singleplayer/item_service_child"),
  法宝 = require("script/singleplayer/item_service_artifact"),
  仙器升级 = require("script/singleplayer/item_service_immortal_upgrade"),
  护身符炼化 = require("script/singleplayer/item_service_protect_talisman_refine"),
  护符炼器 = require("script/singleplayer/item_service_talisman_forge"),
  宝石合成 = require("script/singleplayer/item_service_gem_merge"),
  宝石操作 = require("script/singleplayer/item_service_gem_ops"),
  宝宝装备 = require("script/singleplayer/item_service_baby_equip"),
  装备打造 = require("script/singleplayer/item_service_equip_craft"),
  护符培养 = require("script/singleplayer/item_service_talisman_train"),
  装备改造 = require("script/singleplayer/item_service_equip_modify"),
  装备特技 = require("script/singleplayer/item_service_equip_special"),
  套装炼化 = require("script/singleplayer/item_service_set_refine"),
  神兵仙器 = require("script/singleplayer/item_service_artifact_immortal"),
  佩饰重炼 = require("script/singleplayer/item_service_accessory_reforge"),
  召唤兽使用道具 = require("script/singleplayer/item_service_summon_item_use"),
  法宝补灵气 = require("script/singleplayer/item_service_artifact_spirit"),
  召唤兽饰品 = require("script/singleplayer/item_service_summon_accessory"),
  补给 = require("script/singleplayer/item_service_supply"),
  摆摊 = require("script/singleplayer/item_service_stall"),
  给予交易 = require("script/singleplayer/item_service_give_trade"),
  地煞星 = require("script/singleplayer/item_service_disha"),
  召唤兽道具后段 = require("script/singleplayer/item_service_summon_item_tail"),
  仓储 = require("script/singleplayer/item_service_storage"),
  宝箱对话 = require("script/singleplayer/item_service_chest_dialog")
}

local function 取包裹回包(存档, 账号, 角色, 道具列表)
  local 道具 = type(道具列表) == "table" and 道具列表 or (存档:读取道具(账号, 角色.数字id) or {})
  local 包裹 = {银子 = 角色.银子 or 0, 师贡 = 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 道具 = {}, 限制 = {}}
  for i = 1, 144 do
    包裹.道具[i] = 道具[i]
  end
  return {
    {序号 = 3501, 内容 = 包裹},
    {序号 = 3502, 内容 = {道具 = 包裹.道具}}
  }
end

local function 确保变身卡数据()
  if type(变身卡属性库) == "table" and type(变身卡名称表) == "table" then
    return true
  end
  local 候选 = {"script/game_data_center/变身卡属性", "script/game_data_center/变身卡属性库"}
  for i = 1, #候选 do
    pcall(require, 候选[i])
    if type(变身卡属性库) == "table" and type(变身卡名称表) == "table" then
      return true
    end
  end
  return false
end

local function 取卡片基础模型(名称)
  if type(名称) ~= "string" then
    return ""
  end
  local 模型 = 名称:gsub("属性卡$", ""):gsub("卡$", "")
  return type(变身卡名称表) == "table" and type(变身卡名称表[模型]) == "string" and 变身卡名称表[模型] or 模型
end

local function 构造单机卡片数据(卡片名称, 属性键, 序号, 数量)
  if not 确保变身卡数据() then
    return nil
  elseif type(卡片名称) ~= "string" or 卡片名称 == "" then
    return nil
  end
  local 属性索引 = type(属性键) == "string" and 属性键 ~= "" and 属性键 or 卡片名称:gsub("属性卡$", "卡")
  local 属性序号 = tonumber(序号 or 1) or 1
  local 属性组 = 变身卡属性库[属性索引]
  if type(属性组) ~= "table" or type(属性组[属性序号]) ~= "table" then
    return nil
  end
  return {
    名称 = 卡片名称,
    模型 = 取卡片基础模型(卡片名称),
    数量 = tonumber(数量 or 1) or 1,
    序号 = 属性序号,
    属性引索 = 属性索引,
    属性 = 深拷贝数据(属性组[属性序号])
  }
end

local function 计算卡册空位(角色)
  local 上限 = tonumber(type(角色) == "table" and 角色.卡册容量 or 20) or 20
  if 上限 <= 0 then
    上限 = 20
  end
  local 已占用 = type(角色) == "table" and type(角色.卡册列表) == "table" and #角色.卡册列表 or 0
  local 空位 = 上限 - 已占用
  return 空位 < 0 and 0 or 空位
end

local function 取封印卡片名称(模型)
  local 基础名 = tostring(模型 or "")
  if 基础名 == "" then
    return nil
  end
  if not 确保变身卡数据() then
    return 基础名 .. "卡"
  end
  local 候选 = {基础名 .. "卡", 基础名 .. "属性卡"}
  for i = 1, #候选 do
    local 名称 = 候选[i]
    if type(变身卡属性库[名称:gsub("属性卡$", "卡")]) == "table" then
      return 名称
    end
  end
  return 基础名 .. "卡"
end

local 生成物品唯一标识
local 生成装备默认基础属性
local 计算护身符属性数值
local 生成护身符洗练基础属性
local 佩饰分类使用性别要求
local 同步装备原型性别要求
local 取神兵仙器名称性别要求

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

  local function 补全道具唯一标识(道具)
    if type(道具) ~= "table" or 道具.名称 == nil then
      return 道具
    end
    local 标识 = tostring(道具.uuid or 道具.识别码 or "")
    if 标识 == "" then
      标识 = 生成物品唯一标识()
    end
    道具.uuid = 标识
    道具.识别码 = 标识
    return 道具
  end

  local function 确保单机好友数据(角色)
  角色.好友数据 = type(角色.好友数据) == "table" and 角色.好友数据 or {}
  角色.好友数据.好友 = type(角色.好友数据.好友) == "table" and 角色.好友数据.好友 or {}
  角色.好友数据.临时 = type(角色.好友数据.临时) == "table" and 角色.好友数据.临时 or {}
  角色.好友数据.最近 = type(角色.好友数据.最近) == "table" and 角色.好友数据.最近 or {}
  角色.好友数据.黑名单 = type(角色.好友数据.黑名单) == "table" and 角色.好友数据.黑名单 or {}
end

local function 写入最近联系人(角色, 内容)
  if type(角色) ~= "table" or type(内容) ~= "table" then
    return
  end
  确保单机好友数据(角色)
  local 目标id = tonumber(内容.id or 0) or 0
  if 目标id <= 0 then
    return
  end
  for i = #角色.好友数据.最近, 1, -1 do
    local 条目 = 角色.好友数据.最近[i]
    if type(条目) == "table" and (tonumber(条目.id or 0) or 0) == 目标id then
      table.remove(角色.好友数据.最近, i)
      break
    end
  end
  table.insert(角色.好友数据.最近, 1, {
    id = 目标id,
    名称 = tostring(内容.名称 or ("玩家" .. tostring(目标id))),
    等级 = tonumber(内容.等级 or 0) or 0,
    模型 = tostring(内容.模型 or "逍遥生"),
    种族 = tostring(内容.种族 or "人"),
    性别 = tostring(内容.性别 or "男"),
    转生 = tonumber(内容.转生 or 0) or 0,
    飞升 = 内容.飞升,
    称谓 = tostring(内容.称谓 or "本地联系人"),
    帮派 = tostring(内容.帮派 or ""),
    好友度 = tonumber(内容.好友度 or 0) or 0
  })
  while #角色.好友数据.最近 > 20 do
    table.remove(角色.好友数据.最近)
  end
end

local 坐骑初值上限表 = {
  ["一坐骑"] = {灵性 = 6, 力量 = 18, 根骨 = 6},
  ["二坐骑"] = {灵性 = 6, 力量 = 12, 根骨 = 12},
  ["三坐骑"] = {灵性 = 18, 力量 = 6, 根骨 = 6},
  ["四坐骑"] = {灵性 = 12, 力量 = 6, 根骨 = 12},
  ["五坐骑"] = {灵性 = 6, 力量 = 6, 根骨 = 18},
  ["六坐骑"] = {
    人 = {灵性 = 6, 力量 = 0, 根骨 = 24},
    魔 = {灵性 = 0, 力量 = 24, 根骨 = 6},
    仙 = {灵性 = 24, 力量 = 0, 根骨 = 6},
    龙 = {灵性 = 0, 力量 = 12, 根骨 = 18},
    鬼 = {灵性 = 0, 力量 = 12, 根骨 = 18}
  }
}

local function 取坐骑初值上限(坐骑)
  if type(坐骑) ~= "table" then
    return {灵性 = 0, 力量 = 0, 根骨 = 0}
  end
  local 配置 = 坐骑初值上限表[tostring(坐骑.模型 or "")]
  if type(配置) == "table" then
    if tostring(坐骑.模型 or "") == "六坐骑" then
      配置 = 配置[tostring(坐骑.种族 or "")] or 配置.人 or 配置.鬼
    end
    return {
      灵性 = tonumber(配置.灵性 or 0) or 0,
      力量 = tonumber(配置.力量 or 0) or 0,
      根骨 = tonumber(配置.根骨 or 0) or 0
    }
  end
  return {
    灵性 = tonumber(坐骑.初灵性 or 坐骑.灵性 or 0) or 0,
    力量 = tonumber(坐骑.初力量 or 坐骑.力量 or 0) or 0,
    根骨 = tonumber(坐骑.初根骨 or 坐骑.根骨 or 0) or 0
  }
end

local function 取坐骑等级上限(角色, 坐骑)
  local 角色等级 = tonumber(type(角色) == "table" and 角色.等级 or 0) or 0
  local 上限 = math.max(100, 角色等级)
  if type(坐骑) == "table" and 坐骑.点化 ~= nil then
    上限 = math.max(上限, 120)
  end
  return 上限
end

local function 取坐骑经验需求(等级, 当前最大经验)
  local 当前值 = tonumber(当前最大经验 or 0) or 0
  if 当前值 > 0 then
    return 当前值
  end
  local 当前等级 = tonumber(等级 or 0) or 0
  return math.max(200, 200 + 当前等级 * 60)
end

local function 取坐骑技能熟练上限(坐骑)
  if type(坐骑) == "table" and 坐骑.点化 ~= nil then
    return 120000
  end
  return 100000
end

local function 构造月卡刷新数据(角色)
  local 截止 = tonumber(type(角色) == "table" and 角色.月卡时间限制 or 0) or 0
  return {
    每日月卡奖励 = tonumber(type(角色) == "table" and 角色.月卡领取 or 0) or 0,
    修罗 = tonumber(type(角色) == "table" and 角色.修罗 or 0) or 0,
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

local 高级随机变身卡池 = {"精卫", "迦楼罗王", "冥灵妃子", "龙马", "画皮娘子", "金不换", "赭炎", "当康", "吉祥果", "松鼠", "孔雀明王", "剑精灵", "狮蝎", "哥俩好"}
local 神兽随机变身卡池 = {"五叶", "垂云叟", "颜如玉", "浪淘沙", "范式之魂", "年兽", "画中仙"}

local function 构造随机变身卡道具(神兽)
  if not 确保变身卡数据() then
    return nil, "当前缺少变身卡配置，暂时无法生成变身卡。"
  end
  local 名称池 = 神兽 and 神兽随机变身卡池 or 高级随机变身卡池
  if type(名称池) ~= "table" or #名称池 == 0 then
    return nil, "当前没有可用的随机变身卡池。"
  end
  local 模型 = 名称池[math.random(1, #名称池)]
  local 属性索引 = 模型 .. "卡"
  local 属性组 = 变身卡属性库[属性索引]
  if type(属性组) ~= "table" or #属性组 == 0 then
    return nil, "当前变身卡属性配置异常。"
  end
  local 属性卡 = math.random(1, 100) <= 50
  local 卡片名称 = 模型 .. (属性卡 and "属性卡" or "卡")
  local 新卡 = 构造单机卡片数据(卡片名称, 属性索引, math.random(1, #属性组), 1)
  if type(新卡) ~= "table" then
    return nil, "当前变身卡生成失败。"
  end
  新卡.总类 = 5
  新卡.分类 = 属性卡 and 2 or 1
  新卡.可叠加 = false
  local 标识 = 生成物品唯一标识()
  新卡.uuid = 标识
  新卡.识别码 = 标识
  return 新卡
end

local function 计算孩子装备属性(孩子)
  if type(孩子) ~= "table" then
    return
  end
  孩子.装备数据 = type(孩子.装备数据) == "table" and 孩子.装备数据 or {}
  孩子.装备属性 = {气质 = 0, 悟性 = 0, 智力 = 0, 耐力 = 0, 内力 = 0}
  for i = 1, 4 do
    local 装备 = 孩子.装备数据[i]
    if type(装备) == "table" and type(装备.基础属性) == "table" then
      for n = 1, #装备.基础属性 do
        local 属性 = 装备.基础属性[n]
        local 类型 = type(属性) == "table" and 属性.类型 or nil
        local 数值 = tonumber(type(属性) == "table" and 属性.数值 or 0) or 0
        if 类型 ~= nil and 孩子.装备属性[类型] ~= nil then
          孩子.装备属性[类型] = 孩子.装备属性[类型] + 数值
        end
      end
    end
  end
end

local function 计算孩子评价(孩子)
  if type(孩子) ~= "table" then
    return
  end
  孩子.装备属性 = type(孩子.装备属性) == "table" and 孩子.装备属性 or {气质 = 0, 悟性 = 0, 智力 = 0, 耐力 = 0, 内力 = 0}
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

local function 同步角色孩子参战数据(角色)
  if type(角色) ~= "table" then
    return
  end
  角色.孩子技能 = nil
  角色.孩子参战数据 = nil
  if type(角色.孩子列表) ~= "table" then
    return
  end
  for i = 1, #角色.孩子列表 do
    local 孩子 = 角色.孩子列表[i]
    if type(孩子) == "table" and 孩子.参战 ~= nil then
      角色.孩子技能 = type(孩子.技能) == "table" and 深拷贝数据(孩子.技能) or {}
      角色.孩子参战数据 = {
        性别 = 孩子.性别,
        名称 = 孩子.名称,
        评价 = 孩子.评价,
        亲密 = 孩子.亲密,
        孝心 = 孩子.孝心
      }
      if type(孩子.装备数据) == "table" and type(孩子.装备数据[1]) == "table" then
        角色.孩子参战数据.武器 = 孩子.装备数据[1].名称
      end
      return
    end
  end
end

local function 校验孩子装备穿戴条件(装备, 孩子)
  if type(装备) ~= "table" or type(孩子) ~= "table" then
    return false
  end
  if tonumber(装备.分类 or 0) == 1 and type(装备.种类) == "string" and 装备.种类 ~= "" then
    local 职业映射 = {
      ["琴"] = "琴",
      ["剑"] = "剑舞",
      ["书"] = "书画",
      ["扇"] = "兵法"
    }
    local 需要职业 = 职业映射[装备.种类]
    if 需要职业 ~= nil and 孩子.职业 ~= nil and 孩子.职业 ~= 需要职业 then
      return "职业不符无法佩戴"
    end
  end
  if type(装备.性别要求) == "string" and 装备.性别要求 ~= "" and type(孩子.性别) == "string" and 孩子.性别 ~= 装备.性别要求 then
    return "性别不符无法佩戴"
  end
  return true
end

local function 取恢复数值(道具)
  local 名称 = 道具.名称 or ""
  local 恢复表 = {
    香草 = 1500,
    黑山药 = 1500,
    草果 = 2000,
    七叶莲 = 2000,
    金针 = 2800,
    八角莲叶 = 2800,
    天青地白 = 3200,
    水黄莲 = 3800,
    月见草 = 3800,
    凤凰尾 = 4500,
    紫丹罗 = 4500,
    百色花 = 5200,

    大还丹 = 6000,
    羚羊角 = 6000,
    金创药 = 7000,
    黑玉断续膏 = 7500,
    紫石英 = 7500,
    百兽灵丸 = 7500,
    归神散 = 8500,
    还灵水 = 8500,
    丹桂丸 = 10000,
    风水混元丹 = 12000,
    灵翼天香 = 12000,
    定神香 = 18000,

    麝香散 = 1800,
    十香返生丸 = 1800,
    丁香水 = 1800,
    绿烟丸 = 1800,
    血珊瑚 = 1800,
    地狱灵芝 = 2800,
    黑蟒牙 = 4000,
    定魂香 = 10000,
    双面佳人 = 10000,
    硫磺草 = 10500,
    天香迷花 = 12000,
    九龙散 = 12000,

    鬼切草 = 6000,
    仙狐涎 = 6000,
    和合散 = 6000,
    佛手 = 7000,
    羊脂仙露 = 7000,
    白药 = 8000,
    曼陀罗花 = 8000,
    天龙水 = 9000,
    旋复花 = 9000,
    九转龙涎香 = 10000,
    灵芝 = 11000,

    千年灵花 = 15000,
    血烟石 = 15000,
    千年沉香 = 17000,
    千年熊胆 = 17000,
    火凤之睛 = 18000,
    仙鹿茸 = 18000,
    青月灵草 = 20000,
    海蓝石 = 20000,
    龙之心屑 = 22000,
    无常丹 = 24000,
    九花玉露丸 = 24000,
    玫瑰仙叶 = 24000,
    千年血参 = 26000,
    修罗玉 = 26000,
    二十一味清目丸 = 28000,
    夜叉石 = 28000,
    红雪散 = 22000,
    清风白雪 = 24000,
    五龙圣丹 = 30000
  }
  return 恢复表[名称] or 3000
end

生成物品唯一标识 = function()
  return tostring(os.time() or 0) .. "_" .. tostring(math.random(100000, 9999999))
end

local function 生成临时识别码()
  return 生成物品唯一标识()
end

local function 查找单机可消耗道具格子(存档, 账号, 角色ID, 道具名称)
  local 道具列表 = 存档:读取道具(账号, 角色ID) or {}
  for i = 1, 144 do
    local 道具 = 道具列表[i]
    if type(道具) == "table" and 道具.名称 == 道具名称 and (tonumber(道具.数量 or 1) or 1) > 0 then
      return i
    end
  end
  return 0
end

local function 检查单机名称是否重复(存档, 当前账号, 当前角色ID, 名称)
  local 目标名称 = tostring(名称 or "")
  if 目标名称 == "" then
    return true
  end
  local 列表 = 存档:取角色列表(当前账号) or {}
  for i = 1, #列表 do
    local 角色 = 列表[i]
    local 角色ID = tonumber(type(角色) == "table" and (角色.数字id or 角色.ID) or 0) or 0
    local 角色名 = type(角色) == "table" and tostring(角色.名称 or "") or ""
    if 角色名 == 目标名称 and 角色ID ~= 当前角色ID then
      return true
    end
  end
  return false
end

local function 构造简易摊位商品(名称, 价格, 数量, 扩展)
  local 道具 = {
    名称 = 名称,
    价格 = tonumber(价格 or 0) or 0,
    数量 = tonumber(数量 or 1) or 1
  }
  if type(扩展) == "table" then
    for k, v in pairs(扩展) do
      道具[k] = v
    end
  end
  return 道具
end

local function 取召唤兽经验需求(等级, 点化, 当前最大经验)
  if type(Q_召唤兽经验库) == "table" or type(Q_召唤兽飞升经验库) == "table" then
    local 表 = 点化 ~= nil and Q_召唤兽飞升经验库 or Q_召唤兽经验库
    if type(表) == "table" then
      return tonumber(表[(tonumber(等级) or 0) + 1] or 当前最大经验 or 2 ^ 31 - 1) or (tonumber(当前最大经验) or (2 ^ 31 - 1))
    end
  end
  local 基础 = tonumber(当前最大经验 or 0) or 0
  if 基础 <= 0 then
    基础 = 80
  end
  return math.floor(基础 * 1.08 + 120)
end

local function 召唤兽已到等级上限(宝宝)
  if type(宝宝) ~= "table" then
    return true
  end
  if 宝宝.点化 == nil then
    if (tonumber(宝宝.转生 or 0) or 0) == 0 and (tonumber(宝宝.等级 or 0) or 0) >= 100 then
      宝宝.当前经验 = math.min(tonumber(宝宝.当前经验 or 0) or 0, tonumber(宝宝.最大经验 or 0) or 0)
      return true
    elseif (tonumber(宝宝.转生 or 0) or 0) == 1 and (tonumber(宝宝.等级 or 0) or 0) >= 120 then
      宝宝.当前经验 = math.min(tonumber(宝宝.当前经验 or 0) or 0, tonumber(宝宝.最大经验 or 0) or 0)
      return true
    elseif (tonumber(宝宝.转生 or 0) or 0) == 2 and (tonumber(宝宝.等级 or 0) or 0) >= 140 then
      宝宝.当前经验 = math.min(tonumber(宝宝.当前经验 or 0) or 0, tonumber(宝宝.最大经验 or 0) or 0)
      return true
    elseif (tonumber(宝宝.转生 or 0) or 0) == 3 and (tonumber(宝宝.等级 or 0) or 0) >= 170 then
      宝宝.当前经验 = math.min(tonumber(宝宝.当前经验 or 0) or 0, tonumber(宝宝.最大经验 or 0) or 0)
      return true
    end
  else
    if (tonumber(宝宝.等级 or 0) or 0) >= 200 then
      return true
    end
  end
  return false
end

local function 召唤兽增加经验(宝宝, 数额)
  if type(宝宝) ~= "table" then
    return false, 0, 0
  end
  if 召唤兽已到等级上限(宝宝) then
    return false, 0, 0
  end
  local 实际数额 = tonumber(数额 or 0) or 0
  if 实际数额 <= 0 then
    return false, 0, 0
  end
  宝宝.当前经验 = (tonumber(宝宝.当前经验 or 0) or 0) + 实际数额
  宝宝.最大经验 = tonumber(宝宝.最大经验 or 0) or 0
  if 宝宝.最大经验 <= 0 then
    宝宝.最大经验 = 取召唤兽经验需求(tonumber(宝宝.等级 or 0) or 0, 宝宝.点化, 宝宝.最大经验)
  end
  local 升级次数 = 0
  local 防卡死 = 0
  while 宝宝.当前经验 >= 宝宝.最大经验 and 防卡死 < 180 do
    防卡死 = 防卡死 + 1
    if 召唤兽已到等级上限(宝宝) then
      break
    end
    宝宝.等级 = (tonumber(宝宝.等级 or 0) or 0) + 1
    宝宝.根骨 = (tonumber(宝宝.根骨 or 0) or 0) + 1
    宝宝.灵性 = (tonumber(宝宝.灵性 or 0) or 0) + 1
    宝宝.力量 = (tonumber(宝宝.力量 or 0) or 0) + 1
    宝宝.敏捷 = (tonumber(宝宝.敏捷 or 0) or 0) + 1
    宝宝.潜力 = (tonumber(宝宝.潜力 or 0) or 0) + 4
    宝宝.亲密度 = math.min(50000000, (tonumber(宝宝.亲密度 or 0) or 0) + (tonumber(宝宝.等级 or 0) or 0) * 15)
    宝宝.忠诚度 = 100
    宝宝.当前经验 = 宝宝.当前经验 - 宝宝.最大经验
    宝宝.最大经验 = 取召唤兽经验需求(tonumber(宝宝.等级 or 0) or 0, 宝宝.点化, 宝宝.最大经验)
    升级次数 = 升级次数 + 1
  end
  return true, 实际数额, 升级次数
end

local function 取元气丹成长值(宝宝, 名称)
  if type(宝宝) ~= "table" then
    return nil
  end
  local 模型 = 宝宝.模型
  if 名称 == "超级元气丹" and type(Q_元气丹成长1) == "table" and Q_元气丹成长1[模型] ~= nil then
    return tonumber(Q_元气丹成长1[模型]) or nil
  end
  if type(Q_元气丹成长) == "table" and Q_元气丹成长[模型] ~= nil then
    return tonumber(Q_元气丹成长[模型]) or nil
  end
  local 当前 = tonumber(宝宝.元气丹 or 0) or 0
  if 名称 == "超级元气丹" then
    return math.max(当前, 0.02)
  end
  return math.max(当前, 0.01)
end

local function 取可用染色信息(模型)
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

local function 尝试更新召唤兽染色(宝宝, 概率)
  if type(宝宝) ~= "table" then
    return false
  end
  if math.random(1, 100) > (tonumber(概率 or 50) or 50) then
    return false
  end
  local 列表 = 取可用染色信息(宝宝.模型)
  if type(列表) ~= "table" or #列表 == 0 then
    return false
  end
  local 染色 = 列表[math.random(1, #列表)]
  if type(染色) ~= "table" then
    return false
  end
  宝宝.染色方案 = 染色.方案
  local 序号 = tonumber(染色.序号 or 1) or 1
  宝宝.染色组 = {[1] = 序号, [2] = 序号, [3] = 序号}
  return true
end

local function 刷新召唤兽基础属性(宝宝)
  if type(宝宝) ~= "table" then
    return
  end
  local 原最大气血 = tonumber(宝宝.最大气血 or 0) or 0
  local 原最大魔法 = tonumber(宝宝.最大魔法 or 0) or 0
  local 成长 = tonumber(宝宝.成长 or 0) or 0
  local 等级 = tonumber(宝宝.等级 or 0) or 0
  local 初血 = tonumber(宝宝.初血 or 0) or 0
  local 初法 = tonumber(宝宝.初法 or 0) or 0
  local 初攻 = tonumber(宝宝.初攻 or 0) or 0
  local 初敏 = tonumber(宝宝.初敏 or 0) or 0
  local 根骨 = tonumber(宝宝.根骨 or 0) or 0
  local 灵性 = tonumber(宝宝.灵性 or 0) or 0
  local 力量 = tonumber(宝宝.力量 or 0) or 0
  local 敏捷 = tonumber(宝宝.敏捷 or 0) or 0
  宝宝.最大气血 = math.ceil(成长 * 等级 * (0.7 * 初血 + 根骨) + 初血)
  宝宝.最大魔法 = math.ceil(成长 * 等级 * (0.7 * 初法 + 灵性) + 初法)
  宝宝.伤害 = math.ceil(成长 * 0.2 * 等级 * (0.7 * 初攻 + 力量) + 初攻)
  宝宝.速度 = math.ceil((敏捷 + 初敏) * 成长)
  宝宝.最大经验 = 取召唤兽经验需求(等级, 宝宝.点化, 宝宝.最大经验)
  if 原最大气血 > 0 and 宝宝.最大气血 > 原最大气血 then
    宝宝.气血 = (tonumber(宝宝.气血 or 0) or 0) + (宝宝.最大气血 - 原最大气血)
  end
  if 原最大魔法 > 0 and 宝宝.最大魔法 > 原最大魔法 then
    宝宝.魔法 = (tonumber(宝宝.魔法 or 0) or 0) + (宝宝.最大魔法 - 原最大魔法)
  end
  宝宝.气血 = math.max(0, math.min(tonumber(宝宝.气血 or 宝宝.最大气血 or 0) or 0, 宝宝.最大气血))
  宝宝.魔法 = math.max(0, math.min(tonumber(宝宝.魔法 or 宝宝.最大魔法 or 0) or 0, 宝宝.最大魔法))
end

local 召唤兽模板缓存 = nil

深拷贝数据 = function(数据, 已拷贝)
  if type(数据) ~= "table" then
    return 数据
  end
  已拷贝 = 已拷贝 or {}
  if 已拷贝[数据] ~= nil then
    return 已拷贝[数据]
  end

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

local function 取召唤兽模板数据(模型)
  if 模型 == nil then
    return nil
  end
  if type(大话宝宝库) == "function" then
    local 成功, 数据 = pcall(大话宝宝库, 模型)
    if 成功 and type(数据) == "table" and 数据.初血 ~= nil then
      return 深拷贝数据(数据)
    end
  end
  if 召唤兽模板缓存 == nil then
    召唤兽模板缓存 = false
    local 路径候选 = {
      "河马服务端源码/script/大话数据库/宝宝库.lua",
      "../河马服务端源码/script/大话数据库/宝宝库.lua"
    }
    for i = 1, #路径候选 do
      local 路径 = 路径候选[i]
      local 文件 = io.open(路径, "r")
      if 文件 ~= nil then
        文件:close()
        local 块, 错误 = loadfile(路径)
        if 块 ~= nil then
          local 执行成功 = pcall(块)
          if 执行成功 and type(大话宝宝库) == "function" then
            召唤兽模板缓存 = true
            break
          end
        end
      end
    end
  end
  if type(大话宝宝库) == "function" then
    local 成功, 数据 = pcall(大话宝宝库, 模型)
    if 成功 and type(数据) == "table" and 数据.初血 ~= nil then
      return 深拷贝数据(数据)
    end
  end
  return nil
end

local function 应用召唤兽模板重置(宝宝, 模板, 选项)
  if type(宝宝) ~= "table" or type(模板) ~= "table" then
    return false
  end
  选项 = type(选项) == "table" and 选项 or {}
  local 龙之骨 = type(宝宝.龙之骨) == "table" and 宝宝.龙之骨 or {次数 = 0, 初血 = 0, 初法 = 0, 初攻 = 0, 初敏 = 0}
  local 保留转生 = 选项.保留转生 == true
  local 保留轮回 = 选项.保留轮回 == true
  local 保留飞升 = 选项.保留飞升 == true
  local 保留点化 = 选项.保留点化 == true
  local 原转生 = tonumber(宝宝.转生 or 0) or 0
  local 原轮回 = tonumber(宝宝.轮回 or 0) or 0
  local 原飞升 = tonumber(宝宝.飞升 or 0) or 0
  宝宝.初血 = tonumber(模板.初血 or 0) or 0
  宝宝.初法 = tonumber(模板.初法 or 0) or 0
  宝宝.初攻 = tonumber(模板.初攻 or 0) or 0
  宝宝.初敏 = tonumber(模板.初敏 or 0) or 0
  宝宝.成长 = tonumber(模板.成长 or 0) or 0
  宝宝.类型 = 模板.类型 or 宝宝.类型
  宝宝.金 = 模板.金 or 0
  宝宝.木 = 模板.木 or 0
  宝宝.水 = 模板.水 or 0
  宝宝.火 = 模板.火 or 0
  宝宝.土 = 模板.土 or 0
  宝宝.技能格子 = tonumber(模板.初始技能格子 or 宝宝.技能格子 or 1) or 1
  宝宝.已开格子 = tonumber(宝宝.已开格子 or 宝宝.技能格子 or 模板.初始技能格子 or 1) or 1
  宝宝.天生技能 = 深拷贝数据(模板.天生技能 or {})
  宝宝.天生抗性 = 深拷贝数据(模板.天生抗性 or {})
  宝宝.初血 = 宝宝.初血 + (tonumber(龙之骨.初血 or 0) or 0)
  宝宝.初法 = 宝宝.初法 + (tonumber(龙之骨.初法 or 0) or 0)
  宝宝.初攻 = 宝宝.初攻 + (tonumber(龙之骨.初攻 or 0) or 0)
  宝宝.初敏 = 宝宝.初敏 + (tonumber(龙之骨.初敏 or 0) or 0)
  宝宝.成长 = 宝宝.成长 + (tonumber(龙之骨.次数 or 0) or 0) * 0.01
  if not 保留转生 then
    宝宝.转生 = 0
  end
  if not 保留轮回 then
    宝宝.轮回 = nil
    宝宝.轮回属性 = nil
  end
  if not 保留飞升 then
    宝宝.飞升 = nil
    宝宝.飞升初值 = nil
  end
  if not 保留点化 then
    宝宝.点化 = nil
  end
  宝宝.等级 = 保留转生 and (tonumber(宝宝.等级 or 0) or 0) or 0
  宝宝.当前经验 = 0
  宝宝.根骨 = 0
  宝宝.灵性 = 0
  宝宝.力量 = 0
  宝宝.敏捷 = 0
  宝宝.潜力 = 0
  宝宝.元气丹 = nil
  if 保留转生 then
    宝宝.成长 = 宝宝.成长 + 原转生 * 0.1
    if 保留轮回 then
      宝宝.成长 = 宝宝.成长 + 原轮回 * 0.01
    end
    if 保留飞升 then
      if 原飞升 == 1 then
        宝宝.成长 = 宝宝.成长 + 0.1
      elseif 原飞升 > 1 then
        宝宝.成长 = 宝宝.成长 + 0.15
      end
    end
  end
  return true
end

local function 构造召唤兽认证码()
  return tostring(os.time()) .. "_" .. tostring(math.random(1000, 9999999))
end

local function 构造新召唤兽(模型)
  local 模板 = 取召唤兽模板数据(模型)
  if type(模板) ~= "table" then
    return nil, "未找到对应的召唤兽模板。"
  end
  local 宝宝 = {
    名称 = 模型,
    模型 = 模型,
    认证码 = 构造召唤兽认证码(),
    忠诚度 = 100,
    亲密度 = 0,
    技能 = {},
    内丹 = {},
    龙之骨 = {次数 = 0, 初血 = 0, 初法 = 0, 初攻 = 0, 初敏 = 0}
  }
  应用召唤兽模板重置(宝宝, 模板, {})
  宝宝.名称 = 模型
  宝宝.模型 = 模型
  宝宝.认证码 = 宝宝.认证码 or 构造召唤兽认证码()
  宝宝.忠诚度 = tonumber(宝宝.忠诚度 or 100) or 100
  宝宝.亲密度 = tonumber(宝宝.亲密度 or 0) or 0
  宝宝.技能 = type(宝宝.技能) == "table" and 宝宝.技能 or {}
  宝宝.内丹 = type(宝宝.内丹) == "table" and 宝宝.内丹 or {}
  刷新召唤兽基础属性(宝宝)
  宝宝.气血 = tonumber(宝宝.最大气血 or 宝宝.气血 or 0) or 0
  宝宝.魔法 = tonumber(宝宝.最大魔法 or 宝宝.魔法 or 0) or 0
  return 宝宝
end

local function 取召唤兽内丹经验需求(等级, 点化, 当前最大经验)
  local 表 = 点化 ~= nil and Q_飞升内丹经验库 or Q_内丹经验库
  if type(表) == "table" then
    local 数值 = tonumber(表[(tonumber(等级 or 0) or 0) + 1] or 0) or 0
    if 数值 > 0 then
      return 数值
    end
  end
  local 基础 = tonumber(当前最大经验 or 0) or 0
  if 基础 <= 0 then
    基础 = 1000
  end
  return math.floor(基础 * 1.15 + 500)
end

local function 添加召唤兽内丹经验(宝宝, 内丹编号, 数额)
  if type(宝宝) ~= "table" or type(宝宝.内丹) ~= "table" or type(宝宝.内丹[内丹编号]) ~= "table" then
    return false, 0, nil
  end
  local 内丹 = 宝宝.内丹[内丹编号]
  local 内丹转生 = tonumber(内丹.转生 or 0) or 0
  local 召唤兽转生 = tonumber(宝宝.转生 or 0) or 0
  if 内丹.点化 ~= nil then
    内丹转生 = 内丹转生 + 1
  end
  if 宝宝.点化 ~= nil then
    召唤兽转生 = 召唤兽转生 + 1
  end
  local 宝宝等级 = tonumber(宝宝.等级 or 0) or 0
  local 内丹等级 = tonumber(内丹.等级 or 0) or 0
  if 内丹转生 > 召唤兽转生 or (内丹转生 == 召唤兽转生 and 内丹等级 >= 宝宝等级) then
    return false, 0, nil
  end
  内丹.经验 = (tonumber(内丹.经验 or 0) or 0) + (tonumber(数额 or 0) or 0)
  local 防卡死 = 0
  local 提升次数 = 0
  local 最大经验 = 取召唤兽内丹经验需求(内丹.等级, 内丹.点化, 内丹.最大经验)
  local 内丹转生等级 = {100, 120, 140, 170, 999}
  while 内丹.经验 >= 最大经验 and 防卡死 < 171 do
    防卡死 = 防卡死 + 1
    内丹.经验 = 内丹.经验 - 最大经验
    内丹.等级 = (tonumber(内丹.等级 or 0) or 0) + 1
    提升次数 = 提升次数 + 1
    if 内丹转生 == 召唤兽转生 and (tonumber(内丹.等级 or 0) or 0) >= 宝宝等级 then
      if 召唤兽转生 == 3 and (tonumber(内丹.等级 or 0) or 0) >= 170 then
        内丹.等级 = 170
        内丹.经验 = 0
      elseif 召唤兽转生 == 4 and (tonumber(内丹.等级 or 0) or 0) >= 200 then
        内丹.等级 = 200
        内丹.经验 = 0
      end
      break
    elseif (tonumber(内丹.等级 or 0) or 0) > (内丹转生等级[内丹转生 + 1] or 999) then
      if 内丹转生 < 3 then
        内丹.等级 = 1
        内丹转生 = 内丹转生 + 1
        内丹.转生 = 内丹转生
      elseif 召唤兽转生 == 4 and 内丹转生 == 3 then
        内丹转生 = 内丹转生 + 1
        内丹.等级 = 1
        内丹.点化 = 1
      end
    end
    最大经验 = 取召唤兽内丹经验需求(内丹.等级, 内丹.点化, 内丹.最大经验)
  end
  内丹.最大经验 = 取召唤兽内丹经验需求(内丹.等级, 内丹.点化, 内丹.最大经验)
  宝宝.内丹[内丹编号] = 内丹
  return true, 提升次数, 内丹
end

local function 取召唤兽技能名称(技能)
  if type(技能) == "table" then
    return 技能.名称
  end
  return 技能
end

local function 添加召唤兽普通技能(宝宝, 技能名)
  if type(宝宝) ~= "table" or 技能名 == nil or 技能名 == "" then
    return false, "#Y/技能数据异常。"
  end
  宝宝.技能 = type(宝宝.技能) == "table" and 宝宝.技能 or {}
  宝宝.已开格子 = tonumber(宝宝.已开格子 or 0) or 0
  if #宝宝.技能 >= 宝宝.已开格子 then
    return false, "#Y/当前技能格子尚未学习技能！"
  elseif #宝宝.技能 >= 8 then
    return false, "#Y/该召唤兽技能数量已达上限！"
  end
  for i = 1, #宝宝.技能 do
    if 取召唤兽技能名称(宝宝.技能[i]) == 技能名 then
      return false, "#Y/该召唤兽已经拥有该技能。"
    end
  end
  local 技能对象 = {名称 = 技能名}
  宝宝.技能[#宝宝.技能 + 1] = 技能对象
  if 技能名 == "？？？" then
    宝宝.问号修炼 = type(宝宝.问号修炼) == "table" and 宝宝.问号修炼 or {}
    宝宝.问号修炼[#宝宝.技能] = {经验 = 0}
  end
  return true, nil, 技能对象
end

local function 添加召唤兽天生技能(宝宝, 技能名)
  if type(宝宝) ~= "table" or 技能名 == nil or 技能名 == "" then
    return false, "#Y/技能数据异常。"
  end
  宝宝.天生技能 = type(宝宝.天生技能) == "table" and 宝宝.天生技能 or {}
  for i = 1, #宝宝.天生技能 do
    if 宝宝.天生技能[i] == 技能名 then
      return false, "#G/" .. tostring(宝宝.名称 or "召唤兽") .. "#Y/已经拥有该技能！"
    end
  end
  宝宝.天生技能[#宝宝.天生技能 + 1] = 技能名
  return true
end

local function 取召唤兽技能冲突组(技能名)
  local 冲突组 = {
    {"绝境逢生", "妙手回春"},
    {"化无", "遗患", "强化悬刃", "强化遗患", "悬刃"},
    {"将死", "遗产", "天地同寿", "视死如归", "作鸟兽散"},
    {"春风拂面", "当头棒喝"},
    {"双管齐下", "讨命"},
    {"春回大地", "春意盎然"},
    {"兵临城下", "背水一战"},
    {"涅槃", "吉人天相"},
    {"潮鸣电掣", "帐饮东都", "源泉万斛", "神工鬼力", "倍道兼行", "高级帐饮东都", "高级源泉万斛", "高级神工鬼力", "高级倍道兼行", "蹒跚"},
    {"义之金叶神", "仁之木叶神", "信之土叶神", "智之水叶神", "礼之火叶神", "鬼神莫测", "神出鬼没", "大隐于朝"},
    {"进退自如", "以退为进"},
    {"分花拂柳", "高级分裂攻击", "分裂攻击"},
    {"朗月清风", "灵犀诀", "金铭诀", "木灵诀", "厚土诀", "烈火诀", "沧海诀"},
    {"高级清明术", "高级脱困术", "高级强心术", "清明术", "脱困术", "强心术"},
    {"高级慈乌反哺", "慈乌反哺", "高级反哺之私", "反哺之私"},
    {"回源", "报复"},
    {"炊金镶玉", "枯木逢春", "如人饮水", "烽火燎原", "西天净土", "万籁俱寂"},
    {"仙风道骨", "妙手仁心"},
    {"封印", "混乱"},
    {"天魔要诀", "分光要诀", "青面要诀", "小楼要诀"}
  }
  for i = 1, #冲突组 do
    for n = 1, #冲突组[i] do
      if 冲突组[i][n] == 技能名 then
        return 冲突组[i]
      end
    end
  end
  return nil
end

local function 技能池排重(技能池, 宝宝)
  local 可选 = {}
  for i = 1, #技能池 do
    local 技能名 = 技能池[i]
    local 已有 = false
    if type(宝宝) == "table" and type(宝宝.技能) == "table" then
      for n = 1, #宝宝.技能 do
        if 取召唤兽技能名称(宝宝.技能[n]) == 技能名 then
          已有 = true
          break
        end
      end
    end
    if not 已有 then
      可选[#可选 + 1] = 技能名
    end
  end
  return 可选
end

local function 取随机召唤兽技能(技能池, 宝宝)
  local 可选 = 技能池排重(技能池, 宝宝)
  if #可选 == 0 then
    return nil
  end
  return 可选[math.random(1, #可选)]
end

local function 取随机高级兽诀技能(宝宝)
  local 属性 = type(宝宝) == "table" and 宝宝 or {}
  local 技能池 = {"炊金镶玉", "枯木逢春", "西天净土", "如人饮水", "烽火燎原", "万籁俱寂", "高级慈乌反哺", "高级反哺之私", "视死如归", "高级神工鬼力", "高级倍道兼行", "高级帐饮东都", "高级源泉万斛", "妙手回春", "扶伤", "朗月清风", "金铭诀", "厚土诀", "木灵诀", "沧海诀", "烈火诀", "遗患", "悬刃", "取之有道", "一鸣惊人", "高级清明术", "高级脱困术", "高级强心术", "讨命", "回源", "报复", "进退自如", "审时度势", "吉人天相", "牵制", "恨仙", "怒仙", "春风拂面"}
  if (tonumber(属性.力量 or 0) or 0) >= 450 then
    技能池[#技能池 + 1] = "分花拂柳"
    技能池[#技能池 + 1] = "高级分裂攻击"
  end
  if (tonumber(属性.根骨 or 0) or 0) >= 450 then
    技能池[#技能池 + 1] = "舍生取义"
  end
  if (tonumber(属性.金 or 0) or 0) >= 50 then
    技能池[#技能池 + 1] = "义之金叶神"
  end
  if (tonumber(属性.木 or 0) or 0) >= 50 then
    技能池[#技能池 + 1] = "仁之木叶神"
    技能池[#技能池 + 1] = "大隐于朝"
  end
  if (tonumber(属性.水 or 0) or 0) >= 50 then
    技能池[#技能池 + 1] = "智之水叶神"
    技能池[#技能池 + 1] = "神出鬼没"
  end
  if (tonumber(属性.火 or 0) or 0) >= 50 then
    技能池[#技能池 + 1] = "礼之火叶神"
    技能池[#技能池 + 1] = "鬼神莫测"
  end
  if (tonumber(属性.土 or 0) or 0) >= 50 then
    技能池[#技能池 + 1] = "信之土叶神"
  end
  return 取随机召唤兽技能(技能池, 宝宝)
end

local function 取随机低级兽诀技能(宝宝)
  local 技能池 = {"帐饮东都", "源泉万斛", "神工鬼力", "倍道兼行", "天魔要诀", "分光要诀", "青面要诀", "小楼要诀", "分裂攻击", "慈乌反哺", "反哺之私", "仙风道骨", "妙手仁心", "封印", "混乱", "忠诚", "大义", "自医", "遗产", "闪现", "清明术", "脱困术", "强心术", "以退为进", "清风拂面", "蹒跚"}
  return 取随机召唤兽技能(技能池, 宝宝)
end

local function 取随机终极兽诀技能(宝宝)
  local 技能池 = {"夺魂索命", "绝境逢生", "夺魂索命", "子虚乌有", "春回大地", "将死", "当头棒喝", "明察秋毫", "双管齐下", "作鸟兽散", "化无", "子虚乌有", "春回大地", "将死", "当头棒喝", "明察秋毫", "双管齐下", "作鸟兽散", "明察秋毫"}
  if (tonumber(宝宝.根骨 or 0) or 0) < 450 then
    技能池 = {"绝境逢生", "子虚乌有", "春回大地", "化无", "将死", "当头棒喝", "明察秋毫", "明察秋毫", "双管齐下", "作鸟兽散", "双管齐下", "作鸟兽散", "子虚乌有", "春回大地"}
  end
  return 取随机召唤兽技能(技能池, 宝宝)
end

local function 取五行要诀技能(宝宝)
  local 技能池 = {"如人饮水", "枯木逢春", "西天净土", "炊金镶玉", "烽火燎原"}
  return 取随机召唤兽技能(技能池, 宝宝)
end

local function 取物品基础数据(道具)
  if type(道具) ~= "table" or 道具.名称 == nil or 引擎 == nil or type(引擎.取大话物品) ~= "function" then
    return nil
  end
  return 引擎.取大话物品(道具.名称)
end

local function 取装备角色限制(道具)
  if type(道具.角色限制) == "table" then
    return 道具.角色限制
  end
  local 基础 = 取物品基础数据(道具)
  if type(基础) == "table" and type(基础[7]) == "table" then
    return 基础[7]
  end
  return nil
end

local function 取装备等级要求(道具)
  if type(道具.等级要求) == "table" then
    return tonumber(道具.等级要求.等级 or 0) or 0
  end
  if 道具.等级 ~= nil then
    return tonumber(道具.等级) or 0
  end
  if 道具.级别限制 ~= nil then
    return tonumber(道具.级别限制) or 0
  end
  local 基础 = 取物品基础数据(道具)
  if type(基础) == "table" then
    return tonumber(基础[5] or 0) or 0
  end
  return 0
end

取神兵仙器名称性别要求 = function(名称, 分类)
  名称 = tostring(名称 or "")
  分类 = tonumber(分类 or 0) or 0
  if 分类 ~= 2 and 分类 ~= 4 then
    return nil
  end
  if 名称 == "邀月" or 名称 == "舞雪" or 名称 == "五彩宝莲衣" or 名称 == "凤翅瑶仙簪" then
    return 0
  elseif 名称 == "幻羽" or 名称 == "轩辕" or 名称 == "锁子黄金甲" or 名称 == "紫金七星冠" then
    return 1
  end
  return nil
end

local function 推导神兵仙器性别要求(道具)
  if type(道具) ~= "table" then
    return nil
  end
  local 名称性别 = 取神兵仙器名称性别要求(道具.名称, 道具.分类)
  if 名称性别 ~= nil then
    道具.性别 = 名称性别
    道具.性别要求 = 名称性别
  end
  return 名称性别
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
  if type(道具.宝石镶嵌) == "table" then
    for i = 1, #道具.宝石镶嵌 do
      local 宝石 = 道具.宝石镶嵌[i]
      if type(宝石) == "table" and 宝石.属性 ~= nil then
        列表[#列表 + 1] = {类型 = 宝石.属性, 数值 = 宝石.数值 or 0}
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

local 宝石镶嵌部位 = {
  赤焰石 = {3},
  紫烟石 = {3},
  孔雀石 = {3},
  落星石 = {2, 4},
  沐阳石 = {4, 8},
  芙蓉石 = {2, 8},
  寒山石 = {6},
  琉璃石 = {6}
}

local function 取宝石可镶嵌部位(名称)
  return 宝石镶嵌部位[名称]
end

local 宝石名称池 = {"赤焰石", "紫烟石", "孔雀石", "落星石", "沐阳石", "芙蓉石", "寒山石", "琉璃石", "赤焰石", "紫烟石", "孔雀石", "落星石", "沐阳石", "芙蓉石", "寒山石", "琉璃石"}

local 宝石属性库 = {
  赤焰石 = {"加强加攻法术", "加强震慑", "加强加防法术", "加强雷", "加强风", "加强火", "加强水", "加强魅惑", "加强鬼火", "加强遗忘", "加强封印", "加强混乱", "加强昏睡", "加强毒"},
  紫烟石 = {"水系狂暴几率", "火系狂暴几率", "雷系狂暴几率", "风系狂暴几率", "鬼火狂暴几率", "混乱暴击几率", "封印暴击几率", "昏睡暴击几率", "遗忘暴击几率", "毒法暴击几率", "三尸虫狂暴几率", "魅惑暴击几率", "震慑暴击几率", "加攻暴击几率", "加盘暴击几率"},
  孔雀石 = {"加强三尸虫", "加强毒伤害", "附加攻击", "忽视抗水", "忽视抗火", "忽视抗风", "忽视抗雷", "忽视抗鬼火", "忽视抗封", "忽视抗混", "忽视抗睡", "忽视遗忘", "忽视抗震慑"},
  落星石 = {"抗混乱上限", "抗毒上限", "抗封印上限", "抗昏睡上限"},
  沐阳石 = {"抗雷", "抗水", "抗风", "抗火", "物理吸收", "抗水法狂暴率", "抗火法狂暴率", "抗雷法狂暴率", "抗风法狂暴率"},
  芙蓉石 = {"抗鬼火", "抗遗忘上限", "抗鬼火狂暴率", "物理吸收", "抗三尸虫"},
  琉璃石 = {"附加魔法", "附加气血", "速度"},
  寒山石 = {"加强金箍", "加强情网", "抗情网", "抗金箍", "抵御强克效果", "强力克火", "强力克水", "强力克金", "强力克土", "强力克木"}
}

local 宝石属性数值表 = {
  加强封印 = 1.2, 加强混乱 = 1.2, 加强昏睡 = 1.2, 加强震慑 = 1.2, 加强遗忘 = 1.2,
  加强加攻法术 = 1.5, 加强加防法术 = 1.5, 加强魅惑 = 2.4, 加强毒 = 2.8, 加强雷 = 2.8,
  加强风 = 2.8, 加强火 = 2.8, 加强水 = 2.8, 加强鬼火 = 2.8, 水系狂暴几率 = 1.2,
  火系狂暴几率 = 1.2, 雷系狂暴几率 = 1.2, 风系狂暴几率 = 1.2, 鬼火狂暴几率 = 1.2,
  混乱暴击几率 = 1.2, 昏睡暴击几率 = 1.2, 封印暴击几率 = 1.2, 遗忘暴击几率 = 1.2,
  毒法暴击几率 = 1.2, 加攻暴击几率 = 1.2, 加盘暴击几率 = 1.2, 震慑暴击几率 = 1.2,
  三尸虫狂暴几率 = 1.5, 魅惑暴击几率 = 1.5, 忽视抗震慑 = 0.6, 忽视抗混 = 0.6,
  忽视抗封 = 0.6, 忽视抗睡 = 0.6, 忽视遗忘 = 0.6, 加强毒伤害 = 2.8, 忽视抗雷 = 1.6,
  忽视抗风 = 1.6, 忽视抗火 = 1.6, 忽视抗水 = 1.6, 忽视抗鬼火 = 1.6, 附加攻击 = 800,
  加强三尸虫 = 384, 抗混乱上限 = 1.2, 抗毒上限 = 1.2, 抗封印上限 = 1.2, 抗昏睡上限 = 1.2,
  抗雷 = 1.6, 抗水 = 1.6, 抗风 = 1.6, 抗火 = 1.6, 物理吸收 = 2.5, 抗水法狂暴率 = 1.5,
  抗火法狂暴率 = 1.5, 抗雷法狂暴率 = 1.5, 抗风法狂暴率 = 1.5, 抗鬼火 = 1.6,
  抗遗忘上限 = 1.2, 抗鬼火狂暴率 = 1.5, 抗三尸虫 = 240, 附加魔法 = 2000, 附加气血 = 4000,
  速度 = 7, 加强金箍 = 1.5, 加强情网 = 1.5, 抗情网 = 1.5, 抗金箍 = 1.5, 抵御强克效果 = 2,
  强力克水 = 4.5, 强力克火 = 4.5, 强力克金 = 4.5, 强力克土 = 4.5, 强力克木 = 4.5
}

local function 取随机宝石名称()
  return 宝石名称池[math.random(1, #宝石名称池)]
end

local function 取宝石随机属性(宝石名称)
  local 属性池 = 宝石属性库[宝石名称]
  if type(属性池) ~= "table" or #属性池 == 0 then
    return "附加气血"
  end
  return 属性池[math.random(1, #属性池)]
end

local function 取宝石属性基础值(属性)
  return tonumber(宝石属性数值表[属性] or 0) or 0
end

local function 计算宝石数值(属性, 等级, 价值, 保留负数)
  local 基础数值 = 取宝石属性基础值(属性)
  local 等级值 = tonumber(等级 or 1) or 1
  local 价值值 = tonumber(价值 or 100) or 100
  local 数值
  if type(取数值类型) == "function" and 取数值类型(属性) then
    数值 = math.floor(基础数值 * 等级值 * 价值值 * 0.01)
  else
    数值 = math.floor(基础数值 * 等级值 * 价值值 * 0.1) * 0.1
  end
  if 属性 == "速度" and 保留负数 == nil and math.random(1, 100) <= 50 then
    数值 = 0 - 数值
  elseif 保留负数 then
    数值 = 0 - math.abs(数值)
  end
  return 数值
end

local function 构造宝石道具(名称, 等级, 价值)
  if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
    return nil, "当前环境缺少宝石数据源。"
  end
  local 数据 = 引擎.取大话物品(名称)
  if type(数据) ~= "table" then
    return nil, "未找到对应的宝石原型。"
  end
  local 宝石等级 = math.max(1, math.min(10, tonumber(等级 or 1) or 1))
  local 宝石价值 = math.max(80, tonumber(价值 or 100) or 100)
  local 属性 = 取宝石随机属性(名称)
  return {
    名称 = 名称,
    介绍 = 数据[1],
    总类 = 7,
    分类 = 数据[3],
    子类 = 数据[4],
    等级 = 宝石等级,
    可叠加 = false,
    数量 = 1,
    资源 = 数据[11],
    小模型资源 = 数据[12],
    大模型资源 = 数据[13],
    属性 = 属性,
    价值 = 宝石价值,
    数值 = 计算宝石数值(属性, 宝石等级, 宝石价值)
  }
end

local 套装品质名称 = {"把玩", "贴身", "珍藏", "无价", "传世"}
local 套装合成银子消耗 = {200000, 400000, 800000, 1600000, 1800000}
local 套装拆除返还玉符 = {180, 150, 60, 15, 2}
local 套装拆除银子消耗 = {500000, 800000, 1200000, 1800000, 2400000}
local 套装炼化银子消耗 = {15000, 30000, 45000, 60000, 90000}
local 套装炼化玉符消耗 = {2, 2, 3, 4, 5}

local 套装炼化属性池 = {
  [1] = {
    {类型 = "气血", 下限 = 120, 上限 = 360},
    {类型 = "附加气血", 下限 = 80, 上限 = 240},
    {类型 = "抗封印上限", 下限 = 1.2, 上限 = 3.6}
  },
  [2] = {
    {类型 = "防御", 下限 = 20, 上限 = 60},
    {类型 = "抗混乱上限", 下限 = 1.2, 上限 = 3.6},
    {类型 = "抗昏睡上限", 下限 = 1.2, 上限 = 3.6}
  },
  [3] = {
    {类型 = "伤害", 下限 = 25, 上限 = 80},
    {类型 = "附加攻击", 下限 = 18, 上限 = 60},
    {类型 = "命中", 下限 = 6, 上限 = 20}
  },
  [4] = {
    {类型 = "防御", 下限 = 20, 上限 = 75},
    {类型 = "气血", 下限 = 100, 上限 = 320},
    {类型 = "抗毒上限", 下限 = 1.2, 上限 = 3.6}
  },
  [5] = {
    {类型 = "灵力", 下限 = 12, 上限 = 36},
    {类型 = "附加魔法", 下限 = 60, 上限 = 180},
    {类型 = "速度", 下限 = 4, 上限 = 12}
  },
  [6] = {
    {类型 = "速度", 下限 = 6, 上限 = 18},
    {类型 = "附加气血", 下限 = 60, 上限 = 180},
    {类型 = "附加魔法", 下限 = 60, 上限 = 180}
  },
  [7] = {
    {类型 = "防御", 下限 = 15, 上限 = 50},
    {类型 = "气血", 下限 = 80, 上限 = 260},
    {类型 = "抗封印上限", 下限 = 1.2, 上限 = 3.6}
  },
  [8] = {
    {类型 = "灵力", 下限 = 12, 上限 = 36},
    {类型 = "附加魔法", 下限 = 80, 上限 = 220},
    {类型 = "抗遗忘上限", 下限 = 1.2, 上限 = 3.6}
  },
  [9] = {
    {类型 = "伤害", 下限 = 12, 上限 = 40},
    {类型 = "速度", 下限 = 4, 上限 = 10},
    {类型 = "附加攻击", 下限 = 12, 上限 = 36}
  },
  [10] = {
    {类型 = "伤害", 下限 = 12, 上限 = 40},
    {类型 = "速度", 下限 = 4, 上限 = 10},
    {类型 = "附加攻击", 下限 = 12, 上限 = 36}
  },
  [11] = {
    {类型 = "防御值", 下限 = 18, 上限 = 54},
    {类型 = "气血", 下限 = 80, 上限 = 260},
    {类型 = "附加气血", 下限 = 60, 上限 = 180}
  },
  [12] = {
    {类型 = "灵力", 下限 = 12, 上限 = 36},
    {类型 = "附加魔法", 下限 = 80, 上限 = 220},
    {类型 = "命中", 下限 = 6, 上限 = 20}
  }
}

local function 取套装库()
  if type(Q_套装属性库) ~= "table" then
    pcall(require, "script/game_data_center/套装数据库")
  end
  return Q_套装属性库
end

local function 取套装部位炼化池(部位)
  return 套装炼化属性池[tonumber(部位 or 0) or 0] or 套装炼化属性池[3]
end

local function 生成套装炼化属性(部位, 等级)
  local 属性池 = 取套装部位炼化池(部位)
  local 条数上限 = tonumber(等级 or 1) or 1
  if 条数上限 < 2 then
    条数上限 = 2
  end
  local 条数 = math.min(#属性池, math.max(2, 条数上限))
  local 结果 = {}
  for i = 1, 条数 do
    local 配置 = 属性池[i]
    local 数值
    if math.floor(tonumber(配置.下限 or 0) or 0) ~= tonumber(配置.下限 or 0) or math.floor(tonumber(配置.上限 or 0) or 0) ~= tonumber(配置.上限 or 0) then
      数值 = math.random(math.floor(配置.下限 * 10), math.floor(配置.上限 * 10)) * 0.1
    else
      数值 = math.random(tonumber(配置.下限 or 0) or 0, tonumber(配置.上限 or 0) or 0)
    end
    结果[#结果 + 1] = {类型 = 配置.类型, 数值 = 数值}
  end
  return 结果
end

local function 扣减指定名称道具(存档, 账号, 角色ID, 名称, 数量)
  local 剩余 = tonumber(数量 or 0) or 0
  if 剩余 <= 0 then
    return true
  end
  local 道具列表 = 存档:读取道具(账号, 角色ID) or {}
  for i = 1, 144 do
    local 道具 = 道具列表[i]
    if type(道具) == "table" and 道具.名称 == 名称 then
      local 当前数量 = tonumber(道具.数量 or 1) or 1
      if 当前数量 <= 剩余 then
        剩余 = 剩余 - 当前数量
        道具列表[i] = nil
      else
        道具.数量 = 当前数量 - 剩余
        道具列表[i] = 道具
        剩余 = 0
      end
      if 剩余 <= 0 then
        break
      end
    end
  end
  if 剩余 > 0 then
    return false
  end
  存档:保存道具(账号, 角色ID, 道具列表)
  return true
end

local function 统计指定名称道具数量(存档, 账号, 角色ID, 名称)
  local 道具列表 = 存档:读取道具(账号, 角色ID) or {}
  local 数量 = 0
  for i = 1, 144 do
    local 道具 = 道具列表[i]
    if type(道具) == "table" and 道具.名称 == 名称 then
      数量 = 数量 + (tonumber(道具.数量 or 1) or 1)
    end
  end
  return 数量
end

local function 可合并堆叠道具(主道具, 次道具)
  if type(主道具) ~= "table" or type(次道具) ~= "table" then
    return false
  elseif 主道具.名称 ~= 次道具.名称 then
    return false
  elseif (主道具.不可交易 and true or false) ~= (次道具.不可交易 and true or false) then
    return false
  elseif 主道具.可叠加 ~= true or 次道具.可叠加 ~= true then
    return false
  elseif tonumber(主道具.数量 or 0) <= 0 or tonumber(次道具.数量 or 0) <= 0 then
    return false
  end
  if 主道具.参数 ~= nil or 次道具.参数 ~= nil then
    return 主道具.参数 == 次道具.参数
  elseif 主道具.等级 ~= nil or 次道具.等级 ~= nil then
    return tonumber(主道具.等级 or -1) == tonumber(次道具.等级 or -2)
  elseif 主道具.技能 ~= nil or 次道具.技能 ~= nil then
    return 主道具.技能 == 次道具.技能
  elseif 主道具.价值 ~= nil or 次道具.价值 ~= nil then
    return tonumber(主道具.价值 or -1) == tonumber(次道具.价值 or -2)
  end
  return true
end

local function 整理道具列表(道具列表, 起始格子, 结束格子)
  local 列表 = 道具列表 or {}
  local 起始 = tonumber(起始格子 or 1) or 1
  local 结束 = tonumber(结束格子 or #列表) or #列表
  if 结束 < 起始 then
    return 列表, false
  end
  local 已整理 = false
  for i = 起始, 结束 do
    local 主道具 = 列表[i]
    if type(主道具) == "table" and 主道具.名称 ~= nil then
      for n = i + 1, 结束 do
        local 次道具 = 列表[n]
        if 可合并堆叠道具(主道具, 次道具) then
          主道具.数量 = (tonumber(主道具.数量 or 0) or 0) + (tonumber(次道具.数量 or 0) or 0)
          列表[i] = 主道具
          列表[n] = nil
          已整理 = true
        end
      end
    end
  end
  local 临时列表 = {}
  local 游标 = 起始
  for i = 起始, 结束 do
    if type(列表[i]) == "table" and 列表[i].名称 ~= nil then
      临时列表[游标] = 列表[i]
      if 游标 ~= i then
        已整理 = true
      end
      游标 = 游标 + 1
    end
  end
  for i = 游标, 结束 do
    临时列表[i] = nil
  end
  for i = 起始, 结束 do
    列表[i] = 临时列表[i]
  end
  return 列表, 已整理
end

local function 深拷贝表(数据)
  return 深拷贝数据(数据)
end

local function 补全神兵仙器道具(道具)
  if type(道具) ~= "table" or 道具.名称 == nil then
    return 道具
  end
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
  道具.级别限制 = 道具.级别限制 or 等级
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
  if 道具.等级要求 == nil then
    if type(数据[10]) == "table" then
      道具.等级要求 = 深拷贝表(数据[10])
    else
      道具.等级要求 = {等级 = 0, 转 = 0}
    end
  end
  if 数据[8] ~= nil then
    道具.性别 = 数据[8]
    道具.性别要求 = 数据[8]
  end
  推导神兵仙器性别要求(道具)
  if 数据[11] ~= nil then
    道具.资源 = 数据[11]
  end
  if 数据[12] ~= nil then
    道具.小模型资源 = 数据[12]
  end
  if 数据[13] ~= nil then
    道具.大模型资源 = 数据[13]
  end
  if 数据[14] ~= nil and 道具.可叠加 == nil then
    道具.可叠加 = 数据[14]
  end
  if type(道具.基础属性) ~= "table" or #道具.基础属性 == 0 then
    if 是否仙器 then
      道具.基础属性 = 生成装备默认基础属性(道具.名称, 分类, 等级, 阶数, true, false)
    elseif 是否神兵 then
      道具.基础属性 = 生成装备默认基础属性(道具.名称, 分类, 等级, 阶数, false, true)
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
  if (是否神兵 or 是否仙器) and 道具.特技 == nil then
    道具.特技 = {}
  end
  return 道具
end

local function 生成剩余次数数据(材料列表)
  local 结果 = {}
  for i = 1, #材料列表 do
    if type(材料列表[i]) == "table" then
      结果[#结果 + 1] = {序号 = i, 次数 = tonumber(材料列表[i].剩余数量 or 0) or 0}
    end
  end
  return 结果
end

local function 取炼化消耗数量(道具)
  if type(道具) == "table" and 道具.名称 == "落魂砂" then
    return 3
  end
  return 1
end

local function 扣减指定格子数量(存档, 账号, 角色ID, 格子, 数量)
  return 存档:扣减道具(账号, 角色ID, 格子, 数量)
end

local function 取材料列表(存档, 账号, 角色ID, 内容)
  local 道具列表 = 存档:读取道具(账号, 角色ID) or {}
  local 结果 = {}
  for i = 1, 5 do
    local 字段 = "材料" .. i
    local 格子 = type(内容) == "table" and (tonumber(内容[字段] or 0) or 0) or 0
    if 格子 > 0 then
      local 道具 = 道具列表[格子]
      if type(道具) ~= "table" or 道具.名称 == nil then
        return nil, "#Y/炼化材料不足或已经失效。"
      end
      local 消耗数量 = 取炼化消耗数量(道具)
      local 当前数量 = tonumber(道具.数量 or 1) or 1
      if 当前数量 < 消耗数量 then
        return nil, "#Y/" .. tostring(道具.名称) .. "数量不足。"
      end
      结果[#结果 + 1] = {格子 = 格子, 道具 = 道具, 消耗数量 = 消耗数量, 剩余数量 = 当前数量 - 消耗数量}
    end
  end
  return 结果
end

local function 生成基础随机属性(候选表, 数量)
  local 结果 = {}
  for i = 1, math.min(#候选表, 数量) do
    local 配置 = 候选表[i]
    local 数值
    if math.floor(tonumber(配置.下限 or 0) or 0) ~= tonumber(配置.下限 or 0) or math.floor(tonumber(配置.上限 or 0) or 0) ~= tonumber(配置.上限 or 0) then
      数值 = math.random(math.floor(配置.下限 * 10), math.floor(配置.上限 * 10)) * 0.1
    else
      数值 = math.random(tonumber(配置.下限 or 0) or 0, tonumber(配置.上限 or 0) or 0)
    end
    结果[#结果 + 1] = {类型 = 配置.类型, 数值 = 数值}
  end
  return 结果
end

local function 生成随机特技()
  local 条数 = math.random(1, 2)
  local 池 = 深拷贝表(本地特技池)
  local 结果 = {}
  for i = 1, math.min(条数, #池) do
    local 位置 = math.random(1, #池)
    结果[#结果 + 1] = table.remove(池, 位置)
  end
  return 结果
end

local function 生成锻造特技(材料)
  if type(材料) == "table" and 材料.名称 == "特技符" then
    local 指定特技 = 材料.参数
    if type(指定特技) == "string" and 指定特技 ~= "" then
      return {指定特技}
    end
    return {"无级别"}
  end
  if math.random(1, 100) <= 35 then
    return {}
  end
  return 生成随机特技()
end

local function 生成仙器附加属性(分类)
  local 候选 = 仙器附加候选[tonumber(分类 or 0) or 0] or 炼器属性候选
  return 生成基础随机属性(候选, math.min(3, #候选))
end

local 装备炼化候选 = {
  {类型 = "伤害", 下限 = 18, 上限 = 60},
  {类型 = "命中", 下限 = 5, 上限 = 18},
  {类型 = "防御", 下限 = 18, 上限 = 50},
  {类型 = "速度", 下限 = 4, 上限 = 14},
  {类型 = "附加气血", 下限 = 60, 上限 = 220},
  {类型 = "附加魔法", 下限 = 60, 上限 = 220}
}

local 佩饰基础候选 = {
  {类型 = "附加气血", 下限 = 180, 上限 = 520},
  {类型 = "附加魔法", 下限 = 180, 上限 = 520},
  {类型 = "速度", 下限 = 6, 上限 = 20}
}

local 佩饰附加候选 = {
  {类型 = "根骨", 下限 = 6, 上限 = 18},
  {类型 = "灵性", 下限 = 6, 上限 = 18},
  {类型 = "力量", 下限 = 6, 上限 = 18},
  {类型 = "敏捷", 下限 = 6, 上限 = 18}
}

local 护身符附加候选 = {
  {类型 = "伤害", 下限 = 18, 上限 = 55},
  {类型 = "速度", 下限 = 5, 上限 = 16},
  {类型 = "附加气血", 下限 = 80, 上限 = 260},
  {类型 = "附加魔法", 下限 = 80, 上限 = 260}
}

local 炼器属性候选 = {
  {类型 = "根骨", 下限 = 6, 上限 = 18},
  {类型 = "灵性", 下限 = 6, 上限 = 18},
  {类型 = "力量", 下限 = 6, 上限 = 18},
  {类型 = "敏捷", 下限 = 6, 上限 = 18},
  {类型 = "附加气血", 下限 = 100, 上限 = 280},
  {类型 = "附加魔法", 下限 = 100, 上限 = 280},
  {类型 = "伤害", 下限 = 20, 上限 = 60},
  {类型 = "速度", 下限 = 5, 上限 = 15}
}

local 仙器附加候选 = {
  [2] = {
    {类型 = "敏捷", 下限 = 8, 上限 = 20},
    {类型 = "抗混乱", 下限 = 4, 上限 = 10},
    {类型 = "抗封印", 下限 = 4, 上限 = 10}
  },
  [3] = {
    {类型 = "伤害", 下限 = 25, 上限 = 80},
    {类型 = "命中", 下限 = 8, 上限 = 24},
    {类型 = "附加攻击", 下限 = 18, 上限 = 55}
  },
  [4] = {
    {类型 = "抗昏睡", 下限 = 4, 上限 = 10},
    {类型 = "抗混乱", 下限 = 4, 上限 = 10},
    {类型 = "抗火", 下限 = 4, 上限 = 10}
  },
  [6] = {
    {类型 = "附加气血", 下限 = 180, 上限 = 500},
    {类型 = "附加魔法", 下限 = 180, 上限 = 500},
    {类型 = "速度", 下限 = 8, 上限 = 20}
  },
  [8] = {
    {类型 = "附加气血", 下限 = 180, 上限 = 500},
    {类型 = "附加魔法", 下限 = 180, 上限 = 500},
    {类型 = "抗遗忘", 下限 = 5, 上限 = 12}
  }
}

local function 取装备名称哈希(名称)
  local 文本 = tostring(名称 or "")
  local 哈希 = 0
  for i = 1, #文本 do
    哈希 = (哈希 * 131 + 文本:byte(i)) % 2147483647
  end
  return 哈希
end

生成装备默认基础属性 = function(名称, 分类, 等级, 阶数, 是否仙器, 是否神兵)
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

local function 生成佩饰等级要求(等级)
  local 当前等级 = math.max(1, tonumber(等级 or 1) or 1)
  return {转 = math.max(0, math.floor((当前等级 - 1) / 3)), 等级 = math.max(0, 当前等级 * 15)}
end

local function 补全装备原型字段(道具)
  道具 = 补全神兵仙器道具(道具)
  if type(道具) ~= "table" or 道具.名称 == nil then
    return 道具
  end
  local 数据 = nil
  if 引擎 ~= nil and type(引擎.取大话物品) == "function" then
    数据 = 引擎.取大话物品(道具.名称)
  end
  local 原型未知 = 原型为未知占位数据(数据)
  local 等级 = tonumber(道具.等级 or (type(数据) == "table" and (数据[6] or 数据[5]) or 0) or 0) or 0
  local 分类 = tonumber(道具.分类 or (type(数据) == "table" and 数据[3] or 0) or 0) or 0
  local 阶数 = tonumber(道具.阶数 or 0) or 0
  道具.等级 = 等级
  道具.分类 = 分类
  if type(数据) == "table" then
    if 道具.介绍 == nil then
      道具.介绍 = 数据[1]
    end
    if 道具.总类 == nil then
      道具.总类 = 数据[2]
    end
    if 道具.子类 == nil then
      道具.子类 = 数据[4]
    end
    if 道具.角色限制 == nil and type(数据[7]) == "table" then
      道具.角色限制 = 深拷贝表(数据[7])
    end
    同步装备原型性别要求(道具, 数据, 分类)
    if 道具.资源 == nil and 数据[11] ~= nil then
      道具.资源 = 数据[11]
    end
    if 道具.小模型资源 == nil and 数据[12] ~= nil then
      道具.小模型资源 = 数据[12]
    end
    if 道具.大模型资源 == nil and 数据[13] ~= nil then
      道具.大模型资源 = 数据[13]
    end
  end
  if (道具.佩饰 == true or 道具.护符 == true) and (原型未知 or 道具.资源 == nil or 道具.小模型资源 == nil or 道具.大模型资源 == nil) then
    local 兜底资源 = 取本地佩饰护符兜底资源(道具.名称, 分类, 道具.护符 == true and "护符" or "配饰")
    if type(兜底资源) == "table" then
      道具.资源 = 兜底资源.资源
      道具.小模型资源 = 兜底资源.小模型资源
      道具.大模型资源 = 兜底资源.大模型资源
    end
  end
  if type(道具.基础属性) ~= "table" or #道具.基础属性 == 0 then
    if tonumber(道具.总类 or 0) == 2 and 道具.佩饰 ~= true and 道具.护符 ~= true then
      道具.基础属性 = 生成装备默认基础属性(道具.名称, 分类, 等级, 阶数, 道具.仙器 == true, 道具.神兵 == true)
    elseif type(道具.基础属性) ~= "table" then
      道具.基础属性 = {}
    end
  end
  if type(道具.附加属性) ~= "table" then
    道具.附加属性 = {}
  end
  if 道具.属性要求 == nil then
    道具.属性要求 = {类型 = "力量", 数值 = 0}
  end
  if 道具.佩饰 == true then
    道具.等级要求 = 生成佩饰等级要求(等级)
  elseif type(道具.等级要求) ~= "table" then
    道具.等级要求 = {等级 = 等级, 转 = 0}
  end
  return 道具
end

local 本地特技池 = {"把玩", "强击", "回光返照", "妙手回春", "提气聚神", "凝神", "乾坤借速", "明镜止水"}

local 护身符基础候选 = {
  {类型 = "伤害", 满属性基础 = 9},
  {类型 = "速度", 满属性基础 = 2.6},
  {类型 = "附加气血", 满属性基础 = 38},
  {类型 = "附加魔法", 满属性基础 = 38},
  {类型 = "防御", 满属性基础 = 10}
}

local 宝宝装备打造范围 = {
  [1] = {"骨雕飞天筝", "龙泉剑", "周易", "麈尾扇"},
  [2] = {"八卦道袍"},
  [3] = {"天师法冠"},
  [4] = {"天师履"},
  [5] = {"织女彩裙"},
  [6] = {"织女花环"},
  [7] = {"织女彩鞋"}
}

local 宝宝装备基础属性范围 = {"气质", "悟性", "智力", "内力", "耐力"}
local 宝宝装备分解返还 = {[1] = 2, [2] = 5, [3] = 30}
local 佩饰默契上限 = {1000, 2000, 3000, 6000, 8000, 10000, 12000}
local 挂件名称表_本地 = {"水苍玉佩", "怀梦香囊", "黄琅如意", "落雪风铃", "流景扬辉", "霁月古镜", "伽蓝碎雨"}
local 戒指名称表_本地 = {"灵草戒指", "盘古之戒", "黑木戒指", "珊瑚瓣", "冥灵戒指", "血瓷戒指", "翠玉扳指"}
local 腰带名称表_本地 = {"流纨束带", "辟邪腰带", "辟寒犀带", "月影犀带", "黄琅腰带", "星辰之约", "祥云流带"}
local 面具名称表_本地 = {
  {"青铜面具", "兽鬼珐琅面", "破军星君面", "诸法空相", "阴阳法王面", "百鬼夜行", "七曜魔君面"},
  {"玄铁重面", "金丝罗刹面", "云雷万里", "大威德金刚", "罗刹鬼姬面", "修罗鬼面", "九幽摄魂"}
}
local 披风名称表_本地 = {
  {"织锦披风", "锁子流云披风", "盘金彩绣披风", "翠羽流苏", "天蚕丝披风", "风雷宝缎", "七圣披风"},
  {"翠纹披风", "流云披风", "五彩宝莲衣", "飞霞披风", "鎏金羽衣", "九天霓裳", "凤舞流纱"}
}
local 护身符名称表_本地 = {"太初护符", "两仪护符", "三才护符", "四象护符", "五行护符", "六合护符", "七星护符", "八荒护符", "九曜护符"}
local 本地仙器名称表 = {"情殇", "邀月", "舞雪", "化魄", "魅影", "红尘", "幻羽", "轩辕", "凌波", "苍暮", "傲天"}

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
  local 分类名称 = {
    披风 = "蓝鸳披风",
    挂件 = "黄琅如意",
    面具 = "花旦面具",
    戒指 = "黑木戒指",
    腰带 = "辟寒犀带",
    护符 = "护身符精华"
  }
  local 兜底名称 = 指定名称[tostring(名称 or "")]
  if 兜底名称 == nil then
    分类 = tonumber(分类 or 0) or 0
    if tostring(类型 or "") == "护符" or 分类 == 11 or 分类 == 12 or 分类 == 14 then
      兜底名称 = 分类名称.护符
    elseif 分类 == 1 then
      兜底名称 = 分类名称.披风
    elseif 分类 == 5 then
      兜底名称 = 分类名称.挂件
    elseif 分类 == 7 then
      兜底名称 = 分类名称.面具
    elseif 分类 == 9 then
      兜底名称 = 分类名称.戒指
    elseif 分类 == 10 then
      兜底名称 = 分类名称.腰带
    end
  end
  if 兜底名称 == nil then
    return nil
  end
  local 数据 = 引擎.取大话物品(兜底名称)
  if 原型为未知占位数据(数据) then
    return nil
  end
  return {
    资源 = 数据[11],
    小模型资源 = 数据[12],
    大模型资源 = 数据[13]
  }
end

佩饰分类使用性别要求 = function(分类)
  分类 = tonumber(分类 or 0) or 0
  return 分类 == 1 or 分类 == 7
end

同步装备原型性别要求 = function(道具, 数据, 分类)
  if type(道具) ~= "table" then
    return
  end
  local 名称性别 = 取神兵仙器名称性别要求(道具.名称, 分类)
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

local 四阶仙器礼盒奖励表 = {
  ["男人四阶仙器礼盒"] = {仙器 = {{"情殇", 4}, {"轩辕", 4}, {"幻羽", 4}, {"化魄", 4}, {"魅影", 4}}, 材料 = {{"落魂砂", 99}, {"九玄仙玉", 20}}},
  ["女人四阶仙器礼盒"] = {仙器 = {{"情殇", 4}, {"舞雪", 4}, {"邀月", 4}, {"化魄", 4}, {"魅影", 4}}, 材料 = {{"落魂砂", 99}, {"九玄仙玉", 20}}},
  ["男仙四阶仙器礼盒"] = {仙器 = {{"傲天", 4}, {"轩辕", 4}, {"幻羽", 4}, {"化魄", 4}, {"魅影", 4}}, 材料 = {{"落魂砂", 99}, {"九玄仙玉", 20}}},
  ["女仙四阶仙器礼盒"] = {仙器 = {{"傲天", 4}, {"舞雪", 4}, {"邀月", 4}, {"化魄", 4}, {"魅影", 4}}, 材料 = {{"落魂砂", 99}, {"九玄仙玉", 20}}},
  ["男魔四阶仙器礼盒"] = {仙器 = {{"红尘", 4}, {"轩辕", 4}, {"幻羽", 4}, {"化魄", 4}, {"魅影", 4}}, 材料 = {{"落魂砂", 99}, {"九玄仙玉", 20}}},
  ["女魔四阶仙器礼盒"] = {仙器 = {{"红尘", 4}, {"舞雪", 4}, {"邀月", 4}, {"化魄", 4}, {"魅影", 4}}, 材料 = {{"落魂砂", 99}, {"九玄仙玉", 20}}},
  ["男鬼四阶仙器礼盒"] = {仙器 = {{"苍暮", 4}, {"轩辕", 4}, {"幻羽", 4}, {"化魄", 4}, {"魅影", 4}}, 材料 = {{"落魂砂", 99}, {"九玄仙玉", 20}}},
  ["女鬼四阶仙器礼盒"] = {仙器 = {{"凌波", 5}, {"舞雪", 5}, {"邀月", 5}, {"化魄", 5}, {"魅影", 5}}, 材料 = {{"落魂砂", 99}, {"九玄仙玉", 20}}}
}

local function 取宝宝装备剩余属性类型(属性组)
  local 剩余 = {}
  for i = 1, #宝宝装备基础属性范围 do
    剩余[#剩余 + 1] = 宝宝装备基础属性范围[i]
  end
  for i = 1, #(属性组 or {}) do
    local 类型 = 属性组[i] and 属性组[i].类型 or nil
    if 类型 ~= nil then
      for n = #剩余, 1, -1 do
        if 剩余[n] == 类型 then
          table.remove(剩余, n)
          break
        end
      end
    end
  end
  return 剩余
end

local function 合并同类属性(属性组)
  local 汇总 = {}
  local 顺序 = {}
  for i = 1, #(属性组 or {}) do
    local 属性 = 属性组[i]
    if type(属性) == "table" and 属性.类型 ~= nil then
      if 汇总[属性.类型] == nil then
        汇总[属性.类型] = tonumber(属性.数值 or 0) or 0
        顺序[#顺序 + 1] = 属性.类型
      else
        汇总[属性.类型] = 汇总[属性.类型] + (tonumber(属性.数值 or 0) or 0)
      end
    end
  end
  local 结果 = {}
  for i = 1, #顺序 do
    结果[#结果 + 1] = {类型 = 顺序[i], 数值 = 汇总[顺序[i]]}
  end
  return 结果
end

local function 生成宝宝装备基础属性(总和)
  local 条数 = math.max(3, math.min(5, math.random(3, 5)))
  local 结果 = {}
  if math.random(1, 100) <= 90 then
    for i = 1, 条数 do
      local 剩余 = 取宝宝装备剩余属性类型(结果)
      local 类型 = 剩余[math.random(1, #剩余)]
      结果[#结果 + 1] = {类型 = 类型, 数值 = 1}
    end
  else
    for i = 1, 条数 do
      local 类型 = 宝宝装备基础属性范围[math.random(1, #宝宝装备基础属性范围)]
      结果[#结果 + 1] = {类型 = 类型, 数值 = 1}
    end
  end
  for i = 1, math.max(0, (tonumber(总和 or 0) or 0) - 条数) do
    local 位置 = math.random(1, #结果)
    结果[位置].数值 = (tonumber(结果[位置].数值 or 0) or 0) + 1
  end
  return 合并同类属性(结果)
end

local function 构造宝宝装备道具(名称)
  if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
    return nil, "当前环境缺少宝宝装备数据源。"
  end
  local 数据 = 引擎.取大话物品(名称)
  if type(数据) ~= "table" then
    return nil, "未找到对应的宝宝装备原型。"
  end
  local 道具 = {
    名称 = 名称,
    介绍 = 数据[1],
    总类 = 数据[2],
    分类 = 数据[3],
    子类 = 数据[4],
    等级 = 数据[5],
    总和 = 数据[6],
    类型 = 数据[7],
    可叠加 = false,
    数量 = 1,
    资源 = 数据[11],
    小模型资源 = 数据[12],
    大模型资源 = 数据[13],
    基础属性 = 生成宝宝装备基础属性(数据[6])
  }
  if 数据[4] == 1 then
    道具.性别要求 = "男"
  elseif 数据[4] == 0 then
    道具.性别要求 = "女"
  end
  return 道具
end

local function 构造仙器道具(名称, 阶数)
  if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
    return nil, "当前环境缺少仙器数据源。"
  end
  local 数据 = 引擎.取大话物品(名称)
  if type(数据) ~= "table" then
    return nil, "未找到对应的仙器原型。"
  end
  local 道具 = {
    名称 = 名称,
    介绍 = 数据[1],
    总类 = 数据[2],
    分类 = 数据[3],
    子类 = 数据[4],
    等级 = tonumber(数据[6] or 数据[5] or 0) or 0,
    可叠加 = false,
    数量 = 1,
    资源 = 数据[11],
    小模型资源 = 数据[12],
    大模型资源 = 数据[13],
    仙器 = true,
    阶数 = tonumber(阶数 or 1) or 1
  }
  if type(数据[6]) == "table" then
    道具.基础属性 = 深拷贝表(数据[6])
  end
  if type(数据[7]) == "table" then
    道具.角色限制 = 深拷贝表(数据[7])
  end
  同步装备原型性别要求(道具, 数据, 道具.分类)
  if type(数据[9]) == "table" then
    道具.属性要求 = 深拷贝表(数据[9])
  end
  if type(数据[10]) == "table" then
    道具.等级要求 = 深拷贝表(数据[10])
  else
    道具.等级要求 = {等级 = 1, 转 = 0}
  end
  道具.ph = 道具.ph or ""
  return 补全神兵仙器道具(道具)
end

local function 构造普通道具(名称)
  if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
    return nil, "当前环境缺少道具数据源。"
  end
  local 数据 = 引擎.取大话物品(名称)
  if type(数据) ~= "table" then
    return nil, "未找到对应的道具原型。"
  end
  return {
    名称 = 名称,
    介绍 = 数据[1],
    总类 = 数据[2],
    分类 = 数据[3],
    子类 = 数据[4],
    等级 = 数据[5],
    可叠加 = 数据[14] == true,
    数量 = 1,
    资源 = 数据[11],
    小模型资源 = 数据[12],
    大模型资源 = 数据[13]
  }
end

local function 构造普通装备道具(名称)
  if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
    return nil, "当前环境缺少装备数据源。"
  end
  local 数据 = 引擎.取大话物品(名称)
  if type(数据) ~= "table" then
    return nil, "未找到对应的装备原型。"
  end
  local 道具 = {
    名称 = 名称,
    介绍 = 数据[1],
    总类 = 数据[2],
    分类 = 数据[3],
    子类 = 数据[4],
    等级 = tonumber(数据[6] or 数据[5] or 0) or 0,
    可叠加 = false,
    数量 = 1,
    资源 = 数据[11],
    小模型资源 = 数据[12],
    大模型资源 = 数据[13]
  }
  if tonumber(道具.总类 or 0) ~= 2 then
    return nil, "当前原型不是装备。"
  end
  return 补全装备原型字段(道具)
end

local function 构造可叠加普通道具(名称, 数量, 参数, 等级)
  local 道具, 信息 = 构造普通道具(名称)
  if 道具 == nil then
    return nil, 信息
  end
  道具.数量 = math.max(1, tonumber(数量 or 1) or 1)
  if 参数 ~= nil then
    道具.参数 = 参数
  end
  if 等级 ~= nil then
    道具.等级 = 等级
  end
  return 道具
end

local 神兵礼盒名称池 = {
  武器 = {"斩妖剑","缚龙索","震天戟","索魂幡","混天绫","搜魂钩","毁天灭地","赤炼鬼爪","生死簿","多情环","八景灯","芭蕉扇","乾坤无定","枯骨刀","盘古锤","宣花斧","金箍棒"},
  衣服 = {"锁子黄金甲","五彩宝莲衣"},
  帽子 = {"紫金七星冠","凤翅瑶仙簪"},
  项链 = {"混元盘金锁"},
  鞋子 = {"藕丝步云履","步定乾坤履"}
}

local 固定召唤兽宝盒映射 = {
  ["素衣仙子宝盒"] = "素衣仙子",
  ["幻方宝盒"] = "幻方",
  ["浪淘沙宝盒"] = "浪淘沙",
  ["颜如玉宝盒"] = "颜如玉",
  ["范式之魂宝盒"] = "范式之魂",
  ["五叶宝盒"] = "五叶",
  ["垂云叟宝盒"] = "垂云叟",
  ["画中仙宝盒"] = "画中仙",
  ["白泽宝盒"] = "白泽",
  ["年兽宝盒"] = "年",
  ["龙兔宝盒"] = "龙兔",
  ["孟极宝盒"] = "孟极",
  ["极舍生女娲宝盒"] = "极·运海招潮",
  ["极火神女娲宝盒"] = "极·炽火灼心",
  ["极复活女娲宝盒"] = "极·金波玉液",
  ["极符咒女娲宝盒"] = "极·凌风出尘",
  ["极战神女娲宝盒"] = "极·玉鳞青锋",
  ["水月宝盒"] = "水月镜花",
  ["妙音宝盒"] = "妙音鸾女",
  ["惜红衣宝盒"] = "惜红衣",
  ["兰亭宝盒"] = "兰亭",
  ["莲生宝盒"] = "莲生"
}

local 随机召唤兽道具池 = {
  ["神兽宝鉴"] = {"超级飞鱼", "超级蟾蜍", "超级蜘蛛", "超级毒蛇", "超级海龟", "浪淘沙", "范式之魂", "青霞仙子", "牛魔王", "春三十娘", "白晶晶", "龙太子", "泾河龙王", "至尊小宝", "颜如玉", "垂云叟", "紫霞仙子", "超级蝙蝠"},
  ["鎏金宝鉴"] = {"北冥龙君", "水月镜花", "孟极", "妙音鸾女", "孔雀明王", "龙马", "画皮娘子", "龙兔", "惜红衣"},
  ["九天宝鉴"] = {"小狮子", "兔小厨", "心猿", "素衣仙子", "神·剑精灵", "神·冥灵妃子"},
  ["珍稀宝鉴"] = {"年", "画中仙", "白泽"},
  ["五常宝鉴"] = {"范式之魂", "浪淘沙", "五叶", "垂云叟", "颜如玉"},
  ["六艺宝鉴"] = {"灵听", "兰亭", "飞轩", "莲生", "幻方"},
  ["天书宝鉴"] = {"哥俩好", "剑精灵", "雷兽", "罗刹鬼姬", "狮蝎", "精卫", "冥灵妃子", "迦楼罗王", "当康", "苍凛", "赭炎", "松鼠"},
  ["极宝宝随机礼盒"] = {"极·运海招潮", "极·炽火灼心", "极·金波玉液", "极·凌风出尘", "极·玉鳞青锋"},
  ["龙涎丸宝卷"] = {"天龙女", "吉祥果", "铁扇公主", "猴毛", "九戒"}
}

local 终极召唤兽自选映射 = {
  ["我要选择神·冥灵妃子"] = "神·冥灵妃子",
  ["我要选择神·剑精灵"] = "神·剑精灵",
  ["我要选择心猿"] = "心猿",
  ["我要选择兔小厨"] = "兔小厨",
  ["我要选择素衣仙子"] = "素衣仙子"
}

local 终极技能自选映射 = {
  ["化无"] = "化无",
  ["子虚乌有"] = "子虚乌有",
  ["绝境逢生"] = "绝境逢生",
  ["春回大地"] = "春回大地",
  ["当头棒喝"] = "当头棒喝",
  ["将死"] = "将死",
  ["作鸟兽散"] = "作鸟兽散",
  ["明察秋毫"] = "明察秋毫"
}

local 六级神兵自选映射 = {
  ["我要选择六级神兵武器"] = "武器",
  ["我要选择六级神兵衣服"] = "衣服",
  ["我要选择六级神兵帽子"] = "帽子",
  ["我要选择六级神兵项链"] = "项链",
  ["我要选择六级神兵鞋子"] = "鞋子"
}

local 凤凰羽宝箱奖励池 = {
  [1] = {名称 = "落魂砂", 说明 = "一颗具有神秘力量的血色七窍玲珑石", 备注 = "150价值的砂子", 奖励 = {{名称 = "落魂砂", 数量 = 20, 参数 = 150}}},
  [2] = {名称 = "九天宝鉴", 说明 = "打开后随机获得一个最新型的神兽类宝宝。", 备注 = "九天宝鉴", 奖励 = {{名称 = "九天宝鉴", 数量 = 1}}},
  [3] = {名称 = "超级变色丹", 说明 = "天赐的神药，能给所有高成长宝宝使用，能让宝宝变色。", 备注 = "珍贵材料", 奖励 = {{名称 = "超级变色丹", 数量 = 5}}},
  [4] = {名称 = "九彩云龙珠", 说明 = "八部天龙的内丹，传说藏于水晶宫海藏深处。", 备注 = "165价值的九彩", 奖励 = {{名称 = "九彩云龙珠", 数量 = 20, 参数 = 165}}},
  [5] = {名称 = "十元真实充值卡", 说明 = "右键使用，可获得十元真实充值", 备注 = "珍贵物品", 奖励 = {{名称 = "十元真实充值卡", 数量 = 1}}},
  [6] = {名称 = "六艺宝鉴", 说明 = "打开后随机获得一个六艺神兽。", 备注 = "六艺宝鉴", 奖励 = {{名称 = "六艺宝鉴", 数量 = 1}}},
  [7] = {名称 = "补天神石", 说明 = "女娲补天的神石碎片，可用来打造出上古神兵。", 备注 = "矿石", 奖励 = {{名称 = "补天神石", 数量 = 10}}},
  [8] = {名称 = "仙童果", 说明 = "由瑶池仙童采集的仙果，给宝宝食用可产生神奇的效果。", 备注 = "孩子用品", 奖励 = {{名称 = "仙童果", 数量 = 30}}},
  [9] = {名称 = "仙器礼盒", 说明 = "打开后可获得一件仙器", 备注 = "4阶仙器礼盒", 奖励 = {{名称 = "仙器礼盒", 数量 = 1, 等级 = 4}}},
  [10] = {名称 = "仙玉卡1万", 说明 = "使用后可获得1W仙玉", 备注 = "礼包", 奖励 = {{名称 = "仙玉卡1万", 数量 = 1}}},
  [11] = {名称 = "五十元真实充值卡", 说明 = "右键使用，可获得五十元真实充值", 备注 = "珍贵物品", 奖励 = {{名称 = "五十元真实充值卡", 数量 = 1}}},
  [12] = {名称 = "六魂之玉", 说明 = "六方神兽之魂凝聚在其中。", 备注 = "矿石", 奖励 = {{名称 = "六魂之玉", 数量 = 10}}},
  [13] = {名称 = "神品九煅毡", 说明 = "一块闪闪发光的铁毡，一看就知道绝非凡间之物，与仙器炼化时有50%的几率出现特技。", 备注 = "材料", 奖励 = {{名称 = "神品九煅毡", 数量 = 20}}},
  [14] = {名称 = "无量琉璃", 说明 = "东方净琉璃世界药师如来，坐莲花台上，掌无量佛法。无量琉璃，度无量劫，解脱众生。可用于打造十六装备。", 备注 = "矿石", 奖励 = {{名称 = "无量琉璃", 数量 = 5}}},
  [15] = {名称 = "超级元气丹", 说明 = "你赚大了！这元气丹适合所有能服用元气丹的召唤兽使用！", 备注 = "珍贵材料", 奖励 = {{名称 = "超级元气丹", 数量 = 10}}},
  [16] = {名称 = "香火", 说明 = "携此香火在渔村庙祝处供奉，可得到神明庇护。", 备注 = "材料", 奖励 = {{名称 = "香火", 数量 = 10}}},
  [17] = {名称 = "高级亲密丹", 说明 = "南极仙翁采用多味罕见仙药精炼而成的灵丹，召唤兽使用后会产生一定的亲密度。", 备注 = "5000W亲密大丹", 奖励 = {{名称 = "高级亲密丹", 数量 = 1, 参数 = 50000000}}},
  [18] = {名称 = "银票", 说明 = "朝廷发行的纸质钱币，使用后可获得大量银子。", 备注 = "使用可获得1000W", 奖励 = {{名称 = "银票", 数量 = 1, 参数 = 10000000}}},
  [19] = {名称 = "终极技能书", 说明 = "可随机获得一个终极技能", 备注 = "终极技能书", 奖励 = {{名称 = "终极技能书", 数量 = 1}}},
  [20] = {名称 = "珍稀宝鉴", 说明 = "打开后随机获得一个珍稀神兽。", 备注 = "珍稀宝鉴", 奖励 = {{名称 = "珍稀宝鉴", 数量 = 1}}},
  [21] = {名称 = "随机双加药品", 说明 = "使用后随机获得一个双加药，当前只保留渔村基础商店版本。", 备注 = "药品礼盒", 奖励 = {{名称 = "随机双加药品", 数量 = 30}}},
  [22] = {名称 = "随机百分比药品", 说明 = "使用后随机获得二十个百分比药品，当前只保留渔村基础商店版本。", 备注 = "药品礼盒", 奖励 = {{名称 = "随机百分比药品", 数量 = 30}}},
  [23] = {名称 = "画中仙宝盒", 说明 = "打开后获得召唤兽画中仙一只！", 备注 = "画中仙宝盒", 奖励 = {{名称 = "画中仙宝盒", 数量 = 1}}},
  [24] = {名称 = "六艺宝鉴", 说明 = "打开后随机获得一个六艺神兽。", 备注 = "六艺宝鉴", 奖励 = {{名称 = "六艺宝鉴", 数量 = 1}}},
  [25] = {名称 = "年兽宝盒", 说明 = "打开后获得召唤兽白泽一只！", 备注 = "年兽宝盒", 奖励 = {{名称 = "年兽宝盒", 数量 = 1}}}
}

local 神秘宝箱奖励池 = {
  [1] = {名称 = "落魂砂", 说明 = "一颗具有神秘力量的血色七窍玲珑石", 备注 = "材料", 奖励 = {{名称 = "落魂砂", 数量 = 10, 参数 = 130}}},
  [2] = {名称 = "神兽宝鉴", 说明 = "打开后随机获得一个经典老版神兽或者人形神兽也有可能是五常神兽和珍稀神兽。", 备注 = "神兽礼盒", 奖励 = {{名称 = "神兽宝鉴", 数量 = 1}}},
  [3] = {名称 = "血玲珑", 说明 = "一颗具有神秘力量的血色七窍玲珑石。价值125。", 备注 = "材料", 奖励 = {{名称 = "血玲珑", 数量 = 20, 参数 = 120}}},
  [4] = {名称 = "九彩云龙珠", 说明 = "八部天龙的内丹，传说藏于水晶宫海藏深处。", 备注 = "材料", 奖励 = {{名称 = "九彩云龙珠", 数量 = 30, 参数 = 130}}},
  [5] = {名称 = "内丹精华", 说明 = "由召唤兽内丹转换而来的内丹精华，是专门用来炼化装备必备的上等材料。", 备注 = "材料", 奖励 = {{名称 = "内丹精华", 数量 = 10}}},
  [6] = {名称 = "超级变色丹", 说明 = "天赐的神药，能给所有高成长宝宝使用，能让宝宝变色。", 备注 = "珍贵材料", 奖励 = {{名称 = "超级变色丹", 数量 = 1}}},
  [7] = {名称 = "补天神石", 说明 = "女娲补天的神石碎片，可用来打造出上古神兵。", 备注 = "矿石", 奖励 = {{名称 = "补天神石", 数量 = 1}}},
  [8] = {名称 = "千年寒铁", 说明 = "千年寒铁，任何东西接近都会被冻伤。", 备注 = "矿石", 奖励 = {{名称 = "千年寒铁", 数量 = 1}}},
  [9] = {名称 = "仙器精华", 说明 = "仙器炼化的必备物品。", 备注 = "材料", 奖励 = {{名称 = "仙器精华", 数量 = 20}}},
  [10] = {名称 = "佩饰精华", 说明 = "使用后可随机获得一件1级配饰，也可直接用于默契配饰的培养。", 备注 = "材料", 奖励 = {{名称 = "佩饰精华", 数量 = 30}}},
  [11] = {名称 = "神兽宝鉴", 说明 = "打开后随机获得一个经典老版神兽或者人形神兽也有可能是五常神兽和珍稀神兽。", 备注 = "鎏金宝鉴礼盒", 奖励 = {{名称 = "神兽宝鉴", 数量 = 1}}},
  [12] = {名称 = "六魂之玉", 说明 = "六方神兽之魂凝聚在其中。", 备注 = "矿石", 奖励 = {{名称 = "六魂之玉", 数量 = 1}}},
  [13] = {名称 = "护身符精华", 说明 = "使用获得一级护身符，也可当做培养材料使用。", 备注 = "材料", 奖励 = {{名称 = "护身符精华", 数量 = 1}}},
  [14] = {名称 = "无量琉璃", 说明 = "东方净琉璃世界药师如来，坐莲花台上，掌无量佛法。无量琉璃，度无量劫，解脱众生。可用于打造十六装备。", 备注 = "矿石", 奖励 = {{名称 = "无量琉璃", 数量 = 1}}},
  [15] = {名称 = "超级元气丹", 说明 = "你赚大了！这元气丹适合所有能服用元气丹的召唤兽使用！", 备注 = "珍贵材料", 奖励 = {{名称 = "超级元气丹", 数量 = 1}}},
  [16] = {名称 = "盘古精铁", 说明 = "盘古开天辟地时留下来的精铁，打造出来的兵器无坚不摧。", 备注 = "矿石", 奖励 = {{名称 = "盘古精铁", 数量 = 1}}},
  [17] = {名称 = "天外飞石", 说明 = "来自天外的神石，蕴涵灵性。", 备注 = "矿石", 奖励 = {{名称 = "天外飞石", 数量 = 1}}},
  [18] = {名称 = "神兵石", 说明 = "用来强化神兵的矿石", 备注 = "材料", 奖励 = {{名称 = "神兵石", 数量 = 1}}},
  [19] = {名称 = "龙马宝盒", 说明 = "打开后获得召唤兽龙马一只！", 备注 = "鎏金宝鉴礼盒", 奖励 = {{名称 = "龙马宝盒", 数量 = 1}}},
  [20] = {名称 = "鎏金宝鉴", 说明 = "打开后随机获得一只鎏金召唤兽，（龙马、北冥龙君、孟极、画皮娘子、孔雀明王、镜花水月、龙兔、惜红衣、妙音鸾女）", 备注 = "鎏金宝鉴礼盒", 奖励 = {{名称 = "鎏金宝鉴", 数量 = 1}}},
  [21] = {名称 = "随机双加药品", 说明 = "使用后随机获得一个双加药，当前只保留渔村基础商店版本。", 备注 = "药品礼盒", 奖励 = {{名称 = "随机双加药品", 数量 = 10}}},
  [22] = {名称 = "随机百分比药品", 说明 = "使用后随机获得二十个百分比药品，当前只保留渔村基础商店版本。", 备注 = "药品礼盒", 奖励 = {{名称 = "随机百分比药品", 数量 = 5}}},
  [23] = {名称 = "仙童果", 说明 = "子瑶池仙童采集的仙果，给宝宝食用可产生神奇的效果。", 备注 = "孩子用品", 奖励 = {{名称 = "仙童果", 数量 = 10}}},
  [24] = {名称 = "龙君宝盒", 说明 = "打开后获得召唤兽北冥龙君一只！", 备注 = "鎏金宝鉴礼盒", 奖励 = {{名称 = "龙君宝盒", 数量 = 1}}},
  [25] = {名称 = "龙兔宝盒", 说明 = "打开后获得召唤龙兔一只！", 备注 = "鎏金宝鉴礼盒", 奖励 = {{名称 = "龙兔宝盒", 数量 = 1}}}
}

local 仙玉宝箱奖励池 = {
  [1] = {名称 = "落魂砂", 说明 = "一颗具有神秘力量的血色七窍玲珑石", 备注 = "150价值的砂子", 奖励 = {{名称 = "落魂砂", 数量 = 5, 参数 = 150}}},
  [2] = {名称 = "珍稀宝鉴", 说明 = "打开后随机获得一个珍稀神兽。", 备注 = "珍稀宝鉴礼盒", 奖励 = {{名称 = "珍稀宝鉴", 数量 = 1}}},
  [3] = {名称 = "普通九煅毡", 说明 = "一块很普通的铁毡，应该是才锻造好的，与仙器炼化时有10%的几率出现特技。", 备注 = "材料", 奖励 = {{名称 = "普通九煅毡", 数量 = 5}}},
  [4] = {名称 = "神品九煅毡", 说明 = "一块闪闪发光的铁毡，一看就知道绝非凡间之物，与仙器炼化时有50%的几率出现特技。", 备注 = "材料", 奖励 = {{名称 = "神品九煅毡", 数量 = 1}}},
  [5] = {名称 = "优质九煅毡", 说明 = "一块相当不错的铁毡，可能是某个锻造大师用过的，与仙器炼化时有20%的几率出现特技。", 备注 = "材料", 奖励 = {{名称 = "优质九煅毡", 数量 = 2}}},
  [6] = {名称 = "超级变色丹", 说明 = "天赐的神药，能给所有高成长宝宝使用，能让宝宝变色。", 备注 = "珍贵材料", 奖励 = {{名称 = "超级变色丹", 数量 = 5}}},
  [7] = {名称 = "补天神石", 说明 = "女娲补天的神石碎片，可用来打造出上古神兵。", 备注 = "矿石", 奖励 = {{名称 = "补天神石", 数量 = 1}}},
  [8] = {名称 = "奇异石", 说明 = "鸿蒙开天地，奇异自在石。此物初始混沌未知，打开获得一颗随机类型的宝石。", 备注 = "7级宝石", 奖励 = {{名称 = "奇异石", 数量 = 1, 参数 = 7}}},
  [9] = {名称 = "高级亲密丹", 说明 = "南极仙翁采用多味罕见仙药精炼而成的灵丹，召唤兽使用后会产生一定的亲密度。", 备注 = "100W亲密丹", 奖励 = {{名称 = "高级亲密丹", 数量 = 1, 参数 = 1000000}}},
  [10] = {名称 = "佩饰精华", 说明 = "使用后可随机获得一件1级配饰，也可直接用于默契配饰的培养。", 备注 = "材料", 奖励 = {{名称 = "佩饰精华", 数量 = 50}}},
  [11] = {名称 = "五常宝鉴", 说明 = "打开后随机获得一个五常神兽。", 备注 = "五常宝鉴礼盒", 奖励 = {{名称 = "五常宝鉴", 数量 = 1}}},
  [12] = {名称 = "六魂之玉", 说明 = "六方神兽之魂凝聚在其中。", 备注 = "矿石", 奖励 = {{名称 = "六魂之玉", 数量 = 2}}},
  [13] = {名称 = "护身符精华", 说明 = "使用获得一级护身符，也可当做培养材料使用。", 备注 = "材料", 奖励 = {{名称 = "护身符精华", 数量 = 1}}},
  [14] = {名称 = "无量琉璃", 说明 = "东方净琉璃世界药师如来，坐莲花台上，掌无量佛法。无量琉璃，度无量劫，解脱众生。可用于打造十六装备。", 备注 = "矿石", 奖励 = {{名称 = "无量琉璃", 数量 = 1}}},
  [15] = {名称 = "超级元气丹", 说明 = "你赚大了！这元气丹适合所有能服用元气丹的召唤兽使用！", 备注 = "珍贵材料", 奖励 = {{名称 = "超级元气丹", 数量 = 1}}},
  [16] = {名称 = "白泽宝盒", 说明 = "打开后获得召唤兽白泽一只！", 备注 = "白泽宝盒", 奖励 = {{名称 = "白泽宝盒", 数量 = 1}}},
  [17] = {名称 = "年兽宝盒", 说明 = "打开后获得召唤兽年一只！", 备注 = "年兽宝盒", 奖励 = {{名称 = "年兽宝盒", 数量 = 1}}},
  [18] = {名称 = "神兵石", 说明 = "用来强化神兵的矿石", 备注 = "材料", 奖励 = {{名称 = "神兵石", 数量 = 10}}},
  [19] = {名称 = "香火", 说明 = "携此香火在渔村庙祝处供奉,可得到神明庇护。", 备注 = "香火", 奖励 = {{名称 = "香火", 数量 = 5}}},
  [20] = {名称 = "鎏金宝鉴", 说明 = "打开后随机获得一只鎏金召唤兽，（龙马、北冥龙君、孟极、画皮娘子、孔雀明王、镜花水月、龙兔、惜红衣、妙音鸾女）", 备注 = "鎏金宝鉴礼盒", 奖励 = {{名称 = "鎏金宝鉴", 数量 = 1}}},
  [21] = {名称 = "随机双加药品", 说明 = "使用后随机获得一个双加药，当前只保留渔村基础商店版本。", 备注 = "药品礼盒", 奖励 = {{名称 = "随机双加药品", 数量 = 10}}},
  [22] = {名称 = "随机百分比药品", 说明 = "使用后随机获得二十个百分比药品，当前只保留渔村基础商店版本。", 备注 = "药品礼盒", 奖励 = {{名称 = "随机百分比药品", 数量 = 10}}},
  [23] = {名称 = "仙童果", 说明 = "子瑶池仙童采集的仙果，给宝宝食用可产生神奇的效果。", 备注 = "孩子用品", 奖励 = {{名称 = "仙童果", 数量 = 30}}},
  [24] = {名称 = "浪淘沙宝盒", 说明 = "打开后获得召唤兽浪淘沙一只！", 备注 = "浪淘沙宝盒礼盒", 奖励 = {{名称 = "浪淘沙宝盒", 数量 = 1}}},
  [25] = {名称 = "神兽宝鉴", 说明 = "打开后随机获得一个经典老版神兽或者人形神兽也有可能是五常神兽和珍稀神兽。", 备注 = "神兽宝鉴礼盒", 奖励 = {{名称 = "神兽宝鉴", 数量 = 1}}}
}

local 高级藏宝图奖励池 = {
  {上限 = 50, 名称 = "奇异石", 奖励 = {{名称 = "奇异石", 数量 = 1, 参数 = 4}}},
  {上限 = 120, 名称 = "随机百分比药品", 奖励 = {{名称 = "随机百分比药品", 数量 = 1}}},
  {上限 = 190, 名称 = "金丹", 奖励 = {{名称 = "金丹", 数量 = 1}}},
  {上限 = 260, 名称 = "猕猴桃", 奖励 = {{名称 = "猕猴桃", 数量 = 1}}},
  {上限 = 340, 名称 = "神兵礼盒", 奖励 = {{名称 = "神兵礼盒", 数量 = 1, 等级 = 1}}},
  {上限 = 440, 名称 = "仙器精华", 奖励 = {{名称 = "仙器精华", 数量 = 10}}},
  {上限 = 540, 名称 = "高级变身卡", 奖励 = {{名称 = "高级变身卡", 数量 = 1}}},
  {上限 = 640, 名称 = "神兽变身卡", 奖励 = {{名称 = "神兽变身卡", 数量 = 1}}},
  {上限 = 740, 名称 = "补天神石", 奖励 = {{名称 = "补天神石", 数量 = 1}}},
  {上限 = 840, 名称 = "佩饰精华", 奖励 = {{名称 = "佩饰精华", 数量 = 3}}},
  {上限 = 920, 名称 = "万兽要诀", 奖励 = {{名称 = "万兽要诀", 数量 = 1}}},
  {上限 = 980, 名称 = "琼浆玉液", 奖励 = {{名称 = "琼浆玉液", 数量 = 1}}},
  {上限 = 1050, 名称 = "高级亲密丹", 奖励 = {{名称 = "高级亲密丹", 数量 = 1, 参数 = 50000}}}
}

local 藏宝图奖励池 = {
  {上限 = 160, 名称 = "九彩云龙珠", 奖励 = {{名称 = "九彩云龙珠", 数量 = 1, 参数 = 130}}},
  {上限 = 280, 名称 = "神兽丹", 奖励 = {{名称 = "神兽丹", 数量 = 1}}},
  {上限 = 400, 名称 = "血玲珑", 奖励 = {{名称 = "血玲珑", 数量 = 1}}},
  {上限 = 500, 名称 = "凝精聚气丸", 奖励 = {{名称 = "凝精聚气丸", 数量 = 1}}},
  {上限 = 610, 名称 = "金刚石", 奖励 = {{名称 = "金刚石", 数量 = 1}}},
  {上限 = 700, 名称 = "寒铁", 奖励 = {{名称 = "寒铁", 数量 = 1}}},
  {上限 = 790, 名称 = "人参果", 奖励 = {{名称 = "人参果", 数量 = 1}}},
  {上限 = 860, 名称 = "人参果王", 奖励 = {{名称 = "人参果王", 数量 = 1}}},
  {上限 = 930, 名称 = "佩饰精华", 奖励 = {{名称 = "佩饰精华", 数量 = 2}}},
  {上限 = 1000, 名称 = "九彩云龙珠", 奖励 = {{名称 = "九彩云龙珠", 数量 = 1, 参数 = 130}}}
}

local 超级藏宝图奖励池 = {
  {上限 = 5, 名称 = "神兵礼盒", 奖励 = {{名称 = "神兵礼盒", 数量 = 1, 等级 = 4}}},
  {上限 = 10, 名称 = "仙器礼盒", 奖励 = {{名称 = "仙器礼盒", 数量 = 1, 等级 = 4}}},
  {上限 = 16, 名称 = "无量琉璃", 奖励 = {{名称 = "无量琉璃", 数量 = 1}}},
  {上限 = 22, 名称 = "悔梦石", 奖励 = {{名称 = "悔梦石", 数量 = 1}}},
  {上限 = 28, 名称 = "圣兽要诀", 奖励 = {{名称 = "圣兽要诀", 数量 = 1}}},
  {上限 = 34, 名称 = "万兽要诀", 奖励 = {{名称 = "万兽要诀", 数量 = 1}}},
  {上限 = 40, 名称 = "落魂砂", 奖励 = {{名称 = "落魂砂", 数量 = 9, 参数 = 150}}},
  {上限 = 46, 名称 = "龙之骨", 奖励 = {{名称 = "龙之骨", 数量 = 1}}},
  {上限 = 52, 名称 = "六魂之玉", 奖励 = {{名称 = "六魂之玉", 数量 = 1}}},
  {上限 = 58, 名称 = "补天神石", 奖励 = {{名称 = "补天神石", 数量 = 1}}},
  {上限 = 64, 名称 = "神兽宝鉴", 奖励 = {{名称 = "神兽宝鉴", 数量 = 1}}},
  {上限 = 70, 名称 = "混元丹", 奖励 = {{名称 = "混元丹", 数量 = 1}}},
  {上限 = 76, 名称 = "终极技能修炼丹", 奖励 = {{名称 = "终极技能修炼丹", 数量 = 1}}},
  {上限 = 82, 名称 = "高级悔梦石", 奖励 = {{名称 = "高级悔梦石", 数量 = 1}}},
  {上限 = 100, 名称 = "随机百分比药品", 奖励 = {{名称 = "随机百分比药品", 数量 = 1}}}
}

local 养育宝匣奖励池 = {
  {上限 = 20, 名称 = "孩子用品", 奖励 = {
    {名称 = "琼浆玉液", 数量 = 1},
    {名称 = "猕猴桃", 数量 = 1},
    {名称 = "金丹", 数量 = 1},
    {名称 = "无字天书", 数量 = 1},
    {名称 = "换骨丹", 数量 = 1},
    {名称 = "仙童果", 数量 = 1},
    {名称 = "小糖果", 数量 = 1}
  }},
  {上限 = 40, 名称 = "高级修炼书", 奖励 = {
    {名称 = "高级孙子兵法", 数量 = 1},
    {名称 = "高级琴谱", 数量 = 1},
    {名称 = "高级剑诀", 数量 = 1},
    {名称 = "高级诗经", 数量 = 1}
  }},
  {上限 = 60, 名称 = "1级宝宝装备礼盒", 奖励 = {{名称 = "宝宝装备礼盒", 数量 = 1, 参数 = 1}}},
  {上限 = 80, 名称 = "高级引导物品", 奖励 = {
    {名称 = "高级玉佩", 数量 = 1},
    {名称 = "高级鬼谷子", 数量 = 1},
    {名称 = "高级六韬三略", 数量 = 1},
    {名称 = "高级百年茯苓", 数量 = 1},
    {名称 = "高级戒指", 数量 = 1},
    {名称 = "高级千字文", 数量 = 1},
    {名称 = "高级百年雪莲", 数量 = 1},
    {名称 = "高级内功心法", 数量 = 1},
    {名称 = "高级百年何首乌", 数量 = 1},
    {名称 = "高级三字经", 数量 = 1}
  }},
  {上限 = 100, 名称 = "2级宝宝装备礼盒", 奖励 = {{名称 = "宝宝装备礼盒", 数量 = 1, 参数 = 2}}}
}

local 随机双加药品池 = {"清风白雪", "白露为霜", "红雪散", "孔雀明王羽", "金凤玉露", "杜若无心", "太乙玄黄丹", "华韵流光", "餐风饮露", "五龙圣丹"}
local 随机百分比药品池 = {"玫瑰仙叶", "千年熊胆", "修罗玉", "仙鹿茸", "夜叉石", "海蓝石"}
local 香火供奉奖励表 = {
  {上限 = 10, 奖励 = {{名称 = "无量琉璃", 数量 = 1}}, 名称 = "无量琉璃"},
  {上限 = 20, 奖励 = {{名称 = "圣兽要诀", 数量 = 1}}, 名称 = "圣兽要诀"},
  {上限 = 30, 奖励 = {{名称 = "万兽要诀", 数量 = 1}}, 名称 = "万兽要诀"},
  {上限 = 40, 奖励 = {{名称 = "高级亲密丹", 数量 = 1, 参数 = 50000}}, 名称 = "高级亲密丹"},
  {上限 = 50, 奖励 = {{名称 = "奇异石", 数量 = 1, 参数 = 4}}, 名称 = "奇异石"},
  {上限 = 60, 奖励 = {{名称 = "终极技能修炼丹", 数量 = 1}}, 名称 = "终极技能修炼丹"},
  {上限 = 70, 奖励 = {{名称 = "奇异石", 数量 = 1, 参数 = 3}}, 名称 = "奇异石"},
  {上限 = 80, 奖励 = {{名称 = "奇异石", 数量 = 1, 参数 = 2}}, 名称 = "奇异石"},
  {上限 = 90, 奖励 = {{名称 = "六魂之玉", 数量 = 1}}, 名称 = "六魂之玉"},
  {上限 = 100, 奖励 = {{名称 = "补天神石", 数量 = 1}}, 名称 = "补天神石"},
  {上限 = 110, 奖励 = {{名称 = "超级神兽丹", 数量 = 1}}, 名称 = "超级神兽丹"},
  {上限 = 120, 奖励 = {{名称 = "超级人参果王", 数量 = 1}}, 名称 = "超级人参果王"},
  {上限 = 140, 奖励 = {{名称 = "落魂砂", 数量 = 5, 参数 = 150}}, 名称 = "落魂砂"},
  {上限 = 150, 奖励 = {{名称 = "九彩云龙珠", 数量 = 5, 参数 = 150}}, 名称 = "九彩云龙珠"},
  {上限 = 160, 奖励 = {{名称 = "仙器精华", 数量 = 5}}, 名称 = "仙器精华"},
  {上限 = 170, 奖励 = {{名称 = "神兵礼盒", 数量 = 1, 参数 = 2}}, 名称 = "神兵礼盒"},
  {上限 = 180, 奖励 = {{名称 = "高级藏宝图", 数量 = 1, 参数 = 300000}}, 名称 = "高级藏宝图"},
  {上限 = 190, 奖励 = {{名称 = "猕猴桃", 数量 = 1}}, 名称 = "猕猴桃"},
  {上限 = 200, 奖励 = {{名称 = "金丹", 数量 = 1, 参数 = 4}}, 名称 = "金丹"}
}

local 仙器礼盒名称池 = {
  武器 = {"情殇","回梦","苍暮","问冥","凌波","暗夜","倾城","河图","晓霜","幽昙","幽游","醉仙","红尘","惊魂","裂风","傲天"},
  衣服 = {"轩辕","舞雪"},
  帽子 = {"幻羽","邀月"},
  项链 = {"化魄"},
  鞋子 = {"魅影"}
}

local 宝宝装备礼盒名称池 = {
  [1] = {"木筝","宝螺筝","粗布衣","麻衣","木剑","竹剑","粗布裙","麻裙","草鞋","宝宝布鞋","庄子","孟子","银簪","宝宝玉钗","翎毛扇","白羽扇","宝宝布帽","宝宝方巾","草鞋","宝宝布鞋"},
  [2] = {"鹅毛扇","鹤羽扇","丝绸外衣","书生服","论语","道德经","宝宝纶巾","宝宝书生巾","青铜剑","越女剑","马靴","书生履","轻纱小裙","丝绸长裙","楠木花卉筝","红木山水画筝","珍珠头钗","凤钗","绣花鞋","云靴"},
  [3] = {"骨雕飞天筝","龙泉剑","周易","麈尾扇","八卦道袍","织女彩裙","天师法冠","织女花环","天师履","织女彩鞋"}
}

local function 取随机神兵名称()
  local 几率 = math.random(1, 12)
  if 几率 <= 5 then
    return 神兵礼盒名称池.武器[math.random(1, #神兵礼盒名称池.武器)]
  elseif 几率 <= 7 then
    return 神兵礼盒名称池.衣服[math.random(1, #神兵礼盒名称池.衣服)]
  elseif 几率 <= 9 then
    return 神兵礼盒名称池.帽子[math.random(1, #神兵礼盒名称池.帽子)]
  elseif 几率 <= 10 then
    return 神兵礼盒名称池.项链[1]
  end
  return 神兵礼盒名称池.鞋子[math.random(1, #神兵礼盒名称池.鞋子)]
end

local function 取随机仙器名称()
  local 几率 = math.random(1, 12)
  if 几率 <= 5 then
    return 仙器礼盒名称池.武器[math.random(1, #仙器礼盒名称池.武器)]
  elseif 几率 <= 7 then
    return 仙器礼盒名称池.衣服[math.random(1, #仙器礼盒名称池.衣服)]
  elseif 几率 <= 9 then
    return 仙器礼盒名称池.帽子[math.random(1, #仙器礼盒名称池.帽子)]
  elseif 几率 <= 10 then
    return 仙器礼盒名称池.项链[1]
  end
  return 仙器礼盒名称池.鞋子[1]
end

local function 构造神兵道具(名称, 阶数)
  if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
    return nil, "当前环境缺少神兵数据源。"
  end
  local 数据 = 引擎.取大话物品(名称)
  if type(数据) ~= "table" then
    return nil, "未找到对应的神兵原型。"
  end
  local 道具 = {
    名称 = 名称,
    介绍 = 数据[1],
    总类 = 数据[2],
    分类 = 数据[3],
    子类 = 数据[4],
    等级 = tonumber(数据[6] or 数据[5] or 0) or 0,
    可叠加 = false,
    数量 = 1,
    资源 = 数据[11],
    小模型资源 = 数据[12],
    大模型资源 = 数据[13],
    神兵 = true,
    阶数 = tonumber(阶数 or 1) or 1,
    灵气 = 300,
    特技 = {}
  }
  if type(数据[6]) == "table" then
    道具.基础属性 = 深拷贝表(数据[6])
  end
  if type(数据[7]) == "table" then
    道具.角色限制 = 深拷贝表(数据[7])
  end
  if 数据[8] ~= nil then
    道具.性别 = 数据[8]
    道具.性别要求 = 数据[8]
  end
  if type(数据[9]) == "table" then
    道具.属性要求 = 深拷贝表(数据[9])
  end
  if type(数据[10]) == "table" then
    道具.等级要求 = 深拷贝表(数据[10])
  else
    道具.等级要求 = {等级 = 0, 转 = 0}
  end
  return 补全神兵仙器道具(道具)
end

local function 生成佩饰基础属性(分类, 等级)
  local 数值 = math.max(1, math.floor((tonumber(等级 or 1) or 1) * 6))
  if tonumber(分类 or 0) == 1 then
    return {{类型 = "速度", 数值 = 数值}}
  elseif tonumber(分类 or 0) == 5 then
    return {{类型 = "抗混乱", 数值 = math.max(1, math.floor(数值 * 0.5))}}
  elseif tonumber(分类 or 0) == 7 then
    return {{类型 = "抗封印", 数值 = math.max(1, math.floor(数值 * 0.5))}}
  elseif tonumber(分类 or 0) == 9 then
    return {{类型 = "伤害", 数值 = 数值}}
  elseif tonumber(分类 or 0) == 10 then
    return {{类型 = "气血", 数值 = 数值 * 10}}
  end
  return {{类型 = "速度", 数值 = 数值}}
end

local function 生成佩饰附加属性(分类, 等级)
  local 等级数 = tonumber(等级 or 1) or 1
  local 候选 = {
    [1] = {"抗混乱", "抗封印", "抗昏睡"},
    [5] = {"速度", "抗混乱", "抗遗忘"},
    [7] = {"速度", "抗封印", "抗鬼火"},
    [9] = {"伤害", "命中率", "狂暴几率"},
    [10] = {"气血", "魔法", "抗震慑"}
  }
  local 池 = 候选[tonumber(分类 or 0)] or {"速度", "伤害", "气血"}
  local 条数 = math.min(2, #池)
  local 属性组 = {}
  for i = 1, 条数 do
    local 类型 = 池[i]
    local 基础值
    if 类型 == "气血" or 类型 == "魔法" then
      基础值 = math.max(20, 等级数 * 25 + i * 10)
    elseif 类型 == "伤害" or 类型 == "速度" then
      基础值 = math.max(2, 等级数 * 3 + i)
    else
      基础值 = math.max(1, 等级数 * 2 + i)
    end
    属性组[#属性组 + 1] = {类型 = 类型, 数值 = 0, 满属性基础 = 基础值}
  end
  return 属性组
end

local function 构造佩饰道具(名称)
  if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
    return nil, "当前环境缺少佩饰数据源。"
  end
  local 数据 = 引擎.取大话物品(名称)
  local function 取本地佩饰元数据()
    local 挂件表 = 挂件名称表 or 挂件名称表_本地
    local 戒指表 = 戒指名称表 or 戒指名称表_本地
    local 腰带表 = 腰带名称表 or 腰带名称表_本地
    local 面具表 = 面具名称表 or 面具名称表_本地
    local 披风表 = 披风名称表 or 披风名称表_本地
    for i = 1, #(挂件表 or {}) do
      if 挂件表[i] == 名称 then
        return 5, i, nil
      end
    end
    for i = 1, #(戒指表 or {}) do
      if 戒指表[i] == 名称 then
        return 9, i, nil
      end
    end
    for i = 1, #(腰带表 or {}) do
      if 腰带表[i] == 名称 then
        return 10, i, nil
      end
    end
    for 性别索引 = 1, 2 do
      local 表 = type(面具表) == "table" and 面具表[性别索引] or nil
      for i = 1, #(表 or {}) do
        if 表[i] == 名称 then
          return 7, i, 性别索引 == 2 and 0 or 1
        end
      end
    end
    for 性别索引 = 1, 2 do
      local 表 = type(披风表) == "table" and 披风表[性别索引] or nil
      for i = 1, #(表 or {}) do
        if 表[i] == 名称 then
          return 1, i, 性别索引 == 2 and 0 or 1
        end
      end
    end
    return nil, nil, nil
  end
  local 本地分类, 本地等级, 本地性别 = 取本地佩饰元数据()
  if type(数据) ~= "table" and 本地分类 == nil then
    return nil, "未找到对应的佩饰原型。"
  end
  local 使用本地原型 = 原型为未知占位数据(数据) and 本地分类 ~= nil
  local 等级 = 使用本地原型 and 本地等级 or (tonumber(数据[6] or 数据[5] or 本地等级 or 1) or 1)
  local 分类 = 使用本地原型 and 本地分类 or (tonumber(数据[3] or 本地分类 or 0) or 0)
  local 道具 = {
    名称 = 名称,
    介绍 = (not 使用本地原型 and 数据[1]) or (名称 .. "的本地默认原型"),
    总类 = 2,
    分类 = 分类,
    子类 = tonumber(type(数据) == "table" and 数据[4] or 0) or 0,
    等级 = 等级,
    可叠加 = false,
    数量 = 1,
    资源 = type(数据) == "table" and 数据[11] or nil,
    小模型资源 = type(数据) == "table" and 数据[12] or nil,
    大模型资源 = type(数据) == "table" and 数据[13] or nil,
    佩饰 = true,
    默契值 = 1,
    默契值上限 = 佩饰默契上限[等级] or (等级 * 1000),
    基础属性 = 生成佩饰基础属性(分类, 等级),
    附加属性 = 生成佩饰附加属性(分类, 等级),
    等级要求 = 生成佩饰等级要求(等级)
  }
  local 兜底资源 = 取本地佩饰护符兜底资源(名称, 分类, "配饰")
  if type(兜底资源) == "table" and (使用本地原型 or 道具.资源 == nil or 道具.小模型资源 == nil or 道具.大模型资源 == nil) then
    道具.资源 = 兜底资源.资源
    道具.小模型资源 = 兜底资源.小模型资源
    道具.大模型资源 = 兜底资源.大模型资源
  end
  if 分类 ~= 5 then
    道具.属性要求 = {类型 = "根骨", 数值 = 等级 * 8}
  end
  if 数据[8] ~= nil and 佩饰分类使用性别要求(分类) then
    道具.性别 = 数据[8]
    道具.性别要求 = 数据[8]
  elseif 本地性别 ~= nil and 佩饰分类使用性别要求(分类) then
    道具.性别 = 本地性别
    道具.性别要求 = 本地性别
  end
  if 分类 == 9 then
    道具.左右 = math.random(1, 2)
  end
  for i = 1, #(道具.附加属性 or {}) do
    local 属性 = 道具.附加属性[i]
    if type(属性) == "table" then
      local 基础 = tonumber(属性.满属性基础 or 属性.数值 or 0) or 0
      if type(取数值类型) == "function" and 取数值类型(属性.类型) then
        属性.数值 = math.max(1, math.ceil(基础 / math.max(1, 道具.默契值上限 or 1)))
      else
        属性.数值 = math.max(0.1, math.ceil(基础 / math.max(1, 道具.默契值上限 or 1) * 10) * 0.1)
      end
    end
  end
  return 道具
end

local function 构造护身符道具(名称, 品质)
  if 引擎 == nil or type(引擎.取大话物品) ~= "function" then
    return nil, "当前环境缺少护身符数据源。"
  end
  local 数据 = 引擎.取大话物品(名称)
  local function 取本地护符等级()
    local 护符表 = 护身符名称表 or 护身符名称表_本地
    for i = 1, #(护符表 or {}) do
      if 护符表[i] == 名称 then
        return i
      end
    end
    return nil
  end
  local 本地等级 = 取本地护符等级()
  if type(数据) ~= "table" and 本地等级 == nil then
    return nil, "未找到对应的护身符原型。"
  end
  local 使用本地原型 = 原型为未知占位数据(数据) and 本地等级 ~= nil
  local 等级 = 使用本地原型 and 本地等级 or (tonumber(数据[6] or 数据[5] or 本地等级 or 1) or 1)
  local 当前品质 = tonumber(品质 or 200) or 200
  local 道具 = {
    名称 = 名称,
    介绍 = (not 使用本地原型 and 数据[1]) or (名称 .. "的本地默认原型"),
    总类 = 2,
    分类 = 使用本地原型 and 11 or (tonumber(type(数据) == "table" and 数据[3] or 11) or 11),
    子类 = tonumber(type(数据) == "table" and 数据[4] or 0) or 0,
    等级 = 等级,
    可叠加 = false,
    数量 = 1,
    资源 = type(数据) == "table" and 数据[11] or nil,
    小模型资源 = type(数据) == "table" and 数据[12] or nil,
    大模型资源 = type(数据) == "table" and 数据[13] or nil,
    护符 = true,
    品质 = 当前品质
  }
  local 兜底资源 = 取本地佩饰护符兜底资源(名称, 11, "护符")
  if type(兜底资源) == "table" and (使用本地原型 or 道具.资源 == nil or 道具.小模型资源 == nil or 道具.大模型资源 == nil) then
    道具.资源 = 兜底资源.资源
    道具.小模型资源 = 兜底资源.小模型资源
    道具.大模型资源 = 兜底资源.大模型资源
  end
  道具.等级要求 = {转 = math.max(0, math.floor((等级 - 1) / 3)), 等级 = math.max(0, 等级 * 15)}
  道具.基础属性 = 生成护身符洗练基础属性(等级, 当前品质)
  道具.附加属性 = 生成基础随机属性(护身符附加候选, math.min(3, #护身符附加候选))
  for i = 1, #(道具.附加属性 or {}) do
    local 属性 = 道具.附加属性[i]
    if type(属性) == "table" then
      local 满属性基础 = tonumber(属性.数值 or 0) or 0
      属性.满属性基础 = 满属性基础
      属性.数值 = 计算护身符属性数值(属性.类型, 满属性基础, 等级, 当前品质)
    end
  end
  return 道具
end

local function 构造佩饰礼包奖励(等级, 性别索引)
  local 挂件表 = 挂件名称表 or 挂件名称表_本地
  local 戒指表 = 戒指名称表 or 戒指名称表_本地
  local 腰带表 = 腰带名称表 or 腰带名称表_本地
  local 面具表 = 面具名称表 or 面具名称表_本地
  local 披风表 = 披风名称表 or 披风名称表_本地
  local 护符表 = 护身符名称表 or 护身符名称表_本地
  local 当前等级 = math.max(1, math.min(7, tonumber(等级 or 1) or 1))
  local 当前性别 = math.max(1, math.min(2, tonumber(性别索引 or 1) or 1))
  local 奖励 = {}
  local 条目 = {
    {名称 = 挂件表[当前等级], 类型 = "佩饰"},
    {名称 = 戒指表[当前等级], 类型 = "佩饰", 左右 = 1},
    {名称 = 戒指表[当前等级], 类型 = "佩饰", 左右 = 2},
    {名称 = 腰带表[当前等级], 类型 = "佩饰"},
    {名称 = type(面具表[当前性别]) == "table" and 面具表[当前性别][当前等级] or nil, 类型 = "佩饰"},
    {名称 = type(披风表[当前性别]) == "table" and 披风表[当前性别][当前等级] or nil, 类型 = "佩饰"},
    {名称 = 护符表[当前等级], 类型 = "护符"}
  }
  for i = 1, #条目 do
    local 数据 = 条目[i]
    if 数据.名称 ~= nil then
      if 数据.类型 == "护符" then
        local 新护符 = 构造护身符道具(数据.名称, 200)
        if 新护符 ~= nil then
          奖励[#奖励 + 1] = 新护符
        end
      else
        local 新佩饰 = 构造佩饰道具(数据.名称)
        if 新佩饰 ~= nil then
          if 数据.左右 ~= nil then
            新佩饰.左右 = 数据.左右
          end
          奖励[#奖励 + 1] = 新佩饰
        end
      end
    end
  end
  奖励[#奖励 + 1] = {名称 = "血玲珑", 总类 = 1, 分类 = 2, 子类 = 0, 可叠加 = true, 数量 = 99}
  奖励[#奖励 + 1] = {名称 = "内丹精华", 总类 = 1, 分类 = 2, 子类 = 0, 可叠加 = true, 数量 = 99}
  奖励[#奖励 + 1] = {名称 = "九彩云龙珠", 总类 = 1, 分类 = 2, 子类 = 0, 可叠加 = true, 数量 = 300}
  return 奖励
end

local function 发放普通奖励列表(self, 角色, 奖励列表)
  local 当前账号 = self.状态:取账号()
  for i = 1, #奖励列表 do
    local 条目 = 奖励列表[i]
    local 道具, 信息
    if 条目.原型 ~= nil then
      道具 = 深拷贝表(条目.原型)
    else
      道具, 信息 = 构造可叠加普通道具(条目.名称, 条目.数量, 条目.参数, 条目.等级)
      if 道具 ~= nil and 条目.参数 ~= nil then
        道具.参数 = 条目.参数
      end
    end
    if 道具 == nil then
      return false, tostring(信息 or (tostring(条目.名称 or "奖励") .. " 生成失败。"))
    end
    local 成功, _, 添加信息 = self.存档:添加道具(当前账号, 角色.数字id, 道具)
    if not 成功 then
      return false, tostring(添加信息 or "包裹空间不足，无法放入奖励。")
    end
  end
  return true
end

local function 统计包裹空位(道具列表)
  local 空位 = 0
  for i = 1, 144 do
    if 道具列表[i] == nil then
      空位 = 空位 + 1
    end
  end
  return 空位
end

local function 重随机属性组(属性组)
  local 结果 = {}
  for i = 1, #(属性组 or {}) do
    local 属性 = 属性组[i]
    if type(属性) == "table" and 属性.类型 ~= nil then
      local 原数值 = tonumber(属性.数值 or 0) or 0
      local 新属性 = 深拷贝表(属性)
      if math.floor(原数值) == 原数值 then
        local 下限 = math.max(1, math.floor(原数值 * 0.9))
        local 上限 = math.max(下限, math.ceil(原数值 * 1.1))
        新属性.数值 = math.random(下限, 上限)
      else
        local 下限 = math.max(0.1, math.floor(原数值 * 9) / 10)
        local 上限 = math.max(下限, math.floor(原数值 * 11) / 10)
        新属性.数值 = math.random(math.floor(下限 * 10), math.max(math.floor(下限 * 10), math.floor(上限 * 10))) * 0.1
      end
      结果[#结果 + 1] = 新属性
    end
  end
  return 结果
end

local function 构造重练后装备(原装备)
  local 新装备 = 深拷贝表(原装备)
  新装备.识别码 = nil
  新装备.uuid = nil
  if type(原装备.基础属性) == "table" and #原装备.基础属性 > 0 then
    新装备.基础属性 = 重随机属性组(原装备.基础属性)
  end
  if type(原装备.附加属性) == "table" and #原装备.附加属性 > 0 then
    新装备.附加属性 = 重随机属性组(原装备.附加属性)
  end
  新装备.炼化属性 = nil
  新装备.炼器属性 = nil
  新装备.特技 = nil
  新装备.套装 = nil
  新装备.套装属性 = nil
  新装备.宝石镶嵌 = nil
  return 新装备
end

local function 构造打造后装备(原装备)
  local 新装备 = 深拷贝表(原装备)
  新装备.识别码 = nil
  新装备.uuid = nil
  新装备.等级 = (tonumber(原装备.等级 or 0) or 0) + 1
  if type(新装备.等级要求) == "table" and 新装备.等级要求.等级 ~= nil then
    新装备.等级要求.等级 = math.max(tonumber(新装备.等级要求.等级 or 0) or 0, 新装备.等级 or 0)
  end
  if type(原装备.基础属性) == "table" and #原装备.基础属性 > 0 then
    新装备.基础属性 = 重随机属性组(原装备.基础属性)
    for i = 1, #新装备.基础属性 do
      local 数值 = tonumber(新装备.基础属性[i].数值 or 0) or 0
      if math.floor(数值) == 数值 then
        新装备.基础属性[i].数值 = math.max(1, math.floor(数值 * 1.15))
      else
        新装备.基础属性[i].数值 = math.max(0.1, math.floor(数值 * 11.5) / 10)
      end
    end
  end
  if type(原装备.附加属性) == "table" and #原装备.附加属性 > 0 then
    新装备.附加属性 = 重随机属性组(原装备.附加属性)
    for i = 1, #新装备.附加属性 do
      local 数值 = tonumber(新装备.附加属性[i].数值 or 0) or 0
      if math.floor(数值) == 数值 then
        新装备.附加属性[i].数值 = math.max(1, math.floor(数值 * 1.12))
      else
        新装备.附加属性[i].数值 = math.max(0.1, math.floor(数值 * 11.2) / 10)
      end
    end
  end
  新装备.炼化属性 = nil
  新装备.炼器属性 = nil
  新装备.特技 = nil
  新装备.套装 = nil
  新装备.套装属性 = nil
  新装备.宝石镶嵌 = nil
  return 新装备
end

local function 构造神兵改造后装备(原装备)
  local 新装备 = 深拷贝表(原装备)
  新装备.识别码 = nil
  新装备.uuid = nil
  if type(原装备.基础属性) == "table" and #原装备.基础属性 > 0 then
    新装备.基础属性 = 重随机属性组(原装备.基础属性)
    提升属性组数值(新装备.基础属性, 1.08, 1)
  end
  if type(原装备.附加属性) == "table" and #原装备.附加属性 > 0 then
    新装备.附加属性 = 重随机属性组(原装备.附加属性)
    提升属性组数值(新装备.附加属性, 1.06, 1)
  end
  新装备.神兵 = true
  新装备.炼化属性 = nil
  新装备.炼器属性 = nil
  新装备.特技 = nil
  新装备.套装 = nil
  新装备.套装属性 = nil
  新装备.宝石镶嵌 = nil
  return 新装备
end

local function 取佩饰名称表(装备)
  if tonumber(装备.分类 or 0) == 1 then
    return 披风名称表 or 披风名称表_本地
  elseif tonumber(装备.分类 or 0) == 5 then
    return 挂件名称表 or 挂件名称表_本地
  elseif tonumber(装备.分类 or 0) == 7 then
    return 面具名称表 or 面具名称表_本地
  elseif tonumber(装备.分类 or 0) == 9 then
    return 戒指名称表 or 戒指名称表_本地
  elseif tonumber(装备.分类 or 0) == 10 then
    return 腰带名称表 or 腰带名称表_本地
  end
end

local function 取佩饰升级后名称(装备, 等级)
  local 名称表 = 取佩饰名称表(装备)
  if type(名称表) ~= "table" then
    return 装备.名称
  end
  if tonumber(装备.分类 or 0) == 1 or tonumber(装备.分类 or 0) == 7 then
    local 性别索引 = tonumber(装备.性别要求 or 0) == 0 and 2 or 1
    return type(名称表[性别索引]) == "table" and 名称表[性别索引][等级] or 装备.名称
  end
  return 名称表[等级] or 装备.名称
end

local function 提升属性组数值(属性组, 比例, 最小值)
  for i = 1, #(属性组 or {}) do
    local 属性 = 属性组[i]
    if type(属性) == "table" then
      local 当前 = tonumber(属性.数值 or 0) or 0
      if math.floor(当前) == 当前 then
        属性.数值 = math.max(最小值 or 1, math.floor(当前 * 比例))
      else
        属性.数值 = math.max(0.1, math.floor(当前 * 比例 * 10) / 10)
      end
    end
  end
end

local function 按默契比例刷新附加属性(属性组, 当前值, 上限值)
  local 比例 = 0
  local 当前 = tonumber(当前值 or 0) or 0
  local 上限 = tonumber(上限值 or 0) or 0
  if 上限 > 0 then
    比例 = math.min(1, 当前 / 上限)
  end
  for i = 1, #(属性组 or {}) do
    local 属性 = 属性组[i]
    if type(属性) == "table" then
      local 基础 = tonumber(属性.满属性基础 or 属性.数值 or 0) or 0
      if type(取数值类型) == "function" and 取数值类型(属性.类型) then
        属性.数值 = math.max(1, math.ceil(基础 * 比例))
      else
        属性.数值 = math.max(0.1, math.ceil(基础 * 比例 * 10) * 0.1)
      end
    end
  end
end

local function 构造炼化结果数据(事件, 装备, 材料列表)
  local 数据 = {状态 = 2, 事件 = 事件, 剩余次数 = 生成剩余次数数据(材料列表), 特技 = 深拷贝表(装备.特技 or {})}
  if 事件 == "装备" then
    数据.旧属性 = 深拷贝表(装备.炼化属性 or {})
    数据.新属性 = 生成基础随机属性(装备炼化候选, 4)
  elseif 事件 == "神兵" then
    数据.旧属性 = 深拷贝表(装备.炼化属性 or {})
    数据.新属性 = 生成基础随机属性(装备炼化候选, tonumber(装备.分类 or 0) == 3 and 4 or 3)
  elseif 事件 == "仙器" then
    数据.旧属性 = 深拷贝表(装备.炼化属性 or {})
    数据.特技 = 生成随机特技()
    数据.新属性 = 生成仙器附加属性(装备.分类)
  elseif 事件 == "神兵炼化2" then
    数据.旧属性 = 深拷贝表(装备.附加属性 or {})
    数据.特技 = 生成随机特技()
    数据.新属性 = {{
      位置 = 0,
      名称 = 装备.名称,
      uuid = 装备.uuid or 装备.识别码,
      识别码 = 装备.识别码,
      特技 = 深拷贝表(数据.特技 or {})
    }}
    local 新属性组 = 生成仙器附加属性(装备.分类)
    for i = 1, #新属性组 do
      数据.新属性[#数据.新属性 + 1] = 新属性组[i]
    end
  elseif 事件 == "炼器" then
    数据.旧属性 = 深拷贝表(装备.炼器属性 or {})
    数据.新属性 = 生成基础随机属性(炼器属性候选, math.max(1, math.min(4, tonumber(装备.开光 or 1) or 1)))
  elseif 事件 == "佩饰" then
    数据.旧基础属性 = 深拷贝表(装备.基础属性 or {})
    数据.旧附加属性 = 深拷贝表(装备.附加属性 or {})
    数据.新基础属性 = 生成基础随机属性(佩饰基础候选, 2)
    数据.新附加属性 = 生成基础随机属性(佩饰附加候选, 2)
    数据.属性要求 = 深拷贝表(装备.属性要求 or {})
    数据.等级要求 = 深拷贝表(装备.等级要求 or {})
  elseif 事件 == "护身符炼化" then
    数据.旧基础属性 = 深拷贝表(装备.基础属性 or {})
    数据.旧附加属性 = 深拷贝表(装备.附加属性 or {})
    数据.新基础属性 = 深拷贝表(装备.基础属性 or {})
    数据.新附加属性 = 生成基础随机属性(护身符附加候选, 3)
    数据.品质 = 装备.品质
  end
  return 数据
end

计算护身符属性数值 = function(类型, 满属性基础, 等级, 品质)
  local 基础 = tonumber(满属性基础 or 0) or 0
  local 当前等级 = tonumber(等级 or 1) or 1
  local 当前品质 = tonumber(品质 or 1) or 1
  if type(取数值类型) == "function" and 取数值类型(类型) then
    return math.floor(基础 * 当前等级 * 当前品质 / 1000)
  end
  local 数值 = math.floor(基础 * 当前等级 * 当前品质 / 100) * 0.1
  if 数值 <= 0 then
    数值 = 0.1
  end
  return 数值
end

生成护身符洗练基础属性 = function(等级, 品质)
  local 来源 = Q_护身符黄字属性
  if type(来源) ~= "table" or #来源 < 2 then
    来源 = 护身符基础候选
  end
  local 第一 = math.random(1, #来源)
  local 第二 = math.random(1, #来源)
  while 第二 == 第一 and #来源 > 1 do
    第二 = math.random(1, #来源)
  end
  local 结果 = {}
  local function 写入(配置)
    local 满属性基础 = tonumber(配置.满属性基础 or 配置.上限 or 1) or 1
    结果[#结果 + 1] = {
      类型 = 配置.类型,
      满属性基础 = 满属性基础,
      数值 = 计算护身符属性数值(配置.类型, 满属性基础, 等级, 品质)
    }
  end
  写入(来源[第一])
  写入(来源[第二])
  return 结果
end

local function 归一化装备部位(部位)
  部位 = tonumber(部位 or 0) or 0
  if 部位 == 13 then
    return 11
  elseif 部位 == 14 then
    return 12
  elseif 部位 >= 1 and 部位 <= 12 then
    return 部位
  end
  return nil
end

local function 按名称推断装备部位(道具, 当前装备)
  local 名称 = tostring(道具 and 道具.名称 or "")
  if 名称 == "" then
    return nil
  end
  local function 名称在表中(列表)
    if type(列表) ~= "table" then
      return false
    end
    for i = 1, #列表 do
      if 列表[i] == 名称 then
        return true
      end
    end
    return false
  end
  if 名称在表中(戒指名称表 or 戒指名称表_本地) then
    if tonumber(道具.左右 or 0) == 2 then
      return 10
    elseif 当前装备 ~= nil and 当前装备[9] == nil then
      return 9
    elseif 当前装备 ~= nil and 当前装备[10] == nil then
      return 10
    end
    return 9
  elseif 名称在表中(腰带名称表 or 腰带名称表_本地) then
    return 11
  elseif 名称在表中(护身符名称表 or 护身符名称表_本地) then
    return 12
  end
  return nil
end

local function 取装备部位(道具, 当前装备)
  return 穿脱事务.解析目标装备槽(道具, 当前装备)
end

local function 更新武器数据(角色)
  local 武器 = 角色.装备 and 角色.装备[3] or nil
  if type(武器) ~= "table" or 武器.名称 == nil then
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

local function 重新计算单机装备属性(角色)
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
          local 类型 = 属性组[i].类型
          local 数值 = tonumber(属性组[i].数值 or 0) or 0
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
  if (角色.气血 or 0) > 角色.最大气血 then
    角色.气血 = 角色.最大气血
  end
  if (角色.魔法 or 0) > 角色.最大魔法 then
    角色.魔法 = 角色.最大魔法
  end
end

local function 校验穿戴条件(角色, 道具)
  return 穿脱事务.校验穿戴资格(角色, 道具)
end

local function 取出售价格(道具)
  if type(道具) ~= "table" then
    return 0
  end
  local 单价 = tonumber(道具.价格 or 0) or 0
  if 单价 <= 0 then
    if 道具.总类 == 2 then
      单价 = 100
    elseif 道具.总类 == 1 then
      单价 = 10
    else
      单价 = 1
    end
  else
    单价 = math.max(1, math.floor(单价 * 0.5))
  end
  local 数量 = tonumber(道具.数量 or 1) or 1
  return 单价 * 数量
end

local function 确保道具仓库(存档, 账号, 角色)
  local 仓库 = 存档:读取仓库(账号, 角色.数字id) or {}
  for i = 1, 5 do
    if type(仓库[i]) ~= "table" then
      仓库[i] = {}
    end
  end
  return 仓库
end

local function 取仓库页数据(仓库, 页数)
  local 页 = tonumber(页数 or 1) or 1
  if 页 < 1 then
    页 = 1
  elseif 页 > 5 then
    页 = 5
  end
  if type(仓库[页]) ~= "table" then
    仓库[页] = {}
  end
  return 页, 仓库[页]
end

local function 初始化单机任务(角色数据)
  if 角色数据.单机任务 == nil then
    角色数据.单机任务 = {阶段 = 1}
  elseif 角色数据.单机任务.阶段 == nil then
    角色数据.单机任务.阶段 = 1
  end
end

local function 取单机任务内容(角色数据)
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
    当前任务 = {"单机新手引导", "东海渔村的基础交互已经体验过一遍。", "继续和渔村里的 NPC 聊聊，熟悉基础买卖和传送。", 0, 9997}
    追踪 = {"单机新手引导", "熟悉渔村基础交互", 0, 0, nil}
  elseif 阶段 == 6 then
    当前任务 = {"单机新手引导", "渔村的基础流程已经串起来了。", "继续和渔村 NPC 熟悉恢复、商店和传送。", 0, 9997}
    追踪 = {"单机新手引导", "熟悉渔村常用功能", 0, 0, nil}
  elseif 阶段 == 7 then
    当前任务 = {"单机新手引导", "渔村只保留基础功能。", "去药店、武器店或者郎中那里看看。", 0, 9997}
    追踪 = {"单机新手引导", "查看渔村基础店铺", 0, 0, nil}
  elseif 阶段 == 8 then
    当前任务 = {"单机新手引导", "渔村的基础交互已经串起来了。", "继续自由探索渔村。", 0, 9997}
    追踪 = {"单机新手引导", "自由探索渔村", 0, 0, nil}
  elseif 阶段 == 9 then
    当前任务 = {"单机新手引导", "渔村的第一批基础交互已经打通。", "去武器店买一件基础装备。", 0, 9997}
    追踪 = {"单机新手引导", "购买一件基础装备", 0, 0, nil}
  elseif 阶段 == 10 then
    当前任务 = {"单机新手引导", "你已经买到了第一件装备。", "打开包裹，把刚买的装备穿到身上。", 0, 9997}
    追踪 = {"单机新手引导", "穿上一件装备", 0, 0, nil}
  elseif 阶段 == 11 then
    当前任务 = {"单机新手引导", "装备已经穿好了。", "去药店买一份药，再实际使用一次。", 0, 9997}
    追踪 = {"单机新手引导", "买药并使用一次", 0, 0, nil}
  elseif 阶段 == 12 then
    当前任务 = {"单机新手引导", "渔村前期的基础玩法已经串起来了。", "继续使用渔村基础功能。", 0, 9997}
    追踪 = {"单机新手引导", "使用渔村基础功能", 0, 0, nil}
  elseif 阶段 == 13 then
    当前任务 = {"单机新手引导", "渔村基础流程已经稳定。", "去药店或武器店再熟悉一次买卖。", 0, 9997}
    追踪 = {"单机新手引导", "熟悉基础买卖", 0, 0, nil}
  elseif 阶段 == 14 then
    当前任务 = {"单机新手引导", "渔村基础流程已经没有更多新入口。", "继续在渔村自由活动。", 0, 9997}
    追踪 = {"单机新手引导", "自由活动", 0, 0, nil}
  elseif 阶段 >= 15 then
    当前任务 = {"单机新手引导", "你已经完成了渔村当前版本的单机成长闭环。", "继续自由探索渔村。", 0, 9997}
    追踪 = {"单机新手引导", "渔村闭环已完成", 0, 0, nil}
  end
  return {当前任务}, 追踪
end

local function 生成任务刷新回包(角色数据)
  local 任务数据, 追踪数据 = 取单机任务内容(角色数据)
  return {
    {序号 = 40, 内容 = 任务数据},
    {序号 = 46, 内容 = 追踪数据}
  }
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

local function 生成状态追踪回包(角色数据)
  清理过期摄妖香状态(角色数据)
  清理无效六脉状态(角色数据)
  local 回包 = {
    {序号 = 47, 内容 = {}}
  }
  local _, 主线追踪 = 取单机任务内容(角色数据)
  if 主线追踪 ~= nil then
    回包[#回包 + 1] = {序号 = 46, 内容 = 主线追踪}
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
  return 回包
end

function 本地道具服务:初始化(状态, 存档)
  self.状态 = 状态
  self.存档 = 存档
end

function 本地道具服务:清理交易状态(保留锁定)
  self.状态:设置单机交易中(nil)
  self.状态:清理单机交易目标()
  if not 保留锁定 then
    self.状态:清理单机交易锁定内容()
  end
end

function 本地道具服务:清理摊位浏览状态(保留购买缓存)
  self.状态:清理当前浏览摊位()
  if not 保留购买缓存 then
    self.状态:清理单机购买摊位()
  end
end

function 本地道具服务:处理(序号, 内容)
  return 本地道具服务模块.分发(self, 序号, 内容)
end

local function 同步当前道具缓存(self, 角色, 当前账号)
  if type(角色) == "table" and type(当前账号) == "string" and 当前账号 ~= "" then
    self.状态:设置当前道具数据(self.存档:读取道具(当前账号, 角色.数字id) or {})
  end
end

local function 写入当前道具缓存(self, 道具列表)
  if type(道具列表) ~= "table" then
    道具列表 = {}
  end
  self.状态:设置当前道具数据(道具列表)
end

local function 读取当前道具列表(self, 角色, 当前账号)
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" then
    return {}
  end
  local 道具列表 = self.状态:取当前道具数据()
  if type(道具列表) == "table" then
    return 道具列表
  end
  道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
  self.状态:设置当前道具数据(道具列表)
  return 道具列表
end










local function 构造气血魔法状态回包(服务实例, 角色数据)
  if type(服务实例) == "table" and type(服务实例.生成气血魔法回包) == "function" then
    return 服务实例:生成气血魔法回包(角色数据)
  end
  local 内容 = {{
    气血 = tonumber(角色数据.气血 or 0) or 0,
    最大气血 = tonumber(角色数据.最大气血 or 0) or 0,
    魔法 = tonumber(角色数据.魔法 or 0) or 0,
    最大魔法 = tonumber(角色数据.最大魔法 or 0) or 0,
    愤怒 = tonumber(角色数据.愤怒 or 0) or 0
  }}
  if type(角色数据.参战宝宝) == "table" and 角色数据.参战宝宝.认证码 ~= nil then
    内容[2] = {
      气血 = tonumber(角色数据.参战宝宝.气血 or 0) or 0,
      最大气血 = tonumber(角色数据.参战宝宝.最大气血 or 0) or 0,
      魔法 = tonumber(角色数据.参战宝宝.魔法 or 0) or 0,
      最大魔法 = tonumber(角色数据.参战宝宝.最大魔法 or 0) or 0
    }
  end
  return {序号 = 5506, 内容 = 内容}
end

function 本地道具服务:处理使用道具(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子 = 0
  if type(内容) == "table" then
    格子 = tonumber(内容.编号 or 内容.道具 or 内容.id) or 0
  end
  if 格子 <= 0 then
    return {}
  end
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 道具 = 道具列表[格子]
  if type(道具) ~= "table" or 道具.名称 == nil then
    return self:处理刷新道具()
  end
  清理过期符文状态(角色, "强法符文状态", "强法符文")
  清理过期符文状态(角色, "抗性符文状态", "抗性符文")
  清理过期符文状态(角色, "增益符文状态", "增益符文")
  清理过期一倍经验状态(角色)
  local 回包 = 本地道具服务模块.道具使用前半(self, 角色, 当前账号, 格子, 道具, 道具列表, {
    取恢复数值 = 取恢复数值,
    生成气血魔法回包 = function(角色数据)
      return 构造气血魔法状态回包(self, 角色数据)
    end,
    统计包裹空位 = 统计包裹空位,
    生成状态追踪回包 = 生成状态追踪回包,
    取随机宝石名称 = 取随机宝石名称,
    构造宝石道具 = 构造宝石道具,
    构造月卡刷新数据 = 构造月卡刷新数据,
    统计指定名称道具数量 = 统计指定名称道具数量,
    扣减指定名称道具 = 扣减指定名称道具,
    构造普通道具 = 构造普通道具,
    构造佩饰礼包奖励 = 构造佩饰礼包奖励,
    深拷贝数据 = 深拷贝数据,
    取坐骑初值上限 = 取坐骑初值上限,
    取坐骑经验需求 = 取坐骑经验需求,
    取坐骑等级上限 = 取坐骑等级上限,
    取坐骑技能熟练上限 = 取坐骑技能熟练上限,
    构造可叠加普通道具 = 构造可叠加普通道具,
    取随机神兵名称 = 取随机神兵名称,
    构造神兵道具 = 构造神兵道具,
    构造随机变身卡道具 = 构造随机变身卡道具,
    发放普通奖励列表 = 发放普通奖励列表,
    固定召唤兽宝盒映射 = 固定召唤兽宝盒映射,
    随机召唤兽道具池 = 随机召唤兽道具池,
    构造新召唤兽 = 构造新召唤兽,
    生成召唤兽刷新回包 = 生成召唤兽刷新回包,
    取随机仙器名称 = 取随机仙器名称,
    构造仙器道具 = 构造仙器道具,
    藏宝图奖励池 = 藏宝图奖励池,
    高级藏宝图奖励池 = 高级藏宝图奖励池,
    超级藏宝图奖励池 = 超级藏宝图奖励池,
    本地道具服务道具使用前半 = 本地道具服务模块.道具使用前半
  })
  if 回包 ~= nil then
    return 回包
  end
  return 本地道具服务模块.道具使用后半(self, 角色, 当前账号, 格子, 道具, 道具列表, {
    取恢复数值 = 取恢复数值,
    统计包裹空位 = 统计包裹空位,
    生成状态追踪回包 = 生成状态追踪回包,
    取随机宝石名称 = 取随机宝石名称,
    构造宝石道具 = 构造宝石道具,
    构造月卡刷新数据 = 构造月卡刷新数据,
    统计指定名称道具数量 = 统计指定名称道具数量,
    扣减指定名称道具 = 扣减指定名称道具,
    构造普通道具 = 构造普通道具,
    构造佩饰礼包奖励 = 构造佩饰礼包奖励,
    深拷贝数据 = 深拷贝数据,
    取坐骑初值上限 = 取坐骑初值上限,
    取坐骑经验需求 = 取坐骑经验需求,
    取坐骑等级上限 = 取坐骑等级上限,
    取坐骑技能熟练上限 = 取坐骑技能熟练上限,
    构造可叠加普通道具 = 构造可叠加普通道具,
    取随机神兵名称 = 取随机神兵名称,
    构造神兵道具 = 构造神兵道具,
    构造随机变身卡道具 = 构造随机变身卡道具,
    发放普通奖励列表 = 发放普通奖励列表,
    固定召唤兽宝盒映射 = 固定召唤兽宝盒映射,
    随机召唤兽道具池 = 随机召唤兽道具池,
    构造新召唤兽 = 构造新召唤兽,
    生成召唤兽刷新回包 = 生成召唤兽刷新回包,
    取随机仙器名称 = 取随机仙器名称,
    构造仙器道具 = 构造仙器道具,
    藏宝图奖励池 = 藏宝图奖励池,
    高级藏宝图奖励池 = 高级藏宝图奖励池,
    超级藏宝图奖励池 = 超级藏宝图奖励池,
    本地道具服务道具使用前半 = 本地道具服务模块.道具使用前半,
    本地道具服务道具使用杂项 = 本地道具服务模块.道具使用杂项,
    本地道具服务日常消耗 = 本地道具服务模块.日常消耗,
    本地道具服务物品中段 = 本地道具服务模块.物品中段,
    本地道具服务礼包 = 本地道具服务模块.礼包,
    四阶仙器礼盒奖励表 = 四阶仙器礼盒奖励表,
    生成任务刷新回包 = 生成任务刷新回包,
    清理过期符文状态 = 清理过期符文状态,
    清理过期一倍经验状态 = 清理过期一倍经验状态
  })
end

本地道具服务模块.基础操作(本地道具服务, {
  读取当前道具列表 = 读取当前道具列表,
  写入当前道具缓存 = 写入当前道具缓存,
  取出售价格 = 取出售价格,
  统计包裹空位 = 统计包裹空位,
  取恢复数值 = 取恢复数值,
  判定可穿戴分类 = 穿脱事务.判定可穿戴分类,
  校验穿戴资格 = 穿脱事务.校验穿戴资格,
  解析目标装备槽 = 穿脱事务.解析目标装备槽,
  执行穿戴事务 = 穿脱事务.执行穿戴事务,
  执行卸下事务 = 穿脱事务.执行卸下事务,
  校验穿戴条件 = 穿脱事务.校验穿戴资格,
  取装备部位 = 穿脱事务.解析目标装备槽,
  更新武器数据 = 更新武器数据,
  重新计算单机装备属性 = 重新计算单机装备属性,
  生成任务刷新回包 = 生成任务刷新回包,
  构造普通道具 = 构造普通道具,
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.仓储(本地道具服务, {
  读取当前道具列表 = 读取当前道具列表,
  写入当前道具缓存 = 写入当前道具缓存,
  同步当前道具缓存 = 同步当前道具缓存,
  取包裹回包 = 取包裹回包,
  确保道具仓库 = 确保道具仓库,
  取仓库页数据 = 取仓库页数据,
  整理道具列表 = 整理道具列表,
  读取当前道具列表 = 读取当前道具列表,
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.宝箱对话(本地道具服务, {
  深拷贝数据 = 深拷贝数据,
  发放普通奖励列表 = 发放普通奖励列表,
  取召唤兽技能名称 = 取召唤兽技能名称
})

本地道具服务模块.地煞星(本地道具服务, {
  读取当前道具列表 = 读取当前道具列表,
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.孩子(本地道具服务, {
  读取当前道具列表 = 读取当前道具列表,
  同步孩子参战数据 = 同步孩子参战数据,
  计算孩子评价 = 计算孩子评价,
  取参战孩子编号 = 取参战孩子编号,
  取孩子职业属性上限 = 取孩子职业属性上限,
  统计孩子已满属性数 = 统计孩子已满属性数,
  查找可消耗道具格子 = 查找可消耗道具格子,
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.召唤兽列表(本地道具服务, {
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.召唤兽操作(本地道具服务, {
  查找召唤兽 = 查找召唤兽,
  生成召唤兽刷新回包 = 生成召唤兽刷新回包,
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.法宝(本地道具服务, {
  深拷贝数据 = 深拷贝数据,
  读取当前道具列表 = 读取当前道具列表
})

本地道具服务模块.法宝补灵气(本地道具服务, {
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.召唤兽饰品(本地道具服务, {
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.补给(本地道具服务, {
  读取当前道具列表 = 读取当前道具列表,
  取恢复数值 = 取恢复数值,
  统计包裹空位 = 统计包裹空位,
  构造普通道具 = 构造普通道具,
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.摆摊(本地道具服务, {
  深拷贝数据 = 深拷贝数据,
  读取当前道具列表 = 读取当前道具列表
})

本地道具服务模块.给予交易(本地道具服务, {
  读取当前道具列表 = 读取当前道具列表,
  写入最近联系人 = 写入最近联系人,
  写入当前道具缓存 = 写入当前道具缓存,
  深拷贝数据 = 深拷贝数据
})

rawset(本地道具服务, "取装备投放共享", function()
  local 装备投放 = require("script/singleplayer/runtime/equipment_grant")
  return {
    构造装备实例 = 装备投放.构造装备实例,
    发放装备实例 = 装备投放.发放装备实例,
    批量发放装备实例 = 装备投放.批量发放装备实例,
    构造普通装备道具 = 构造普通装备道具,
    构造神兵道具 = 构造神兵道具,
    构造仙器道具 = 构造仙器道具,
    构造佩饰道具 = 构造佩饰道具,
    构造护身符道具 = 构造护身符道具,
    构造宝宝装备道具 = 构造宝宝装备道具,
    生成佩饰等级要求 = 生成佩饰等级要求,
    补全道具唯一标识 = 补全道具唯一标识,
    补全装备原型字段 = 补全装备原型字段,
    深拷贝表 = 深拷贝表
  }
end)

rawset(本地道具服务, "发放装备实例", function(存档, 账号, 角色ID, 规格, 角色上下文)
  local 装备投放 = require("script/singleplayer/runtime/equipment_grant")
  return 装备投放.发放装备实例(本地道具服务.取装备投放共享(), 存档, 账号, 角色ID, 规格, 角色上下文)
end)

rawset(本地道具服务, "批量发放装备实例", function(存档, 账号, 角色ID, 规格列表, 角色上下文)
  local 装备投放 = require("script/singleplayer/runtime/equipment_grant")
  return 装备投放.批量发放装备实例(本地道具服务.取装备投放共享(), 存档, 账号, 角色ID, 规格列表, 角色上下文)
end)

本地道具服务模块.神兵仙器(本地道具服务, {
  读取当前道具列表 = 读取当前道具列表,
  构造炼化结果数据 = 构造炼化结果数据,
  生成剩余次数数据 = 生成剩余次数数据,
  构造仙器道具 = 构造仙器道具,
  发放装备实例 = 本地道具服务.发放装备实例,
  重新计算单机装备属性 = 重新计算单机装备属性,
  生成仙器附加属性 = 生成仙器附加属性,
  生成基础随机属性 = 生成基础随机属性,
  深拷贝表 = 深拷贝表
})

本地道具服务模块.仙器升级(本地道具服务, {
  读取当前道具列表 = 读取当前道具列表,
  构造仙器道具 = 构造仙器道具,
  发放装备实例 = 本地道具服务.发放装备实例
})

本地道具服务模块.宝宝装备(本地道具服务, {
  统计指定名称道具数量 = 统计指定名称道具数量,
  扣减指定名称道具 = 扣减指定名称道具,
  构造宝宝装备道具 = 构造宝宝装备道具,
  发放装备实例 = 本地道具服务.发放装备实例,
  生成宝宝装备基础属性 = 生成宝宝装备基础属性
})

本地道具服务模块.装备打造(本地道具服务, {
  构造重练后装备 = 构造重练后装备,
  构造打造后装备 = 构造打造后装备,
  发放装备实例 = 本地道具服务.发放装备实例,
  取佩饰升级后名称 = 取佩饰升级后名称,
  生成佩饰等级要求 = 生成佩饰等级要求,
  重新计算单机装备属性 = 重新计算单机装备属性,
  提升属性组数值 = 提升属性组数值,
  深拷贝表 = 深拷贝表
})

本地道具服务模块.装备改造(本地道具服务, {
  构造神兵改造后装备 = 构造神兵改造后装备,
  发放装备实例 = 本地道具服务.发放装备实例,
  构造炼化结果数据 = 构造炼化结果数据,
  生成剩余次数数据 = 生成剩余次数数据,
  重新计算单机装备属性 = 重新计算单机装备属性,
  深拷贝表 = 深拷贝表
})

本地道具服务模块.道具使用尾巴(本地道具服务, {
  统计包裹空位 = 统计包裹空位,
  发放普通奖励列表 = 发放普通奖励列表,
  发放装备实例 = 本地道具服务.发放装备实例,
  批量发放装备实例 = 本地道具服务.批量发放装备实例,
  构造仙器道具 = 构造仙器道具,
  取随机仙器名称 = 取随机仙器名称,
  固定召唤兽宝盒映射 = 固定召唤兽宝盒映射,
  随机召唤兽道具池 = 随机召唤兽道具池,
  构造新召唤兽 = 构造新召唤兽,
  生成召唤兽刷新回包 = 生成召唤兽刷新回包,
  养育宝匣奖励池 = 养育宝匣奖励池,
  宝宝装备礼盒名称池 = 宝宝装备礼盒名称池,
  构造宝宝装备道具 = 构造宝宝装备道具,
  构造佩饰道具 = 构造佩饰道具,
  构造佩饰礼包奖励 = 构造佩饰礼包奖励,
  本地道具服务礼包 = 本地道具服务模块.礼包,
  深拷贝数据 = 深拷贝数据,
  四阶仙器礼盒奖励表 = 四阶仙器礼盒奖励表,
  生成任务刷新回包 = 生成任务刷新回包,
  任务刷新回包 = 生成任务刷新回包
})

本地道具服务模块.召唤兽对话(本地道具服务, {
  深拷贝数据 = 深拷贝数据,
  取召唤兽技能名称 = 取召唤兽技能名称
})

本地道具服务模块.召唤兽技能选择(本地道具服务, {
  深拷贝数据 = 深拷贝数据
})

本地道具服务模块.道具选择(本地道具服务, {
  深拷贝数据 = 深拷贝数据,
  发放装备实例 = 本地道具服务.发放装备实例
})
本地道具服务模块.道具使用后半(本地道具服务, {
  深拷贝数据 = 深拷贝数据,
  读取当前道具列表 = 读取当前道具列表,
  取恢复数值 = 取恢复数值,
  生成气血魔法回包 = function(角色数据)
    return 构造气血魔法状态回包(本地道具服务, 角色数据)
  end,
  统计包裹空位 = 统计包裹空位,
  生成状态追踪回包 = 生成状态追踪回包,
  取随机宝石名称 = 取随机宝石名称,
  构造宝石道具 = 构造宝石道具,
  构造月卡刷新数据 = 构造月卡刷新数据,
  统计指定名称道具数量 = 统计指定名称道具数量,
  扣减指定名称道具 = 扣减指定名称道具,
  构造普通道具 = 构造普通道具,
  构造佩饰礼包奖励 = 构造佩饰礼包奖励,
  取坐骑初值上限 = 取坐骑初值上限,
  取坐骑经验需求 = 取坐骑经验需求,
  取坐骑等级上限 = 取坐骑等级上限,
  取坐骑技能熟练上限 = 取坐骑技能熟练上限,
  构造可叠加普通道具 = 构造可叠加普通道具,
  取随机神兵名称 = 取随机神兵名称,
  构造神兵道具 = 构造神兵道具,
  构造随机变身卡道具 = 构造随机变身卡道具,
  发放普通奖励列表 = 发放普通奖励列表,
  发放装备实例 = 本地道具服务.发放装备实例,
  批量发放装备实例 = 本地道具服务.批量发放装备实例,
  固定召唤兽宝盒映射 = 固定召唤兽宝盒映射,
  随机召唤兽道具池 = 随机召唤兽道具池,
  构造新召唤兽 = 构造新召唤兽,
  生成召唤兽刷新回包 = 生成召唤兽刷新回包,
  取随机仙器名称 = 取随机仙器名称,
  构造仙器道具 = 构造仙器道具,
  藏宝图奖励池 = 藏宝图奖励池,
  高级藏宝图奖励池 = 高级藏宝图奖励池,
  超级藏宝图奖励池 = 超级藏宝图奖励池,
  本地道具服务道具使用前半 = 本地道具服务模块.道具使用前半,
  本地道具服务道具使用杂项 = 本地道具服务模块.道具使用杂项,
  清理过期符文状态 = 清理过期符文状态,
  清理过期一倍经验状态 = 清理过期一倍经验状态,
  本地道具服务日常消耗 = 本地道具服务模块.日常消耗,
  本地道具服务物品中段 = 本地道具服务模块.物品中段,
  本地道具服务道具使用尾巴 = 本地道具服务模块.道具使用尾巴,
  本地道具服务礼包 = 本地道具服务模块.礼包,
  四阶仙器礼盒奖励表 = 四阶仙器礼盒奖励表,
  生成任务刷新回包 = 生成任务刷新回包,
  召唤兽道具后段 = 本地道具服务模块.召唤兽道具后段
})

return 本地道具服务
