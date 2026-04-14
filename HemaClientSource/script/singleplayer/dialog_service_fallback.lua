local M = {}
local 关键词组 = require("script/singleplayer/dialog_service_keyword_groups")
local 入口常量 = require("script/singleplayer/runtime/entry_constants")

local function 关键词命中(名称, ...)
  for i = 1, select("#", ...) do
    local 关键词 = select(i, ...)
    if 名称:find(关键词) then
      return true
    end
  end
  return false
end

local function 按优先顺序重排(选项, 优先列表)
  local 已选 = {}
  local 输出 = {}
  for _, 项 in ipairs(优先列表) do
    for idx, 候选 in ipairs(选项) do
      if not 已选[idx] and 候选 == 项 then
        输出[#输出 + 1] = 候选
        已选[idx] = true
        break
      end
    end
  end
  for idx, 候选 in ipairs(选项) do
    if not 已选[idx] then
      输出[#输出 + 1] = 候选
    end
  end
  return 输出
end

local function 追加模板范围(列表, 模板, 起始, 结束)
  for i = 起始, 结束 do
    列表[#列表 + 1] = string.format(模板, i)
  end
end

local function 追加日历快捷传送选项(列表)
  入口常量.追加日历快捷传送事件(列表, "打开日历快捷传送(%s)")
end

function M.生成兜底选项(NPC)
  local 分类 = tostring(NPC.分类 or "")
  local 名称 = tostring(NPC.名称 or "")
  if 分类 == "传送" or 关键词命中(名称, table.unpack(关键词组.传送)) then
    return {"送我回渔村", "我再看看"}
  elseif 分类 == "商业" or 关键词命中(名称, table.unpack(关键词组.商业)) then
    return {"我想买点东西", "打开便捷商店(\"东海渔村药店\")", "打开便捷商店(\"东海渔村杂货店\")", "我想卖点东西", "我只是看看"}
  elseif 关键词命中(名称, table.unpack(关键词组.郎中)) then
    return {"帮我治疗", "打开快捷补给(内容, 1, \"加血\")", "打开快捷补给(内容, 2, \"加蓝\")", "我先忙别的"}
  end
  local 选项 = {
    "打开好友列表",
    "打开队伍栏",
    "打开帮派入口",
    "打开快捷技能",
    "打开退出界面",
    "打开排行榜({分类 = 1, 页数 = 1})",
    "打开快捷补给(内容, 1, \"加血\")",
    "打开快捷补给(内容, 2, \"加蓝\")",
    "我只是看看"
  }
  追加模板范围(选项, "领取累计礼包(%d)", 入口常量.累计礼包序号范围.起始, 入口常量.累计礼包序号范围.结束)

  if 关键词命中(名称, table.unpack(关键词组.帮派)) then
    return 按优先顺序重排(选项, {
      "打开帮派入口",
      "打开队伍栏",
      "打开好友列表"
    })
  end
  return 选项
end

function M.生成兜底对话(NPC)
  local 分类 = tostring(NPC.分类 or "")
  local 名称 = tostring(NPC.名称 or "")
  if 分类 == "传送" or 关键词命中(名称, table.unpack(关键词组.传送)) then
    return 名称 .. " 已接入回渔村入口。"
  elseif 分类 == "商业" or 关键词命中(名称, table.unpack(关键词组.商业)) then
    return 名称 .. " 已接入渔村基础买卖入口。"
  elseif 关键词命中(名称, table.unpack(关键词组.郎中)) then
    return 名称 .. " 已接入治疗和快捷补给提示入口，先把状态调整好再出发。"
  end
  return 名称 .. " 当前只保留渔村基础单机入口。"
end

return M
