-- love_window_class.lua: LOVE2D 可拖拽窗口控件
-- 用于主场景窗口群（人物框、道具栏、技能栏等）

local love_gui_control = require("script/gui/love_gui_control")

local love_window = {}
love_window.__index = love_window
setmetatable(love_window, {__index = love_gui_control})

function love_window:初始化(标记, x, y, 宽度, 高度, 选项)
    选项 = 选项 or {}
    love_gui_control.初始化(self, 0, 标记 or "", x or 0, y or 0, 宽度 or 200, 高度 or 150)
    self._标记 = 标记 or ""
    self._标题 = 选项.标题 or 标记 or ""
    self._标题高度 = 选项.标题高度 or 24
    self._draggable = 选项.可拖拽 ~= false
    self._可关闭 = 选项.可关闭 or false
    self._固定 = 选项.固定 or false  -- 固定位置不可移动
    self._层次 = 选项.层次 or 0
    self._背景颜色 = {0.12, 0.12, 0.18, 0.92}
    self._标题背景 = {0.18, 0.18, 0.28, 1}
    self._标题文字颜色 = {0.9, 0.85, 0.7, 1}
    self._边框颜色 = {0.35, 0.35, 0.45, 0.7}
    self._内容控件 = {}
    self._消息回调 = nil
    self._更新回调 = nil
    self._显示回调 = nil
    self._子控件 = {}  -- 兼容GGE child system
    self._纹理 = nil

    -- 兼容GGE窗口属性
    self._字体大小 = 12
    self._精灵 = nil

    -- Sprint 2: 窗口协议增强
    self._modal = 选项.模态 or false
    self._active = false
    self._closable = self._可关闭
    self._关闭按钮宽 = 20
    self._zIndex = self._层次
    self._focusable = true
    self._clipChildren = true
end

-- 标题
function love_window:置标题(v) self._标题 = v or "" end
function love_window:取标题() return self._标题 end

