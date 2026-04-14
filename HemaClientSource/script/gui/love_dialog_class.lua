-- love_dialog_class.lua: LOVE2D 对话框/弹窗控件
-- 支持模态遮罩、标题栏、关闭按钮、内容区域

local love_gui_control = require("script/gui/love_gui_control")
local love_button = require("script/gui/love_button_class")

local love_dialog = {}
love_dialog.__index = love_dialog
setmetatable(love_dialog, {__index = love_gui_control})

function love_dialog:初始化(标记, x, y, 宽度, 高度, 选项)
    选项 = 选项 or {}
    love_gui_control.初始化(self, 0, 标记 or "", x or 100, y or 100, 宽度 or 400, 高度 or 300)
    self._标记 = 标记 or ""
    self._标题 = 选项.标题 or ""
    self._标题高度 = 28
    self._模态 = 选项.模态 ~= false  -- 默认模态
    self._可关闭 = 选项.可关闭 ~= false
    self._draggable = 选项.可拖拽 ~= false  -- 默认可拖拽
    self._背景颜色 = {0.15, 0.15, 0.2, 0.95}
    self._标题背景 = {0.2, 0.2, 0.35, 1}
    self._标题文字颜色 = {1, 1, 1, 1}
    self._边框颜色 = {0.4, 0.4, 0.5, 0.8}
    self._遮罩颜色 = {0, 0, 0, 0.5}
    self._内容控件 = {}
    self._消息回调 = nil
    self._关闭回调 = nil
    self._按钮列表 = {}

    -- Sprint 2: 协议对齐
    self._modal = self._模态
    self._focusable = true
    self._clipChildren = true
    self._zIndex = 1000  -- 对话框高层级

    -- 关闭按钮
    if self._可关闭 then
        self._关闭按钮 = love_button("close", self._width - 26, 2, 24, 24)
        self._关闭按钮:置文字("×")
        self._关闭按钮:置正常颜色({0.5, 0.2, 0.2, 0.8})
        self._关闭按钮:置经过颜色({0.7, 0.3, 0.3, 0.9})
        self._关闭按钮:置消息回调(function(_, msg)
            if msg == "选中事件" then
                self:关闭()
            end
        end)
        self._关闭按钮._parent = self
    end
end

-- 标题
function love_dialog:置标题(v) self._标题 = v or "" end
function love_dialog:取标题() return self._标题 end

-- 内容
function love_dialog:添加控件(控件)
    if 控件 then
        控件._parent = self
        -- 内容区域偏移
        控件._y = 控件._y + self._标题高度
        self._内容控件[#self._内容控件 + 1] = 控件
    end
end

function love_dialog:取控件(名称)
    for _, ctrl in ipairs(self._内容控件) do
        if ctrl._name == 名称 or ctrl._标记 == 名称 then
            return ctrl
        end
    end
    return nil
end

-- 底部按钮
function love_dialog:添加按钮(文字, 回调, 宽度)
    local btnW = 宽度 or 80
    local btnH = 28
    local btnCount = #self._按钮列表
    local spacing = 10
    local totalW = (btnCount + 1) * (btnW + spacing) - spacing
    local startX = (self._width - totalW) / 2

    -- 重新计算所有按钮位置
    for i, btn in ipairs(self._按钮列表) do
        btn._x = startX + (i - 1) * (btnW + spacing)
    end

    local btn = love_button(文字, startX + btnCount * (btnW + spacing), self._height - btnH - 10, btnW, btnH)
    btn:置文字(文字)
    btn._parent = self
    btn:置消息回调(function(_, msg)
        if msg == "选中事件" and 回调 then
            回调(self)
        end
    end)
    self._按钮列表[#self._按钮列表 + 1] = btn
end

-- 关闭
function love_dialog:关闭()
    self._visible = false
    if self._关闭回调 then
        self._关闭回调(self)
    end
    self:发送消息("关闭事件")
    self:发送事件("关闭")
end

function love_dialog:打开()
    self._visible = true
    self:发送消息("打开事件")
    self:发送事件("打开")
end

function love_dialog:显示对话框()
    self._visible = true
end

-- 消息
function love_dialog:置消息回调(fn) self._消息回调 = fn end
function love_dialog:置关闭回调(fn) self._关闭回调 = fn end
function love_dialog:发送消息(...)
    if self._消息回调 then self._消息回调(self, ...) end
end

-- 兼容
function love_dialog:取名称() return self._标记 end

-- 检查点 (包含标题栏)
function love_dialog:检查点(x, y)
    if not self._visible then return false end
    local ax, ay = self:取绝对坐标()
    return x >= ax and x <= ax + self._width
       and y >= ay and y <= ay + self._height
end

-- 鼠标事件
function love_dialog:onMousePressed(x, y, button)
    -- 检查关闭按钮
    if self._关闭按钮 and self._关闭按钮:检查点(x, y) then
        self._关闭按钮:onMousePressed(x, y, button)
        return
    end
    -- 检查底部按钮
    for _, btn in ipairs(self._按钮列表) do
        if btn:检查点(x, y) then
            btn:onMousePressed(x, y, button)
            return
        end
    end
    -- 检查内容控件
    for i = #self._内容控件, 1, -1 do
        local ctrl = self._内容控件[i]
        if ctrl.检查点 and ctrl:检查点(x, y) then
            if ctrl.onMousePressed then ctrl:onMousePressed(x, y, button) end
            return
        end
    end
end

-- 显示
function love_dialog:显示(dt, px, py)
    if not self._visible then return end
    local ax, ay = self:取绝对坐标()

    -- 模态遮罩
    if self._模态 then
        love.graphics.setColor(self._遮罩颜色)
        love.graphics.rectangle("fill", 0, 0, love.graphics.getWidth(), love.graphics.getHeight())
    end

    -- 窗口背景
    love.graphics.setColor(self._背景颜色)
    love.graphics.rectangle("fill", ax, ay, self._width, self._height, 4, 4)

    -- 标题栏
    love.graphics.setColor(self._标题背景)
    love.graphics.rectangle("fill", ax, ay, self._width, self._标题高度, 4, 4)
    love.graphics.rectangle("fill", ax, ay + 4, self._width, self._标题高度 - 4)

    -- 标题文字
    love.graphics.setColor(self._标题文字颜色)
    local font = love.graphics.getFont()
    love.graphics.print(self._标题, ax + 8, ay + (self._标题高度 - font:getHeight()) / 2)

    -- 边框
    love.graphics.setColor(self._边框颜色)
    love.graphics.rectangle("line", ax, ay, self._width, self._height, 4, 4)

    love.graphics.setColor(1, 1, 1, 1)

    -- 关闭按钮
    if self._关闭按钮 then
        self._关闭按钮:显示(dt, px, py)
    end

    -- 内容控件
    for _, ctrl in ipairs(self._内容控件) do
        if ctrl.显示 then ctrl:显示(dt, px, py) end
    end

    -- 底部按钮
    for _, btn in ipairs(self._按钮列表) do
        btn:显示(dt, px, py)
    end
end

local function new(...)
    local obj = setmetatable({}, love_dialog)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_dialog,
})
