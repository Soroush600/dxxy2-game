-- love_flow_adapter.lua: LOVE 单机流程适配器
-- 职责: 替代网络链, 用本地数据驱动正式启动流程
-- 提供客户端 stub, 本地角色列表, 角色进入逻辑

local love_flow_adapter = {}

local repositoryModules = {
    "script/singleplayer/storage/sqlite_repository",
    "script/singleplayer/storage/text_repository",
}

local localService = nil
local withRepository
local 角色召唤默认 = require("script/singleplayer/role_summon_defaults")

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
    return math.floor(value)
end

local function normalizeCoordinate(value, defaultValue)
    local numberValue = tonumber(value)
    if not numberValue then
        return defaultValue
    end
    return math.floor(numberValue)
end

local function currentAccount()
    if type(系统参数) == "table" and tostring(系统参数.账号 or "") ~= "" then
        return tostring(系统参数.账号)
    end
    return "local_player"
end

local function getLocalService()
    if localService ~= nil then
        return localService
    end
    localService = require("script/singleplayer/service_entry")()
    local ip = type(系统参数) == "table" and type(系统参数.服务器) == "table" and 系统参数.服务器.ip or "127.0.0.1"
    local port = type(系统参数) == "table" and type(系统参数.服务器) == "table" and 系统参数.服务器.端口 or "8088"
    pcall(function()
        localService:连接(ip, port)
    end)
    rawset(_G, "单机服务", localService)
    return localService
end

local function syncLocalServiceRole(roleData, account)
    local service = getLocalService()
    if type(service) ~= "table" or type(service.状态) ~= "table" then
        return nil
    end
    if type(service.状态.设置账号) == "function" then
        service.状态:设置账号(account)
    end
    if type(service.状态.设置角色) == "function" then
        service.状态:设置角色(cloneTable(roleData))
    end
    return service
end

local function saveFilePath(account, roleId)
    return string.format("saves/%s/%s/role.txt", tostring(account), tostring(roleId))
end

local function readRoleFromLoveSave(account, roleId)
    if not love or not love.filesystem then
        return nil
    end
    local path = saveFilePath(account, roleId)
    if not love.filesystem.getInfo(path) then
        return nil
    end
    local content, size = love.filesystem.read(path)
    if not content or size == 0 then
        return nil
    end
    local roleData = table.loadstring(content)
    if type(roleData) ~= "table" then
        return nil
    end
    local numericRoleId = tonumber(roleData.数字id or roleData.id or roleId) or tonumber(roleId) or 0
    roleData.数字id = numericRoleId
    roleData.id = numericRoleId
    roleData.角色ID = numericRoleId
    return roleData
end

local function detectRoleSource(account, roleId)
    if readRoleFromLoveSave(account, roleId) then
        return "love_save"
    end
    local repositoryRole = withRepository(function(repo)
        if type(repo.读取角色) ~= "function" then
            return nil
        end
        local role = repo:读取角色(account, roleId)
        if type(role) == "table" then
            return true
        end
        return nil
    end)
    if repositoryRole then
        return "repository"
    end
    return "default"
end

function withRepository(callback)
    for _, moduleName in ipairs(repositoryModules) do
        local ok, repoFactory = pcall(require, moduleName)
        if ok and repoFactory then
            local repoOk, repo = pcall(repoFactory)
            if repoOk and repo then
                local keepGoing, result = pcall(callback, repo, moduleName)
                if type(repo.关闭) == "function" then
                    pcall(function()
                        repo:关闭()
                    end)
                end
                if keepGoing and result ~= nil then
                    return result, moduleName
                end
            end
        end
    end
    return nil, nil
end

local function listStoredRoles(account)
    local roleList = withRepository(function(repo)
        if type(repo.取角色列表) ~= "function" then
            return nil
        end
        local roles = repo:取角色列表(account)
        if type(roles) == "table" and #roles > 0 then
            return roles
        end
        return nil
    end)
    return roleList
end

local function readStoredRole(account, roleId)
    -- M26: love.filesystem 优先 (最可靠路径)
    local loveSaveRole = readRoleFromLoveSave(account, roleId)
    if type(loveSaveRole) == "table" then
        return loveSaveRole
    end
    -- 回退到 repository (SQLite/Text)
    local roleData = withRepository(function(repo)
        if type(repo.读取角色) ~= "function" then
            return nil
        end
        local role = repo:读取角色(account, roleId)
        if type(role) == "table" then
            return role
        end
        return nil
    end)
    if type(roleData) == "table" then
        return roleData
    end
    return nil
end

