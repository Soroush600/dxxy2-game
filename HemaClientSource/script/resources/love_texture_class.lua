-- love_texture_class.lua: LOVE2D 纹理对象兼容实现
-- 兼容 script/resources/gge_texture_class.lua 接口

local ffi = require("ffi")
local love_texture = {}
love_texture.__index = love_texture

-- 统一采样规则: 所有贴图默认 nearest, 避免 UI/地图混搭
local function applyDefaultFilter(imageLike)
    if imageLike and imageLike.setFilter then
        imageLike:setFilter("nearest", "nearest")
    end
end

function love_texture:初始化(source, arg2, arg3)
    self._image = nil
    self._imageData = nil
    self._canvas = nil
    self._width = 0
    self._height = 0
    self._isOk = false
    self._sourceType = "none"

    if type(source) == "string" then
        -- 从磁盘文件加载
        local ok, result = pcall(function()
            -- Try LOVE filesystem first
            local info = love.filesystem.getInfo(source)
            if info then
                self._image = love.graphics.newImage(source)
            else
                -- Try absolute path via io
                local f = io.open(source, "rb")
                if f then
                    local data = f:read("*a")
                    f:close()
                    if data and #data > 0 then
                        local fileData = love.filesystem.newFileData(data, source)
                        self._imageData = love.image.newImageData(fileData)
                        self._image = love.graphics.newImage(self._imageData)
                    end
                end
            end
        end)
        if ok and self._image then
            self._width = self._image:getWidth()
            self._height = self._image:getHeight()
            self._isOk = true
            self._sourceType = "file"
            applyDefaultFilter(self._image)
        end
    elseif type(source) == "cdata" then
        -- FFI 指针 + 长度: 从内存加载图片数据 (JPEG/PNG)
        if arg2 and type(arg2) == "number" and arg2 > 0 then
            local ok, result = pcall(function()
                local data_str = ffi.string(source, arg2)
                local fileData = love.filesystem.newFileData(data_str, "mem.jpg")
                self._imageData = love.image.newImageData(fileData)
                self._image = love.graphics.newImage(self._imageData)
            end)
            if ok and self._image then
                self._width = self._image:getWidth()
                self._height = self._image:getHeight()
                self._isOk = true
                self._sourceType = "cdata"
                applyDefaultFilter(self._image)
            end
        end
    elseif type(source) == "userdata" then
        -- LOVE ImageData or Image object directly
        if source.type and source:type() == "ImageData" then
            self._imageData = source
            self._image = love.graphics.newImage(source)
            self._width = source:getWidth()
            self._height = source:getHeight()
            self._isOk = true
            self._sourceType = "imagedata"
            applyDefaultFilter(self._image)
        elseif source.type and source:type() == "Image" then
            self._image = source
            self._width = source:getWidth()
            self._height = source:getHeight()
            self._isOk = true
            self._sourceType = "image"
            applyDefaultFilter(self._image)
        end
    end
end

function love_texture:从字节加载(data, name)
    if type(data) ~= "string" or #data == 0 then return false end
    local ok, result = pcall(function()
        local fileData = love.filesystem.newFileData(data, name or "mem.png")
        self._imageData = love.image.newImageData(fileData)
        self._image = love.graphics.newImage(self._imageData)
        self._width = self._imageData:getWidth()
        self._height = self._imageData:getHeight()
        self._isOk = true
        self._sourceType = "memory"
        applyDefaultFilter(self._image)
    end)
    return ok and self._isOk
end

function love_texture:是否可用()
    return self._isOk
end

function love_texture:取宽度()
    return self._width
end

function love_texture:取高度()
    return self._height
end

function love_texture:取像素(x, y)
    if self._imageData and x and y then
        local r, g, b, a = self._imageData:getPixel(x, y)
        -- Return ARGB integer to match GGE
        local ai = math.floor(a * 255)
        local ri = math.floor(r * 255)
        local gi = math.floor(g * 255)
        local bi = math.floor(b * 255)
        return ai * 0x1000000 + ri * 0x10000 + gi * 0x100 + bi
    end
    return 0
