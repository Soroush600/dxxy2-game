-- love_sprite_class.lua: LOVE2D 精灵对象兼容实现
-- 兼容 script/resources/gge_sprite_class.lua 的高频接口

local love_sprite = {}
love_sprite.__index = love_sprite

local function 解析混合模式(mode)
    if type(mode) == "number" then
        if mode == 1 then
            return "add"
        end
        return "alpha"
    end
    if type(mode) == "string" and mode ~= "" then
        return mode
    end
    return "alpha"
end

function love_sprite:初始化(texture, x, y, width, height)
    self._texture = texture  -- love_texture_class 实例
    self._quad = nil
    self._color = {1, 1, 1, 1}
    self._centerX = 0
    self._centerY = 0
    self._flipX = false
    self._flipY = false
    self._regionX = x or 0
    self._regionY = y or 0
    self._regionW = width or 0
    self._regionH = height or 0
    self._width = width or 0
    self._height = height or 0
    self._blend = "alpha"
    -- 未显式置区域时, 换纹理应自动跟随新纹理尺寸, 避免动画帧被旧尺寸裁切
    self._manualRegion = (tonumber(width) or 0) > 0 or (tonumber(height) or 0) > 0
    self.包围盒 = require("gge_bounding_box")(0, 0, 0, 0)

    if type(texture) == "table" then
        local img = texture.取LoveImage and texture:取LoveImage()
        if img then
            if self._regionW == 0 then
                self._regionW = texture:取宽度()
                self._width = self._regionW
            end
            if self._regionH == 0 then
                self._regionH = texture:取高度()
                self._height = self._regionH
            end
            self:_rebuildQuad(img)
        end
    end

    -- GGE 兼容直接属性 (dhzsy.lua 等模块通过 .宽度/.高度/.纹理 直接访问)
    self.纹理   = self._texture
    self.宽度   = self._width
    self.高度   = self._height
    self.x      = 0
    self.y      = 0
    self.中心x  = 0
    self.中心y  = 0
    self.翻转x  = false
    self.翻转y  = false
    self.区域x  = self._regionX
    self.区域y  = self._regionY
    self.区域w  = self._regionW
    self.区域h  = self._regionH
    self.颜色   = 0xffffffff
    self.高亮   = false
    self.高亮颜色 = 0xffffffff
    self.xx     = 1
    self.xy     = 1
    self._isok  = true
    self._ptr   = 0

    -- GGE _obj 兼容桩 (dhzsy.lua 直接调用 _obj:SetTextureRect / SetHotSpot 等)
    local sprite = self
    local _objPosX, _objPosY = 0, 0
    self._obj = setmetatable({}, { __index = function(_, k)
        return function(_, ...) end  -- 所有未定义方法返回空函数
    end })
    self._obj.SetTextureRect = function(_, x, y, w, h)
        sprite:置区域(x, y, w, h)
    end
    self._obj.SetHotSpot = function(_, x, y)
        sprite:置中心(x or 0, y or 0)
    end
    self._obj.SetPosition = function(_, x, y)
        _objPosX = x or 0
        _objPosY = y or 0
    end
    self._obj.Render = function()
        sprite:显示(_objPosX, _objPosY)
    end
    self._obj.SetColor = function(_, v, i)
        if type(v) == "number" then
            sprite:置颜色(v)
        end
    end
    self._obj.GetP = function() return 0 end
    self._obj.SetL = function() end
    self._obj.GetRefCount = function() return 1 end
    self._obj.GetWidth = function() return sprite._width end
    self._obj.GetHeight = function() return sprite._height end
end

function love_sprite:_rebuildQuad(img)
    if not img then
        if type(self._texture) == "table" then
            img = self._texture:取LoveImage()
        end
    end
    if img and self._regionW > 0 and self._regionH > 0 then
        local tw = img:getWidth()
        local th = img:getHeight()
        self._quad = love.graphics.newQuad(
            self._regionX, self._regionY,
            self._regionW, self._regionH,
            tw, th
        )
    end
end

function love_sprite:置纹理(texture)
    if type(texture) ~= "table" then
        self._texture = nil
        self.纹理 = nil
        return self
    end
    self._texture = texture
    self.纹理 = texture
    if texture then
        local img = texture:取LoveImage()
        if img then
            if not self._manualRegion then
                self._regionW = texture:取宽度()
                self._width = self._regionW
                self._regionH = texture:取高度()
                self._height = self._regionH
                self._regionX = 0
                self._regionY = 0
                self.区域x = self._regionX
                self.区域y = self._regionY
                self.区域w = self._regionW
                self.区域h = self._regionH
            else
                if self._regionW == 0 then
                    self._regionW = texture:取宽度()
                    self._width = self._regionW
                end
                if self._regionH == 0 then
                    self._regionH = texture:取高度()
                    self._height = self._regionH
                end
            end
            self.宽度 = self._width
            self.高度 = self._height
            if self.包围盒 and self.包围盒.置宽高 then
                self.包围盒:置宽高(self._width, self._height)
            end
            self:_rebuildQuad(img)
        end
    end
end

function love_sprite:置区域(x, y, w, h)
    self._manualRegion = true
    self._regionX = x or 0
    self._regionY = y or 0
    self._regionW = w or self._regionW
    self._regionH = h or self._regionH
    self._width = self._regionW
    self._height = self._regionH
    self.宽度 = self._width
    self.高度 = self._height
    self.区域x = self._regionX
    self.区域y = self._regionY
    self.区域w = self._regionW
    self.区域h = self._regionH
    if self.包围盒 and self.包围盒.置宽高 then
        self.包围盒:置宽高(self._width, self._height)
    end
    self:_rebuildQuad()
    return self
end

