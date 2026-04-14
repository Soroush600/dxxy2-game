-- love_button_class.lua: LOVE2D 按钮控件
-- 行为兼容 Core/Game/ggeui/button_class.lua

local love_gui_control = require("script/gui/love_gui_control")
local bs = require("script/resources/backend_selector")

local love_button = {}
love_button.__index = love_button
setmetatable(love_button, {__index = love_gui_control})

function love_button:初始化(标记, x, y, w, h)
    love_gui_control.初始化(self, 0, 标记 or "", x or 0, y or 0, w or 100, h or 30)
    self._标记 = 标记 or ""
    self._px = x or 0
    self._py = y or 0
    self._选中 = false
    self._状态 = 0  -- 0:正常, 1:经过, 2:按下, -1:禁止
    self._类型 = '普通按钮'
    self._文字 = nil
    self._文字内容 = ""
    self._文字颜色 = {1, 1, 1, 1}
    self._正常颜色 = {0.3, 0.3, 0.3, 0.9}
    self._经过颜色 = {0.4, 0.4, 0.5, 0.9}
    self._按下颜色 = {0.2, 0.2, 0.3, 0.9}
    self._禁止颜色 = {0.2, 0.2, 0.2, 0.5}
    self._边框颜色 = {0.6, 0.6, 0.6, 0.8}
    self._纹理 = {}  -- 纹理表: 正常/按下/经过/禁止/选中正常/选中按下/选中经过/选中禁止
    self._消息回调 = nil
    self._声音 = nil
    self._font = nil
    self._draggable = false
    self._focusable = true

    -- Sprint 2: 按钮扩展协议
    self._doubleClickTime = 0.3
    self._lastClickTime = 0
    self._repeatPress = false
    self._repeatInterval = 0.1
    self._repeatTimer = 0
    self._textOffsetX = 0
    self._textOffsetY = 0
    self._hotkey = nil
    self._soundId = nil
end

-- 纹理设置（兼容GGE接口）
function love_button:置正常纹理(v) self._纹理.正常 = v end
function love_button:置按下纹理(v) self._纹理.按下 = v end
function love_button:置经过纹理(v) self._纹理.经过 = v end
function love_button:置禁止纹理(v) self._纹理.禁止 = v end
function love_button:置选中正常纹理(v) self._纹理.选中正常 = v end
function love_button:置选中按下纹理(v) self._纹理.选中按下 = v end
function love_button:置选中经过纹理(v) self._纹理.选中经过 = v end
function love_button:置选中禁止纹理(v) self._纹理.选中禁止 = v end

-- 状态
function love_button:置选中(v)
    self._选中 = (v == true)
end
function love_button:是否选中()
    return self._选中
end
function love_button:置禁止(v)
    self._enabled = not v
    self._状态 = v and -1 or 0
end
function love_button:是否禁止()
    return not self._enabled
end

-- 文字
function love_button:置文字(v)
    self._文字内容 = v or ""
end
function love_button:取文字()
    return self._文字内容
end
function love_button:置文字颜色(r, g, b, a)
    if type(r) == "table" then
        self._文字颜色 = r
    elseif type(r) == "number" and g == nil then
        -- ARGB int
        local ar = math.floor(r / 0x1000000) % 256
        local rr = math.floor(r / 0x10000) % 256
        local gg = math.floor(r / 0x100) % 256
        local bb = r % 256
        self._文字颜色 = {rr/255, gg/255, bb/255, ar/255}
    else
        self._文字颜色 = {r or 1, g or 1, b or 1, a or 1}
    end
end

-- 字体
function love_button:置字体(font)
    self._font = font
end

-- 消息回调
function love_button:置消息回调(fn) self._消息回调 = fn end
function love_button:发送消息(...)
    if self._消息回调 then
        self._消息回调(self, ...)
    end
end

-- 颜色设置
function love_button:置正常颜色(v) self._正常颜色 = v end
function love_button:置经过颜色(v) self._经过颜色 = v end
function love_button:置按下颜色(v) self._按下颜色 = v end

-- Sprint 2: 双击/快捷键/文字偏移/重复按下
function love_button:置双击间隔(v) self._doubleClickTime = v or 0.3 end
function love_button:置文字偏移(x, y) self._textOffsetX = x or 0; self._textOffsetY = y or 0 end
function love_button:置快捷键(key) self._hotkey = key end
function love_button:取快捷键() return self._hotkey end
function love_button:置音效(id) self._soundId = id end
function love_button:置重复按下(v, interval)
    self._repeatPress = (v ~= false)
    self._repeatInterval = interval or 0.1
end
function love_button:是否按下() return self._状态 == 2 end
function love_button:触发点击()
    if self._状态 ~= -1 then
        self:发送消息("选中事件", 0, 0)
        self:发送事件("单击")
    end
end

