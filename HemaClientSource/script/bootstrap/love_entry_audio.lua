local audio_runtime = {}

function audio_runtime.new(deps)
    deps = deps or {}
    local runtime = {}
    local bgmSource = nil
    local bgmPath = nil
    local battleBgmSource = nil

    local function log(text)
        local writer = deps.writeProbe
        if type(writer) == "function" then
            writer(text)
        end
    end

    local function isValidationMode()
        if type(deps.isValidationMode) == "function" then
            return deps.isValidationMode() == true
        end
        return deps.validationMode == true
    end

    function runtime.playBGM(bgmPathOverride)
        if isValidationMode() then
            return
        end
        local resolveMapBgmPath = deps.resolveMapBgmPath
        local fallbackPath = type(resolveMapBgmPath) == "function" and resolveMapBgmPath() or "wdf/audio/主题.mp3"
        local bgmPathResolved = type(bgmPathOverride) == "string" and bgmPathOverride ~= "" and bgmPathOverride or fallbackPath

        if bgmSource then
            if bgmPath == bgmPathResolved then
                local status = nil
                if type(bgmSource.getStatus) == "function" then
                    pcall(function()
                        status = bgmSource:getStatus()
                    end)
                end
                if status == nil or tostring(status) ~= "playing" then
                    pcall(function()
                        bgmSource:play()
                    end)
                end
                return
            end
            pcall(function()
                bgmSource:stop()
            end)
            bgmSource = nil
        end

        local loveRef = deps.love or love
        local ok, src = pcall(function()
            return loveRef.audio.newSource(bgmPathResolved, "stream")
        end)
        if ok and src then
            src:setLooping(true)
            src:setVolume(0.5)
            src:play()
            bgmSource = src
            bgmPath = bgmPathResolved
            log("[audio] BGM 开始播放: " .. tostring(bgmPathResolved))
        else
            log("[audio] BGM 加载失败: " .. tostring(bgmPathResolved) .. " / " .. tostring(src))
        end
    end

    function runtime.stopBGM()
        if bgmSource then
            pcall(function()
                bgmSource:stop()
            end)
            bgmSource = nil
            bgmPath = nil
            log("[audio] BGM 停止")
        end
    end

    function runtime.pauseBGM()
        if bgmSource then
            pcall(function()
                bgmSource:pause()
            end)
        end
    end

    function runtime.resumeBGM()
        if bgmSource then
            pcall(function()
                bgmSource:play()
            end)
        end
    end

    function runtime.playBattleBGM()
        if isValidationMode() then
            return
        end
        if battleBgmSource then
            return
        end
        local loveRef = deps.love or love
        local ok, src = pcall(function()
            return loveRef.audio.newSource("wdf/audio/战斗音乐1.mp3", "stream")
        end)
        if ok and src then
            src:setLooping(true)
            src:setVolume(0.5)
            src:play()
            battleBgmSource = src
            log("[audio] 战斗BGM 开始播放")
        end
    end

    function runtime.stopBattleBGM()
        if battleBgmSource then
            pcall(function()
                battleBgmSource:stop()
            end)
            battleBgmSource = nil
        end
    end

    function runtime.stopCurrentMapBgm()
        local ctrlObj = rawget(_G, "tp")
        if type(ctrlObj) ~= "table" or type(ctrlObj.音乐) ~= "table" then
            return false
        end
        if type(ctrlObj.音乐.停止) == "function" then
            pcall(ctrlObj.音乐.停止, ctrlObj.音乐)
        elseif type(ctrlObj.音乐.stop) == "function" then
            pcall(ctrlObj.音乐.stop, ctrlObj.音乐)
        end
        return true
    end

    function runtime.restartCurrentMapBgm()
        local ctrlObj = rawget(_G, "tp")
        if type(ctrlObj) ~= "table" then
            log("[audio] map bgm restart skipped: tp missing")
            return false
        end
        local musicPath = nil
        if type(bgmPath) == "string" and bgmPath ~= "" then
            musicPath = bgmPath
        else
            local musicName = nil
            if type(BGM) == "function" then
                local ok, result = pcall(BGM, ctrlObj.当前地图)
                if ok and type(result) == "string" and result ~= "" then
                    musicName = result
                end
            end
            if not musicName then
                musicName = "主题"
            end
            musicPath = wdf配置 .. "/Audio/" .. musicName .. ".mp3"
        end

        if type(ctrlObj.音乐) == "table" then
            if type(ctrlObj.音乐.停止) == "function" then
                pcall(ctrlObj.音乐.停止, ctrlObj.音乐)
            elseif type(ctrlObj.音乐.stop) == "function" then
                pcall(ctrlObj.音乐.stop, ctrlObj.音乐)
            end
            ctrlObj.音乐 = nil
        end

        log("[audio] map bgm restart begin: map=" .. tostring(ctrlObj.当前地图)
            .. " musicPath=" .. tostring(musicPath)
            .. " hasMusic=" .. tostring(type(ctrlObj.音乐) == "table")
            .. " musicOn=" .. tostring(ctrlObj.音乐开启)
            .. " volume=" .. tostring(游戏音量))

        if type(runtime.playBGM) == "function" then
            local ok, err = pcall(runtime.playBGM, musicPath)
            if not ok then
                log("[audio] map bgm restart via playBGM failed: " .. tostring(err))
                return false
            end
            log("[audio] map bgm restarted: " .. tostring(musicPath))
            return true
        end

        if type(ctrlObj.资源) ~= "table" or type(ctrlObj.资源.载入) ~= "function" then
            log("[audio] map bgm restart skipped: resource loader missing")
            return false
        end

        local ok, source = pcall(ctrlObj.资源.载入, ctrlObj.资源, musicPath, "音乐", nil, ctrlObj.音量)
        if not ok or source == nil then
            log("[audio] map bgm reload failed: " .. tostring(musicPath))
            return false
        end

        ctrlObj.音乐 = source
        if type(ctrlObj.音乐.置音量) == "function" then
            pcall(ctrlObj.音乐.置音量, ctrlObj.音乐, 游戏音量)
        elseif type(ctrlObj.音乐.setVolume) == "function" then
            pcall(ctrlObj.音乐.setVolume, ctrlObj.音乐, 游戏音量)
        end
        if ctrlObj.音乐开启 and 游戏音量 > 0 then
            if type(ctrlObj.音乐.播放) == "function" then
                pcall(ctrlObj.音乐.播放, ctrlObj.音乐, true)
            elseif type(ctrlObj.音乐.play) == "function" then
                pcall(ctrlObj.音乐.play, ctrlObj.音乐, true)
            end
        end
        log("[audio] map bgm restarted: " .. tostring(musicPath))
        return true
    end

    return runtime
end

return audio_runtime
