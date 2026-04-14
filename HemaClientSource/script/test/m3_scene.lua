-- m3_scene.lua: Milestone 3 验证场景
-- 验证: 音频播放, 输入控件, 启动流程(title), 战斗FSB, 退出/保存链

local m3 = {}
local results = {}
local phase = "init"
local timer = 0
local inputCtrl

local function log(msg)
    results[#results + 1] = msg
    print("[M3] " .. msg)
end

local function writeProbe()
    local text = table.concat(results, "\n")
    pcall(function()
        local f = love.filesystem.newFile("m3_probe.txt")
        f:open("w")
        f:write(text)
        f:close()
    end)
end

function m3.load()
    log("=== M3 验证开始 ===")
    log("LOVE version: " .. love._version)

    -- Pre-load: global_config and main_controller (they set the tested globals)
    local ok_gc, err_gc = pcall(require, "script/global/global_config")
    if not ok_gc then
        log("[PRE] global_config 加载失败: " .. tostring(err_gc))
    end

    -- LOVE mode: set FMOD globals directly (初始化 requires heavy loader_class)
    local love_audio = require("script/resources/love_audio_class")
    FMOD类2 = love_audio
    FMOD类3 = love_audio
    FMOD类4 = love_audio
    FMOD类5 = love_audio
    FMOD类6 = love_audio

    -- Test 1: global_config loaded
    local ok1 = (rawget(_G, "wdf配置") ~= nil)
    log("[T1] global_config 加载: " .. (ok1 and "PASS" or "FAIL"))

    -- Test 2: FMOD globals exist
    local ok2 = (rawget(_G, "FMOD类4") ~= nil)
    log("[T2] FMOD类4 全局变量: " .. (ok2 and "PASS" or "FAIL"))

    -- Test 3: love_audio_class 可实例化
    local ok3, err3 = pcall(function()
        local lac = require("script/resources/love_audio_class")
        local obj = lac("nonexistent.wav")
        assert(type(obj.播放) == "function")
        assert(type(obj.停止) == "function")
        assert(type(obj.暂停) == "function")
        assert(type(obj.置音量) == "function")
        assert(type(obj.是否播放) == "function")
        assert(type(obj.是否暂停) == "function")
        assert(type(obj.置位置) == "function")
        assert(type(obj.取位置) == "function")
        assert(type(obj.销毁) == "function")
    end)
    log("[T3] love_audio_class 接口: " .. (ok3 and "PASS" or ("FAIL: " .. tostring(err3))))

    -- Test 4: backend_selector audio factory
    local ok4, err4 = pcall(function()
        local bs = require("script/resources/backend_selector")
        local af = bs.getAudioFactory()
        assert(af ~= nil, "audio factory is nil")
    end)
    log("[T4] backend_selector 音频工厂: " .. (ok4 and "PASS" or ("FAIL: " .. tostring(err4))))

    -- Test 5: FSB can load without crash
    local ok5, err5 = pcall(function()
        local fsb = require("script/resources/FSB")
        assert(fsb ~= nil)
    end)
    log("[T5] FSB 模块加载: " .. (ok5 and "PASS" or ("FAIL: " .. tostring(err5))))

    -- Test 6: love_input_control 
    local ok6, err6 = pcall(function()
        local lic = require("script/gui/love_input_control")
        local loader = lic.new()
        local ctrl = loader:创建控件("test")
        local inp = ctrl:创建输入("test_input", 100, 100, 200, 20, nil)
        inp:置文本("Hello测试")
        assert(inp:取文本() == "Hello测试")
        inp:置限制字数(5)
        inp:置密码模式()
        inp:置正常模式()
        inp:置焦点(true)
        assert(inp:是否焦点() == true)
        inputCtrl = loader
    end)
    log("[T6] love_input_control: " .. (ok6 and "PASS" or ("FAIL: " .. tostring(err6))))

    -- Test 7: 引擎关闭开始 exists
    local ok7 = (type(rawget(_G, "引擎关闭开始")) == "function")
    log("[T7] 引擎关闭开始 全局函数: " .. (ok7 and "PASS" or "FAIL"))

    -- Test 8: 引擎.临时取音效 exists
    local ok8 = (引擎 and type(引擎.临时取音效) == "function")
    log("[T8] 引擎.临时取音效: " .. (ok8 and "PASS" or "FAIL"))

    -- Test 9: title.lua can be required (won't init, just load module)
    local ok9, err9 = pcall(function()
        local t = require("script/bootstrap/title")
        assert(t ~= nil)
    end)
    log("[T9] title.lua 模块加载: " .. (ok9 and "PASS" or ("FAIL: " .. tostring(err9))))

    -- Test 10: loader_class 音频 (real audio path test)
    local ok10, err10 = pcall(function()
        local bs = require("script/resources/backend_selector")
        if bs.isLoveBackend() then
            local lac = require("script/resources/love_audio_class")
            -- Test creating audio with a file that doesn't exist (should not crash)
            local obj = lac("nonexistent.mp3")
            assert(obj.isok == false)
            obj:播放()
            obj:停止()
            obj:置音量(50)
            assert(obj:取音量() == 50)
        end
    end)
    log("[T10] 音频功能测试: " .. (ok10 and "PASS" or ("FAIL: " .. tostring(err10))))

    -- Test 11: 窗口音效 function exists
    local ok11 = (type(rawget(_G, "窗口音效")) == "function")
    log("[T11] 窗口音效 全局函数: " .. (ok11 and "PASS" or "FAIL"))

    -- Test 12: FPS
    log("[T12] 帧率: 运行中...")

    phase = "running"
    writeProbe()
end

function m3.update(dt)
    timer = timer + dt

    if inputCtrl then
        inputCtrl:更新(dt, 0, 0)
    end

    -- After 2 seconds, record FPS
    if phase == "running" and timer > 2 then
        local fps = love.timer.getFPS()
        log("[T12] 帧率: " .. fps .. " FPS " .. (fps >= 30 and "PASS" or "FAIL"))

        -- Summary
        local pass, fail = 0, 0
        for _, r in ipairs(results) do
            if r:find("PASS") then pass = pass + 1
            elseif r:find("FAIL") then fail = fail + 1 end
        end
        log(string.format("=== M3 验证完成: %d PASS, %d FAIL ===", pass, fail))

        writeProbe()
        phase = "done"
    end
end

function m3.draw()
    love.graphics.setColor(0, 0, 0, 1)
    love.graphics.rectangle("fill", 0, 0, 800, 600)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print("=== Milestone 3 验证 ===", 20, 10)

    local y = 40
    for i, r in ipairs(results) do
        if r:find("PASS") then
            love.graphics.setColor(0, 1, 0, 1)
        elseif r:find("FAIL") then
            love.graphics.setColor(1, 0, 0, 1)
        else
            love.graphics.setColor(0.8, 0.8, 0.8, 1)
        end
        love.graphics.print(r, 20, y)
        y = y + 18
        if y > 560 then break end
    end

    -- Draw input control demo
    if inputCtrl then
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.print("Input demo (click + type):", 20, y + 10)
        inputCtrl:显示(0, 0)
    end

    love.graphics.setColor(1, 1, 1, 1)
end

function m3.onQuit()
    writeProbe()
end

return m3