function love_sprite:置坐标(x, y)
    if type(x) == "table" then y = x.y or 0; x = x.x or 0 end
    self.x = x or 0
    self.y = y or 0
    if self.包围盒 and self.包围盒.置坐标 then
        self.包围盒:置坐标(self.x, self.y)
    end
    return self
end

function love_sprite:置颜色(color)
    if type(color) == "number" then
        local a = math.floor(color / 0x1000000) % 256
        local r = math.floor(color / 0x10000) % 256
        local g = math.floor(color / 0x100) % 256
        local b = color % 256
        self._color = {r/255, g/255, b/255, a/255}
    elseif type(color) == "table" then
        self._color = color
    end
    return self
end

function love_sprite:置中心(x, y)
    self._centerX = x or 0
    self._centerY = y or 0
end

function love_sprite:置翻转(flipX, flipY)
    self._flipX = flipX or false
    self._flipY = flipY or false
end

function love_sprite:显示(x, y, scale)
    if type(self._texture) ~= "table" then return end
    local img = self._texture:取LoveImage()
    if not img then return end

    if type(x) == 'table' then y = x.y or 0; x = x.x or 0 end
    x = x or 0
    y = y or 0
    self:置坐标(x, y)
    scale = scale or 1

    -- 像素对齐: 统一取整, 消除半像素抖动
    x = math.floor(x + 0.5)
    y = math.floor(y + 0.5)

    local sx = self._flipX and -scale or scale
    local sy = self._flipY and -scale or scale

    -- 如果有拉伸目标, 使用拉伸参数覆盖
    if self._stretch then
        local tw = self._width > 0 and self._width or 1
        local th = self._height > 0 and self._height or 1
        sx = self._stretch.w / tw
        sy = self._stretch.h / th
        if self._flipX then sx = -sx end
        if self._flipY then sy = -sy end
        x = math.floor(self._stretch.x + 0.5)
        y = math.floor(self._stretch.y + 0.5)
    end

    local prevBlend, prevAlphaMode = love.graphics.getBlendMode()
    local blendMode = 解析混合模式(self._blend)
    if prevAlphaMode ~= nil then
        love.graphics.setBlendMode(blendMode, prevAlphaMode)
    else
        love.graphics.setBlendMode(blendMode)
    end
    love.graphics.setColor(self._color)

    if self._quad then
        love.graphics.draw(img, self._quad, x, y, 0, sx, sy, self._centerX, self._centerY)
    else
        love.graphics.draw(img, x, y, 0, sx, sy, self._centerX, self._centerY)
    end

    if prevAlphaMode ~= nil then
        love.graphics.setBlendMode(prevBlend, prevAlphaMode)
    else
        love.graphics.setBlendMode(prevBlend)
    end
    love.graphics.setColor(1, 1, 1, 1)
end

function love_sprite:取纹理()
    return self._texture
end

function love_sprite:取宽度()
    return self._width
end

function love_sprite:取高度()
    return self._height
end

function love_sprite:取宽高()
    return self._width, self._height
end

-- 兼容桩
function love_sprite:置拉伸(x0, y0, x1, y1)
    if x0 and y0 and x1 and y1 then
        self._stretch = { x = x0, y = y0, w = x1 - x0, h = y1 - y0 }
    else
        self._stretch = nil
    end
end
function love_sprite:置顶点(...) end
function love_sprite:置混合(mode)
    self._blend = mode or "alpha"
end
function love_sprite:检查点(x, y)
    if self.包围盒 and self.包围盒.检查点 then
        return self.包围盒:检查点(x, y)
    end
    return false
end

function love_sprite:取像素(x, y)
    if type(self._texture) ~= "table" or not x or not y then
        return 0
    end
    if not self:检查点(x, y) then
        return 0
    end
    local localX = math.floor((x - (self.x or 0)) + (self._centerX or 0))
    local localY = math.floor((y - (self.y or 0)) + (self._centerY or 0))
    if localX < 0 or localY < 0 then
        return 0
    end
    return self._texture:取像素(localX, localY)
end

function love_sprite:取包围盒()
    if self.包围盒 and self.包围盒.置坐标 and self.包围盒.置宽高 then
        self.包围盒:置坐标(self.x or 0, self.y or 0)
        self.包围盒:置宽高(self._width or 0, self._height or 0)
        return self.包围盒
    end
    return require("gge_bounding_box")(self.x or 0, self.y or 0, self._width or 0, self._height or 0)
end
function love_sprite:置Z轴(z) end
function love_sprite:取Z轴() return 0 end
function love_sprite:置过滤(mode) end
function love_sprite:取颜色() return self._color end
function love_sprite:取混合() return self._blend end
function love_sprite:是否选中(x, y)
    -- 命中测试必须跟随实际显示坐标，而不是纹理裁剪区域
    if not x or not y then
        return false
    end
    local left = self.x or 0
    local top = self.y or 0
    local right = left + (self._width or 0)
    local bottom = top + (self._height or 0)
    return x >= left and x <= right and y >= top and y <= bottom
end
function love_sprite:灰度级()
    -- LOVE2D 无简单单对象灰度; 标记供后续 shader 使用
    self._grayscale = true
end
function love_sprite:克隆()
    local c = new()
    c._texture = self._texture
    c._quad = self._quad
    c._color = {self._color[1], self._color[2], self._color[3], self._color[4]}
    c._regionX = self._regionX
    c._regionY = self._regionY
    c._regionW = self._regionW
    c._regionH = self._regionH
    c._width = self._width
    c._height = self._height
    c._blend = self._blend
    return c
end
function love_sprite:释放()
    self._texture = nil
    self._quad = nil
end

-- Constructor
local function new(...)
    local obj = setmetatable({}, love_sprite)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_sprite,
})
