-- love_main.lua: LOVE2D 入口文件
-- 接管 love.load / love.update / love.draw / love.quit 和键鼠事件
-- 支持双模式: game(正式游戏流程) / test(测试场景回退)

--------------------------------------------------------------------
-- 启动模式: "game" = 正式游戏流程, "test" = 测试场景
--------------------------------------------------------------------
local bootstrapMode = "game"

--------------------------------------------------------------------
-- 逻辑视口 (Sprint 1 渲染契约层)
-- 所有业务层使用逻辑坐标, 不直接读物理窗口尺寸
--------------------------------------------------------------------
local renderState = {
    logicalWidth  = 1024,
    logicalHeight = 720,
    windowWidth   = 1024,
    windowHeight  = 720,
    scale         = 1,
    offsetX       = 0,
    offsetY       = 0,
    debugOverlay  = false,
}

local function recalcViewport()
    local ww, wh = love.graphics.getDimensions()
    renderState.windowWidth  = ww
    renderState.windowHeight = wh
    local sx = ww / renderState.logicalWidth
    local sy = wh / renderState.logicalHeight
    renderState.scale = math.min(sx, sy)
    renderState.offsetX = math.floor((ww - renderState.logicalWidth  * renderState.scale) / 2)
    renderState.offsetY = math.floor((wh - renderState.logicalHeight * renderState.scale) / 2)
end

local function screenToLogical(sx, sy)
    local lx = (sx - renderState.offsetX) / renderState.scale
    local ly = (sy - renderState.offsetY) / renderState.scale
    return lx, ly
end

local function logicalToScreen(lx, ly)
    local sx = lx * renderState.scale + renderState.offsetX
    local sy = ly * renderState.scale + renderState.offsetY
    return sx, sy
end

local function beginLogicalFrame()
    love.graphics.push()
    love.graphics.translate(renderState.offsetX, renderState.offsetY)
    love.graphics.scale(renderState.scale)
end

local function endLogicalFrame()
    love.graphics.pop()
end

local function drawFallbackCursor(sx, sy)
    if not love or not love.graphics then
        return
    end
    love.graphics.push("all")
    love.graphics.origin()
    love.graphics.setScissor()
    love.graphics.setColor(0, 0, 0, 0.85)
    love.graphics.circle("fill", sx, sy, 6)
    love.graphics.setColor(1, 0.95, 0.55, 1)
    love.graphics.setLineWidth(2)
    love.graphics.line(sx - 10, sy, sx + 10, sy)
    love.graphics.line(sx, sy - 10, sx, sy + 10)
    love.graphics.circle("line", sx, sy, 8)
    love.graphics.pop()
end

-- 像素对齐: 所有绘制坐标统一取整
local function pixelAlign(x, y)
    return math.floor(x + 0.5), math.floor(y + 0.5)
end

-- 全局导出, 供 engine_compat 等模块访问
rawset(_G, "LOVE_RENDER_STATE", renderState)
rawset(_G, "LOVE_screenToLogical", screenToLogical)
rawset(_G, "LOVE_logicalToScreen", logicalToScreen)
rawset(_G, "LOVE_pixelAlign", pixelAlign)

--------------------------------------------------------------------
-- 前置: 确定项目根目录
--------------------------------------------------------------------
local sourceDir = love.filesystem.getSource()

-- 项目根目录 (绝对路径)，用于 io.open 等标准 Lua 文件操作
local rootDir = sourceDir or "."

-- 将 rootDir 添加到 package.path 以便 require 能找到脚本
package.path = table.concat({
    rootDir .. "/?.lua",
    rootDir .. "/?/init.lua",
    rootDir .. "/script/?.lua",
    rootDir .. "/script/?/init.lua",
    rootDir .. "/script/resources/?.lua",
    rootDir .. "/script/system_special/?.lua",
    rootDir .. "/script/global/?.lua",
    rootDir .. "/Core/Game/?.lua",
    rootDir .. "/Core/Game/?/init.lua",
    rootDir .. "/Core/Game/Extend/?.lua",
    rootDir .. "/Extend/?.lua",
    package.path,
}, ";")

package.cpath = table.concat({
    rootDir .. "/?.dll",
    rootDir .. "/Lib/?.dll",
    package.cpath,
}, ";")

--------------------------------------------------------------------
-- 全局变量 (业务代码期望这些存在)
--------------------------------------------------------------------
程序目录 = rootDir .. "/"

