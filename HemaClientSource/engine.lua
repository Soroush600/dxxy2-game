-- engine.lua: 后端选择入口
-- LOVE 模式: 由 love_main.lua 直接构建引擎并挂全局, 本文件不会被调用
-- GGE 模式: 原路走 gge引擎
--
-- 检测: love.graphics 存在 → LOVE2D 宿主

if love and love.graphics then
    -- LOVE 模式下, 引擎由 love_main.lua → engine_compat 构建并已挂全局
    -- 如果全局引擎已经存在, 直接返回
    if rawget(_G, "引擎") then
        return 引擎
    end
    -- 否则走兼容层创建 (fallback, 正常不会走到)
    local love_runtime  = require("script.runtime.love_runtime")
    local input_adapter = require("script.runtime.input_adapter")
    local engine_compat = require("script.runtime.engine_compat")
    local rt = love_runtime.new()
    local ia = input_adapter.new()
    local eng = engine_compat.create(rt, ia)
    rawset(_G, "引擎", eng)
    return eng
else
    -- GGE 原生模式
    return require("gge引擎")
end
