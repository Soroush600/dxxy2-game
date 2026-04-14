return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 发放装备实例 = 共享.发放装备实例

function 本地道具服务:处理仙器升级(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 矿石格子 = type(内容) == "table" and (tonumber(内容.装备格子 or 0) or 0) or 0
  local 八荒格子 = type(内容) == "table" and (tonumber(内容.材料格子 or 0) or 0) or 0
  local 道具列表 = 读取当前道具列表(self, 角色, 当前账号)
  local 矿石 = 道具列表[矿石格子]
  local 八荒 = 道具列表[八荒格子]
  if type(八荒) ~= "table" or 八荒.名称 ~= "八荒遗风" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  elseif (tonumber(八荒.阶数 or 0) or 0) <= 0 or 八荒.灵气 == nil then
    return {{序号 = 7, 内容 = "#Y/八荒遗风尚未完成当前阶数的灵气灌输。"}}
  elseif type(矿石) ~= "table" then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  end
  local 阶数 = tonumber(八荒.阶数 or 0) or 0
  local 灵气需求 = {[1] = 8, [2] = 8, [3] = 6, [4] = 5, [5] = 3}
  if (tonumber(八荒.灵气 or 0) or 0) < (灵气需求[阶数] or 8) then
    return {{序号 = 7, 内容 = "#Y/八荒遗风灵气不足。"}}
  end
  local 材料名称 = ({[1] = "千年寒铁", [2] = "天外飞石", [3] = "盘古精铁", [4] = "补天神石", [5] = "六魂之玉"})[阶数]
  if 矿石.名称 ~= 材料名称 then
    return {{序号 = 7, 内容 = "#Y/材料不符！"}}
  end
  local 银子消耗 = ({[1] = 1500000, [2] = 2800000, [3] = 6000000, [4] = 12000000, [5] = 24000000})[阶数] or 1500000
  if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/你没有那么多的银两。"}}
  end
  local 名称池 = Q_仙器名称表 or 本地仙器名称表
  local 名称 = 名称池[math.random(1, #名称池)]
  self.存档:删除道具(当前账号, 角色.数字id, 八荒格子)
  self.存档:扣减道具(当前账号, 角色.数字id, 矿石格子, 1)
  local 成功, 结果 = 发放装备实例(self.存档, 当前账号, 角色.数字id, {
    类型 = "仙器",
    名称 = 名称,
    阶数 = 阶数 + 1,
    ph = 八荒.ph,
    不可交易 = 八荒.不可交易 or 矿石.不可交易
  }, 角色)
  if not 成功 then
    return {{序号 = 7, 内容 = "#Y/" .. tostring(结果 or "包裹空间不足，无法放入升级后的仙器。")}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 114, 内容 = {}},
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/仙器升级成功。"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

end

