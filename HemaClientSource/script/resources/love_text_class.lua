-- love_text_class.lua: LOVE2D 字体与文字对象兼容实现
-- 兼容 Core/Game/gge_text_class.lua 接口

local love_text = {}
love_text.__index = love_text

-- 静态字体缓存
local fontCache = {}

local function getFontCacheKey(fontFile, size, bold, canOutline, antialias)
    return string.format("%s|%d|%s|%s|%s",
        tostring(fontFile), size or 14,
        tostring(bold or false),
        tostring(canOutline or false),
        tostring(antialias or false))
end

local function getOrCreateFont(fontFile, size)
    local key = tostring(fontFile) .. "|" .. tostring(size)
    if fontCache[key] then
        return fontCache[key]
    end

    local font
    local ok, result = pcall(function()
        -- Try LOVE filesystem
        local info = love.filesystem.getInfo(fontFile)
        if info then
            return love.graphics.newFont(fontFile, size)
        end
        -- Try absolute path
        local f = io.open(fontFile, "rb")
        if f then
            local data = f:read("*a")
            f:close()
            if data and #data > 0 then
                local fileData = love.filesystem.newFileData(data, fontFile)
                return love.graphics.newFont(fileData, size)
            end
        end
        -- Fallback: default font at given size
        return love.graphics.newFont(size)
    end)

    if ok and result then
        font = result
    else
        -- Ultimate fallback
        font = love.graphics.newFont(size or 14)
    end

    fontCache[key] = font
    return font
end

function love_text:初始化(文件, 大小, 粗体, 可描边, 抗锯齿)
    self.文字 = 文件 or "C:/Windows/Fonts/simsun.ttc"
    self.大小 = 大小 or 14
    self._bold = 粗体 or false
    self.可描边 = 可描边 or false
    self._antialias = 抗锯齿 or false
    self._color = {1, 1, 1, 1}
    self._shadowColor = nil
    self._outlineColor = nil
    self._lineWidth = 0
    self._charSpace = 0
    self._lineSpace = 0
    self._charLimit = -1
    self._align = "left"  -- left, center, right

    self._font = getOrCreateFont(self.文字, self.大小)
    self._isok = (self._font ~= nil)
    self._ptr = self._font  -- 兼容
    self._content = ""
    self._x = 0
    self._y = 0
end

function love_text:置内容(v)
    self._content = tostring(v or "")
    return self
end

function love_text:取内容()
    return self._content
end

function love_text:置坐标(x, y)
    self._x = x or 0
    self._y = y or 0
    return self
end

function love_text:取坐标()
    return self._x, self._y
end

function love_text:显示x(pos, y_or_text, text)
    -- 兼容 显示x(坐标对象, 文本)
    local x, y, t
    if type(pos) == "table" then
        x = pos.x or 0
        y = pos.y or 0
        t = y_or_text
    else
        x = pos or 0
        y = y_or_text or 0
        t = text
    end
    self:显示(x, y, t)
end

function love_text:显示(x, y, t)
    if not self._font then return end
    -- 支持无参数调用 (使用存储的坐标和内容)
    if x == nil and y == nil and t == nil then
        x = self._x
        y = self._y
        t = self._content
    end
    if not t or t == "" then return end
    x = x or 0
    y = y or 0
    t = tostring(t)

    -- Apply char limit
    if self._charLimit and self._charLimit > 0 then
        -- UTF-8 aware substring
        local count = 0
        local pos = 1
        while pos <= #t and count < self._charLimit do
            local byte = string.byte(t, pos)
            if byte < 0x80 then
                pos = pos + 1
            elseif byte < 0xE0 then
                pos = pos + 2
            elseif byte < 0xF0 then
                pos = pos + 3
            else
                pos = pos + 4
            end
            count = count + 1
        end
        t = t:sub(1, pos - 1)
    end

    local prevFont = love.graphics.getFont()
    love.graphics.setFont(self._font)

    -- 像素对齐: 统一取整, 消除文字抖动
    x = math.floor(x + 0.5)
    y = math.floor(y + 0.5)

    -- Draw shadow
    if self._shadowColor then
        love.graphics.setColor(self._shadowColor)
        self:_drawText(x + 1, y + 1, t)
    end

    -- Draw outline (multi-offset simulation)
    if self._outlineColor then
        love.graphics.setColor(self._outlineColor)
        for dx = -1, 1 do
            for dy = -1, 1 do
                if dx ~= 0 or dy ~= 0 then
                    self:_drawText(x + dx, y + dy, t)
                end
            end
        end
    end

    -- Draw main text
    love.graphics.setColor(self._color)
    self:_drawText(x, y, t)

    love.graphics.setColor(1, 1, 1, 1)
    if prevFont then
        love.graphics.setFont(prevFont)
    end
end

