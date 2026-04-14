-- smoke_scene.lua: 第一里程碑冒烟验证场景
-- 验证: 清屏 / 磁盘图片 / 内存纹理 / 中文文字 / 鼠标坐标 / 点击 / 退出

local LoveTexture = require("script.resources.love_texture_class")
local LoveSprite  = require("script.resources.love_sprite_class")
local LoveText    = require("script.resources.love_text_class")

local smoke_scene = {}

smoke_scene.backgroundColor = 0xFF336699
smoke_scene.diskTexture   = nil
smoke_scene.memoryTexture = nil
smoke_scene.diskSprite    = nil
smoke_scene.memorySprite  = nil
smoke_scene.titleText     = nil
smoke_scene.statusText    = nil
smoke_scene.clickCount    = 0
smoke_scene._colors       = {0xFFFF0000, 0xFF00FF00, 0xFF0000FF, 0xFFFFFF00, 0xFFFF00FF, 0xFF00FFFF}

function smoke_scene.load()
    -- 1. 磁盘图片纹理
    smoke_scene.diskTexture = LoveTexture("image/000/1.png")
    if not smoke_scene.diskTexture:是否可用() then
        -- 尝试绝对路径
        local root = love.filesystem.getSource() or "."
        smoke_scene.diskTexture = LoveTexture(root .. "/image/000/1.png")
    end

    -- 2. 内存字节纹理 (8x8 棋盘格)
    smoke_scene.memoryTexture = LoveTexture()
    smoke_scene.memoryTexture:空白纹理(64, 64)
    -- 画一个棋盘格
    if smoke_scene.memoryTexture._imageData then
        smoke_scene.memoryTexture._imageData:mapPixel(function(x, y)
            if (math.floor(x / 8) + math.floor(y / 8)) % 2 == 0 then
                return 1, 0.5, 0, 1   -- 橙色
            else
                return 0.2, 0.2, 0.8, 1  -- 蓝色
            end
        end)
        smoke_scene.memoryTexture._image = love.graphics.newImage(smoke_scene.memoryTexture._imageData)
    end

    -- 3. 精灵
    smoke_scene.diskSprite = LoveSprite(smoke_scene.diskTexture)
    smoke_scene.memorySprite = LoveSprite(smoke_scene.memoryTexture)

    -- 4. 中文文字
    smoke_scene.titleText = LoveText(nil, 24)     -- 使用默认字体
    smoke_scene.titleText:置颜色(0xFFFFFFFF)

    smoke_scene.statusText = LoveText(nil, 16)
    smoke_scene.statusText:置颜色(0xFF00FF00)

    -- 探针日志
    local f = io.open("./codex_runtime_probe.txt", "a")
    if f then
        f:write(os.date("[%Y-%m-%d %H:%M:%S] "), "[smoke_scene] load 完成",
            ", diskTexture可用=", tostring(smoke_scene.diskTexture:是否可用()),
            ", memoryTexture可用=", tostring(smoke_scene.memoryTexture:是否可用()),
            "\r\n")
        f:close()
    end
end

function smoke_scene.update(dt)
    -- smoke scene 无复杂逻辑
end

function smoke_scene.draw()
    -- 清屏用引擎兼容层处理, 这里只画内容

    -- 1. 磁盘图片 (左上偏移)
    if smoke_scene.diskSprite and smoke_scene.diskTexture:是否可用() then
        smoke_scene.diskSprite:显示(50, 80)
    else
        love.graphics.setColor(1, 0.3, 0.3, 1)
        love.graphics.print("[disk image not loaded]", 50, 80)
        love.graphics.setColor(1, 1, 1, 1)
    end

    -- 2. 内存纹理 (右侧)
    if smoke_scene.memorySprite and smoke_scene.memoryTexture:是否可用() then
        smoke_scene.memorySprite:显示(400, 80)
    end

    -- 3. 中文标题
    if smoke_scene.titleText then
        smoke_scene.titleText:显示(10, 10, "LOVE2D 冒烟验证场景 - 第一里程碑")
    end

    -- 4. 鼠标坐标与状态
    local mx, my = love.mouse.getPosition()
    local statusStr = string.format(
        "鼠标坐标: (%d, %d)  |  点击次数: %d  |  FPS: %d  |  按 ESC 退出",
        mx, my, smoke_scene.clickCount, love.timer.getFPS())

    -- 根据点击次数换色
    local colorIdx = (smoke_scene.clickCount % #smoke_scene._colors) + 1
    smoke_scene.statusText:置颜色(smoke_scene._colors[colorIdx])

    if smoke_scene.statusText then
        smoke_scene.statusText:显示(10, 560, statusStr)
    end

    -- 5. 绘制提示区域
    love.graphics.setColor(0.3, 0.3, 0.3, 0.8)
    love.graphics.rectangle("fill", 50, 500, 700, 40)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print("Left-click anywhere to increment counter  |  Press ESC or close window to quit", 60, 510)
end

function smoke_scene.onMousePressed(x, y, button)
    if button == 1 then
        smoke_scene.clickCount = smoke_scene.clickCount + 1
    end
end

function smoke_scene.onKeyPressed(key)
    if key == "escape" then
        local f = io.open("./codex_runtime_probe.txt", "a")
        if f then
            f:write(os.date("[%Y-%m-%d %H:%M:%S] "), "[smoke_scene] ESC退出, clickCount=",
                tostring(smoke_scene.clickCount), "\r\n")
            f:close()
        end
        love.event.quit()
    end
end

function smoke_scene.onQuit()
    local f = io.open("./codex_runtime_probe.txt", "a")
    if f then
        f:write(os.date("[%Y-%m-%d %H:%M:%S] "), "[smoke_scene] 退出链执行, clickCount=",
            tostring(smoke_scene.clickCount), "\r\n")
        f:close()
    end
end

return smoke_scene
