local 离线角色工具 = {}

function 离线角色工具.读取表文件(路径)
  local 内容 = 读入文件(路径)
  if 内容 == nil or 内容 == "" then
    return {}
  end
  return table.loadstring(内容) or {}
end

function 离线角色工具.写出表文件(路径, 数据)
  写出文件(路径, table.tostring(数据 or {}))
end

function 离线角色工具.读取文本文件(路径)
  local 内容 = 读入文件(路径)
  if 内容 == nil then
    return ""
  end
  return 内容
end

function 离线角色工具.写出文本文件(路径, 内容)
  写出文件(路径, 内容 or "")
end

function 离线角色工具.解析表数据(内容)
  if 内容 == nil or 内容 == "" then
    return {}
  end
  return table.loadstring(内容) or {}
end

function 离线角色工具.读取离线角色数据(账号, 角色id)
  local 离线数据 = 离线角色工具.读取表文件([[data/]]..账号..[[/]]..角色id..[[/角色.txt]])
  if type(离线数据) ~= "table" then
    return nil
  end
  if type(离线数据.称谓) ~= "table" then
    离线数据.称谓 = {}
  end
  if type(离线数据.帮派数据) ~= "table" then
    离线数据.帮派数据 = {帮派成就 = 0, 帮派贡献 = 0}
  end
  if 离线数据.帮派 == nil then
    离线数据.帮派 = "无帮派"
  end
  return 离线数据
end

return 离线角色工具
