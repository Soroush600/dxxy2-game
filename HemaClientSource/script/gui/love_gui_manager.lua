-- love_gui_manager.lua: LOVE2D GUI 管理器
-- Sprint 2: 统一事件分发、窗口栈、焦点、模态协议

local love_gui_manager = {}

local love_gui_control = require("script/gui/love_gui_control")

function love_gui_manager:初始化()
    if not self._root then
        self._root = love_gui_control(0, "root", 0, 0, 1024, 720)
        self._focus = nil
        self._tooltip = nil
        self._tooltipDelay = 0.5
        self._modals = {}
        self._hover = nil
        self._dragTarget = nil
        self._dragOffX = 0
        self._dragOffY = 0

        -- Sprint 2: 窗口栈与事件捕获
        self._windows = {}          -- 窗口栈 (top = last)
        self._activeWindow = nil    -- 当前活动窗口
        self._pressedControl = nil  -- 按下时记录的控件
        self._captureControl = nil  -- 鼠标捕获控件
    end
    return self
end

----------------------------------------------------------------
-- 控件管理
----------------------------------------------------------------
function love_gui_manager:置主控件(控件)
    self._root = 控件
end

function love_gui_manager:取主控件()
    return self._root
end

----------------------------------------------------------------
-- 焦点管理 (统一由 manager 管理, 控件不自行切换)
----------------------------------------------------------------
function love_gui_manager:_changeFocus(控件)
    if self._focus == 控件 then return end
    if self._focus and self._focus.失去焦点 then
        self._focus:失去焦点()
    end
    self._focus = 控件
    if 控件 and 控件.获得焦点 then
        控件:获得焦点()
    end
end

function love_gui_manager:置焦点控件(控件)
    self:_changeFocus(控件)
end

function love_gui_manager:取焦点控件()
    return self._focus
end

----------------------------------------------------------------
-- 提示
----------------------------------------------------------------
function love_gui_manager:置提示控件(控件)
    self._tooltip = 控件
end

function love_gui_manager:取提示控件()
    return self._tooltip
end

function love_gui_manager:设置提示时间(秒)
    self._tooltipDelay = 秒 or 0.5
end

function love_gui_manager:取提示时间()
    return self._tooltipDelay
end

