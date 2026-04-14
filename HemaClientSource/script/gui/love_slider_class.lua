-- love_slider_class.lua: LOVE2D 滑块控件
-- 行为兼容 Core/Game/ggeui/slider_class.lua

local love_gui_control = require("script/gui/love_gui_control")

local love_slider = {}
love_slider.__index = love_slider
setmetatable(love_slider, {__index = love_gui_control})

function love_slider:初始化(标记, x, y, 宽度, 高度)
    love_gui_control.初始化(self, 0, 标记 or "", x or 0, y or 0, 宽度 or 10, 高度 or 100)
    self._标记 = 标记 or ""
    self._px = x or 0
    self._py = y or 0
    self._类型 = '竖形滑块'
    self._位置 = 1
    self._最大值 = 100
    self._最小值 = 1
    self._滑块高度 = 20
    self._滑块宽度 = 0
    self._拖拽中 = false
    self._轨道颜色 = {0.3, 0.3, 0.3, 0.8}
    self._滑块颜色 = {0.6, 0.6, 0.6, 0.9}
    self._滑块经过颜色 = {0.7, 0.7, 0.8, 0.9}
    self._消息回调 = nil
    self._纹理 = {}
    self._draggable = false
    -- Sprint 2: 协议对齐
    self._focusable = true
    self._hovered = false
end

-- 位置
function love_slider:取位置() return self._位置 end
function love_slider:置位置(v)
    local old = self._位置
    self._位置 = math.max(self._最小值, math.min(self._最大值, v or self._最小值))
    if old ~= self._位置 then
        self:发送消息("位置改变", self._位置)
    end
end

-- 范围
function love_slider:置最大值(v) self._最大值 = v or 100 end
function love_slider:置最小值(v) self._最小值 = v or 1 end
function love_slider:取最大值() return self._最大值 end
function love_slider:取最小值() return self._最小值 end

-- 滑块尺寸
function love_slider:置滑块高度(v) self._滑块高度 = v or 20 end
function love_slider:置滑块宽度(v) self._滑块宽度 = v or 0 end

-- 纹理（兼容GGE）
function love_slider:置正常纹理(v) self._纹理.正常 = v end
function love_slider:置按下纹理(v) self._纹理.按下 = v end
function love_slider:置经过纹理(v) self._纹理.经过 = v end
function love_slider:置纹理(v) self._纹理.正常 = v end
function love_slider:取精灵() return nil end

-- 消息
function love_slider:置消息回调(fn) self._消息回调 = fn end
function love_slider:发送消息(...)
    if self._消息回调 then
        self._消息回调(self, ...)
    end
end

-- 兼容
function love_slider:取名称() return self._标记 end

-- 内部更新
function love_slider:_更新位置(x, y)
    local ax, ay = self:取绝对坐标()
    local range = self._最大值 - self._最小值
    if self._类型 == '竖形滑块' then
        local trackH = self._height - self._滑块高度
        local ratio = math.max(0, math.min(1, (y - ay - self._滑块高度 / 2) / trackH))
        self:置位置(math.floor(self._最小值 + ratio * range + 0.5))
    else
        local trackW = self._width - (self._滑块宽度 > 0 and self._滑块宽度 or self._滑块高度)
        local ratio = math.max(0, math.min(1, (x - ax - (self._滑块宽度 > 0 and self._滑块宽度 or self._滑块高度) / 2) / trackW))
        self:置位置(math.floor(self._最小值 + ratio * range + 0.5))
    end
end

-- 鼠标事件
function love_slider:onMouseEnter()
    self._hovered = true
end

function love_slider:onMouseLeave()
    self._hovered = false
end

function love_slider:onMousePressed(x, y, button)
    if button == 1 then
        self._拖拽中 = true
        self._pressed = true
        self:_更新位置(x, y)
    end
end

function love_slider:onMouseReleased(x, y, button)
    self._拖拽中 = false
    self._pressed = false
end

function love_slider:onWheelMoved(wx, wy)
    self:置位置(self._位置 - wy)
end

-- 更新
function love_slider:更新(dt)
    if self._拖拽中 then
        local mx, my = love.mouse.getPosition()
        self:_更新位置(mx, my)
    end
end

-- 显示
function love_slider:显示(dt, px, py)
    if not self._visible then return end
    local ax, ay = self:取绝对坐标()

    -- 轨道
    love.graphics.setColor(self._轨道颜色)
    love.graphics.rectangle("fill", ax, ay, self._width, self._height, 2, 2)

    -- 滑块位置计算
    local range = self._最大值 - self._最小值
    local ratio = range > 0 and (self._位置 - self._最小值) / range or 0

    if self._类型 == '竖形滑块' then
        local trackH = self._height - self._滑块高度
        local thumbY = ay + ratio * trackH
        love.graphics.setColor(self._拖拽中 and self._滑块经过颜色 or self._滑块颜色)
        love.graphics.rectangle("fill", ax, thumbY, self._width, self._滑块高度, 3, 3)
    else
        local thumbW = self._滑块宽度 > 0 and self._滑块宽度 or self._滑块高度
        local trackW = self._width - thumbW
        local thumbX = ax + ratio * trackW
        love.graphics.setColor(self._拖拽中 and self._滑块经过颜色 or self._滑块颜色)
        love.graphics.rectangle("fill", thumbX, ay, thumbW, self._height, 3, 3)
    end

    love.graphics.setColor(1, 1, 1, 1)
end

local function new(...)
    local obj = setmetatable({}, love_slider)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_slider,
})
