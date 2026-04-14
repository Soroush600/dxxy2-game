-- conf.lua: LOVE2D 配置文件
-- 在 love.load 之前由 LOVE2D 框架自动加载

function love.conf(t)
    t.identity = "HemaClient"
    t.version  = "11.4"          -- LOVE2D 版本兼容
    t.console  = true            -- 开启控制台窗口便于调试

    t.window.title  = "大话西游Ⅱ经典版 (LOVE2D)"
    t.window.icon   = "image/logo/logo.png"
    t.window.width  = 1024
    t.window.height = 720
    t.window.resizable = false
    t.window.vsync  = 1
    t.window.minwidth  = 1024
    t.window.minheight = 720

    t.modules.audio    = true
    t.modules.data     = true
    t.modules.event    = true
    t.modules.font     = true
    t.modules.graphics = true
    t.modules.image    = true
    t.modules.joystick = false
    t.modules.keyboard = true
    t.modules.math     = true
    t.modules.mouse    = true
    t.modules.physics  = false
    t.modules.sound    = true
    t.modules.system   = true
    t.modules.thread   = true
    t.modules.timer    = true
    t.modules.touch    = false
    t.modules.video    = true
    t.modules.window   = true
end
