-- love_input_control.lua: LOVE2D 文本输入控件
-- 兼容 ggeui/input_class.lua 接口

-- UTF-8 工具函数 (LuaJIT 无 utf8 标准库)
local function utf8chars(s)
    local chars = {}
    local i = 1
    while i <= #s do
        local b = string.byte(s, i)
        local len
        if b < 0x80 then len = 1
        elseif b < 0xE0 then len = 2
        elseif b < 0xF0 then len = 3
        else len = 4 end
        chars[#chars + 1] = s:sub(i, i + len - 1)
        i = i + len
    end
    return chars
end

local love_input = {}
love_input.__index = love_input
local trackedKeys = {"backspace", "delete", "left", "right", "home", "end"}

-- 全局输入列表 (焦点互斥)
love_input._allInputs = {}

function love_input.创建(名称, x, y, 宽度, 高度, 根)
    local self = setmetatable({}, love_input)
    self._名称 = 名称
    self._px = x or 0
    self._py = y or 0
    self._x = x or 0
    self._y = y or 0
    self._宽度 = 宽度 or 150
    self._高度 = 高度 or 14
    self._内容 = {}
    self._光标位置 = 1
    self._限制字数 = 100
    self._焦点 = false
    self._可视 = true
    self._输入模式 = 0 -- 0=normal, bit0=password, bit1=numeric, bit2=english
    self._颜色 = {1, 1, 1, 1}
    self._光标颜色 = {1, 1, 1, 1}
    self._光标闪烁 = 0
    self._初始化 = true
    self._根 = 根
    self._字体 = love.graphics.getFont()
    self._文字大小 = 14
    self._按键状态 = {}
    table.insert(love_input._allInputs, self)
    return self
end

function love_input:置坐标(x, y)
    self._x = self._px + (x or 0)
    self._y = self._py + (y or 0)
    return self
end

function love_input:取坐标()
    return self._x, self._y
end

function love_input:置文本(v)
    self._内容 = {}
    if v and type(v) == "string" and v ~= "" then
        self._内容 = utf8chars(v)
    end
    self._光标位置 = #self._内容 + 1
end

function love_input:取文本()
    return table.concat(self._内容)
end

function love_input:添加文本(v)
    if not v or v == "" then return end
    local chars = utf8chars(v)
    for _, ch in ipairs(chars) do
        if #self._内容 < self._限制字数 then
            if self:_检查模式(ch) then
                table.insert(self._内容, self._光标位置, ch)
                self._光标位置 = self._光标位置 + 1
            end
        end
    end
end

function love_input:置限制字数(v)
    self._限制字数 = v or 100
end

function love_input:置光标颜色(v)
    if type(v) == "number" then
        local a = math.floor(v / 0x1000000) % 256
        local r = math.floor(v / 0x10000) % 256
        local g = math.floor(v / 0x100) % 256
        local b = v % 256
        self._光标颜色 = {r/255, g/255, b/255, a/255}
    end
end

function love_input:置文字颜色(v)
    if type(v) == "number" then
        local a = math.floor(v / 0x1000000) % 256
        local r = math.floor(v / 0x10000) % 256
        local g = math.floor(v / 0x100) % 256
        local b = v % 256
        self._颜色 = {r/255, g/255, b/255, a/255}
    end
end

function love_input:置密码模式()
    self._输入模式 = bit and bit.bor(self._输入模式, 1) or (self._输入模式 == 0 and 1 or self._输入模式)
end

function love_input:置正常模式()
    self._输入模式 = 0
end

function love_input:置数字模式()
    self._输入模式 = bit and bit.bor(self._输入模式, 2) or 2
end

function love_input:置英文模式()
    self._输入模式 = bit and bit.bor(self._输入模式, 4) or 4
end

function love_input:置焦点(v)
    if v then
        for _, inp in ipairs(love_input._allInputs) do
            if inp ~= self then inp._焦点 = false end
        end
        self._光标闪烁 = 0
    end
    self._焦点 = v
end

function love_input:是否焦点()
    return self._焦点
end

function love_input:置可视(v, _)
    self._可视 = v
end

function love_input:是否可视()
    return self._可视
end

function love_input:是否加载()
    return self._初始化
end

function love_input:是否禁止()
    return false
end

function love_input:屏蔽快捷键()
end

function love_input:检查点(mx, my)
    return self:是否点击(mx, my)
end

function love_input:_检查模式(ch)
    local mode = self._输入模式
    if mode == 0 then return true end
    local isPassword = (mode % 2 == 1)
    local isNumeric = (math.floor(mode / 2) % 2 == 1)
    local isEnglish = (math.floor(mode / 4) % 2 == 1)
    if isNumeric then
        return ch:match("^%d$") ~= nil
    end
    if isEnglish then
        return ch:match("^[%a%d_]$") ~= nil
    end
    return true
end

function love_input:处理文本输入(text)
    if not self._焦点 then return false end
    if not self._可视 then return false end
    local chars = utf8chars(text)
    for _, ch in ipairs(chars) do
        if #self._内容 < self._限制字数 then
            if self:_检查模式(ch) then
                table.insert(self._内容, self._光标位置, ch)
                self._光标位置 = self._光标位置 + 1
            end
        end
    end
    return true
end

function love_input:处理按键(key)
    if not self._焦点 then return false end
    if key == "backspace" then
        if self._光标位置 > 1 then
            table.remove(self._内容, self._光标位置 - 1)
            self._光标位置 = self._光标位置 - 1
        end
        return true
    elseif key == "delete" then
        if self._光标位置 <= #self._内容 then
            table.remove(self._内容, self._光标位置)
        end
        return true
    elseif key == "left" then
        if self._光标位置 > 1 then
            self._光标位置 = self._光标位置 - 1
        end
        return true
    elseif key == "right" then
        if self._光标位置 <= #self._内容 then
            self._光标位置 = self._光标位置 + 1
        end
        return true
    elseif key == "home" then
        self._光标位置 = 1
        return true
    elseif key == "end" then
        self._光标位置 = #self._内容 + 1
        return true
    end
    return false
end

function love_input:是否点击(mx, my)
    return mx >= self._x and mx <= self._x + self._宽度
       and my >= self._y and my <= self._y + self._高度
end

function love_input:处理鼠标(mx, my, button)
    if self:是否点击(mx, my) then
        self:置焦点(true)
        return true
    end
    return false
end

function love_input:显示()
    if not self._可视 then return end
    local x = self._x
    local y = self._y

    -- 显示文本
    local displayText
    if self._输入模式 % 2 == 1 then -- password mode
        displayText = string.rep("*", #self._内容)
    else
        displayText = table.concat(self._内容)
    end

    love.graphics.setColor(self._颜色)
    love.graphics.print(displayText, x, y-5)

    -- 显示光标
    if self._焦点 then
        self._光标闪烁 = self._光标闪烁 + love.timer.getDelta()
        if self._光标闪烁 % 1.0 < 0.5 then
            local cursorText
            if self._输入模式 % 2 == 1 then
                cursorText = string.rep("*", self._光标位置 - 1)
            else
                cursorText = table.concat(self._内容, "", 1, self._光标位置 - 1)
            end
            local cursorX = x + self._字体:getWidth(cursorText)
            love.graphics.setColor(self._光标颜色)
            love.graphics.rectangle("fill", cursorX, y, 1, self._高度)
        end
    end
    love.graphics.setColor(1, 1, 1, 1)
end

function love_input:更新(dt, mx, my)
    if not self._可视 then
        return
    end
    if 引擎 and 引擎.取输入字符 and self._焦点 then
        local text = 引擎.取输入字符()
        if text and text ~= "" then
            self:添加文本(text)
            self._光标闪烁 = 0
        end
    end
    if love and love.keyboard and love.keyboard.isDown then
        for _, key in ipairs(trackedKeys) do
            local isDown = love.keyboard.isDown(key)
            local wasDown = self._按键状态[key] == true
            self._按键状态[key] = isDown
            if self._焦点 and isDown and not wasDown then
                self:处理按键(key)
                self._光标闪烁 = 0
            end
        end
    end
    if self._焦点 then
        self._光标闪烁 = self._光标闪烁 + dt
    end
end

function love_input:_消息事件(...)
    return false
end

function love_input:发送消息(...)
end

--------------------------------------------------------------------------
-- LOVE GUI 管理器 (替代 ggeui/loader_class)
--------------------------------------------------------------------------
local love_gui_loader = {}
love_gui_loader.__index = love_gui_loader

function love_gui_loader.new()
    local self = setmetatable({}, love_gui_loader)
    self._子控件 = {}
    self._inputs = {}
    return self
end

function love_gui_loader:创建控件(名称)
    local ctrl = {
        _名称 = 名称,
        _子控件 = {},
        _可视 = true,
        _inputs = self._inputs,
    }
    function ctrl:置可视(v, _) ctrl._可视 = v end
    function ctrl:是否可视() return ctrl._可视 end
    function ctrl:是否加载() return true end
    function ctrl:创建输入(名称, x, y, 宽度, 高度, 根)
        local inp = love_input.创建(名称, x, y, 宽度, 高度, 根)
        ctrl._子控件[名称] = inp
        table.insert(ctrl._子控件, inp)
        table.insert(self._inputs, inp)
        return inp
    end
    function ctrl:更新(dt, x, y)
        if 引擎 and 引擎.鼠标按下 and 引擎.鼠标按下(0) then
            local handled = false
            for _, v in ipairs(ctrl._子控件) do
                if type(v) == "table" and v.处理鼠标 and v:处理鼠标(x, y, 0) then
                    handled = true
                end
            end
            if not handled then
                for _, v in ipairs(ctrl._子控件) do
                    if type(v) == "table" and v.置焦点 then
                        v:置焦点(false)
                    end
                end
            end
        end
        for _, v in ipairs(ctrl._子控件) do
            if type(v) == "table" and v.更新 then v:更新(dt, x, y) end
        end
    end
    function ctrl:显示(x, y)
        for _, v in ipairs(ctrl._子控件) do
            if type(v) == "table" and v.显示 then v:显示(x, y) end
        end
    end
    self._子控件[名称] = ctrl
    table.insert(self._子控件, ctrl)
    return ctrl
end

function love_gui_loader:更新(dt, x, y)
    local mx, my = love.mouse.getPosition()
    for _, v in ipairs(self._子控件) do
        if type(v) == "table" and v.更新 then v:更新(dt, mx, my) end
    end
end

function love_gui_loader:显示(x, y)
    for _, v in ipairs(self._子控件) do
        if type(v) == "table" and v.显示 then v:显示(x, y) end
    end
end

-- 全局文本输入分发
function love_gui_loader:onTextInput(text)
    for _, inp in ipairs(self._inputs) do
        if inp:处理文本输入(text) then return true end
    end
    return false
end

function love_gui_loader:onKeyPressed(key)
    for _, inp in ipairs(self._inputs) do
        if inp:处理按键(key) then return true end
    end
    return false
end

function love_gui_loader:onMousePressed(mx, my, button)
    local handled = false
    for _, inp in ipairs(self._inputs) do
        if inp:处理鼠标(mx, my, button) then
            handled = true
        end
    end
    if not handled then
        -- 点击空白处取消所有焦点
        for _, inp in ipairs(self._inputs) do
            inp._焦点 = false
        end
    end
    return handled
end

return {
    InputControl = love_input,
    Loader = love_gui_loader,
    new = function()
        return love_gui_loader.new()
    end,
}