--------------------------------------------------------------------
-- 加载模块
--------------------------------------------------------------------
local bootstrap     = require("script.bootstrap.bootstrap")
local love_runtime  = require("script.runtime.love_runtime")
local input_adapter = require("script.runtime.input_adapter")
local engine_compat = require("script.runtime.engine_compat")
local ime_candidates = nil
do
    local ok, mod = pcall(require, "script.runtime.ime_candidates")
    if ok and type(mod) == "table" then
        ime_candidates = mod
    end
end

--------------------------------------------------------------------
-- 模块实例
--------------------------------------------------------------------
local runtime      = nil
local inputAdapter = nil
local currentScene = nil
local gameEntry    = nil  -- 正式游戏入口对象

--------------------------------------------------------------------
-- 探针日志 (使用 LOVE filesystem 避免 UTF-8 → ANSI 路径问题)
--------------------------------------------------------------------
local function writeProbe(text)
    -- 优先 love.filesystem (写到 save directory)
    local logLine = os.date("[%Y-%m-%d %H:%M:%S] ") .. tostring(text) .. "\r\n"
    local ok = pcall(function()
        love.filesystem.append("codex_love_probe.txt", logLine)
    end)
    if not ok then
        -- fallback: 写到 CWD
        local f = io.open("codex_love_probe.txt", "a")
        if f then f:write(logLine); f:close() end
    end
end

-- 自定义错误处理器: 将错误写入 probe 文件, 然后显示 LOVE 默认错误画面
local _origErrorHandler = love.errorhandler or love.errhand
function love.errorhandler(msg)
    writeProbe("[FATAL ERROR] " .. tostring(msg))
    writeProbe("[FATAL TRACE] " .. tostring(debug.traceback()))
    if _origErrorHandler then
        return _origErrorHandler(msg)
    end
end

--------------------------------------------------------------------
-- 正式游戏模式加载
--------------------------------------------------------------------
local function loadGameMode()
    writeProbe("[love_main] loadGameMode 开始")
    local ok, entry = pcall(require, "script.bootstrap.love_game_entry")
    if not ok or not entry then
        return false, tostring(entry)
    end
    local loadOk, loadErr = pcall(entry.load)
    if not loadOk then
        return false, tostring(loadErr)
    end
    gameEntry = entry
    writeProbe("[love_main] loadGameMode 成功, 进程=" .. tostring(rawget(_G, "tp") and tp.进程 or "nil"))
    return true
end

--------------------------------------------------------------------
-- 测试模式加载
--------------------------------------------------------------------
local function loadTestMode()
    writeProbe("[love_main] loadTestMode 开始")
    local ok, scene = pcall(require, "script.test.m4_scene")
    if ok and scene then
        currentScene = scene
        writeProbe("[love_main] m4_scene 加载成功")
    else
        writeProbe("[love_main] m4_scene 加载失败: " .. tostring(scene))
        ok, scene = pcall(require, "script.test.m3_scene")
        if ok and scene then currentScene = scene end
    end
    if currentScene and currentScene.load then
        local loadOk, loadErr = pcall(currentScene.load)
        if not loadOk then
            writeProbe("[love_main] scene.load 失败: " .. tostring(loadErr))
        end
    end
end

--------------------------------------------------------------------
-- 回退到测试模式
--------------------------------------------------------------------
local function fallbackToTestMode(reason)
    writeProbe("[love_main] fallback to test mode: " .. tostring(reason))
    bootstrapMode = "test"
    gameEntry = nil
    loadTestMode()
end

