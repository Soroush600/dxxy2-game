local SQLite仓库 = class()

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

local function SQL安全文本(value)
  value = tostring(value or "")
  value = value:gsub("'", "''")
  return "'" .. value .. "'"
end

local function SQL数字(value, 默认值)
  local 数值 = tonumber(value)
  if 数值 == nil then
    return tostring(默认值 or 0)
  end
  return tostring(数值)
end

local function 表转文本(tbl)
  return table.tostring(tbl or {})
end

local function 生成物品唯一标识()
  local 时间 = tostring(os.time() or 0)
  local 随机 = tostring(math.random(1000, 9999999))
  return 时间 .. "_" .. 随机
end

local function 取识别码()
  return 生成物品唯一标识()
end

local function 补全物品唯一标识(道具)
  if type(道具) ~= "table" or 道具.名称 == nil then
    return false
  end
  local 标识 = tostring(道具.uuid or 道具.识别码 or "")
  if 标识 == "" then
    标识 = 生成物品唯一标识()
  end
  local 已修改 = false
  if tostring(道具.uuid or "") ~= 标识 then
    道具.uuid = 标识
    已修改 = true
  end
  if tostring(道具.识别码 or "") ~= 标识 then
    道具.识别码 = 标识
    已修改 = true
  end
  return 已修改
end

local function 回填物品容器唯一标识(容器)
  if type(容器) ~= "table" then
    return false
  end
  local 已修改 = false
  for _, 道具 in pairs(容器) do
    if 补全物品唯一标识(道具) then
      已修改 = true
    end
  end
  return 已修改
end

local function 回填仓库唯一标识(仓库)
  if type(仓库) ~= "table" then
    return false
  end
  local 已修改 = false
  for i = 1, #仓库 do
    if 回填物品容器唯一标识(仓库[i]) then
      已修改 = true
    end
  end
  return 已修改
end

local function 去重同uuid道具列表(道具列表)
  if type(道具列表) ~= "table" then
    return false
  end
  local 已见 = {}
  local 已修改 = false
  for i = 1, 144 do
    local 道具 = 道具列表[i]
    local 标识 = tostring(type(道具) == "table" and (道具.uuid or 道具.识别码) or "")
    if 标识 ~= "" then
      if 已见[标识] then
        道具列表[i] = nil
        已修改 = true
      else
        已见[标识] = true
      end
    end
  end
  return 已修改
end

local function 文本转表(text, 默认值)
  if text == nil or text == "" then
    return 默认值
  end
  local 结果 = table.loadstring(text)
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

local function 构造账号信息文本(账号, 密码, 扩展)
  扩展 = type(扩展) == "table" and 扩展 or {}
  local 行 = {
    "[账号配置]",
    "账号=" .. tostring(账号 or ""),
    "密码=" .. tostring(密码 or ""),
    "仙玉=0",
    "点数=0",
    "管理=0",
    "安全码=" .. tostring(扩展.安全 or "0"),
    "创建时间=" .. tostring(时间转换 and 时间转换(os.time()) or os.time()),
    "创建ip=" .. tostring(扩展.ip or "127.0.0.1"),
    "银子=0",
    "储备=0",
    "推广礼包=0",
    "测试礼包=0",
    "代理标签=" .. tostring(扩展.代理标签 or ""),
    "点卡=300",
    "QQ=" .. tostring(扩展.qq or ""),
    "硬盘码=" .. tostring(扩展.硬盘 or ""),
    "封禁=0"
  }
  return table.concat(行, "\n")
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

local function 规范化角色外观(角色)
  if type(角色) ~= "table" then
    return nil
  end
  local 模型 = 角色.造型 or 角色.模型 or 角色.shape_name or 角色.model_name
  if type(模型) ~= "string" or 模型 == "" then
    return nil
  end
  角色.造型 = 角色.造型 or 模型
  角色.模型 = 角色.模型 or 模型
  角色.shape_name = 角色.shape_name or 模型
  角色.model_name = 角色.model_name or 模型
  return 模型
