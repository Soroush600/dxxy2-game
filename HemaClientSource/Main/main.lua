local ok, lfs = pcall(require, "lfs")
if ok and lfs ~= nil then
  lfs.chdir("..")
end

local 根目录 = "."

local function 追加探针(文本)
  local 文件 = io.open("./codex_unpacked_probe.txt", "a")
  if 文件 ~= nil then
    文件:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
    文件:close()
  end
end

package.path = table.concat({
  根目录 .. "/?.lua",
  根目录 .. "/?/init.lua",
  根目录 .. "/script/resources/?.lua",
  根目录 .. "/script/system_special/?.lua",
  根目录 .. "/script/global/?.lua",
  根目录 .. "/Core/Game/?.lua",
  根目录 .. "/Core/Game/?/init.lua",
  根目录 .. "/Core/Game/Extend/?.lua",
  根目录 .. "/Extend/?.lua",
  package.path
}, ";")

package.cpath = table.concat({
  根目录 .. "/?.dll",
  根目录 .. "/Lib/?.dll",
  package.cpath
}, ";")

local function 转本地路径(路径)
  if __gge ~= nil and __gge.utf8toansi ~= nil then
    local ok2, 结果 = pcall(__gge.utf8toansi, 路径)
    if ok2 and type(结果) == "string" and 结果 ~= "" then
      return 结果
    end
  end
  return 路径
end

