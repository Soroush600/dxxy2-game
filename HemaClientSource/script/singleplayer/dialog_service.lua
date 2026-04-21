local 本地对话服务 = class()
local 深拷贝数据
local 本地对话服务特殊选择 = require("script/singleplayer/dialog_service_special_selection")
local 本地对话服务商店入口 = require("script/singleplayer/dialog_service_shop_entry")
local 本地对话服务任务引导 = require("script/singleplayer/dialog_service_quest_guidance")
local 本地对话服务传送治疗试炼 = require("script/singleplayer/dialog_service_transport_heal_trial")
local 本地对话服务物品入口 = require("script/singleplayer/dialog_service_item_entry")
local 对话兜底策略 = require("script/singleplayer/dialog_service_fallback")
local 入口常量 = require("script/singleplayer/runtime/entry_constants")

local function 取NPC数据(地图编号, NPC编号)
  if 场景取假人表 == nil then
    pcall(require, "script/data_center/场景NPC")
  end
  if type(场景取假人表) ~= "function" then
    return nil
  end
  local 列表 = 场景取假人表(地图编号, nil, 1) or {}
  return 列表[tonumber(NPC编号 or 0)]
end

local function 确保商店数据()
  if 商店数据 == nil then
    pcall(require, "script/game_data_center/商店数据库")
  end
  return 商店数据
end

local function 取商店键(上下文)
  local NPC名称 = type(上下文) == "table" and tostring(上下文.NPC名称 or "") or ""
  if NPC名称 == "药店老板" then
    return "东海渔村药店"
  elseif NPC名称 == "杂货店老板" then
    return "东海渔村杂货店"
  elseif NPC名称 == "服装店老板" then
    return "东海渔村药店"
  elseif NPC名称 == "武器店老板" then
    return "东海渔村武器店"
  end
  return nil
end

local function 取包裹回包(存档, 账号, 角色)
  local 道具 = 存档:读取道具(账号, 角色.数字id) or {}
  local 包裹 = {银子 = 角色.银子 or 0, 师贡 = 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 道具 = {}, 限制 = {}}
  for i = 1, 144 do
    包裹.道具[i] = 道具[i]
  end
  return {{序号 = 3501, 内容 = 包裹}, {序号 = 3502, 内容 = {道具 = 包裹.道具}}}
end