function love_text:_drawText(x, y, t)
    if self._charSpace ~= 0 then
        -- Draw character by character with spacing
        local cx = x
        local pos = 1
        while pos <= #t do
            local byte = string.byte(t, pos)
            local charLen
            if byte < 0x80 then
                charLen = 1
            elseif byte < 0xE0 then
                charLen = 2
            elseif byte < 0xF0 then
                charLen = 3
            else
                charLen = 4
            end
            local ch = t:sub(pos, pos + charLen - 1)
            if self._lineWidth > 0 then
                love.graphics.printf(ch, self._font, cx, y, self._lineWidth, self._align)
            else
                love.graphics.print(ch, self._font, cx, y)
            end
            cx = cx + self._font:getWidth(ch) + self._charSpace
            pos = pos + charLen
        end
    else
        if self._lineWidth > 0 then
            love.graphics.printf(t, self._font, x, y, self._lineWidth, self._align)
        else
            love.graphics.print(t, self._font, x, y)
        end
    end
end

function love_text:置颜色(v)
    if type(v) == "number" then
        local a = math.floor(v / 0x1000000) % 256
        local r = math.floor(v / 0x10000) % 256
        local g = math.floor(v / 0x100) % 256
        local b = v % 256
        self._color = {r/255, g/255, b/255, a/255}
    elseif type(v) == "table" then
        self._color = v
    end
    self.颜色 = v
    return self
end

function love_text:置行宽(v)
    self._lineWidth = v or 0
    return self
end

function love_text:置字间距(v)
    self._charSpace = v or 0
    return self
end

function love_text:置行间距(v)
    self._lineSpace = v or 0
    -- LOVE fonts have a lineHeight multiplier, approximate it
    if self._font and v then
        local h = self._font:getHeight()
        if h > 0 then
            self._font:setLineHeight(1 + v / h)
        end
    end
    return self
end

function love_text:置限制字数(v)
    self._charLimit = v or -1
    return self
end

function love_text:置样式(v)
    -- 0=left, 1=center, 2=right (GGE enum mapping)
    if v == 0 then self._align = "left"
    elseif v == 1 then self._align = "center"
    elseif v == 2 then self._align = "right"
    elseif type(v) == "string" then self._align = v
    end
    return self
end

function love_text:置阴影颜色(v)
    if type(v) == "number" then
        local a = math.floor(v / 0x1000000) % 256
        local r = math.floor(v / 0x10000) % 256
        local g = math.floor(v / 0x100) % 256
        local b = v % 256
        self._shadowColor = {r/255, g/255, b/255, a/255}
    elseif type(v) == "table" then
        self._shadowColor = v
    end
    return self
end

function love_text:置描边颜色(v)
    if type(v) == "number" then
        local a = math.floor(v / 0x1000000) % 256
        local r = math.floor(v / 0x10000) % 256
        local g = math.floor(v / 0x100) % 256
        local b = v % 256
        self._outlineColor = {r/255, g/255, b/255, a/255}
    elseif type(v) == "table" then
        self._outlineColor = v
    end
    return self
end

function love_text:取颜色()
    return self.颜色
end

function love_text:取宽高(v)
    if not self._font or not v then return 0, 0 end
    v = tostring(v)
    local w = self:_measureWidth(v)
    local h = self._font:getHeight()
    -- Multiline
    if self._lineWidth > 0 then
        local _, lines = self._font:getWrap(v, self._lineWidth)
        h = #lines * (self._font:getHeight() * self._font:getLineHeight())
    end
    return w, h
end

function love_text:取宽度(v)
    if not self._font or not v then return 0 end
    return self:_measureWidth(tostring(v))
end

function love_text:取高度(v)
    if not self._font then return 0 end
    if v then
        v = tostring(v)
        if self._lineWidth > 0 then
            local _, lines = self._font:getWrap(v, self._lineWidth)
            return #lines * (self._font:getHeight() * self._font:getLineHeight())
        end
        return self._font:getHeight()
    end
    return self._font:getHeight()
end

function love_text:_measureWidth(v)
    if not self._font then return 0 end
    if self._charSpace ~= 0 then
        -- Measure with extra spacing
        local w = 0
        local count = 0
        local pos = 1
        while pos <= #v do
            local byte = string.byte(v, pos)
            local charLen
            if byte < 0x80 then
                charLen = 1
            elseif byte < 0xE0 then
                charLen = 2
            elseif byte < 0xF0 then
                charLen = 3
            else
                charLen = 4
            end
            local ch = v:sub(pos, pos + charLen - 1)
            w = w + self._font:getWidth(ch)
            count = count + 1
            pos = pos + charLen
        end
        if count > 1 then
            w = w + (count - 1) * self._charSpace
        end
        return w
    end
    return self._font:getWidth(v)
end

-- 兼容桩
function love_text:取指针() return self._font end
function love_text:置指针(p) end
function love_text:取引用总数() return self._isok and 1 or 0 end
function love_text:加引用() return self end
function love_text:释放() end
function love_text:取大小() return self.大小 end
function love_text:取限制字数() return self._charLimit end
function love_text:取样式() return self._align end
function love_text:取Z轴() return 0 end
function love_text:取混合() return 0 end
function love_text:取行宽() return self._lineWidth end
function love_text:取字间距() return self._charSpace end
function love_text:取行间距() return self._lineSpace end

-- Constructor
local function new(...)
    local obj = setmetatable({}, love_text)
    obj:初始化(...)
    return obj
end

local love_text_module = setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_text,
})

-- 静态工厂方法 (兼容 gge_text_class 的 class() 约定: wz.创建(...))
function love_text_module.创建(...)
    return new(...)
end

return love_text_module
