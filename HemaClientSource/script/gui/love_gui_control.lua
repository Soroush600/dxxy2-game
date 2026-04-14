-- love_gui_control.lua: LOVE2D GUI 控件基类
-- Sprint 2: 统一控件协议, 所有控件继承此基类

local love_gui_control = {}
love_gui_control.__index = love_gui_control

function love_gui_control:初始化(id, name, x, y, w, h)
    self._id = id or 0
    self._name = name or ""
    self._x = x or 0
    self._y = y or 0
    self._width = w or 0
    self._height = h or 0
    self._visible = true
    self._enabled = true
    self._parent = nil
    self._children = {}
    self._tooltip = nil
    self._bgColor = nil
    self._borderColor = nil
    self._userData = nil
    self._窗口时间 = 0

    -- Sprint 2: 控件协议扩展
    self._zIndex = 0
    self._focusable = false
    self._hovered = false
    self._focused = false
    self._pressed = false
    self._captureMouse = false
    self._clipChildren = false
    self._modal = false
    self._draggable = false
    self._eventHandlers = {}
end

-- ID
function love_gui_control:置ID(v) self._id = v end
function love_gui_control:取ID() return self._id end
love_gui_control.ID = 0  -- 属性别名

-- 名称
function love_gui_control:置名称(v) self._name = v end
function love_gui_control:取名称() return self._name end

-- 坐标
function love_gui_control:置坐标(x, y)
    self._x = x or self._x
    self._y = y or self._y
end
function love_gui_control:取坐标()
    return self._x, self._y
end

-- 宽高
function love_gui_control:置宽度(v) self._width = v or 0 end
function love_gui_control:取宽度() return self._width end
function love_gui_control:置高度(v) self._height = v or 0 end
function love_gui_control:取高度() return self._height end

-- 可见
function love_gui_control:置可见(v) self._visible = (v ~= false) end
function love_gui_control:是否可见() return self._visible end

-- 禁止
function love_gui_control:置禁止(v) self._enabled = not v end
function love_gui_control:是否禁止() return not self._enabled end

-- 层级
function love_gui_control:置层级(v) self._zIndex = v or 0 end
function love_gui_control:取层级() return self._zIndex end

-- 焦点
function love_gui_control:置可聚焦(v) self._focusable = (v ~= false) end
function love_gui_control:是否可聚焦() return self._focusable end
function love_gui_control:获得焦点()
    self._focused = true
end
function love_gui_control:失去焦点()
    self._focused = false
end
function love_gui_control:是否聚焦() return self._focused end

-- Hover
function love_gui_control:鼠标进入()
    self._hovered = true
end
function love_gui_control:鼠标离开()
    self._hovered = false
end
function love_gui_control:是否经过() return self._hovered end

-- 裁剪
function love_gui_control:置裁剪(v) self._clipChildren = (v ~= false) end
function love_gui_control:是否裁剪() return self._clipChildren end

-- 用户数据
function love_gui_control:置用户数据(v) self._userData = v end
function love_gui_control:取用户数据() return self._userData end

-- 事件绑定
function love_gui_control:绑定事件(name, handler)
    if not self._eventHandlers then self._eventHandlers = {} end
    if not self._eventHandlers[name] then
        self._eventHandlers[name] = {}
    end
    self._eventHandlers[name][#self._eventHandlers[name] + 1] = handler
end

function love_gui_control:发送事件(name, ...)
    if self._eventHandlers and self._eventHandlers[name] then
        for _, handler in ipairs(self._eventHandlers[name]) do
            handler(self, ...)
        end
    end
end

-- 子控件
function love_gui_control:添加子控件(child)
    if child then
        child._parent = self
        self._children[#self._children + 1] = child
    end
end

function love_gui_control:移除子控件(child)
    for i = #self._children, 1, -1 do
        if self._children[i] == child then
            child._parent = nil
            table.remove(self._children, i)
            break
        end
    end
end

-- Sprint 2: 按z-index排序的子控件遍历
function love_gui_control:取排序子控件()
    local sorted = {}
    for i, c in ipairs(self._children) do
        sorted[i] = c
    end
    table.sort(sorted, function(a, b)
        return (a._zIndex or 0) < (b._zIndex or 0)
    end)
    return sorted
end

-- 命中测试
function love_gui_control:检查点(x, y)
    if not self._visible then return false end
    local ax, ay = self:取绝对坐标()
    return x >= ax and x <= ax + self._width
       and y >= ay and y <= ay + self._height
end

function love_gui_control:取绝对坐标()
    local x, y = self._x, self._y
    if self._parent then
        local px, py = self._parent:取绝对坐标()
        x = x + px
        y = y + py
    end
    return x, y
end

-- 提示
function love_gui_control:置提示(v) self._tooltip = v end
function love_gui_control:取提示() return self._tooltip end

-- Sprint 2: 统一事件接口 (子类可 override)
function love_gui_control:onMouseEnter() self:鼠标进入() end
function love_gui_control:onMouseLeave() self:鼠标离开() end
function love_gui_control:onMousePressed(x, y, button) end
function love_gui_control:onMouseReleased(x, y, button) end
function love_gui_control:onMouseMoved(x, y, dx, dy) end
function love_gui_control:onWheelMoved(x, y) end
function love_gui_control:onKeyPressed(key) end
function love_gui_control:onTextInput(text) end

-- 更新
function love_gui_control:更新(dt)
    if not self._visible then return end
    for _, child in ipairs(self._children) do
        if child.更新 then child:更新(dt) end
    end
end

-- 显示
function love_gui_control:显示(dt, x, y)
    if not self._visible then return end
    local ax, ay = self:取绝对坐标()

    -- 裁剪子控件
    if self._clipChildren then
        love.graphics.setScissor(ax, ay, self._width, self._height)
    end

    -- 背景
    if self._bgColor then
        love.graphics.setColor(self._bgColor)
        love.graphics.rectangle("fill", ax, ay, self._width, self._height)
    end

    -- 边框
    if self._borderColor then
        love.graphics.setColor(self._borderColor)
        love.graphics.rectangle("line", ax, ay, self._width, self._height)
    end

    love.graphics.setColor(1, 1, 1, 1)

    -- 子控件
    for _, child in ipairs(self._children) do
        if child.显示 then child:显示(dt, x, y) end
    end

    if self._clipChildren then
        love.graphics.setScissor()
    end
end

-- 兼容桩
function love_gui_control:取指针() return nil end
function love_gui_control:置指针(p) end
function love_gui_control:置背景颜色(v) self._bgColor = v end
function love_gui_control:置边框颜色(v) self._borderColor = v end

-- 属性兼容
love_gui_control.可视 = true
love_gui_control.窗口时间 = 0

-- Constructor
local function new(...)
    local obj = setmetatable({}, love_gui_control)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_gui_control,
})
