-- engine_compat.lua: 向旧业务暴露 引擎.XXX 接口的 LOVE 兼容层
-- 对未实现接口统一报警，不允许静默失败

local engine_compat = {}

local _stubLogged = {}
local function logStub(name)
    if not _stubLogged[name] then
        _stubLogged[name] = true
        local f = io.open("./codex_runtime_probe.txt", "a")
        if f then
            f:write(os.date("[%Y-%m-%d %H:%M:%S] "), "[engine_compat] stub调用: ", name, "\r\n")
            f:close()
        end
    end
end

function engine_compat.create(runtime, inputAdapter)
    local 引擎 = {}

    -- 基础字段
    引擎.宽度 = 1024
    引擎.高度 = 720
    引擎.宽度2 = 512
    引擎.高度2 = 360
    引擎.宽度3 = 1524
    引擎.高度3 = 1220
    引擎.是否全屏 = false
    引擎.场景 = nil
    引擎.标题 = ""
    引擎.原始标题 = ""
    引擎._runtime = runtime
    引擎._input = inputAdapter
    引擎._inputAdapter = inputAdapter
    引擎._exitHandler = nil
    引擎._frameTime = 0

    -- class 全局函数兼容 (项目中的 class 由 astart_class.lua 加载)
    -- 读配置兼容
    if rawget(_G, "读配置") == nil then
        rawset(_G, "读配置", function(path, section, key)
            -- 简单 ini 读取兼容
            local f = io.open(path, "r")
            -- LOVE mode: also try source-relative path
            if not f and love and love.filesystem then
                local src = love.filesystem.getSource() or "."
                local relPath = path:gsub("^%./", "")
                f = io.open(src .. "/" .. relPath, "r")
            end
            if not f then return "0" end
            local currentSection = nil
            for line in f:lines() do
                local sec = line:match("^%[([^%]]+)%]")
                if sec then currentSection = sec end
                if currentSection == section then
                    local k, v = line:match("^([^=]+)=(.*)$")
                    if k and k:match("^%s*(.-)%s*$") == key then
                        f:close()
                        return v:match("^%s*(.-)%s*$")
                    end
                end
            end
            f:close()
            return "0"
        end)
    end

    ----------------------------------------------------------------
    -- 创建
    ----------------------------------------------------------------
    function 引擎.创建(标题, 宽度, 高度, 帧率, 鼠标)
        引擎.标题 = 标题 or "LOVE2D Game"
        引擎.原始标题 = 引擎.标题
        引擎.宽度 = 宽度 or 800
        引擎.高度 = 高度 or 600
        引擎.宽度2 = 引擎.宽度 / 2
        引擎.高度2 = 引擎.高度 / 2
        引擎.宽度3 = 引擎.宽度 + 500
        引擎.高度3 = 引擎.高度 + 500
        引擎.是否全屏 = false

        runtime:createWindow(标题, 宽度, 高度, 帧率, 鼠标)

        if rawget(_G, "引擎创建完成") and type(引擎创建完成) == "function" then
            引擎创建完成()
        end

        return 引擎
    end

    setmetatable(引擎, {__call = function(t, ...)
        return t.创建(...)
    end})

    ----------------------------------------------------------------
    -- 窗口控制
    ----------------------------------------------------------------
    function 引擎.关闭()
        if 引擎._exitHandler then
            pcall(引擎._exitHandler)
        end
        love.event.quit()
    end

    function 引擎.置标题(v)
        引擎.标题 = v or 引擎.标题
        runtime:setTitle(引擎.标题)
    end

    function 引擎.置新标题(v)
        引擎.标题 = v or 引擎.标题
        runtime:setTitle(引擎.标题)
    end

    function 引擎.置图标(v)
        runtime:setIcon(v)
    end

    function 引擎.垂直同步(v)
        runtime:setVsync(v)
    end

    function 引擎.置全屏()
        引擎.是否全屏 = not 引擎.是否全屏
        -- LOVE2D fullscreen toggle
        love.window.setFullscreen(引擎.是否全屏)
        return 引擎.是否全屏
    end

    function 引擎.置宽高(k, g)
        引擎.宽度 = k or 800
        引擎.高度 = g or 600
        引擎.宽度2 = 引擎.宽度 / 2
        引擎.高度2 = 引擎.高度 / 2
        引擎.宽度3 = 引擎.宽度 + 500
        引擎.高度3 = 引擎.高度 + 500
        runtime:resize(引擎.宽度, 引擎.高度)
    end

    function 引擎.置宽度(v)
        引擎.宽度 = v or 800
        引擎.宽度2 = 引擎.宽度 / 2
    end

    function 引擎.置高度(v)
        引擎.高度 = v or 600
        引擎.高度2 = 引擎.高度 / 2
    end

    ----------------------------------------------------------------
    -- 渲染
    ----------------------------------------------------------------
    function 引擎.渲染开始(tex)
        if tex and tex._canvas then
            love.graphics.setCanvas(tex._canvas)
        end
        runtime:setTitle(引擎.标题)
    end

    function 引擎.渲染结束()
        love.graphics.setCanvas()
    end

    function 引擎.渲染清除(v)
        runtime:clearFrame(v)
    end

    -- 绘制辅助
    function 引擎.画线(x1, y1, x2, y2, color)
        if color then
            local r = math.floor(color / 0x10000) % 256
            local g = math.floor(color / 0x100) % 256
            local b = color % 256
            love.graphics.setColor(r/255, g/255, b/255, 1)
        end
        love.graphics.line(x1, y1, x2, y2)
        love.graphics.setColor(1, 1, 1, 1)
    end

    function 引擎.画矩形(x1, y1, x2, y2, color)
        if color then
            local r = math.floor(color / 0x10000) % 256
            local g = math.floor(color / 0x100) % 256
            local b = color % 256
            love.graphics.setColor(r/255, g/255, b/255, 1)
        end
        love.graphics.rectangle("fill", x1, y1, x2 - x1, y2 - y1)
        love.graphics.setColor(1, 1, 1, 1)
    end

    function 引擎.置区域(x1, y1, x2, y2)
        love.graphics.setScissor(x1, y1, x2 - x1, y2 - y1)
    end

    function 引擎.截图(file, 格式)
        local screenshot = love.graphics.captureScreenshot(file or "screenshot.png")
    end

    ----------------------------------------------------------------
    -- 退出
    ----------------------------------------------------------------
    function 引擎.置退出函数(v)
        引擎._exitHandler = v
        runtime:setExitHandler(v)
    end

    ----------------------------------------------------------------
    -- 输入 (polling via input_adapter)
    ----------------------------------------------------------------
    function 引擎.取鼠标坐标(类)
        -- 返回逻辑坐标 (已在 love_main 中转换)
        local x, y = inputAdapter:getMousePosition()
        if 类 then
            return {x = x, y = y}
        end
        return x, y
    end

    ----------------------------------------------------------------
    -- 逻辑视口 API (Sprint 1 渲染契约层)
    ----------------------------------------------------------------
    function 引擎.取逻辑宽高()
        local rs = rawget(_G, "LOVE_RENDER_STATE")
        if rs then return rs.logicalWidth, rs.logicalHeight end
        return 引擎.宽度, 引擎.高度
    end

    function 引擎.取逻辑鼠标坐标()
        -- inputAdapter 已存储逻辑坐标
        return inputAdapter:getMousePosition()
    end

    function 引擎.屏幕坐标转逻辑坐标(x, y)
        local fn = rawget(_G, "LOVE_screenToLogical")
        if fn then return fn(x, y) end
        return x, y
    end

    function 引擎.逻辑坐标转屏幕坐标(x, y)
        local fn = rawget(_G, "LOVE_logicalToScreen")
        if fn then return fn(x, y) end
        return x, y
    end

    function 引擎.像素对齐(x, y)
        local fn = rawget(_G, "LOVE_pixelAlign")
        if fn then return fn(x, y) end
        return math.floor(x + 0.5), math.floor(y + 0.5)
    end

    function 引擎.取缩放值()
        local rs = rawget(_G, "LOVE_RENDER_STATE")
        if rs then return rs.scale end
        return 1
    end

    function 引擎.显示渲染调试信息(v)
        local rs = rawget(_G, "LOVE_RENDER_STATE")
        if rs then rs.debugOverlay = (v ~= false) end
    end

    function 引擎.导出渲染状态()
        local rs = rawget(_G, "LOVE_RENDER_STATE")
        if not rs then return {} end
        return {
            logicalWidth  = rs.logicalWidth,
            logicalHeight = rs.logicalHeight,
            windowWidth   = rs.windowWidth,
            windowHeight  = rs.windowHeight,
            scale         = rs.scale,
            offsetX       = rs.offsetX,
            offsetY       = rs.offsetY,
        }
    end

    function 引擎.取鼠标滚轮()
        return inputAdapter:getWheelDelta()
    end

    -- GGE mouse buttons: 0x00=left,0x01=right,0x02=middle
    -- LOVE mouse buttons: 1=left,2=right,3=middle → offset +1
    local function _mapBtn(v) return (v or 0) + 1 end

    function 引擎.鼠标按下(v)
        return inputAdapter:isMousePressed(_mapBtn(v))
    end

    function 引擎.鼠标按住(v)
        return inputAdapter:isMouseDown(_mapBtn(v))
    end

    function 引擎.鼠标弹起(v)
        return inputAdapter:isMouseReleased(_mapBtn(v))
    end

    function 引擎.按键按下(v)
        return inputAdapter:isKeyPressed(v)
    end

    function 引擎.按键按住(v)
        return inputAdapter:isKeyDown(v)
    end

    function 引擎.按键弹起(v)
        return inputAdapter:isKeyReleased(v)
    end

    function 引擎.取按下键值()
        -- Return first pressed key this frame
        for k, v in pairs(inputAdapter.currentKeys) do
            if v and not inputAdapter.previousKeys[k] then
                return k
            end
        end
        return nil
    end

    function 引擎.取输入字符()
        local buf = inputAdapter:consumeTextBuffer()
        if buf and buf ~= "" then return buf end
        return nil
    end

    ----------------------------------------------------------------
    -- 帧时间
    ----------------------------------------------------------------
    function 引擎.取帧时间()
        return runtime:getDeltaTime()
    end

    function 引擎.取游戏时间()
        return love.timer.getTime()
    end

    function 引擎.取时间戳()
        return love.timer.getTime() * 1000
    end

    ----------------------------------------------------------------
    -- 随机数
    ----------------------------------------------------------------
    function 引擎.置随机种子(v)
        math.randomseed(v or os.time())
    end

    function 引擎.取随机整数(a, b)
        return math.random(a, b)
    end

    function 引擎.取随机小数(a, b)
        return a + math.random() * (b - a)
    end

    ----------------------------------------------------------------
    -- INI 读写兼容
    ----------------------------------------------------------------
    引擎._iniPath = nil
    引擎._iniData = {}

    function 引擎.置ini(v)
        引擎._iniPath = v
        引擎._iniData = {}
        if v then
            local f = io.open(v, "r")
            if not f and love and love.filesystem then
                local src = love.filesystem.getSource() or "."
                f = io.open(src .. "/" .. v:gsub("^%./", ""), "r")
            end
            if f then
                local sec = ""
                for line in f:lines() do
                    local s = line:match("^%[([^%]]+)%]")
                    if s then sec = s; 引擎._iniData[sec] = 引擎._iniData[sec] or {} end
                    local k, val = line:match("^([^=]+)=(.*)$")
                    if k and sec ~= "" then
                        引擎._iniData[sec][k:match("^%s*(.-)%s*$")] = val:match("^%s*(.-)%s*$")
                    end
                end
                f:close()
            end
        end
        return 引擎
    end

    function 引擎.读ini(section, key)
        if 引擎._iniData[section] then
            return 引擎._iniData[section][key]
        end
        return nil
    end

    function 引擎.写ini(section, key, value)
        if not 引擎._iniPath then return end
        引擎._iniData[section] = 引擎._iniData[section] or {}
        引擎._iniData[section][key] = tostring(value or "")
        -- 写回文件
        local f = io.open(引擎._iniPath, "w")
        if not f and love and love.filesystem then
            -- 写到 love.filesystem save 目录
            local content = ""
            for sec, kv in pairs(引擎._iniData) do
                content = content .. "[" .. sec .. "]\n"
                for k, v in pairs(kv) do
                    content = content .. k .. "=" .. v .. "\n"
                end
            end
            love.filesystem.write("config_save.ini", content)
            return
        end
        if f then
            for sec, kv in pairs(引擎._iniData) do
                f:write("[" .. sec .. "]\n")
                for k, v in pairs(kv) do
                    f:write(k .. "=" .. v .. "\n")
                end
            end
            f:close()
        end
    end

    ----------------------------------------------------------------
    -- 资源兼容 stub
    ----------------------------------------------------------------
    function 引擎.文件是否存在(v)
        if not v then return false end
        local f = io.open(v, "rb")
        if f then f:close(); return true end
        return false
    end

    function 引擎.添加资源(v, p)
        logStub("添加资源")
        return true
    end

    function 引擎.删除资源(v)
        logStub("删除资源")
    end

    function 引擎.添加资源路径(v)
        logStub("添加资源路径")
    end

    ----------------------------------------------------------------
    -- 视频 (LOVE Theora .ogv 支持)
    ----------------------------------------------------------------
    引擎._video = nil
    引擎._videoSource = nil

    function 引擎.载入视频(v)
        if not v then return false end
        -- 尝试加载 .ogv 视频（LOVE2D 原生支持 Theora）
        local ok, video = pcall(love.graphics.newVideo, v)
        if ok and video then
            引擎._video = video
            引擎._videoSource = video:getSource()
            return true
        end
        -- 如果路径不是 .ogv，尝试替换扩展名
        local ogvPath = v:gsub("%.[^%.]+$", ".ogv")
        if ogvPath ~= v then
            ok, video = pcall(love.graphics.newVideo, ogvPath)
            if ok and video then
                引擎._video = video
                引擎._videoSource = video:getSource()
                return true
            end
        end
        logStub("载入视频(" .. tostring(v) .. ")")
        return false
    end

    function 引擎.播放视频()
        if 引擎._video then
            引擎._video:play()
        end
    end

    function 引擎.暂停视频()
        if 引擎._video then
            引擎._video:pause()
        end
    end

    function 引擎.停止视频()
        if 引擎._video then
            引擎._video:pause()
            引擎._video:rewind()
        end
    end

    function 引擎.显示视频()
        if 引擎._video then
            love.graphics.draw(引擎._video, 0, 0)
        end
    end

    function 引擎.显示视频_高级(x, y, w, h)
        if 引擎._video then
            local vw = 引擎._video:getWidth()
            local vh = 引擎._video:getHeight()
            local sx = (w or 引擎.宽度) / vw
            local sy = (h or 引擎.高度) / vh
            love.graphics.draw(引擎._video, x or 0, y or 0, 0, sx, sy)
        end
    end

    function 引擎.视频是否播放()
        if 引擎._video then
            return 引擎._video:isPlaying()
        end
        return false
    end

    function 引擎.取视频时间()
        if 引擎._video and 引擎._videoSource then
            return 引擎._videoSource:tell()
        end
        return 0
    end

    function 引擎.置视频音量(v)
        if 引擎._videoSource then
            引擎._videoSource:setVolume(v or 1)
        end
    end

    ----------------------------------------------------------------
    -- 其他 stub
    ----------------------------------------------------------------
    function 引擎.运行(v)
        logStub("运行")
        return false
    end

    function 引擎.写日志(t)
        logStub("写日志")
    end

    function 引擎.取窗口句柄()
        logStub("取窗口句柄")
        return nil
    end

    function 引擎.是否在窗口内()
        return true
    end

    function 引擎.置鼠标(鼠标)
        love.mouse.setVisible(false)
    end

    引擎._cursors = {}
    function 引擎.置鼠标样式(样式)
        if not 样式 then
            love.mouse.setCursor()
            return
        end
        -- 支持 LOVE 内建光标类型
        local cursorMap = {
            ["arrow"] = "arrow", ["箭头"] = "arrow",
            ["hand"] = "hand", ["手"] = "hand",
            ["ibeam"] = "ibeam", ["文本"] = "ibeam",
            ["wait"] = "wait", ["等待"] = "wait",
            ["crosshair"] = "crosshair", ["十字"] = "crosshair",
            ["sizens"] = "sizens", ["sizewe"] = "sizewe",
            ["sizenesw"] = "sizenesw", ["sizenwse"] = "sizenwse",
            ["no"] = "no", ["禁止"] = "no",
        }
        local mapped = cursorMap[样式]
        if mapped then
            if not 引擎._cursors[mapped] then
                引擎._cursors[mapped] = love.mouse.getSystemCursor(mapped)
            end
            love.mouse.setCursor(引擎._cursors[mapped])
        end
    end

    function 引擎.置纹理过滤(v)
        if v then
            love.graphics.setDefaultFilter("linear", "linear")
        else
            love.graphics.setDefaultFilter("nearest", "nearest")
        end
    end

    function 引擎.置变换矩阵(x, y, dx, dy, rot, hscale, vscale)
        love.graphics.push()
        love.graphics.translate(x or 0, y or 0)
        if rot and rot ~= 0 then
            love.graphics.rotate(rot)
        end
        if hscale or vscale then
            love.graphics.scale(hscale or 1, vscale or hscale or 1)
        end
        if dx or dy then
            love.graphics.translate(dx or 0, dy or 0)
        end
    end

    function 引擎.恢复变换矩阵()
        love.graphics.pop()
    end

    function 引擎.截图到纹理(tex)
        logStub("截图到纹理")
    end

    function 引擎.置Shader(tex)
        logStub("置Shader")
        return tex
    end

    function 引擎.置消息函数(v)
        -- 消息函数在 LOVE 模式无直接意义
    end

    function 引擎.置输入函数(v)
        -- 输入函数在 LOVE 模式由 textinput 替代
    end

    function 引擎.置鼠标函数(v)
        -- 鼠标函数在 LOVE 模式由 mouse callbacks 替代
    end

    function 引擎.置失去焦点函数(v)
        引擎._onFocusLost = v
    end

    function 引擎.置获得焦点函数(v)
        引擎._onFocusGain = v
    end

    ----------------------------------------------------------------
    -- 音频兼容 (sound_library 会覆盖 临时取音效)
    ----------------------------------------------------------------
    function 引擎.临时取音效(动作, 类型, 模型, 法术)
        -- M27: 返回一个简易音效包装, 允许业务代码调用 播放/停止 而不崩溃
        return {
            播放 = function() end,
            停止 = function() end,
            暂停 = function() end,
            恢复 = function() end,
            是否播放 = function() return false end,
            置音量 = function() end,
            取音量 = function() return 0 end,
        }
    end

    -- M27: IME 组合态查询
    function 引擎.取输入法组合态()
        if 引擎._inputAdapter and type(引擎._inputAdapter.getIMEComposition) == "function" then
            return 引擎._inputAdapter:getIMEComposition()
        end
        return "", 0, 0
    end

    ----------------------------------------------------------------
    -- 全局退出函数 (title/exit 等场景调用)
    ----------------------------------------------------------------
    rawset(_G, "引擎关闭开始", function()
        pcall(function()
            if rawget(_G, "单机保存退出位置") then
                单机保存退出位置()
            end
        end)
        引擎.关闭()
    end)

    if not rawget(_G, "单机保存退出位置") then
        rawset(_G, "单机保存退出位置", function()
            -- stub: 实际保存逻辑在 Main.lua 加载后由 sqlite_repository 提供
        end)
    end

    return 引擎
end

return engine_compat
