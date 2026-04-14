-- love_bounding_box.lua: LOVE2D 包围盒兼容实现
-- 替代 gge_bounding_box 的矩形碰撞检测

local love_bb = {}
love_bb.__index = love_bb

function love_bb:初始化(x, y, w, h)
    self._x = x or 0
    self._y = y or 0
    self._w = w or 0
    self._h = h or 0
    self.x = self._x
    self.y = self._y
    self.w = self._w
    self.h = self._h
    self.x2 = self._x + self._w
    self.y2 = self._y + self._h
    self._color = {1, 0, 0, 0.5}
end

function love_bb:置坐标(x, y)
    self._x = x or self._x
    self._y = y or self._y
    self.x = self._x
    self.y = self._y
    self.x2 = self._x + self._w
    self.y2 = self._y + self._h
    return self
end

function love_bb:置区域(x, y, w, h)
    self._x = x or self._x
    self._y = y or self._y
    self._w = w or self._w
    self._h = h or self._h
    self.x = self._x
    self.y = self._y
    self.w = self._w
    self.h = self._h
    self.x2 = self._x + self._w
    self.y2 = self._y + self._h
    return self
end

function love_bb:置宽高(w, h)
    self._w = w or self._w
    self._h = h or self._h
    self.w = self._w
    self.h = self._h
    self.x2 = self._x + self._w
    self.y2 = self._y + self._h
    return self
end

function love_bb:置中心(cx, cy)
    cx = cx or 0
    cy = cy or 0
    self._x = self._x - cx
    self._y = self._y - cy
    self.x = self._x
    self.y = self._y
    self.x2 = self._x + self._w
    self.y2 = self._y + self._h
    return self
end

function love_bb:取坐标()
    return self._x, self._y
end

function love_bb:取宽高()
    return self._w, self._h
end

function love_bb:取宽度()
    return self._w
end

function love_bb:取高度()
    return self._h
end

function love_bb:是否碰撞(mx, my)
    if not mx or not my then return false end
    return mx >= self._x and mx <= self._x + self._w
       and my >= self._y and my <= self._y + self._h
end

function love_bb:检查点(x, y)
    return self:是否碰撞(x, y)
end

function love_bb:是否碰撞2(other)
    if not other then return false end
    local ox, oy = other._x or 0, other._y or 0
    local ow, oh = other._w or 0, other._h or 0
    return not (self._x + self._w < ox or ox + ow < self._x
             or self._y + self._h < oy or oy + oh < self._y)
end

function love_bb:显示(x, y)
    local dx = (x or 0) + self._x
    local dy = (y or 0) + self._y
    love.graphics.setColor(self._color)
    love.graphics.rectangle("line", dx, dy, self._w, self._h)
    love.graphics.setColor(1, 1, 1, 1)
    return self
end

-- Constructor
local function new(x, y, w, h)
    local obj = setmetatable({}, love_bb)
    obj:初始化(x, y, w, h)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
})