end

local function 包装SQLite查询游标(游标)
  return {
    取数据 = function(self, 表, 类型)
      local t = 游标:fetch(表 or {}, 类型 or "a")
      if t == nil then
        return nil
      end
      local r = {}
      for k, v in pairs(t) do
        local 键 = k
        if type(k) == "string" and __gge ~= nil and type(__gge.utf8toansi) == "function" then
          键 = __gge.utf8toansi(k)
        end
        if type(v) == "string" and __gge ~= nil and type(__gge.utf8toansi) == "function" then
          r[键] = __gge.utf8toansi(v)
        else
          r[键] = v
        end
      end
      return r
    end,
    关闭 = function()
      游标:close()
    end
  }
end

local function 执行SQLite语句(数据库, SQL)
  if type(数据库) ~= "table" then
    error("SQLite数据库对象无效")
  end
  if type(数据库.执行SQL) == "function" then
    return 数据库:执行SQL(SQL)
  end
  local 连接 = rawget(数据库, "conn")
  if 连接 ~= nil and type(连接.execute) == "function" then
    local 结果, 错误 = 连接:execute(__gge ~= nil and type(__gge.utf8toansi) == "function" and __gge.utf8toansi(SQL) or SQL)
    if type(结果) == "number" then
      return 结果
    elseif type(结果) == "userdata" then
      return 包装SQLite查询游标(结果)
    end
    return 错误
  end
  error("SQLite对象不支持执行SQL")
end

local 已声明SQLiteFFI = false