--------------------------------------------------------------------
-- love.load
--------------------------------------------------------------------
function love.load(arg)
    writeProbe("[love_main] love.load 开始, mode=" .. bootstrapMode)

    -- 0. 统一采样规则: 全局默认 nearest (像素风格, 避免 UI/地图混搭)
    love.graphics.setDefaultFilter("nearest", "nearest")

    -- 1. 初始化逻辑视口
    recalcViewport()

    -- 2. bootstrap 初始化脚本环境
    bootstrap.initEnvironment(rootDir)

    -- 2. 创建 runtime
    runtime = love_runtime.new()

    -- 3. 创建 input adapter
    inputAdapter = input_adapter.new()

    -- 4. 创建 engine compat 并挂到全局
    local 引擎对象 = engine_compat.create(runtime, inputAdapter)
    rawset(_G, "引擎", 引擎对象)

    -- 5. 安装全局缺失回调
    bootstrap.installGlobalFallback(引擎对象)

    -- 5.1 IME 候选词 provider（供聊天输入候选面板轮询）
    if type(rawget(_G, "libs")) ~= "table" then
        rawset(_G, "libs", {})
    end
    if ime_candidates and type(ime_candidates.getCandidates) == "function" then
        _G.libs.ime_candidates = ime_candidates
        rawset(_G, "ime_candidates", ime_candidates)
        writeProbe("[ime] candidate provider ready: script.runtime.ime_candidates")
    else
        writeProbe("[ime] candidate provider missing")
    end

    -- 6. 根据启动模式加载
    if bootstrapMode == "game" then
        local ok, err = loadGameMode()
        if not ok then
            -- 正式入口失败，回退到测试模式
            引擎对象.创建("大话西游Ⅱ经典版 (LOVE2D 测试回退)", 1024, 720, 60, true)
            fallbackToTestMode(err)
        end
    else
        引擎对象.创建("大话西游Ⅱ经典版 (LOVE2D 测试模式)", 1024, 720, 60, true)
        loadTestMode()
    end

    writeProbe("[love_main] love.load 完成, mode=" .. bootstrapMode)
end

--------------------------------------------------------------------
-- love.update
--------------------------------------------------------------------
function love.update(dt)
    -- 1. 刷新运行时帧时间
    if runtime then
        runtime:updateDeltaTime(dt)
    end

    -- 2. 刷新输入状态
    if inputAdapter then
        inputAdapter:beginFrame()
        local mx, my = love.mouse.getPosition()
        local lx, ly = screenToLogical(mx, my)
        inputAdapter:onMouseMoved(lx, ly)
    end

    -- 3. 驱动正式入口或测试场景
    if gameEntry and gameEntry.update then
        pcall(gameEntry.update, dt)
    elseif currentScene and currentScene.update then
        pcall(currentScene.update, dt)
    end

    -- 4. 调用全局更新函数 (业务代码可能注册了)
    if rawget(_G, "更新函数") and type(更新函数) == "function" then
        pcall(更新函数, dt)
    end
end

--------------------------------------------------------------------
-- love.draw
--------------------------------------------------------------------
function love.draw()
    -- 全部包裹在 pcall 中, 防止任何渲染错误导致进程退出
    local drawOk, drawErr = pcall(function()
        -- 1. 渲染清除 (在逻辑帧之前, 清除整个窗口)
        if 引擎 and 引擎.渲染清除 then
            引擎.渲染清除(0xFF000000)
        end

        -- 2. 开始逻辑帧 (translate + scale)
        beginLogicalFrame()

        -- 3. 驱动正式入口或测试场景
        if gameEntry and gameEntry.draw then
            gameEntry.draw()
        elseif currentScene and currentScene.draw then
            currentScene.draw()
        end

        -- 4. 调用全局渲染函数 (业务代码可能注册了)
        if rawget(_G, "渲染函数") and type(渲染函数) == "function" then
            渲染函数()
        end

        local mx, my = 0, 0
        if love and love.mouse and love.mouse.getPosition then
            mx, my = love.mouse.getPosition()
        end

        local hasInGameCursor = false
        local ctrl = rawget(_G, "tp")
        if ctrl and ctrl.鼠标 and type(ctrl.鼠标.显示) == "function" then
            hasInGameCursor = true
        end

        if not hasInGameCursor then
            drawFallbackCursor(mx, my)
        end

        -- 5. 结束逻辑帧
        endLogicalFrame()

        -- 6. 渲染调试覆盖层 (在逻辑帧之外, 用于显示坐标/缩放信息)
        if renderState.debugOverlay then
            local mx, my = love.mouse.getPosition()
            local lx, ly = screenToLogical(mx, my)
            love.graphics.setColor(0, 1, 0, 0.8)
            local info = string.format(
                "Scale:%.2f Offset:%d,%d Logical:%dx%d Mouse:%.0f,%.0f",
                renderState.scale, renderState.offsetX, renderState.offsetY,
                renderState.logicalWidth, renderState.logicalHeight, lx, ly
            )
            love.graphics.print(info, 4, 4)
            love.graphics.setColor(1, 1, 1, 1)
        end
    end)

    if not drawOk then
        writeProbe("[love_main] love.draw ERROR: " .. tostring(drawErr))
    end

    -- 帧末快照: 将当前输入状态存为 previous, 供下帧边沿检测
    if inputAdapter then
        inputAdapter:endFrame()
    end
