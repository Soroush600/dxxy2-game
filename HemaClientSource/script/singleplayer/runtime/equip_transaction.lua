local 穿脱事务 = {}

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

function 穿脱事务.判定可穿戴分类(道具)
  if type(道具) ~= "table" or tonumber(道具.总类 or 0) ~= 2 then
    return nil
  end
  local 分类 = tonumber(道具.分类 or 0) or 0
  if 道具.佩饰 == true or 道具.护符 == true or 分类 == 11 or 分类 == 12 or 分类 == 14 then
    return "配饰"
  end
  return "装备"
end

function 穿脱事务.归一化性别要求(值)
  if 值 == nil or 值 == "" or 值 == 2 or 值 == 3 or 值 == "全部" then
    return "全部"
  elseif 值 == 0 or 值 == "女" or 值 == "女性" then
    return "女"
  elseif 值 == 1 or 值 == "男" or 值 == "男性" then
    return "男"
  end
  return "全部"
end

function 穿脱事务.解析目标装备槽(道具, 当前装备)
  local 分类 = tonumber(type(道具) == "table" and 道具.分类 or 0) or 0
  local 类别 = 穿脱事务.判定可穿戴分类(道具)
  if 类别 == "配饰" then
    if 分类 == 1 or 分类 == 5 or 分类 == 7 or 分类 == 8 then
      return 分类
    elseif 分类 == 9 then
      local 左右 = tonumber(道具.左右 or 0) or 0
      if 左右 == 1 then
        return 9
      elseif 左右 == 2 then
        return 10
      elseif type(当前装备) == "table" and 当前装备[9] == nil then
        return 9
      elseif type(当前装备) == "table" and 当前装备[10] == nil then
        return 10
      end
      return 9
    elseif 分类 == 10 or 分类 == 13 then
      return 11
    elseif 分类 == 11 or 分类 == 12 or 分类 == 14 or 道具.护符 ~= nil then
      return 12
    end
    return 归一化装备部位(道具.部位 or 道具.装备位置 or 道具.位置)
  elseif 类别 == "装备" then
    if 分类 >= 15 and 分类 <= 18 then
      return 3
    elseif 分类 >= 1 and 分类 <= 8 then
      return 分类
    end
    return 归一化装备部位(道具.部位 or 道具.装备位置 or 道具.位置)
  end
  return nil
end

function 穿脱事务.校验穿戴资格(角色, 道具)
  if 穿脱事务.判定可穿戴分类(道具) == nil then
    return false, "#Y/当前只有装备类道具支持穿戴。"
  end
  local 等级要求 = tonumber(type(道具.等级要求) == "table" and 道具.等级要求.等级 or 道具.等级 or 道具.级别限制 or 0) or 0
  local 转生要求 = tonumber(type(道具.等级要求) == "table" and 道具.等级要求.转 or 0) or 0
  local 当前转生 = tonumber(type(角色) == "table" and 角色.转生 or 0) or 0
  local 当前等级 = tonumber(type(角色) == "table" and 角色.等级 or 0) or 0
  if 当前转生 < 转生要求 or (当前转生 == 转生要求 and 当前等级 < 等级要求) then
    return false, "#Y/你的等级不足，暂时无法穿戴这件装备。"
  end

  local 性别要求 = 穿脱事务.归一化性别要求(type(道具) == "table" and (道具.性别要求 or 道具.性别) or nil)
  local 当前性别 = 穿脱事务.归一化性别要求(type(角色) == "table" and 角色.性别 or nil)
  if 性别要求 ~= "全部" and 当前性别 ~= 性别要求 then
    return false, "#Y/这件装备不适合你当前角色使用。"
  end

  if type(道具.角色限制) == "table" and #道具.角色限制 > 0 then
    local 当前模型 = type(角色) == "table" and (角色.模型 or 角色.造型) or nil
    local 允许 = false
    for i = 1, #道具.角色限制 do
      if 道具.角色限制[i] == 当前模型 then
        允许 = true
        break
      end
    end
    if not 允许 then
      return false, "#Y/这件装备不适合你当前角色使用。"
    end
  end

  if type(道具.属性要求) == "table" and 道具.属性要求.类型 ~= nil then
    local 当前属性 = tonumber(type(角色) == "table" and 角色[道具.属性要求.类型] or 0) or 0
    local 要求数值 = tonumber(道具.属性要求.数值 or 0) or 0
    if 当前属性 < 要求数值 then
      return false, "#Y/你的" .. tostring(道具.属性要求.类型) .. "不足，暂时无法穿戴这件装备。"
    end
  end

  if (tonumber(道具.耐久 or 0) or 0) <= 0 then
    return false, "#Y/这件装备耐久已耗尽，无法穿戴。"
  end
  return true
