-- love_game_entry.lua: LOVE 正式游戏流程装配器
-- 职责: 受控装配正式游戏流程, 避免 Main.lua 顶层副作用
-- 提供 load / update / draw / onQuit 接口给 love_main.lua 调用

local love_game_entry = {}
love_game_entry._teleportTransitionCfg = love_game_entry._teleportTransitionCfg or {
    fadeDuration = 0.12,
    teleportEntryCooldown = 0.35,
}

-- Phase 9: 地图渲染状态
local _mapState = nil  -- {map, sprite, cols, rows, width, height, camX, camY, npcs, masks}
local _battleState = nil
local _dialogState = nil  -- {npcName, npcModel, text, options, npcIndex, mapId}
local _battleSettlement = nil  -- M25: {result, exp, money, item, timer}
local _mapTransition = nil  -- {phase, timer, duration, mapId, x, y}
local _bgmSource = nil   -- M27: 背景音乐 love.audio.Source
local _bgmPath = nil
local _battleBgmSource = nil  -- M27: 战斗音乐 love.audio.Source
local _drawTopBattleEntryButton
local _drawLayerNPC
local startBattle
local restartCurrentMapBgm
local _mapClickEffectWasPrototype = nil
local _mapClickEffectPool = {}
local _quickRecoverEffects = {}
local _quickRecoverAudio = {}
local _mapTeleportAnim = nil
local _shortTeleportName
local _loadMapTeleportAnimation
local executeMapTransfer
local _drawMapTransitionOverlay
local 战斗界面布局 = require("script/battle/battle_ui_layout")
local 启动界面适配 = require("script/bootstrap/start_ui_adapter")
local 取启动界面适配参数 = 启动界面适配.取启动界面适配参数
local 适配矩形 = 启动界面适配.适配矩形
local validationMode = os.getenv("HEMA_LOVE_VALIDATE") == "1"
local validationScene = os.getenv("HEMA_LOVE_VALIDATE_SCENE") -- title / role_select / main_city / battle_idle
local _validationSnapshotTaken = false
local writeProbe

local function _useLegacyProc4Flow()
    if validationMode then
        return true
    end
    return not (love_game_entry and love_game_entry._proc4GgeReady == true)
end

local function _resolveMapBgmPath()
    local mapId = type(_mapState) == "table" and tonumber(_mapState.mapId) or nil
    if mapId == 1208 then
        return "wdf/music/map0001.ogg"
    end
    return "wdf/audio/主题.mp3"
end

local function _isDonghaiFishingVillageRandomBattleEnabled(mapId)
    mapId = tonumber(mapId) or 0
    return mapId == 1208 or mapId == 1464
end

local function _updateDonghaiFishingVillageRandomBattle(ctrl, dt)
    if not _isDonghaiFishingVillageRandomBattleEnabled(type(ctrl) == "table" and ctrl.当前地图 or nil) then
        return
    end
    if _battleState or _dialogState then
        return
    end
    if rawget(_G, "自动遇怪目标") and 自动遇怪目标.开关 == false then
        return
    end
    local state = love_game_entry._donghaiRandomBattleState
    local now = (love and love.timer and love.timer.getTime and love.timer.getTime()) or os.clock()
    if type(state) ~= "table" then
        state = {lastCheck = 0, cooldownUntil = 0}
        love_game_entry._donghaiRandomBattleState = state
    end
    if now < (tonumber(state.cooldownUntil) or 0) then
        return
    end
    if now - (tonumber(state.lastCheck) or 0) < 0.5 then
        return
    end
    state.lastCheck = now
    local role = type(ctrl) == "table" and type(ctrl.队伍) == "table" and ctrl.队伍[1] or nil
    local coord = type(role) == "table" and (type(role.角色坐标) == "table" and role.角色坐标 or type(role.地图数据) == "table" and role.地图数据 or nil) or nil
    local pixelX = tonumber(coord and coord.x or nil) or 0
    local pixelY = tonumber(coord and coord.y or nil) or 0
    if pixelX < 0 or pixelX > 500 or pixelY < 0 or pixelY > 9999 then
        return
    end
    if math.random() > 0.20 then
        return
    end
    state.cooldownUntil = now + 5
    writeProbe("[encounter] 东海渔村暗雷触发: map=" .. tostring(ctrl.当前地图)
        .. " x=" .. tostring(pixelX) .. " y=" .. tostring(pixelY)
        .. " cooldownUntil=" .. tostring(state.cooldownUntil))
    startBattle(ctrl, "encounter")
end

