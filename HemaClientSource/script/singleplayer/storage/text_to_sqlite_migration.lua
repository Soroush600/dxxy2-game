local 文本转SQLite迁移 = class()

local function 标准化路径(path)
  return (path:gsub("/", "\\"))
end

local function 取目录列表(path)
  local 列表 = {}
  if lfs == nil then
    return 列表
  end
  for 名称 in lfs.dir(标准化路径(path)) do
    if 名称 ~= "." and 名称 ~= ".." then
      列表[#列表 + 1] = 名称
    end
  end
  table.sort(列表)
  return 列表
end

function 文本转SQLite迁移:初始化()
  self.文本仓库 = require("script/singleplayer/storage/text_repository")()
  self.SQLite仓库 = require("script/singleplayer/storage/sqlite_repository")()
end

function 文本转SQLite迁移:迁移账号(账号)
  if type(账号) ~= "string" or 账号 == "" then
    return false, "账号为空"
  end
  if not self.文本仓库:账号存在(账号) then
    return false, "文本存档中不存在该账号"
  end
  self.SQLite仓库:确保账号导入(账号)
  return true
end

function 文本转SQLite迁移:迁移全部()
  local 根目录 = self.文本仓库.根目录
  local 结果 = {成功 = 0, 失败 = 0, 详情 = {}}
  local 目录列表 = 取目录列表(根目录)
  for i = 1, #目录列表 do
    local 名称 = 目录列表[i]
    local 完整路径 = 标准化路径(根目录 .. "\\" .. 名称)
    if lfs.attributes(完整路径, "mode") == "directory" and 名称 ~= "_local_role_id.txt" then
      local 成功, 原因 = self:迁移账号(名称)
      if 成功 then
        结果.成功 = 结果.成功 + 1
      else
        结果.失败 = 结果.失败 + 1
        结果.详情[#结果.详情 + 1] = {账号 = 名称, 原因 = 原因}
      end
    end
  end
  return 结果
end

return 文本转SQLite迁移