local function 取兼容全局键名(名称)
  local 键名 = {名称}
  if __gge ~= nil and __gge.utf8toansi ~= nil then
    local ok2, 本地名称 = pcall(__gge.utf8toansi, 名称)
    if ok2 and type(本地名称) == "string" and 本地名称 ~= "" and 本地名称 ~= 名称 then
      键名[#键名 + 1] = 本地名称
    end
  end
  return 键名
end

local function 设置兼容全局(名称, 值)
  local 键名 = 取兼容全局键名(名称)
  for i = 1, #键名 do
    rawset(_G, 键名[i], 值)
  end
  return 值
end

local function 文本转十六进制(文本)
  if type(文本) ~= "string" then
    return tostring(文本)
  end
  local 结果 = {}
  for i = 1, #文本 do
    结果[#结果 + 1] = string.format("%02X", string.byte(文本, i))
  end
  return table.concat(结果, " ")
end

local function 是否匹配兼容名称(名称, 候选)
  if type(候选) ~= "string" then
    return false
  end
  local 键名 = 取兼容全局键名(名称)
  for i = 1, #键名 do
    if 候选 == 键名[i] then
      return true
    end
    if __gge ~= nil and __gge.ansitoutf8 ~= nil then
      local ok2, 转回名称 = pcall(__gge.ansitoutf8, 候选)
      if ok2 and type(转回名称) == "string" and 转回名称 == 名称 then
        return true
      end
    end
  end
  return false
end

local function 读取脚本文本(路径)
  local 本地路径 = 转本地路径(路径)
  if __gge ~= nil and __gge.loadscript ~= nil then
    local ok2, 文本 = pcall(__gge.loadscript, 本地路径)
    if ok2 and type(文本) == "string" and 文本 ~= "" then
      return 文本
    end
  end
  local 文件 = io.open(本地路径, "rb")
  if 文件 == nil then
    return nil
  end
  local 文本 = 文件:read("*a")
  文件:close()
  return 文本
end

local function 转执行脚本文本(文本)
  if type(文本) ~= "string" then
    return 文本
  end
  if __gge ~= nil and __gge.utf8toansi ~= nil then
    local ok2, 结果 = pcall(__gge.utf8toansi, 文本)
    if ok2 and type(结果) == "string" and 结果 ~= "" then
      return 结果
    end
  end
  return 文本
end

local function 加载脚本文件(路径)
  local 文本 = 读取脚本文本(路径)
  if 文本 == nil or 文本 == "" then
    return nil, "no file '" .. tostring(路径) .. "'"
  end
  文本 = 转执行脚本文本(文本)
  return loadstring(文本, "@" .. 路径)
end

_G.__codex_script_text_encoding = "ansi"

local 模块别名映射 = {
  ["按钮类"] = "script/core_base/按钮类",
  ["gge精灵类"] = "script/resources/gge精灵类",
  ["ffi函数2"] = "Core/Game/ffi函数2",
  ["文件类"] = "script/resources/文件类",
  ["丰富文本类"] = "script/system_special/丰富文本类",
  ["FMOD类"] = "script/resources/Fmod类"
}

if rawget(_G, "引擎创建完成") == nil then
  rawset(_G, "引擎创建完成", function() end)
end
if rawget(_G, "渲染函数") == nil then
  rawset(_G, "渲染函数", function() end)
end
if rawget(_G, "更新函数") == nil then
  rawset(_G, "更新函数", function() end)
end

local function 自定义脚本搜索器(模块名)
  local 别名模块 = 模块别名映射[模块名]
  if 别名模块 ~= nil then
    local 别名路径 = 根目录 .. "/" .. 别名模块 .. ".lua"
    local 加载函数, 错误信息 = 加载脚本文件(别名路径)
    if 加载函数 ~= nil then
      return 加载函数
    end
    if 错误信息 ~= nil and not string.find(错误信息, "no file '", 1, true) then
      return "\n\tload error '" .. 别名路径 .. "': " .. tostring(错误信息)
    end
  end
  local 候选 = {
    根目录 .. "/" .. 模块名 .. ".lua",
    根目录 .. "/" .. 模块名 .. "/init.lua",
    根目录 .. "/script/" .. 模块名 .. ".lua",
    根目录 .. "/script/" .. 模块名 .. "/init.lua",
    根目录 .. "/script/resources/" .. 模块名 .. ".lua",
    根目录 .. "/script/resources/" .. 模块名 .. "/init.lua",
    根目录 .. "/script/system_special/" .. 模块名 .. ".lua",
    根目录 .. "/script/system_special/" .. 模块名 .. "/init.lua",
    根目录 .. "/script/global/" .. 模块名 .. ".lua",
    根目录 .. "/script/global/" .. 模块名 .. "/init.lua",
    根目录 .. "/Core/Game/" .. 模块名 .. ".lua",
    根目录 .. "/Core/Game/" .. 模块名 .. "/init.lua",
    根目录 .. "/Core/Game/Extend/" .. 模块名 .. ".lua",
    根目录 .. "/Core/Game/Extend/" .. 模块名 .. "/init.lua",
    根目录 .. "/Extend/" .. 模块名 .. ".lua",
    根目录 .. "/Extend/" .. 模块名 .. "/init.lua"
  }
  local 已尝试 = {}
  for i = 1, #候选 do
    local 路径 = 候选[i]
    已尝试[#已尝试 + 1] = "\n\tno file '" .. 路径 .. "'"
    local 加载函数, 错误信息 = 加载脚本文件(路径)
    if 加载函数 ~= nil then
      return 加载函数
    end
    if 错误信息 ~= nil and not string.find(错误信息, "no file '", 1, true) then
      return "\n\tload error '" .. 路径 .. "': " .. tostring(错误信息)
    end
  end
  return table.concat(已尝试)
end

table.insert(package.loaders or package.searchers, 2, 自定义脚本搜索器)

local 已记录缺失 = {}
local 原全局元表 = getmetatable(_G)
local 原全局索引 = 原全局元表 and 原全局元表.__index or nil
local 开发态引擎 = rawget(_G, "引擎")
if 开发态引擎 == nil then
  开发态引擎 = 设置兼容全局("引擎", require("engine"))
  追加探针("预载引擎 type=" .. type(开发态引擎))
end

local function 全局缺失回调(_, 键)
  if 是否匹配兼容名称("引擎", 键) then
    追加探针("命中兼容引擎键: " .. tostring(键) .. " hex=" .. 文本转十六进制(键))
    return 开发态引擎
  end
  if 键 == "引擎创建完成" or 键 == "渲染函数" or 键 == "更新函数" then
    return rawget(_G, 键)
  end
  if type(键) == "string" and not 已记录缺失[键] then
    已记录缺失[键] = true
    追加探针("缺失全局: " .. 键 .. " hex=" .. 文本转十六进制(键))
  end
  if type(原全局索引) == "function" then
    return 原全局索引(_, 键)
  elseif type(原全局索引) == "table" then
    return 原全局索引[键]
  end
  return nil
end

if 原全局元表 == nil then
  setmetatable(_G, {__index = 全局缺失回调})
else
  原全局元表.__index = 全局缺失回调
end

追加探针("Main/main.lua 启动，现有引擎键=" .. tostring(rawget(_G, "引擎")))

local 主入口, 错误信息 = 加载脚本文件("Main.lua")
if 主入口 == nil then
  error(错误信息)
end
return 主入口()
