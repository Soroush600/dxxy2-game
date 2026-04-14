return function(本地道具服务, 共享)
  local 读取当前道具列表 = 共享.读取当前道具列表
  local 取随机宝石名称 = 共享.取随机宝石名称
  local 取宝石随机属性 = 共享.取宝石随机属性
  local 计算宝石数值 = 共享.计算宝石数值

function 本地道具服务:处理宝石合成(内容)
  local 角色 = self.状态:取角色()
  local 当前账号 = self.状态:取账号()
  local 格子1 = type(内容) == "table" and (tonumber(内容.格子1 or 0) or 0) or 0
  local 格子2 = type(内容) == "table" and (tonumber(内容.格子2 or 0) or 0) or 0
  local 道具列表 = self.存档:读取道具(当前账号, 角色.数字id) or {}
  local 宝石1 = 道具列表[格子1]
  local 宝石2 = 道具列表[格子2]
  if type(角色) ~= "table" or type(当前账号) ~= "string" or 当前账号 == "" or 格子1 <= 0 or 格子2 <= 0 or 格子1 == 格子2 then
    return {}
  elseif type(宝石1) ~= "table" or type(宝石2) ~= "table" or 宝石1.总类 ~= 7 or 宝石2.总类 ~= 7 then
    return {{序号 = 7, 内容 = "#Y/材料不符"}}
  elseif (宝石1.不可交易 and true or false) ~= (宝石2.不可交易 and true or false) then
    return {{序号 = 7, 内容 = "#Y/不可交易的宝石无法跟可交易的宝石进行合成"}}
  elseif tonumber(宝石1.等级 or 0) ~= tonumber(宝石2.等级 or 0) then
    return {{序号 = 7, 内容 = "#Y/请使用相同等级的宝石"}}
  end
  local 当前等级 = tonumber(宝石1.等级 or 0) or 0
  if 当前等级 >= 10 then
    return {{序号 = 7, 内容 = "#Y/你的宝石已经满级了！"}}
  end
  local 银子消耗 = 当前等级 * 100000
  if (tonumber(角色.银子 or 0) or 0) < 银子消耗 then
    return {{序号 = 7, 内容 = "#Y/你的银两不足！"}}
  end
  角色.银子 = (tonumber(角色.银子 or 0) or 0) - 银子消耗
  道具列表[格子2] = nil
  local 类型保留 = 宝石1.名称 == 宝石2.名称
  local 属性保留 = 类型保留 and 宝石1.属性 == 宝石2.属性
  local 新宝石名称 = 类型保留 and 宝石1.名称 or 取随机宝石名称()
  local 新属性 = 属性保留 and 宝石1.属性 or 取宝石随机属性(新宝石名称)
  local 价值参数 = math.random(1, 100)
  local 新价值 = math.random(99, 100)
  if 价值参数 <= 1 then
    新价值 = math.random(100, 120)
  elseif 价值参数 <= 6 then
    新价值 = math.random(99, 115)
  elseif 价值参数 <= 10 then
    新价值 = math.random(99, 110)
  end
  local 成功率 = ({100, 100, 100, 100, 100, 60, 60, 40, 10, 10})[当前等级] or 10
  local 成功 = math.random(1, 100) <= 成功率
  if 成功 then
    local 新等级 = math.min(10, 当前等级 + 1)
    local 保留负数 = 新宝石名称 == "琉璃石" and 新属性 == "速度" and (tonumber(宝石1.数值 or 0) or 0) < 0 and 属性保留
    宝石1.等级 = 新等级
    宝石1.价值 = 新价值
    宝石1.名称 = 新宝石名称
    宝石1.属性 = 新属性
    宝石1.数值 = 计算宝石数值(新属性, 新等级, 新价值, 保留负数)
    道具列表[格子1] = 宝石1
    self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
    self.存档:保存角色(当前账号, 角色)
    local 回包 = {
      {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
      {序号 = 10, 内容 = 角色},
      {序号 = 7, 内容 = "#Y/成功合成了#R/" .. tostring(新等级) .. "#Y/级#G/" .. tostring(新宝石名称)}
    }
    local 包裹回包 = self:处理刷新道具()
    for i = 1, #包裹回包 do
      回包[#回包 + 1] = 包裹回包[i]
    end
    return 回包
  end
  self.存档:保存道具(当前账号, 角色.数字id, 道具列表)
  self.存档:保存角色(当前账号, 角色)
  local 回包 = {
    {序号 = 35, 内容 = {银子 = 角色.银子 or 0, 储备 = 角色.储备 or 0, 存银 = 角色.存银 or 0, 经验 = 角色.当前经验 or 0}},
    {序号 = 10, 内容 = 角色},
    {序号 = 7, 内容 = "#Y/合成失败，第二个宝石消失"}
  }
  local 包裹回包 = self:处理刷新道具()
  for i = 1, #包裹回包 do
    回包[#回包 + 1] = 包裹回包[i]
  end
  return 回包
end

end