local function saveStoredRole(account, roleData)
    if type(roleData) ~= "table" then
        return false
    end
    local saved = withRepository(function(repo)
        if type(repo.保存角色) ~= "function" then
            return nil
        end
        repo:保存角色(account, roleData)
        return true
    end)
    return saved == true
end

local cachedRoles = nil

local function writeProbe(text)
    local logLine = os.date("[%Y-%m-%d %H:%M:%S] ") .. tostring(text) .. "\r\n"
    pcall(function()
        love.filesystem.append("codex_love_probe.txt", logLine)
    end)
end

--------------------------------------------------------------------
-- 默认测试角色数据 (首轮用内存数据, 后续可切 sqlite)
--------------------------------------------------------------------
local defaultRoles = {
    {
        id = 100001,
        数字id = 100001,
        角色ID = 100001,
        名称 = "测试玩家",
        等级 = 120,
        转生 = 3,
        造型 = "逍遥生",
        模型 = "逍遥生",
        性别 = 1,
        门派 = "大唐官府",
    },
    {
        id = 100002,
        数字id = 100002,
        角色ID = 100002,
        名称 = "女儿国主",
        等级 = 100,
        转生 = 2,
        造型 = "玄剑娥",
        模型 = "玄剑娥",
        性别 = 2,
        门派 = "女儿村",
    },
}

local function getRoleList(account)
    account = account or currentAccount()
    local storedRoles = listStoredRoles(account)
    if type(storedRoles) == "table" and #storedRoles > 0 then
        cachedRoles = storedRoles
        return storedRoles, "repository"
    end
    local roleList = cloneTable(defaultRoles)
    local usedLoveSave = false
    for index, role in ipairs(roleList) do
        local savedRole = readRoleFromLoveSave(account, role.id or role.数字id)
        if type(savedRole) == "table" then
            usedLoveSave = true
            for key, value in pairs(savedRole) do
                roleList[index][key] = cloneTable(value)
            end
            roleList[index].名称 = roleList[index].名称 or role.名称
            roleList[index].等级 = roleList[index].等级 or role.等级
            roleList[index].门派 = roleList[index].门派 or role.门派
            roleList[index].造型 = roleList[index].造型 or role.造型
            roleList[index].模型 = roleList[index].模型 or role.模型
        end
    end
    cachedRoles = roleList
    return cachedRoles, usedLoveSave and "love_save" or "default"
end

local function findRole(roleId)
    local roleList = cachedRoles or defaultRoles
    local targetId = tonumber(roleId)
    for _, role in ipairs(roleList) do
        if tonumber(role.id or role.数字id or role.角色ID) == targetId then
            return cloneTable(role)
        end
    end
    return cloneTable(roleList[1])
end

local function applyBattleRoleDefaults(roleData, account, roleId, mapId, posX, posY)
    roleData.数字id = tonumber(roleData.数字id or roleData.id or roleId) or tonumber(roleId) or 100001
    roleData.id = roleData.数字id
    roleData.角色ID = roleData.数字id
    roleData.名称 = roleData.名称 or "测试玩家"
    roleData.等级 = tonumber(roleData.等级 or 120) or 120
    roleData.转生 = tonumber(roleData.转生 or 0) or 0
    roleData.模型 = roleData.模型 or roleData.造型 or "逍遥生"
    roleData.造型 = roleData.造型 or roleData.模型
    roleData.性别 = tonumber(roleData.性别 or 1) or 1
    roleData.门派 = roleData.门派 or "大唐官府"
    roleData.账号 = roleData.账号 or account
    roleData.地图数据 = type(roleData.地图数据) == "table" and roleData.地图数据 or {编号 = mapId, x = posX, y = posY}
    roleData.角色坐标 = type(roleData.角色坐标) == "table" and roleData.角色坐标 or {x = posX, y = posY}
    roleData.气血 = tonumber(roleData.气血 or roleData.最大气血 or 520) or 520
    roleData.最大气血 = tonumber(roleData.最大气血 or roleData.气血 or 520) or 520
    roleData.魔法 = tonumber(roleData.魔法 or roleData.最大魔法 or 320) or 320
    roleData.最大魔法 = tonumber(roleData.最大魔法 or roleData.魔法 or 320) or 320
    roleData.当前经验 = tonumber(roleData.当前经验 or roleData.经验 or 0) or 0
    roleData.最大经验 = tonumber(roleData.最大经验 or 80) or 80
    if roleData.最大经验 <= 0 then
        roleData.最大经验 = 80
    end
    if roleData.当前经验 < 0 then
        roleData.当前经验 = 0
    elseif roleData.当前经验 > roleData.最大经验 then
        roleData.当前经验 = roleData.最大经验
    end
    roleData.愤怒 = tonumber(roleData.愤怒 or 0) or 0
    roleData.活力 = tonumber(roleData.活力 or 100) or 100
    roleData.体力 = tonumber(roleData.体力 or 100) or 100
    roleData.伤害 = tonumber(roleData.伤害 or 180) or 180
    roleData.防御 = tonumber(roleData.防御 or 120) or 120
    roleData.速度 = tonumber(roleData.速度 or 90) or 90
    roleData.灵力 = tonumber(roleData.灵力 or 80) or 80
    roleData.命中 = tonumber(roleData.命中 or 95) or 95
    roleData.躲避 = tonumber(roleData.躲避 or 40) or 40
    roleData.武器数据 = type(roleData.武器数据) == "table" and roleData.武器数据 or {类型 = 1, 级别限制 = 0, 光效 = 0}
    roleData.装备 = type(roleData.装备) == "table" and roleData.装备 or {}
    roleData.技能 = type(roleData.技能) == "table" and roleData.技能 or {}
    roleData.法术 = type(roleData.法术) == "table" and roleData.法术 or {}
    roleData.宝宝列表 = type(roleData.宝宝列表) == "table" and roleData.宝宝列表 or {}
    roleData.召唤兽 = type(roleData.召唤兽) == "table" and roleData.召唤兽 or roleData.宝宝列表
    return roleData