local function 生成商店选项(商店键)
  local 数据 = 确保商店数据()
  if type(数据) ~= "table" or type(数据[商店键]) ~= "table" then
    return nil
  end
  local 选项 = {}
  for i = 1, math.min(3, #数据[商店键]) do
    local 条目 = 数据[商店键][i]
    选项[#选项 + 1] = "买下" .. tostring(条目.名称 or "物品") .. "（" .. tostring(条目.价格 or 0) .. "两）"
  end
  选项[#选项 + 1] = "我只是看看"
  return 选项, 数据[商店键]
end

local function 生成卖出选项()
  return nil, nil
end

local function 生成任务刷新回包()
  return {}
end

local function 更新单机任务阶段()
  return false
end

local function 发放新手奖励(存档, 账号, 角色)
  if 角色.单机奖励 == nil then
    角色.单机奖励 = {}
  end
  if 角色.单机奖励.渔村补给 == true then
    return false
  end
  存档:添加道具(账号, 角色.数字id, {名称 = "黑山药", 总类 = 1, 分类 = 4, 子类 = 1, 可叠加 = true, 数量 = 3})
  存档:添加道具(账号, 角色.数字id, {名称 = "香草", 总类 = 1, 分类 = 4, 子类 = 2, 可叠加 = true, 数量 = 3})
  角色.单机奖励.渔村补给 = true
  return true
end

local function 发放塔试炼奖励()
  return false
end

local function 取本地系统服务(服务)
  if 服务.系统服务 == nil then
    服务.系统服务 = require("script/singleplayer/system_service")(服务.状态, 服务.存档)
  end
  return 服务.系统服务
end

local function 生成普通回复(NPC)
  local 名称 = NPC.名称 or "神秘人物"
  local 分类 = NPC.分类 or "普通"
  if 名称 == "渔夫" then
    return "想在渔村附近走动的话，我可以送你回村口。", {"送我回渔村", "我再逛逛"}
  elseif 名称 == "大海龟" then
    return "要不要来一场比试？", {"开始比试", "我只是看看"}
  elseif 名称 == "虾兵" or 名称 == "香花仙子" or 名称 == "鸿雁仙子" then
    return "当前只保留渔村基础交互。", {"送我回渔村", "我再逛逛"}
  elseif 名称 == "江湖郎中" then
    return "我先帮你恢复状态。", {"帮我治疗", "我先忙别的"}
  elseif 名称 == "渔村村长" then
    return "先在东海渔村熟悉一下环境。", {"领取新手补给", "我先四处看看"}
  elseif 名称 == "乞丐" then
    return "唉，近来手头紧。", {"给你100两", "我身上也不宽裕"}
  elseif 名称 == "药店老板" then
    return "出门在外，药总是要备一些的。", {"我想买点东西", "我想卖点东西", "我只是看看"}
  elseif 名称 == "武器店老板" then
    return "先把兵器准备好。", {"购买", "我想卖点东西", "我只是看看"}
  elseif 名称 == "服装店老板" then
    return "先挑件合身的。", {"我想买点东西", "先不买了"}
  elseif 名称 == "超级巫医" then
    return "我也能帮你恢复状态。", {"帮我治疗", "我只是看看"}
  elseif 名称 == "超级管家" then
    return "当前只保留渔村基础交互。", {"打开便捷商店(\"东海渔村药店\")", "打开便捷商店(\"东海渔村杂货店\")", "打开退出界面", "我只是看看"}
  elseif 分类 == "传送" then
    return "我这里现在只保留回渔村。", {"送我回渔村", "我再看看"}
  elseif 分类 == "商业" then
    return "店铺已经接通基础买卖。", {"我想买点东西", "我想卖点东西", "我只是看看"}
  end
  return 对话兜底策略.生成兜底对话(NPC), 对话兜底策略.生成兜底选项(NPC)
end

function 本地对话服务:初始化(状态, 存档)
  self.状态 = 状态
  self.存档 = 存档
end

function 本地对话服务:处理(序号, 内容)
  if type(self.状态:取角色()) ~= "table" or type(self.状态:取账号()) ~= "string" then
    self.状态:清理对话上下文()
    return {}
  end
  if 序号 == 1501 then
    return self:处理打开对话(内容)
  elseif 序号 == 1502 then
    return self:处理选择对话(内容)
  end
  self.状态:清理对话上下文()
  return {}
end

function 本地对话服务:处理打开对话(内容)
  local 当前账号 = self.状态:取账号()
  local 角色 = self.状态:取角色()
  local 地图编号 = 角色.地图数据 and 角色.地图数据.编号 or 0
  local NPC编号 = 0
  local 请求名称 = ""
  if type(内容) == "table" then
    地图编号 = tonumber(内容.地图) or 地图编号
    NPC编号 = tonumber(内容.编号 or 内容.id or 内容.NPC编号) or 0
    请求名称 = tostring(内容.名称 or "")
  end
  local NPC = 取NPC数据(地图编号, NPC编号) or {}
  NPC.地图编号 = 地图编号
  if NPC.名称 == nil and 请求名称 ~= "" then
    NPC.名称 = 请求名称
  end
  local 对话, 选项 = 生成普通回复(NPC)
  local 商店键 = 取商店键({NPC名称 = NPC.名称 or ""})
  self.状态:设置对话上下文({
    地图编号 = 地图编号,
    NPC编号 = NPC编号,
    NPC名称 = NPC.名称 or 请求名称 or "神秘人物",
    NPC分类 = NPC.分类 or "普通",
    NPC称谓 = NPC.称谓 or "",
    商店键 = 商店键,
    卖出映射 = nil
  })
  return {{
    序号 = 1501,
    内容 = {
      模型 = NPC.模型 or "",
      名称 = NPC.名称 or 请求名称 or "神秘人物",
      对话 = 对话,
      选项 = 选项,
      NPC编号 = NPC编号
    }
  }}
end

function 本地对话服务:处理选择对话(内容)
  local 事件 = type(内容) == "table" and (内容.事件 or 内容[1]) or 内容
  if type(事件) ~= "string" or 事件 == "" then
    self.状态:清理对话上下文()
    return {}
  end
  if 事件 == "我只是看看" or 事件 == "我再逛逛" or 事件 == "我再看看" or 事件 == "先不买了" or 事件 == "我先忙别的" or 事件 == "我先四处看看" or 事件 == "我身上也不宽裕" then
    self.状态:清理对话上下文()
    return {}
  end
  local 上下文 = self.状态:取对话上下文()
  if type(上下文) ~= "table" then
    self.状态:清理对话上下文()
    return {{序号 = 7, 内容 = "#Y/当前对话已失效，请重新打开对话窗口。"}}
  end
  local 特殊回包 = self:处理特殊选择(self.状态:取账号(), self.状态:取角色(), 事件, 上下文)
  if 特殊回包 ~= nil then return 特殊回包 end
  local 商店回包 = self:处理商店入口(self.状态:取账号(), self.状态:取角色(), 事件, 上下文)
  if 商店回包 ~= nil then return 商店回包 end
  local 任务引导回包 = self:处理任务引导(self.状态:取账号(), self.状态:取角色(), 事件, 上下文)
  if 任务引导回包 ~= nil then return 任务引导回包 end
  local 传送治疗回包 = self:处理传送治疗试炼(self.状态:取账号(), self.状态:取角色(), 事件, 上下文)
  if 传送治疗回包 ~= nil then return 传送治疗回包 end
  local 物品回包 = self:处理物品入口(self.状态:取账号(), self.状态:取角色(), 事件, 上下文)
  if 物品回包 ~= nil then return 物品回包 end
  self.状态:清理对话上下文()
  return {{序号 = 1501, 内容 = {模型 = "", 名称 = 上下文.NPC名称 or "神秘人物", 对话 = "当前只保留渔村基础交互。", 选项 = {"我知道了"}, NPC编号 = 上下文.NPC编号}}}
end

本地对话服务特殊选择(本地对话服务, {取本地系统服务 = 取本地系统服务})
本地对话服务商店入口(本地对话服务, {生成商店选项 = 生成商店选项, 生成卖出选项 = 生成卖出选项})
本地对话服务任务引导(本地对话服务, {生成任务刷新回包 = 生成任务刷新回包, 更新单机任务阶段 = 更新单机任务阶段})
本地对话服务传送治疗试炼(本地对话服务, {生成任务刷新回包 = 生成任务刷新回包, 发放塔试炼奖励 = 发放塔试炼奖励, 取包裹回包 = 取包裹回包, 统计指定名称道具数量 = function() return 0 end, 更新单机任务阶段 = 更新单机任务阶段})
本地对话服务物品入口(本地对话服务, {取包裹回包 = 取包裹回包, 统计指定名称道具数量 = function() return 0 end, 扣减指定名称道具 = function() return true end, 生成任务刷新回包 = 生成任务刷新回包, 更新单机任务阶段 = 更新单机任务阶段, 发放新手奖励 = 发放新手奖励, 取四阶仙器礼盒名称 = function() return "男人四阶仙器礼盒" end, 生成商店选项 = 生成商店选项})

return 本地对话服务
