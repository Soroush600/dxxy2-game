return function(本地系统服务, 共享)
  local 深拷贝数据 = 共享.深拷贝数据
  local 确保单机日历数据 = 共享.确保单机日历数据

function 本地系统服务:处理领取日历宝箱(内容)
  local 角色 = self:取当前角色()
  local 礼包序号 = type(内容) == "table" and (tonumber(内容.礼包 or 0) or 0) or 0
  if type(角色) ~= "table" then
    return {}
  end
  local 当前账号 = self.状态:取账号()
  确保单机日历数据(角色)
  local 日历数据 = 角色.日历数据
  local 条件 = {20, 40, 60, 90, 120, 180}
  local 奖励 = {
    [1] = {名称 = "黑山药", 数量 = 2, 可叠加 = true, 总类 = 1, 分类 = 4, 子类 = 1},
    [2] = {名称 = "香草", 数量 = 2, 可叠加 = true, 总类 = 1, 分类 = 4, 子类 = 2},
    [3] = {名称 = "亲密丹", 数量 = 1},
    [4] = {名称 = "神兽丹", 数量 = 1},
    [5] = {名称 = "聚魄丹", 数量 = 1},
    [6] = {名称 = "终极技能修炼丹", 数量 = 1}
  }
  if 礼包序号 < 1 or 礼包序号 > 6 then
    return {{序号 = 7, 内容 = "#Y/当前没有这个宝箱。"}}
  elseif 日历数据.宝箱[礼包序号] == true then
    return {{序号 = 7, 内容 = "#Y/这个活跃度宝箱已经领取过了。"}}
  elseif (tonumber(日历数据.活跃度 or 0) or 0) < 条件[礼包序号] then
    return {{序号 = 7, 内容 = "#Y/活跃度达到" .. tostring(条件[礼包序号]) .. "后才能领取该宝箱。"}}
  end
  local 奖励数据 = 奖励[礼包序号]
  local 添加成功, 格子或信息, 物品或信息
  if 奖励数据.总类 ~= nil then
    添加成功, 格子或信息, 物品或信息 = self.存档:添加道具(当前账号, 角色.数字id, 奖励数据)
  else
    local 道具 = {名称 = 奖励数据.名称, 数量 = 奖励数据.数量 or 1}
    添加成功, 格子或信息, 物品或信息 = self.存档:添加道具(当前账号, 角色.数字id, 道具)
  end
  if not 添加成功 then
    return {{序号 = 7, 内容 = "#Y/" .. tostring(格子或信息 or "包裹空间不足。")}}
  end
  日历数据.宝箱[礼包序号] = true
  self:保存当前角色数据(角色)
  local 道具服务 = require("script/singleplayer/item_service")(self.状态, self.存档)
  local 回包 = {
    {序号 = 177, 内容 = {活跃度 = 日历数据.活跃度, 宝箱 = 深拷贝数据(日历数据.宝箱)}},
    {序号 = 7, 内容 = "#Y/你领取了活跃度宝箱，获得#R/" .. tostring(奖励数据.名称)},
    {序号 = 10, 内容 = 角色}
  }
  local 包裹回包 = 道具服务:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end
end