end

--------------------------------------------------------------------
-- 客户端 Stub
--------------------------------------------------------------------
local clientStub = {}

function clientStub:连接处理(ip, port)
    writeProbe("[flow_adapter] 客户端:连接处理 " .. tostring(ip) .. ":" .. tostring(port) .. " (本地单机)")
    self.连接结果 = true
    self.使用本地服务 = true
    local service = getLocalService()
    if type(service) == "table" and type(service.连接) == "function" then
        pcall(function()
            service:连接(ip, port)
        end)
    end
end

function clientStub:发送数据(opcode, payload)
    writeProbe("[flow_adapter] 客户端:发送数据 opcode=" .. tostring(opcode) .. " payload=" .. tostring(payload))
    local ctrl = rawget(_G, "tp")
    if not ctrl then
        writeProbe("[flow_adapter] tp 不存在, 忽略 opcode=" .. tostring(opcode))
        return
    end

    if opcode == 1 then
        -- 模拟登录成功 → 进入选角
        love_flow_adapter.loadLocalRoleList()
        ctrl.进程 = 6
        writeProbe("[flow_adapter] 登录成功, 进程→6 (选角)")

    elseif opcode == 2 then
        -- 请求创建角色 → 进入创建角色界面
        ctrl.进程 = 8
        writeProbe("[flow_adapter] 请求创建角色, 进程→8")

    elseif opcode == 3 then
        -- 本地创建角色 (首轮简单处理)
        writeProbe("[flow_adapter] 创建角色 (首轮stub)")

    elseif opcode == 4 then
        -- 进入游戏
        local roleId = tonumber(payload)
        writeProbe("[flow_adapter] 进入游戏 roleId=" .. tostring(roleId))
        love_flow_adapter.enterRole(roleId)
    else
        local service = getLocalService()
        if type(service) == "table" and type(service.发送数据) == "function" then
            return service:发送数据(opcode, payload, 1)
        end
    end
end

clientStub.连接结果 = true
clientStub.使用本地服务 = true

--------------------------------------------------------------------
-- 公开方法
--------------------------------------------------------------------

function love_flow_adapter.setupSinglePlayerGlobals()
    writeProbe("[flow_adapter] setupSinglePlayerGlobals")
    rawset(_G, "单机模式", true)
    rawset(_G, "当前状态", true)
    rawset(_G, "客户端", clientStub)
    rawset(_G, "快捷进入", false)
    getLocalService()

    if rawget(_G, "发送数据") == nil then
        rawset(_G, "发送数据", function(id, 内容)
            if 客户端 and type(客户端.发送数据) == "function" then
                return 客户端:发送数据(id, 内容, 1)
            end
            return nil
        end)
    end

    -- 系统参数 (global_config_2 应该已经创建)
    if type(系统参数) == "table" then
        系统参数.账号 = "local_player"
        系统参数.选中玩家id = 0
        if not 系统参数.服务器 then
            系统参数.服务器 = {名称 = "本地测试", ip = "127.0.0.1", 端口 = "8088"}
        end
    end
end

function love_flow_adapter.createClientStub()
    return clientStub
end