end

function 穿脱事务.取道具唯一键(道具)
  if type(道具) ~= "table" then
    return ""
  end
  local 标识 = tostring(道具.uuid or 道具.识别码 or "")
  if 标识 ~= "" then
    return 标识
  end
  return ""
end

function 穿脱事务.查找空包裹格子(道具列表)
  if type(道具列表) ~= "table" then
    return nil
  end
  for i = 1, 144 do
    if 道具列表[i] == nil then
      return i
    end
  end
  return nil
end

function 穿脱事务.查找包裹实例格子(道具列表, 目标道具)
  local 目标键 = 穿脱事务.取道具唯一键(目标道具)
  if 目标键 == "" or type(道具列表) ~= "table" then
    return nil
  end
  for i = 1, 144 do
    if 穿脱事务.取道具唯一键(道具列表[i]) == 目标键 then
      return i
    end
  end
  return nil
end

function 穿脱事务.执行穿戴事务(角色, 道具列表, 当前装备, 包裹格子)
  if type(道具列表) ~= "table" or type(当前装备) ~= "table" then
    return false, "#Y/装备数据异常。"
  end
  local 格子 = tonumber(包裹格子 or 0) or 0
  if 格子 <= 0 then
    return false, "#Y/未找到要穿戴的道具。"
  end
  local 道具 = 道具列表[格子]
  if type(道具) ~= "table" then
    return false, "#Y/未找到要穿戴的道具。"
  end
  local 通过, 提示 = 穿脱事务.校验穿戴资格(角色, 道具)
  if not 通过 then
    return false, 提示
  end
  local 部位 = 穿脱事务.解析目标装备槽(道具, 当前装备)
  if 部位 == nil then
    return false, "#Y/这个装备部位当前还没有接入单机穿戴逻辑。"
  end

  local 旧件 = 当前装备[部位]
  local 新件唯一键 = 穿脱事务.取道具唯一键(道具)
  local 旧件唯一键 = 穿脱事务.取道具唯一键(旧件)
  if 新件唯一键 ~= "" and 新件唯一键 == 旧件唯一键 then
    旧件 = nil
  end
  道具列表[格子] = nil
  if type(旧件) == "table" then
    local 空位 = 穿脱事务.查找空包裹格子(道具列表)
    if 空位 == nil then
      道具列表[格子] = 道具
      return false, "#Y/包裹已满，无法替换当前装备。"
    end
    道具列表[空位] = 旧件
  end
  当前装备[部位] = 道具
  return true, {部位 = 部位, 道具 = 道具, 旧件 = 旧件}
end

function 穿脱事务.执行卸下事务(道具列表, 当前装备, 部位)
  if type(道具列表) ~= "table" or type(当前装备) ~= "table" then
    return false, "#Y/装备数据异常。"
  end
  local 当前部位 = tonumber(部位 or 0) or 0
  if 当前部位 <= 0 then
    return false, "#Y/该位置没有可卸下的装备。"
  end
  local 装备 = 当前装备[当前部位]
  if type(装备) ~= "table" then
    return false, "#Y/该位置没有可卸下的装备。"
  end
  local 空位 = 穿脱事务.查找空包裹格子(道具列表)
  if 空位 == nil then
    return false, "#Y/包裹已满，无法卸下装备。"
  end
  当前装备[当前部位] = nil
  道具列表[空位] = 装备
  return true, {空位 = 空位, 道具 = 装备}
end

return 穿脱事务