-- 兼容
function love_button:取名称() return self._标记 end
function love_button:置坐标(x, y) self._x = x or self._x; self._y = y or self._y end
function love_button:取坐标() return self._x, self._y end
function love_button:置宽高(w, h) self._width = w or self._width; self._height = h or self._height end
function love_button:取精灵() return nil end
function love_button:置纹理(v) self._纹理.正常 = v end
function love_button:检查点(x, y)
    if not self._visible or self._状态 == -1 then return false end
    local ax, ay = self:取绝对坐标()
    return x >= ax and x <= ax + self._width
       and y >= ay and y <= ay + self._height
end
function love_button:检查像素(x, y) return self:检查点(x, y) end

-- 鼠标事件处理
function love_button:onMouseEnter()
    if self._状态 ~= -1 and self._状态 ~= 2 then
        self._状态 = 1
        self._hovered = true
        self:发送消息("碰撞事件")
        self:发送事件("进入")
    end
end

function love_button:onMouseLeave()
    if self._状态 ~= -1 then
        self._状态 = 0
        self._hovered = false
        self:发送消息("取消碰撞")
        self:发送事件("离开")
    end
end

function love_button:onMousePressed(x, y, button)
    if self._状态 == -1 then return end
    if button == 1 then -- 左键
        self._状态 = 2
        self._pressed = true
        self._repeatTimer = 0
        if self._类型 == '复选按钮' then
            self._选中 = not self._选中
        elseif self._类型 == '单选按钮' then
            self._选中 = true
        end
        -- 双击检测
        local now = love.timer.getTime()
        if (now - self._lastClickTime) < self._doubleClickTime then
            self:发送消息("双击事件", x, y)
            self:发送事件("双击", x, y)
            self._lastClickTime = 0
        else
            self._lastClickTime = now
        end
        self:发送消息("选中事件", x, y)
        self:发送事件("单击", x, y)
        self:发送事件("按下", x, y)
    elseif button == 2 then -- 右键
        self:发送消息("右键按下", x, y)
        self:发送事件("右键", x, y)
    end
end

function love_button:onMouseReleased(x, y, button)
    if self._状态 == -1 then return end
    if button == 1 then
        self._状态 = self:检查点(x, y) and 1 or 0
        self._pressed = false
        self:发送消息("按钮弹起", x, y)
        self:发送事件("弹起", x, y)
    end
end

-- Sprint 2: 快捷键处理
function love_button:onKeyPressed(key)
    if self._hotkey and key == self._hotkey and self._状态 ~= -1 then
        self:触发点击()
    end
end

-- Sprint 2: 重复按下更新
function love_button:更新(dt)
    if self._repeatPress and self._pressed and self._状态 == 2 then
        self._repeatTimer = self._repeatTimer + dt
        if self._repeatTimer >= self._repeatInterval then
            self._repeatTimer = 0
            self:发送消息("选中事件", 0, 0)
            self:发送事件("单击")
        end
    end
end

-- 显示
function love_button:显示(dt, px, py)
    if not self._visible then return end
    local ax, ay = self:取绝对坐标()

    -- 选择纹理
    local tex = nil
    if self._选中 then
        if self._状态 == -1 then tex = self._纹理.选中禁止
        elseif self._状态 == 2 then tex = self._纹理.选中按下
        elseif self._状态 == 1 then tex = self._纹理.选中经过
        else tex = self._纹理.选中正常 end
    else
        if self._状态 == -1 then tex = self._纹理.禁止
        elseif self._状态 == 2 then tex = self._纹理.按下
        elseif self._状态 == 1 then tex = self._纹理.经过
        else tex = self._纹理.正常 end
    end

    -- 纹理渲染或纯色矩形
    if tex and tex.显示 then
        tex:置坐标(ax, ay)
        tex:显示()
    else
        local bgColor
        if self._状态 == -1 then bgColor = self._禁止颜色
        elseif self._状态 == 2 then bgColor = self._按下颜色
        elseif self._状态 == 1 then bgColor = self._经过颜色
        else bgColor = self._正常颜色 end

        love.graphics.setColor(bgColor)
        love.graphics.rectangle("fill", ax, ay, self._width, self._height, 3, 3)
        love.graphics.setColor(self._边框颜色)
        love.graphics.rectangle("line", ax, ay, self._width, self._height, 3, 3)
    end

    -- 文字
    if self._文字内容 and self._文字内容 ~= "" then
        local font = self._font or love.graphics.getFont()
        if font then
            love.graphics.setFont(font)
        end
        love.graphics.setColor(self._文字颜色)
        local tw = font and font:getWidth(self._文字内容) or 0
        local th = font and font:getHeight() or 14
        local tx = ax + (self._width - tw) / 2 + self._textOffsetX
        local ty = ay + (self._height - th) / 2 + self._textOffsetY
        love.graphics.print(self._文字内容, tx, ty)
    end

    love.graphics.setColor(1, 1, 1, 1)

    -- 子控件
    for _, child in ipairs(self._children) do
        child:显示(dt, px, py)
    end
end

-- 兼容属性
love_button.可视 = true
love_button.窗口时间 = 0

-- Constructor
local function new(标记, x, y, w, h)
    local obj = setmetatable({}, love_button)
    obj:初始化(标记, x, y, w, h)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_button,
})