end

--------------------------------------------------------------------
-- love.quit
--------------------------------------------------------------------
function love.quit()
    writeProbe("[love_main] love.quit 触发")

    -- 正式入口退出
    if gameEntry and gameEntry.onQuit then
        pcall(gameEntry.onQuit)
    end

    -- 场景退出
    if currentScene and currentScene.onQuit then
        pcall(currentScene.onQuit)
    end

    -- 引擎退出函数链
    if 引擎 and 引擎._exitHandler then
        pcall(引擎._exitHandler)
    end

    writeProbe("[love_main] love.quit 完成")
    return false  -- false = 允许退出
end

--------------------------------------------------------------------
-- 键鼠事件 → input_adapter
--------------------------------------------------------------------
function love.keypressed(key, scancode, isrepeat)
    if inputAdapter then
        inputAdapter:onKeyPressed(key)
    end
    -- F5: 快速进入主场景 (调试用)
    if key == "f5" then
        local ctrl = rawget(_G, "tp")
        if ctrl and ctrl.进程 ~= 4 then
            writeProbe("[F5] 快速进入主场景")
            local ok, flow = pcall(require, "script.bootstrap.love_flow_adapter")
            if ok and flow then
                flow.loadLocalRoleList()
                flow.enterRole(100001)
            end
        end
    end
    -- F6: 切换渲染调试覆盖层
    if key == "f6" then
        renderState.debugOverlay = not renderState.debugOverlay
    end
    if gameEntry and gameEntry.onKeyPressed then
        gameEntry.onKeyPressed(key)
    end
    if currentScene and currentScene.onKeyPressed then
        currentScene.onKeyPressed(key)
    end
end

function love.keyreleased(key, scancode)
    if inputAdapter then
        inputAdapter:onKeyReleased(key)
    end
end

function love.mousepressed(x, y, button, istouch, presses)
    -- 转换为逻辑坐标
    local lx, ly = screenToLogical(x, y)
    if inputAdapter then
        inputAdapter:onMousePressed(button)
    end
    if gameEntry and gameEntry.onMousePressed then
        gameEntry.onMousePressed(lx, ly, button)
    end
    if currentScene and currentScene.onMousePressed then
        currentScene.onMousePressed(lx, ly, button)
    end
end

function love.mousereleased(x, y, button, istouch, presses)
    local lx, ly = screenToLogical(x, y)
    if inputAdapter then
        inputAdapter:onMouseReleased(button)
    end
    if gameEntry and gameEntry.onMouseReleased then
        gameEntry.onMouseReleased(lx, ly, button)
    end
end

function love.mousemoved(x, y, dx, dy, istouch)
    -- 存储逻辑坐标到 inputAdapter
    local lx, ly = screenToLogical(x, y)
    if inputAdapter then
        inputAdapter:onMouseMoved(lx, ly)
    end
end

function love.wheelmoved(x, y)
    if inputAdapter then
        inputAdapter:onWheelMoved(y)
    end
end

function love.textinput(text)
    if inputAdapter then
        inputAdapter:onTextInput(text)
    end
end

-- M27: IME 组合态追踪 (中文输入法候选)
local _imeEditedProbeLogged = false
local function _handleTextEdited(text, start, length)
    if inputAdapter and type(inputAdapter.onTextEditing) == "function" then
        inputAdapter:onTextEditing(text, start, length)
        if not _imeEditedProbeLogged then
            _imeEditedProbeLogged = true
            writeProbe(string.format("[ime] textedited captured start=%s length=%s text=%s", tostring(start), tostring(length), tostring(text)))
        end
    end
end

-- LOVE 11.x 正式回调
function love.textedited(text, start, length)
    _handleTextEdited(text, start, length)
end

-- 兼容旧写法/历史分支
function love.textediting(text, start, length)
    _handleTextEdited(text, start, length)
end

function love.focus(focused)
    if 引擎 then
        if focused and 引擎._onFocusGain then
            pcall(引擎._onFocusGain)
        elseif not focused and 引擎._onFocusLost then
            pcall(引擎._onFocusLost)
        end
    end
end

--------------------------------------------------------------------
-- 窗口大小变化时重算逻辑视口
--------------------------------------------------------------------
function love.resize(w, h)
    recalcViewport()
    writeProbe(string.format("[love_main] resize %dx%d scale=%.2f", w, h, renderState.scale))
end