end

function love_texture:空白纹理(w, h, color)
    w = w or 1
    h = h or 1
    self._imageData = love.image.newImageData(w, h)
    if color then
        local a = math.floor(color / 0x1000000) % 256
        local r = math.floor(color / 0x10000) % 256
        local g = math.floor(color / 0x100) % 256
        local b = color % 256
        self._imageData:mapPixel(function()
            return r/255, g/255, b/255, a/255
        end)
    end
    self._image = love.graphics.newImage(self._imageData)
    applyDefaultFilter(self._image)
    self._width = w
    self._height = h
    self._isOk = true
    self._sourceType = "blank"
    return self
end

function love_texture:渲染目标(w, h, kind)
    w = w or 256
    h = h or 256
    self._canvas = love.graphics.newCanvas(w, h)
    applyDefaultFilter(self._canvas)
    self._width = w
    self._height = h
    self._isOk = true
    self._sourceType = "canvas"
    return self
end

function love_texture:保存到文件(path)
    if self._imageData then
        local fileData = self._imageData:encode("png")
        local f = io.open(path, "wb")
        if f then
            f:write(fileData:getString())
            f:close()
            return true
        end
    elseif self._canvas then
        local imgData = self._canvas:newImageData()
        local fileData = imgData:encode("png")
        local f = io.open(path, "wb")
        if f then
            f:write(fileData:getString())
            f:close()
            return true
        end
    end
    return false
end

function love_texture:释放()
    self._image = nil
    self._imageData = nil
    self._canvas = nil
    self._isOk = false
end

-- 取 LOVE 原始 Image 对象（供 sprite 使用）
function love_texture:取LoveImage()
    if self._canvas then
        return self._canvas
    end
    return self._image
end

function love_texture:取LoveCanvas()
    return self._canvas
end

-- 锁定/解锁: 供 SP.lua 等需要直接写像素的模块使用
function love_texture:锁定()
    if self._imageData then
        return self._imageData:getPointer()
    end
    return nil
end

function love_texture:解锁()
    if self._imageData then
        self._image = love.graphics.newImage(self._imageData)
        applyDefaultFilter(self._image)
    end
end
function love_texture:复制() return self end

function love_texture:复制区域(x, y, w, h)
    x = math.floor(x or 0)
    y = math.floor(y or 0)
    w = math.floor(w or 0)
    h = math.floor(h or 0)
    if w <= 0 or h <= 0 then return self end
    local srcImg = self:取LoveImage()
    if not srcImg then return self end
    -- 限制在源纹理范围内
    local srcW = srcImg:getWidth()
    local srcH = srcImg:getHeight()
    if x >= srcW or y >= srcH then return self end
    if x + w > srcW then w = srcW - x end
    if y + h > srcH then h = srcH - y end
    -- 用 Canvas 裁剪出子纹理
    local canvas = love.graphics.newCanvas(w, h)
    local prevCanvas = love.graphics.getCanvas()
    love.graphics.setCanvas(canvas)
    love.graphics.clear(0, 0, 0, 0)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.setBlendMode("alpha", "premultiplied")
    love.graphics.draw(srcImg, -x, -y)
    love.graphics.setBlendMode("alpha")
    love.graphics.setCanvas(prevCanvas)
    -- 创建新 love_texture 实例
    local sub = setmetatable({}, love_texture)
    sub._image = love.graphics.newImage(canvas:newImageData())
    applyDefaultFilter(sub._image)
    sub._imageData = nil
    sub._canvas = nil
    sub._width = w
    sub._height = h
    sub._isOk = true
    sub._sourceType = "sub_region"
    return sub
end
function love_texture:灰度级() end

function love_texture:取指针()
    return self._image or self._canvas or nil
end

function love_texture:取引用总数()
    return self._isOk and 1 or 0
end

function love_texture:加引用()
    return self
end

-- Constructor
local function new(...)
    local obj = setmetatable({}, love_texture)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
    __index = love_texture,
})