local function _pickRandomTitleSplashPath()
    if not love_game_entry._titleSplashRandomSeeded then
        local timerValue = 0
        if love and love.timer and type(love.timer.getTime) == "function" then
            timerValue = tonumber(love.timer.getTime()) or 0
        else
            timerValue = tonumber(os.clock()) or 0
        end
        local seedValue = math.floor((os.time() * 1000000) + timerValue * 1000000)
        math.randomseed(seedValue)
        math.random()
        math.random()
        love_game_entry._titleSplashRandomSeeded = true
    end
    local candidates = {
        "wdf/sui/opening/4.png",
        "wdf/sui/opening/5.png",
        "wdf/sui/opening/6.png",
        "wdf/sui/opening/7.png",
        "wdf/sui/opening/8.png",
        "wdf/sui/opening/9.png",
        "wdf/sui/opening/10.png",
    }
    local available = {}
    for index = 1, #candidates do
        local path = candidates[index]
        if love.filesystem.getInfo(path) then
            available[#available + 1] = path
        end
    end
    if #available == 0 then
        return "wdf/sui/opening/5.png"
    end
    return available[math.random(1, #available)]
end

local function _normalizeQueuedMapId(mapId)
    local value = tonumber(mapId)
    if not value or value <= 0 then
        return 1208
    end
    local normalized = math.floor(value)
    if normalized == 1464 then
        return 1208
    end
    return normalized
end

local function _mapTransitionIsActive()
    return type(_mapTransition) == "table" and _mapTransition.phase ~= nil and _mapTransition.phase ~= "idle"
end

local function _queueMapTransfer(mapId, x, y)
    if love_game_entry._pendingMapTransfer ~= nil or _mapTransitionIsActive() then
        return false
    end
    local newMapId = _normalizeQueuedMapId(mapId)
    if not newMapId then
        return false
    end
    local cfg = love_game_entry._teleportTransitionCfg or {}
    local fadeDuration = tonumber(cfg.fadeDuration) or 0.2
    local entryCooldown = tonumber(cfg.teleportEntryCooldown) or 0.35
    local currentMapId = type(_mapState) == "table" and tonumber(_mapState.mapId) or nil
    local sameMap = currentMapId ~= nil and currentMapId == newMapId
    love_game_entry._pendingMapTransfer = {mapId = newMapId, x = x, y = y, sameMap = sameMap}
    rawset(_G, "_LOVE_TELEPORT_COOLDOWN_UNTIL", (love.timer.getTime() or 0) + entryCooldown)
    _mapTransition = {
        phase = sameMap and "teleport_out" or "fade_out",
        timer = 0,
        duration = fadeDuration,
        mapId = newMapId,
        x = x,
        y = y,
        sameMap = sameMap,
    }
    return true
end

local function _updateMapTransition(dt, ctrl)
    if type(_mapTransition) ~= "table" then
        return
    end
    local transition = _mapTransition
    local phase = transition.phase
    local duration = tonumber(transition.duration) or 0.2
    if duration <= 0 then
        duration = 0.2
    end
    if phase == "fade_out" then
        transition.timer = math.min(duration, (tonumber(transition.timer) or 0) + (tonumber(dt) or 0))
        if transition.timer >= duration then
            transition.timer = duration
            if love_game_entry._pendingMapTransfer ~= nil then
                executeMapTransfer(ctrl)
            end
            if _mapTransition == transition then
                transition.phase = "wait_load"
                transition.timer = 0
            end
        end
    elseif phase == "teleport_out" then
        transition.timer = math.min(duration, (tonumber(transition.timer) or 0) + (tonumber(dt) or 0))
        if transition.timer >= duration then
            transition.timer = duration
            if love_game_entry._pendingMapTransfer ~= nil then
                executeMapTransfer(ctrl)
            end
            if _mapTransition == transition then
                transition.phase = "teleport_in"
                transition.timer = 0
            end
        end
    elseif phase == "wait_load" then
        if type(_mapState) == "table" and transition.mapId ~= nil and tonumber(_mapState.mapId) == tonumber(transition.mapId) then
            transition.phase = "fade_in"
            transition.timer = 0
        end
    elseif phase == "fade_in" then
        transition.timer = math.min(duration, (tonumber(transition.timer) or 0) + (tonumber(dt) or 0))
        if transition.timer >= duration then
            _mapTransition = nil
        end
    elseif phase == "teleport_in" then
        transition.timer = math.min(duration, (tonumber(transition.timer) or 0) + (tonumber(dt) or 0))
        if transition.timer >= duration then
            _mapTransition = nil
        end
    else
        _mapTransition = nil
    end
end

-- BGM 函数前置声明 (定义在文件后部, 但被 startRealBattle/startMinimalBattle 提前调用)
local playBGM, stopBGM, pauseBGM, resumeBGM, playBattleBGM, stopBattleBGM

local repositoryModules = {
    "script/singleplayer/storage/sqlite_repository",
    "script/singleplayer/storage/text_repository",
}

local function cloneValue(source, lookup)
    if type(source) ~= "table" then
        return source
    end
    lookup = lookup or {}
    if lookup[source] then
        return lookup[source]
    end
    local copy = {}
    lookup[source] = copy
    for key, value in pairs(source) do
        copy[cloneValue(key, lookup)] = cloneValue(value, lookup)
    end
    return setmetatable(copy, getmetatable(source))
end

local function cloneTable(source)
    if type(source) ~= "table" then
        return source
    end
    local copy = {}
    for key, value in pairs(source) do
        copy[key] = cloneTable(value)
    end
    return copy
end

local function normalizeMapId(mapId)
    local value = tonumber(mapId)
    if not value or value <= 0 then
        return 1208
    end
    if math.floor(value) == 1464 then
        return 1208
    end
    return math.floor(value)
end

local function resolveSceneFileMapId(mapId)
    return normalizeMapId(mapId)
end

local function normalizeCoordinate(value, defaultValue)
    local numberValue = tonumber(value)
    if not numberValue then
        return defaultValue
    end
    return math.floor(numberValue)
end

local function resolveHudMapInfo(ctrl)
    local role = type(ctrl) == "table" and type(ctrl.队伍) == "table" and ctrl.队伍[1] or nil
    local mapId = normalizeMapId(type(ctrl) == "table" and ctrl.当前地图 or nil)
    if type(role) == "table" and type(role.地图数据) == "table" then
        mapId = normalizeMapId(role.地图数据.编号 or mapId)
    end

    local rawX = nil
    local rawY = nil
    if type(role) == "table" then
        local coord = type(role.角色坐标) == "table" and role.角色坐标
            or type(role.地图数据) == "table" and role.地图数据
            or nil
        if type(coord) == "table" then
            rawX = tonumber(coord.x)
            rawY = tonumber(coord.y)
        end
    end
    if rawX == nil or rawY == nil then
        rawX = type(_mapState) == "table" and tonumber(_mapState.camX) or rawX
        rawY = type(_mapState) == "table" and tonumber(_mapState.camY) or rawY
    end

    local coordX = math.floor((rawX or 0) / 20)
    local coordY = math.floor((rawY or 0) / 20)
    return mapId, coordX, coordY
end

local function currentAccount()
    if type(系统参数) == "table" and tostring(系统参数.账号 or "") ~= "" then
        return tostring(系统参数.账号)
    end
    return "local_player"
end

local LOVE_WINDOW_BASE_TITLE = "大话西游Ⅱ powered by love2d"
local utf8 = utf8 or require("utf8")
local TURTLE_NPC_NAME = "大海龟"
local PHOENIX_NPC_NAME = "凤凰"
local BEGGAR_NPC_NAME = "乞丐"
local VILLAGE_CHIEF_NPC_NAME = "渔村村长"
local MEDIC_NPC_NAME = "江湖郎中"
local FISHERMAN_NPC_NAME = "渔夫"
local FLOWER_FAIRY_NPC_NAME = "情花仙子"
local SKY_STAR_NPC_NAME = "天赎星君"
local WOODCUTTER_NPC_NAME = "樵夫"
local TURTLE_BUBBLE_TEXT = "我是一只大海龟，生活在这片海域"
local PHOENIX_BUBBLE_TEXT = "凤凰于飞，翙翙其羽~"
local BEGGAR_BUBBLE_TEXT = "行行好吧，给点钱吧~"
local VILLAGE_CHIEF_BUBBLE_TEXT = "这是一片人杰地灵的地方"
local MEDIC_BUBBLE_TEXT = "少侠，需要治疗吗？"
local FISHERMAN_BUBBLE_TEXT = "孩子，总有一天你会离开这里"
local FLOWER_FAIRY_BUBBLE_TEXT = "这里的风景真美啊~"
local SKY_STAR_BUBBLE_TEXT = "要好好锻炼身体哦~"
local WOODCUTTER_BUBBLE_TEXT = "从这里上山打柴要走很远呢~"
local TURTLE_BUBBLE_VISIBLE_SECONDS = 5
local TURTLE_BUBBLE_HIDDEN_SECONDS = 5
local TURTLE_BUBBLE_TRIGGER_RADIUS = 150
local BEGGAR_BUBBLE_VISIBLE_SECONDS = 9999
local BEGGAR_BUBBLE_HIDDEN_SECONDS = 0
local BUBBLE_FADE_OUT_SECONDS = 0.9
local BUBBLE_RISE_DISTANCE = 22
local BUBBLE_ENTER_SECONDS = 0.22
local BUBBLE_ENTER_DROP_DISTANCE = 14

local function sanitizeUtf8(text)
    local s = tostring(text or "")
    if s == "" then return "" end
    local enc = package.loaded["script/runtime/text_encoding"] or require("script/runtime/text_encoding")
    if enc and type(enc.toUtf8) == "function" then
        return enc.toUtf8(s)
    end
    return s
end

local function wrapUtf8ByCount(text, maxCount)
    text = sanitizeUtf8(text)
    local lines = {}
    local current = {}
    local count = 0
    for char in tostring(text or ""):gmatch(utf8.charpattern) do
        current[#current + 1] = char
        count = count + 1
        if count >= maxCount then
            lines[#lines + 1] = table.concat(current)
            current = {}
            count = 0
        end
    end
    if #current > 0 then
        lines[#lines + 1] = table.concat(current)
    end
    return lines
end

function love_game_entry._updateBubbleRichAnimations(richObj, dt)
    if type(richObj) ~= "table" then
        return
    end
    local display = rawget(richObj, "显示表")
    if type(display) ~= "table" then
        return
    end
    local frameDt = tonumber(dt) or tonumber(rawget(_G, "全局dt")) or 0
    for i = 1, #display do
        local row = display[i]
        if type(row) == "table" then
            for j = 1, #row do
                local seg = row[j]
                if type(seg) == "table" and seg.类型 == 1 then
                    local anim = seg.内容
                    if type(anim) == "table" and type(anim.更新) == "function" then
                        pcall(anim.更新, anim, frameDt)
                    end
                end
            end
        end
    end
end

local function getTurtleBubbleFont()
    local cached = love_game_entry._turtleBubbleFont
    if cached then
        return cached
    end
    local fontPath = "wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf"
    local font = love.filesystem.getInfo(fontPath) and love.graphics.newFont(fontPath, 14) or love.graphics.newFont(14)
    love_game_entry._turtleBubbleFont = font
    return font
end

local function getTurtleDialogFont(size)
    local key = size == 18 and "_turtleDialogTitleFont" or "_turtleDialogBodyFont"
    local cached = love_game_entry[key]
    if cached then
        return cached
    end
    local fontPath = "wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf"
    local font = love.filesystem.getInfo(fontPath) and love.graphics.newFont(fontPath, size) or love.graphics.newFont(size)
    love_game_entry[key] = font
    return font
end

local function loadTurtleDialogAvatar(modelName)
    local cacheKey = tostring(modelName or "")
    if love_game_entry._turtleDialogAvatarCache and love_game_entry._turtleDialogAvatarCache[cacheKey] then
        return love_game_entry._turtleDialogAvatarCache[cacheKey]
    end
    local resourceManager = type(tp) == "table" and tp.资源 or nil
    if type(resourceManager) ~= "table" or type(resourceManager.载入) ~= "function" then
        return nil
    end
    local ok, avatar = pcall(resourceManager.载入, resourceManager, "zhstx.wdf", "网易WDF动画", 0x00000007)
    if not ok or avatar == nil then
        return nil
    end
    love_game_entry._turtleDialogAvatarCache = love_game_entry._turtleDialogAvatarCache or {}
    love_game_entry._turtleDialogAvatarCache[cacheKey] = avatar
    return avatar
end

local function loadSpriteSheetAnimationSet(imagePath, rows, cols, frameDuration)
    if type(imagePath) ~= "string" or imagePath == "" then
        return nil
    end
    if not love or not love.graphics or not love.filesystem.getInfo(imagePath) then
        return nil
    end
    local ok, animationSet = pcall(function()
        local image = love.graphics.newImage(imagePath)
        image:setFilter("nearest", "nearest")
        local imageW, imageH = image:getDimensions()
        local rowCount = math.max(1, tonumber(rows) or 1)
        local colCount = math.max(1, tonumber(cols) or 1)
        local frameW = math.floor(imageW / colCount)
        local frameH = math.floor(imageH / rowCount)
        local quads = {}
        for row = 0, rowCount - 1 do
            for col = 0, colCount - 1 do
                local index = row * colCount + col + 1
                quads[index] = love.graphics.newQuad(col * frameW, row * frameH, frameW, frameH, imageW, imageH)
            end
        end
        local function newAnim()
            local anim = {
                image = image,
                quads = quads,
                rows = rowCount,
                cols = colCount,
                frame = 1,
                elapsed = 0,
                frameDuration = tonumber(frameDuration) or 0.12,
                originX = math.floor(frameW / 2),
                originY = math.floor(frameH * 0.78),
            }
            function anim:更新(dt)
                self.elapsed = self.elapsed + (tonumber(dt) or 0)
                while self.elapsed >= self.frameDuration do
                    self.elapsed = self.elapsed - self.frameDuration
                    self.frame = self.frame + 1
                    if self.frame > self.cols then
                        self.frame = 1
                    end
                end
            end
            function anim:置方向(direction, forceReset)
                local dir = tonumber(direction) or 0
                if dir < 0 then
                    dir = 0
                end
                if dir >= self.rows then
                    dir = self.rows - 1
                end
                if forceReset or self.direction ~= dir then
                    self.direction = dir
                    self.frame = 1
                    self.elapsed = 0
                end
            end
            function anim:显示(x, y)
                local drawX = math.floor((tonumber(x) or 0) - self.originX)
                local drawY = math.floor((tonumber(y) or 0) - self.originY)
                local quad = self.quads[(self.direction or 0) * self.cols + self.frame]
                if quad then
                    love.graphics.draw(self.image, quad, drawX, drawY)
                end
            end
            return anim
        end
        local stand = newAnim()
        local walk = newAnim() or stand
        local run = newAnim() or walk or stand
        return {["静立"] = stand, ["行走"] = walk, ["奔跑"] = run}
    end)
    if ok and type(animationSet) == "table" then
        return animationSet
    end
    return nil
end

local function loadTurtleNpcAnimationSet(modelName, direction)
    local engine = rawget(_G, "引擎")
    local ctrl = rawget(_G, "tp")
    if type(engine) ~= "table" or type(ctrl) ~= "table" or type(ctrl.资源) ~= "table" then
        return nil
    end
    local modelResolver = engine.取大话模型
    if type(modelResolver) ~= "function" or type(ctrl.资源.载入) ~= "function" then
        return nil
    end
    local candidates = {modelName, "凤凰", "海龟", "龟丞相"}
    for i = 1, #candidates do
        local name = tostring(candidates[i] or "")
        if name ~= "" then
            local okModel, modelData = pcall(modelResolver, name)
            if okModel and type(modelData) == "table" and modelData[5] and modelData[1] then
                local standId = modelData[1]
                local walkId = modelData[2] or standId
                local runId = modelData[3] or walkId or standId
                local animationSet = {}
                local initialDirection = tonumber(direction) or 0

                local function loadAnim(animId)
                    if animId == nil then
                        return nil
                    end
                    local okAnim, anim = pcall(function()
                        return ctrl.资源:载入(modelData[5], "网易WDF动画", animId)
                    end)
                    if okAnim and type(anim) == "table" and type(anim.置方向) == "function" then
                        pcall(anim.置方向, anim, initialDirection)
                    end
                    return okAnim and type(anim) == "table" and anim or nil
                end

                animationSet["静立"] = loadAnim(standId)
                animationSet["行走"] = loadAnim(walkId) or animationSet["静立"]
                animationSet["奔跑"] = loadAnim(runId) or animationSet["行走"] or animationSet["静立"]
                if animationSet["静立"] or animationSet["行走"] or animationSet["奔跑"] then
                    return animationSet
                end
            end
        end
    end
    return nil
end

local function setTurtleNpcAnimationDirection(animationSet, direction)
    if type(animationSet) ~= "table" then
        return
    end
    local dir = tonumber(direction) or 0
    for _, action in ipairs({"静立", "行走", "奔跑"}) do
        local anim = animationSet[action]
        if type(anim) == "table" and type(anim.置方向) == "function" then
            pcall(anim.置方向, anim, dir)
        end
    end
end

local function normalizeWanderNpcAnimationDirection(npcName, direction)
    local name = tostring(npcName or "")
    local dir = tonumber(direction) or 0
    if name == PHOENIX_NPC_NAME or name == TURTLE_NPC_NAME or name == "海龟" then
        -- 凤凰资源仅提供 4 个方向(每方向8帧): 右、左、左上、右上
        -- 海龟资源同样按该规则降级，避免缺方向时动画不显示
        if dir == 7 or dir == 0 then
            return 0 -- 右 / 右下 -> 右
        elseif dir == 5 or dir == 1 then
            return 1 -- 左 / 左下 -> 左
        elseif dir == 2 then
            return 2 -- 左上 -> 左上
        elseif dir == 3 then
            return 3 -- 右上 -> 右上
        elseif dir == 6 then
            return 3 -- 上 -> 右上(近似)
        elseif dir == 4 then
            return 0 -- 下 -> 右(近似)
        end
    end
    return dir
end

local function ensureTurtleWanderState(npc, now)
    if type(npc) ~= "table" then
        return nil
    end
    local state = npc._wanderState
    if type(state) ~= "table" then
        state = {
            baseX = tonumber(npc.x) or 0,
            baseY = tonumber(npc.y) or 0,
            targetX = tonumber(npc.x) or 0,
            targetY = tonumber(npc.y) or 0,
            radiusX = tonumber(npc.wanderRadiusX) or 72,
            radiusY = tonumber(npc.wanderRadiusY) or 48,
            speed = tonumber(npc.wanderSpeed) or 28,
            waitUntil = (tonumber(now) or 0) + 0.8,
            lastUpdate = tonumber(now) or 0,
            action = "静立",
            direction = tonumber(npc.方向) or 0,
        }
        npc._wanderState = state
    end
    return state
end

local function randomRange(minValue, maxValue)
    local minNumber = tonumber(minValue) or 0
    local maxNumber = tonumber(maxValue) or minNumber
    if maxNumber < minNumber then
        minNumber, maxNumber = maxNumber, minNumber
    end
    if maxNumber == minNumber then
        return minNumber
    end
    return minNumber + (math.random() * (maxNumber - minNumber))
end

local function pickTurtleWanderTarget(npc, state, mapState, now)
    local baseX = tonumber(state.baseX) or tonumber(npc.x) or 0
    local baseY = tonumber(state.baseY) or tonumber(npc.y) or 0
    local radiusX = math.max(24, tonumber(state.radiusX) or 72)
    local radiusY = math.max(18, tonumber(state.radiusY) or 48)
    local targetX = baseX + randomRange(-radiusX, radiusX)
    local targetY = baseY + randomRange(-radiusY, radiusY)
    if type(mapState) == "table" then
        targetX = math.max(0, math.min(targetX, tonumber(mapState.width) or targetX))
        targetY = math.max(0, math.min(targetY, tonumber(mapState.height) or targetY))
    end
    state.targetX = targetX
    state.targetY = targetY
    state.waitUntil = (tonumber(now) or 0) + randomRange(0.8, 2.4)
end

local function updateTurtleWanderNpc(npc, mapState, now)
    if type(npc) ~= "table" then
        return
    end
    local state = ensureTurtleWanderState(npc, now)
    if type(state) ~= "table" then
        return
    end
    if type(npc.animSet) ~= "table" then
        if tostring(npc.名称 or "") == "骆驼商队" then
            npc.animSet = loadSpriteSheetAnimationSet("wdf/npc/n0014.png", 8, 6, 0.12)
        else
            npc.animSet = loadTurtleNpcAnimationSet(npc.模型, npc.方向)
        end
        if type(npc.animSet) == "table" then
            setTurtleNpcAnimationDirection(npc.animSet, normalizeWanderNpcAnimationDirection(npc.名称, npc.方向))
        end
    end
    local currentTime = tonumber(now) or 0
    local lastUpdate = tonumber(state.lastUpdate) or currentTime
    local dt = math.max(0, math.min(currentTime - lastUpdate, 0.1))
    state.lastUpdate = currentTime
    local dx = (tonumber(state.targetX) or 0) - (tonumber(npc.x) or 0)
    local dy = (tonumber(state.targetY) or 0) - (tonumber(npc.y) or 0)
    local distance = math.sqrt(dx * dx + dy * dy)
    if distance < 2 then
        npc.x = state.targetX
        npc.y = state.targetY
        state.action = "静立"
        if currentTime >= (tonumber(state.waitUntil) or 0) then
            pickTurtleWanderTarget(npc, state, mapState, currentTime)
        end
    else
        local step = math.max(8, tonumber(state.speed) or 28) * dt
        if step >= distance then
            npc.x = state.targetX
            npc.y = state.targetY
            state.action = "静立"
        else
            npc.x = (tonumber(npc.x) or 0) + dx / distance * step
            npc.y = (tonumber(npc.y) or 0) + dy / distance * step
            state.action = "行走"
            local directionResolver = rawget(_G, "取八方向")
            local angleResolver = rawget(_G, "取两点角度a")
            local direction = tonumber(npc.方向) or 0
            if type(angleResolver) == "function" and type(directionResolver) == "function" then
                local angle = angleResolver(0, 0, dx, dy)
                local resolved = directionResolver(math.floor(angle or 0))
                if resolved ~= nil then
                    direction = resolved
                end
            end
            npc.方向 = direction
            if type(npc.animSet) == "table" then
                setTurtleNpcAnimationDirection(npc.animSet, normalizeWanderNpcAnimationDirection(npc.名称, direction))
            end
        end
    end
    local activeAnim = nil
    if type(npc.animSet) == "table" then
        activeAnim = npc.animSet[state.action or "静立"] or npc.animSet["静立"] or npc.animSet["行走"]
    end
    if type(activeAnim) == "table" and type(activeAnim.更新) == "function" and dt > 0 then
        pcall(activeAnim.更新, activeAnim, dt)
    end
    npc._activeAnim = activeAnim
    npc._wanderAction = state.action or "静立"
end

local function drawTurtleBubble(font, bubbleLines, bubbleW, bubbleH, npcSX, npcSY, alpha, lift)
    local bubbleX = math.floor(npcSX - bubbleW / 2)
    -- npcSY 是脚底锚点；气泡整体上抬，确保底边高于 NPC 头顶
    local bubbleY = math.floor(npcSY - bubbleH - 72 - (tonumber(lift) or 0))
    local bubbleAlpha = math.max(0, math.min(1, tonumber(alpha) or 1))
    love.graphics.setFont(font)
    love.graphics.setColor(0, 0, 0, 0.30 * bubbleAlpha)
    love.graphics.rectangle("fill", bubbleX, bubbleY, bubbleW, bubbleH, 8, 8)
    love.graphics.setColor(0.5, 1, 0.5, 0.5 * bubbleAlpha)
    love.graphics.rectangle("line", bubbleX, bubbleY, bubbleW, bubbleH, 8, 8)
    love.graphics.setColor(1, 1, 1, bubbleAlpha)
    local lineHeight = math.max(14, font:getHeight())
    for i, line in ipairs(bubbleLines) do
        love.graphics.printf(line, bubbleX + 5, bubbleY + 5 + (i - 1) * lineHeight, bubbleW - 10, "center")
    end
end

local function drawNpcBubble(font, bubbleLines, bubbleW, bubbleH, npcSX, npcSY, alpha, lift)
    drawTurtleBubble(font, bubbleLines, bubbleW, bubbleH, npcSX, npcSY, alpha, lift)
end

local function getNpcBubbleProfile(npcName, mapId)
    local name = tostring(npcName or "")
    local normalizedMapId = tonumber(mapId) or 0
    if name == "骆驼商队" and normalizedMapId == 1208 then
        return {
            text = "远道而来的商队，带来各地的奇珍异宝",
            visibleSeconds = TURTLE_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = TURTLE_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
        }
    end
    if name == TURTLE_NPC_NAME then
        return {
            text = TURTLE_BUBBLE_TEXT,
            visibleSeconds = TURTLE_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = TURTLE_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
        }
    end
    if name == PHOENIX_NPC_NAME then
        return {
            text = PHOENIX_BUBBLE_TEXT,
            visibleSeconds = TURTLE_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = TURTLE_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
        }
    end
    if name == BEGGAR_NPC_NAME and normalizedMapId == 1208 then
        return {
            text = BEGGAR_BUBBLE_TEXT,
            visibleSeconds = BEGGAR_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = BEGGAR_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
            sticky = true,
        }
    end
    if name == VILLAGE_CHIEF_NPC_NAME and normalizedMapId == 1208 then
        return {
            text = VILLAGE_CHIEF_BUBBLE_TEXT,
            visibleSeconds = BEGGAR_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = BEGGAR_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
            sticky = true,
        }
    end
    if name == MEDIC_NPC_NAME and normalizedMapId == 1208 then
        return {
            text = MEDIC_BUBBLE_TEXT,
            visibleSeconds = BEGGAR_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = BEGGAR_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
            sticky = true,
        }
    end
    if name == FISHERMAN_NPC_NAME and normalizedMapId == 1208 then
        return {
            text = FISHERMAN_BUBBLE_TEXT,
            visibleSeconds = BEGGAR_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = BEGGAR_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
            sticky = true,
        }
    end
    if name == FLOWER_FAIRY_NPC_NAME and normalizedMapId == 1208 then
        return {
            text = FLOWER_FAIRY_BUBBLE_TEXT,
            visibleSeconds = BEGGAR_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = BEGGAR_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
            sticky = true,
        }
    end
    if name == SKY_STAR_NPC_NAME and normalizedMapId == 1208 then
        return {
            text = SKY_STAR_BUBBLE_TEXT,
            visibleSeconds = BEGGAR_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = BEGGAR_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
            sticky = true,
        }
    end
    if name == WOODCUTTER_NPC_NAME and normalizedMapId == 1208 then
        return {
            text = WOODCUTTER_BUBBLE_TEXT,
            visibleSeconds = BEGGAR_BUBBLE_VISIBLE_SECONDS,
            hiddenSeconds = BEGGAR_BUBBLE_HIDDEN_SECONDS,
            triggerRadius = TURTLE_BUBBLE_TRIGGER_RADIUS,
            sticky = true,
        }
    end
    return nil
end

local function updateBubbleState(state, isNear, now, visibleSeconds, hiddenSeconds, sticky)
    if not isNear then
        if (state.inRange or state.visible) and not state.fading then
            state.inRange = false
            state.fading = true
            state.fadeStart = now
            if tonumber(state.fadeOutSeconds) == nil or tonumber(state.fadeOutSeconds) <= 0 then
                state.fadeOutSeconds = BUBBLE_FADE_OUT_SECONDS
            end
            return true
        end
        return state.fading == true
    end
    if not state.inRange then
        state.visible = true
        state.fading = false
        state.entering = true
        state.enterStart = now
        state.fadeStart = 0
        state.fadeOutSeconds = 0
        if sticky then
            state.nextToggleAt = 0
        else
            state.nextToggleAt = now + (visibleSeconds or TURTLE_BUBBLE_VISIBLE_SECONDS)
        end
        state.inRange = true
        return true
    end
    if sticky then
        state.visible = true
        state.nextToggleAt = 0
        return true
    end
    if now >= (state.nextToggleAt or 0) then
        state.visible = not state.visible
        state.nextToggleAt = now + (state.visible and (visibleSeconds or TURTLE_BUBBLE_VISIBLE_SECONDS) or (hiddenSeconds or TURTLE_BUBBLE_HIDDEN_SECONDS))
    end
    return state.visible or state.fading == true
end

local function getBubbleRenderState(state, now)
    if type(state) ~= "table" then
        return 0, 0, false
    end
    if state.fading then
        local duration = tonumber(state.fadeOutSeconds) or BUBBLE_FADE_OUT_SECONDS
        if duration <= 0 then
            return 0, 0, false
        end
        local progress = math.max(0, math.min(1, 1 - ((now - (tonumber(state.fadeStart) or now)) / duration)))
        if progress <= 0 then
            state.fading = false
            state.visible = false
            state.nextToggleAt = 0
            return 0, 0, false
        end
        return progress, (1 - progress) * BUBBLE_RISE_DISTANCE, true
    end
    if state.entering then
        local duration = BUBBLE_ENTER_SECONDS
        local elapsed = math.max(0, (now - (tonumber(state.enterStart) or now)))
        local progress = math.max(0, math.min(1, elapsed / duration))
        local eased = 1 - ((1 - progress) * (1 - progress))
        local lift = (1 - eased) * BUBBLE_ENTER_DROP_DISTANCE
        if progress >= 1 then
            state.entering = false
            state.enterStart = 0
            return 1, 0, state.visible == true
        end
        return 1, lift, true
    end
    return 1, 0, state.visible == true
end

local function drawTurtleDialog(npcState)
    local titleFont = getTurtleDialogFont(18)
    local bodyFont = getTurtleDialogFont(14)
    local buttonFont = getTurtleDialogFont(14)
    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()
    local panelW = 520
    local panelH = 180
    local panelX = math.floor(sw / 2 - panelW / 2)
    local panelY = math.floor(sh / 2 - panelH / 2)
    local mx, my = love.mouse.getPosition()
    local titleText = tostring(npcState.npcName or "大海龟")
    local isFishermanDialog = titleText == FISHERMAN_NPC_NAME
    local dialogText = tostring(npcState.text or "是否开始今天的比试？")
    local avatar = nil
    if titleText == FISHERMAN_NPC_NAME then
        local portraitPkg = "npctx.wdf"
        local portraitId = 0x00000001
        local resourceManager = type(tp) == "table" and tp.资源 or nil
        if type(resourceManager) == "table" and type(resourceManager.载入) == "function" then
            local ok, portrait = pcall(resourceManager.载入, resourceManager, portraitPkg, "网易WDF动画", portraitId)
            if ok and portrait ~= nil then
                avatar = portrait
            end
        end
    end
    if avatar == nil then
        avatar = loadTurtleDialogAvatar(npcState.npcModel or "海龟")
    end
    local avatarTune = isFishermanDialog and {offsetX = -8, offsetY = -10, scale = 1} or nil
    local avatarOffsetY = 0
    local buttonList = (type(npcState.options) == "table" and #npcState.options > 0) and npcState.options or {"开始比试", "算了"}
    love.graphics.setColor(0.1, 0.1, 0.1, 0.7)
    love.graphics.rectangle("fill", panelX, panelY, panelW, panelH, 6, 6)
    love.graphics.setColor(0.8, 0.8, 0.2, 1)
    love.graphics.rectangle("line", panelX, panelY, panelW, panelH, 6, 6)
    if avatar then
        local avatarX = panelX + 15
        local avatarW = 80
        local avatarH = 80
        local avatarY = panelY - avatarH + avatarOffsetY
        local avatarSrcW = tonumber(type(avatar.取宽度) == "function" and avatar:取宽度() or avatarW) or avatarW
        local avatarSrcH = tonumber(type(avatar.取高度) == "function" and avatar:取高度() or avatarH) or avatarH
        if avatarSrcW <= 0 then avatarSrcW = avatarW end
        if avatarSrcH <= 0 then avatarSrcH = avatarH end
        local avatarScale = math.min(avatarW / avatarSrcW, avatarH / avatarSrcH)
        if avatarTune then
            local extraScale = tonumber(avatarTune.scale) or 1
            avatarScale = avatarScale * extraScale
        end
        if avatarScale <= 0 then avatarScale = 1 end
        local avatarDrawX = avatarX + (avatarW - avatarSrcW * avatarScale) / 2
        local avatarDrawY = avatarY + (avatarH - avatarSrcH * avatarScale)
        if avatarTune then
            avatarDrawX = avatarDrawX + (tonumber(avatarTune.offsetX) or 0)
            avatarDrawY = avatarDrawY + (tonumber(avatarTune.offsetY) or 0)
        end
        pcall(avatar.显示, avatar, avatarDrawX, avatarDrawY, avatarScale)
    end
    love.graphics.setFont(titleFont)
    love.graphics.setColor(1, 0.8, 0.2, 1)
    love.graphics.print(titleText, panelX + 20, panelY + 10)
    love.graphics.setFont(bodyFont)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf(dialogText, panelX + 20, panelY + 40, panelW - 40, "left")
    love_game_entry._dialogButtons = {}
    local optY = panelY + 70
    for i, optionText in ipairs(buttonList) do
        local optX = panelX + 20
        local optW = panelW - 40
        local optH = 20
        local hovered = mx >= optX and mx <= optX + optW and my >= optY and my <= optY + optH
        love.graphics.setFont(buttonFont)
        love.graphics.setColor(hovered and {1, 0, 0, 1} or {0, 1, 0, 1})
        love.graphics.printf(optionText, optX, optY + 2, optW, "left")
        love_game_entry._dialogButtons[i] = {x = optX, y = optY, w = optW, h = optH, text = optionText}
        optY = optY + 28
    end
    love_game_entry._dialogCloseButton = nil
end

local function refreshLoveWindowTitle(ctrl)
    if type(引擎) ~= "table" or type(引擎.置标题) ~= "function" then
        return
    end
    local titleText = LOVE_WINDOW_BASE_TITLE
    if type(ctrl) == "table" and tonumber(ctrl.进程 or 0) == 4 then
        local serverName = ""
        if type(窗口标题) == "table" then
            serverName = tostring(窗口标题.分区 or "")
        end
        if serverName == "" and type(系统参数) == "table" and type(系统参数.服务器) == "table" then
            serverName = tostring(系统参数.服务器.名称 or "")
        end

        local role = type(ctrl.队伍) == "table" and type(ctrl.队伍[1]) == "table" and ctrl.队伍[1] or nil
        local roleName = type(role) == "table" and tostring(role.名称 or "") or ""
        local roleId = type(role) == "table" and tonumber(role.数字id or role.id or role.角色ID or role.ID or 0) or 0

        if type(窗口标题) == "table" then
            if roleName ~= "" then
                窗口标题.名称 = roleName
            end
            if roleId > 0 then
                窗口标题.id = roleId
            end
        end

        if serverName ~= "" and roleName ~= "" and roleId > 0 then
            titleText = string.format("%s - %s - %s （ID：%d）", LOVE_WINDOW_BASE_TITLE, serverName, roleName, roleId)
        end
    end

    if 引擎.标题 ~= titleText then
        引擎.置标题(titleText)
    end
end

local function ensureIndexed(repo, account, roleId)
    if type(repo.读取角色索引) ~= "function" or type(repo.保存角色索引) ~= "function" then
        return
    end
    local index = repo:读取角色索引(account) or {}
    for _, value in ipairs(index) do
        if tonumber(value) == tonumber(roleId) then
            return
        end
    end
    index[#index + 1] = tonumber(roleId)
    repo:保存角色索引(account, index)
end

local function persistRoleToRepositories(account, roleId, roleData, mapId, posX, posY)
    local savedAny = false
    for _, moduleName in ipairs(repositoryModules) do
        if moduleName:match("text_repository$") and rawget(_G, "lfs") == nil then
            writeProbe("[save] repository 跳过: text_repository 缺少 lfs")
        else
        local ok, repoFactory = pcall(require, moduleName)
        if ok and repoFactory then
            local repoOk, repo = pcall(repoFactory)
            if repoOk and repo then
                local roleCopy = cloneTable(roleData or {})
                roleCopy.数字id = tonumber(roleId) or 0
                roleCopy.id = tonumber(roleId) or 0
                roleCopy.角色ID = tonumber(roleId) or 0
                roleCopy.账号 = account
                roleCopy.地图数据 = type(roleCopy.地图数据) == "table" and roleCopy.地图数据 or {}
                roleCopy.地图数据.编号 = normalizeMapId(mapId)
                roleCopy.地图数据.x = normalizeCoordinate(posX, 560)
                roleCopy.地图数据.y = normalizeCoordinate(posY, 1260)
                roleCopy.角色坐标 = type(roleCopy.角色坐标) == "table" and roleCopy.角色坐标 or {}
                roleCopy.角色坐标.x = roleCopy.地图数据.x
                roleCopy.角色坐标.y = roleCopy.地图数据.y
                local saveOk, saveErr = pcall(function()
                    repo:保存角色(account, roleCopy)
                    ensureIndexed(repo, account, roleId)
                end)
                if saveOk then
                    savedAny = true
                    writeProbe("[save] repository 保存成功: " .. moduleName)
                else
                    writeProbe("[save] repository 保存失败: " .. moduleName .. " => " .. tostring(saveErr))
                end
                if type(repo.关闭) == "function" then
                    pcall(function()
                        repo:关闭()
                    end)
                end
            end
        else
            writeProbe("[save] repository 模块不可用: " .. moduleName)
        end
        end
    end
    return savedAny
end

-- Sprint 6: 验证场景截图与状态导出
local _snapshotDir = "validation_snapshots"

local function captureValidationSnapshot(sceneName)
    local dir = _snapshotDir .. "/current"
    love.filesystem.createDirectory(dir)
    local filename = dir .. "/" .. sceneName .. ".png"
    love.graphics.captureScreenshot(function(imageData)
        local fileData = imageData:encode("png")
        love.filesystem.write(filename, fileData)
        writeProbe("[snapshot] captured " .. sceneName .. " -> " .. filename)
    end)
end

local function exportValidationState(sceneName)
    local dir = _snapshotDir .. "/state"
    love.filesystem.createDirectory(dir)
    local ctrl = rawget(_G, "tp")
    local lines = {}
    lines[#lines + 1] = "scene=" .. sceneName
    lines[#lines + 1] = "timestamp=" .. os.date("%Y-%m-%d %H:%M:%S")
    lines[#lines + 1] = "proc=" .. tostring(ctrl and ctrl.进程 or "nil")
    lines[#lines + 1] = "mapState=" .. ((_mapState and "loaded") or "nil")
    lines[#lines + 1] = "battleState=" .. ((_battleState and _battleState.mode) or "nil")
    if _mapState and type(_mapState) == "table" then
        lines[#lines + 1] = "mapId=" .. tostring(_mapState.mapId or "?")
        lines[#lines + 1] = "sceneFileMapId=" .. tostring(_mapState.sceneFileMapId or _mapState.mapId or "?")
        lines[#lines + 1] = "npcCount=" .. tostring(_mapState.npcs and #_mapState.npcs or 0)
        lines[#lines + 1] = "teleportCount=" .. tostring(_mapState.teleports and #_mapState.teleports or 0)
        lines[#lines + 1] = "camX=" .. tostring(math.floor(_mapState.camX or 0))
        lines[#lines + 1] = "camY=" .. tostring(math.floor(_mapState.camY or 0))
    end
    if _battleState and type(_battleState) == "table" then
        lines[#lines + 1] = "battleMode=" .. tostring(_battleState.mode or "?")
        lines[#lines + 1] = "battleSource=" .. tostring(_battleState.source or "?")
    end
    if love_game_entry._realBattle and type(love_game_entry._realBattle) == "table" then
        local battle = love_game_entry._realBattle
        local roleButtonCount, petButtonCount = 战斗界面布局.取命令按钮数量()
        local panelX, panelY = 战斗界面布局.取命令面板坐标()
        local roleAutoX, roleAutoY = 战斗界面布局.取命令按钮坐标("人物", roleButtonCount)
        local petAutoX, petAutoY = 战斗界面布局.取命令按钮坐标("召唤兽", petButtonCount)
        lines[#lines + 1] = "battleCommandPanel=" .. 战斗界面布局.格式化坐标(panelX, panelY)
        lines[#lines + 1] = "battleCommandRoleButtons=" .. tostring(roleButtonCount)
        lines[#lines + 1] = "battleCommandPetButtons=" .. tostring(petButtonCount)
        lines[#lines + 1] = "battleRoleAutoButton=" .. 战斗界面布局.格式化坐标(roleAutoX, roleAutoY)
        lines[#lines + 1] = "battlePetAutoButton=" .. 战斗界面布局.格式化坐标(petAutoX, petAutoY)
        if battle.战斗指令 and type(battle.战斗指令) == "table" then
            lines[#lines + 1] = "battleCommandVisible=" .. tostring(battle.战斗指令.命令版面 == true)
            lines[#lines + 1] = "battleCommandType=" .. tostring(battle.战斗指令.命令类型 or "")
            if battle.战斗指令.法术界面 then
                lines[#lines + 1] = "battleSkillWindow=" .. 战斗界面布局.格式化坐标(battle.战斗指令.法术界面.x, battle.战斗指令.法术界面.y)
            end
            if battle.战斗指令.道具栏 then
                lines[#lines + 1] = "battleItemWindow=" .. 战斗界面布局.格式化坐标(battle.战斗指令.道具栏.x, battle.战斗指令.道具栏.y)
                local itemCloseX, itemCloseY = 战斗界面布局.取道具栏控件坐标("关闭按钮")
                local itemSortX, itemSortY = 战斗界面布局.取道具栏控件坐标("整理按钮")
                local itemDepositX, itemDepositY = 战斗界面布局.取道具栏控件坐标("存款按钮")
                lines[#lines + 1] = "battleItemCloseButton=" .. 战斗界面布局.格式化坐标(battle.战斗指令.道具栏.x + itemCloseX, battle.战斗指令.道具栏.y + itemCloseY)
                lines[#lines + 1] = "battleItemSortButton=" .. 战斗界面布局.格式化坐标(battle.战斗指令.道具栏.x + itemSortX, battle.战斗指令.道具栏.y + itemSortY)
                lines[#lines + 1] = "battleItemDepositButton=" .. 战斗界面布局.格式化坐标(battle.战斗指令.道具栏.x + itemDepositX, battle.战斗指令.道具栏.y + itemDepositY)
            end
            if battle.战斗指令.召唤界面 then
                lines[#lines + 1] = "battleSummonWindow=" .. 战斗界面布局.格式化坐标(battle.战斗指令.召唤界面.x, battle.战斗指令.召唤界面.y)
                local summonCloseX, summonCloseY = 战斗界面布局.取召唤栏控件坐标("关闭按钮")
                local summonUpX, summonUpY = 战斗界面布局.取召唤栏控件坐标("上翻按钮")
                local summonConfirmX, summonConfirmY = 战斗界面布局.取召唤栏控件坐标("召唤按钮")
                lines[#lines + 1] = "battleSummonCloseButton=" .. 战斗界面布局.格式化坐标(battle.战斗指令.召唤界面.x + summonCloseX, battle.战斗指令.召唤界面.y + summonCloseY)
                lines[#lines + 1] = "battleSummonUpButton=" .. 战斗界面布局.格式化坐标(battle.战斗指令.召唤界面.x + summonUpX, battle.战斗指令.召唤界面.y + summonUpY)
                lines[#lines + 1] = "battleSummonConfirmButton=" .. 战斗界面布局.格式化坐标(battle.战斗指令.召唤界面.x + summonConfirmX, battle.战斗指令.召唤界面.y + summonConfirmY)
            end
        end
        if battle.自动栏 then
            lines[#lines + 1] = "battleAutoWindow=" .. 战斗界面布局.格式化坐标(battle.自动栏.x, battle.自动栏.y)
            local autoCancelX, autoCancelY = 战斗界面布局.取自动栏控件坐标("取消按钮")
            local autoSettingX, autoSettingY = 战斗界面布局.取自动栏控件坐标("设置按钮")
            lines[#lines + 1] = "battleAutoCancelButton=" .. 战斗界面布局.格式化坐标(battle.自动栏.x + autoCancelX, battle.自动栏.y + autoCancelY)
            lines[#lines + 1] = "battleAutoSettingButton=" .. 战斗界面布局.格式化坐标(battle.自动栏.x + autoSettingX, battle.自动栏.y + autoSettingY)
            lines[#lines + 1] = "battleAutoRoleAction=" .. tostring(battle.自动栏:取自动语句(1) or "")
            lines[#lines + 1] = "battleAutoPetAction=" .. tostring(battle.自动栏:取自动语句(2) or "")
            lines[#lines + 1] = "battleAutoStrategy=" .. tostring(battle.自动栏:取自动策略() or "attack")
        end
        if battle.人物界面 then
            lines[#lines + 1] = "battleCharacterWindow=" .. 战斗界面布局.格式化坐标(battle.人物界面.x, battle.人物界面.y)
            local charCloseX, charCloseY = 战斗界面布局.取人物栏控件坐标("关闭按钮")
            local charResistX, charResistY = 战斗界面布局.取人物栏控件坐标("抗性按钮")
            local charSkillX, charSkillY = 战斗界面布局.取人物栏控件坐标("人物技能")
            lines[#lines + 1] = "battleCharacterCloseButton=" .. 战斗界面布局.格式化坐标(battle.人物界面.x + charCloseX, battle.人物界面.y + charCloseY)
            lines[#lines + 1] = "battleCharacterResistButton=" .. 战斗界面布局.格式化坐标(battle.人物界面.x + charResistX, battle.人物界面.y + charResistY)
            lines[#lines + 1] = "battleCharacterSkillButton=" .. 战斗界面布局.格式化坐标(battle.人物界面.x + charSkillX, battle.人物界面.y + charSkillY)
        end
        if battle.人物抗性 then
            lines[#lines + 1] = "battleCharacterResistWindow=" .. 战斗界面布局.格式化坐标(battle.人物抗性.x, battle.人物抗性.y)
        end
    end
    local renderState = rawget(_G, "renderState")
    if renderState then
        lines[#lines + 1] = "logicalW=" .. tostring(renderState.logicalWidth or "?")
        lines[#lines + 1] = "logicalH=" .. tostring(renderState.logicalHeight or "?")
        lines[#lines + 1] = "scale=" .. tostring(renderState.scale or "?")
    end
    love.filesystem.write(dir .. "/" .. sceneName .. ".txt", table.concat(lines, "\n"))
    writeProbe("[state] exported " .. sceneName)
end

local function enterValidationScene(targetScene)
    local ctrl = rawget(_G, "tp")
    if not ctrl then return end
    local flow = require("script.bootstrap.love_flow_adapter")
    if targetScene == "title" then
        ctrl.进程 = 1
    elseif targetScene == "role_select" then
        ctrl.进程 = 6
    elseif targetScene == "main_city" then
        if ctrl.进程 ~= 4 then
            local roles = flow.loadLocalRoleList() or flow.defaultRoles or {}
            local selectedRole = roles[1] and roles[1].id or 100001
            flow.enterRole(selectedRole)
        end
    elseif targetScene == "battle_idle" then
        if ctrl.进程 ~= 4 then
            local roles = flow.loadLocalRoleList() or flow.defaultRoles or {}
            local selectedRole = roles[1] and roles[1].id or 100001
            flow.enterRole(selectedRole)
        end
    end
    writeProbe("[validate-scene] enter " .. targetScene)
end

love_game_entry.captureValidationSnapshot = captureValidationSnapshot
love_game_entry.exportValidationState = exportValidationState
love_game_entry.enterValidationScene = enterValidationScene

local function appendBattleLog(state, text)
    state.log = state.log or {}
    state.log[#state.log + 1] = text
    while #state.log > 6 do
        table.remove(state.log, 1)
    end
    writeProbe("[battle] " .. tostring(text))
end

local function battleMousePosition()
    if 引擎 and type(引擎.取鼠标坐标) == "function" then
        local mx, my = 引擎.取鼠标坐标()
        return mx or 0, my or 0
    end
    return love.mouse.getPosition()
end

local function _enforceSoftwareCursorOnly()
    if not love or not love.mouse then
        return
    end
    pcall(love.mouse.setVisible, false)
end

local function _drawSoftwareCursorOverlay(ctrl)
    if not ctrl or not ctrl.鼠标 or type(ctrl.鼠标.显示) ~= "function" then
        return
    end
    local mx, my = love.mouse.getPosition()
    if 引擎 and type(引擎.取鼠标坐标) == "function" then
        mx, my = 引擎.取鼠标坐标()
    end
    pcall(ctrl.鼠标.显示, ctrl.鼠标, rawget(_G, "全局dt") or 0, mx, my)
end

local function _enforceSceneNormalCursor(ctrl)
    if not ctrl or tonumber(ctrl.进程) ~= 4 or ctrl.战斗中 then
        return
    end
    if not ctrl.鼠标 or type(ctrl.鼠标.取当前) ~= "function" then
        return
    end
    if ctrl.鼠标.取当前() == "事件" then
        if type(ctrl.鼠标.还原鼠标) == "function" then
            ctrl.鼠标.还原鼠标()
        elseif type(ctrl.鼠标.置鼠标) == "function" then
            ctrl.鼠标.置鼠标("普通")
        end
    end
end

local function finishBattleSession(ctrl, reason)
    -- M25: 提取结算信息
    local battleSource = _battleState and _battleState.source or "unknown"
    local currentMap = type(ctrl) == "table" and ctrl.当前地图 or nil
    local mapMusicFile = type(ctrl) == "table" and type(ctrl.音乐) == "table" and tostring(ctrl.音乐.文件 or "") or "nil"
    if _battleState and _battleState.mode == "real" and love_game_entry._realBattle then
        pcall(function()
            love_game_entry._realBattle:清空残留数据()
        end)
    end
    _battleState = nil
    if ctrl then
        ctrl.战斗中 = false
    end
    love_game_entry._validationBattleFinished = true
    love_game_entry._validationBattleCooldown = 0
    -- M25: 从 service 获取结算数据并显示结算画面
    if not validationMode and reason ~= "validation-service" and reason ~= "validation-timeout" then
        local service = getSinglePlayerService()
        local role = service and type(service.状态) == "table" and type(service.状态.取角色) == "function" and service.状态:取角色()
        local isVictory = reason ~= "defeat" and reason ~= "escape"
        _battleSettlement = {
            result = isVictory and "胜利" or (reason == "escape" and "逃跑" or "失败"),
            source = battleSource,
            exp = isVictory and 50 or 0,
            money = isVictory and 200 or 0,
            roleName = type(role) == "table" and role.名称 or "玩家",
            roleHp = type(role) == "table" and (role.气血 or 0) or 0,
            roleMaxHp = type(role) == "table" and (role.最大气血 or 0) or 0,
            timer = 0,
        }
    end
    writeProbe("[battle] finish reason=" .. tostring(reason or "unknown")
        .. " map=" .. tostring(currentMap)
        .. " mapMusic=" .. tostring(mapMusicFile)
        .. " battleSource=" .. tostring(battleSource))
    -- M27: 停止战斗音乐, 走场景原生路径重放当前地图音乐
    pcall(function()
        if stopBattleBGM then stopBattleBGM() end
        if restartCurrentMapBgm then restartCurrentMapBgm() end
    end)
end

local function getSinglePlayerService()
    local service = rawget(_G, "单机服务")
    if service ~= nil then
        return service
    end
    local flow = require("script.bootstrap.love_flow_adapter")
    if type(flow.getLocalService) == "function" then
        return flow.getLocalService()
    end
    return nil
end

local function dispatchBattlePackets(service, packetList)
    if type(service) ~= "table" or type(packetList) ~= "table" then
        return false, "invalid battle packets"
    end
    for index = 1, #packetList do
        local packet = packetList[index]
        if type(packet) == "table" and type(service.派发回包) == "function" then
            service:派发回包(packet.序号, packet.内容)
        end
    end
    return true
end

-- M24: NPC 加载辅助
local function loadMapNPCs(mapId)
    local ok, _ = pcall(require, "script/data_center/场景NPC")
    if type(场景取假人表) ~= "function" then
        return {}
    end
    local list = 场景取假人表(mapId, nil, 1) or {}
    local npcs = {}
    for i = 1, #list do
        local d = list[i]
        if d and d.名称 and d.名称 ~= "" then
            local isTurtle = tostring(d.名称 or "") == TURTLE_NPC_NAME
            npcs[#npcs + 1] = {
                名称 = d.名称,
                模型 = d.模型 or "",
                分类 = d.分类 or "普通",
                x = (tonumber(d.X) or 0) * 20,  -- 格子→像素
                y = (tonumber(d.Y) or 0) * 20,
                方向 = d.方向 or 0,
                称谓 = d.称谓 or "",
                编号 = i,
                自主游走 = d.自主游走 == true or isTurtle,
                游走范围X = tonumber(d.游走范围X) or (isTurtle and 72 or nil),
                游走范围Y = tonumber(d.游走范围Y) or (isTurtle and 48 or nil),
                游走速度 = tonumber(d.游走速度) or (isTurtle and 28 or nil),
            }
        end
    end
    return npcs
end

local function loadMapTeleports(mapId)
    local ok, _ = pcall(require, "script/data_center/teleport_table")
    if type(场景取传送表) ~= "function" then
        return {}
    end
    local list = 场景取传送表(mapId) or {}
    local teleports = {}
    for index, item in pairs(list) do
        if type(item) == "table" and tonumber(item.x) ~= nil and tonumber(item.y) ~= nil then
            teleports[#teleports + 1] = {
                id = tonumber(index) or (#teleports + 1),
                x = (tonumber(item.x) or 0) * 20,
                y = (tonumber(item.y) or 0) * 20,
                name = tostring(item.切换 or item.名称 or ("传送点" .. tostring(index))),
                visible = item.显示 ~= false,
            }
        end
    end
    table.sort(teleports, function(left, right)
        return (left.id or 0) < (right.id or 0)
    end)
    return teleports
end

_loadMapTeleportAnimation = function()
    if type(_mapTeleportAnim) == "table" then
        return _mapTeleportAnim
    end
    local spritePath = "wdf/animation/c0001.png"
    if not love or not love.graphics or not love.filesystem.getInfo(spritePath) then
        return nil
    end
    local ok, anim = pcall(function()
        local image = love.graphics.newImage(spritePath)
        image:setFilter("nearest", "nearest")
        local imageW, imageH = image:getDimensions()
        local cols, rows = 11, 4
        local frameW = math.floor(imageW / cols)
        local frameH = math.floor(imageH / rows)
        local quads = {}
        local totalFrames = 33
        for row = 0, rows - 1 do
            for col = 0, cols - 1 do
                local index = row * cols + col + 1
                if index <= totalFrames then
                    quads[index] = love.graphics.newQuad(col * frameW, row * frameH, frameW, frameH, imageW, imageH)
                end
            end
        end
        local spriteAnim = {
            image = image,
            quads = quads,
            totalFrames = totalFrames,
            frame = 1,
            elapsed = 0,
            frameDuration = 0.06,
            frameWidth = frameW,
            frameHeight = frameH,
            originX = math.floor(frameW / 2),
            originY = math.floor(frameH * 0.78),
        }
        function spriteAnim:更新(dt)
            self.elapsed = self.elapsed + (tonumber(dt) or 0)
            while self.elapsed >= self.frameDuration do
                self.elapsed = self.elapsed - self.frameDuration
                self.frame = self.frame + 1
                if self.frame > self.totalFrames then
                    self.frame = 1
                end
            end
        end
        function spriteAnim:显示(x, y)
            local drawX = math.floor((x or 0) - self.originX)
            local drawY = math.floor((y or 0) - self.originY)
            local quad = self.quads[self.frame]
            if quad ~= nil then
                love.graphics.draw(self.image, quad, drawX, drawY)
            end
        end
        return spriteAnim
    end)
    if ok and type(anim) == "table" then
        _mapTeleportAnim = anim
        return anim
    end
    return nil
end

local function _requestTeleportByPoint(tpPoint)
    if type(tpPoint) ~= "table" then
        return false
    end
    local now = love.timer.getTime() or 0
    if tonumber(rawget(_G, "_LOVE_TELEPORT_COOLDOWN_UNTIL") or 0) > now then
        return false
    end
    local service = getSinglePlayerService()
    if not (service and type(service.分发器) == "table" and type(service.分发器.处理客户端请求) == "function") then
        return false
    end
    local ok, packets = pcall(service.分发器.处理客户端请求, service.分发器, 1005, {id = tpPoint.id})
    if not ok or type(packets) ~= "table" then
        return false
    end
    local mapTransfer = nil
    for _, pkt in ipairs(packets) do
        if type(pkt) == "table" and pkt.序号 == 1005 and type(pkt.内容) == "table" then
            mapTransfer = pkt.内容
            break
        end
    end
    if mapTransfer then
        local newMapId = tonumber(mapTransfer[1] or mapTransfer.地图编号)
        local newX = tonumber(mapTransfer[2] or mapTransfer.x) or 560
        local newY = tonumber(mapTransfer[3] or mapTransfer.y) or 1260
        if newMapId then
            if _queueMapTransfer(newMapId, newX, newY) then
                local cfg = love_game_entry._teleportTransitionCfg or {}
                rawset(_G, "_LOVE_TELEPORT_COOLDOWN_UNTIL", (love.timer.getTime() or 0) + (tonumber(cfg.teleportEntryCooldown) or 0.35))
                writeProbe("[map] 传送触发: id=" .. tostring(tpPoint.id) .. " -> map=" .. tostring(newMapId))
                return true
            end
        end
    end
    return false
end

local function _createModelStandAnim(modelName, direction)
    local engine = rawget(_G, "引擎")
    local ctrl = rawget(_G, "tp")
    if type(engine) ~= "table" or type(ctrl) ~= "table" or type(ctrl.资源) ~= "table" then
        return nil
    end
    local modelResolver = engine.取大话模型
    if type(modelResolver) ~= "function" or type(ctrl.资源.载入) ~= "function" then
        return nil
    end
    local candidates = {modelName, "逍遥生", "剑侠客"}
    for i = 1, #candidates do
        local name = tostring(candidates[i] or "")
        if name ~= "" then
            local okModel, modelData = pcall(modelResolver, name)
            if okModel and type(modelData) == "table" and modelData[5] and modelData[1] then
                local okAnim, anim = pcall(function()
                    return ctrl.资源:载入(modelData[5], "网易假人动画", modelData[1])
                end)
                if okAnim and type(anim) == "table" then
                    if type(anim.置方向) == "function" then
                        pcall(anim.置方向, anim, tonumber(direction) or 0)
                    end
                    return anim
                end
            end
        end
    end
    return nil
end

local function _createPlayerAnimationSet(modelName, direction)
    local engine = rawget(_G, "引擎")
    local ctrl = rawget(_G, "tp")
    if type(engine) ~= "table" or type(ctrl) ~= "table" or type(ctrl.资源) ~= "table" then
        return nil
    end
    local modelResolver = engine.取大话模型
    if type(modelResolver) ~= "function" or type(ctrl.资源.载入) ~= "function" then
        return nil
    end
    local candidates = {modelName, "逍遥生", "剑侠客"}
    for i = 1, #candidates do
        local name = tostring(candidates[i] or "")
        if name ~= "" then
            local okModel, modelData = pcall(modelResolver, name)
            if okModel and type(modelData) == "table" and modelData[5] and modelData[1] then
                local standId = modelData[1]
                local walkId = modelData[2] or standId
                local runId = modelData[3] or standId
                local playerAnims = {}
                local initialDirection = tonumber(direction) or 0

                local function loadAnim(animId)
                    local okAnim, anim = pcall(function()
                        return ctrl.资源:载入(modelData[5], "网易WDF动画", animId)
                    end)
                    if okAnim and type(anim) == "table" and type(anim.置方向) == "function" then
                        pcall(anim.置方向, anim, initialDirection)
                    end
                    return okAnim and type(anim) == "table" and anim or nil
                end

                playerAnims["静立"] = loadAnim(standId)
                playerAnims["行走"] = loadAnim(walkId) or playerAnims["静立"]
                playerAnims["奔跑"] = loadAnim(runId) or playerAnims["静立"]

                if playerAnims["静立"] or playerAnims["行走"] or playerAnims["奔跑"] then
                    return playerAnims
                end
            end
        end
    end
    return nil
end

local function _setPlayerAnimationDirection(playerAnims, direction)
    if type(playerAnims) ~= "table" then
        return
    end
    local baseAnim = playerAnims["静立"]
    local dir = tonumber(direction) or 0
    if type(baseAnim) == "table" and baseAnim.方向数 and baseAnim.方向数 ~= 8 then
        local normalizeDirection = rawget(_G, "取四至八方向")
        if type(normalizeDirection) == "function" then
            dir = normalizeDirection(dir)
        end
    end
    local actions = {"静立", "行走", "奔跑"}
    for i = 1, #actions do
        local anim = playerAnims[actions[i]]
        if type(anim) == "table" and type(anim.置方向) == "function" then
            pcall(anim.置方向, anim, dir)
        end
    end
end

local function _loadMapClickEffectAnimation(effectId)
    effectId = tonumber(effectId) or 0x00000339
    if type(_mapClickEffectPool) ~= "table" then
        _mapClickEffectPool = {}
    end
    if type(_mapClickEffectWasPrototype) ~= "table" then
        _mapClickEffectWasPrototype = {}
    end
    local effectKey = tostring(effectId)
    local effectPool = _mapClickEffectPool[effectKey]
    if type(effectPool) ~= "table" then
        effectPool = {}
        _mapClickEffectPool[effectKey] = effectPool
    end
    local pooled = effectPool[#effectPool]
    if pooled then
        effectPool[#effectPool] = nil
        pooled.已载入 = 0
        pooled.时间累积 = 0
        if type(pooled.置方向) == "function" then
            pcall(pooled.置方向, pooled, 0, true)
        end
        return pooled
    end
    local ctrl = rawget(_G, "tp")
    if type(ctrl) ~= "table" or type(ctrl.资源) ~= "table" or type(ctrl.资源.载入) ~= "function" then
        return nil
    end
    if type(_mapClickEffectWasPrototype[effectKey]) ~= "table" then
        local ok, anim = pcall(function()
            return ctrl.资源:载入("dhdh.wdf", "网易WDF动画", effectId)
        end)
        if not ok or type(anim) ~= "table" or type(anim.was) ~= "table" then
            return nil
        end
        _mapClickEffectWasPrototype[effectKey] = cloneValue(anim.was)
    end
    local animationClass = require("script/resources/animation_resource")
    local ok, anim = pcall(function()
        return animationClass(nil, nil, cloneValue(_mapClickEffectWasPrototype[effectKey]), 2)
    end)
    if ok and type(anim) == "table" then
        if type(anim.置方向) == "function" then
            pcall(anim.置方向, anim, 0)
        end
        return anim
    end
    return nil
end

local function _spawnMapClickEffect(state, x, y, effectId)
    if type(state) ~= "table" then
        return
    end
    local finalEffectId = tonumber(effectId) or 0x00000339
    local anim = _loadMapClickEffectAnimation(finalEffectId)
    if not anim then
        return
    end
    state.clickEffects = state.clickEffects or {}
    state.clickEffects[#state.clickEffects + 1] = {
        x = math.floor(tonumber(x) or 0),
        y = math.floor(tonumber(y) or 0),
        anim = anim,
        lastFrame = tonumber(anim.当前帧 or anim.开始帧 or 0) or 0,
        effectKey = tostring(finalEffectId),
    }
end

local function _updateMapClickEffects(state, dt)
    if type(state) ~= "table" or type(state.clickEffects) ~= "table" then
        return
    end
    for i = #state.clickEffects, 1, -1 do
        local effect = state.clickEffects[i]
        local anim = type(effect) == "table" and effect.anim or nil
        if type(anim) == "table" and type(anim.更新) == "function" then
            pcall(anim.更新, anim, dt)
        end
        local finished = type(anim) ~= "table"
        if not finished and type(effect) == "table" then
            local currentFrame = tonumber(anim.当前帧)
            local lastFrame = tonumber(effect.lastFrame)
            if currentFrame and lastFrame and currentFrame < lastFrame then
                finished = true
            else
                effect.lastFrame = currentFrame or lastFrame or 0
            end
        end
        if not finished and type(anim) == "table" and tonumber(anim.已载入 or 0) >= 5 and tonumber(anim.帧数 or 0) <= 1 then
            finished = true
        end
        if finished then
            local effectKey = type(effect) == "table" and tostring(effect.effectKey or "") or ""
            local effectPool = type(_mapClickEffectPool) == "table" and _mapClickEffectPool[effectKey] or nil
            if type(effectPool) ~= "table" then
                effectPool = {}
                if type(_mapClickEffectPool) ~= "table" then
                    _mapClickEffectPool = {}
                end
                _mapClickEffectPool[effectKey] = effectPool
            end
            if type(anim) == "table" and #effectPool < 16 then
                effectPool[#effectPool + 1] = anim
            end
            table.remove(state.clickEffects, i)
        end
    end
end

local function _drawMapClickEffects(state, offsetX, offsetY)
    if type(state) ~= "table" or type(state.clickEffects) ~= "table" then
        return
    end
    for i = 1, #state.clickEffects do
        local effect = state.clickEffects[i]
        local anim = type(effect) == "table" and effect.anim or nil
        if type(anim) == "table" and type(anim.显示) == "function" then
            pcall(anim.显示, anim, math.floor((effect.x or 0) + offsetX), math.floor((effect.y or 0) + offsetY))
        end
    end
end

local function _resolveQuickRecoverSfxPath()
    local bases = {}
    local globalBase = rawget(_G, "wdf配置")
    if type(globalBase) == "string" and globalBase ~= "" then
        bases[#bases + 1] = globalBase
    end
    if love and love.filesystem and type(love.filesystem.getSource) == "function" then
        local src = love.filesystem.getSource()
        if type(src) == "string" and src ~= "" then
            bases[#bases + 1] = src .. "/wdf"
        end
    end
    bases[#bases + 1] = "wdf"
    local rel = {"audio/药品.mp3", "Audio/药品.mp3"}
    for i = 1, #bases do
        for j = 1, #rel do
            local path = tostring(bases[i]) .. "/" .. rel[j]
            if love.filesystem.getInfo(path) then
                return path
            end
            local file = io.open(path, "rb")
            if file ~= nil then
                file:close()
                return path
            end
        end
    end
    return "wdf/audio/药品.mp3"
end

local function _playQuickRecoverSfx()
    local path = _resolveQuickRecoverSfxPath()
    local ok, src = pcall(function()
        return love.audio.newSource(path, "static")
    end)
    if not ok or src == nil then
        writeProbe("[recover] 音效加载失败: " .. tostring(path) .. " err=" .. tostring(src))
        return
    end
    local vol = tonumber(rawget(_G, "游戏音效")) or 70
    if vol > 1 then
        vol = vol / 100
    end
    vol = math.max(0.08, math.min(vol, 1))
    src:setVolume(vol)
    src:play()
    _quickRecoverAudio[#_quickRecoverAudio + 1] = src
end

local function _spawnQuickRecoverEffect(kind)
    if type(_mapState) ~= "table" then
        return false
    end
    local effectKind = kind == "加蓝" and "加蓝" or "加血"
    local x = math.floor(tonumber(_mapState.camX) or 0)
    local y = math.floor(tonumber(_mapState.camY) or 0)
    _quickRecoverEffects[#_quickRecoverEffects + 1] = {
        kind = effectKind,
        x = x,
        y = y,
        elapsed = 0,
        duration = 0.65,
    }
    _spawnMapClickEffect(_mapState, x, y, 0x00000017)
    return true
end

local function _updateQuickRecoverEffects(dt)
    for i = #_quickRecoverEffects, 1, -1 do
        local effect = _quickRecoverEffects[i]
        effect.elapsed = (tonumber(effect.elapsed) or 0) + (tonumber(dt) or 0)
        if effect.elapsed >= (tonumber(effect.duration) or 0.65) then
            table.remove(_quickRecoverEffects, i)
        end
    end
end

local function _updateQuickRecoverAudio()
    for i = #_quickRecoverAudio, 1, -1 do
        local src = _quickRecoverAudio[i]
        local playing = false
        if type(src) == "userdata" and src.isPlaying then
            local ok, status = pcall(src.isPlaying, src)
            playing = ok and status or false
        end
        if not playing then
            table.remove(_quickRecoverAudio, i)
        end
    end
end

local function _resolvePlayerDirection(dx, dy)
    local angleResolver = rawget(_G, "取两点角度a")
    local directionResolver = rawget(_G, "取八方向")
    if type(angleResolver) == "function" and type(directionResolver) == "function" then
        local angle = angleResolver(0, 0, dx, dy)
        local direction = directionResolver(math.floor(angle or 0))
        if direction ~= nil then
            return direction
        end
    end
    if math.abs(dx) > math.abs(dy) then
        return dx >= 0 and 7 or 5
    elseif math.abs(dy) > 0 then
        return dy >= 0 and 4 or 6
    end
    return 0
end

local function _isRightClickButton(button)
    return button == 2 or button == "r" or button == "right"
end

local function _hasMoveTarget(state)
    return type(state) == "table" and state.moveTargetX ~= nil and state.moveTargetY ~= nil
end

local function _resolvePlayerAction()
    if type(_mapState) ~= "table" then
        return "静立"
    end
    if _hasMoveTarget(_mapState) then
        local action = _mapState.moveTargetAction or ((_mapState.moveTargetSpeed or 180) >= 300 and "奔跑" or "行走")
        _mapState.currentPlayerAction = action
        return action
    end
    _mapState.currentPlayerAction = "静立"
    return "静立"
end

local function _syncControlledRolePosition(ctrl, state)
    if type(ctrl) ~= "table" or type(state) ~= "table" then
        return
    end
    if type(ctrl.队伍) ~= "table" or type(ctrl.队伍[1]) ~= "table" then
        return
    end
    local role = ctrl.队伍[1]
    local camX = math.floor(tonumber(state.camX) or 0)
    local camY = math.floor(tonumber(state.camY) or 0)
    if type(role.角色坐标) ~= "table" then
        role.角色坐标 = {}
    end
    role.角色坐标.x = camX
    role.角色坐标.y = camY
    if type(role.地图数据) == "table" then
        role.地图数据.x = camX
        role.地图数据.y = camY
    end
end

local function _clearMapMoveState(state)
    if type(state) ~= "table" then
        return
    end
    state.moveTargetX = nil
    state.moveTargetY = nil
    state.moveTargetSpeed = nil
    state.moveTargetAction = nil
    state.movePath = nil
    state.currentPlayerAction = "静立"
end

local function _isWalkableMapPixel(state, pixelX, pixelY)
    if type(state) ~= "table" or type(state.pathfinder) ~= "table" then
        return true
    end
    local gridX = math.floor((tonumber(pixelX) or 0) / 20)
    local gridY = math.floor((tonumber(pixelY) or 0) / 20)
    local ok, walkable = pcall(state.pathfinder.检查点, state.pathfinder, gridX, gridY)
    if not ok then
        return true
    end
    return walkable == true
end

local function _primeMapMoveTarget(state)
    if type(state) ~= "table" then
        return false
    end
    while type(state.movePath) == "table" and #state.movePath > 0 do
        local node = state.movePath[1]
        local nodeX = type(node) == "table" and tonumber(node.x) or nil
        local nodeY = type(node) == "table" and tonumber(node.y) or nil
        if nodeX == nil or nodeY == nil then
            table.remove(state.movePath, 1)
        elseif math.abs((tonumber(state.camX) or 0) - nodeX) <= 4
            and math.abs((tonumber(state.camY) or 0) - nodeY) <= 4 then
            table.remove(state.movePath, 1)
        else
            state.moveTargetX = nodeX
            state.moveTargetY = nodeY
            return true
        end
    end
    state.moveTargetX = nil
    state.moveTargetY = nil
    state.movePath = nil
    return false
end

local function _findNearestWalkableGrid(state, gridX, gridY)
    if type(state) ~= "table" or type(state.pathfinder) ~= "table" then
        return gridX, gridY
    end
    if type(state.pathfinder.取最近点) == "function" then
        local nearest = state.pathfinder:取最近点(gridX, gridY)
        if type(nearest) == "table" and nearest.x ~= nil and nearest.y ~= nil then
            return nearest.x, nearest.y
        end
    end
    local function isWalkable(checkX, checkY)
        local ok, walkable = pcall(state.pathfinder.检查点, state.pathfinder, checkX, checkY)
        return ok and walkable == true
    end
    if isWalkable(gridX, gridY) then
        return gridX, gridY
    end
    for radius = 1, 25 do
        for offsetY = -radius, radius do
            for offsetX = -radius, radius do
                if math.abs(offsetX) == radius or math.abs(offsetY) == radius then
                    local candidateX = gridX + offsetX
                    local candidateY = gridY + offsetY
                    if isWalkable(candidateX, candidateY) then
                        return candidateX, candidateY
                    end
                end
            end
        end
    end
    return nil, nil
end

-- 路径视线检测: 从像素坐标 (px1,py1) 到 (px2,py2) 是否全程可行走
-- 使用网格步进（Bresenham线近似），避免穿墙
local function _hasClearPath(state, px1, py1, px2, py2)
    if type(state.pathfinder) ~= "table"
        or type(state.pathfinder.检查点) ~= "function" then
        return true
    end
    local gx1 = math.floor(px1 / 20)
    local gy1 = math.floor(py1 / 20)
    local gx2 = math.floor(px2 / 20)
    local gy2 = math.floor(py2 / 20)
    local gdx = gx2 - gx1
    local gdy = gy2 - gy1
    local steps = math.max(math.abs(gdx), math.abs(gdy))
    if steps == 0 then return true end
    for i = 0, steps do
        local gx = math.floor(gx1 + gdx * i / steps + 0.5)
        local gy = math.floor(gy1 + gdy * i / steps + 0.5)
        local ok, walkable = pcall(state.pathfinder.检查点, state.pathfinder, gx, gy)
        if not ok or not walkable then
            return false
        end
    end
    return true
end

-- 路径简化: 贪心视线拉取 (string-pulling)
-- 对 A* 产生的锯齿折线，跳过可直线到达的中间节点，减少方向切换频率
local function _simplifyMovePath(state, path)
    if #path <= 2 then return path end
    local result = {path[1]}
    local i = 1
    while i < #path do
        -- 从当前节点向后贪心找最远可直达节点
        local jumped = false
        for j = #path, i + 2, -1 do
            if _hasClearPath(state, path[i].x, path[i].y, path[j].x, path[j].y) then
                result[#result + 1] = path[j]
                i = j
                jumped = true
                break
            end
        end
        if not jumped then
            -- 无法跳跃，顺序前进一步
            i = i + 1
            result[#result + 1] = path[i]
        end
    end
    return result
end

local function _buildMapMovePath(state, targetX, targetY)
    if type(state) ~= "table" or type(state.pathfinder) ~= "table" then
        return nil
    end
    local startGridX = math.floor((tonumber(state.camX) or 0) / 20)
    local startGridY = math.floor((tonumber(state.camY) or 0) / 20)
    local targetGridX = math.floor((tonumber(targetX) or 0) / 20)
    local targetGridY = math.floor((tonumber(targetY) or 0) / 20)

    startGridX, startGridY = _findNearestWalkableGrid(state, startGridX, startGridY)
    targetGridX, targetGridY = _findNearestWalkableGrid(state, targetGridX, targetGridY)
    if startGridX == nil or startGridY == nil or targetGridX == nil or targetGridY == nil then
        return nil
    end
    if startGridX == targetGridX and startGridY == targetGridY then
        return {{x = targetGridX * 20, y = targetGridY * 20}}
    end

    local ok, rawPath = pcall(state.pathfinder.取路径, state.pathfinder, startGridX, startGridY, targetGridX, targetGridY)
    if not ok or type(rawPath) ~= "table" then
        if not love_game_entry._pathBuildErrorLogged then
            love_game_entry._pathBuildErrorLogged = true
            writeProbe("[map-collision] path build failed: " .. tostring(rawPath))
        end
        return nil
    end

    local normalizedPath = {}
    local lastX, lastY = nil, nil
    if #rawPath == 0 then
        normalizedPath[1] = {x = targetGridX * 20, y = targetGridY * 20}
    else
        for index = 1, #rawPath do
            local node = rawPath[index]
            local gridX = type(node) == "table" and tonumber(node.x) or nil
            local gridY = type(node) == "table" and tonumber(node.y) or nil
            if gridX ~= nil and gridY ~= nil then
                local pixelNodeX = math.max(0, math.min(math.floor(gridX * 20), tonumber(state.width) or math.floor(gridX * 20)))
                local pixelNodeY = math.max(0, math.min(math.floor(gridY * 20), tonumber(state.height) or math.floor(gridY * 20)))
                if lastX ~= pixelNodeX or lastY ~= pixelNodeY then
                    normalizedPath[#normalizedPath + 1] = {x = pixelNodeX, y = pixelNodeY}
                    lastX = pixelNodeX
                    lastY = pixelNodeY
                end
            end
        end
    end

    if #normalizedPath == 0 then
        return nil
    end
    if #normalizedPath > 1 then
        local first = normalizedPath[1]
        if type(first) == "table"
            and first.x == startGridX * 20
            and first.y == startGridY * 20 then
            table.remove(normalizedPath, 1)
        end
    end
    -- 路径简化: 去除可直线到达的中间节点，消除锯齿引起的高频方向切换
    local simplifiedPath = _simplifyMovePath(state, normalizedPath)
    return simplifiedPath
end

local function _requestMapMove(state, targetX, targetY, moveSpeed, moveAction)
    if type(state) ~= "table" then
        return false
    end
    local clampedX = math.max(0, math.min(math.floor(tonumber(targetX) or 0), tonumber(state.width) or math.floor(tonumber(targetX) or 0)))
    local clampedY = math.max(0, math.min(math.floor(tonumber(targetY) or 0), tonumber(state.height) or math.floor(tonumber(targetY) or 0)))
    state.moveTargetSpeed = tonumber(moveSpeed) or 180
    state.moveTargetAction = moveAction or (state.moveTargetSpeed >= 300 and "奔跑" or "行走")

    if type(state.pathfinder) == "table" then
        local movePath = _buildMapMovePath(state, clampedX, clampedY)
        if type(movePath) ~= "table" or #movePath == 0 then
            _clearMapMoveState(state)
            return false
        end
        state.movePath = movePath
        return _primeMapMoveTarget(state)
    end

    state.movePath = {{x = clampedX, y = clampedY}}
    return _primeMapMoveTarget(state)
end

local function _applyManualMapMove(state, deltaX, deltaY)
    if type(state) ~= "table" then
        return
    end
    local nextX = math.max(0, math.min((tonumber(state.camX) or 0) + (tonumber(deltaX) or 0), tonumber(state.width) or 0))
    if _isWalkableMapPixel(state, nextX, state.camY) then
        state.camX = nextX
    end
    local nextY = math.max(0, math.min((tonumber(state.camY) or 0) + (tonumber(deltaY) or 0), tonumber(state.height) or 0))
    if _isWalkableMapPixel(state, state.camX, nextY) then
        state.camY = nextY
    end
end

-- M24: 地图遮罩加载 (安全模式, 限制数量避免阻塞)
local function loadMapMasks(mapObj)
    local masks = {}
    local maskCount = mapObj.MaskNum or mapObj.遮罩数量 or 0
    if maskCount <= 0 then return masks end
    local maxMasks = math.min(maskCount, 200)  -- 安全限制
    for i = 0, maxMasks - 1 do
        local mOk, spr, mx, my = pcall(function()
            return mapObj:取遮罩(i)
        end)
        if mOk and spr then
            masks[#masks + 1] = {sprite = spr, x = mx or 0, y = my or 0}
        end
    end
    return masks
end

local function _getNpcOverlayColor(category)
    if category == "任务" then
        return 0.95, 0.85, 0.2
    elseif category == "传送" then
        return 0.3, 0.9, 0.4
    elseif category == "商业" then
        return 0.4, 0.7, 1.0
    end
    return 0.82, 0.82, 0.82
end

local function _drawOverlayLabel(font, text, centerX, topY, r, g, b)
    if type(text) ~= "string" or text == "" then
        return
    end
    local utf8lib = rawget(_G, "utf8") or utf8
    if utf8lib and type(utf8lib.len) == "function" then
        local ok = pcall(utf8lib.len, text)
        if not ok then
            return
        end
    end
    local textW = font:getWidth(text)
    love.graphics.setFont(font)
    love.graphics.setColor(r, g, b, 1)
    love.graphics.print(text, centerX - textW / 2, topY)
end


local function _getSceneOverlayFont()
    if love_game_entry._sceneOverlayFont then
        return love_game_entry._sceneOverlayFont
    end
    local fontPath = "wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf"
    local font
    if love.filesystem.getInfo(fontPath) then
        font = love.graphics.newFont(fontPath, 16)
    else
        font = love.graphics.newFont(16)
    end
    love_game_entry._sceneOverlayFont = font
    return font
end

local function _getMapHudFont()
    if love_game_entry._mapHudFont then
        return love_game_entry._mapHudFont
    end
    local fontPath = "wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf"
    local font
    if love.filesystem.getInfo(fontPath) then
        font = love.graphics.newFont(fontPath, 14)
    else
        font = love.graphics.newFont(14)
    end
    love_game_entry._mapHudFont = font
    return font
end

local function _getActorNameOffsetY()
    local offsetY = tonumber(love_game_entry._playerNameOffsetY)
    if not offsetY then
        offsetY = 12
        love_game_entry._playerNameOffsetY = offsetY
    end
    return offsetY
end

local function _drawQuickRecoverEffects(offsetX, offsetY)
    if #_quickRecoverEffects <= 0 then
        return
    end
    local font = _getSceneOverlayFont()
    if not font then
        return
    end
    love.graphics.setFont(font)
    for i = 1, #_quickRecoverEffects do
        local effect = _quickRecoverEffects[i]
        local duration = tonumber(effect.duration) or 0.65
        local progress = duration > 0 and math.min(1, math.max(0, (tonumber(effect.elapsed) or 0) / duration)) or 1
        local alpha = 1 - progress
        local rise = math.floor(24 * progress)
        local text = effect.kind == "加蓝" and "MP +++" or "HP +++"
        local r, g, b = 0.55, 0.95, 0.55
        if effect.kind == "加蓝" then
            r, g, b = 0.45, 0.78, 1
        end
        local sx = math.floor((tonumber(effect.x) or 0) + (tonumber(offsetX) or 0))
        local sy = math.floor((tonumber(effect.y) or 0) + (tonumber(offsetY) or 0) - 58 - rise)
        local textW = font:getWidth(text)
        love.graphics.setColor(0, 0, 0, alpha * 0.65)
        love.graphics.print(text, sx - textW / 2 + 1, sy + 1)
        love.graphics.setColor(r, g, b, alpha)
        love.graphics.print(text, sx - textW / 2, sy)
    end
    love.graphics.setColor(1, 1, 1, 1)
end

local function _drawNpcOverlayMarker(npc, index, screenX, screenY, font)
    local r, g, b = _getNpcOverlayColor(npc.分类)
    local label = tostring(npc.名称 or ("NPC" .. tostring(index)))
    local labelY = screenY + _getActorNameOffsetY()
    _drawOverlayLabel(font, label, screenX, labelY, r, g, b)

    return 18
end

local function _drawTeleportOverlayMarker(tpPoint, index, screenX, screenY, font)
    local label = "TP" .. tostring(tpPoint.id or index)
    local anim = _loadMapTeleportAnimation()
    if type(anim) == "table" and type(anim.显示) == "function" then
        pcall(anim.显示, anim, screenX, screenY)
    else
        local pulse = 0.5 + 0.5 * math.sin((love.timer.getTime() or 0) * 3.5)
        local markerSize = 10 + pulse * 3
        love.graphics.setColor(0.08, 0.18, 0.14, 0.22)
        love.graphics.polygon(
            "fill",
            screenX, screenY - (markerSize + 5),
            screenX + (markerSize + 5), screenY,
            screenX, screenY + (markerSize + 5),
            screenX - (markerSize + 5), screenY
        )
        love.graphics.setColor(0.2, 0.95, 0.7, 0.9)
        love.graphics.polygon(
            "line",
            screenX, screenY - markerSize,
            screenX + markerSize, screenY,
            screenX, screenY + markerSize,
            screenX - markerSize, screenY
        )
    end
    _drawOverlayLabel(font, label, screenX, screenY - 34, 0.7, 1, 0.9)
    return 36
end

-- M24: 打开 NPC 对话
local function openNPCDialog(npcData, mapId)
    if tostring(npcData.名称 or "") == FISHERMAN_NPC_NAME and tonumber(mapId or 0) == 1208 then
        _dialogState = {
            npcName = FISHERMAN_NPC_NAME,
            npcModel = npcData.模型 or "老渔夫",
            text = "孩子，要去渔村哪里？",
            options = {"渔村北", "渔村东", "算了"},
            npcIndex = npcData.编号,
            mapId = mapId,
        }
        writeProbe("[npc] 打开对话: 渔夫")
        return
    end
    local service = getSinglePlayerService()
    if not service then
        _dialogState = {
            npcName = npcData.名称 or "NPC",
            npcModel = npcData.模型 or "",
            text = "（无法连接本地服务）",
            options = {"关闭"},
            npcIndex = npcData.编号,
            mapId = mapId,
        }
        return
    end
    -- 通过分发器直接获取回包, 不走派发回包回调
    local packets = {}
    if type(service.分发器) == "table" and type(service.分发器.处理客户端请求) == "function" then
        local ok, result = pcall(service.分发器.处理客户端请求, service.分发器, 1501, {
            地图 = mapId,
            编号 = npcData.编号,
            名称 = npcData.名称,
        })
        if ok and type(result) == "table" then
            packets = result
        end
    end
    -- 从回包中解析对话内容
    for _, pkt in ipairs(packets) do
        if pkt.序号 == 1501 and type(pkt.内容) == "table" then
            _dialogState = {
                npcName = pkt.内容.名称 or npcData.名称 or "NPC",
                npcModel = pkt.内容.模型 or npcData.模型 or "",
                text = pkt.内容.对话 or "……",
                options = pkt.内容.选项 or {"关闭"},
                npcIndex = npcData.编号,
                mapId = mapId,
            }
            writeProbe("[npc] 打开对话: " .. tostring(npcData.名称))
            return
        end
    end
    -- 兜底对话
    _dialogState = {
        npcName = npcData.名称 or "NPC",
        npcModel = npcData.模型 or "",
        text = "你好，旅行者。",
        options = {"关闭"},
        npcIndex = npcData.编号,
        mapId = mapId,
    }
end

-- M24: 选择对话选项
local function selectDialogOption(optionText)
    if not _dialogState then return end
    local service = getSinglePlayerService()
    if not service then
        _dialogState = nil
        return
    end
    -- 关闭类选项
    if optionText == "关闭" or optionText == "我只是看看" or optionText == "我再逛逛"
       or optionText == "我再看看" or optionText == "先不买了" or optionText == "我先忙别的"
       or optionText == "我先四处看看" or optionText == "我身上也不宽裕" or optionText == "我知道了"
       or optionText == "算了" then
        _dialogState = nil
        writeProbe("[npc] 关闭对话: " .. tostring(optionText))
        return
    end
    if _dialogState.npcName == FISHERMAN_NPC_NAME and optionText == "渔村北" then
        local newMapId, newX, newY = 1208, 21 * 20, 7 * 20
        if type(_mapState) == "table" and type(_mapState.teleports) == "table" then
            for i = 1, #_mapState.teleports do
                local tpPoint = _mapState.teleports[i]
                if type(tpPoint) == "table" and tonumber(tpPoint.id) == 6 then
                    newX = tonumber(tpPoint.x) or newX
                    newY = tonumber(tpPoint.y) or newY
                    break
                end
            end
        end
        -- 避免落点仍在传送触发区内导致立刻被传送回去
        newX = newX + 80
        newY = newY + 80
        if type(_mapState) == "table" then
            local mapW = tonumber(_mapState.width) or newX
            local mapH = tonumber(_mapState.height) or newY
            newX = math.max(0, math.min(newX, mapW))
            newY = math.max(0, math.min(newY, mapH))
        end
        if _queueMapTransfer(newMapId, newX, newY) then
            _dialogState = nil
            writeProbe("[map] 渔夫传送: 渔村北 pos=(" .. math.floor(newX) .. "," .. math.floor(newY) .. ")")
        end
        return
    end
    if _dialogState.npcName == FISHERMAN_NPC_NAME and optionText == "渔村东" then
        local newMapId, newX, newY = 1208, 155 * 20, 110 * 20
        if type(_mapState) == "table" and type(_mapState.teleports) == "table" then
            for i = 1, #_mapState.teleports do
                local tpPoint = _mapState.teleports[i]
                if type(tpPoint) == "table" and tonumber(tpPoint.id) == 5 then
                    newX = tonumber(tpPoint.x) or newX
                    newY = tonumber(tpPoint.y) or newY
                    break
                end
            end
        end
        -- 避免落点仍在传送触发区内导致立刻被传送回去
        newX = newX - 80
        newY = newY - 80
        if type(_mapState) == "table" then
            local mapW = tonumber(_mapState.width) or newX
            local mapH = tonumber(_mapState.height) or newY
            newX = math.max(0, math.min(newX, mapW))
            newY = math.max(0, math.min(newY, mapH))
        end
        if _queueMapTransfer(newMapId, newX, newY) then
            _dialogState = nil
            writeProbe("[map] 渔夫传送: 渔村东 pos=(" .. math.floor(newX) .. "," .. math.floor(newY) .. ")")
        end
        return
    end
    if _dialogState.npcName == TURTLE_NPC_NAME and optionText == "开始比试" then
        local ctrl = rawget(_G, "tp")
        _dialogState = nil
        if type(ctrl) == "table" then
            startBattle(ctrl, "mouse")
            writeProbe("[npc] 大海龟直连进入战斗")
        end
        return
    end
    -- 通过分发器获取下一步回包
    local packets = {}
    if type(service.分发器) == "table" and type(service.分发器.处理客户端请求) == "function" then
        local ok, result = pcall(service.分发器.处理客户端请求, service.分发器, 1502, {事件 = optionText})
        if ok and type(result) == "table" then packets = result end
    end
    -- 处理回包
    local newDialog = nil
    local mapTransfer = nil
    for _, pkt in ipairs(packets) do
        if pkt.序号 == 1501 and type(pkt.内容) == "table" then
            newDialog = {
                npcName = pkt.内容.名称 or _dialogState.npcName,
                npcModel = pkt.内容.模型 or "",
                text = pkt.内容.对话 or "……",
                options = pkt.内容.选项 or {"关闭"},
                npcIndex = _dialogState.npcIndex,
                mapId = _dialogState.mapId,
            }
        elseif pkt.序号 == 1005 and type(pkt.内容) == "table" then
            mapTransfer = pkt.内容
        elseif pkt.序号 == 7 and type(pkt.内容) == "string" then
            -- 系统消息
            newDialog = {
                npcName = "系统",
                text = pkt.内容,
                options = {"关闭"},
                npcIndex = _dialogState.npcIndex,
                mapId = _dialogState.mapId,
            }
        end
    end
    if mapTransfer then
        -- 地图传送
        local newMapId = tonumber(mapTransfer[1] or mapTransfer.地图编号)
        local newX = tonumber(mapTransfer[2] or mapTransfer.x) or 560
        local newY = tonumber(mapTransfer[3] or mapTransfer.y) or 1260
        if newMapId then
            if _queueMapTransfer(newMapId, newX, newY) then
                _dialogState = nil
                writeProbe("[map] 传送指令: map=" .. newMapId .. " pos=(" .. newX .. "," .. newY .. ")")
                return
            end
        end
    end
    if newDialog then
        _dialogState = newDialog
    else
        _dialogState = nil
    end
end

-- M24: 执行地图传送
executeMapTransfer = function(ctrl)
    local transfer = love_game_entry._pendingMapTransfer
    if not transfer then return end
    love_game_entry._pendingMapTransfer = nil
    local newMapId = normalizeMapId(transfer.mapId)
    local newX = transfer.x or 560
    local newY = transfer.y or 1260
    writeProbe("[map] 执行传送: " .. tostring(newMapId) .. " (" .. newX .. "," .. newY .. ")")
    -- 清除旧地图状态
    _mapState = nil
    _dialogState = nil
    love_game_entry._tileRenderLogged = false
    love_game_entry._moveProbeLogged = false
    love_game_entry._npcRenderLogged = false
    if type(ctrl) == "table" and type(ctrl.场景) == "table" and type(ctrl.场景.人物) == "table" then
        pcall(ctrl.场景.人物.停止移动, ctrl.场景.人物)
        ctrl.场景.人物.目标格子 = {}
        ctrl.场景.人物.移动 = false
        ctrl.场景.人物.行走开关 = false
    end
    -- 更新角色地图数据
    if ctrl.队伍 and ctrl.队伍[1] then
        ctrl.队伍[1].地图数据 = ctrl.队伍[1].地图数据 or {}
        ctrl.队伍[1].地图数据.编号 = newMapId
        ctrl.队伍[1].地图数据.x = newX
        ctrl.队伍[1].地图数据.y = newY
        ctrl.队伍[1].角色坐标 = ctrl.队伍[1].角色坐标 or {}
        ctrl.队伍[1].角色坐标.x = newX
        ctrl.队伍[1].角色坐标.y = newY
    end
    ctrl.当前地图 = newMapId
    -- 保存到存档
    local account = currentAccount()
    local roleId = ctrl.队伍 and ctrl.队伍[1] and ctrl.队伍[1].数字id or 100001
    local roleData = ctrl.队伍 and ctrl.队伍[1]
    if roleData then
        pcall(persistRoleToRepositories, account, roleId, roleData, newMapId, newX, newY)
    end
end

local function shrinkValidationBattle(service, packetList)
    if not validationMode or type(service) ~= "table" or type(packetList) ~= "table" then
        return packetList
    end
    local localBattle = type(service.状态) == "table" and type(service.状态.取单机战斗) == "function" and service.状态:取单机战斗() or nil
    if type(localBattle) ~= "table" or type(localBattle.单位组) ~= "table" then
        return packetList
    end

    local keepOrdinals = {}
    local trimmedUnits = {}
    for index = 1, #localBattle.单位组 do
        local unit = localBattle.单位组[index]
        if type(unit) == "table" and unit.来源 == "角色" and unit.队伍 == 1 then
            keepOrdinals[#keepOrdinals + 1] = index
            local copy = table.loadstring(table.tostring(unit))
            copy.编号 = #trimmedUnits + 1
            trimmedUnits[#trimmedUnits + 1] = copy
            break
        end
    end
    for index = 1, #localBattle.单位组 do
        local unit = localBattle.单位组[index]
        if type(unit) == "table" and unit.来源 == "敌方" and unit.队伍 == 2 then
            keepOrdinals[#keepOrdinals + 1] = index
            local copy = table.loadstring(table.tostring(unit))
            copy.编号 = #trimmedUnits + 1
            copy.位置 = 1
            trimmedUnits[#trimmedUnits + 1] = copy
            break
        end
    end
    if #trimmedUnits < 2 then
        return packetList
    end

    localBattle.单位组 = trimmedUnits
    localBattle.当前命令单位 = {1}
    localBattle.行动顺序 = {}
    localBattle.最近流程 = {}
    localBattle.待处理结果 = nil
    if type(service.状态) == "table" and type(service.状态.设置单机战斗) == "function" then
        service.状态:设置单机战斗(localBattle)
    end

    local keepMap = {}
    for _, ordinal in ipairs(keepOrdinals) do
        keepMap[ordinal] = true
    end
    local trimmedPackets = {}
    local unitPacketOrdinal = 0
    for index = 1, #packetList do
        local packet = packetList[index]
        if type(packet) == "table" and packet.序号 == 5501 and type(packet.内容) == "table" then
            local content = table.loadstring(table.tostring(packet.内容))
            content.总数 = #trimmedUnits
            trimmedPackets[#trimmedPackets + 1] = {序号 = packet.序号, 内容 = content}
        elseif type(packet) == "table" and packet.序号 == 5502 then
            unitPacketOrdinal = unitPacketOrdinal + 1
            if keepMap[unitPacketOrdinal] then
                trimmedPackets[#trimmedPackets + 1] = packet
            end
        else
            trimmedPackets[#trimmedPackets + 1] = packet
        end
    end
    writeProbe("[battle-real] validation battle trimmed units=" .. tostring(#trimmedUnits))
    return trimmedPackets
end

local function submitAutoBattleCommand(ctrl)
    if not _battleState or _battleState.mode ~= "real" then
        return false
    end
    local service = getSinglePlayerService()
    if type(service) ~= "table" or type(service.发送数据) ~= "function" then
        return false
    end
    local battle = love_game_entry._realBattle
    if type(battle) ~= "table" or battle.进程 ~= "命令" then
        return false
    end
    local canOperate = type(battle.战斗指令) == "table" and type(battle.战斗指令.单位编号) == "table" and battle.战斗指令.单位编号 or nil
    if type(canOperate) ~= "table" or #canOperate <= 0 then
        return false
    end
    local targetIndex = 0
    local localBattle = type(service.状态) == "table" and type(service.状态.取单机战斗) == "function" and service.状态:取单机战斗() or nil
    if type(localBattle) == "table" and type(localBattle.单位组) == "table" then
        for index = 1, #localBattle.单位组 do
            local unit = localBattle.单位组[index]
            if type(unit) == "table" and tonumber(unit.队伍 or 0) == 2 and unit.离场 ~= true and (tonumber(unit.气血 or 0) or 0) > 0 then
                targetIndex = index
                break
            end
        end
        if targetIndex == 0 then
            for index = 1, #localBattle.单位组 do
                local unit = localBattle.单位组[index]
                if type(unit) == "table" and tonumber(unit.队伍 or 0) == 2 then
                    targetIndex = index
                    break
                end
            end
        end
    end
    if targetIndex <= 0 then
        return false
    end
    local function buildAutoCommand(unitIndex)
        local battleUnit = type(battle.战斗单位) == "table" and battle.战斗单位[unitIndex] or nil
        local autoCommand = type(battleUnit) == "table" and type(battleUnit.数据) == "table" and battleUnit.数据.自动指令 or nil
        if type(autoCommand) == "table" and tostring(autoCommand.类型 or "") == "法术" and tostring(autoCommand.参数 or "") ~= "" then
            return {
                类型 = "法术",
                目标 = targetIndex,
                参数 = tostring(autoCommand.参数 or ""),
                附加 = tonumber(autoCommand.附加 or 0) or 0,
            }
        end
        return {类型 = "攻击", 目标 = targetIndex, 参数 = "", 附加 = 4}
    end
    local commands = {}
    for index = 1, #canOperate do
        if validationMode and index == 1 then
            commands[index] = {类型 = "法术", 目标 = targetIndex, 参数 = "雷霆霹雳", 附加 = 3}
        else
            commands[index] = buildAutoCommand(canOperate[index])
        end
    end
    local ok, err = pcall(function()
        service:发送数据(5502, commands, 1)
    end)
    if not ok then
        writeProbe("[battle-real] auto command failed: " .. tostring(err))
        return false
    end
    _battleState.autoCommandCount = (_battleState.autoCommandCount or 0) + 1
    _battleState.lastCommandRound = tonumber(battle.回合数 or 0) or 0
    writeProbe("[battle-real] auto attack submitted round=" .. tostring(_battleState.lastCommandRound) .. " target=" .. tostring(targetIndex))
    return true
end

local function installSendDataBridge()
    if love_game_entry._sendDataInstalled then
        return
    end
    love_game_entry._originalSendData = rawget(_G, "发送数据")
    rawset(_G, "发送数据", function(opcode, payload, arrayTransform)
        if _battleState and _battleState.mode == "real" then
            local service = getSinglePlayerService()
            if opcode == 5501 then
                writeProbe("[battle-real] client opcode=5501 payload=" .. tostring(type(payload) == "table" and payload.名称 or payload))
            elseif opcode == 5502 then
                local commandType = nil
                local commandTarget = nil
                if type(payload) == "table" then
                    for index = 1, #payload do
                        local command = payload[index]
                        if type(command) == "table" then
                            commandType = commandType or tostring(command.类型 or "")
                            commandTarget = commandTarget or tostring(command.目标 or "")
                        end
                    end
                end
                writeProbe("[battle-real] client opcode=5502 提交战斗命令 type=" .. tostring(commandType or "")
                    .. " target=" .. tostring(commandTarget or "")
                    .. " payloadType=" .. tostring(type(payload)))
            elseif opcode == 5503 then
                writeProbe("[battle-real] client opcode=5503 请求继续战斗")
            elseif opcode == 5504 then
                writeProbe("[battle-real] client opcode=5504 打开道具")
            elseif opcode == 5505 then
                writeProbe("[battle-real] client opcode=5505 打开召唤")
            end
            if type(service) == "table" and type(service.发送数据) == "function" then
                return service:发送数据(opcode, payload, arrayTransform)
            end
        end
        local original = love_game_entry._originalSendData
        if type(original) == "function" then
            return original(opcode, payload, arrayTransform)
        end
        local client = rawget(_G, "客户端")
        if type(client) == "table" and type(client.发送数据) == "function" then
            return client:发送数据(opcode, payload, arrayTransform)
        end
        writeProbe("[send] ignored opcode=" .. tostring(opcode))
    end)
    love_game_entry._sendDataInstalled = true
end

local function ensureBattleRuntime(ctrl)
    if love_game_entry._realBattle then
        return love_game_entry._realBattle
    end
    rawset(_G, "战斗指令类", require("script/battle/battle_command"))
    rawset(_G, "战斗单位类", require("script/game_battle/battle_unit"))
    rawset(_G, "战斗动画类", require("script/battle/battle_animation"))
    rawset(_G, "孩子动画类", require("script/battle/child_animation"))
    local battleFactory = require("script/battle/battle_scene")
    local battle = battleFactory(ctrl)
    rawset(_G, "战斗类", battle)
    love_game_entry._realBattle = battle
    writeProbe("[battle-real] runtime ready")
    return battle
end

local function startRealBattle(ctrl, source)
    if _battleState then
        return true
    end
    local ok, result = pcall(function()
        installSendDataBridge()
        local battle = ensureBattleRuntime(ctrl)
        battle:清空残留数据()
        local service = getSinglePlayerService()
        if type(service) ~= "table" or type(service.分发器) ~= "table" or type(service.分发器.战斗服务) ~= "table" then
            error("singleplayer battle service unavailable")
        end
        if validationMode and type(service.状态) == "table" and type(service.状态.取角色) == "function" then
            local role = service.状态:取角色()
            if type(role) == "table" then
                role.等级 = math.max(tonumber(role.等级 or 0) or 0, 160)
                role.伤害 = math.max(tonumber(role.伤害 or 0) or 0, 880)
                role.灵力 = math.max(tonumber(role.灵力 or 0) or 0, 720)
                role.速度 = math.max(tonumber(role.速度 or 0) or 0, 260)
                role.魔法 = math.max(tonumber(role.魔法 or 0) or 0, 2600)
                role.最大魔法 = math.max(tonumber(role.最大魔法 or 0) or 0, 2600)
                if type(role.宝宝列表) == "table" and type(role.宝宝列表[1]) == "table" then
                    role.宝宝列表[1].攻击 = math.max(tonumber(role.宝宝列表[1].攻击 or 0) or 0, 520)
                    role.宝宝列表[1].速度 = math.max(tonumber(role.宝宝列表[1].速度 or 0) or 0, 180)
                end
                if type(service.状态.设置角色) == "function" then
                    service.状态:设置角色(role)
                end
            end
        end
        local packets = nil
        if source == "encounter" and _mapState and type(_mapState) == "table" and _mapState.mapId then
            packets = service.分发器.战斗服务:创建地图遇怪回包(_mapState.mapId)
        else
            packets = service.分发器.战斗服务:创建试炼战斗回包()
        end
        if validationMode then
            packets = shrinkValidationBattle(service, packets)
        end
        local dispatched, dispatchErr = dispatchBattlePackets(service, packets)
        if not dispatched then
            error(dispatchErr)
        end
        return battle
    end)
    if not ok then
        writeProbe("[battle-real] start failed: " .. tostring(result))
        return false, tostring(result)
    end

    _battleState = {
        mode = "real",
        source = source or "manual",
        timer = 0,
        battle = result,
        autoCommandCount = 0,
        lastCommandRound = 0,
        autoMode = false,
    }
    writeProbe("[battle-real] entered source=" .. tostring(source or "manual")
        .. " map=" .. tostring(type(ctrl) == "table" and ctrl.当前地图 or nil)
        .. " mapMusic=" .. tostring(type(ctrl) == "table" and type(ctrl.音乐) == "table" and ctrl.音乐.文件 or nil))
    -- M27: 暂停BGM, 播放战斗音乐
    if stopCurrentMapBgm then stopCurrentMapBgm() end
    pauseBGM()
    playBattleBGM()
    return true
end

local function updateRealBattle(dt, ctrl)
    if not _battleState or _battleState.mode ~= "real" or not love_game_entry._realBattle then
        return
    end
    local mx, my = battleMousePosition()
    local ok, err = pcall(love_game_entry._realBattle.更新, love_game_entry._realBattle, dt, mx, my)
    if not ok and not love_game_entry._realBattleUpdateLogged then
        love_game_entry._realBattleUpdateLogged = true
        writeProbe("[battle-real] update failed: " .. tostring(err))
    end
    _battleState.timer = (_battleState.timer or 0) + dt
    -- M25: 非验证模式 — 默认交给原始战斗命令栏，LOVE overlay 仅在显式开启时接管
    if not validationMode then
        if type(love_game_entry._realBattle) == "table"
            and love_game_entry._realBattle.进程 == "命令"
            and (_battleState.lastCommandRound or -1) < (tonumber(love_game_entry._realBattle.回合数 or 0) or 0) then
            if useLoveBattleOverlay() and _battleState.autoMode ~= false then
                submitAutoBattleCommand(ctrl)
            end
        end
        if ctrl and ctrl.战斗中 == false then
            local battleCtx = nil
            local service = getSinglePlayerService()
            if service and type(service.状态) == "table" and type(service.状态.取单机战斗) == "function" then
                battleCtx = service.状态:取单机战斗()
            end
            local reason = "victory"
            if type(battleCtx) == "table" and battleCtx.待处理结果 == "失败" then
                reason = "defeat"
            end
            finishBattleSession(ctrl, reason)
            return
        end
        if _battleState.timer >= 180.0 then
            finishBattleSession(ctrl, "timeout")
        end
    end
    if validationMode then
        if type(love_game_entry._realBattle) == "table"
            and love_game_entry._realBattle.进程 == "命令"
            and (_battleState.lastCommandRound or -1) < (tonumber(love_game_entry._realBattle.回合数 or 0) or 0) then
            submitAutoBattleCommand(ctrl)
        end
        if ctrl and ctrl.战斗中 == false then
            finishBattleSession(ctrl, "validation-service")
            return
        end
        if _battleState.timer >= 45.0 then
            finishBattleSession(ctrl, "validation-timeout")
        end
    end
end

local function drawRealBattle(dt)
    if not _battleState or _battleState.mode ~= "real" or not love_game_entry._realBattle then
        return false
    end
    local mx, my = battleMousePosition()
    local ok, err = pcall(love_game_entry._realBattle.显示, love_game_entry._realBattle, dt or 0, mx, my)
    if not ok and not love_game_entry._realBattleDrawLogged then
        love_game_entry._realBattleDrawLogged = true
        writeProbe("[battle-real] draw failed: " .. tostring(err))
    end
    if not ok and _battleState then
        _battleState.drawError = tostring(err)
    end
    return ok
end

local function drawRealBattleFailurePanel()
    local font = love_game_entry._fallbackFont
    if not font then
        return
    end
    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()
    local message = type(_battleState) == "table" and tostring(_battleState.drawError or "unknown") or "unknown"
    local lines = {
        "真实战斗绘制失败",
        "已阻止回退到最小战斗验证界面，避免继续黑屏。",
        "请查看 codex_love_probe.txt 中的 [battle-real] draw failed 日志。",
        "错误: " .. message,
    }

    love.graphics.setColor(0.04, 0.04, 0.06, 1)
    love.graphics.rectangle("fill", 0, 0, sw, sh)
    love.graphics.setColor(0.15, 0.1, 0.1, 0.96)
    love.graphics.rectangle("fill", 64, 92, sw - 128, sh - 184, 12, 12)
    love.graphics.setColor(0.9, 0.3, 0.3, 1)
    love.graphics.rectangle("line", 64, 92, sw - 128, sh - 184, 12, 12)

    love.graphics.setFont(font)
    love.graphics.setColor(1, 0.88, 0.5, 1)
    love.graphics.print(lines[1], 96, 126)
    love.graphics.setColor(1, 1, 1, 0.94)
    love.graphics.printf(lines[2], 96, 170, sw - 192)
    love.graphics.printf(lines[3], 96, 200, sw - 192)
    love.graphics.setColor(1, 0.76, 0.76, 0.96)
    love.graphics.printf(lines[4], 96, 246, sw - 192)
end

-- Sprint 5: 战斗状态机封装
local _battlePhaseMap = {
    ["等待"] = "idle",
    ["加载"] = "enter",
    ["命令"] = "select_command",
    ["计算"] = "executing",
    ["执行"] = "executing",
    ["结算"] = "settlement",
}

local function getBattlePhase()
    if not _battleState then return nil end
    if _battleSettlement then return "settlement" end
    if _battleState.mode ~= "real" then return _battleState.phase or "idle" end
    local battle = love_game_entry._realBattle
    if not battle then return "idle" end
    local raw = tostring(battle.进程 or "等待")
    return _battlePhaseMap[raw] or "idle"
end

-- Sprint 5: 命令构造 API
local _battleCommandAPI = {}

function _battleCommandAPI.createAttackCommand()
    return {类型 = "攻击"}
end

function _battleCommandAPI.createSkillCommand(skillId, targetId)
    return {类型 = "法术", 法术 = skillId, 目标 = targetId}
end

function _battleCommandAPI.createItemCommand(itemId, targetId)
    return {类型 = "道具", 物品 = itemId, 目标 = targetId}
end

function _battleCommandAPI.createSummonCommand(summonId, action)
    return {类型 = "召唤", 召唤兽 = summonId, 动作 = action or "攻击"}
end

function _battleCommandAPI.createFleeCommand()
    return {类型 = "逃跑"}
end

function _battleCommandAPI.createProtectCommand(targetId)
    return {类型 = "保护", 目标 = targetId}
end

-- Sprint 5: 导出战斗状态
function love_game_entry.getBattleState()
    if not _battleState then return nil end
    local battle = love_game_entry._realBattle
    return {
        phase = getBattlePhase(),
        mode = _battleState.mode,
        round = type(battle) == "table" and tonumber(battle.回合数 or 0) or 0,
        autoMode = _battleState.autoMode ~= false,
        timer = _battleState.timer or 0,
        source = _battleState.source or "unknown",
    }
end

function love_game_entry.playQuickRecoverFx(kind)
    local effectKind = kind == "加蓝" and "加蓝" or "加血"
    local spawned = _spawnQuickRecoverEffect(effectKind)
    _playQuickRecoverSfx()
    writeProbe("[recover] 触发补给表现 kind=" .. tostring(effectKind) .. " spawned=" .. tostring(spawned))
    return spawned
end
love_game_entry.播放补给表现 = love_game_entry.playQuickRecoverFx

love_game_entry._battleCommandAPI = _battleCommandAPI

local function useLoveBattleOverlay()
    return love_game_entry._useBattleOverlay == true
end

local function useClassicBattleAssist()
    return love_game_entry._useClassicBattleAssist ~= false
end

local function drawAssistBox(x, y, w, h, title, accent)
    local r = accent and accent[1] or 0.92
    local g = accent and accent[2] or 0.82
    local b = accent and accent[3] or 0.48
    love.graphics.setColor(0.05, 0.08, 0.13, 0.62)
    love.graphics.rectangle("fill", x, y, w, h, 6, 6)
    love.graphics.setColor(r, g, b, 0.92)
    --love.graphics.rectangle("line", x, y, w, h, 6, 6)
    if title and title ~= "" then
        love.graphics.setColor(r, g, b, 1)
        love.graphics.print(title, x + 10, y + 7)
    end
end

local function drawAssistButton(x, y, w, h, label, active, accent)
    local fill = active and {0.16, 0.34, 0.64, 0.82} or {0.08, 0.12, 0.2, 0.72}
    local edge = accent or (active and {0.98, 0.9, 0.48} or {0.72, 0.78, 0.9})
    love.graphics.setColor(fill)
    --love.graphics.rectangle("fill", x, y, w, h, 4, 4)
    love.graphics.setColor(edge[1], edge[2], edge[3], 0.95)
    --love.graphics.rectangle("line", x, y, w, h, 4, 4)
    local prevFont = love.graphics.getFont()
    if not love_game_entry._assistButtonFontSmall then
        local fontPath = "wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf"
        if love.filesystem.getInfo(fontPath) then
            love_game_entry._assistButtonFontSmall = love.graphics.newFont(fontPath, 16)
        else
            love_game_entry._assistButtonFontSmall = love.graphics.newFont(16)
        end
    end
    local font = love_game_entry._assistButtonFontSmall or prevFont
    if font then
        love.graphics.setFont(font)
    end
    local tw = font and font:getWidth(label) or 0
    local th = font and font:getHeight() or 14
    love.graphics.setColor(0.95, 0.78, 0.16, 1.0)
    love.graphics.print(label, x + (w - tw) / 2, y + (h - th) / 2)
    if prevFont then
        love.graphics.setFont(prevFont)
    end
end

local function drawAssistTag(x, y, text, accent)
    local font = love.graphics.getFont()
    local tw = font and font:getWidth(text) or 32
    love.graphics.setColor(0.05, 0.08, 0.13, 0.72)
    love.graphics.rectangle("fill", x, y, tw + 12, 18, 4, 4)
    love.graphics.setColor((accent and accent[1]) or 0.9, (accent and accent[2]) or 0.86, (accent and accent[3]) or 0.56, 0.95)
    love.graphics.rectangle("line", x, y, tw + 12, 18, 4, 4)
    love.graphics.setColor(1, 1, 1, 0.96)
    love.graphics.print(text, x + 6, y + 1)
end

local function drawBattleCommandAssist(battle)
    local command = battle and battle.战斗指令
    if type(command) ~= "table" or command.命令版面 ~= true then
        return
    end
    local roleLabels = {"法术", "道具", "防御", "保护", "召唤", "召还", "捕捉", "逃跑"}
    local petLabels = {"法术", "道具", "防御", "保护"}
    local currentType = "人物"
    if type(command.参战单位) == "table" and type(command.单位编号) == "table" and command.操作对象 ~= nil then
        local unitIndex = command.单位编号[command.操作对象]
        local battleUnit = unitIndex and command.参战单位[unitIndex] or nil
        local unitType = type(battleUnit) == "table" and (battleUnit.类型 or (type(battleUnit.数据) == "table" and battleUnit.数据.类型)) or nil
        if unitType == "bb" or unitType == "召唤兽" or unitType == "宠物" then
            currentType = "召唤兽"
        end
    end
    local labels = currentType == "召唤兽" and petLabels or roleLabels
    local panelX, panelY = 战斗界面布局.取命令面板坐标()
    --drawAssistBox(panelX - 42, panelY - 18, 114, 32 + #labels * 25, "战斗指令", {0.98, 0.88, 0.45})
    --drawAssistTag(panelX - 34, panelY - 12, currentType, {0.72, 0.92, 1})
    for i = 1, #labels do
        local bx, by = 战斗界面布局.取命令按钮坐标(currentType, i)
        local label = labels[i]
        local active = command.命令类型 == label
            or (label == "法术" and command.法术开关)
            or (label == "道具" and command.道具开关)
            or (label == "召唤" and command.召唤开关)
        drawAssistButton(bx, by, 60, 26, label, active, active and {1, 0.9, 0.48} or nil)
    end
end

local function drawBattleAutoAssist(battle)
    local autoBar = battle and battle.自动栏
    if type(autoBar) ~= "table" or autoBar.可视化 ~= true then
        return
    end
    local x = tonumber(autoBar.x) or 350
    local y = tonumber(autoBar.y) or 230
    drawAssistBox(x, y, 155, 100, "自动战斗", {0.72, 0.94, 0.62})
    local turnX, turnY = 战斗界面布局.取自动栏显示坐标("剩余回合标题")
    local roleX, roleY = 战斗界面布局.取自动栏显示坐标("人物标题")
    local petX, petY = 战斗界面布局.取自动栏显示坐标("召唤兽标题")
    love.graphics.setColor(1, 1, 1, 0.96)
    love.graphics.print("剩余回合", x + turnX, y + turnY)
    love.graphics.print("人物", x + roleX, y + roleY)
    love.graphics.print("召唤兽", x + petX, y + petY)
    local roleActionX, roleActionY = 战斗界面布局.取自动栏显示坐标("人物操作")
    local petActionX, petActionY = 战斗界面布局.取自动栏显示坐标("召唤兽操作")
    love.graphics.setColor(1, 0.93, 0.58, 0.98)
    love.graphics.print(tostring(autoBar:取自动语句(1) or "攻击"), x + roleActionX, y + roleActionY)
    love.graphics.print(tostring(autoBar:取自动语句(2) or "攻击"), x + petActionX, y + petActionY)
    local cancelX, cancelY = 战斗界面布局.取自动栏控件坐标("取消按钮")
    local settingX, settingY = 战斗界面布局.取自动栏控件坐标("设置按钮")
    drawAssistButton(x + cancelX, y + cancelY, 28, 20, "关", false, {0.96, 0.72, 0.52})
    drawAssistButton(x + settingX, y + settingY, 28, 20, "设", false, {0.72, 0.9, 1})
end

local function adaptBattleAssistPosition(x, y)
    local targetW = tonumber(rawget(_G, "全局游戏宽度")) or (love.graphics and love.graphics.getWidth and love.graphics.getWidth()) or 840
    local targetH = tonumber(rawget(_G, "全局游戏高度")) or (love.graphics and love.graphics.getHeight and love.graphics.getHeight()) or 620
    local sx = targetW / 840
    local sy = targetH / 620
    return math.floor((tonumber(x) or 0) * sx), math.floor((tonumber(y) or 0) * sy)
end

local function drawBattleSkillAssist(command)
    local skillBar = command and command.法术界面
    if type(skillBar) ~= "table" or skillBar.可视 ~= true then
        return
    end
    local boxW, boxH = 420, 350
    if tostring(skillBar.当前类型 or "") == "宠物" then
        boxW, boxH = 290, 290
    end
    local sw = tonumber(rawget(_G, "全局游戏宽度")) or (love.graphics and love.graphics.getWidth and love.graphics.getWidth()) or 840
    local sh = tonumber(rawget(_G, "全局游戏高度")) or (love.graphics and love.graphics.getHeight and love.graphics.getHeight()) or 620
    local x = math.floor((sw - boxW) / 2)
    local y = math.floor((sh - boxH) / 2)
    drawAssistBox(x, y, boxW, boxH, "法术栏", {0.7, 0.9, 1})
    local categories = {"法门", "天赋", "其他"}
    for i = 1, #categories do
        drawAssistButton(x + 16 + (i - 1) * 58, y + 40, 50, 24, categories[i], i == 1, {0.72, 0.92, 1})
    end
    if type(skillBar.技能) == "table" then
        local shown = 0
        for i = 1, #skillBar.技能 do
            local item = skillBar.技能[i]
            local name = type(item) == "table" and tostring(item.名称 or (type(item.信息) == "table" and item.信息.名称) or "") or ""
            if name ~= "" then
                local row = math.floor(shown / 3)
                local col = shown % 3
                drawAssistButton(x + 22 + col * 126, y + 84 + row * 42, 112, 30, name, false)
                shown = shown + 1
                if shown >= 9 then
                    break
                end
            end
        end
    end
end

local function drawBattleItemAssist(command)
    local itemBar = command and command.道具栏
    if type(itemBar) ~= "table" or itemBar.可视 ~= true then
        return
    end
    local x = tonumber(itemBar.x) or 158
    local y = tonumber(itemBar.y) or 50
    drawAssistBox(x, y, 420, 292, "道具栏", {0.98, 0.82, 0.52})
    local buttonNames = {
        {"整理按钮", "整理"},
        {"存款按钮", "存款"},
        {"摆摊按钮", "摆摊"},
        {"换装按钮", "换装"},
        {"清包按钮", "清包"},
        {"当铺按钮", "当铺"},
    }
    for i = 1, #buttonNames do
        local posName = buttonNames[i][1]
        local label = buttonNames[i][2]
        local bx, by = 战斗界面布局.取道具栏控件坐标(posName)
        drawAssistButton(x + bx - 24, y + by - 10, 52, 22, label, false)
    end
end

local function drawBattleSummonAssist(command)
    local summonBar = command and command.召唤界面
    if type(summonBar) ~= "table" or summonBar.可视 ~= true then
        return
    end
    local x = tonumber(summonBar.x) or 207
    local y = tonumber(summonBar.y) or 30
    drawAssistBox(x, y, 452, 470, "召唤栏", {0.84, 0.88, 1})
    local buttonNames = {
        {"抗性按钮", "抗性"},
        {"召唤按钮", "召唤"},
    }
    for i = 1, #buttonNames do
        local bx, by = 战斗界面布局.取召唤栏控件坐标(buttonNames[i][1])
        drawAssistButton(x + bx - 28, y + by - 10, 58, 24, buttonNames[i][2], false)
    end
    if type(summonBar.人物) == "table" and type(summonBar.人物.宝宝列表) == "table" then
        for i = 1, math.min(#summonBar.人物.宝宝列表, 8) do
            local pet = summonBar.人物.宝宝列表[i]
            local nameX, nameY = 战斗界面布局.取召唤栏显示坐标("列表名称", i)
            drawAssistTag(x + nameX - 4, y + nameY - 2, tostring(type(pet) == "table" and pet.名称 or ("召唤兽" .. i)), {0.72, 0.92, 1})
        end
    end
end

local function drawBattleCharacterAssist(battle)
    local panel = battle and battle.人物界面
    if type(panel) ~= "table" or panel.可视 ~= true then
        return
    end
    local x = tonumber(panel.x) or 436
    local y = tonumber(panel.y) or 64
    drawAssistBox(x, y, 350, 430, "人物栏", {0.98, 0.82, 0.56})
    local buttonNames = {
        {"抗性按钮", "抗性"},
        {"法宝按钮", "法宝"},
        {"七十二变", "七十二变"},
        {"人物技能", "人物技能"},
        {"坐骑按钮", "坐骑"},
        {"作坊按钮", "作坊"},
    }
    for i = 1, #buttonNames do
        local bx, by = 战斗界面布局.取人物栏控件坐标(buttonNames[i][1])
        drawAssistButton(x + bx - 18, y + by - 8, 76, 24, buttonNames[i][2], false)
    end
end

local function drawBattleResistAssist(battle)
    local panel = battle and battle.人物抗性
    if type(panel) ~= "table" or panel.可视 ~= true then
        return
    end
    local x = tonumber(panel.x) or 89
    local y = tonumber(panel.y) or 222
    drawAssistBox(x, y, 320, 220, "人物抗性栏", {0.82, 0.92, 1})
end

local function drawClassicBattleAssist()
    if validationMode or not _battleState or _battleState.mode ~= "real" or not useClassicBattleAssist() then
        return
    end
    local battle = love_game_entry._realBattle
    if type(battle) ~= "table" then
        return
    end
    local font = love_game_entry._fallbackFont
    if font then
        love.graphics.setFont(font)
    end
    drawBattleCommandAssist(battle) -- M25: 只绘制文字提示，按钮交由原始界面
    drawBattleAutoAssist(battle)
    if type(battle.战斗指令) == "table" then
        --drawBattleSkillAssist(battle.战斗指令)
        drawBattleItemAssist(battle.战斗指令)
        drawBattleSummonAssist(battle.战斗指令)
    end
    drawBattleCharacterAssist(battle)
    drawBattleResistAssist(battle)
    love.graphics.setColor(1, 1, 1, 1)
end

-- M25: 战斗操作按钮栏 (LOVE overlay)
local _battleActionButtons = {
    {label = "攻击", action = "attack", key = "a"},
    {label = "法术", action = "skill",  key = "s"},
    {label = "道具", action = "item",   key = "d"},
    {label = "召唤", action = "summon", key = "f"},
    {label = "保护", action = "protect",key = "g"},
    {label = "逃跑", action = "flee",   key = "r"},
    {label = "自动", action = "auto",   key = "t"},
}

local function drawBattleOverlay()
    if not _battleState or _battleState.mode ~= "real" or not useLoveBattleOverlay() then return end
    local sw, sh = love.graphics.getDimensions()
    local barH = 52
    local barY = sh - barH
    local btnW = 72
    local btnH = 36
    local gap = 8
    local totalW = #_battleActionButtons * (btnW + gap) - gap
    local startX = (sw - totalW) / 2

    -- 底部操作栏背景
    love.graphics.setColor(0, 0, 0, 0.7)
    love.graphics.rectangle("fill", 0, barY, sw, barH)

    -- 按钮绘制
    local battle = love_game_entry._realBattle
    local currentPhase = getBattlePhase()
    local isCommandPhase = currentPhase == "select_command"
    local isAuto = _battleState.autoMode ~= false

    for i, btn in ipairs(_battleActionButtons) do
        local bx = startX + (i - 1) * (btnW + gap)
        local by = barY + (barH - btnH) / 2
        local active = isCommandPhase
        if btn.action == "auto" then active = true end

        if active then
            if btn.action == "auto" and isAuto then
                love.graphics.setColor(0.2, 0.7, 0.3, 0.9)
            else
                love.graphics.setColor(0.15, 0.25, 0.5, 0.9)
            end
        else
            love.graphics.setColor(0.3, 0.3, 0.3, 0.6)
        end
        love.graphics.rectangle("fill", bx, by, btnW, btnH, 4, 4)
        love.graphics.setColor(1, 1, 1, active and 1 or 0.5)
        love.graphics.rectangle("line", bx, by, btnW, btnH, 4, 4)

        local font = love.graphics.getFont()
        local tw = font and font:getWidth(btn.label) or 0
        local th = font and font:getHeight() or 14
        love.graphics.setColor(1, 1, 1, active and 1 or 0.4)
        love.graphics.print(btn.label, bx + (btnW - tw) / 2, by + (btnH - th) / 2)
    end

    -- 回合/状态提示 (Sprint 5: 使用状态机阶段)
    local round = type(battle) == "table" and tonumber(battle.回合数 or 0) or 0
    love.graphics.setColor(1, 0.9, 0.3, 1)
    love.graphics.print(string.format("回合 %d  |  %s  |  %s", round, currentPhase or "idle", isAuto and "自动战斗" or "手动"), 10, barY + 4)
    love.graphics.setColor(1, 1, 1, 1)
end

-- M25: 战斗结算画面
local function drawBattleSettlement()
    if not _battleSettlement then return end
    local sw, sh = love.graphics.getDimensions()
    local s = _battleSettlement

    -- 半透明遮罩
    love.graphics.setColor(0, 0, 0, 0.65)
    love.graphics.rectangle("fill", 0, 0, sw, sh)

    -- 结算面板
    local panelW, panelH = 360, 280
    local px = (sw - panelW) / 2
    local py = (sh - panelH) / 2
    love.graphics.setColor(0.08, 0.12, 0.22, 0.95)
    love.graphics.rectangle("fill", px, py, panelW, panelH, 8, 8)
    love.graphics.setColor(0.7, 0.6, 0.3, 1)
    love.graphics.rectangle("line", px, py, panelW, panelH, 8, 8)

    -- 标题
    local title = "战斗结算"
    local font = love.graphics.getFont()
    local tw = font and font:getWidth(title) or 0
    love.graphics.setColor(1, 0.85, 0.2, 1)
    love.graphics.print(title, px + (panelW - tw) / 2, py + 16)

    -- 结果
    local resultColor = s.result == "胜利" and {0.2, 1, 0.3} or (s.result == "逃跑" and {1, 0.8, 0.2} or {1, 0.3, 0.3})
    love.graphics.setColor(resultColor[1], resultColor[2], resultColor[3], 1)
    local rw = font and font:getWidth(s.result) or 0
    love.graphics.print(s.result, px + (panelW - rw) / 2, py + 50)

    -- 详情
    love.graphics.setColor(0.9, 0.9, 0.9, 1)
    local lines = {
        string.format("角色: %s", s.roleName or "玩家"),
        string.format("气血: %d / %d", s.roleHp or 0, s.roleMaxHp or 0),
        string.format("获得经验: +%d", s.exp or 0),
        string.format("获得银子: +%d", s.money or 0),
    }
    for i, line in ipairs(lines) do
        love.graphics.print(line, px + 30, py + 90 + (i - 1) * 28)
    end

    -- 关闭提示
    love.graphics.setColor(0.7, 0.7, 0.7, 0.8)
    local hint = "点击任意处关闭"
    local hw = font and font:getWidth(hint) or 0
    love.graphics.print(hint, px + (panelW - hw) / 2, py + panelH - 36)
    love.graphics.setColor(1, 1, 1, 1)
end

-- M25: 战斗操作按钮点击处理 (Sprint 5: 使用状态机和命令API)
local function handleBattleActionClick(x, y, ctrl)
    if not _battleState or _battleState.mode ~= "real" or not useLoveBattleOverlay() then return false end
    local sw, sh = love.graphics.getDimensions()
    local barH = 52
    local barY = sh - barH
    if y < barY then return false end

    local btnW = 72
    local btnH = 36
    local gap = 8
    local totalW = #_battleActionButtons * (btnW + gap) - gap
    local startX = (sw - totalW) / 2
    local by = barY + (barH - btnH) / 2

    for i, btn in ipairs(_battleActionButtons) do
        local bx = startX + (i - 1) * (btnW + gap)
        if x >= bx and x <= bx + btnW and y >= by and y <= by + btnH then
            local currentPhase = getBattlePhase()

            if btn.action == "auto" then
                _battleState.autoMode = not (_battleState.autoMode ~= false)
                writeProbe("[battle-ui] auto toggle=" .. tostring(_battleState.autoMode))
                return true
            end

            if currentPhase ~= "select_command" then return true end

            if btn.action == "attack" then
                submitAutoBattleCommand(ctrl)
                writeProbe("[battle-ui] manual attack via command API")
            elseif btn.action == "flee" then
                local cmd = _battleCommandAPI.createFleeCommand()
                local service = getSinglePlayerService()
                if service and type(service.发送数据) == "function" then
                    pcall(service.发送数据, service, 5502, {cmd}, 1)
                end
                writeProbe("[battle-ui] flee via command API")
            elseif btn.action == "skill" then
                pcall(function() rawget(_G, "发送数据")(5504, {}) end)
                writeProbe("[battle-ui] open skill")
            elseif btn.action == "item" then
                pcall(function() rawget(_G, "发送数据")(5504, {打开 = "道具"}) end)
                writeProbe("[battle-ui] open item")
            elseif btn.action == "summon" then
                pcall(function() rawget(_G, "发送数据")(5505, {}) end)
                writeProbe("[battle-ui] open summon")
            elseif btn.action == "protect" then
                submitAutoBattleCommand(ctrl)
                writeProbe("[battle-ui] protect (fallback to attack)")
            end
            return true
        end
    end
    return false
end

local function startMinimalBattle(ctrl, source)
    if _battleState then
        return
    end
    local role = type(ctrl.队伍) == "table" and ctrl.队伍[1] or {}
    local roleMaxHp = tonumber(role.最大气血)
    local roleMaxMp = tonumber(role.最大魔法)
    if roleMaxHp ~= nil and roleMaxHp > 0 then
        role.气血 = roleMaxHp
    end
    if roleMaxMp ~= nil and roleMaxMp > 0 then
        role.魔法 = roleMaxMp
    end
    local heroHp = tonumber(role.气血)
    if heroHp == nil then
        heroHp = 520
    end
    local heroMaxHp = tonumber(role.最大气血)
    if heroMaxHp == nil or heroMaxHp <= 0 then
        heroMaxHp = heroHp > 0 and heroHp or 520
    end
    _battleState = {
        timer = 0,
        phase = "intro",
        round = 1,
        source = source or "manual",
        hero = {
            name = tostring(role.名称 or "测试玩家"),
            hp = math.max(0, heroHp),
            maxHp = math.max(1, heroMaxHp),
        },
        enemy = {
            name = "山贼头目",
            hp = 360,
            maxHp = 360,
        },
        log = {},
    }
    ctrl.战斗中 = true
    -- M27: 暂停BGM, 播放战斗音乐
    writeProbe("[battle-minimal] entered source=" .. tostring(source or "manual")
        .. " map=" .. tostring(type(ctrl) == "table" and ctrl.当前地图 or nil)
        .. " mapMusic=" .. tostring(type(ctrl) == "table" and type(ctrl.音乐) == "table" and ctrl.音乐.文件 or nil))
    if stopCurrentMapBgm then stopCurrentMapBgm() end
    pauseBGM()
    playBattleBGM()
    appendBattleLog(_battleState, "进入战斗 source=" .. tostring(source or "manual"))
end

startBattle = function(ctrl, source)
    local ok, err = startRealBattle(ctrl, source)
    if ok then
        return
    end
    writeProbe("[battle] fallback to minimal battle because real battle failed: " .. tostring(err))
    startMinimalBattle(ctrl, source)
end

local function finishMinimalBattle(ctrl)
    if not _battleState then
        return
    end
    finishBattleSession(ctrl, "minimal")
end

local function updateMinimalBattle(dt, ctrl)
    if not _battleState then
        return
    end
    local state = _battleState
    state.timer = state.timer + dt
    if state.phase == "intro" and state.timer >= 1.0 then
        state.enemy.hp = math.max(0, state.enemy.hp - 140)
        appendBattleLog(state, state.hero.name .. " 施放横扫, 对 " .. state.enemy.name .. " 造成 140 伤害")
        state.phase = "counter"
        state.timer = 0
        state.round = 2
    elseif state.phase == "counter" and state.timer >= 1.0 then
        state.hero.hp = math.max(0, state.hero.hp - 60)
        appendBattleLog(state, state.enemy.name .. " 反击, 对 " .. state.hero.name .. " 造成 60 伤害")
        state.phase = "finish"
        state.timer = 0
    elseif state.phase == "finish" and state.timer >= 1.0 then
        state.enemy.hp = 0
        appendBattleLog(state, state.hero.name .. " 完成收尾攻击, 战斗胜利")
        state.phase = "return"
        state.timer = 0
    elseif state.phase == "return" and state.timer >= 1.2 then
        finishMinimalBattle(ctrl)
    end
end

writeProbe = function(text)
    local logLine = os.date("[%Y-%m-%d %H:%M:%S] ") .. tostring(text) .. "\r\n"
    pcall(function()
        love.filesystem.append("codex_love_probe.txt", logLine)
    end)
end

-- M27: BGM / 战斗音乐管理
-- 使用显式赋值绑定到第20行的 local 前置声明, 同时暴露为全局以防外部引用
playBGM = function(bgmPathOverride)
    if validationMode then return end
    local bgmPath = type(bgmPathOverride) == "string" and bgmPathOverride ~= "" and bgmPathOverride or _resolveMapBgmPath()
    if _bgmSource then
        if _bgmPath == bgmPath then
            local status = nil
            if type(_bgmSource.getStatus) == "function" then
                pcall(function()
                    status = _bgmSource:getStatus()
                end)
            end
            if status == nil or tostring(status) ~= "playing" then
                pcall(function() _bgmSource:play() end)
            end
            return
        end
        pcall(function() _bgmSource:stop() end)
        _bgmSource = nil
    end
    local ok, src = pcall(function()
        return love.audio.newSource(bgmPath, "stream")
    end)
    if ok and src then
        src:setLooping(true)
        src:setVolume(0.5)
        src:play()
        _bgmSource = src
        _bgmPath = bgmPath
        writeProbe("[audio] BGM 开始播放: " .. tostring(bgmPath))
    else
        writeProbe("[audio] BGM 加载失败: " .. tostring(bgmPath) .. " / " .. tostring(src))
    end
end

stopBGM = function()
    if _bgmSource then
        pcall(function() _bgmSource:stop() end)
        _bgmSource = nil
        _bgmPath = nil
        writeProbe("[audio] BGM 停止")
    end
end

pauseBGM = function()
    if _bgmSource then
        pcall(function() _bgmSource:pause() end)
    end
end

resumeBGM = function()
    if _bgmSource then
        pcall(function() _bgmSource:play() end)
    end
end

playBattleBGM = function()
    if validationMode then return end
    if _battleBgmSource then return end
    local ok, src = pcall(function()
        return love.audio.newSource("wdf/audio/战斗音乐1.mp3", "stream")
    end)
    if ok and src then
        src:setLooping(true)
        src:setVolume(0.5)
        src:play()
        _battleBgmSource = src
        writeProbe("[audio] 战斗BGM 开始播放")
    end
end

stopBattleBGM = function()
    if _battleBgmSource then
        pcall(function() _battleBgmSource:stop() end)
        _battleBgmSource = nil
    end
end

stopCurrentMapBgm = function()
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

restartCurrentMapBgm = function()
    local ctrlObj = rawget(_G, "tp")
    if type(ctrlObj) ~= "table" then
        writeProbe("[audio] map bgm restart skipped: tp missing")
        return false
    end
    local musicPath = nil
    if type(_bgmPath) == "string" and _bgmPath ~= "" then
        musicPath = _bgmPath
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
    writeProbe("[audio] map bgm restart begin: map=" .. tostring(ctrlObj.当前地图)
        .. " musicPath=" .. tostring(musicPath)
        .. " hasMusic=" .. tostring(type(ctrlObj.音乐) == "table")
        .. " musicOn=" .. tostring(ctrlObj.音乐开启)
        .. " volume=" .. tostring(游戏音量))
    if type(playBGM) == "function" then
        local ok, err = pcall(playBGM, musicPath)
        if not ok then
            writeProbe("[audio] map bgm restart via playBGM failed: " .. tostring(err))
            return false
        end
        writeProbe("[audio] map bgm restarted: " .. tostring(musicPath))
        return true
    end
    if type(ctrlObj.资源) ~= "table" or type(ctrlObj.资源.载入) ~= "function" then
        writeProbe("[audio] map bgm restart skipped: resource loader missing")
        return false
    end
    local ok, source = pcall(ctrlObj.资源.载入, ctrlObj.资源, musicPath, "音乐", nil, ctrlObj.音量)
    if not ok or source == nil then
        writeProbe("[audio] map bgm reload failed: " .. tostring(musicPath))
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
    writeProbe("[audio] map bgm restarted: " .. tostring(musicPath))
    return true
end

-- 同时暴露为全局, 确保跨模块调用和闭包捕获均可达
rawset(_G, "playBGM", playBGM)
rawset(_G, "stopBGM", stopBGM)
rawset(_G, "pauseBGM", pauseBGM)
rawset(_G, "resumeBGM", resumeBGM)
rawset(_G, "playBattleBGM", playBattleBGM)
rawset(_G, "stopBattleBGM", stopBattleBGM)
rawset(_G, "stopCurrentMapBgm", stopCurrentMapBgm)
rawset(_G, "restartCurrentMapBgm", restartCurrentMapBgm)

function love_game_entry.load()
    writeProbe("[love_game_entry] load 开始 validationMode=" .. tostring(validationMode))
    _enforceSoftwareCursorOnly()
    _mapTransition = nil
    love_game_entry._pendingMapTransfer = nil
    rawset(_G, "_LOVE_TELEPORT_COOLDOWN_UNTIL", 0)

    -- 1. 加载全局配置 (全局变量、颜色常量、系统参数等)
    require("script/global/global_config")

    -- 2. 补充 f函数 桩 (global_config 在 LOVE 模式下创建了空 f函数 = {})
    if type(f函数) == "table" then
        if not f函数.读配置 then
            f函数.读配置 = function(path, section, key)
                if rawget(_G, "读配置") then
                    return 读配置(path, section, key)
                end
                return ""
            end
        end
        if not f函数.写配置 then
            f函数.写配置 = function(path, section, key, value)
                if rawget(_G, "写配置") then
                    return 写配置(path, section, key, value)
                end
            end
        end
    end

    -- 3. 加载 global_config_2 (系统参数, ARGB, 颜色常量等)
    require("script/global/global_config_2")

    -- 4. 设置正式流程全局
    rawset(_G, "窗口标题", {id = 0, 分区 = "", 名称 = ""})
    rawset(_G, "单机模式", true)
    if rawget(_G, "客户端") == nil then
        rawset(_G, "客户端", nil)  -- 后续由 flow_adapter 注入
    end

    -- 5. 加载数据库 (Main.lua 中 require 的数据模块)
    local function safereq(mod)
        local ok, err = pcall(require, mod)
        if not ok then
            writeProbe("[love_game_entry] 加载失败: " .. mod .. " => " .. tostring(err))
        end
    end
    safereq("script/game_data_center/emoji_database")
    safereq("script/game_data_center/transform_card_attributes")
    safereq("script/game_data_center/mall_products")
    safereq("script/game_data_center/shop_database")
    safereq("script/game_data_center/exchange_database")
    safereq("script/game_data_center/experience_library")
    safereq("script/game_data_center/suit_database")
    safereq("script/game_data_center/neidan_database")
    safereq("script/data_center/item_library")
    safereq("script/data_center/portrait_library")
    safereq("script/data_center/skill_library")
    safereq("script/data_center/effect_library")
    safereq("script/HMCJ/element_switch")
    safereq("script/data_center/model_library")
    safereq("script/game_data_center/fashion_effect_database")
    safereq("script/data_center/battle_model_library")
    safereq("script/data_center/teleport_table")
    safereq("script/data_center/scene_library")
    safereq("script/data_center/dyeing_library")

    -- 6. 加载主控
    local mainControllerClass = require("script/global/main_controller")

    -- 7. 创建窗口 (必须在主控初始化前创建, 因为主控依赖引擎尺寸)
    引擎.创建(LOVE_WINDOW_BASE_TITLE, 1024, 720, 60, true)

    -- 8. 注入单机流程适配器 (客户端 stub 等)
    local flow_adapter = require("script.bootstrap.love_flow_adapter")
    flow_adapter.setupSinglePlayerGlobals()

    -- 9. 创建主控实例
    local controller = mainControllerClass()
    rawset(_G, "tp", controller)
    引擎.场景 = controller

    -- 10. 启动进程 = 1 (标题界面)
    if controller.进程 == 0 then
        controller.进程 = 1
    end

    -- 11. 加载音效库 (Main.lua 里也做了这一步)
    safereq("script/game_data_center/sound_library")

    -- 12. 注册 单机保存退出位置 (Main.lua 中原始定义的 LOVE 等价)
    rawset(_G, "单机保存退出位置", function()
        if love_game_entry._saveCompletedThisSession then
            writeProbe("[save] 本次会话已保存, 跳过重复调用")
            return true
        end
        if not rawget(_G, "单机模式") then return false end
        local ctrl = rawget(_G, "tp")
        if not ctrl then return false end
        local 角色 = type(ctrl.队伍) == "table" and ctrl.队伍[1] or nil
        local 账号 = currentAccount()
        local 角色ID = type(系统参数) == "table" and tonumber(系统参数.选中玩家id or 0) or 0

        -- M26: 同步 service 端角色状态 (经验, 银子, 任务, 召唤兽等)
        local service = getSinglePlayerService()
        if type(角色) == "table" and service and type(service.状态) == "table" and type(service.状态.取角色) == "function" then
            local svcRole = service.状态:取角色()
            if type(svcRole) == "table" then
                角色.气血 = svcRole.气血 or 角色.气血
                角色.魔法 = svcRole.魔法 or 角色.魔法
                角色.等级 = svcRole.等级 or 角色.等级
                角色.当前经验 = svcRole.当前经验 or 角色.当前经验
                角色.银子 = svcRole.银子 or 角色.银子
                角色.宝宝列表 = svcRole.宝宝列表 or 角色.宝宝列表
                if type(svcRole.单机任务) == "table" then
                    角色.单机任务 = svcRole.单机任务
                end
                if type(svcRole.单机奖励) == "table" then
                    角色.单机奖励 = svcRole.单机奖励
                end
            end
        end
        local 角色ID = type(系统参数) == "table" and tonumber(系统参数.选中玩家id or 0) or 0
        local 地图 = normalizeMapId(ctrl.当前地图)
        local 坐标x, 坐标y = 560, 1260
        if type(角色) == "table" and type(角色.地图数据) == "table" then
            地图 = normalizeMapId(角色.地图数据.编号 or 地图)
            坐标x = normalizeCoordinate(角色.地图数据.x, 坐标x)
            坐标y = normalizeCoordinate(角色.地图数据.y, 坐标y)
        end
        writeProbe("[save] 退出保存 账号=" .. tostring(账号) ..
            " 角色=" .. tostring(角色ID) ..
            " 地图=" .. tostring(地图) ..
            " 坐标=" .. tostring(坐标x) .. "," .. tostring(坐标y))
        if 账号 == "" or 角色ID <= 0 then
            writeProbe("[save] 跳过: 账号/角色无效")
            return false
        end
        if type(角色) == "table" then
            角色.地图数据 = type(角色.地图数据) == "table" and 角色.地图数据 or {}
            角色.地图数据.编号 = 地图
            角色.地图数据.x = 坐标x
            角色.地图数据.y = 坐标y
            角色.角色坐标 = type(角色.角色坐标) == "table" and 角色.角色坐标 or {}
            角色.角色坐标.x = 坐标x
            角色.角色坐标.y = 坐标y
        end

        local saved = persistRoleToRepositories(账号, 角色ID, 角色, 地图, 坐标x, 坐标y)

        -- 额外通过 love.filesystem 保存 (UTF-8 安全, 便于独立回溯)
        local ok, err = pcall(function()
            local saveDir = "saves/" .. tostring(账号) .. "/" .. tostring(角色ID)
            love.filesystem.createDirectory(saveDir)
            local roleData = {
                数字id = 角色ID,
                id = 角色ID,
                地图数据 = { 编号 = 地图, x = math.floor(坐标x), y = math.floor(坐标y) },
            }
            if type(角色) == "table" then
                for k, v in pairs(角色) do
                    if k ~= "地图数据" then roleData[k] = v end
                end
            end
            local content = table.tostring(roleData)
            love.filesystem.write(saveDir .. "/role.txt", content)
            writeProbe("[save] love.filesystem 保存成功: " .. love.filesystem.getSaveDirectory() .. "/" .. saveDir)
            saved = true
        end)
        if not ok then
            writeProbe("[save] love.filesystem 保存失败: " .. tostring(err))
        end
        love_game_entry._saveCompletedThisSession = saved
        return saved
    end)

    refreshLoveWindowTitle(controller)
    writeProbe("[love_game_entry] load 完成, 进程=" .. tostring(controller.进程))
end

-- LOVE2D 聊天气泡状态 (opcode 1017 → 玩家头上显示气泡)
love_game_entry._playerBubbleCfg = love_game_entry._playerBubbleCfg or {
    maxCount = 5,
    duration = 5.0,
    fadeSeconds = 0.5,
    padding = 6,
    spacing = 4,
    maxCharsPerLine = 10,
    bgColor = {0, 0, 0, 0.3},
    borderColor = {0.5, 1, 0.5, 0.5},
    textColor = {1, 1, 1, 1},
}
love_game_entry._liveChatBubbles = love_game_entry._liveChatBubbles or {}

function love_game_entry._stripColorCodes(text)
    return tostring(text or ""):gsub("#[RGBYPCOW]", "")
end

function love_game_entry._getPlayerBubbleFont()
    if love_game_entry._playerBubbleFont then
        return love_game_entry._playerBubbleFont
    end
    local fontPath = "wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf"
    local font = love.filesystem.getInfo(fontPath) and love.graphics.newFont(fontPath, 14) or love.graphics.newFont(14)
    love_game_entry._playerBubbleFont = font
    return font
end

function love_game_entry._pushLiveChatBubble(text)
    local cfg = love_game_entry._playerBubbleCfg or {}
    local bubbles = love_game_entry._liveChatBubbles or {}
    love_game_entry._liveChatBubbles = bubbles
    local plainText = sanitizeUtf8(text)
    if plainText == "" then
        return
    end
    local richObj = nil
    local okRichMod, richFactory = pcall(require, "script/system_class/rich_text")
    if okRichMod and type(richFactory) == "table" and type(richFactory.创建) == "function" then
        local okCreate, rich = pcall(richFactory.创建, tonumber(cfg.maxWidth) or 240, 300)
        if okCreate and type(rich) == "table" and type(rich.添加文本) == "function" then
            pcall(rich.添加文本, rich, plainText)
            richObj = rich
        end
    elseif okRichMod and type(richFactory) == "function" then
        local okCreate, rich = pcall(richFactory, tonumber(cfg.maxWidth) or 240, 300)
        if okCreate and type(rich) == "table" and type(rich.添加文本) == "function" then
            pcall(rich.添加文本, rich, plainText)
            richObj = rich
        end
    end
    local now = love.timer.getTime()
    bubbles[#bubbles + 1] = {
        text = plainText,
        rich = richObj,
        createdAt = now,
        expireAt = now + (tonumber(cfg.duration) or 5.0),
    }
    while #bubbles > (tonumber(cfg.maxCount) or 5) do
        table.remove(bubbles, 1)
    end
end

local function _ensureProc4Shout(ctrl)
    if type(ctrl.喊话) == "table" and rawget(ctrl.喊话, "_isLove2dShout") then
        return
    end
    ctrl.喊话 = {
        _isLove2dShout = true,
        写入 = function(self, playerObj, animData, text)
            if type(text) == "string" and text ~= "" then
                love_game_entry._pushLiveChatBubble(text)
                writeProbe("[chat-bubble] 气泡已设置: " .. text)
            end
        end,
        显示 = function(self) end,
        更新 = function(self) end,
    }
    -- 修复: data_exchange:地图处理(1017) 访问 tp.场景.人物.人物 时
    -- _stubMT.__index 返回 _noop(函数)，对函数再索引 .人物 会崩溃。
    -- 为 ctrl.场景 注入一个安全的 人物 stub table。
    if type(ctrl.场景) == "table" and type(rawget(ctrl.场景, "人物")) ~= "table" then
        rawset(ctrl.场景, "人物", { 人物 = {} })
        writeProbe("[chat-bubble] ctrl.场景.人物 stub 注入完成")
    end
    -- 修复: data_exchange:系统处理(59) 调用 游戏公告:添加公告，
    -- LOVE2D 模式下 Main.lua 未被加载，游戏公告 为 nil 会崩溃。
    -- 一旦崩溃，pcall 捕获后 break，后续 1017 包永远无法派发。
    if type(rawget(_G, "游戏公告")) ~= "table" then
        rawset(_G, "游戏公告", { 添加公告 = function() end, 显示 = function() end })
        writeProbe("[chat-bubble] 游戏公告 stub 注入完成")
    end
end

local function _ensureProc4MessageBox(ctrl)
    if type(ctrl) ~= "table" or tonumber(ctrl.进程 or 0) ~= 4 then
        return
    end
    ctrl.窗口 = type(ctrl.窗口) == "table" and ctrl.窗口 or {}
    -- 确保使用内部(左下角)面板模式，而非右侧外部模式
    if rawget(_G, "外部聊天框") ~= false then
        rawset(_G, "外部聊天框", false)
    end
    if type(ctrl.窗口.消息框) ~= "table" then
        local okFactory, factory = pcall(require, "script/HMCJ/chat_box")
        if okFactory and type(factory) == "table" and type(factory.创建) == "function" then
            local okCreate, chatWin = pcall(factory.创建, ctrl)
            if okCreate and type(chatWin) == "table" then
                ctrl.窗口.消息框 = chatWin
                if type(chatWin.添加文本) == "function" then
                    pcall(chatWin.添加文本, chatWin, "可伸缩消息框已在LOVE场景加载", "xt")
                end
                writeProbe("[ui] proc4 消息框已挂载")
            else
                writeProbe("[ui] proc4 消息框创建失败: " .. tostring(chatWin))
            end
        else
            writeProbe("[ui] proc4 chat_box模块加载失败: " .. tostring(factory))
        end
    end
    if type(ctrl.窗口.屏蔽频道) ~= "table" then
        local okFactory, factory = pcall(require, "script/HMUI/channel_block")
        if okFactory and type(factory) == "table" and type(factory.创建) == "function" then
            local okCreate, blockWin = pcall(factory.创建, ctrl)
            if okCreate and type(blockWin) == "table" then
                ctrl.窗口.屏蔽频道 = blockWin
            end
        end
    end
    if type(ctrl.窗口.表情窗口) ~= "table" then
        local okFactory, factory = pcall(require, "script/HMUI/emoji_window")
        if okFactory and type(factory) == "table" and type(factory.创建) == "function" then
            local okCreate, emojiWin = pcall(factory.创建, ctrl)
            if okCreate and type(emojiWin) == "table" then
                ctrl.窗口.表情窗口 = emojiWin
            end
        end
    end
end

local function _isChatInputAreaHit(x, y)
    local gy = tonumber(rawget(_G, "全局游戏y差") or 0) or 0
    local top = 575 + 20 + gy
    local bottom = top + 26
    return x >= 0 and x <= 440 and y >= top and y <= bottom
end

function love_game_entry._isProc4ChatHit(ctrl, x, y)
    if type(ctrl) == "table" and type(ctrl.窗口) == "table" and type(ctrl.窗口.消息框) == "table" then
        local chatWin = ctrl.窗口.消息框
        if type(chatWin.命中区域) == "function" then
            local ok, hit = pcall(chatWin.命中区域, chatWin, x, y)
            if ok and hit then
                return true
            end
        end
    end
    return _isChatInputAreaHit(x, y)
end

function love_game_entry._clearProc4ChatFocus(ctrl)
    if type(ctrl) ~= "table" then
        return
    end
    ctrl.消息栏焦点 = false
    local windows = ctrl.窗口
    if type(windows) ~= "table" then
        return
    end
    local chatWin = windows.消息框
    if type(chatWin) ~= "table" then
        return
    end
    local input = rawget(chatWin, "输入")
    if type(input) ~= "table" then
        return
    end
    if type(input.置焦点) == "function" then
        pcall(input.置焦点, input, false)
    end
end

function love_game_entry.update(dt)
    _enforceSoftwareCursorOnly()
    rawset(_G, "全局dt", dt)
    local ctrl = rawget(_G, "tp")
    if not ctrl then return end
    refreshLoveWindowTitle(ctrl)

    local proc = ctrl.进程

    if love_game_entry._lastProc ~= proc then
        love_game_entry._lastProc = proc
        love_game_entry._procClock = 0
        if proc == 1 then
            love_game_entry._titleProgressValue = 1
        end
    else
        love_game_entry._procClock = (love_game_entry._procClock or 0) + dt
    end

    if proc == 1 then
        local progress = tonumber(love_game_entry._titleProgressValue or 1) or 1
        progress = math.min(597, progress + math.max(1, math.floor((tonumber(dt) or 0) * 180)))
        love_game_entry._titleProgressValue = progress
    end

    if validationMode then
        local flow = require("script.bootstrap.love_flow_adapter")
        if proc == 1 and (love_game_entry._procClock or 0) >= 1.0 then
            ctrl.进程 = 3
            writeProbe("[validate] 标题 -> 公告")
            proc = ctrl.进程
        elseif proc == 3 and (love_game_entry._procClock or 0) >= 1.0 then
            local roles = flow.loadLocalRoleList() or {}
            ctrl.进程 = 6
            writeProbe("[validate] 公告 -> 选角 count=" .. tostring(#roles))
            proc = ctrl.进程
        elseif proc == 6 and (love_game_entry._procClock or 0) >= 1.0 then
            local roles = flow.loadLocalRoleList() or flow.defaultRoles or {}
            local selectedRole = roles[1] and roles[1].id or 100001
            flow.enterRole(selectedRole)
            writeProbe("[validate] 选角 -> 主场景 role=" .. tostring(selectedRole))
            proc = ctrl.进程
        end
    end

    -- Sprint 6: 验证场景停帧点
    if validationScene and not _validationSnapshotTaken then
        local sceneReady = false
        if validationScene == "title" and proc == 1 and (love_game_entry._procClock or 0) >= 0.5 then
            sceneReady = true
        elseif validationScene == "role_select" and proc == 6 and (love_game_entry._procClock or 0) >= 0.5 then
            sceneReady = true
        elseif validationScene == "main_city" and proc == 4 and _mapState and not _battleState and (love_game_entry._procClock or 0) >= 1.0 then
            sceneReady = true
        elseif validationScene == "battle_idle" and proc == 4 and _battleState and (love_game_entry._procClock or 0) >= 1.0 then
            sceneReady = true
        end
        if sceneReady then
            _validationSnapshotTaken = true
            captureValidationSnapshot(validationScene)
            exportValidationState(validationScene)
            writeProbe("[validate-scene] snapshot " .. validationScene .. " ready, will quit next frame")
            love_game_entry._validationSceneQuitTimer = 0
        end
    end
    if love_game_entry._validationSceneQuitTimer then
        love_game_entry._validationSceneQuitTimer = love_game_entry._validationSceneQuitTimer + dt
        if love_game_entry._validationSceneQuitTimer >= 0.5 then
            writeProbe("[validate-scene] quit after snapshot")
            love.event.quit()
        end
    end

    -- Phase 9: 进入主场景时加载地图
    if proc == 4 and not _mapState then
        local ok, err = pcall(function()
            local MAP = require("script/resources/MAP")
            local SpriteClass = require("script/resources/love_sprite_class")
            local mapId = normalizeMapId(ctrl.当前地图)
            local sceneFileMapId = resolveSceneFileMapId(mapId)
            -- 检查文件是否存在, 不存在则用 1208
            local sceneFile = "wdf/scene/" .. sceneFileMapId .. ".map"
            if not love.filesystem.getInfo(sceneFile) then
                sceneFile = "wdf/scene/1208.map"
                sceneFileMapId = 1208
            end
            local fullPath = love.filesystem.getSource() .. "/" .. sceneFile
            local m = MAP(fullPath)
            -- 摄像机定位到角色出生点
            local cx, cy = 560, 1260
            if ctrl.队伍 and ctrl.队伍[1] and ctrl.队伍[1].角色坐标 then
                cx = ctrl.队伍[1].角色坐标.x or cx
                cy = ctrl.队伍[1].角色坐标.y or cy
            end
            local pathFileAstar = require("script/resources/path_file_astar")
            local pathfinder, pathErr = pathFileAstar.load(sceneFileMapId)
            if pathfinder == nil then
                writeProbe("[map-collision] path file unavailable for sceneFileMapId=" .. tostring(sceneFileMapId) .. " err=" .. tostring(pathErr))
            else
                writeProbe("[map-collision] path file astar active for sceneFileMapId=" .. tostring(sceneFileMapId))
            end
            _mapState = {
                map    = m,
                sprite = SpriteClass(),
                cols   = m.MapColNum,
                rows   = m.MapRowNum,
                width  = m.Width,
                height = m.Height,
                camX   = cx,
                camY   = cy,
                mapId  = mapId,
                sceneFileMapId = sceneFileMapId,
                sceneFile = sceneFile,
                pathfinder = pathfinder,
                currentPlayerAction = "静立",
                playerDirection = 0,
                clickEffects = {},
            }
            writeProbe("[map] loaded " .. sceneFile
                .. " logicalMapId=" .. tostring(mapId)
                .. " sceneFileMapId=" .. tostring(sceneFileMapId)
                .. " size=" .. m.Width .. "x" .. m.Height
                .. " tiles=" .. m.MapColNum .. "x" .. m.MapRowNum)

            -- 预加载所有瓦片纹理到缓存 (避免 draw 时 FFI 文件读取导致崩溃)
            local totalTiles = m.MapColNum * m.MapRowNum
            local loadedCount = 0
            local validCount = 0
            writeProbe("[map] pre-loading " .. totalTiles .. " tiles...")
            for tileId = 0, totalTiles - 1 do
                local tOk, tErr = pcall(function()
                    m:取纹理(tileId)
                end)
                if tOk then
                    loadedCount = loadedCount + 1
                    local tex = m.缓存[tileId]
                    if tex and tex.是否可用 and tex:是否可用() then
                        validCount = validCount + 1
                    end
                else
                    writeProbe("[map] tile " .. tileId .. " FAILED: " .. tostring(tErr))
                end
            end
            writeProbe("[map] pre-loaded " .. loadedCount .. "/" .. totalTiles
                .. " tiles, valid=" .. validCount)

            -- M24: 加载 NPC
            _mapState.npcs = loadMapNPCs(mapId)
            writeProbe("[map] NPCs loaded: " .. #_mapState.npcs)

            _mapState.teleports = loadMapTeleports(mapId)
            writeProbe("[map] teleports loaded: " .. #_mapState.teleports)

            -- M24: 加载遮罩 (延迟到渲染时, 避免阻塞地图加载)
            local rawMaskCount = tonumber(m.MaskNum) or 0
            if rawMaskCount < 0 or rawMaskCount > 500 then rawMaskCount = 0 end
            _mapState.maskCount = rawMaskCount
            _mapState.masks = {}
            writeProbe("[map] maskCount=" .. _mapState.maskCount .. " (lazy load)")

            -- M27: 进入地图后启动 BGM
            playBGM()
        end)
        if not ok then
            _mapState = false  -- 防止重复尝试
            writeProbe("[map] load FAILED: " .. tostring(err))
        end
    end

    if proc == 4 then
        _updateMapTransition(dt, ctrl)
        _ensureProc4MessageBox(ctrl)
        _ensureProc4Shout(ctrl)
        if type(_mapState) == "table" and type(_mapState.npcs) == "table" then
            local now = love.timer.getTime() or 0
            for i = 1, #_mapState.npcs do
                local npc = _mapState.npcs[i]
                if type(npc) == "table" and npc.自主游走 == true then
                    updateTurtleWanderNpc(npc, _mapState, now)
                end
            end
        end
    end

    -- M24: 坐标同步 → 遇怪
    if proc == 4 and _useLegacyProc4Flow() and _mapState and type(_mapState) == "table" and not _battleState and not _dialogState then
        love_game_entry._encounterSyncTimer = (love_game_entry._encounterSyncTimer or 0) + dt
        if love_game_entry._encounterSyncTimer >= 0.5 then
            love_game_entry._encounterSyncTimer = 0
            local service = getSinglePlayerService()
            if service and type(service.分发器) == "table" and type(service.分发器.处理客户端请求) == "function" then
                local syncOk, syncResult = pcall(service.分发器.处理客户端请求, service.分发器, 1001, {
                    x = math.floor(_mapState.camX),
                    y = math.floor(_mapState.camY),
                })
                if syncOk and type(syncResult) == "table" then
                    -- 检查回包中是否包含战斗触发 (序号 5501 = 战斗开始)
                    for _, pkt in ipairs(syncResult) do
                        if type(pkt) == "table" and (pkt.序号 == 5501 or pkt.序号 == 5502) then
                            -- 通过正常派发回包路径触发战斗
                            if type(service.派发回包) == "function" then
                                for pIdx = 1, #syncResult do
                                    pcall(service.派发回包, service, syncResult[pIdx].序号, syncResult[pIdx].内容)
                                end
                            end
                            -- 开始战斗
                            startBattle(ctrl, "encounter")
                            break
                        end
                    end
                end
            end
        end
    end

    if proc == 4 and _battleState then
        if _battleState.mode == "real" then
            updateRealBattle(dt, ctrl)
        else
            updateMinimalBattle(dt, ctrl)
        end
    elseif proc == 4 and _battleSettlement then
        -- M25: 结算画面自动消失
        _battleSettlement.timer = (_battleSettlement.timer or 0) + dt
        if _battleSettlement.timer >= 8.0 then
            _battleSettlement = nil
        end
    elseif proc == 4 and validationMode and _mapState and type(_mapState) == "table" then
        love_game_entry._validationBattleClock = (love_game_entry._validationBattleClock or 0) + dt
        if love_game_entry._validationBattleClock >= 2.0 and not love_game_entry._validationBattleStarted then
            love_game_entry._validationBattleStarted = true
            startBattle(ctrl, "validation")
        end
    end

    if proc == 4 and _mapState and type(_mapState) == "table" then
        local activeAction = _resolvePlayerAction()
        local activeAnim = _mapState.playerAnims and _mapState.playerAnims[activeAction]
        if activeAnim and type(activeAnim.更新) == "function" then
            pcall(activeAnim.更新, activeAnim, dt)
        end
        _updateMapClickEffects(_mapState, dt)
        _updateQuickRecoverEffects(dt)
        _updateQuickRecoverAudio()
        _updateDonghaiFishingVillageRandomBattle(ctrl, dt)
        if type(_mapState.npcs) == "table" then
            for i = 1, #_mapState.npcs do
                local npc = _mapState.npcs[i]
                if type(npc) == "table" and npc.anim and type(npc.anim.更新) == "function" then
                    pcall(npc.anim.更新, npc.anim, dt)
                end
            end
        end
        if type(_mapTeleportAnim) == "table" and type(_mapTeleportAnim.更新) == "function" then
            if not (type(ctrl) == "table" and _mapTeleportAnim == ctrl.传送点) then
                pcall(_mapTeleportAnim.更新, _mapTeleportAnim, dt)
            end
        end
        local cooldownUntil = tonumber(rawget(_G, "_LOVE_TELEPORT_COOLDOWN_UNTIL") or love_game_entry._teleportCooldownUntil or 0) or 0
        if not _battleState and not _dialogState and type(_mapState.teleports) == "table" and (love.timer.getTime() or 0) >= cooldownUntil then
            for i = 1, #_mapState.teleports do
                local tpPoint = _mapState.teleports[i]
                if type(tpPoint) == "table" and tpPoint.visible ~= false then
                    local dx = (_mapState.camX or 0) - (tpPoint.x or 0)
                    local dy = (_mapState.camY or 0) - (tpPoint.y or 0)
                    if dx * dx + dy * dy < 800 * 800 then
                        local insideX = (_mapState.camX or 0) >= (tpPoint.x or 0) - 26 and (_mapState.camX or 0) <= (tpPoint.x or 0) + 44
                        local insideY = (_mapState.camY or 0) >= (tpPoint.y or 0) - 9 and (_mapState.camY or 0) <= (tpPoint.y or 0) + 45
                        if insideX and insideY and _requestTeleportByPoint(tpPoint) then
                            _clearMapMoveState(_mapState)
                            break
                        end
                    end
                end
            end
        end
    end

    if validationMode and love_game_entry._validationBattleFinished then
        love_game_entry._validationBattleCooldown = (love_game_entry._validationBattleCooldown or 0) + dt
        if love_game_entry._validationBattleCooldown >= 1.0 and not love_game_entry._validationQuitIssued then
            love_game_entry._validationQuitIssued = true
            writeProbe("[validate] 战斗回归完成, 准备退出")
            love.event.quit()
        end
    end

    -- Phase 9: 鼠标点击移动
    if proc == 4 and _mapState and type(_mapState) == "table" and not _battleState then
        -- 鼠标点击移动: 角色平滑移动到目标位置
        if _hasMoveTarget(_mapState) then
            local dx = _mapState.moveTargetX - _mapState.camX
            local dy = _mapState.moveTargetY - _mapState.camY
            local dist = math.sqrt(dx * dx + dy * dy)
            if dist < 4 then
                _mapState.camX = _mapState.moveTargetX
                _mapState.camY = _mapState.moveTargetY
                if type(_mapState.movePath) == "table" and #_mapState.movePath > 0 then
                    table.remove(_mapState.movePath, 1)
                    if not _primeMapMoveTarget(_mapState) then
                        _clearMapMoveState(_mapState)
                    end
                else
                    _clearMapMoveState(_mapState)
                end
            else
                local direction = _resolvePlayerDirection(dx, dy)
                if direction ~= _mapState.playerDirection then
                    _mapState.playerDirection = direction
                    _setPlayerAnimationDirection(_mapState.playerAnims, direction)
                end
                local targetSpeed = tonumber(_mapState.moveTargetSpeed or 220) or 220
                local moveSpeed = math.min(targetSpeed * dt, dist)
                _mapState.camX = _mapState.camX + dx / dist * moveSpeed
                _mapState.camY = _mapState.camY + dy / dist * moveSpeed
            end
        end
        -- 边界约束
        if _mapState.camX < 0 then _mapState.camX = 0 end
        if _mapState.camY < 0 then _mapState.camY = 0 end
        if _mapState.camX > _mapState.width  then _mapState.camX = _mapState.width end
        if _mapState.camY > _mapState.height then _mapState.camY = _mapState.height end
        _syncControlledRolePosition(ctrl, _mapState)
    end

    -- M26: 自动保存 (每 120 秒, 仅在主场景且无战斗时)
    if proc == 4 and not _battleState and not validationMode then
        love_game_entry._autoSaveTimer = (love_game_entry._autoSaveTimer or 0) + dt
        if love_game_entry._autoSaveTimer >= 120.0 then
            love_game_entry._autoSaveTimer = 0
            -- 同步 service 端角色状态到 ctrl.队伍
            local service = getSinglePlayerService()
            if service and type(service.状态) == "table" and type(service.状态.取角色) == "function" then
                local svcRole = service.状态:取角色()
                if type(svcRole) == "table" and type(ctrl.队伍) == "table" and type(ctrl.队伍[1]) == "table" then
                    local role = ctrl.队伍[1]
                    role.气血 = svcRole.气血 or role.气血
                    role.魔法 = svcRole.魔法 or role.魔法
                    role.等级 = svcRole.等级 or role.等级
                    role.当前经验 = svcRole.当前经验 or role.当前经验
                    role.银子 = svcRole.银子 or role.银子
                    role.宝宝列表 = svcRole.宝宝列表 or role.宝宝列表
                    if type(svcRole.单机任务) == "table" then
                        role.单机任务 = svcRole.单机任务
                    end
                    if type(svcRole.单机奖励) == "table" then
                        role.单机奖励 = svcRole.单机奖励
                    end
                end
            end
            -- 同步坐标
            if _mapState and type(_mapState) == "table" then
                if type(ctrl.队伍) == "table" and type(ctrl.队伍[1]) == "table" then
                    local role = ctrl.队伍[1]
                    role.地图数据 = type(role.地图数据) == "table" and role.地图数据 or {}
                    role.地图数据.编号 = _mapState.mapId or ctrl.当前地图
                    role.地图数据.x = math.floor(_mapState.camX)
                    role.地图数据.y = math.floor(_mapState.camY)
                end
            end
            -- 执行保存 (重置 flag 以允许再次保存)
            love_game_entry._saveCompletedThisSession = false
            pcall(rawget(_G, "单机保存退出位置") or function() end)
            love_game_entry._saveCompletedThisSession = false  -- 允许后续自动保存和退出保存
            if not love_game_entry._autoSaveLogged then
                love_game_entry._autoSaveLogged = true
                writeProbe("[save] 自动保存已启用 (每120秒)")
            end
        end
    end

    if type(ctrl.更新) == "function" then
        pcall(ctrl.更新, ctrl, dt)
    end
end

function love_game_entry.draw()
    _enforceSoftwareCursorOnly()
    local ctrl = rawget(_G, "tp")
    if not ctrl then return end

    -- 一次性 draw 确认
    if not love_game_entry._drawConfirmed then
        love_game_entry._drawConfirmed = true
        local sw = love.graphics.getWidth()
        local sh = love.graphics.getHeight()
        writeProbe("[draw] first frame confirmed, window=" .. sw .. "x" .. sh .. ", 进程=" .. tostring(ctrl.进程))
    end

    local proc = ctrl.进程 or 0

    if proc == 1 then
        love_game_entry._drawTitleSplashImage()
    end

    -- 进程4始终先画地图底层，避免 GGE UI 渲染成功但未输出场景底图导致黑屏
    if proc == 4 and not _battleState and not _battleSettlement and _mapState and type(_mapState) == "table" then
        local mapOk, mapErr = pcall(love_game_entry._drawMap, ctrl)
        if not mapOk and not love_game_entry._mapDrawErrLogged then
            love_game_entry._mapDrawErrLogged = true
            writeProbe("[map-draw] error: " .. tostring(mapErr))
        end
    end

    -- 进程3/6 (分区/选角): 先绘制 LOVE 原生背景兜底
    if proc == 3 or proc == 6 then
        love_game_entry._drawFallback(ctrl)
    end

    local skipProc4LegacySceneDraw = proc == 4 and love_game_entry._proc4GgeReady and not _battleState and not _battleSettlement and _mapState and type(_mapState) == "table"

    -- 尝试 ctrl.显示 渲染真实 bootstrap 模块
    local drawOk = false
    if type(ctrl.显示) == "function" and not skipProc4LegacySceneDraw then
        _enforceSceneNormalCursor(ctrl)
        local mx, my = 0, 0
        if 引擎 and 引擎.取鼠标坐标 then
            mx, my = 引擎.取鼠标坐标()
        end
        local ok, err = pcall(ctrl.显示, ctrl, rawget(_G, "全局dt") or 0, mx, my)
        drawOk = ok
        if not ok and not love_game_entry._drawErrLogged then
            writeProbe("[draw] ctrl.显示 error: " .. tostring(err))
            love_game_entry._drawErrLogged = true
        end
    end

    if skipProc4LegacySceneDraw then
        drawOk = true
    end

    if proc == 4 and drawOk and not love_game_entry._proc4GgeReady then
        love_game_entry._proc4GgeReady = true
        writeProbe("[draw] 进程4切换到GGE主场景渲染链路")
    end

    -- 回退 UI / 地图渲染
    if proc == 4 then
        -- 进程4必须有可见渲染，避免 ctrl.显示 成功但场景为空时黑屏
        if not love_game_entry._proc4DrawLogged then
            love_game_entry._proc4DrawLogged = true
            writeProbe("[draw] 进程4 可见渲染路径, ctrl显示=" .. tostring(drawOk) .. " _mapState=" .. type(_mapState))
        end
        if drawOk and love_game_entry._proc4GgeReady and not _battleState and not _battleSettlement then
            if _mapState and type(_mapState) == "table" then
                local sw = love.graphics.getWidth()
                _drawTopBattleEntryButton(sw)
            end
        elseif _battleState then
            love_game_entry._drawBattle(ctrl)
        elseif _battleSettlement then
            -- M25: 战斗结束后显示结算画面 (在地图背景上)
            if _mapState and type(_mapState) == "table" then
                pcall(love_game_entry._drawMap, ctrl)
            end
            drawBattleSettlement()
        elseif _mapState and type(_mapState) == "table" then
            local mapOk, mapErr = pcall(love_game_entry._drawMap, ctrl)
            if not mapOk and not love_game_entry._mapDrawErrLogged then
                love_game_entry._mapDrawErrLogged = true
                writeProbe("[map-draw] error: " .. tostring(mapErr))
            end
        else
            -- 地图尚未加载: 显示等待文字
            love_game_entry._drawFallback(ctrl)
        end
        if _dialogState then
            pcall(love_game_entry._drawDialog, ctrl)
        end
        love_game_entry._drawMapHud(ctrl)
        _drawMapTransitionOverlay()
    elseif not drawOk then
        love_game_entry._drawFallback(ctrl)
    end

    if proc == 1 then
        -- 标题页一律让原 bootstrap 标题场景负责绘制和点击，避免 LOVE 简易进入页盖住真实启动页。
        love_game_entry._buttons = nil
    end

    if proc == 3 and not drawOk then
        love_game_entry._drawNoticePanel(ctrl)
    end

    -- 进程6: 仅在旧链路渲染失败时绘制 LOVE 兜底角色选择覆盖层
    if proc == 6 and not drawOk then
        love_game_entry._drawRoleSelect(ctrl)
    end

    -- 提示系统渲染
    if ctrl.提示 and type(ctrl.提示.显示) == "function" then
        pcall(ctrl.提示.显示, ctrl.提示)
    end

    if skipProc4LegacySceneDraw and ctrl.鼠标 and type(ctrl.鼠标.显示) == "function" then
        local mx, my = love.mouse.getPosition()
        if 引擎 and type(引擎.取鼠标坐标) == "function" then
            mx, my = 引擎.取鼠标坐标()
        end
        -- 按钮焦点光标切换：悬停在聊天按钮/频道/表情开关时显示手形光标
        -- 注意：置鼠标/取当前/还原鼠标 使用点语法(.)定义，不接受self参数
        if ctrl.按钮焦点 and type(ctrl.鼠标.置鼠标) == "function" then
            if type(ctrl.鼠标.取当前) ~= "function" or ctrl.鼠标.取当前() ~= "事件" then
                pcall(ctrl.鼠标.置鼠标, "事件")
            end
        elseif not ctrl.按钮焦点 and not ctrl.选中假人 then
            if type(ctrl.鼠标.取当前) == "function" and ctrl.鼠标.取当前() == "事件" then
                if type(ctrl.鼠标.还原鼠标) == "function" then
                    pcall(ctrl.鼠标.还原鼠标)
                elseif type(ctrl.鼠标.置鼠标) == "function" then
                    pcall(ctrl.鼠标.置鼠标, "普通")
                end
            end
        end
        if type(ctrl.鼠标.更新) == "function" then
            pcall(ctrl.鼠标.更新, ctrl.鼠标, rawget(_G, "全局dt") or 0, mx, my)
        end
        pcall(ctrl.鼠标.显示, ctrl.鼠标, rawget(_G, "全局dt") or 0, mx, my)
    end

    _enforceSoftwareCursorOnly()
end

function love_game_entry._drawNoticePanel(ctrl)
    local font = love_game_entry._fallbackFont
    if not font then
        return
    end
    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()
    local panelX, panelY, panelW, panelH = sw / 2 - 240, 130, 480, 320

    love.graphics.setColor(0, 0, 0, 0.72)
    love.graphics.rectangle("fill", panelX, panelY, panelW, panelH, 10, 10)
    love.graphics.setColor(1, 0.85, 0.2, 1)
    local title = "游戏公告"
    love.graphics.print(title, sw / 2 - font:getWidth(title) / 2, panelY + 24)

    love.graphics.setColor(1, 1, 1, 0.95)
    local lines = {
        "1. LOVE2D 正式入口已接管启动流程。",
        "2. 地图解析走 MAP/WDF 适配链路，支持 1208 地图加载。",
        "3. 单机角色从 sqlite/text 仓库恢复，无存档时回退默认角色。",
        "4. 主场景可进入最小战斗验证，并返回地图。",
        validationMode and "5. 当前为验证模式，流程将自动推进并自动退出。" or "5. 点击继续进入选角，F6 可在主场景触发真实战斗验证。",
    }
    for index, text in ipairs(lines) do
        love.graphics.print(text, panelX + 28, panelY + 76 + (index - 1) * 34)
    end

    local btnW, btnH = 180, 42
    local btnX, btnY = sw / 2 - btnW / 2, panelY + panelH - 66
    local mx, my = love.mouse.getPosition()
    local hover = mx >= btnX and mx <= btnX + btnW and my >= btnY and my <= btnY + btnH
    love.graphics.setColor(hover and 0.3 or 0.18, hover and 0.58 or 0.28, 0.9, 0.85)
    love.graphics.rectangle("fill", btnX, btnY, btnW, btnH, 6, 6)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.rectangle("line", btnX, btnY, btnW, btnH, 6, 6)
    local text = "继 续"
    love.graphics.print(text, btnX + (btnW - font:getWidth(text)) / 2, btnY + 8)
    love_game_entry._noticeButton = {x = btnX, y = btnY, w = btnW, h = btnH}
end

function love_game_entry._drawTitleSplashImage()
    if love_game_entry._titleSplashImage == nil then
        local splashPath = _pickRandomTitleSplashPath()
        if love.filesystem.getInfo(splashPath) then
            local ok, image = pcall(love.graphics.newImage, splashPath)
            if ok then
                love_game_entry._titleSplashImage = image
            else
                love_game_entry._titleSplashImage = false
            end
        else
            love_game_entry._titleSplashImage = false
        end
    end
    if love_game_entry._titleOverlayImage == nil then
        local overlayPath = "wdf/sui/opening/12.png"
        if love.filesystem.getInfo(overlayPath) then
            local ok, image = pcall(love.graphics.newImage, overlayPath)
            if ok then
                love_game_entry._titleOverlayImage = image
            else
                love_game_entry._titleOverlayImage = false
            end
        else
            love_game_entry._titleOverlayImage = false
        end
    end
    if love_game_entry._titleProgressBaseImage == nil then
        local basePath = "wdf/sui/opening/03.png"
        if love.filesystem.getInfo(basePath) then
            local ok, image = pcall(love.graphics.newImage, basePath)
            if ok then
                love_game_entry._titleProgressBaseImage = image
            else
                love_game_entry._titleProgressBaseImage = false
            end
        else
            love_game_entry._titleProgressBaseImage = false
        end
    end
    if love_game_entry._titleProgressFillImage == nil then
        local fillPath = "wdf/sui/opening/02.png"
        if love.filesystem.getInfo(fillPath) then
            local ok, image = pcall(love.graphics.newImage, fillPath)
            if ok then
                love_game_entry._titleProgressFillImage = image
            else
                love_game_entry._titleProgressFillImage = false
            end
        else
            love_game_entry._titleProgressFillImage = false
        end
    end
    if love_game_entry._titleSplashImage and love_game_entry._titleSplashImage ~= false then
        local image = love_game_entry._titleSplashImage
        local sw = love.graphics.getWidth()
        local sh = love.graphics.getHeight()
        local iw = image:getWidth()
        local ih = image:getHeight()
        local scale = math.max(sw / iw, sh / ih)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.draw(image, sw / 2, sh / 2, 0, scale, scale, iw / 2, ih / 2)
        if love_game_entry._titleOverlayImage and love_game_entry._titleOverlayImage ~= false then
            local overlayImage = love_game_entry._titleOverlayImage
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.draw(overlayImage, sw / 2, sh / 2, 0, scale, scale, iw / 2, ih / 2)
        end
        local 适配参数 = 取启动界面适配参数()
        if love_game_entry._titleProgressBaseImage and love_game_entry._titleProgressBaseImage ~= false then
            local baseImage = love_game_entry._titleProgressBaseImage
            local baseL, baseT, baseR, baseB = 适配矩形(适配参数, 145, 640, baseImage:getWidth(), baseImage:getHeight())
            local baseW = math.max(1, baseR - baseL)
            local baseH = math.max(1, baseB - baseT)
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.draw(baseImage, baseL, baseT, 0, baseW / baseImage:getWidth(), baseH / baseImage:getHeight())
        end
        if love_game_entry._titleProgressFillImage and love_game_entry._titleProgressFillImage ~= false then
            local fillImage = love_game_entry._titleProgressFillImage
            local progressWidth = math.max(1, math.min(597, math.floor(tonumber(love_game_entry._titleProgressValue or 1) or 1)))
            local fillL, fillT, fillR, fillB = 适配矩形(适配参数, 230, 660, progressWidth, 10)
            local fillW = math.max(1, fillR - fillL)
            local fillH = math.max(1, fillB - fillT)
            local quadWidth = math.min(progressWidth, fillImage:getWidth())
            local quad = love.graphics.newQuad(0, 0, quadWidth, math.min(10, fillImage:getHeight()), fillImage:getWidth(), fillImage:getHeight())
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.draw(fillImage, quad, fillL, fillT, 0, fillW / quadWidth, fillH / math.min(10, fillImage:getHeight()))
        end
    end
end

-- 标题界面: 始终可点击的按钮覆盖层
function love_game_entry._drawTitleButtons(ctrl)
    local font = love_game_entry._fallbackFont
    if not font then
        local fontPath = "wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf"
        if love.filesystem.getInfo(fontPath) then
            font = love.graphics.newFont(fontPath, 24)
        else
            font = love.graphics.newFont(24)
        end
        love_game_entry._fallbackFont = font
        -- 尝试加载一张背景图
        for _, p in ipairs({"image/010/42.png", "image/010/1.png", "image/000/1.png"}) do
            if love.filesystem.getInfo(p) then
                local ok2, img = pcall(love.graphics.newImage, p)
                if ok2 then
                    love_game_entry._bgImage = img
                    break
                end
            end
        end
    end
    love.graphics.setFont(font)

    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()
    local btnW, btnH = 200, 40
    local btnX = (sw - btnW) / 2
    local mx, my = love.mouse.getPosition()

    -- 半透明底栏
    love.graphics.setColor(0, 0, 0, 0.5)
    love.graphics.rectangle("fill", 0, sh - 200, sw, 200)

    -- 游戏标题
    love.graphics.setColor(1, 0.85, 0.2, 1)
    local title = "大话西游Ⅱ - LOVE2D 单机版"
    local tw = font:getWidth(title)
    love.graphics.print(title, (sw - tw) / 2, sh - 190)

    local buttons = {
        {text = "进 入 游 戏", y = sh - 120, action = "enter"},
        {text = "退 出 游 戏", y = sh - 70,  action = "quit"},
    }
    for _, btn in ipairs(buttons) do
        local hover = mx >= btnX and mx <= btnX + btnW and my >= btn.y and my <= btn.y + btnH
        if hover then
            love.graphics.setColor(0.3, 0.6, 1, 0.8)
        else
            love.graphics.setColor(0.2, 0.3, 0.5, 0.7)
        end
        love.graphics.rectangle("fill", btnX, btn.y, btnW, btnH, 6, 6)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.rectangle("line", btnX, btn.y, btnW, btnH, 6, 6)
        local textW = font:getWidth(btn.text)
        love.graphics.print(btn.text, btnX + (btnW - textW) / 2, btn.y + 8)
    end

    -- 存储按钮信息供 onMousePressed 使用
    love_game_entry._buttons = buttons
    love_game_entry._btnX = btnX
    love_game_entry._btnW = btnW
    love_game_entry._btnH = btnH

    love.graphics.setColor(1, 1, 1, 1)
end

-- LOVE 原生回退: 标题/进程信息
function love_game_entry._drawFallback(ctrl)
    local 进程 = ctrl.进程 or 0
    love.graphics.setColor(1, 1, 1, 1)

    -- 背景
    if love_game_entry._bgImage then
        local sw = love.graphics.getWidth()
        local sh = love.graphics.getHeight()
        local iw = love_game_entry._bgImage:getWidth()
        local ih = love_game_entry._bgImage:getHeight()
        local scale = math.max(sw / iw, sh / ih)
        love.graphics.draw(love_game_entry._bgImage, sw/2, sh/2, 0, scale, scale, iw/2, ih/2)
    end

    -- 标题
    local font = love_game_entry._fallbackFont
    if not font then
        local fontPath = "wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf"
        if love.filesystem.getInfo(fontPath) then
            font = love.graphics.newFont(fontPath, 24)
        else
            font = love.graphics.newFont(24)
        end
        love_game_entry._fallbackFont = font
        -- 尝试加载一张背景图
        for _, p in ipairs({"image/010/42.png", "image/010/1.png", "image/000/1.png"}) do
            if love.filesystem.getInfo(p) then
                local ok, img = pcall(love.graphics.newImage, p)
                if ok then
                    love_game_entry._bgImage = img
                    break
                end
            end
        end
    end
    love.graphics.setFont(font)

    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()

    -- 进程状态指示
    local 进程名 = ({
        [0] = "加载中...", [1] = "标题画面", [2] = "游戏公告",
        [3] = "分区选择", [4] = "主场景", [5] = "注册账号",
        [6] = "角色选择", [7] = "登录", [8] = "创建角色", [9] = "退出确认"
    })[进程] or ("进程 " .. tostring(进程))

    -- 半透明遮罩
    love.graphics.setColor(0, 0, 0, 0.5)
    love.graphics.rectangle("fill", 0, sh - 200, sw, 200)

    -- 游戏标题
    love.graphics.setColor(1, 0.85, 0.2, 1)
    local title = "大话西游Ⅱ - LOVE2D 单机版"
    local tw = font:getWidth(title)
    love.graphics.print(title, (sw - tw) / 2, sh - 190)

    -- 状态行
    love.graphics.setColor(1, 1, 1, 0.9)
    love.graphics.print("当前状态: " .. 进程名, 20, sh - 150)

    if 进程 == 1 then
        -- 按钮由 _drawTitleButtons 统一绘制
        love.graphics.setColor(1, 1, 1, 1)
    elseif 进程 == 6 then
        love.graphics.setColor(0.8, 1, 0.8, 1)
        love.graphics.print("角色选择 - 点击角色进入游戏", 20, sh - 120)
        local flow = require("script.bootstrap.love_flow_adapter")
        if flow.defaultRoles then
            for i, r in ipairs(flow.defaultRoles) do
                local ry = sh - 120 + i * 30
                local text = string.format("  [%d] %s  Lv.%d  %s", r.id, r.名称 or "?", r.等级 or 0, r.门派 or "")
                love.graphics.print(text, 40, ry)
            end
        end
    elseif 进程 == 4 then
        love.graphics.setColor(0.8, 1, 0.8, 1)
        love.graphics.print("主场景已进入 (地图渲染需 Phase 9)", 20, sh - 120)
        if ctrl.队伍 and ctrl.队伍[1] then
            local p = ctrl.队伍[1]
            love.graphics.print("角色: " .. tostring(p.名称 or "?") .. " Lv." .. tostring(p.等级 or "?"), 20, sh - 90)
        end
    end

    love.graphics.setColor(1, 1, 1, 1)
end

-- Phase 9: 地图瓦片渲染
-- Sprint 4: 地图分层渲染状态
local _mapLayerState = {
    显示地表 = true,
    显示遮罩 = true,
    显示角色 = true,
    显示NPC = true,
    显示HUD = false,
    调试面板 = false,
}

local _calcCamera

-- Sprint 4: 统一相机计算
_calcCamera = function(m)
    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()
    local offsetX = math.floor(sw / 2 - m.camX)
    local offsetY = math.floor(sh / 2 - m.camY)
    if offsetX > 0 then offsetX = 0 end
    if offsetY > 0 then offsetY = 0 end
    if offsetX < sw - m.width then offsetX = sw - m.width end
    if offsetY < sh - m.height then offsetY = sh - m.height end
    return offsetX, offsetY, sw, sh
end

-- Sprint 4: 视口瓦片范围
local function _calcTileRange(offsetX, offsetY, sw, sh, cols, rows)
    local startCol = math.max(0, math.floor(-offsetX / 320))
    local endCol   = math.min(cols - 1, math.floor((-offsetX + sw) / 320))
    local startRow = math.max(0, math.floor(-offsetY / 240))
    local endRow   = math.min(rows - 1, math.floor((-offsetY + sh) / 240))
    return startCol, endCol, startRow, endRow
end

-- Sprint 4 Layer 1: 地表瓦片
local function _drawLayerGround(m, offsetX, offsetY, sw, sh)
    local startCol, endCol, startRow, endRow = _calcTileRange(offsetX, offsetY, sw, sh, m.cols, m.rows)
    love.graphics.setColor(1, 1, 1, 1)
    local tilesRendered = 0
    for row = startRow, endRow do
        for col = startCol, endCol do
            local tileId = row * m.cols + col
            local tex = m.map.缓存 and m.map.缓存[tileId]
            local drawn = false
            if tex and tex.是否可用 and tex:是否可用() then
                local tileOk = pcall(function()
                    m.sprite:置纹理(tex)
                    m.sprite:显示(col * 320 + offsetX, row * 240 + offsetY)
                end)
                if tileOk then
                    tilesRendered = tilesRendered + 1
                    drawn = true
                end
            end
            if not drawn then
                love.graphics.setColor(0.02, 0.02, 0.03, 1)
                love.graphics.rectangle("fill", col * 320 + offsetX, row * 240 + offsetY, 320, 240)
                love.graphics.setColor(0.12, 0.12, 0.14, 0.6)
                love.graphics.rectangle("line", col * 320 + offsetX, row * 240 + offsetY, 320, 240)
                love.graphics.setColor(1, 1, 1, 1)
            end
        end
    end
    -- 东海渔村静态灯笼（世界坐标）
    if not love_game_entry._staticLanternImage and not love_game_entry._staticLanternImageTried then
        love_game_entry._staticLanternImageTried = true
        local lanternPaths = {"wdf/tree/n0006.png", "wdf/tree/n0006.png"}
        for _, path in ipairs(lanternPaths) do
            if love.filesystem.getInfo(path) then
                local ok, img = pcall(love.graphics.newImage, path)
                if ok and img then
                    love_game_entry._staticLanternImage = img
                    if not love_game_entry._staticLanternImageLogged then
                        love_game_entry._staticLanternImageLogged = true
                        writeProbe("[map-lantern] loaded: " .. tostring(path))
                    end
                    break
                end
            end
        end
        if not love_game_entry._staticLanternImage and not love_game_entry._staticLanternImageLogged then
            love_game_entry._staticLanternImageLogged = true
            writeProbe("[map-lantern] image missing: res/tree/n0006.png and wdf/npc/n0006.png")
        end
    end
    if love_game_entry._staticLanternImage then
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.draw(love_game_entry._staticLanternImage, 1150 + offsetX, 835 + offsetY)
        love.graphics.draw(love_game_entry._staticLanternImage, 1066 + offsetX, 880 + offsetY)
    end
    -- 东海渔村烟花底座（11帧动画）
    if tonumber(m.mapId) == 1208 then
        if type(love_game_entry._donghaiFireworkBase) ~= "table" then
            local fireworkPath = "wdf/tree/n0008.png"
            local fireworkCache = false
            if love.filesystem.getInfo(fireworkPath) then
                local ok, img = pcall(love.graphics.newImage, fireworkPath)
                if ok and img then
                    img:setFilter("nearest", "nearest")
                    local iw, ih = img:getDimensions()
                    local frames = 11
                    local fw = math.max(1, math.floor(iw / frames))
                    local quads = {}
                    for frameIndex = 1, frames do
                        quads[frameIndex] = love.graphics.newQuad((frameIndex - 1) * fw, 0, fw, ih, iw, ih)
                    end
                    fireworkCache = {
                        image = img,
                        quads = quads,
                        totalFrames = frames,
                        x = 1216,
                        y = 650,
                    }
                end
            end
            love_game_entry._donghaiFireworkBase = fireworkCache
        end
        local firework = love_game_entry._donghaiFireworkBase
        if type(firework) == "table" then
            local frameInterval = 0.1
            local now = love.timer.getTime()
            local frame = math.floor((now / frameInterval) % firework.totalFrames) + 1
            local quad = firework.quads[frame]
            if quad then
                love.graphics.setColor(1, 1, 1, 1)
                love.graphics.draw(firework.image, quad, firework.x + offsetX, firework.y + offsetY)
            end
        end
    end
    -- 东海渔村静态树（像素坐标 + 6帧循环）
    if tonumber(m.mapId) == 1208 then
        if type(love_game_entry._donghaiTrees) ~= "table" then
            love_game_entry._donghaiTrees = {
                {key = "tree",  x = 1255, y = 755,  path = "wdf/tree/n0001.png", frames = 6},
                {key = "tree2", x = 1850, y = 600,  path = "wdf/tree/n0002.png", frames = 6},
                {key = "tree3", x = 850,  y = 1300, path = "wdf/tree/n0003.png", frames = 6},
                {key = "tree4", x = 1500, y = 880,  path = "wdf/tree/n0004.png", frames = 6},
                {key = "tree5", x = 1350, y = 200,  path = "wdf/tree/n0005.png", frames = 6},
            }
        end
        if type(love_game_entry._donghaiTreeCache) ~= "table" then
            love_game_entry._donghaiTreeCache = {}
        end
        local treeCache = love_game_entry._donghaiTreeCache
        local now = love.timer.getTime()
        local frameInterval = 0.16
        for i = 1, #love_game_entry._donghaiTrees do
            local tree = love_game_entry._donghaiTrees[i]
            local cached = treeCache[tree.path]
            if cached == nil then
                cached = false
                if love.filesystem.getInfo(tree.path) then
                    local ok, img = pcall(love.graphics.newImage, tree.path)
                    if ok and img then
                        img:setFilter("nearest", "nearest")
                        local iw, ih = img:getDimensions()
                        local frames = math.max(1, tonumber(tree.frames) or 1)
                        local rows = 3
                        local fw = math.max(1, math.floor(iw / frames))
                        local fh = math.max(1, math.floor(ih / rows))
                        local quads = {}
                        local totalFrames = rows * frames
                        local index = 1
                        for row = 0, rows - 1 do
                            for col = 0, frames - 1 do
                                quads[index] = love.graphics.newQuad(col * fw, row * fh, fw, fh, iw, ih)
                                index = index + 1
                            end
                        end
                        cached = {image = img, totalFrames = totalFrames, frameW = fw, frameH = fh, quads = quads}
                    end
                end
                treeCache[tree.path] = cached
            end
            if type(cached) == "table" then
                local frame = math.floor((now / frameInterval) % cached.totalFrames) + 1
                local quad = cached.quads[frame]
                if quad then
                    love.graphics.setColor(1, 1, 1, 1)
                    love.graphics.draw(cached.image, quad, tree.x + offsetX, tree.y + offsetY)
                end
            end
        end
    end
    -- 首帧统计
    if not love_game_entry._tileRenderLogged then
        love_game_entry._tileRenderLogged = true
        writeProbe("[map-draw] first frame: " .. tilesRendered .. " tiles rendered from cache"
            .. " viewport=(" .. startCol .. "-" .. endCol .. ", " .. startRow .. "-" .. endRow .. ")"
            .. " offset=(" .. offsetX .. ", " .. offsetY .. ")")
        local charScreenX = math.floor(m.camX + offsetX)
        local charScreenY = math.floor(m.camY + offsetY)
        writeProbe("[map-draw] character visible at (" .. charScreenX .. "," .. charScreenY .. ")"
            .. " mapPos=(" .. math.floor(m.camX) .. "," .. math.floor(m.camY) .. ")")
        local firstTileId = startRow * m.cols + startCol
        local firstTex = m.map.缓存 and m.map.缓存[firstTileId]
        if firstTex then
            local isOk = firstTex.是否可用 and firstTex:是否可用()
            local w = firstTex.取宽度 and firstTex:取宽度() or "?"
            local h = firstTex.取高度 and firstTex:取高度() or "?"
            local img = firstTex.取LoveImage and firstTex:取LoveImage()
            writeProbe("[map-draw] tile0=" .. firstTileId .. " ok=" .. tostring(isOk)
                .. " size=" .. tostring(w) .. "x" .. tostring(h)
                .. " img=" .. tostring(img) .. " type=" .. type(firstTex))
        else
            writeProbe("[map-draw] tile0=" .. firstTileId .. " NOT IN CACHE, type=" .. type(firstTex))
        end
    end
end

-- Sprint 4 Layer 2: 角色渲染 (统一锚点: 脚底中心)
local function _drawLayerCharacter(ctrl, m, offsetX, offsetY)
    local charScreenX = math.floor(m.camX + offsetX)
    local charScreenY = math.floor(m.camY + offsetY)
    _drawMapClickEffects(m, offsetX, offsetY)
    if not m.playerAnims then
        local modelName = ctrl and ctrl.队伍 and ctrl.队伍[1]
            and (ctrl.队伍[1].模型 or ctrl.队伍[1].造型 or ctrl.队伍[1].model_name)
        m.playerAnims = _createPlayerAnimationSet(modelName, m.playerDirection or 0)
        m.currentPlayerAction = m.currentPlayerAction or "静立"
    end
    local drawnByAnim = false
    local activeAnim = m.playerAnims and m.playerAnims[m.currentPlayerAction or "静立"]
    if not activeAnim and m.playerAnims then
        activeAnim = m.playerAnims["静立"]
    end
    if activeAnim and type(activeAnim.显示) == "function" then
        local ok = pcall(activeAnim.显示, activeAnim, charScreenX, charScreenY)
        drawnByAnim = ok and true or false
    end
    if not drawnByAnim then
        -- 回退渲染，避免动画资源缺失导致黑屏
        love.graphics.setColor(0, 0, 0, 0.35)
        love.graphics.ellipse("fill", charScreenX, charScreenY + 22, 18, 6)
        love.graphics.setColor(0.2, 0.65, 1.0, 0.9)
        love.graphics.circle("fill", charScreenX, charScreenY, 14)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.circle("line", charScreenX, charScreenY, 14)
        love.graphics.setColor(1, 0.88, 0.7, 1)
        love.graphics.circle("fill", charScreenX, charScreenY - 14, 8)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.circle("line", charScreenX, charScreenY - 14, 8)
    end
    _drawQuickRecoverEffects(offsetX, offsetY)
    -- 名称
    local font = _getSceneOverlayFont()
    if font then
        love.graphics.setFont(font)
        local roleName = "测试玩家"
        if ctrl.队伍 and ctrl.队伍[1] and ctrl.队伍[1].名称 then
            roleName = tostring(ctrl.队伍[1].名称)
        end
        local nameW = font:getWidth(roleName)
        local offsetY = _getActorNameOffsetY()
        local nameY = charScreenY + offsetY
        love.graphics.setColor(1, 1, 0.6, 1)
        love.graphics.print(roleName, charScreenX - nameW / 2, nameY)
    end
    -- 聊天气泡 (opcode 1017): 最多5条，换行10字，最后0.5秒淡出
    local bubbleCfg = love_game_entry._playerBubbleCfg or {}
    local liveChatBubbles = love_game_entry._liveChatBubbles or {}
    if #liveChatBubbles > 0 then
        local now = love.timer.getTime()
        for i = #liveChatBubbles, 1, -1 do
            if now >= (liveChatBubbles[i].expireAt or 0) then
                table.remove(liveChatBubbles, i)
            end
        end
    end
    if #liveChatBubbles > 0 then
        local bubFont = love_game_entry._getPlayerBubbleFont()
        if bubFont then
            love.graphics.setFont(bubFont)
            local lineHeight = bubFont:getHeight() + 2
            local layouts = {}
            local totalHeight = 0
            local now = love.timer.getTime()
            for i = 1, #liveChatBubbles do
                local bubble = liveChatBubbles[i]
                local bubblePadding = tonumber(bubbleCfg.padding) or 6
                local lines = nil
                local richObj = (type(bubble.rich) == "table") and bubble.rich or nil
                local w, h
                if richObj and type(richObj.显示) == "function" then
                    local rw = tonumber(richObj.显示表 and richObj.显示表.宽度 or 0) or 0
                    local rh = tonumber(richObj.显示表 and richObj.显示表.高度 or 0) or 0
                    if rw <= 0 then
                        rw = bubFont:getWidth(bubble.text)
                    end
                    if rh <= 0 then
                        rh = lineHeight
                    end
                    w = rw + bubblePadding * 2
                    h = rh + bubblePadding * 2
                else
                    lines = wrapUtf8ByCount(bubble.text, tonumber(bubbleCfg.maxCharsPerLine) or 10)
                    if #lines == 0 then
                        lines = {bubble.text}
                    end
                    local maxLineW = 0
                    for j = 1, #lines do
                        maxLineW = math.max(maxLineW, bubFont:getWidth(lines[j]))
                    end
                    w = maxLineW + bubblePadding * 2
                    h = lineHeight * #lines + bubblePadding * 2
                end
                local remain = math.max(0, (bubble.expireAt or now) - now)
                local alpha = 1
                local fadeSeconds = tonumber(bubbleCfg.fadeSeconds) or 0.5
                if remain <= fadeSeconds then
                    alpha = math.max(0, remain / fadeSeconds)
                end
                layouts[#layouts + 1] = {lines = lines, rich = richObj, w = w, h = h, alpha = alpha, padding = bubblePadding}
                totalHeight = totalHeight + h
                if i < #liveChatBubbles then
                    totalHeight = totalHeight + (tonumber(bubbleCfg.spacing) or 4)
                end
            end
            local topY = math.floor(charScreenY - 100 - totalHeight)
            local cursorY = topY
            for i = 1, #layouts do
                local layout = layouts[i]
                local bx = math.floor(charScreenX - layout.w / 2)
                local by = cursorY
                local ba = layout.alpha
                local bgColor = bubbleCfg.bgColor or {0, 0, 0, 0.3}
                local borderColor = bubbleCfg.borderColor or {0.5, 1, 0.5, 0.5}
                local textColor = bubbleCfg.textColor or {1, 1, 1, 1}
                local spacing = tonumber(bubbleCfg.spacing) or 4
                love.graphics.setColor(bgColor[1], bgColor[2], bgColor[3], (bgColor[4] or 0.3) * ba)
                love.graphics.rectangle("fill", bx, by, layout.w, layout.h, 6, 6)
                love.graphics.setColor(borderColor[1], borderColor[2], borderColor[3], (borderColor[4] or 0.5) * ba)
                love.graphics.rectangle("line", bx, by, layout.w, layout.h, 6, 6)
                if layout.rich and type(layout.rich.显示) == "function" then
                    love_game_entry._updateBubbleRichAnimations(layout.rich)
                    love.graphics.setColor(1, 1, 1, ba)
                    pcall(layout.rich.显示, layout.rich, bx + layout.padding, by + layout.padding)
                else
                    love.graphics.setColor(textColor[1], textColor[2], textColor[3], (textColor[4] or 1) * ba)
                    for j = 1, #layout.lines do
                        love.graphics.printf(layout.lines[j], bx + layout.padding, by + layout.padding + (j - 1) * lineHeight, layout.w - layout.padding * 2, "center")
                    end
                end
                cursorY = cursorY + layout.h + spacing
            end
            love.graphics.setColor(1, 1, 1, 1)
        end
    end
end

-- Sprint 4 Layer 3: 遮罩层
local function _drawLayerMask(m, offsetX, offsetY, sw, sh)
    if not _mapState.maskCount or _mapState.maskCount <= 0 or not _mapState.map then return end
    love.graphics.setColor(1, 1, 1, 1)
    local maxVisibleMasks = math.min(_mapState.maskCount, 100)
    for i = 0, maxVisibleMasks - 1 do
        if not _mapState.masks[i] then
            local mOk, spr, mx, my = pcall(function()
                return _mapState.map:取遮罩(i)
            end)
            if mOk and spr then
                _mapState.masks[i] = {sprite = spr, x = mx or 0, y = my or 0}
            else
                _mapState.masks[i] = false
            end
        end
        local mask = _mapState.masks[i]
        if mask and mask.sprite and type(mask.sprite) == "table" and mask.sprite.显示 then
            local maskSX = mask.x + offsetX
            local maskSY = mask.y + offsetY
            if maskSX > -400 and maskSX < sw + 400 and maskSY > -300 and maskSY < sh + 300 then
                pcall(mask.sprite.显示, mask.sprite, maskSX, maskSY)
            end
        end
    end
end

-- Sprint 4 Layer 4: NPC渲染 (统一锚点: 脚底中心)
_drawLayerNPC = function(m, offsetX, offsetY, sw, sh, useAnimations)
    love_game_entry._npcScreenPositions = {}
    local font = _getSceneOverlayFont()
    if not _mapState.npcs or not font then return end
    if useAnimations == nil then
        useAnimations = true
    end
    if love_game_entry._turtleBubbleMapId ~= m.mapId then
        love_game_entry._turtleBubbleMapId = m.mapId
        love_game_entry._npcBubbleStates = {}
    end
    local npcBubbleStates = love_game_entry._npcBubbleStates or {}
    love_game_entry._npcBubbleStates = npcBubbleStates
    for i, npc in ipairs(_mapState.npcs) do
        local npcSX = math.floor(npc.x + offsetX)
        local npcSY = math.floor(npc.y + offsetY)
        if npcSX > -40 and npcSX < sw + 40 and npcSY > -40 and npcSY < sh + 40 then
            local hitRadius = 18
            if tostring(npc.名称 or "") == FISHERMAN_NPC_NAME then
                hitRadius = 30
            end
            local drawnByAnim = false
            if useAnimations then
                local anim = nil
                if npc.自主游走 == true then
                    if type(npc.animSet) ~= "table" then
                        npc.animSet = loadTurtleNpcAnimationSet(npc.模型, npc.方向)
                    end
                    if type(npc.animSet) == "table" then
                        anim = npc._activeAnim or npc.animSet[npc._wanderAction or "静立"] or npc.animSet["静立"] or npc.animSet["行走"]
                    end
                else
                    if not npc.anim then
                        npc.anim = _createModelStandAnim(npc.模型, npc.方向)
                    end
                    anim = npc.anim
                end
                if anim and type(anim.显示) == "function" then
                    local ok = pcall(anim.显示, anim, npcSX, npcSY)
                    drawnByAnim = ok and true or false
                end
            end
            if not drawnByAnim then
                _drawNpcOverlayMarker(npc, i, npcSX, npcSY, font)
            else
                local r, g, b = _getNpcOverlayColor(npc.分类)
                _drawOverlayLabel(font, tostring(npc.名称 or ("NPC" .. tostring(i))), npcSX, npcSY + _getActorNameOffsetY(), r, g, b)
            end
            local playerX = tonumber(m.camX) or 0
            local playerY = tonumber(m.camY) or 0
            local bubbleProfile = getNpcBubbleProfile(npc.名称, m.mapId)
            if bubbleProfile then
                local bubbleState = npcBubbleStates[npc.名称]
                if type(bubbleState) ~= "table" then
                    bubbleState = {visible = false, nextToggleAt = 0, inRange = false, entering = false, fading = false}
                    npcBubbleStates[npc.名称] = bubbleState
                end
                local dx = playerX - (tonumber(npc.x) or 0)
                local dy = playerY - (tonumber(npc.y) or 0)
                local triggerRadius = tonumber(bubbleProfile.triggerRadius) or TURTLE_BUBBLE_TRIGGER_RADIUS
                local isNear = dx * dx + dy * dy <= triggerRadius * triggerRadius
                local now = love.timer.getTime()
                if updateBubbleState(bubbleState, isNear, now, bubbleProfile.visibleSeconds, bubbleProfile.hiddenSeconds, bubbleProfile.sticky) then
                    local bubbleAlpha, bubbleLift, shouldDraw = getBubbleRenderState(bubbleState, now)
                    if shouldDraw then
                        local bubbleFont = getTurtleBubbleFont()
                        local bubbleLines = wrapUtf8ByCount(bubbleProfile.text, 10)
                        local maxLineWidth = 0
                        for _, line in ipairs(bubbleLines) do
                            maxLineWidth = math.max(maxLineWidth, bubbleFont:getWidth(line))
                        end
                        local bubbleW = math.min(math.max(maxLineWidth + 24, 120), 260)
                        local bubbleH = math.max(#bubbleLines * math.max(14, bubbleFont:getHeight()) + 16, 34)
                        drawNpcBubble(bubbleFont, bubbleLines, bubbleW, bubbleH, npcSX, npcSY, bubbleAlpha, bubbleLift)
                    end
                end
            end
            love_game_entry._npcScreenPositions[i] = {x = npcSX, y = npcSY, radius = hitRadius, data = npc}
            if tostring(npc.名称 or "") == FISHERMAN_NPC_NAME then
                love_game_entry._npcScreenPositions[i].y = npcSY - 18
            end
        end
    end
    if not love_game_entry._npcRenderLogged then
        love_game_entry._npcRenderLogged = true
        writeProbe("[npc] rendered " .. #_mapState.npcs .. " NPCs on map " .. m.mapId)
    end
end

_shortTeleportName = function(name)
    local text = tostring(name or "传送点")
    local arrowPos = text:find("到", 1, true)
    if arrowPos and arrowPos < #text then
        return text:sub(arrowPos + 1)
    end
    return text
end

local function _drawLayerTeleports(m, offsetX, offsetY, sw, sh)
    love_game_entry._teleportScreenPositions = {}
    local font = _getSceneOverlayFont()
    if not m.teleports or not font then return end

    for index, tpPoint in ipairs(m.teleports) do
        if tpPoint.visible ~= false then
            local dx = (m.camX or 0) - (tpPoint.x or 0)
            local dy = (m.camY or 0) - (tpPoint.y or 0)
            if dx * dx + dy * dy >= 800 * 800 then
                goto continue
            end
            local tpSX = math.floor(tpPoint.x + offsetX)
            local tpSY = math.floor(tpPoint.y + offsetY)
            if tpSX > -80 and tpSX < sw + 80 and tpSY > -80 and tpSY < sh + 80 then
                local hitRadius = _drawTeleportOverlayMarker(tpPoint, index, tpSX, tpSY, font)

                love_game_entry._teleportScreenPositions[index] = {
                    x = tpSX,
                    y = tpSY,
                    radius = hitRadius,
                    data = tpPoint,
                }
            end
        end
        ::continue::
    end
end

-- Sprint 4 Layer 5: HUD叠加
local function _drawLayerHUD(ctrl, m, offsetX, sw, sh)
    love_game_entry._battleButton = nil
    if not _mapLayerState.调试面板 then
        return
    end
    local font = love_game_entry._fallbackFont
    if not font then
        love.graphics.setColor(1, 1, 1, 1)
        return
    end
    love.graphics.setFont(font)
    love.graphics.setColor(0, 0, 0, 0.7)
    love.graphics.rectangle("fill", sw - 200, 60, 190, 168, 4, 4)
    love.graphics.setColor(1, 0.9, 0.5, 1)
    love.graphics.print("[F7 分层调试]", sw - 194, 64)
    local layers = {"地表", "遮罩", "角色", "NPC", "HUD"}
    local layerKeys = {"显示地表", "显示遮罩", "显示角色", "显示NPC", "显示HUD"}
    for idx, name in ipairs(layers) do
        local on = _mapLayerState[layerKeys[idx]]
        love.graphics.setColor(on and {0.3,0.9,0.3,1} or {0.9,0.3,0.3,1})
        love.graphics.print(string.format("%s: %s", name, on and "ON" or "OFF"), sw - 194, 64 + idx * 18)
    end
    local buttonX = sw - 194
    local buttonY = 64 + #layers * 18 + 12
    local buttonW = 178
    local buttonH = 24
    local mouseX, mouseY = love.mouse.getPosition()
    local hovered = mouseX >= buttonX and mouseX <= buttonX + buttonW and mouseY >= buttonY and mouseY <= buttonY + buttonH
    love.graphics.setColor(hovered and 0.24 or 0.16, hovered and 0.63 or 0.45, hovered and 0.29 or 0.22, 0.95)
    love.graphics.rectangle("fill", buttonX, buttonY, buttonW, buttonH, 4, 4)
    love.graphics.setColor(1, 1, 1, 0.95)
    love.graphics.rectangle("line", buttonX, buttonY, buttonW, buttonH, 4, 4)
    local buttonText = "进入战斗(F6)"
    love.graphics.print(buttonText, buttonX + (buttonW - font:getWidth(buttonText)) / 2, buttonY + 4)
    love_game_entry._battleButton = {x = buttonX, y = buttonY, w = buttonW, h = buttonH}
end

local function _hitLegacyButton(btn, x, y, drawX, drawY)
    if type(btn) ~= "table" then
        return false
    end
    if type(btn.是否选中) == "function" then
        local ok, hit = pcall(btn.是否选中, btn, x, y)
        if ok and hit then
            return true
        end
    end
    local w = btn.按钮 and btn.按钮.宽度 or nil
    local h = btn.按钮 and btn.按钮.高度 or nil
    if type(w) == "number" and type(h) == "number" then
        return x >= drawX and x <= drawX + w and y >= drawY and y <= drawY + h
    end
    return false
end

_drawTopBattleEntryButton = function(sw)
    love_game_entry._battleButton = nil
end

function love_game_entry._drawMap(ctrl)
    if not _mapState or not _mapState.map then return end
    local m = _mapState
    local offsetX, offsetY, sw, sh = _calcCamera(m)

    -- Sprint 4: 分层渲染
    if _mapLayerState.显示地表 then _drawLayerGround(m, offsetX, offsetY, sw, sh) end
    _drawLayerTeleports(m, offsetX, offsetY, sw, sh)
    if _mapLayerState.显示角色 then _drawLayerCharacter(ctrl, m, offsetX, offsetY) end
    if _mapLayerState.显示遮罩 then _drawLayerMask(m, offsetX, offsetY, sw, sh) end
    if _mapLayerState.显示NPC then _drawLayerNPC(m, offsetX, offsetY, sw, sh, true) end
    if _mapLayerState.显示HUD then _drawLayerHUD(ctrl, m, offsetX, sw, sh) end

    -- M23: 渲染主场景窗口群
    love_game_entry._drawMainWindows(ctrl)

    love.graphics.setColor(1, 1, 1, 1)
end

-- M23: 主场景窗口群渲染
function love_game_entry._drawMainWindows(ctrl)
    if not ctrl or ctrl.进程 ~= 4 or not ctrl.窗口 then return end
    local dt = rawget(_G, "全局dt") or 0
    local mx, my = love.mouse.getPosition()
    if 引擎 and type(引擎.取鼠标坐标) == "function" then
        mx, my = 引擎.取鼠标坐标()
    end

    -- 同步全局 鼠标.x/y，供 按钮类:更新 等依赖全局鼠标坐标的 GGE 模块使用
    -- （GGE 原生模式由 Main.lua 每帧赋值，LOVE2D 模式下该文件不运行）
    local _鼠标G = rawget(_G, "鼠标")
    if type(_鼠标G) == "table" then
        _鼠标G.x = mx
        _鼠标G.y = my
    end

    -- LOVE2D渲染路径不使用GGE的隐藏UI机制(地图过渡由_mapTransition处理)
    -- 无条件清除隐藏UI，防止鼠标模块或地图过渡残留标记导致控件消失
    ctrl.隐藏UI = false

    ctrl.选中UI = ctrl.下一次确定 and true or false
    ctrl.禁止通行 = false
    ctrl.按钮焦点 = false
    ctrl.禁止关闭 = false
    ctrl.消息栏焦点 = false

    if type(ctrl.取鼠标所在窗口) == "function" then
        if ctrl.窗口.对话栏 and ctrl.窗口.对话栏.可视 then
            ctrl.消息栏焦点 = true
        end
        local ok1, val1 = true, 0
        if type(ctrl.取鼠标所在窗口id) == "function" then
            ok1, val1 = pcall(ctrl.取鼠标所在窗口id, ctrl, mx, my)
            if ok1 then ctrl.所在窗口 = val1 end
        end
        local ok2, val2 = pcall(ctrl.取鼠标所在窗口, ctrl, mx, my)
        if ok2 then ctrl.选中窗口 = val2 else ctrl.选中窗口 = 0 end
    end

    if ctrl.窗口.消息框 and type(ctrl.窗口.消息框.显示) == "function" then
        pcall(ctrl.窗口.消息框.显示, ctrl.窗口.消息框, dt, mx, my)
    end

    if ctrl.物品格子焦点_ and type(ctrl.物品格子焦点_.更新) == "function" then
        pcall(ctrl.物品格子焦点_.更新, ctrl.物品格子焦点_, dt)
    end

    if ctrl.窗口.人物框 and type(ctrl.窗口.人物框.显示) == "function" then
        pcall(ctrl.窗口.人物框.显示, ctrl.窗口.人物框, dt, mx, my)
    end
    if ctrl.窗口.底图框 and type(ctrl.窗口.底图框.显示) == "function" then
        pcall(ctrl.窗口.底图框.显示, ctrl.窗口.底图框, dt, mx, my)
    end
    if ctrl.窗口.快捷技能栏 and type(ctrl.窗口.快捷技能栏.显示) == "function" then
        pcall(ctrl.窗口.快捷技能栏.显示, ctrl.窗口.快捷技能栏, dt, mx, my)
    end

    if not ctrl.战斗中 and ctrl.窗口.时辰 and type(ctrl.窗口.时辰.显示) == "function" then
        pcall(ctrl.窗口.时辰.显示, ctrl.窗口.时辰, dt, mx, my)
    end
    if ctrl.窗口.任务追踪栏 and type(ctrl.窗口.任务追踪栏.显示) == "function" then
        pcall(ctrl.窗口.任务追踪栏.显示, ctrl.窗口.任务追踪栏, dt, mx, my)
    end

    if ctrl.战斗中 then
        if type(ctrl.窗口显示2) == "function" then
            pcall(ctrl.窗口显示2, ctrl, dt, mx, my)
        end
        return
    end

    if type(ctrl.窗口显示) == "function" then
        pcall(ctrl.窗口显示, ctrl, dt, mx, my)
    end
end

function love_game_entry._isProc4UiHit(ctrl, x, y)
    if not ctrl or ctrl.进程 ~= 4 then
        return false
    end
    if ctrl.选中UI or ctrl.按钮焦点 or ctrl.消息栏焦点 or ctrl.下一次确定 then
        return true
    end
    if type(ctrl.取鼠标所在窗口) == "function" then
        local ok, hit = pcall(ctrl.取鼠标所在窗口, ctrl, x, y)
        if ok and tonumber(hit or 0) > 0 then
            return true
        end
    end
    local windows = ctrl.窗口
    if type(windows) == "table" then
        for _, wnd in pairs(windows) do
            if type(wnd) == "table" and wnd.可视 ~= false and type(wnd.检查点) == "function" then
                local ok, hit = pcall(wnd.检查点, wnd, x, y)
                if ok and hit then
                    return true
                end
            end
        end
    end
    return false
end

function love_game_entry._drawMapHud(ctrl)
    if not ctrl or ctrl.进程 ~= 4 or _battleState or _battleSettlement then
        love_game_entry._playerNameOffsetButtons = nil
        return
    end
    local font = _getMapHudFont() or love_game_entry._fallbackFont
    if not font then
        love_game_entry._playerNameOffsetButtons = nil
        return
    end
    local mapId, coordX, coordY = resolveHudMapInfo(ctrl)
    local mapName = "未知地图"
    if type(取地图名称) == "function" then
        local ok, name = pcall(取地图名称, mapId)
        if ok and type(name) == "string" and name ~= "" then
            mapName = name
        end
    end
    local text = string.format("%s[%d,%d]", tostring(mapName), coordX, coordY)

    love.graphics.setFont(font)
    local panelX, panelY = 43, 8
    love.graphics.setColor(235 / 255, 244 / 255, 220 / 255, 1)
    love.graphics.print(text, panelX + 8, panelY + 6)
    love_game_entry._playerNameOffsetButtons = nil
    love.graphics.setColor(1, 1, 1, 1)
end

_drawMapTransitionOverlay = function()
    if type(_mapTransition) ~= "table" then
        return
    end
    local phase = _mapTransition.phase
    local duration = tonumber(_mapTransition.duration) or 0.2
    if duration <= 0 then
        duration = 0.2
    end
    local timer = math.max(0, tonumber(_mapTransition.timer) or 0)
    local alpha = nil
    if phase == "fade_out" then
        alpha = math.min(1, timer / duration)
    elseif phase == "teleport_out" then
        alpha = math.min(1, timer / duration)
    elseif phase == "wait_load" then
        alpha = 1
    elseif phase == "fade_in" then
        alpha = 1 - math.min(1, timer / duration)
    elseif phase == "teleport_in" then
        alpha = 1 - math.min(1, timer / duration)
    end
    if not alpha or alpha <= 0 then
        return
    end
    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()
    love.graphics.setColor(0, 0, 0, alpha)
    love.graphics.rectangle("fill", 0, 0, sw, sh)
    love.graphics.setColor(1, 1, 1, 1)
end

-- M24: NPC 对话 UI 渲染
function love_game_entry._drawDialog(ctrl)
    if not _dialogState then return end
    if tostring(_dialogState.npcName or "") == TURTLE_NPC_NAME
        or tostring(_dialogState.npcName or "") == FISHERMAN_NPC_NAME then
        drawTurtleDialog(_dialogState)
        return
    end
    local font = love_game_entry._fallbackFont
    if not font then return end
    love.graphics.setFont(font)
    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()

    -- 半透明遮罩
    love.graphics.setColor(0, 0, 0, 0.35)
    love.graphics.rectangle("fill", 0, 0, sw, sh)

    -- 对话面板
    local panelW = math.min(460, sw - 60)
    local panelH = 220
    local panelX = math.floor(sw / 2 - panelW / 2)
    local panelY = math.floor(sh / 2 - panelH / 2)

    -- 根据选项数量动态调整高度
    local optionCount = _dialogState.options and #_dialogState.options or 0
    panelH = 120 + optionCount * 32
    panelY = math.floor(sh / 2 - panelH / 2)

    -- 面板背景
    love.graphics.setColor(0.1, 0.1, 0.15, 0.92)
    love.graphics.rectangle("fill", panelX, panelY, panelW, panelH, 8, 8)
    love.graphics.setColor(0.6, 0.5, 0.2, 0.9)
    love.graphics.rectangle("line", panelX, panelY, panelW, panelH, 8, 8)

    -- NPC 名称
    love.graphics.setColor(1, 0.85, 0.2, 1)
    local npcName = _dialogState.npcName or "NPC"
    love.graphics.print(npcName, panelX + 20, panelY + 12)

    -- 对话内容
    love.graphics.setColor(1, 1, 1, 0.95)
    local text = _dialogState.text or ""
    -- 自动换行
    local maxTextW = panelW - 40
    love.graphics.printf(text, panelX + 20, panelY + 42, maxTextW, "left")

    -- 选项按钮
    love_game_entry._dialogButtons = {}
    local optY = panelY + 90
    local mx, my = love.mouse.getPosition()
    if _dialogState.options then
        for i, opt in ipairs(_dialogState.options) do
            local optW = panelW - 60
            local optH = 26
            local optX = panelX + 30
            local hovered = mx >= optX and mx <= optX + optW and my >= optY and my <= optY + optH
            love.graphics.setColor(hovered and {0.3, 0.5, 0.8, 0.8} or {0.2, 0.25, 0.35, 0.7})
            love.graphics.rectangle("fill", optX, optY, optW, optH, 4, 4)
            love.graphics.setColor(0.5, 0.6, 0.8, 0.8)
            love.graphics.rectangle("line", optX, optY, optW, optH, 4, 4)
            love.graphics.setColor(1, 1, 0.85, 1)
            love.graphics.print(tostring(opt), optX + 12, optY + 3)
            love_game_entry._dialogButtons[i] = {x = optX, y = optY, w = optW, h = optH, text = opt}
            optY = optY + 32
        end
    end

    -- 关闭按钮 (右上角 X)
    local closeX, closeY, closeS = panelX + panelW - 28, panelY + 6, 20
    local closeHover = mx >= closeX and mx <= closeX + closeS and my >= closeY and my <= closeY + closeS
    love.graphics.setColor(closeHover and {1, 0.3, 0.3, 1} or {0.7, 0.7, 0.7, 0.8})
    love.graphics.print("X", closeX + 4, closeY + 1)
    love_game_entry._dialogCloseButton = {x = closeX, y = closeY, w = closeS, h = closeS}
end

function love_game_entry._drawBattle(ctrl)
    if _battleState and _battleState.mode == "real" then
        if drawRealBattle(rawget(_G, "全局dt") or 0) then
            drawClassicBattleAssist()
            -- M25: 绘制战斗操作栏叠加层
            if not validationMode and useLoveBattleOverlay() then
                drawBattleOverlay()
            end
            love_game_entry._drawMainWindows(ctrl)
            _drawSoftwareCursorOverlay(ctrl)
        else
            drawRealBattleFailurePanel()
            _drawSoftwareCursorOverlay(ctrl)
        end
        return
    end
    -- M25: 如果有结算画面，绘制结算
    if _battleSettlement then
        drawBattleSettlement()
        _drawSoftwareCursorOverlay(ctrl)
        return
    end
    local font = love_game_entry._fallbackFont
    if not font or not _battleState then
        return
    end
    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()
    local state = _battleState

    love.graphics.setColor(0.08, 0.07, 0.12, 1)
    love.graphics.rectangle("fill", 0, 0, sw, sh)
    love.graphics.setColor(0.16, 0.14, 0.22, 1)
    love.graphics.rectangle("fill", 40, 60, sw - 80, sh - 120, 16, 16)

    love.graphics.setFont(font)
    love.graphics.setColor(1, 0.85, 0.2, 1)
    local title = "最小战斗验证"
    love.graphics.print(title, sw / 2 - font:getWidth(title) / 2, 88)

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print(state.hero.name, 120, 180)
    love.graphics.print(state.enemy.name, sw - 260, 180)

    love.graphics.setColor(0.22, 0.22, 0.22, 1)
    love.graphics.rectangle("fill", 120, 220, 240, 20, 4, 4)
    love.graphics.rectangle("fill", sw - 360, 220, 240, 20, 4, 4)
    love.graphics.setColor(0.2, 0.75, 0.32, 1)
    love.graphics.rectangle("fill", 120, 220, 240 * (state.hero.hp / math.max(1, state.hero.maxHp)), 20, 4, 4)
    love.graphics.setColor(0.86, 0.22, 0.22, 1)
    love.graphics.rectangle("fill", sw - 360, 220, 240 * (state.enemy.hp / math.max(1, state.enemy.maxHp)), 20, 4, 4)

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print(string.format("HP %d / %d", state.hero.hp, state.hero.maxHp), 120, 248)
    love.graphics.print(string.format("HP %d / %d", state.enemy.hp, state.enemy.maxHp), sw - 360, 248)
    love.graphics.print("回合: " .. tostring(state.round), sw / 2 - 36, 170)
    love.graphics.print("来源: " .. tostring(state.source), sw / 2 - 44, 202)

    love.graphics.setColor(0, 0, 0, 0.45)
    love.graphics.rectangle("fill", 120, sh - 230, sw - 240, 130, 8, 8)
    love.graphics.setColor(1, 1, 1, 0.96)
    for index, text in ipairs(state.log or {}) do
        love.graphics.print(text, 144, sh - 214 + (index - 1) * 20)
    end

    local hint = state.phase == "return" and "战斗即将返回主场景" or "战斗流程自动推进中"
    love.graphics.setColor(1, 0.85, 0.2, 1)
    love.graphics.print(hint, sw / 2 - font:getWidth(hint) / 2, sh - 82)
    love.graphics.setColor(1, 1, 1, 1)
    _drawSoftwareCursorOverlay(ctrl)
end

-- 角色选择叠加层 (在WDF标题背景上方显示)
function love_game_entry._drawRoleSelect(ctrl)
    local font = love_game_entry._fallbackFont
    if not font then return end
    love.graphics.setFont(font)
    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()

    -- 半透明面板
    love.graphics.setColor(0, 0, 0, 0.65)
    love.graphics.rectangle("fill", sw/2 - 200, 150, 400, 300, 8, 8)

    love.graphics.setColor(1, 0.85, 0.2, 1)
    local title = "请选择角色"
    love.graphics.print(title, sw/2 - font:getWidth(title)/2, 170)

    local flow = require("script.bootstrap.love_flow_adapter")
    love_game_entry._roleButtons = {}
    if flow.defaultRoles then
        for i, r in ipairs(flow.defaultRoles) do
            local by = 200 + (i - 1) * 60
            local bx, bw, bh = sw/2 - 180, 360, 50
            local mx, my = love.mouse.getPosition()
            local hover = mx >= bx and mx <= bx + bw and my >= by and my <= by + bh
            love.graphics.setColor(hover and {0.3, 0.6, 1, 0.8} or {0.2, 0.3, 0.6, 0.6})
            love.graphics.rectangle("fill", bx, by, bw, bh, 6, 6)
            love.graphics.setColor(1, 1, 1, 1)
            love.graphics.rectangle("line", bx, by, bw, bh, 6, 6)
            local text = string.format("%s  Lv.%d  %s", r.名称 or "?", r.等级 or 0, r.门派 or "")
            love.graphics.print(text, bx + 20, by + 13)
            love_game_entry._roleButtons[i] = { x = bx, y = by, w = bw, h = bh, id = r.id }
        end
    end
    love.graphics.setColor(1, 1, 1, 1)
end

function love_game_entry.onMousePressed(x, y, button)
    if button ~= 1 and not _isRightClickButton(button) then return end
    local ctrl = rawget(_G, "tp")
    if not ctrl then return end

    -- M25: 结算画面点击关闭
    if _battleSettlement then
        _battleSettlement = nil
        return
    end

    -- M25: 战斗操作栏点击
    if _battleState and _battleState.mode == "real" and not validationMode and useLoveBattleOverlay() then
        if handleBattleActionClick(x, y, ctrl) then
            return
        end
    end

    local 进程 = ctrl.进程 or 0
    writeProbe("[click] mousepressed 进程=" .. 进程 .. " x=" .. x .. " y=" .. y
        .. " button=" .. tostring(button)
        .. " _buttons=" .. tostring(love_game_entry._buttons ~= nil)
        .. " _roleButtons=" .. tostring(love_game_entry._roleButtons ~= nil))
    if 进程 == 1 and love_game_entry._buttons then
        local btnX = love_game_entry._btnX
        local btnW = love_game_entry._btnW
        local btnH = love_game_entry._btnH
        for _, btn in ipairs(love_game_entry._buttons) do
            if x >= btnX and x <= btnX + btnW and y >= btn.y and y <= btn.y + btnH then
                if btn.action == "enter" then
                    writeProbe("[click] 进入游戏 hit! → 进程 1→3")
                    ctrl.进程 = 3
                elseif btn.action == "quit" then
                    writeProbe("[click] 退出游戏 hit!")
                    love.event.quit()
                end
                return
            end
        end
    elseif 进程 == 3 then
        if love_game_entry._noticeButton then
            local noticeButton = love_game_entry._noticeButton
            if x >= noticeButton.x and x <= noticeButton.x + noticeButton.w and y >= noticeButton.y and y <= noticeButton.y + noticeButton.h then
                local flow = require("script.bootstrap.love_flow_adapter")
                flow.loadLocalRoleList()
                ctrl.进程 = 6
                writeProbe("[click] 公告继续 → 进程 3→6")
                return
            end
        end
        if type(ctrl.分区) == "table" then
        -- 兼容路径：某些启动链上旧按钮事件边沿丢失，直接做命中处理兜底
            local region = ctrl.分区

            if _hitLegacyButton(region.回主画面, x, y, 0, 690) then
                ctrl.进程 = 1
                if ctrl.缓冲 and type(ctrl.缓冲.取随机背景) == "function" then
                    pcall(ctrl.缓冲.取随机背景, ctrl.缓冲)
                end
                writeProbe("[click] 分区页返回 hit! → 进程 3→1")
                return
            end

            if _hitLegacyButton(region.进入, x, y, 489, 572) then
                local 大区 = tonumber(region.默认状态 or 1) or 1
                local 分区 = tonumber(region.默认选区 or 3) or 3
                local server = region.服务器数据 and region.服务器数据[大区] and region.服务器数据[大区][分区] or nil
                if server and server.开区 then
                    if type(窗口标题) == "table" then
                        窗口标题.分区 = server.名称 or ""
                    end
                    if type(系统参数) == "table" and type(系统参数.服务器) == "table" then
                        系统参数.服务器.ip = server.ip
                        系统参数.服务器.端口 = server.端口
                    end
                    if 单机模式 and type(客户端) == "table" then
                        客户端.连接结果 = true
                        客户端.使用本地服务 = true
                    end
                    local flow = require("script.bootstrap.love_flow_adapter")
                    flow.loadLocalRoleList()
                    ctrl.进程 = 6
                    writeProbe("[click] 分区页进入 hit! → 进程 3→6 server=" .. tostring(server.名称))
                else
                    if ctrl.提示 and type(ctrl.提示.写入) == "function" then
                        pcall(ctrl.提示.写入, ctrl.提示, "该区正在火热筹划当中！开发时间请关注更新公告！")
                    end
                    writeProbe("[click] 分区页进入 hit but server not open")
                end
                return
            end
        end
    elseif 进程 == 6 and type(ctrl.读取) == "table" then
        local selectRole = ctrl.读取

        -- 返回
        if _hitLegacyButton(selectRole.返回, x, y, 22, 680) then
            ctrl.进程 = 3
            writeProbe("[click] 选角返回 hit! → 进程 6→3")
            return
        end

        -- 进入游戏
        -- 角色头像选择
        if type(selectRole.角色数据) == "table" and type(selectRole.角色信息) == "table" then
            for i = 1, #selectRole.角色数据 do
                local item = selectRole.角色数据[i]
                local headBtn = item and item.选择人物头像 or nil
                if _hitLegacyButton(headBtn, x, y, 730, 95 + (i - 1) * 76) then
                    selectRole.角色选中号码 = i
                    selectRole.角色选中 = i
                    local role = selectRole.角色信息[i]
                    local roleId = role and tonumber(role.id or role.数字id or role.角色ID or role.ID or 0) or 0
                    if roleId > 0 and type(系统参数) == "table" then
                        系统参数.选中玩家id = roleId
                    end
                    writeProbe("[click] 选角头像 hit index=" .. tostring(i) .. " roleId=" .. tostring(roleId))
                    return
                end
            end
        end
    elseif 进程 == 6 and love_game_entry._roleButtons then
        for _, rb in ipairs(love_game_entry._roleButtons) do
            if x >= rb.x and x <= rb.x + rb.w and y >= rb.y and y <= rb.y + rb.h then
                writeProbe("[click] 角色选择 → enterRole " .. tostring(rb.id))
                local flow = require("script.bootstrap.love_flow_adapter")
                flow.enterRole(rb.id)
                return
            end
        end
    elseif 进程 == 4 and not _battleState then
        if _dialogState then
            local closeButton = love_game_entry._dialogCloseButton
            if closeButton and x >= closeButton.x and x <= closeButton.x + closeButton.w and y >= closeButton.y and y <= closeButton.y + closeButton.h then
                _dialogState = nil
                love_game_entry._dialogButtons = nil
                love_game_entry._dialogCloseButton = nil
                return
            end
            local dialogButtons = love_game_entry._dialogButtons
            if dialogButtons then
                for _, dialogButton in ipairs(dialogButtons) do
                    if x >= dialogButton.x and x <= dialogButton.x + dialogButton.w and y >= dialogButton.y and y <= dialogButton.y + dialogButton.h then
                        selectDialogOption(dialogButton.text)
                        return
                    end
                end
            end
            return
        end
        local chatHit = love_game_entry._isProc4ChatHit(ctrl, x, y)
        if chatHit then
            ctrl.隐藏UI = false
            ctrl.恢复UI = false
            ctrl.选中UI = true
            return
        end
        if not chatHit then
            love_game_entry._clearProc4ChatFocus(ctrl)
        end

        local nameOffsetButtons = love_game_entry._playerNameOffsetButtons
        if nameOffsetButtons then
            local minusBtn = nameOffsetButtons.minus
            if minusBtn and x >= minusBtn.x and x <= minusBtn.x + minusBtn.w and y >= minusBtn.y and y <= minusBtn.y + minusBtn.h then
                local currentOffset = tonumber(love_game_entry._playerNameOffsetY) or 12
                love_game_entry._playerNameOffsetY = math.max(-80, currentOffset - 1)
                return
            end
            local plusBtn = nameOffsetButtons.plus
            if plusBtn and x >= plusBtn.x and x <= plusBtn.x + plusBtn.w and y >= plusBtn.y and y <= plusBtn.y + plusBtn.h then
                local currentOffset = tonumber(love_game_entry._playerNameOffsetY) or 12
                love_game_entry._playerNameOffsetY = math.min(60, currentOffset + 1)
                return
            end
        end

        local battleButton = love_game_entry._battleButton
        if battleButton and x >= battleButton.x and x <= battleButton.x + battleButton.w and y >= battleButton.y and y <= battleButton.y + battleButton.h then
            startBattle(ctrl, "mouse")
            return
        end

        if love_game_entry._isProc4UiHit(ctrl, x, y) then
            return
        end

        if love_game_entry._teleportScreenPositions and _mapState and y > 68 and not _isRightClickButton(button) then
            for _, tpPos in pairs(love_game_entry._teleportScreenPositions) do
                local dx = x - tpPos.x
                local dy = y - tpPos.y
                local radius = tonumber(tpPos.radius or 20) or 20
                if dx * dx + dy * dy <= radius * radius then
                    if _requestTeleportByPoint(tpPos.data) then
                        return
                    end
                    if _requestMapMove(_mapState, tpPos.data.x, tpPos.data.y, 180, "行走") then
                        _spawnMapClickEffect(_mapState, tpPos.data.x, tpPos.data.y)
                    end
                    return
                end
            end
        end

        -- M24: NPC 点击检测
        if love_game_entry._npcScreenPositions and _mapState and y > 68 and not _isRightClickButton(button) then
            for _, npcPos in pairs(love_game_entry._npcScreenPositions) do
                local dx = x - npcPos.x
                local dy = y - npcPos.y
                local radius = tonumber(npcPos.radius or 18) or 18
                if dx * dx + dy * dy <= radius * radius then
                    openNPCDialog(npcPos.data, _mapState.mapId)
                    return
                end
            end
        end

        -- 地图点击移动: 将屏幕坐标转换为地图坐标
        if _mapState and type(_mapState) == "table" and y > 68 then
            local sw = love.graphics.getWidth()
            local sh = love.graphics.getHeight()
            local m = _mapState
            local offsetX = math.floor(sw / 2 - m.camX)
            local offsetY = math.floor(sh / 2 - m.camY)
            if offsetX > 0 then offsetX = 0 end
            if offsetY > 0 then offsetY = 0 end
            if offsetX < sw - m.width then offsetX = sw - m.width end
            if offsetY < sh - m.height then offsetY = sh - m.height end
            local mapX = x - offsetX
            local mapY = y - offsetY
            mapX = math.max(0, math.min(mapX, m.width))
            mapY = math.max(0, math.min(mapY, m.height))
            local rightClick = _isRightClickButton(button)
            local moveSpeed = rightClick and 320 or 180
            local moveAction = rightClick and "奔跑" or "行走"
            if _requestMapMove(_mapState, mapX, mapY, moveSpeed, moveAction) then
                _spawnMapClickEffect(_mapState, mapX, mapY)
            end
            if not love_game_entry._moveProbeLogged and _hasMoveTarget(_mapState) then
                love_game_entry._moveProbeLogged = true
                writeProbe("[map] click-move target=(" .. math.floor(mapX) .. "," .. math.floor(mapY) .. ") speed=" .. tostring(moveSpeed)
                    .. " action=" .. tostring(moveAction)
                    .. " path=" .. tostring(type(_mapState.movePath) == "table" and #_mapState.movePath or 0))
            end
        end
    end
end

function love_game_entry.onKeyPressed(key)
    local ctrl = rawget(_G, "tp")
    if not ctrl then
        return
    end
    -- M25: 结算画面关闭
    if _battleSettlement then
        _battleSettlement = nil
        return
    end
    -- M25: 战斗中按键
    if _battleState and _battleState.mode == "real" and not validationMode and useLoveBattleOverlay() then
        if key == "t" then
            _battleState.autoMode = not (_battleState.autoMode ~= false)
            writeProbe("[battle-key] auto toggle=" .. tostring(_battleState.autoMode))
            return
        end
        if key == "escape" then
            -- ESC 逃跑
            local service = getSinglePlayerService()
            if service and type(service.发送数据) == "function" then
                pcall(service.发送数据, service, 5502, {{类型 = "逃跑"}}, 1)
            end
            writeProbe("[battle-key] flee via ESC")
            return
        end
    end
    -- M24: ESC 关闭对话
    if key == "escape" then
        if ctrl and ctrl.窗口 and ctrl.窗口.对话栏 and ctrl.窗口.对话栏.可视 then
            ctrl.窗口.对话栏:打开()
            return
        end
        love.event.quit()
    end
    if key == "f6" and ctrl.进程 == 4 and not _battleState and _useLegacyProc4Flow() then
        startBattle(ctrl, "keyboard")
    end
    -- Sprint 4: F7 切换分层调试面板, 1-5 切换各层
    if key == "f7" and ctrl.进程 == 4 and _useLegacyProc4Flow() then
        _mapLayerState.调试面板 = not _mapLayerState.调试面板
    end
    if _mapLayerState.调试面板 and ctrl.进程 == 4 and _useLegacyProc4Flow() then
        if key == "1" then _mapLayerState.显示地表 = not _mapLayerState.显示地表 end
        if key == "2" then _mapLayerState.显示遮罩 = not _mapLayerState.显示遮罩 end
        if key == "3" then _mapLayerState.显示角色 = not _mapLayerState.显示角色 end
        if key == "4" then _mapLayerState.显示NPC = not _mapLayerState.显示NPC end
        if key == "5" then _mapLayerState.显示HUD = not _mapLayerState.显示HUD end
    end
    -- Tab / M 键打开小地图
    if (key == "tab" or key == "m") and ctrl.进程 == 4 and not _battleState then
        if ctrl.窗口 and ctrl.窗口.小地图 and type(ctrl.窗口.小地图.确保打开) == "function" then
            ctrl.窗口.小地图.__love_runtime_disabled = false
            pcall(ctrl.窗口.小地图.确保打开, ctrl.窗口.小地图, ctrl.当前地图)
        end
    end
end

-- Sprint 4: 导出地图渲染状态
function love_game_entry.getMapRenderState()
    if not _mapState then return nil end
    return {
        mapId = _mapState.mapId,
        sceneFileMapId = _mapState.sceneFileMapId,
        width = _mapState.width,
        height = _mapState.height,
        camX = _mapState.camX,
        camY = _mapState.camY,
        cols = _mapState.cols,
        rows = _mapState.rows,
        layers = _mapLayerState,
        npcCount = _mapState.npcs and #_mapState.npcs or 0,
        teleportCount = _mapState.teleports and #_mapState.teleports or 0,
        maskCount = _mapState.maskCount or 0,
    }
end

-- 小地图自动寻路接口: 接受地图像素坐标, 发起A*寻路并移动
function love_game_entry.requestMinimapMove(targetPixelX, targetPixelY)
    if not _mapState then return false end
    local ok = _requestMapMove(_mapState, targetPixelX, targetPixelY, 320, "奔跑")
    if ok then
        _spawnMapClickEffect(_mapState, targetPixelX, targetPixelY)
    end
    return ok
end

-- 获取当前移动路径 (格式: {{x=px,y=py}, ...})
function love_game_entry.getMovePath()
    if not _mapState or type(_mapState.movePath) ~= "table" then
        return nil
    end
    return _mapState.movePath
end

-- 获取当前移动终点像素坐标
function love_game_entry.getMoveTarget()
    if not _mapState then return nil, nil end
    if type(_mapState.movePath) == "table" and #_mapState.movePath > 0 then
        local last = _mapState.movePath[#_mapState.movePath]
        if type(last) == "table" then
            return tonumber(last.x), tonumber(last.y)
        end
    end
    return nil, nil
end

function love_game_entry.onQuit()
    writeProbe("[love_game_entry] onQuit 触发")
    _mapTransition = nil
    love_game_entry._pendingMapTransfer = nil
    rawset(_G, "_LOVE_TELEPORT_COOLDOWN_UNTIL", 0)
    -- M27: 停止所有音乐
    stopBGM()
    stopBattleBGM()
    if rawget(_G, "单机保存退出位置") then
        pcall(单机保存退出位置)
    end
    if rawget(_G, "引擎关闭开始") then
        pcall(引擎关闭开始)
    end
end

return love_game_entry

