-- love_progress_class.lua: LOVE2D 进度条控件
-- 行为兼容 Core/Game/ggeui/progress_class.lua

local love_gui_control = require("script/gui/love_gui_control")

local love_progress = {}
love_progress.__index = love_progress
setmetatable(love_progress, {__index = love_gui_control})

function love_progress:初始化(标记, x, y, 宽度, 高度)
    love_gui_control.初始化(self, 0, 标记 or "", x or 0, y or 0, 宽度 or 200, 高度 or 20)
    self._标记 = 标记 or ""
    self._px = x or 0
    self._py = y or 0
    self._位置 = 0
    self._最大值 = 100
    self._最小值 = 0
    self._背景颜色 = {0.2, 0.2, 0.2, 0.8}
    self._填充颜色 = {0.2, 0.6, 0.2, 0.9}
    self._边框颜色 = {0.5, 0.5, 0.5, 0.6}
    self._文字颜色 = {1, 1, 1, 1}
    self._显示文字 = false
    self._消息回调 = nil
    self._纹理 = nil
    self._draggable = false
    -- Sprint 2: 协议对齐
    self._focusable = false
end

-- 值
function love_progress:取位置() return self._位置 end
function love_progress:置位置(v)
    self._位置 = math.max(self._最小值, math.min(self._最大值, v or 0))
end

-- 范围
function love_progress:置最大值(v) self._最大值 = v or 100 end
function love_progress:置最小值(v) self._最小值 = v or 0 end
function love_progress:取最大值() return self._最大值 end

-- 样式
function love_progress:置颜色(v)
    if type(v) == "number" then
        local r = math.floor(v / 0x10000) % 256
        local g = math.floor(v / 0x100) % 256
        local b = v % 256
        self._填充颜色 = {r/255, g/255, b/255, 1}
    elseif type(v) == "table" then
        self._填充颜色 = v
    end
end
function love_progress:置填充颜色(v) self._填充颜色 = v end
function love_progress:置背景颜色(v) self._背景颜色 = v end
function love_progress:置显示文字(v) self._显示文字 = v end
function love_progress:置纹理(v) self._纹理 = v end

-- 兼容
function love_progress:取名称() return self._标记 end
function love_progress:取精灵() return nil end

-- 消息
function love_progress:置消息回调(fn) self._消息回调 = fn end
function love_progress:发送消息(...)
    if self._消息回调 then self._消息回调(self, ...) end
end

-- 显示
function love_progress:显示(dt, px, py)
    if not self._visible then return end
    local ax, ay = self:取绝对坐标()
    local range = self._最大值 - self._最小值
    local ratio = range > 0 and (self._位置 - self._最小值) / range or 0

    -- 背景
    love.graphics.setColor(self._背景颜色)
    love.graphics.rectangle("fill", ax, ay, self._width, self._height, 2, 2)

    -- 填充
    if ratio > 0 then
        love.graphics.setColor(self._填充颜色)
        love.graphics.rectangle("fill", ax, ay, self._width * ratio, self._height, 2, 2)
    end

    -- 边框
    love.graphics.setColor(self._边框颜色)
    love.graphics.rectangle("line", ax, ay, self._width, self._height, 2, 2)

    -- 文字
    if self._显示文字 then
        local text = string.format("%d%%", math.floor(ratio * 100))
        local font = love.graphics.getFont()
        love.graphics.setColor(self._文字颜色)
        local tw = font:getWidth(text)
        love.graphics.print(text, ax + (self._width - tw) / 2, ay + (self._height - font:getHeight()) / 2)
    end

    love.graphics.setColor(1, 1, 1, 1)
end

local function new(...)
    local obj = setmetatable({}, love_progress)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_progress,
})
