-- love_scroll_class.lua: LOVE2D 滚动区域控件

local love_gui_control = require("script/gui/love_gui_control")

local love_scroll = {}
love_scroll.__index = love_scroll
setmetatable(love_scroll, {__index = love_gui_control})

function love_scroll:初始化(标记, x, y, 宽度, 高度)
    love_gui_control.初始化(self, 0, 标记 or "", x or 0, y or 0, 宽度 or 200, 高度 or 200)
    self._标记 = 标记 or ""
    self._内容高度 = 0
    self._滚动Y = 0
    self._滚动条宽度 = 8
    self._拖拽滚动 = false
    self._背景颜色 = {0.1, 0.1, 0.1, 0.5}
    self._滚动条颜色 = {0.5, 0.5, 0.5, 0.5}
    self._消息回调 = nil
    self._draggable = false
    -- Sprint 2: 协议对齐
    self._clipChildren = true
    self._focusable = false
end

function love_scroll:置内容高度(v) self._内容高度 = v or 0 end
function love_scroll:取滚动位置() return self._滚动Y end
function love_scroll:置滚动位置(v)
    local maxScroll = math.max(0, self._内容高度 - self._height)
    self._滚动Y = math.max(0, math.min(maxScroll, v or 0))
end

function love_scroll:onWheelMoved(x, y)
    self:置滚动位置(self._滚动Y - y * 30)
end

function love_scroll:置消息回调(fn) self._消息回调 = fn end
function love_scroll:取名称() return self._标记 end

function love_scroll:显示(dt, px, py)
    if not self._visible then return end
    local ax, ay = self:取绝对坐标()

    love.graphics.setColor(self._背景颜色)
    love.graphics.rectangle("fill", ax, ay, self._width, self._height)

    love.graphics.setScissor(ax, ay, self._width, self._height)
    love.graphics.push()
    love.graphics.translate(0, -self._滚动Y)

    for _, child in ipairs(self._children) do
        if child.显示 then child:显示(dt, px, py) end
    end

    love.graphics.pop()
    love.graphics.setScissor()

    -- 滚动条
    if self._内容高度 > self._height then
        local ratio = self._滚动Y / math.max(1, self._内容高度 - self._height)
        local barH = math.max(20, self._height * self._height / self._内容高度)
        local barY = ay + ratio * (self._height - barH)
        love.graphics.setColor(self._滚动条颜色)
        love.graphics.rectangle("fill", ax + self._width - self._滚动条宽度, barY, self._滚动条宽度 - 2, barH, 3, 3)
    end

    love.graphics.setColor(1, 1, 1, 1)
end

local function new(...)
    local obj = setmetatable({}, love_scroll)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...) return new(...) end,
    __index = love_scroll,
})