----------------------------------------------------------------
-- 模态控件
----------------------------------------------------------------
function love_gui_manager:添加模态控件(控件)
    self._modals[#self._modals + 1] = 控件
end

function love_gui_manager:删除模态控件(控件)
    for i = #self._modals, 1, -1 do
        if self._modals[i] == 控件 then
            table.remove(self._modals, i)
            break
        end
    end
end

function love_gui_manager:删除所有模态控件()
    self._modals = {}
end

----------------------------------------------------------------
-- Sprint 2: 窗口栈管理
----------------------------------------------------------------
function love_gui_manager:注册窗口(window)
    -- 避免重复注册
    for _, w in ipairs(self._windows) do
        if w == window then return end
    end
    self._windows[#self._windows + 1] = window
end

function love_gui_manager:注销窗口(window)
    for i = #self._windows, 1, -1 do
        if self._windows[i] == window then
            table.remove(self._windows, i)
            break
        end
    end
    if self._activeWindow == window then
        self._activeWindow = self._windows[#self._windows] or nil
    end
end

function love_gui_manager:打开窗口(window)
    self:注册窗口(window)
    window._visible = true
    self:置顶窗口(window)
end

function love_gui_manager:关闭窗口(window)
    window._visible = false
    if self._activeWindow == window then
        self._activeWindow = nil
        -- 激活下一个可见窗口
        for i = #self._windows, 1, -1 do
            if self._windows[i]._visible and self._windows[i] ~= window then
                self._activeWindow = self._windows[i]
                break
            end
        end
    end
end

function love_gui_manager:置顶窗口(window)
    -- 移到栈顶
    for i = #self._windows, 1, -1 do
        if self._windows[i] == window then
            table.remove(self._windows, i)
            break
        end
    end
    self._windows[#self._windows + 1] = window
    self._activeWindow = window
end

function love_gui_manager:取活动窗口()
    return self._activeWindow
end

function love_gui_manager:取窗口栈()
    return self._windows
end

----------------------------------------------------------------
-- 更新
----------------------------------------------------------------
function love_gui_manager:更新(dt)
    if self._root then
        self._root:更新(dt)
    end
    -- 更新窗口栈
    for _, w in ipairs(self._windows) do
        if w._visible and w.更新 then
            w:更新(dt)
        end
    end
end

----------------------------------------------------------------
-- 显示
----------------------------------------------------------------
function love_gui_manager:显示()
    -- 根控件
    if self._root then
        self._root:显示(0, 0, 0)
    end

    -- 窗口栈 (从底到顶)
    for _, w in ipairs(self._windows) do
        if w._visible and w.显示 then
            w:显示(0, 0, 0)
        end
    end

    -- 模态控件最后绘制
    for _, modal in ipairs(self._modals) do
        if modal.显示 then
            modal:显示(0, 0, 0)
        end
    end
end

----------------------------------------------------------------
-- Sprint 2: 命中测试 (递归, 逆序子控件)
----------------------------------------------------------------
function love_gui_manager:_hitTest(control, x, y)
    if not control or not control._visible then return nil end
    -- 先检查子控件（后添加的在上层, 逆序）
    if control._children then
        for i = #control._children, 1, -1 do
            local hit = self:_hitTest(control._children[i], x, y)
            if hit then return hit end
        end
    end
    -- 检查内容控件 (窗口类用 _内容控件)
    if control._内容控件 then
        for i = #control._内容控件, 1, -1 do
            local hit = self:_hitTest(control._内容控件[i], x, y)
            if hit then return hit end
        end
    end
    if control.检查点 and control:检查点(x, y) then
        return control
    end
    return nil
end

-- 收集命中路径 (从目标到根)
function love_gui_manager:_collectHitPath(root, x, y)
    local path = {}
    local function collect(ctrl)
        if not ctrl or not ctrl._visible then return nil end
        if ctrl._children then
            for i = #ctrl._children, 1, -1 do
                local hit = collect(ctrl._children[i])
                if hit then return hit end
            end
        end
        if ctrl._内容控件 then
            for i = #ctrl._内容控件, 1, -1 do
                local hit = collect(ctrl._内容控件[i])
                if hit then return hit end
            end
        end
        if ctrl.检查点 and ctrl:检查点(x, y) then
            path[#path + 1] = ctrl
            return ctrl
        end
        return nil
    end
    collect(root)
    return path
end

----------------------------------------------------------------
-- Sprint 2: 事件分发 (模态优先 → 窗口栈逆序 → 根控件)
----------------------------------------------------------------
function love_gui_manager:onMousePressed(x, y, button)
    -- 1. 捕获控件优先
    if self._captureControl then
        if self._captureControl.onMousePressed then
            self._captureControl:onMousePressed(x, y, button)
        end
        return true
    end

    -- 2. 模态层
    for i = #self._modals, 1, -1 do
        local modal = self._modals[i]
        local hit = self:_hitTest(modal, x, y)
        if hit then
            if hit.onMousePressed then hit:onMousePressed(x, y, button) end
            self:_changeFocus(hit)
            self._pressedControl = hit
            -- 拖拽检测
            if hit._draggable then
                local ax, ay = hit:取绝对坐标()
                self._dragTarget = hit
                self._dragOffX = x - ax
                self._dragOffY = y - ay
            end
            return true
        end
        return true -- 模态遮罩阻止穿透
    end

    -- 3. 窗口栈 (从顶到底)
    for i = #self._windows, 1, -1 do
        local w = self._windows[i]
        if w._visible then
            local hit = self:_hitTest(w, x, y)
            if hit then
                -- 置顶并激活
                self:置顶窗口(w)
                if hit.onMousePressed then hit:onMousePressed(x, y, button) end
                self:_changeFocus(hit)
                self._pressedControl = hit
                if hit._draggable or (hit == w and w._draggable) then
                    local ax, ay
                    if hit._draggable then
                        ax, ay = hit:取绝对坐标()
                        self._dragTarget = hit
                    else
                        ax, ay = w:取绝对坐标()
                        self._dragTarget = w
                    end
                    self._dragOffX = x - ax
                    self._dragOffY = y - ay
                end
                return true
            end
        end
    end

    -- 4. 根控件树
    if self._root then
        local hit = self:_hitTest(self._root, x, y)
        if hit then
            if hit.onMousePressed then hit:onMousePressed(x, y, button) end
            self:_changeFocus(hit)
            self._pressedControl = hit
            if hit._draggable then
                local ax, ay = hit:取绝对坐标()
                self._dragTarget = hit
                self._dragOffX = x - ax
                self._dragOffY = y - ay
            end
            return true
        end
    end

    self:_changeFocus(nil)
    self._pressedControl = nil
    return false
end

function love_gui_manager:onMouseReleased(x, y, button)
    self._dragTarget = nil
    -- 通知按下时记录的控件
    if self._pressedControl and self._pressedControl.onMouseReleased then
        self._pressedControl:onMouseReleased(x, y, button)
    end
    self._pressedControl = nil
end

function love_gui_manager:onMouseMoved(x, y, dx, dy)
    -- 拖拽处理
    if self._dragTarget then
        local target = self._dragTarget
        if target._parent then
            local px, py = target._parent:取绝对坐标()
            target._x = x - self._dragOffX - px
            target._y = y - self._dragOffY - py
        else
            target._x = x - self._dragOffX
            target._y = y - self._dragOffY
        end
        return
    end

    -- 捕获控件
    if self._captureControl then
        if self._captureControl.onMouseMoved then
            self._captureControl:onMouseMoved(x, y, dx or 0, dy or 0)
        end
        return
    end

    -- Hover 检测: 模态 → 窗口栈 → 根
    local newHover = nil

    for i = #self._modals, 1, -1 do
        newHover = self:_hitTest(self._modals[i], x, y)
        if newHover then break end
    end

    if not newHover then
        for i = #self._windows, 1, -1 do
            if self._windows[i]._visible then
                newHover = self:_hitTest(self._windows[i], x, y)
                if newHover then break end
            end
        end
    end

    if not newHover and self._root then
        newHover = self:_hitTest(self._root, x, y)
    end

    if newHover ~= self._hover then
        if self._hover and self._hover.onMouseLeave then
            self._hover:onMouseLeave()
        end
        if newHover and newHover.onMouseEnter then
            newHover:onMouseEnter()
        end
        self._hover = newHover
    end
end

function love_gui_manager:onWheelMoved(x, y)
    local target = self._hover or self._focus
    if target and target.onWheelMoved then
        target:onWheelMoved(x, y)
    end
end

function love_gui_manager:onKeyPressed(key)
    if self._focus and self._focus.onKeyPressed then
        self._focus:onKeyPressed(key)
    end
end

function love_gui_manager:onTextInput(text)
    if self._focus and self._focus.onTextInput then
        self._focus:onTextInput(text)
    end
end

return love_gui_manager
