-- love_particle_class.lua: LOVE2D 粒子系统兼容实现
-- 使用 love.graphics.newParticleSystem 替代 GGE __ggeParticle
-- 提供最小可用接口，高级功能降级为空操作

local love_particle = {}
love_particle.__index = love_particle

function love_particle:初始化(info)
    self.isok = false
    self._x = 0
    self._y = 0
    self._scale = 1
    self._system = nil
    self._sprite = nil
    self._active = false
end

function love_particle:置指针(p)
    -- GGE uses a binary particle description pointer
    -- LOVE mode: create a simple particle system as placeholder
    self.isok = true
    -- Create a basic particle effect with a small white pixel
    local imgData = love.image.newImageData(4, 4)
    imgData:mapPixel(function() return 1, 1, 1, 1 end)
    local img = love.graphics.newImage(imgData)
    self._system = love.graphics.newParticleSystem(img, 64)
    self._system:setParticleLifetime(0.5, 1.5)
    self._system:setEmissionRate(10)
    self._system:setSpeed(20, 60)
    self._system:setSpread(math.pi * 2)
    self._system:setSizes(0.5, 0.1)
    self._system:setColors(1, 1, 1, 1, 1, 1, 1, 0)
    return self
end

function love_particle:置精灵(v)
    if not self.isok or not self._system then return end
    -- v is a sprite object, try to get its texture image
    if v and v._texture then
        local img = v._texture:取LoveImage()
        if img then
            self._system:setTexture(img)
            self._sprite = v
        end
    end
end

function love_particle:更新(dt)
    if self.isok and self._system then
        self._system:update(dt)
    end
end

function love_particle:显示(x, y)
    if not self.isok or not self._system then return end
    if x then self._x = x end
    if y then self._y = y end
    love.graphics.draw(self._system, self._x, self._y)
end

function love_particle:置坐标(x, y)
    if not self.isok or not self._system then return end
    self._x = x or self._x
    self._y = y or self._y
    self._system:setPosition(self._x, self._y)
end

function love_particle:启动()
    if not self.isok or not self._system then return end
    self._active = true
    self._system:start()
end

function love_particle:停止(b)
    if not self.isok or not self._system then return end
    self._active = false
    self._system:stop()
end

function love_particle:移动到(x, y, b)
    if not self.isok or not self._system then return end
    self._x = x or self._x
    self._y = y or self._y
    self._system:setPosition(self._x, self._y)
end

function love_particle:置缩放(v)
    if not self.isok or not self._system then return end
    self._scale = v or 1
end

function love_particle:置位移(x, y)
    if not self.isok or not self._system then return end
    self._system:setOffset(x or 0, y or 0)
end

function love_particle:置跟踪(b)
    -- No direct equivalent in LOVE2D
end

function love_particle:取总数()
    if self._system then return self._system:getCount() end
    return 0
end

function love_particle:取活动数()
    if self._system then return self._system:getCount() end
    return 0
end

function love_particle:取时间()
    return 0
end

function love_particle:取缩放()
    return self._scale
end

-- Constructor
local function new(...)
    local obj = setmetatable({}, love_particle)
    obj:初始化(...)
    return obj
end

return setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
})
