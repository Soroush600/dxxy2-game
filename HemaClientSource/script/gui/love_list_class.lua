-- love_list_class.lua: LOVE2D 列表控件
-- 行为兼容 Core/Game/ggeui/list_class.lua

local love_gui_control = require("script/gui/love_gui_control")

local love_list = {}
love_list.__index = love_list
setmetatable(love_list, {__index = love_gui_control})

function love_list:初始化(标记, x, y, 宽度, 高度)
    love_gui_control.初始化(self, 0, 标记 or "", x or 0, y or 0, 宽度 or 200, 高度 or 200)
    self._标记 = 标记 or ""
    self._px = x or 0
    self._py = y or 0
    self._内容 = {}
    self._选中行 = 0
    self._焦点行 = 0
    self._行距 = 1
    self._字体大小 = 14
    self._行高度 = self._字体大小 + self._行距
    self._可显示数 = math.floor(self._height / self._行高度)
    self._起始显示 = 1
    self._选中颜色 = {0.3, 0.3, 0.6, 0.8}
    self._焦点颜色 = {0.2, 0.4, 0.2, 0.6}
    self._文字颜色 = {1, 1, 1, 1}
    self._背景颜色 = {0.1, 0.1, 0.1, 0.8}
    self._边框颜色 = {0.5, 0.5, 0.5, 0.6}
    self._消息回调 = nil
    self._font = nil
    self._draggable = false
    -- Sprint 2: 增强字段
    self._hoverRow = 0
    self._lastClickTime = 0
    self._doubleClickTime = 0.3
    self._focusable = true
    self._scrollBarWidth = 6
    self._scrollDragging = false
    self._scrollDragStartY = 0
    self._scrollDragStartOffset = 0
end

-- 内容操作
function love_list:添加(内容, 颜色, 附加)
    local color = self._文字颜色
    if type(颜色) == "number" then
        local a = math.floor(颜色 / 0x1000000) % 256
        local r = math.floor(颜色 / 0x10000) % 256
        local g = math.floor(颜色 / 0x100) % 256
        local b = 颜色 % 256
        color = {r/255, g/255, b/255, a > 0 and a/255 or 1}
    elseif type(颜色) == "table" then
        color = 颜色
    end
    self._内容[#self._内容 + 1] = {
        内容 = tostring(内容 or ""),
        颜色 = color,
        附加 = 附加,
        x = 0, y = 0,
    }
    self._可显示数 = math.floor(self._height / self._行高度)
end

function love_list:插入(位置, 内容, 颜色, 附加)
    local color = self._文字颜色
    if type(颜色) == "number" then
        local a = math.floor(颜色 / 0x1000000) % 256
        local r = math.floor(颜色 / 0x10000) % 256
        local g = math.floor(颜色 / 0x100) % 256
        local b = 颜色 % 256
        color = {r/255, g/255, b/255, a > 0 and a/255 or 1}
    elseif type(颜色) == "table" then
        color = 颜色
    end
    table.insert(self._内容, 位置, {
        内容 = tostring(内容 or ""),
        颜色 = color,
        附加 = 附加,
        x = 0, y = 0,
    })
end

function love_list:删除(i)
    if i >= 1 and i <= #self._内容 then
        table.remove(self._内容, i)
        if self._选中行 > #self._内容 then
            self._选中行 = #self._内容
        end
    end
end

function love_list:取内容(i)
    if self._内容[i] then return self._内容[i].内容 end
    return nil
end

function love_list:取附加(i)
    if self._内容[i] then return self._内容[i].附加 end
    return nil
end

function love_list:取行数()
    return #self._内容
end

function love_list:清空()
    self._内容 = {}
    self._选中行 = 0
    self._焦点行 = 0
    self._起始显示 = 1
end

-- 样式
function love_list:置行距(v) self._行距 = v or 1; self._行高度 = self._字体大小 + self._行距 end
function love_list:置颜色(i, 颜色)
    if self._内容[i] then
        if type(颜色) == "number" then
            local a = math.floor(颜色 / 0x1000000) % 256
            local r = math.floor(颜色 / 0x10000) % 256
            local g = math.floor(颜色 / 0x100) % 256
            local b = 颜色 % 256
            self._内容[i].颜色 = {r/255, g/255, b/255, a > 0 and a/255 or 1}
        else
            self._内容[i].颜色 = 颜色
        end
    end
end
function love_list:置文字(v) self._文字 = v end
function love_list:置偏移(i, x, y)
    if self._内容[i] then
        self._内容[i].x = x or 0
        self._内容[i].y = y or 0
    end
end
function love_list:置选中精灵(v) end -- 兼容stub
function love_list:置焦点精灵(v) end -- 兼容stub