-- 控件管理
function love_window:添加控件(名称, 控件)
    if 控件 then
        控件._parent = self
        控件._name = 名称
        self._子控件[名称] = 控件
        self._内容控件[#self._内容控件 + 1] = 控件
    end
end

function love_window:取子控件(名称)
    return self._子控件[名称]
end

function love_window:取子控件列表()
    return self._子控件
end

function love_window:移除控件(名称)
    if self._子控件[名称] then
        local ctrl = self._子控件[名称]
        ctrl._parent = nil
        self._子控件[名称] = nil
        for i = #self._内容控件, 1, -1 do
            if self._内容控件[i] == ctrl then
                table.remove(self._内容控件, i)
                break
            end
        end
    end
end

-- 兼容GGE创建接口
function love_window:创建按钮(名称, x, y, w, h)
    local btn = require("script/gui/love_button_class")(名称, x, y + self._标题高度, w, h)
    self:添加控件(名称, btn)
    return btn
end

function love_window:创建列表(名称, x, y, w, h)
    local list = require("script/gui/love_list_class")(名称, x, y + self._标题高度, w, h)
    self:添加控件(名称, list)
    return list
end

function love_window:创建进度(名称, x, y, w, h)
    local prog = require("script/gui/love_progress_class")(名称, x, y + self._标题高度, w, h)
    self:添加控件(名称, prog)
    return prog
end

function love_window:创建竖形滑块(名称, x, y, w, h)
    local slider = require("script/gui/love_slider_class")(名称, x, y + self._标题高度, w, h)
    slider._类型 = '竖形滑块'
    self:添加控件(名称, slider)
    return slider
end

function love_window:创建横形滑块(名称, x, y, w, h)
    local slider = require("script/gui/love_slider_class")(名称, x, y + self._标题高度, w, h)
    slider._类型 = '横形滑块'
    self:添加控件(名称, slider)
    return slider
end

-- 纹理
function love_window:置纹理(v) self._纹理 = v end
function love_window:取精灵() return self._精灵 end

-- 消息
function love_window:置消息回调(fn) self._消息回调 = fn end
function love_window:置更新回调(fn) self._更新回调 = fn end
function love_window:置显示回调(fn) self._显示回调 = fn end
function love_window:发送消息(...)
    if self._消息回调 then self._消息回调(self, ...) end
end

-- 兼容
function love_window:取名称() return self._标记 end
function love_window:置层次(v) self._层次 = v or 0 end
function love_window:取层次() return self._层次 end

-- 显示/隐藏
function love_window:显示窗口() self._visible = true end
function love_window:隐藏窗口() self._visible = false end
function love_window:切换可见()
    self._visible = not self._visible
end

-- Sprint 2: 窗口协议
function love_window:打开()
    self._visible = true
    self:发送消息("窗口打开")
    self:发送事件("打开")
end

function love_window:关闭()
    self._visible = false
    self:发送消息("窗口关闭")
    self:发送事件("关闭")
end

function love_window:置活动(v) self._active = v end
function love_window:是否活动() return self._active end
function love_window:是否模态() return self._modal end
function love_window:置模态(v) self._modal = v end

function love_window:取标题栏区域()
    local ax, ay = self:取绝对坐标()
    return ax, ay, self._width, self._标题高度
end

function love_window:取内容区域()
    local ax, ay = self:取绝对坐标()
    return ax, ay + self._标题高度, self._width, self._height - self._标题高度
end

function love_window:在标题栏(x, y)
    local ax, ay = self:取绝对坐标()
    return x >= ax and x <= ax + self._width and y >= ay and y <= ay + self._标题高度
end

function love_window:在关闭按钮(x, y)
    if not self._closable then return false end
    local ax, ay = self:取绝对坐标()
    local bx = ax + self._width - self._关闭按钮宽 - 4
    local by = ay + 2
    return x >= bx and x <= bx + self._关闭按钮宽 and y >= by and y <= by + self._标题高度 - 4
end

-- 检查点
function love_window:检查点(x, y)
    if not self._visible then return false end
    local ax, ay = self:取绝对坐标()
    return x >= ax and x <= ax + self._width
       and y >= ay and y <= ay + self._height
end

-- 鼠标事件
function love_window:onMousePressed(x, y, button)
    -- 关闭按钮检测
    if button == 1 and self:在关闭按钮(x, y) then
        self:关闭()
        return
    end
    for i = #self._内容控件, 1, -1 do
        local ctrl = self._内容控件[i]
        if ctrl.检查点 and ctrl:检查点(x, y) then
            if ctrl.onMousePressed then ctrl:onMousePressed(x, y, button) end
            return
        end
    end
end

-- 更新
function love_window:更新(dt)
    if not self._visible then return end
    if self._更新回调 then self._更新回调(self, dt) end
    for _, ctrl in ipairs(self._内容控件) do
        if ctrl.更新 then ctrl:更新(dt) end
    end
end

-- 显示
function love_window:显示(dt, px, py)
    if not self._visible then return end
    local ax, ay = self:取绝对坐标()

    -- 纹理或纯色背景
    if self._纹理 and self._纹理.显示 then
        self._纹理:置坐标(ax, ay)
        self._纹理:显示()
    else
        -- 窗口背景
        love.graphics.setColor(self._背景颜色)
        love.graphics.rectangle("fill", ax, ay, self._width, self._height, 3, 3)

        -- 标题栏
        if self._标题 and self._标题 ~= "" then
            love.graphics.setColor(self._标题背景)
            love.graphics.rectangle("fill", ax, ay, self._width, self._标题高度, 3, 3)
            love.graphics.rectangle("fill", ax, ay + 3, self._width, self._标题高度 - 3)

            love.graphics.setColor(self._标题文字颜色)
            local font = love.graphics.getFont()
            love.graphics.print(self._标题, ax + 6, ay + (self._标题高度 - font:getHeight()) / 2)
        end

        -- 边框
        local borderColor = self._active and {0.5, 0.45, 0.3, 0.9} or self._边框颜色
        love.graphics.setColor(borderColor)
        love.graphics.rectangle("line", ax, ay, self._width, self._height, 3, 3)

        -- 关闭按钮
        if self._closable and self._标题 and self._标题 ~= "" then
            local bx = ax + self._width - self._关闭按钮宽 - 4
            local by = ay + 2
            local bh = self._标题高度 - 4
            love.graphics.setColor(0.8, 0.3, 0.3, 0.8)
            love.graphics.rectangle("fill", bx, by, self._关闭按钮宽, bh, 2, 2)
            love.graphics.setColor(1, 1, 1, 1)
            local cx, cy = bx + self._关闭按钮宽 / 2, by + bh / 2
            love.graphics.line(cx - 4, cy - 4, cx + 4, cy + 4)
            love.graphics.line(cx + 4, cy - 4, cx - 4, cy + 4)
        end
    end

    love.graphics.setColor(1, 1, 1, 1)

    -- 自定义显示回调
    if self._显示回调 then self._显示回调(self, dt) end

    -- 内容控件
    for _, ctrl in ipairs(self._内容控件) do
        if ctrl.显示 then ctrl:显示(dt, px, py) end
    end
end

-- 兼容属性
love_window.可视 = true
love_window.窗口时间 = 0

local function new(...)
    local obj = setmetatable({}, love_window)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_window,
})
