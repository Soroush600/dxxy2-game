local 文本存档仓库 = class()

local function 标准化路径(path)
  return (path:gsub("/", "\\"))
end

local function 父目录(path)
  local 标准路径 = 标准化路径(path)
  return 标准路径:match("^(.*)\\[^\\]+$")
end

local function 确保目录(path)
  if path == nil or path == "" then
    return
  end
  local 当前 = ""
  local 标准路径 = 标准化路径(path)
  local 盘符 = 标准路径:match("^([A-Za-z]:)")
  if 盘符 ~= nil then
    当前 = 盘符
    标准路径 = 标准路径:sub(#盘符 + 2)
  end
  for 片段 in 标准路径:gmatch("[^\\]+") do
    if 当前 == "" then
      当前 = 片段
    else
      当前 = 当前 .. "\\" .. 片段
    end
    if lfs and lfs.attributes(当前) == nil then
      lfs.mkdir(当前)
    end
  end
end

local function 读文件(path, 默认值)
  local 文件 = io.open(path, "r")
  if 文件 == nil then
    return 默认值
  end
  local 内容 = 文件:read("*a")
  文件:close()
  if 内容 == nil or 内容 == "" then
    return 默认值
  end
  return 内容
end

local function 写文件(path, 内容)
  local 目录 = 父目录(path)
  if 目录 ~= nil then
    确保目录(目录)
  end
  local 文件 = assert(io.open(path, "w"))
  文件:write(内容 or "")
  文件:close()
end

local function 读表(path, 默认值)
  local 内容 = 读文件(path, nil)
  if 内容 == nil then
    return 默认值
  end
  local 结果 = table.loadstring(内容)
  if 结果 == nil then
    return 默认值
  end
  return 结果
end

local function 规范化仓库页(仓库数据)
  local 仓库 = type(仓库数据) == "table" and 仓库数据 or {}
  for i = 1, 5 do
    if type(仓库[i]) ~= "table" then
      仓库[i] = {}
    end
  end
  return 仓库
end

local function 写表(path, tbl)
  写文件(path, table.tostring(tbl))
end

local function 取识别码()
  local 时间 = tostring(os.time() or 0)
  local 随机 = tostring(math.random(1000, 9999))
  return tonumber(时间 .. 随机)
end

local function 清洗单机账号名(账号)
  local 值 = tostring(账号 or "")
  值 = 值:gsub("^%s+", ""):gsub("%s+$", "")
  if fgc ~= nil and fgc ~= "" then
    local 标记 = tostring(fgc)
    while 值:sub(1, #标记) == 标记 do
      值 = 值:sub(#标记 + 1)
    end
    while 值:sub(-#标记) == 标记 do
      值 = 值:sub(1, #值 - #标记)
    end
  end
  值 = 值:gsub("^[@%+]+", ""):gsub("[@%+]+$", "")
  return 值
end

local function 是否脏账号字段(文本)
  local 原值 = tostring(文本 or "")
  if 原值 == "" then
    return true
  end
  return 清洗单机账号名(原值) ~= 原值
end

local function 规范化角色编号(角色, 默认角色ID)
  if type(角色) ~= "table" then
    return nil
  end
  local 角色ID = tonumber(角色.数字id or 角色.id or 角色.角色ID or 角色.ID or 默认角色ID)
  if 角色ID == nil then
    return nil
  end
  角色.数字id = 角色ID
  角色.id = 角色ID
  角色.ID = 角色.ID or 角色ID
  return 角色ID
end

function 文本存档仓库:初始化()
  self.根目录 = (程序目录 or ".\\") .. "data"
  self.ID文件 = self.根目录 .. "\\_local_role_id.txt"
  确保目录(self.根目录)
end

function 文本存档仓库:取账号目录(账号)
  return self.根目录 .. "\\" .. 清洗单机账号名(账号)
end

function 文本存档仓库:取账号信息路径(账号)
  return self:取账号目录(账号) .. "\\账号信息.txt"
end

function 文本存档仓库:取角色索引路径(账号)
  return self:取账号目录(账号) .. "\\信息.txt"
end

function 文本存档仓库:取角色目录(账号, 角色ID)
  return self:取账号目录(账号) .. "\\" .. 角色ID
end

function 文本存档仓库:取角色路径(账号, 角色ID)
  return self:取角色目录(账号, 角色ID) .. "\\角色.txt"
end

function 文本存档仓库:取道具路径(账号, 角色ID)
  return self:取角色目录(账号, 角色ID) .. "\\道具.txt"
end

function 文本存档仓库:账号存在(账号)
  self:修复旧账号目录(账号)
  if lfs and lfs.attributes(self:取账号目录(账号)) ~= nil then
    return true
  end
  local 文件 = io.open(self:取角色索引路径(账号), "r")
  if 文件 ~= nil then
    文件:close()
    return true
  end
  return false
end

function 文本存档仓库:修复旧账号目录(账号)
  local 标准账号 = 清洗单机账号名(账号)
  if 标准账号 == "" then
    return
  end
  local 标准目录 = self.根目录 .. "\\" .. 标准账号
  if lfs and lfs.attributes(标准目录) ~= nil then
    return
  end
  local 候选目录 = {
    self.根目录 .. "\\@" .. 标准账号 .. "@+",
    self.根目录 .. "\\@+" .. 标准账号 .. "@+@",
    self.根目录 .. "\\" .. tostring(账号 or "")
  }
  for i = 1, #候选目录 do
    local 旧目录 = 候选目录[i]
    if 旧目录 ~= 标准目录 and lfs and lfs.attributes(旧目录) ~= nil then
      local 成功 = pcall(function()
        os.rename(旧目录, 标准目录)
      end)
      if 成功 and lfs.attributes(标准目录) ~= nil then
        return
      end
    end
  end
end

function 文本存档仓库:创建账号(账号, 密码, 扩展)
  账号 = 清洗单机账号名(账号)
  if self:账号存在(账号) then
    return false, "该账户已被注册！"
  end
  local 账号目录 = self:取账号目录(账号)
  确保目录(账号目录)
  写表(self:取角色索引路径(账号), {})
  写文件(账号目录 .. "\\充值记录.txt", "日志创建")
  写文件(self:取账号信息路径(账号), "")
  local 账号信息路径 = self:取账号信息路径(账号)
  f函数.写配置(账号信息路径, "账号配置", "账号", 账号)
  f函数.写配置(账号信息路径, "账号配置", "密码", 密码)
  f函数.写配置(账号信息路径, "账号配置", "仙玉", "0")
  f函数.写配置(账号信息路径, "账号配置", "点数", "0")
  f函数.写配置(账号信息路径, "账号配置", "管理", "0")
  f函数.写配置(账号信息路径, "账号配置", "安全码", 扩展.安全 or "0")
  f函数.写配置(账号信息路径, "账号配置", "创建时间", 时间转换 and 时间转换(os.time()) or tostring(os.time()))
  f函数.写配置(账号信息路径, "账号配置", "创建ip", 扩展.ip or "127.0.0.1")
  f函数.写配置(账号信息路径, "账号配置", "银子", "0")
  f函数.写配置(账号信息路径, "账号配置", "储备", "0")
  f函数.写配置(账号信息路径, "账号配置", "推广礼包", "0")
  f函数.写配置(账号信息路径, "账号配置", "测试礼包", "0")
  f函数.写配置(账号信息路径, "账号配置", "代理标签", 扩展.代理标签 or "")
  f函数.写配置(账号信息路径, "账号配置", "点卡", "300")
  f函数.写配置(账号信息路径, "账号配置", "QQ", 扩展.qq or "")
  f函数.写配置(账号信息路径, "账号配置", "硬盘码", 扩展.硬盘 or "")
  f函数.写配置(账号信息路径, "账号配置", "封禁", "0")
  return true
end

function 文本存档仓库:校验账号(账号, 密码)
  账号 = 清洗单机账号名(账号)
  if not self:账号存在(账号) then
    return false, "#Y/该账户未被注册！"
  end
  local 账号信息路径 = self:取账号信息路径(账号)
  if f函数.读配置(账号信息路径, "账号配置", "封禁") == "1" then
    return false, "#R/该账号已经被禁止登录游戏"
  end
  local 当前账号 = f函数.读配置(账号信息路径, "账号配置", "账号")
  local 当前密码 = f函数.读配置(账号信息路径, "账号配置", "密码")
  if tostring(当前密码 or "") ~= tostring(密码 or "") then
    local 可修复旧档 = (当前密码 == nil or 当前密码 == "" or 当前密码 == "0") or 是否脏账号字段(当前账号)
    if 可修复旧档 and tostring(密码 or "") ~= "" then
      f函数.写配置(账号信息路径, "账号配置", "账号", 账号)
      f函数.写配置(账号信息路径, "账号配置", "密码", 密码)
      当前密码 = f函数.读配置(账号信息路径, "账号配置", "密码")
    end
  else
    if 是否脏账号字段(当前账号) then
      f函数.写配置(账号信息路径, "账号配置", "账号", 账号)
    end
  end
  if 当前密码 ~= 密码 then
    return false, "#Y/您输入的密码不正确！"
  end
  return true
end

function 文本存档仓库:取下一个角色ID()
  local 当前值 = tonumber(读文件(self.ID文件, "100000")) or 100000
  当前值 = 当前值 + 1
  写文件(self.ID文件, tostring(当前值))
  return 当前值
end

function 文本存档仓库:读取角色索引(账号)
  return 读表(self:取角色索引路径(账号), {})
end

function 文本存档仓库:保存角色索引(账号, 索引)
  写表(self:取角色索引路径(账号), 索引 or {})
end

function 文本存档仓库:读取角色(账号, 角色ID)
  local 角色 = 读表(self:取角色路径(账号, 角色ID), nil)
  if type(角色) ~= "table" then
    return nil
  end
  if 规范化角色编号(角色, 角色ID) == nil then
    return nil
  end
  return 角色
end

function 文本存档仓库:保存角色(账号, 角色数据)
  local 角色ID = 规范化角色编号(角色数据)
  if 角色ID == nil then
    return
  end
  写表(self:取角色路径(账号, 角色ID), 角色数据)
end

function 文本存档仓库:读取道具(账号, 角色ID)
  return 读表(self:取道具路径(账号, 角色ID), {})
end

function 文本存档仓库:保存道具(账号, 角色ID, 道具数据)
  写表(self:取道具路径(账号, 角色ID), 道具数据 or {})
end

function 文本存档仓库:读取仓库(账号, 角色ID)
  local 角色数据 = self:读取角色(账号, 角色ID)
  if type(角色数据) ~= "table" then
    return {{}, {}, {}, {}, {}}
  end
  if type(角色数据.道具仓库) ~= "table" then
    角色数据.道具仓库 = {{}, {}, {}, {}, {}}
    self:保存角色(账号, 角色数据)
  end
  角色数据.道具仓库 = 规范化仓库页(角色数据.道具仓库)
  return 角色数据.道具仓库
end

function 文本存档仓库:保存仓库(账号, 角色ID, 仓库数据)
  local 角色数据 = self:读取角色(账号, 角色ID)
  if type(角色数据) ~= "table" then
    return
  end
  角色数据.道具仓库 = 规范化仓库页(仓库数据)
  self:保存角色(账号, 角色数据)
end

function 文本存档仓库:添加道具(账号, 角色ID, 道具信息)
  if 道具信息 == nil or 道具信息.名称 == nil then
    return false, "无效的道具数据"
  end
  local 道具数据 = self:读取道具(账号, 角色ID) or {}
  local 可叠加 = 道具信息.可叠加 == true
  local 数量 = tonumber(道具信息.数量 or 1) or 1
  if 可叠加 then
    for i = 1, 144 do
      local 现有 = 道具数据[i]
      if type(现有) == "table" and 现有.名称 == 道具信息.名称 and 现有.可叠加 then
        现有.数量 = (tonumber(现有.数量 or 0) or 0) + 数量
        道具数据[i] = 现有
        self:保存道具(账号, 角色ID, 道具数据)
        return true, i, 现有
      end
    end
  end
  for i = 1, 144 do
    if 道具数据[i] == nil then
      local 新道具 = {}
      for k, v in pairs(道具信息) do
        新道具[k] = v
      end
      新道具.数量 = 数量
      新道具.识别码 = 新道具.识别码 or 取识别码()
      道具数据[i] = 新道具
      self:保存道具(账号, 角色ID, 道具数据)
      return true, i, 新道具
    end
  end
  return false, "包裹已经满了"
end

function 文本存档仓库:扣减道具(账号, 角色ID, 格子, 数量)
  local 道具数据 = self:读取道具(账号, 角色ID) or {}
  local 位置 = tonumber(格子 or 0) or 0
  local 扣除 = tonumber(数量 or 1) or 1
  local 道具 = 道具数据[位置]
  if type(道具) ~= "table" or 道具.名称 == nil then
    return false, "该位置没有可用道具"
  end
  local 当前数量 = tonumber(道具.数量 or 1) or 1
  if 当前数量 <= 扣除 then
    道具数据[位置] = nil
  else
    道具.数量 = 当前数量 - 扣除
    道具数据[位置] = 道具
  end
  self:保存道具(账号, 角色ID, 道具数据)
  return true
end

function 文本存档仓库:交换道具位置(账号, 角色ID, 抓取格子, 放置格子)
  local 道具数据 = self:读取道具(账号, 角色ID) or {}
  local 起点 = tonumber(抓取格子 or 0) or 0
  local 终点 = tonumber(放置格子 or 0) or 0
  if 起点 <= 0 or 起点 > 144 or 终点 <= 0 or 终点 > 144 then
    return false, "无效的道具格子"
  end
  if 起点 == 终点 then
    return true
  end
  道具数据[起点], 道具数据[终点] = 道具数据[终点], 道具数据[起点]
  self:保存道具(账号, 角色ID, 道具数据)
  return true
end

function 文本存档仓库:删除道具(账号, 角色ID, 格子)
  local 道具数据 = self:读取道具(账号, 角色ID) or {}
  local 位置 = tonumber(格子 or 0) or 0
  if 位置 <= 0 or 位置 > 144 then
    return false, "无效的道具格子"
  end
  道具数据[位置] = nil
  self:保存道具(账号, 角色ID, 道具数据)
  return true
end

function 文本存档仓库:创建角色(账号, 角色数据)
  local 角色目录 = self:取角色目录(账号, 角色数据.数字id)
  确保目录(角色目录)
  if type(角色数据.道具仓库) ~= "table" then
    角色数据.道具仓库 = {{}, {}, {}, {}, {}}
  end
  self:保存角色(账号, 角色数据)
  self:保存道具(账号, 角色数据.数字id, {})
  写表(角色目录 .. "\\卡册.txt", {})
  写表(角色目录 .. "\\玉符.txt", {})
  写表(角色目录 .. "\\召唤兽.txt", {})
  写表(角色目录 .. "\\召唤兽仓库.txt", {})
  写表(角色目录 .. "\\坐骑.txt", {})
  写表(角色目录 .. "\\孩子.txt", {})
  local 索引 = self:读取角色索引(账号)
  索引[#索引 + 1] = 角色数据.数字id
  self:保存角色索引(账号, 索引)
  return true
end

function 文本存档仓库:取角色列表(账号)
  local 列表 = {}
  local 索引 = self:读取角色索引(账号)
  for i = 1, #索引 do
    local 角色 = self:读取角色(账号, 索引[i])
    local 角色ID = 规范化角色编号(角色, 索引[i])
    if 角色 ~= nil and 角色ID ~= nil then
      列表[#列表 + 1] = {
        种族 = 角色.种族,
        性别 = 角色.性别,
        锦衣数据 = 角色.锦衣数据,
        光环数据 = 角色.光环数据,
        足迹数据 = 角色.足迹数据,
        名称 = 角色.名称,
        等级 = 角色.等级,
        转生 = 角色.转生,
        染色方案 = 角色.染色方案,
        染色组 = 角色.染色组,
        造型 = 角色.造型 or 角色.模型,
        武器数据 = {名称 = "", 级别限制 = 0, 子类 = 0},
        门派 = 角色.门派,
        id = 角色ID,
        飞升 = 角色.飞升
      }
    end
  end
  return 列表
end

return 文本存档仓库