-- 选择与滚动
function love_list:取选中行() return self._选中行 end
function love_list:取焦点行() return self._焦点行 end
function love_list:置选中行(i) self._选中行 = i or 0 end
function love_list:滚动百分比(v)
    if #self._内容 <= self._可显示数 then
        self._起始显示 = 1
        return
    end
    local max = #self._内容 - self._可显示数 + 1
    self._起始显示 = math.max(1, math.floor((v or 0) * max + 0.5))
end

-- 消息
function love_list:置消息回调(fn) self._消息回调 = fn end
function love_list:发送消息(...)
    if self._消息回调 then
        self._消息回调(self, ...)
    end
end

-- 兼容
function love_list:取名称() return self._标记 end
function love_list:置字体(font) self._font = font end

-- 鼠标事件
function love_list:_行从坐标(x, y)
    local ax, ay = self:取绝对坐标()
    local ry = y - ay
    if ry < 0 or ry >= self._height then return 0 end
    local row = math.floor(ry / self._行高度) + self._起始显示
    if row > #self._内容 then return 0 end
    return row
end

function love_list:onMousePressed(x, y, button)
    local row = self:_行从坐标(x, y)
    if row > 0 then
        self._选中行 = row
        if button == 1 then
            -- 双击检测
            local now = love.timer.getTime()
            if (now - self._lastClickTime) < self._doubleClickTime then
                self:发送消息("双击事件", row)
                self:发送事件("双击", row)
                self._lastClickTime = 0
            else
                self._lastClickTime = now
            end
            self:发送消息("选中事件", row)
            self:发送事件("选中", row)
        elseif button == 2 then
            self:发送消息("右键按下", row)
            self:发送事件("右键", row)
        end
    end
end

function love_list:onMouseEnter()
    self._hovered = true
    self:发送消息("碰撞事件")
    self:发送事件("进入")
end

function love_list:onMouseLeave()
    self._hovered = false
    self._hoverRow = 0
    self._焦点行 = 0
    self:发送消息("取消碰撞")
    self:发送事件("离开")
end

function love_list:onMouseMoved(x, y)
    local row = self:_行从坐标(x, y)
    if row ~= self._hoverRow then
        self._hoverRow = row
        self._焦点行 = row
    end
end

function love_list:onWheelMoved(x, y)
    if y > 0 then
        self._起始显示 = math.max(1, self._起始显示 - 3)
    elseif y < 0 then
        local max = math.max(1, #self._内容 - self._可显示数 + 1)
        self._起始显示 = math.min(max, self._起始显示 + 3)
    end
end

-- 显示
function love_list:显示(dt, px, py)
    if not self._visible then return end
    local ax, ay = self:取绝对坐标()
    local font = self._font or love.graphics.getFont()

    -- 背景
    love.graphics.setColor(self._背景颜色)
    love.graphics.rectangle("fill", ax, ay, self._width, self._height)
    love.graphics.setColor(self._边框颜色)
    love.graphics.rectangle("line", ax, ay, self._width, self._height)

    -- 设置裁剪区域
    love.graphics.setScissor(ax, ay, self._width, self._height)

    if font then love.graphics.setFont(font) end
    self._行高度 = (font and font:getHeight() or self._字体大小) + self._行距
    self._可显示数 = math.floor(self._height / self._行高度)

    local endIdx = math.min(self._起始显示 + self._可显示数 - 1, #self._内容)
    for i = self._起始显示, endIdx do
        local row = self._内容[i]
        local ry = ay + (i - self._起始显示) * self._行高度

        -- 选中高亮
        if i == self._选中行 then
            love.graphics.setColor(self._选中颜色)
            love.graphics.rectangle("fill", ax, ry, self._width, self._行高度)
        elseif i == self._焦点行 then
            love.graphics.setColor(self._焦点颜色)
            love.graphics.rectangle("fill", ax, ry, self._width, self._行高度)
        end

        -- 文字
        love.graphics.setColor(row.颜色 or self._文字颜色)
        love.graphics.print(row.内容, ax + 4 + (row.x or 0), ry + (row.y or 0))
    end

    love.graphics.setScissor()
    love.graphics.setColor(1, 1, 1, 1)

    -- 滚动条指示
    if #self._内容 > self._可显示数 then
        local scrollRatio = (self._起始显示 - 1) / math.max(1, #self._内容 - self._可显示数)
        local barH = math.max(20, self._height * self._可显示数 / #self._内容)
        local barY = ay + scrollRatio * (self._height - barH)
        love.graphics.setColor(0.5, 0.5, 0.5, 0.5)
        love.graphics.rectangle("fill", ax + self._width - 6, barY, 4, barH, 2, 2)
        love.graphics.setColor(1, 1, 1, 1)
    end
end

-- 兼容属性
love_list.可视 = true
love_list.窗口时间 = 0

local function new(...)
    local obj = setmetatable({}, love_list)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_list,
})