local function 取SQLiteFFI候选库()
  local 候选库 = {}
  local 程序根目录 = 标准化路径(程序目录 or ".\\")
  local 根目录无尾斜杠 = 程序根目录:gsub("[\\/]+$", "")
  local 目录候选 = {
    根目录无尾斜杠,
    根目录无尾斜杠 .. "\\Lib",
  }
  for i = 1, #目录候选 do
    local 目录 = 目录候选[i]
    候选库[#候选库 + 1] = 目录 .. "\\sqlite3.dll"
    候选库[#候选库 + 1] = 目录 .. "\\winsqlite3.dll"
  end
  候选库[#候选库 + 1] = "winsqlite3"
  候选库[#候选库 + 1] = "sqlite3"
  return 候选库
end

local function 取SQLiteFFI驱动()
  local 成功, ffi = pcall(require, "ffi")
  if not 成功 or ffi == nil then
    return nil, "ffi 不可用"
  end
  if not 已声明SQLiteFFI then
    ffi.cdef[[
      typedef struct sqlite3 sqlite3;
      typedef struct sqlite3_stmt sqlite3_stmt;
      int sqlite3_open(const char *filename, sqlite3 **ppDb);
      int sqlite3_close(sqlite3*);
      const char *sqlite3_errmsg(sqlite3*);
      int sqlite3_prepare_v2(sqlite3 *db, const char *zSql, int nByte, sqlite3_stmt **ppStmt, const char **pzTail);
      int sqlite3_step(sqlite3_stmt*);
      int sqlite3_finalize(sqlite3_stmt *pStmt);
      int sqlite3_column_count(sqlite3_stmt *pStmt);
      const char *sqlite3_column_name(sqlite3_stmt*, int N);
      const unsigned char *sqlite3_column_text(sqlite3_stmt*, int iCol);
      int sqlite3_changes(sqlite3*);
    ]]
    已声明SQLiteFFI = true
  end
  local 候选库 = 取SQLiteFFI候选库()
  local 错误列表 = {}
  for i = 1, #候选库 do
    local 库名 = 候选库[i]
    local 加载成功, 驱动 = pcall(ffi.load, 库名)
    if 加载成功 and 驱动 ~= nil then
      return {
        ffi = ffi,
        lib = 驱动,
        库名 = 库名,
        SQLITE_OK = 0,
        SQLITE_ROW = 100,
        SQLITE_DONE = 101,
      }
    end
    错误列表[#错误列表 + 1] = tostring(驱动)
  end
  return nil, table.concat(错误列表, " | ")
end

local function 创建SQLite数据库_FFI(数据库路径)
  local 驱动, 错误 = 取SQLiteFFI驱动()
  if 驱动 == nil then
    error("无法加载 SQLite FFI 驱动: " .. tostring(错误))
  end
  local ffi = 驱动.ffi
  local lib = 驱动.lib
  local 连接指针 = ffi.new("sqlite3*[1]")
  local 打开路径 = __gge ~= nil and type(__gge.ansitoutf8) == "function" and __gge.ansitoutf8(数据库路径) or 数据库路径
  local 状态码 = lib.sqlite3_open(打开路径, 连接指针)
  local 连接 = 连接指针[0]
  if 状态码 ~= 驱动.SQLITE_OK or 连接 == nil then
    local 错误信息 = 连接 ~= nil and ffi.string(lib.sqlite3_errmsg(连接)) or tostring(状态码)
    if 连接 ~= nil then
      lib.sqlite3_close(连接)
    end
    error("打开 SQLite 数据库失败: " .. tostring(错误信息))
  end

  local function 取错误信息()
    return ffi.string(lib.sqlite3_errmsg(连接))
  end

  local function 转换字段名(名称)
    if 名称 == nil then
      return nil
    end
    local 值 = ffi.string(名称)
    if __gge ~= nil and type(__gge.utf8toansi) == "function" then
      return __gge.utf8toansi(值)
    end
    return 值
  end

  local function 转换字段值(值指针)
    if 值指针 == nil then
      return nil
    end
    local 值 = ffi.string(值指针)
    if __gge ~= nil and type(__gge.utf8toansi) == "function" then
      return __gge.utf8toansi(值)
    end
    return 值
  end

  local 数据库 = {
    conn = 连接,
    ffi_driver = 驱动.库名,
  }

  function 数据库:执行SQL(str, data)
    local SQL = __gge ~= nil and type(__gge.ansitoutf8) == "function" and __gge.ansitoutf8(str) or str
    local 语句指针 = ffi.new("sqlite3_stmt*[1]")
    local 准备结果 = lib.sqlite3_prepare_v2(self.conn, SQL, #SQL, 语句指针, nil)
    if 准备结果 ~= 驱动.SQLITE_OK then
      return 取错误信息()
    end
    local 语句 = 语句指针[0]
    if 语句 == nil then
      return "SQLite 语句为空"
    end
    local 列数 = lib.sqlite3_column_count(语句)
    if 列数 > 0 then
      local 已关闭 = false
      return {
        取数据 = function(selfCursor, 表, 类型)
          if 已关闭 then
            return nil
          end
          local 步进结果 = lib.sqlite3_step(语句)
          if 步进结果 == 驱动.SQLITE_DONE then
            return nil
          end
          if 步进结果 ~= 驱动.SQLITE_ROW then
            return nil
          end
          local 结果 = {}
          for i = 0, 列数 - 1 do
            local 键 = 转换字段名(lib.sqlite3_column_name(语句, i))
            结果[键] = 转换字段值(lib.sqlite3_column_text(语句, i))
          end
          return 结果
        end,
        关闭 = function()
          if 已关闭 then
            return
          end
          已关闭 = true
          lib.sqlite3_finalize(语句)
        end
      }
    end
    local 执行结果 = lib.sqlite3_step(语句)
    local 影响行数 = lib.sqlite3_changes(self.conn)
    lib.sqlite3_finalize(语句)
    if 执行结果 ~= 驱动.SQLITE_DONE then
      return 取错误信息()
    end
    return tonumber(影响行数) or 0
  end

  function 数据库:关闭()
    if self.conn ~= nil then
      lib.sqlite3_close(self.conn)
      self.conn = nil
    end
  end

  return 数据库
end

local function 创建SQLite数据库(数据库路径)
  local 成功, luasql = pcall(require, "luasql.sqlite3")
  if not 成功 or luasql == nil then
    return 创建SQLite数据库_FFI(数据库路径)
  end
  local env = luasql.sqlite3()
  local conn路径 = __gge ~= nil and type(__gge.ansitoutf8) == "function" and __gge.ansitoutf8(数据库路径) or 数据库路径
  local conn = env:connect(conn路径, "")
  if not conn then
    error(string.format("打开[%s]失败!", 数据库路径))
  end
  local 数据库 = {env = env, conn = conn}
  function 数据库:执行SQL(str, data)
    local SQL = __gge ~= nil and type(__gge.ansitoutf8) == "function" and __gge.ansitoutf8(str) or str
    local ret, err = self.conn:execute(SQL, data)
    if type(ret) == "number" then
      return ret
    elseif type(ret) == "userdata" then
      return 包装SQLite查询游标(ret)
    end
    return err
  end
  function 数据库:关闭()
    if self.conn ~= nil then
      self.conn:close()
      self.conn = nil
    end
    if self.env ~= nil then
      self.env:close()
      self.env = nil
    end
  end
  return 数据库
end

local function 加载SQLite类()
  local 成功, 模块 = pcall(require, "Extend/Sqlite3类")
  if 成功 and 模块 ~= nil then
    return 模块
  end
  local 程序根目录 = 程序目录 or ".\\"
  local 上一级目录 = 程序根目录 .. "..\\"
  local 候选路径 = {
    程序根目录 .. "tools\\gge\\Extend\\Sqlite3类.lua",
    程序根目录 .. "tools\\GGE_服务端_客户端_河马西游2\\gge\\Extend\\Sqlite3类.lua",
    上一级目录 .. "tools\\gge\\Extend\\Sqlite3类.lua",
    上一级目录 .. "tools\\GGE_服务端_客户端_河马西游2\\gge\\Extend\\Sqlite3类.lua"
  }
  for i = 1, #候选路径 do
    local 路径 = 候选路径[i]
    local 加载函数 = loadfile(路径)
    if 加载函数 ~= nil then
      return 加载函数()
    end
  end
  error("无法加载 SQLite 支持模块: " .. table.concat(候选路径, " | "))
end

function SQLite仓库:初始化()
  self.根目录 = (程序目录 or ".\\") .. "data"
  self.数据库路径 = self.根目录 .. "\\single_player.sqlite3"
  确保目录(父目录(self.数据库路径) or self.根目录)
  self.数据库 = 创建SQLite数据库(self.数据库路径)
  self:初始化表结构()
end

function SQLite仓库:初始化表结构()
  执行SQLite语句(self.数据库, [[
    CREATE TABLE IF NOT EXISTS accounts (
      account TEXT PRIMARY KEY,
      password TEXT,
      info_blob TEXT,
      created_at INTEGER DEFAULT 0
    );
  ]])
  执行SQLite语句(self.数据库, [[
    CREATE TABLE IF NOT EXISTS roles (
      role_id INTEGER PRIMARY KEY,
      account TEXT NOT NULL,
      role_blob TEXT NOT NULL,
      item_blob TEXT NOT NULL,
      created_at INTEGER DEFAULT 0
    );
  ]])
  执行SQLite语句(self.数据库, [[
    CREATE TABLE IF NOT EXISTS meta (
      key TEXT PRIMARY KEY,
      value TEXT
    );
  ]])
  执行SQLite语句(self.数据库, "INSERT OR IGNORE INTO meta(key, value) VALUES ('next_role_id', '100000');")
end

function SQLite仓库:执行查询(SQL)
  return 执行SQLite语句(self.数据库, SQL)
end

function SQLite仓库:取单行(SQL)
  local 查询 = self:执行查询(SQL)
  if type(查询) == "string" or 查询 == nil then
    return nil
  end
  local 数据 = 查询:取数据()
  查询:关闭()
  return 数据
end

function SQLite仓库:取账号目录(账号)
  return self.根目录 .. "\\" .. 清洗单机账号名(账号)
end

function SQLite仓库:取账号信息路径(账号)
  return self:取账号目录(账号) .. "\\账号信息.txt"
end

local function 提取账号安全码文本(信息文本)
  if type(信息文本) ~= "string" or 信息文本 == "" then
    return nil
  end
  for 行 in 信息文本:gmatch("[^\r\n]+") do
    local 键, 值 = 行:match("^([^=]+)=(.*)$")
    if 键 == "安全码" then
      if 值 == nil or 值 == "" then
        return "0"
      end
      return tostring(值)
    end
  end
  return nil
end

function SQLite仓库:读取账号安全码(账号)
  账号 = 清洗单机账号名(账号)
  if 账号 == "" then
    return "0"
  end
  local 数据 = self:取单行("SELECT info_blob FROM accounts WHERE account = " .. SQL安全文本(账号) .. " LIMIT 1;")
  if 数据 == nil then
    return "0"
  end
  local 安全码 = 提取账号安全码文本(数据.info_blob)
  if 安全码 == nil or tostring(安全码) == "" then
    return "0"
  end
  return tostring(安全码)
end

function SQLite仓库:确保账号导入(账号)
  return
end

function SQLite仓库:同步角色ID(角色ID)
  local 当前 = self:取单行("SELECT value FROM meta WHERE key = 'next_role_id' LIMIT 1;")
  local 当前值 = tonumber(当前 and 当前.value or 100000) or 100000
  if tonumber(角色ID or 0) >= 当前值 then
    self:执行查询("UPDATE meta SET value = " .. SQL安全文本(tostring(角色ID)) .. " WHERE key = 'next_role_id';")
  end
end

function SQLite仓库:账号存在(账号)
  账号 = 清洗单机账号名(账号)
  local 数据 = self:取单行("SELECT account FROM accounts WHERE account = " .. SQL安全文本(账号) .. " LIMIT 1;")
  return 数据 ~= nil
end

function SQLite仓库:创建账号(账号, 密码, 扩展)
  账号 = 清洗单机账号名(账号)
  if self:账号存在(账号) then
    return false, "该账户已被注册！"
  end
  扩展 = type(扩展) == "table" and 扩展 or {}
  local 信息文本 = 构造账号信息文本(账号, 密码, 扩展)
  self:执行查询("INSERT OR REPLACE INTO accounts(account, password, info_blob, created_at) VALUES (" ..
    SQL安全文本(账号) .. "," .. SQL安全文本(密码) .. "," .. SQL安全文本(信息文本) .. "," .. SQL数字(os.time(), 0) .. ");")
  return true
end

function SQLite仓库:校验账号(账号, 密码)
  账号 = 清洗单机账号名(账号)
  local 数据 = self:取单行("SELECT password FROM accounts WHERE account = " .. SQL安全文本(账号) .. " LIMIT 1;")
  if 数据 == nil then
    return false, "#Y/该账户未被注册！"
  end
  if tostring(数据.password or "") ~= tostring(密码 or "") then
    local 可修复旧档 = (数据.password == nil or tostring(数据.password or "") == "" or tostring(数据.password or "") == "0")
    if 可修复旧档 and tostring(密码 or "") ~= "" then
      self:执行查询("UPDATE accounts SET password = " .. SQL安全文本(密码) .. " WHERE account = " .. SQL安全文本(账号) .. ";")
      数据.password = 密码
    end
  end
  if tostring(数据.password or "") ~= tostring(密码 or "") then
    return false, "#Y/您输入的密码不正确！"
  end
  return true
end

function SQLite仓库:取下一个角色ID()
  local 当前 = self:取单行("SELECT value FROM meta WHERE key = 'next_role_id' LIMIT 1;")
  local 当前值 = tonumber(当前 and 当前.value or 100000) or 100000
  当前值 = 当前值 + 1
  self:执行查询("UPDATE meta SET value = " .. SQL安全文本(tostring(当前值)) .. " WHERE key = 'next_role_id';")
  return 当前值
end

function SQLite仓库:创建角色(账号, 角色数据)
  账号 = 清洗单机账号名(账号)
  规范化角色外观(角色数据)
  self:执行查询("INSERT OR REPLACE INTO roles(role_id, account, role_blob, item_blob, created_at) VALUES (" ..
    SQL数字(角色数据.数字id, 0) .. "," .. SQL安全文本(账号) .. "," ..
    SQL安全文本(表转文本(角色数据)) .. "," .. SQL安全文本(表转文本({})) .. "," ..
    SQL数字(os.time(), 0) .. ");")
  self:同步角色ID(角色数据.数字id)
  return true
end

local function 深拷贝数据(数据, 已拷贝)
  if type(数据) ~= "table" then
    return 数据
  end
  已拷贝 = 已拷贝 or {}
  if 已拷贝[数据] ~= nil then
    return 已拷贝[数据]
  end
  local 副本 = {}
  已拷贝[数据] = 副本
  for k, v in pairs(数据) do
    副本[深拷贝数据(k, 已拷贝)] = 深拷贝数据(v, 已拷贝)
  end
  return setmetatable(副本, getmetatable(数据))
end

function SQLite仓库:读取角色(账号, 角色ID)
  账号 = 清洗单机账号名(账号)
  local 数据 = self:取单行("SELECT role_blob FROM roles WHERE account = " .. SQL安全文本(账号) ..
    " AND role_id = " .. SQL数字(角色ID, 0) .. " LIMIT 1;")
  local 角色 = 文本转表(数据 and 数据.role_blob or nil, nil)
  if type(角色) ~= "table" then
    return nil
  end
  if 规范化角色编号(角色, 角色ID) == nil then
    return nil
  end
  规范化角色外观(角色)
  return 角色
end

function SQLite仓库:保存角色(账号, 角色数据)
  账号 = 清洗单机账号名(账号)
  if type(角色数据) ~= "table" then
    return
  end
  local 角色ID = 规范化角色编号(角色数据)
  if 角色ID == nil then
    return
  end
  规范化角色外观(角色数据)
  if type(角色数据.装备) == "table" then
    for _, 装备 in pairs(角色数据.装备) do
      补全物品唯一标识(装备)
    end
    去重同uuid道具列表(角色数据.装备)
  end
  if type(角色数据.道具仓库) == "table" then
    回填仓库唯一标识(角色数据.道具仓库)
  end
  local 已有道具 = self:读取道具(账号, 角色ID) or {}
  self:执行查询("INSERT OR REPLACE INTO roles(role_id, account, role_blob, item_blob, created_at) VALUES (" ..
    SQL数字(角色ID, 0) .. "," .. SQL安全文本(账号) .. "," ..
    SQL安全文本(表转文本(角色数据)) .. "," .. SQL安全文本(表转文本(已有道具)) .. "," ..
    SQL数字(os.time(), 0) .. ");")
end

function SQLite仓库:读取道具(账号, 角色ID)
  账号 = 清洗单机账号名(账号)
  local 数据 = self:取单行("SELECT item_blob FROM roles WHERE account = " .. SQL安全文本(账号) ..
    " AND role_id = " .. SQL数字(角色ID, 0) .. " LIMIT 1;")
  return 文本转表(数据 and 数据.item_blob or nil, {})
end

function SQLite仓库:保存道具(账号, 角色ID, 道具数据)
  账号 = 清洗单机账号名(账号)
  if type(道具数据) ~= "table" then
    道具数据 = {}
  end
  回填物品容器唯一标识(道具数据)
  去重同uuid道具列表(道具数据)
  local 角色 = self:读取角色(账号, 角色ID)
  if type(角色) ~= "table" then
    return
  end
  self:执行查询("UPDATE roles SET item_blob = " .. SQL安全文本(表转文本(道具数据 or {})) ..
    " WHERE account = " .. SQL安全文本(账号) .. " AND role_id = " .. SQL数字(角色ID, 0) .. ";")
end

function SQLite仓库:保存角色与道具(账号, 角色数据, 道具数据)
  账号 = 清洗单机账号名(账号)
  if type(角色数据) ~= "table" then
    return
  end
  if type(道具数据) ~= "table" then
    道具数据 = {}
  end
  local 角色ID = 规范化角色编号(角色数据)
  if 角色ID == nil then
    return
  end
  规范化角色外观(角色数据)
  if type(角色数据.装备) == "table" then
    for _, 装备 in pairs(角色数据.装备) do
      补全物品唯一标识(装备)
    end
    去重同uuid道具列表(角色数据.装备)
  end
  if type(角色数据.道具仓库) == "table" then
    回填仓库唯一标识(角色数据.道具仓库)
  end
  回填物品容器唯一标识(道具数据)
  去重同uuid道具列表(道具数据)
  self:执行查询("UPDATE roles SET role_blob = " .. SQL安全文本(表转文本(角色数据)) ..
    ", item_blob = " .. SQL安全文本(表转文本(道具数据)) ..
    " WHERE account = " .. SQL安全文本(账号) .. " AND role_id = " .. SQL数字(角色ID, 0) .. ";")
end

function SQLite仓库:读取仓库(账号, 角色ID)
  local 角色 = self:读取角色(账号, 角色ID)
  if type(角色) ~= "table" then
    return {{}, {}, {}, {}, {}}
  end
  if type(角色.道具仓库) ~= "table" then
    角色.道具仓库 = {{}, {}, {}, {}, {}}
    self:保存角色(账号, 角色)
  end
  角色.道具仓库 = 规范化仓库页(角色.道具仓库)
  return 角色.道具仓库
end

function SQLite仓库:保存仓库(账号, 角色ID, 仓库数据)
  local 角色 = self:读取角色(账号, 角色ID)
  if type(角色) ~= "table" then
    return
  end
  角色.道具仓库 = 规范化仓库页(仓库数据)
  self:保存角色(账号, 角色)
end

function SQLite仓库:添加道具(...)
  local 账号, 角色ID, 道具信息 = ...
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
      local 新道具 = 深拷贝数据(道具信息)
      新道具.数量 = 数量
      补全物品唯一标识(新道具)
      道具数据[i] = 新道具
      self:保存道具(账号, 角色ID, 道具数据)
      return true, i, 新道具
    end
  end
  return false, "包裹已经满了"
end

function SQLite仓库:扣减道具(...)
  local 账号, 角色ID, 格子, 数量 = ...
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

function SQLite仓库:交换道具位置(...)
  local 账号, 角色ID, 抓取格子, 放置格子 = ...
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

function SQLite仓库:删除道具(...)
  local 账号, 角色ID, 格子 = ...
  local 道具数据 = self:读取道具(账号, 角色ID) or {}
  local 位置 = tonumber(格子 or 0) or 0
  if 位置 <= 0 or 位置 > 144 then
    return false, "无效的道具格子"
  end
  道具数据[位置] = nil
  self:保存道具(账号, 角色ID, 道具数据)
  return true
end

function SQLite仓库:取角色列表(账号)
  账号 = 清洗单机账号名(账号)
  local 查询 = self:执行查询("SELECT role_id, role_blob FROM roles WHERE account = " .. SQL安全文本(账号) .. " ORDER BY role_id ASC;")
  local 列表 = {}
  if type(查询) == "string" or 查询 == nil then
    return 列表
  end
  local 数据 = 查询:取数据()
  while 数据 ~= nil do
    local 角色 = 文本转表(数据.role_blob, nil)
    local 角色ID = 规范化角色编号(角色, 数据.role_id)
    local 角色造型 = 规范化角色外观(角色)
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
        造型 = 角色造型,
        模型 = 角色造型,
        武器数据 = 角色.武器数据 or {名称 = "", 级别限制 = 0, 子类 = 0},
        门派 = 角色.门派,
        id = 角色ID,
        飞升 = 角色.飞升
      }
    end
    数据 = 查询:取数据()
  end
  查询:关闭()
  return 列表
end

return SQLite仓库
