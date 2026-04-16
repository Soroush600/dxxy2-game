-- input_adapter.lua: 将 LOVE2D 事件回调转换为轮询式输入查询
-- 兼容项目现有的 引擎.鼠标按下/按住/弹起, 引擎.按键按下/按住/弹起 等接口

local input_adapter = {}
input_adapter.__index = input_adapter

-- LOVE button mapping: 1=left, 2=right, 3=middle
-- GGE button mapping: 1=left, 2=right, 3=middle (same)
local loveKeyToLegacyCode = {
    ["return"] = 0x0D,
    ["kpenter"] = 0x0D,
    ["escape"] = 0x1B,
    ["backspace"] = 0x08,
    ["tab"] = 0x09,
    ["space"] = 0x20,
    ["left"] = 0x25,
    ["up"] = 0x26,
    ["right"] = 0x27,
    ["down"] = 0x28,
    ["lshift"] = 0x10,
    ["rshift"] = 0x10,
    ["lctrl"] = 0x11,
    ["rctrl"] = 0x11,
    ["lalt"] = 0x12,
    ["ralt"] = 0x12,
}

local function normalizeKeyAliases(key)
    local aliases = {key}
    if type(key) == "string" then
        local lower = string.lower(key)
        if lower ~= key then
            aliases[#aliases + 1] = lower
        end
        local code = loveKeyToLegacyCode[lower]
        if code ~= nil then
            aliases[#aliases + 1] = code
        end
    end
    return aliases
end

function input_adapter.new()
    local self = setmetatable({}, input_adapter)
    self.currentKeys = {}
    self.previousKeys = {}
    self.currentMouseButtons = {}
    self.previousMouseButtons = {}
    self.mousePressedEvents = {}
    self.mouseReleasedEvents = {}
    self.mouseX = 0
    self.mouseY = 0
    self.wheelDelta = 0
    self.textBuffer = ""
    return self
end

-- Call at the start of each frame (in love.update, AFTER events have fired)
function input_adapter:beginFrame()
    -- Reset per-frame transients only; state snapshot is in endFrame
    self.wheelDelta = 0
end

-- Call at the end of each frame (after love.draw)
-- Snapshots current state so next frame's edge detection works correctly.
-- LOVE event order: events → update(beginFrame) → draw → endFrame
-- By snapshotting here, previous reflects end-of-frame state,
-- and next frame's events can modify current before it is compared.
function input_adapter:endFrame()
    self.previousKeys = {}
    for k, v in pairs(self.currentKeys) do
        self.previousKeys[k] = v
    end
    self.previousMouseButtons = {}
    for k, v in pairs(self.currentMouseButtons) do
        self.previousMouseButtons[k] = v
    end
    self.mousePressedEvents = {}
    self.mouseReleasedEvents = {}
end

--------------------------------------------------------------------
-- LOVE event callbacks (called from love_main.lua)
--------------------------------------------------------------------
function input_adapter:onKeyPressed(key)
    for _, alias in ipairs(normalizeKeyAliases(key)) do
        self.currentKeys[alias] = true
    end
end

function input_adapter:onKeyReleased(key)
    for _, alias in ipairs(normalizeKeyAliases(key)) do
        self.currentKeys[alias] = false
    end
end

function input_adapter:onMousePressed(button)
    if button then
        self.currentMouseButtons[button] = true
        self.mousePressedEvents[button] = true
    end
end

function input_adapter:onMouseReleased(button)
    if button then
        self.currentMouseButtons[button] = false
        self.mouseReleasedEvents[button] = true
    end
end

function input_adapter:onMouseMoved(x, y)
    self.mouseX = x or self.mouseX
    self.mouseY = y or self.mouseY
end

function input_adapter:onWheelMoved(y)
    self.wheelDelta = self.wheelDelta + (y or 0)
end

function input_adapter:onTextInput(text)
    self.textBuffer = self.textBuffer .. text
end

-- M27: IME 组合态 (中文输入法正在拼写中的文本)
function input_adapter:onTextEditing(text, start, length)
    self.imeComposing = text or ""
    self.imeStart = start or 0
    self.imeLength = length or 0
end

function input_adapter:getIMEComposition()
    return self.imeComposing or "", self.imeStart or 0, self.imeLength or 0
end

--------------------------------------------------------------------
-- Query interface (matches GGE engine polling semantics)
--------------------------------------------------------------------

-- 按键按下: just pressed this frame (edge detect)
function input_adapter:isKeyPressed(key)
    return (self.currentKeys[key] == true) and (self.previousKeys[key] ~= true)
end

-- 按键按住: currently held down
function input_adapter:isKeyDown(key)
    return self.currentKeys[key] == true
end

-- 按键弹起: just released this frame (edge detect)
function input_adapter:isKeyReleased(key)
    return (self.currentKeys[key] ~= true) and (self.previousKeys[key] == true)
end

-- 鼠标按下: just pressed this frame
function input_adapter:isMousePressed(button)
    return self.mousePressedEvents[button] == true
end

-- 鼠标按住: currently held
function input_adapter:isMouseDown(button)
    return self.currentMouseButtons[button] == true
end

-- 鼠标弹起: just released this frame
function input_adapter:isMouseReleased(button)
    return self.mouseReleasedEvents[button] == true
end

function input_adapter:getMousePosition()
    return self.mouseX, self.mouseY
end

function input_adapter:getWheelDelta()
    return self.wheelDelta
end

function input_adapter:consumeTextBuffer()
    local buf = self.textBuffer
    self.textBuffer = ""
    return buf
end

return input_adapter
