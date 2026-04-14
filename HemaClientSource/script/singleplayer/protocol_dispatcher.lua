local 本地协议分发器 = class()

function 本地协议分发器:初始化(状态, 存档)
  self.状态 = 状态
  self.存档 = 存档
  self.系统服务 = require("script/singleplayer/system_service")(状态, 存档)
  self.地图服务 = require("script/singleplayer/map_service")(状态, 存档)
  self.道具服务 = require("script/singleplayer/item_service")(状态, 存档)
  self.队伍服务 = require("script/singleplayer/team_service")(状态, 存档)
  self.对话服务 = require("script/singleplayer/dialog_service")(状态, 存档)
  self.战斗服务 = require("script/singleplayer/battle_service")(状态, 存档)
  self.对话服务.道具服务 = self.道具服务
end

function 本地协议分发器:处理客户端请求(序号, 内容, 数组转换)
  local 前置回包 = self.道具服务:检查烧香供奉结算()
  local 结果 = {}
  local 系统扩展协议 = (序号 >= 3779 and 序号 <= 3814)
  if 序号 <= 1000 or 序号 == 34 or 系统扩展协议 or (序号 >= 6000 and 序号 < 7000) then
    结果 = self.系统服务:处理(序号, 内容, 数组转换)
  elseif 序号 > 1000 and 序号 <= 1500 then
    结果 = self.地图服务:处理(序号, 内容, 数组转换)
  elseif 序号 > 1500 and 序号 <= 2000 then
    结果 = self.对话服务:处理(序号, 内容, 数组转换)
  elseif (序号 > 3500 and 序号 <= 4000) or (序号 >= 4501 and 序号 <= 4529) or (序号 >= 5000 and 序号 < 5500) then
    结果 = self.道具服务:处理(序号, 内容, 数组转换)
  elseif 序号 >= 4001 and 序号 < 4500 then
    结果 = self.队伍服务:处理(序号, 内容, 数组转换)
  elseif 序号 >= 5501 and 序号 <= 6000 then
    结果 = self.战斗服务:处理(序号, 内容, 数组转换)
  end
  if type(前置回包) == "table" and #前置回包 > 0 then
    if type(结果) ~= "table" then
      结果 = {}
    end
    for i = 1, #结果 do
      前置回包[#前置回包 + 1] = 结果[i]
    end
    return 前置回包
  end
  return type(结果) == "table" and 结果 or {}
end

return 本地协议分发器
