local 装备投放 = {}

local function 生成物品唯一标识()
  return tostring(os.time() or 0) .. "_" .. tostring(math.random(100000, 9999999))
end

local function 校验规格(规格)
  if type(规格) ~= "table" then
    return false, "装备投放规格无效。"
  end
  if tostring(规格.类型 or "") == "" or tostring(规格.名称 or "") == "" then
    return false, "装备投放规格缺少类型或名称。"
  end
  if 规格.基础属性 ~= nil or 规格.附加属性 ~= nil or 规格.uuid ~= nil or 规格.识别码 ~= nil then
    return false, "禁止直接传入半成品装备实例。"
  end
  return true
end

local function 深拷贝表(共享, 数据)
  if type(共享) == "table" and type(共享.深拷贝表) == "function" then
    return 共享.深拷贝表(数据)
  end
  if type(数据) ~= "table" then
    return 数据
  end
  local 副本 = {}
  for k, v in pairs(数据) do
    副本[k] = 深拷贝表(共享, v)
  end
  return 副本
end

local function 补全道具唯一标识(共享, 实例)
  if type(实例) ~= "table" or 实例.名称 == nil then
    return 实例
  end
  if type(共享) == "table" and type(共享.补全道具唯一标识) == "function" then
    共享.补全道具唯一标识(实例)
    return 实例
  end
  local 标识 = tostring(实例.uuid or 实例.识别码 or "")
  if 标识 == "" then
    标识 = 生成物品唯一标识()
  end
  实例.uuid = 标识
  实例.识别码 = 标识
  return 实例
end

local function 规范化装备实例(共享, 实例, 规格, 角色上下文)
  if type(实例) ~= "table" or 实例.名称 == nil then
    return nil, "装备实例无效。"
  end
  if type(共享) == "table" and type(共享.补全装备原型字段) == "function" then
    实例 = 共享.补全装备原型字段(实例) or 实例
  end
  补全道具唯一标识(共享, 实例)
  if 实例.拥有人 == nil then
    实例.拥有人 = ""
  end
  if 规格.ph ~= nil and 实例.ph == nil then
    实例.ph = 规格.ph
  end
  if 实例.ph == nil then
    实例.ph = ""
  end
  if 实例.数量 == nil then
    实例.数量 = 1
  end
  if 实例.可叠加 == nil then
    实例.可叠加 = false
  end
  if 规格.不可交易 ~= nil and 实例.不可交易 == nil then
    实例.不可交易 = 规格.不可交易
  end
  if type(实例.基础属性) ~= "table" then
    实例.基础属性 = {}
  end
  if type(实例.附加属性) ~= "table" then
    实例.附加属性 = {}
  end
  local 等级 = tonumber(实例.等级 or 0) or 0
  local 阶数 = tonumber(实例.阶数 or 0) or 0
  if type(实例.等级要求) ~= "table" then
    实例.等级要求 = {等级 = math.max(0, 等级), 转 = 0}
  end
  if 实例.属性要求 == nil then
    实例.属性要求 = {类型 = "力量", 数值 = 0}
  end
  if 实例.耐久 == nil then
    if 等级 == 18 and 阶数 > 0 then
      实例.耐久 = 阶数 * 1000
    elseif 等级 > 0 then
      实例.耐久 = 等级 * 100
    end
  end
  if (实例.神兵 == true or tostring(规格.类型 or "") == "神兵" or 等级 == 17) and 实例.灵气 == nil then
    实例.灵气 = 300
  end
  if (实例.佩饰 == true or tostring(规格.类型 or "") == "配饰") and 规格.左右 ~= nil then
    实例.左右 = tonumber(规格.左右 or 0) or 实例.左右
  end
  if (实例.护符 == true or tostring(规格.类型 or "") == "护符") and 实例.品质 == nil then
    实例.品质 = tonumber(规格.品质 or 200) or 200
  end
  return 实例
end

function 装备投放.构造装备实例(共享, 规格, 角色上下文)
  local 通过, 信息 = 校验规格(规格)
  if not 通过 then
    return nil, 信息
  end
  if type(共享) ~= "table" then
    return nil, "装备投放共享无效。"
  end
  local 类型 = tostring(规格.类型 or "")
  local 实例
  if type(规格.原型) == "table" then
    实例 = 深拷贝表(共享, 规格.原型)
  elseif 类型 == "仙器" then
    if type(共享.构造仙器道具) ~= "function" then
      return nil, "当前环境缺少仙器构造器。"
    end
    实例, 信息 = 共享.构造仙器道具(规格.名称, tonumber(规格.阶数 or 1) or 1)
  elseif 类型 == "神兵" then
    if type(共享.构造神兵道具) ~= "function" then
      return nil, "当前环境缺少神兵构造器。"
    end
    实例, 信息 = 共享.构造神兵道具(规格.名称, tonumber(规格.阶数 or 1) or 1)
  elseif 类型 == "配饰" then
    if type(共享.构造佩饰道具) ~= "function" then
      return nil, "当前环境缺少配饰构造器。"
    end
    实例, 信息 = 共享.构造佩饰道具(规格.名称)
  elseif 类型 == "护符" then
    if type(共享.构造护身符道具) ~= "function" then
      return nil, "当前环境缺少护符构造器。"
    end
    实例, 信息 = 共享.构造护身符道具(规格.名称, tonumber(规格.品质 or 200) or 200)
  elseif 类型 == "普通装备" then
    if type(共享.构造普通装备道具) ~= "function" then
      return nil, "当前环境缺少普通装备构造器。"
    end
    实例, 信息 = 共享.构造普通装备道具(规格.名称, 规格, 角色上下文)
  elseif 类型 == "宝宝装备" then
    if type(共享.构造宝宝装备道具) ~= "function" then
      return nil, "当前环境缺少宝宝装备构造器。"
    end
    实例, 信息 = 共享.构造宝宝装备道具(规格.名称, 规格, 角色上下文)
  else
    return nil, "当前不支持该装备投放类型。"
  end
  if 实例 == nil then
    return nil, 信息 or "装备实例构造失败。"
  end
  return 规范化装备实例(共享, 实例, 规格, 角色上下文)
end

function 装备投放.发放装备实例(共享, 存档, 账号, 角色ID, 规格, 角色上下文)
  if 存档 == nil or type(存档.添加道具) ~= "function" then
    return false, "存档接口不可用。"
  end
  local 实例, 信息 = 装备投放.构造装备实例(共享, 规格, 角色上下文)
  if 实例 == nil then
    return false, 信息
  end
  local 成功, 格子, 添加结果 = 存档:添加道具(账号, 角色ID, 实例)
  if not 成功 then
    return false, 添加结果 or 格子 or "装备投放失败。"
  end
  return true, {格子 = 格子, 道具 = 添加结果 or 实例}
end

function 装备投放.批量发放装备实例(共享, 存档, 账号, 角色ID, 规格列表, 角色上下文)
  if type(规格列表) ~= "table" then
    return false, "装备投放规格列表无效。"
  end
  local 结果列表 = {}
  for i = 1, #规格列表 do
    local 成功, 结果 = 装备投放.发放装备实例(共享, 存档, 账号, 角色ID, 规格列表[i], 角色上下文)
    if not 成功 then
      return false, 结果, 结果列表
    end
    结果列表[#结果列表 + 1] = 结果
  end
  return true, 结果列表
end

return 装备投放
