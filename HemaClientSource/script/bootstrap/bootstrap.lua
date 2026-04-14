-- bootstrap.lua: 脚本环境初始化，从 Main/main.lua 抽离
-- 职责: package.path/cpath, 自定义搜索器, 编码兼容, 全局缺失回调, 探针日志

local bootstrap = {}

local 根目录 = "."

--------------------------------------------------------------------
-- 探针日志
--------------------------------------------------------------------
function bootstrap.追加探针(文本)
    local f = io.open("./codex_unpacked_probe.txt", "a")
    if f then
        f:write(os.date("[%Y-%m-%d %H:%M:%S] "), tostring(文本), "\r\n")
        f:close()
    end
end

--------------------------------------------------------------------
-- 编码兼容：LOVE 模式下 __gge 不存在，提供 no-op fallback
--------------------------------------------------------------------
local function 转本地路径(路径)
    local gge = rawget(_G, "__gge")
    if gge ~= nil and gge.utf8toansi ~= nil then
        local ok, 结果 = pcall(gge.utf8toansi, 路径)
        if ok and type(结果) == "string" and 结果 ~= "" then
            return 结果
        end
    end
    return 路径
end

local function 取兼容全局键名(名称)
    local 键名 = {名称}
    local gge = rawget(_G, "__gge")
    if gge ~= nil and gge.utf8toansi ~= nil then
        local ok, 本地名称 = pcall(gge.utf8toansi, 名称)
        if ok and type(本地名称) == "string" and 本地名称 ~= "" and 本地名称 ~= 名称 then
            键名[#键名 + 1] = 本地名称
        end
    end
    return 键名
end

local function 文本转十六进制(文本)
    if type(文本) ~= "string" then return tostring(文本) end
    local 结果 = {}
    for i = 1, #文本 do
        结果[#结果 + 1] = string.format("%02X", string.byte(文本, i))
    end
    return table.concat(结果, " ")
end

local function 是否匹配兼容名称(名称, 候选)
    if type(候选) ~= "string" then return false end
    local 键名 = 取兼容全局键名(名称)
    for i = 1, #键名 do
        if 候选 == 键名[i] then return true end
        local gge2 = rawget(_G, "__gge")
        if gge2 ~= nil and gge2.ansitoutf8 ~= nil then
            local ok, 转回名称 = pcall(gge2.ansitoutf8, 候选)
            if ok and type(转回名称) == "string" and 转回名称 == 名称 then return true end
        end
    end
    return false
end

--------------------------------------------------------------------
-- 脚本读取
--------------------------------------------------------------------
function bootstrap.readScriptText(路径)
    local 本地路径 = 转本地路径(路径)
    local gge = rawget(_G, "__gge")
    if gge ~= nil and gge.loadscript ~= nil then
        local ok, 文本 = pcall(gge.loadscript, 本地路径)
        if ok and type(文本) == "string" and 文本 ~= "" then
            return 文本
        end
    end
    local f = io.open(本地路径, "rb")
    if f == nil then return nil end
    local 文本 = f:read("*a")
    f:close()
    return 文本
end

local function 转执行脚本文本(文本)
    if type(文本) ~= "string" then return 文本 end
    local gge = rawget(_G, "__gge")
    if gge ~= nil and gge.utf8toansi ~= nil then
        local ok, 结果 = pcall(gge.utf8toansi, 文本)
        if ok and type(结果) == "string" and 结果 ~= "" then
            return 结果
        end
    end
    return 文本
end

function bootstrap.loadScriptChunk(路径)
    local 文本 = bootstrap.readScriptText(路径)
    if 文本 == nil or 文本 == "" then
        return nil, "no file '" .. tostring(路径) .. "'"
    end
    文本 = 转执行脚本文本(文本)
    local loader = loadstring or load
    return loader(文本, "@" .. 路径)
end

--------------------------------------------------------------------
-- 模块别名
--------------------------------------------------------------------
local 模块别名映射 = {
    ["按钮类"]      = "script/core_base/按钮类",
    ["gge精灵类"]   = "script/resources/gge精灵类",
    ["ffi函数2"]    = "Core/Game/ffi函数2",
    ["文件类"]      = "script/resources/文件类",
    ["丰富文本类"]  = "script/system_special/丰富文本类",
    ["FMOD类"]      = "script/resources/Fmod类",
    ["ffi函数"]      = "script/system_special/ffi_function",
    ["ffi_function"] = "script/system_special/ffi_function",
    -- LOVE 下兼容旧 GGE UI 加载入口（含中文/英文模块名）
    ["ggeui/加载类"] = "Core/Game/ggeui/loader_class",
    ["ggeui/loader_class"] = "Core/Game/ggeui/loader_class",
    ["ggeui/控件类"] = "Core/Game/ggeui/control_class",
    ["ggeui/按钮类"] = "Core/Game/ggeui/button_class",
    ["ggeui/列表类"] = "Core/Game/ggeui/list_class",
    ["ggeui/多列表类"] = "Core/Game/ggeui/multi_list_class",
    ["ggeui/滑块类"] = "Core/Game/ggeui/slider_class",
    ["ggeui/进度类"] = "Core/Game/ggeui/progress_class",
    ["ggeui/丰富文本"] = "Core/Game/ggeui/rich_text",
    ["ggeui/树形类"] = "Core/Game/ggeui/tree_class",
    ["ggeui/自适应类"] = "Core/Game/ggeui/adaptive_class",
    ["ggeui/网格类"] = "Core/Game/ggeui/grid_class",
    ["ggeui/输入类"] = "Core/Game/ggeui/input_class",
    ["ggeui/输入类1"] = "Core/Game/ggeui/input_class_1",
    ["ggeui/输入类2"] = "Core/Game/ggeui/input_class_2",
    ["ggeui/输入类55"] = "Core/Game/ggeui/input_class_55",
    ["ggeui/多输入类"] = "Core/Game/ggeui/multi_input_class",
    ["ggeui/基类"] = "Core/Game/ggeui/base_class",
}

--------------------------------------------------------------------
-- 自定义搜索器
--------------------------------------------------------------------
local function 自定义脚本搜索器(模块名)
    local 别名模块 = 模块别名映射[模块名]
    if 别名模块 ~= nil then
        local 别名路径 = 根目录 .. "/" .. 别名模块 .. ".lua"
        local fn, err = bootstrap.loadScriptChunk(别名路径)
        if fn then return fn end
        if err and not string.find(err, "no file '", 1, true) then
            return "\n\tload error '" .. 别名路径 .. "': " .. tostring(err)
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
        根目录 .. "/Extend/" .. 模块名 .. "/init.lua",
    }
    local 已尝试 = {}
    for i = 1, #候选 do
        local 路径 = 候选[i]
        已尝试[#已尝试 + 1] = "\n\tno file '" .. 路径 .. "'"
        local fn, err = bootstrap.loadScriptChunk(路径)
        if fn then return fn end
        if err and not string.find(err, "no file '", 1, true) then
            return "\n\tload error '" .. 路径 .. "': " .. tostring(err)
        end
    end
    return table.concat(已尝试)
end

--------------------------------------------------------------------
-- initEnvironment: 初始化脚本环境
--------------------------------------------------------------------
function bootstrap.initEnvironment(rootDir)
    根目录 = rootDir or "."

    -- package.path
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
        package.path,
    }, ";")

    -- package.cpath (for DLLs, may be unused in LOVE mode)
    package.cpath = table.concat({
        根目录 .. "/?.dll",
        根目录 .. "/Lib/?.dll",
        package.cpath,
    }, ";")

    -- 全局编码标记
    _G.__codex_script_text_encoding = "ansi"

    -- LOVE 模式: 提供 class() 全局 (GGE 模式下由 ggecommon.lua 提供)
    if love and love.graphics and rawget(_G, "class") == nil then
        local _class = {}
        local pair = ipairs
        local setmetatabl = setmetatable
        local function create(ctor, ct, ...)
            if #ct.super > 0 then
                for i, v in pair(ct.super) do create(ctor, v, ...) end
            end
            if ct.初始化 then ct.初始化(ctor, ...) end
        end
        local function super(self, id, name, ...)
            return _class[id][name](self, ...)
        end
        rawset(_G, "class", function(...)
            local class_type = {}
            class_type.super = {...}
            class_type.初始化 = false
            class_type.创建 = function(...)
                local ctor = {}
                setmetatabl(ctor, {__index = _class[class_type]})
                create(ctor, class_type, ...)
                return ctor
            end
            _class[class_type] = {运行父函数 = super}
            local mt = {}
            mt.__newindex = _class[class_type]
            mt.__call = function(t, ...) return t.创建(...) end
            setmetatabl(class_type, mt)
            if #class_type.super > 0 then
                setmetatabl(_class[class_type], {__index = function(t, k)
                    for i, v in pair(class_type.super) do
                        local ret = _class[v][k]
                        if ret then return ret end
                    end
                end})
            end
            return class_type
        end)
    end

    -- 兼容旧脚本依赖的全局输入常量，避免 LOVE/解包链路点击失效
    if rawget(_G, "KEY") == nil then
        rawset(_G, "KEY", {})
    end
    local KEY = rawget(_G, "KEY")
    if type(KEY) == "table" then
        if KEY.LBUTTON == nil then KEY.LBUTTON = 0x00 end
        if KEY.RBUTTON == nil then KEY.RBUTTON = 0x01 end
        if KEY.MBUTTON == nil then KEY.MBUTTON = 0x02 end
        if KEY.ESCAPE == nil then KEY.ESCAPE = 0x1B end
        if KEY.ENTER == nil then KEY.ENTER = 0x0D end
    end
    if rawget(_G, "左键") == nil then rawset(_G, "左键", KEY and KEY.LBUTTON or 0x00) end
    if rawget(_G, "右键") == nil then rawset(_G, "右键", KEY and KEY.RBUTTON or 0x01) end
    if rawget(_G, "中键") == nil then rawset(_G, "中键", KEY and KEY.MBUTTON or 0x02) end
    if rawget(_G, "pt") == nil then rawset(_G, "pt", false) end

    -- 安装自定义搜索器
    bootstrap.installSearchers()

    bootstrap.追加探针("bootstrap.initEnvironment 完成, rootDir=" .. 根目录)