function love_flow_adapter.loadLocalRoleList()
    writeProbe("[flow_adapter] loadLocalRoleList")
    local ctrl = rawget(_G, "tp")
    if not ctrl then return nil end

    local account = currentAccount()
    local roleList, source = getRoleList(account)
    local service = getLocalService()
    if type(service) == "table" and type(service.状态) == "table" and type(service.状态.设置账号) == "function" then
        service.状态:设置账号(account)
    end

    -- 注入角色到选角界面
    if ctrl.读取 and type(ctrl.读取.添加角色信息) == "function" then
        ctrl.读取:添加角色信息(roleList)
    else
        writeProbe("[flow_adapter] 读取模块不存在或没有添加角色信息方法")
    end

    love_flow_adapter.defaultRoles = roleList
    writeProbe("[flow_adapter] 角色列表已注入, count=" .. #roleList .. " source=" .. tostring(source))
    return roleList
end

function love_flow_adapter.enterRole(roleId)
    writeProbe("[flow_adapter] enterRole " .. tostring(roleId))
    local ctrl = rawget(_G, "tp")
    if not ctrl then return end

    roleId = roleId or 100001
    local account = currentAccount()

    -- 设置系统参数
    if type(系统参数) == "table" then
        系统参数.选中玩家id = roleId
    end

    local roleData = readStoredRole(account, roleId) or findRole(roleId) or cloneTable(defaultRoles[1])
    local roleMap = type(roleData.地图数据) == "table" and roleData.地图数据 or {}
    local mapId = normalizeMapId(roleMap.编号 or ctrl.当前地图)
    local posX = normalizeCoordinate(roleMap.x, 560)
    local posY = normalizeCoordinate(roleMap.y, 1260)
    roleData = applyBattleRoleDefaults(roleData, account, roleId, mapId, posX, posY)
    if type(角色召唤默认) == "table" and type(角色召唤默认.补齐默认测试召唤兽) == "function" then
        local beforeCount = #roleData.宝宝列表
        角色召唤默认.补齐默认测试召唤兽(roleData, account .. ":" .. tostring(roleId))
        if #roleData.宝宝列表 > beforeCount then
            saveStoredRole(account, roleData)
        end
    end
    syncLocalServiceRole(roleData, account)

    -- 设置队伍信息 (退出保存时需要)
    ctrl.队伍 = ctrl.队伍 or {}
    ctrl.队伍[1] = {
        数字id = roleData.数字id,
        id = roleData.id,
        角色ID = roleData.角色ID,
        名称 = roleData.名称,
        等级 = roleData.等级,
        模型 = roleData.模型,
        造型 = roleData.造型,
        性别 = roleData.性别,
        门派 = roleData.门派,
        账号 = roleData.账号,
        地图数据 = { 编号 = mapId, x = posX, y = posY },
        角色坐标 = { x = posX, y = posY },
        气血 = roleData.气血,
        最大气血 = roleData.最大气血,
        魔法 = roleData.魔法,
        最大魔法 = roleData.最大魔法,
        转生 = roleData.转生,
        武器数据 = cloneTable(roleData.武器数据),
        宝宝列表 = cloneTable(roleData.宝宝列表),
        技能 = cloneTable(roleData.技能),
    }

    for key, value in pairs(roleData) do
        if ctrl.队伍[1][key] == nil then
            ctrl.队伍[1][key] = cloneTable(value)
        end
    end

    -- 设置当前地图 (默认 1208 — wdf/scene/1208.map 可用)
    ctrl.当前地图 = mapId
    love_flow_adapter.saveLastSelectedRole(roleId)

    -- 进入主场景 (进程 4 是真正游戏场景)
    ctrl.进程 = 4
    writeProbe("[flow_adapter] 进程→4 (主场景) map=" .. tostring(mapId)
        .. " pos=" .. tostring(posX) .. "," .. tostring(posY)
        .. " source=" .. detectRoleSource(account, roleId))

    return ctrl.队伍[1]
end

function love_flow_adapter.saveLastSelectedRole(roleId)
    if rawget(_G, "f函数") and f函数.写配置 then
        local path = (程序目录 or "./") .. "配置.ini"
        local account = currentAccount()
        f函数.写配置(path, "账号信息", "最后选中角色", tostring(roleId or 0))
        f函数.写配置(path, "账号信息", "最后选中角色_" .. account, tostring(roleId or 0))
        f函数.写配置(path, "账号信息", "账号", account)
        f函数.写配置(path, "账号信息", "最后", account)
    end
    -- M26: 同时通过 love.filesystem 持久化选角记录
    pcall(function()
        local account = currentAccount()
        local saveDir = "saves/" .. account
        love.filesystem.createDirectory(saveDir)
        love.filesystem.write(saveDir .. "/last_role.txt", tostring(roleId or 0))
    end)
end

love_flow_adapter.defaultRoles = defaultRoles
love_flow_adapter.getLocalService = getLocalService

return love_flow_adapter
