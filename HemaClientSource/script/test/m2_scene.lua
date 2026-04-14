-- m2_scene.lua: 第二里程碑验证场景
-- 验证: 资源加载、WAS动画显示、字体渲染、GUI骨架
local m2 = {}

local probeLines = {}
local function probe(msg)
    local line = os.date("[%H:%M:%S] ") .. tostring(msg)
    table.insert(probeLines, line)
    print("[M2] " .. msg)
end

local function flushProbe()
    pcall(function()
        love.filesystem.write("m2_probe.txt", table.concat(probeLines, "\r\n") .. "\r\n")
    end)
end

-- 模块引用 (load 阶段赋值)
local 资源       -- loader_class instance
local 动画       -- animation_resource instance (if loaded)
local 字体       -- love_text_class font
local gui_mgr    -- love_gui_manager
local gui_ctrl   -- love_gui_control (test button)
local loadError  -- 加载错误信息

function m2.load()
    probe("===== M2 验证场景启动 =====")

    -- 1) 加载全局配置 (提供 ARGB, wdf配置, 生成XY 等全局)
    local ok, err = pcall(require, "script/global/global_config")
    if ok then
        probe("global_config 加载成功, wdf配置=" .. tostring(wdf配置))
    else
        probe("global_config 加载失败: " .. tostring(err))
        loadError = "global_config: " .. tostring(err)
        flushProbe()
        return
    end

    -- 2) 测试 loader_class (WDF 资源加载)
    ok, err = pcall(function()
        local loader_cls = require("script/resources/loader_class")
        -- loader_class 构造需要一个 self-like 表
        local host = {}
        资源 = loader_cls(host)
        资源:打开()
        probe("loader_class 打开成功, WDF数量=" .. tostring(#资源.files))
    end)
    if not ok then
        probe("loader_class 失败: " .. tostring(err))
    end

    -- 3) 测试 WAS 动画加载 (emoji: dhbq.wdf hash 0x00000001)
    if 资源 then
        ok, err = pcall(function()
            local anim_res = require("script/resources/animation_resource")
            local wdfData, wdfSize = 资源.wdf["dhbq.wdf"]:读数据(0x00000001)
            if wdfData then
                动画 = anim_res(wdfData, wdfSize)
                probe("WAS 动画加载成功, 帧数=" .. tostring(动画.帧数 or "?") .. ", 数量=" .. tostring(动画.数量 or "?"))
            else
                probe("WAS 数据读取返回 nil")
            end
        end)
        if not ok then
            probe("WAS 动画加载失败: " .. tostring(err))
        end
    end

    -- 4) 测试 love_text_class 字体
    ok, err = pcall(function()
        local ltc = require("script/resources/love_text_class")
        字体 = ltc.创建("default", 16)
        if 字体 then
            字体:置内容("M2 里程碑验证: LOVE2D 渲染")
            字体:置坐标(10, 10)
            字体:置颜色(0xFFFFFF00)
            probe("love_text_class 创建成功")
        end
    end)
    if not ok then
        probe("love_text_class 失败: " .. tostring(err))
    end

    -- 5) 测试 GUI 骨架
    ok, err = pcall(function()
        local LoveGUIControl = require("script/gui/love_gui_control")
        local LoveGUIManager = require("script/gui/love_gui_manager")
        gui_mgr = LoveGUIManager
        gui_mgr:初始化()
        -- 创建一个可见的测试按钮
        gui_ctrl = LoveGUIControl()
        gui_ctrl:置ID(1)
        gui_ctrl:置坐标(300, 400)
        gui_ctrl:置宽度(120)
        gui_ctrl:置高度(40)
        gui_ctrl:是否可见(true)
        gui_mgr:取主控件():添加子控件(gui_ctrl)
        probe("GUI 骨架初始化成功")
    end)
    if not ok then
        probe("GUI 骨架失败: " .. tostring(err))
    end

    probe("===== M2 load 完成 =====")
    flushProbe()
end

-- 内部帧计时
local elapsed = 0

function m2.update(dt)
    elapsed = elapsed + dt

    -- 推进动画帧
    if 动画 then
        pcall(动画.更新, 动画, dt, nil, nil)
    end

    -- GUI 更新
    if gui_mgr then
        pcall(gui_mgr.更新, gui_mgr, dt)
    end

    -- 5秒后自动刷新探针并截图记录
    if elapsed > 5 and elapsed < 5.1 then
        probe("5秒心跳, FPS=" .. tostring(love.timer.getFPS()))
        flushProbe()
    end
end

function m2.draw()
    love.graphics.clear(0.15, 0.15, 0.2, 1)

    -- 标题文字
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print("=== Milestone 2 Verification ===", 10, 560)
    love.graphics.print("FPS: " .. love.timer.getFPS(), 700, 560)

    -- 字体对象显示
    if 字体 and 字体.显示 then
        pcall(字体.显示, 字体)
    end

    -- 动画显示
    if 动画 then
        pcall(function()
            动画:显示(400, 300)
        end)
        -- 标注
        love.graphics.setColor(0, 1, 0, 1)
        love.graphics.print("WAS Animation (dhbq.wdf #1)", 300, 240)
    else
        love.graphics.setColor(1, 0, 0, 1)
        love.graphics.print("[Animation not loaded]", 300, 300)
    end

    -- GUI 按钮区域
    if gui_ctrl then
        local x, y = gui_ctrl:取坐标()
        local w = gui_ctrl:取宽度()
        local h = gui_ctrl:取高度()
        love.graphics.setColor(0.3, 0.3, 0.8, 1)
        love.graphics.rectangle("fill", x, y, w, h)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.print("GUI Button", x + 10, y + 12)
    end

    -- GUI 管理器显示
    if gui_mgr and gui_mgr.显示 then
        pcall(gui_mgr.显示, gui_mgr)
    end

    -- 错误信息
    if loadError then
        love.graphics.setColor(1, 0, 0, 1)
        love.graphics.print("LOAD ERROR: " .. loadError, 10, 40)
    end

    -- 探针概要
    love.graphics.setColor(0.7, 0.7, 0.7, 1)
    local startY = 70
    for i = 1, math.min(#probeLines, 15) do
        love.graphics.print(probeLines[i], 10, startY + (i - 1) * 16)
    end
end

function m2.onKeyPressed(key)
    if key == "escape" then
        probe("ESC 退出")
        flushProbe()
        love.event.quit()
    elseif key == "f5" then
        probe("F5 刷新探针")
        flushProbe()
    end
end

function m2.onMousePressed(x, y, button)
    -- 测试 GUI 点击
    if gui_ctrl then
        local hit = gui_ctrl:检查点(x, y)
        if hit then
            probe("GUI 按钮被点击 (" .. x .. "," .. y .. ")")
            flushProbe()
        end
    end
end

return m2