end

--------------------------------------------------------------------
-- installSearchers
--------------------------------------------------------------------
function bootstrap.installSearchers()
    local searchers = package.loaders or package.searchers
    if searchers then
        table.insert(searchers, 2, 自定义脚本搜索器)
    end
end

--------------------------------------------------------------------
-- installGlobalFallback: 全局缺失回调
--------------------------------------------------------------------
function bootstrap.installGlobalFallback(引擎对象)
    -- 确保默认回调函数存在
    if rawget(_G, "引擎创建完成") == nil then
        rawset(_G, "引擎创建完成", function() end)
    end
    if rawget(_G, "渲染函数") == nil then
        rawset(_G, "渲染函数", function() end)
    end
    if rawget(_G, "更新函数") == nil then
        rawset(_G, "更新函数", function() end)
    end

    local 已记录缺失 = {}
    local 原全局元表 = getmetatable(_G)
    local 原全局索引 = 原全局元表 and 原全局元表.__index or nil

    local function 全局缺失回调(_, 键)
        if 是否匹配兼容名称("引擎", 键) then
            return 引擎对象
        end
        if 键 == "引擎创建完成" or 键 == "渲染函数" or 键 == "更新函数" then
            return rawget(_G, 键)
        end
        if type(键) == "string" and not 已记录缺失[键] then
            已记录缺失[键] = true
            bootstrap.追加探针("缺失全局: " .. 键 .. " hex=" .. 文本转十六进制(键))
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
end

--------------------------------------------------------------------
-- loadMainChunk
--------------------------------------------------------------------
function bootstrap.loadMainChunk(path)
    path = path or "Main.lua"
    local fn, err = bootstrap.loadScriptChunk(path)
    if fn == nil then
        error("bootstrap.loadMainChunk failed: " .. tostring(err))
    end
    return fn
end

return bootstrap
