local map_transfer_runtime = {}

function map_transfer_runtime.new(deps)
    deps = deps or {}
    local runtime = {}

    local function getMapState()
        local getter = deps.getMapState
        return type(getter) == "function" and getter() or nil
    end

    local function setMapState(value)
        local setter = deps.setMapState
        if type(setter) == "function" then
            setter(value)
        end
    end

    local function getMapTransition()
        local getter = deps.getMapTransition
        return type(getter) == "function" and getter() or nil
    end

    local function setMapTransition(value)
        local setter = deps.setMapTransition
        if type(setter) == "function" then
            setter(value)
        end
    end

    local function getMapTeleportAnim()
        local getter = deps.getMapTeleportAnim
        return type(getter) == "function" and getter() or nil
    end

    local function setMapTeleportAnim(value)
        local setter = deps.setMapTeleportAnim
        if type(setter) == "function" then
            setter(value)
        end
    end

    local function normalizeMapId(mapId)
        local fn = deps.normalizeMapId
        if type(fn) == "function" then
            return fn(mapId)
        end
        local value = tonumber(mapId)
        if not value or value <= 0 then
            return 1208
        end
        if math.floor(value) == 1464 then
            return 1208
        end
        return math.floor(value)
    end

    local function currentAccount()
        local fn = deps.currentAccount
        if type(fn) == "function" then
            return fn()
        end
        return "local_player"
    end

    local function persistRoleToRepositories(account, roleId, roleData, mapId, posX, posY)
        local fn = deps.persistRoleToRepositories
        if type(fn) == "function" then
            return fn(account, roleId, roleData, mapId, posX, posY)
        end
        return false
    end

    local function getSinglePlayerService()
        local fn = deps.getSinglePlayerService
        if type(fn) == "function" then
            return fn()
        end
        return nil
    end

    local function log(text)
        local writer = deps.writeProbe
        if type(writer) == "function" then
            writer(text)
        end
    end

    local function entry()
        return deps.love_game_entry or {}
    end

    local function loveRef()
        return deps.love or love
    end

    local turtleNpcName = tostring(deps.turtleNpcName or "大海龟")

    function runtime.normalizeQueuedMapId(mapId)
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

    function runtime.mapTransitionIsActive()
        local transition = getMapTransition()
        return type(transition) == "table" and transition.phase ~= nil and transition.phase ~= "idle"
    end

    function runtime.queueMapTransfer(mapId, x, y)
        local gameEntry = entry()
        if gameEntry._pendingMapTransfer ~= nil or runtime.mapTransitionIsActive() then
            return false
        end
        local newMapId = runtime.normalizeQueuedMapId(mapId)
        if not newMapId then
            return false
        end
        local cfg = gameEntry._teleportTransitionCfg or {}
        local fadeDuration = tonumber(cfg.fadeDuration) or 0.2
        local entryCooldown = tonumber(cfg.teleportEntryCooldown) or 0.35
        local currentMapState = getMapState()
        local currentMapId = type(currentMapState) == "table" and tonumber(currentMapState.mapId) or nil
        local sameMap = currentMapId ~= nil and currentMapId == newMapId
        gameEntry._pendingMapTransfer = {mapId = newMapId, x = x, y = y, sameMap = sameMap}
        local loveObj = loveRef()
        rawset(_G, "_LOVE_TELEPORT_COOLDOWN_UNTIL", (loveObj.timer.getTime() or 0) + entryCooldown)
        setMapTransition({
            phase = sameMap and "teleport_out" or "fade_out",
            timer = 0,
            duration = fadeDuration,
            mapId = newMapId,
            x = x,
            y = y,
            sameMap = sameMap,
        })
        return true
    end

    function runtime.updateMapTransition(dt, ctrl)
        local transition = getMapTransition()
        if type(transition) ~= "table" then
            return
        end
        local phase = transition.phase
        local duration = tonumber(transition.duration) or 0.2
        if duration <= 0 then
            duration = 0.2
        end
        if phase == "fade_out" then
            transition.timer = math.min(duration, (tonumber(transition.timer) or 0) + (tonumber(dt) or 0))
            if transition.timer >= duration then
                transition.timer = duration
                if entry()._pendingMapTransfer ~= nil then
                    runtime.executeMapTransfer(ctrl)
                end
                if getMapTransition() == transition then
                    transition.phase = "wait_load"
                    transition.timer = 0
                end
            end
        elseif phase == "teleport_out" then
            transition.timer = math.min(duration, (tonumber(transition.timer) or 0) + (tonumber(dt) or 0))
            if transition.timer >= duration then
                transition.timer = duration
                if entry()._pendingMapTransfer ~= nil then
                    runtime.executeMapTransfer(ctrl)
                end
                if getMapTransition() == transition then
                    transition.phase = "teleport_in"
                    transition.timer = 0
                end
            end
        elseif phase == "wait_load" then
            local mapState = getMapState()
            if type(mapState) == "table" and transition.mapId ~= nil and tonumber(mapState.mapId) == tonumber(transition.mapId) then
                transition.phase = "fade_in"
                transition.timer = 0
            end
        elseif phase == "fade_in" then
            transition.timer = math.min(duration, (tonumber(transition.timer) or 0) + (tonumber(dt) or 0))
            if transition.timer >= duration then
                setMapTransition(nil)
            end
        elseif phase == "teleport_in" then
            transition.timer = math.min(duration, (tonumber(transition.timer) or 0) + (tonumber(dt) or 0))
            if transition.timer >= duration then
                setMapTransition(nil)
            end
        else
            setMapTransition(nil)
        end
    end

    function runtime.loadMapNPCs(mapId)
        pcall(require, "script/data_center/场景NPC")
        if type(场景取假人表) ~= "function" then
            return {}
        end
        local list = 场景取假人表(mapId, nil, 1) or {}
        local npcs = {}
        for i = 1, #list do
            local d = list[i]
            if d and d.名称 and d.名称 ~= "" then
                local isTurtle = tostring(d.名称 or "") == turtleNpcName
                npcs[#npcs + 1] = {
                    名称 = d.名称,
                    模型 = d.模型 or "",
                    分类 = d.分类 or "普通",
                    x = (tonumber(d.X) or 0) * 20,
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

    function runtime.loadMapTeleports(mapId)
        pcall(require, "script/data_center/teleport_table")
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

    function runtime.loadMapTeleportAnimation()
        local cached = getMapTeleportAnim()
        if type(cached) == "table" then
            return cached
        end
        local spritePath = "wdf/animation/c0001.png"
        local loveObj = loveRef()
        if not loveObj or not loveObj.graphics or not loveObj.filesystem.getInfo(spritePath) then
            return nil
        end
        local ok, anim = pcall(function()
            local image = loveObj.graphics.newImage(spritePath)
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
                        quads[index] = loveObj.graphics.newQuad(col * frameW, row * frameH, frameW, frameH, imageW, imageH)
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
                    loveObj.graphics.draw(self.image, quad, drawX, drawY)
                end
            end
            return spriteAnim
        end)
        if ok and type(anim) == "table" then
            setMapTeleportAnim(anim)
            return anim
        end
        return nil
    end

    function runtime.requestTeleportByPoint(tpPoint)
        if type(tpPoint) ~= "table" then
            return false
        end
        local loveObj = loveRef()
        local now = loveObj.timer.getTime() or 0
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
                if runtime.queueMapTransfer(newMapId, newX, newY) then
                    local cfg = entry()._teleportTransitionCfg or {}
                    rawset(_G, "_LOVE_TELEPORT_COOLDOWN_UNTIL", (loveObj.timer.getTime() or 0) + (tonumber(cfg.teleportEntryCooldown) or 0.35))
                    log("[map] 传送触发: id=" .. tostring(tpPoint.id) .. " -> map=" .. tostring(newMapId))
                    return true
                end
            end
        end
        return false
    end

    function runtime.executeMapTransfer(ctrl)
        local gameEntry = entry()
        local transfer = gameEntry._pendingMapTransfer
        if not transfer then
            return
        end
        gameEntry._pendingMapTransfer = nil

        local newMapId = normalizeMapId(transfer.mapId)
        local newX = transfer.x or 560
        local newY = transfer.y or 1260
        log("[map] 执行传送: " .. tostring(newMapId) .. " (" .. tostring(newX) .. "," .. tostring(newY) .. ")")

        setMapState(nil)
        local mapState = getMapState()
        if mapState ~= nil then
            setMapState(nil)
        end

        rawset(gameEntry, "_tileRenderLogged", false)
        rawset(gameEntry, "_moveProbeLogged", false)
        rawset(gameEntry, "_npcRenderLogged", false)

        if type(ctrl) == "table" and type(ctrl.场景) == "table" and type(ctrl.场景.人物) == "table" then
            pcall(ctrl.场景.人物.停止移动, ctrl.场景.人物)
            ctrl.场景.人物.目标格子 = {}
            ctrl.场景.人物.移动 = false
            ctrl.场景.人物.行走开关 = false
        end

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

        local account = currentAccount()
        local roleId = ctrl.队伍 and ctrl.队伍[1] and ctrl.队伍[1].数字id or 100001
        local roleData = ctrl.队伍 and ctrl.队伍[1]
        if roleData then
            pcall(persistRoleToRepositories, account, roleId, roleData, newMapId, newX, newY)
        end
    end

    function runtime.reset()
        setMapTransition(nil)
        entry()._pendingMapTransfer = nil
        rawset(_G, "_LOVE_TELEPORT_COOLDOWN_UNTIL", 0)
    end

    return runtime
end

return map_transfer_runtime
