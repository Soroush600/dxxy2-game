-- love_runtime.lua: LOVE2D 宿主运行时实现
-- 替代 gge_engine_root.lua 的窗口与帧封装

local love_runtime = {}
love_runtime.__index = love_runtime

function love_runtime.new()
    local self = setmetatable({}, love_runtime)
    self._title = "LOVE2D Game"
    self._width = 800
    self._height = 600
    self._fps = 60
    self._vsync = true
    self._exitHandler = nil
    self._deltaTime = 0
    self._showMouse = true
    return self
end

function love_runtime:createWindow(title, width, height, fps, showMouse)
    self._title = title or "LOVE2D Game"
    self._width = width or 800
    self._height = height or 600
    self._fps = fps or 60
    self._showMouse = showMouse
    self._vsync = true

    love.window.setTitle(self._title)
    love.window.setMode(self._width, self._height, {
        resizable = false,
        vsync = self._vsync and 1 or 0,
        minwidth = 800,
        minheight = 600,
    })
    self:setIcon((love.filesystem.getSource() or ".") .. "/image/logo/logo.png")
    love.mouse.setVisible(false)
end

function love_runtime:setTitle(title)
    self._title = title or self._title
    love.window.setTitle(self._title)
end

function love_runtime:setIcon(path)
    if path and love.filesystem then
        -- Try to load icon from filesystem
        local ok, err = pcall(function()
            local info = love.filesystem.getInfo(path)
            if info then
                local imageData = love.image.newImageData(path)
                love.window.setIcon(imageData)
            end
        end)
        if not ok then
            -- Try absolute path via io
            local f = io.open(path, "rb")
            if f then
                local data = f:read("*a")
                f:close()
                if #data > 0 then
                    local fileData = love.filesystem.newFileData(data, "icon.png")
                    local ok2, imageData = pcall(love.image.newImageData, fileData)
                    if ok2 and imageData then
                        love.window.setIcon(imageData)
                    end
                end
            end
        end
    end
end

function love_runtime:setVsync(enabled)
    self._vsync = enabled
    -- re-apply window mode with updated vsync
    love.window.setMode(self._width, self._height, {
        resizable = false,
        vsync = self._vsync and 1 or 0,
    })
end

function love_runtime:beginFrame()
    -- In LOVE2D, beginFrame is implicit in love.draw
    -- We track delta time in update
end

function love_runtime:clearFrame(color)
    if color then
        -- GGE color is ARGB integer, convert to LOVE RGBA 0-1
        local a = math.floor(color / 0x1000000) % 256
        local r = math.floor(color / 0x10000) % 256
        local g = math.floor(color / 0x100) % 256
        local b = color % 256
        love.graphics.clear(r/255, g/255, b/255, a/255)
    else
        love.graphics.clear(0, 0, 0, 1)
    end
end

function love_runtime:endFrame()
    -- In LOVE2D, endFrame is implicit
end

function love_runtime:setExitHandler(fn)
    self._exitHandler = fn
end

function love_runtime:getDeltaTime()
    return self._deltaTime
end

function love_runtime:updateDeltaTime(dt)
    self._deltaTime = dt
end

function love_runtime:quit()
    if self._exitHandler then
        pcall(self._exitHandler)
    end
    love.event.quit()
end

function love_runtime:resize(width, height)
    self._width = width or self._width
    self._height = height or self._height
    love.window.setMode(self._width, self._height, {
        resizable = false,
        vsync = self._vsync and 1 or 0,
    })
end

function love_runtime:getWidth()
    return self._width
end

function love_runtime:getHeight()
    return self._height
end

return love_runtime
