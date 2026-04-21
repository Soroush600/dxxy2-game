local storage_runtime = {}

function storage_runtime.new(deps)
    deps = deps or {}
    local runtime = {}
    local repositoryModules = deps.repositoryModules or {
        "script/singleplayer/storage/sqlite_repository",
        "script/singleplayer/storage/text_repository",
    }

    local function log(text)
        local writer = deps.writeProbe
        if type(writer) == "function" then
            writer(text)
        end
    end

    local function cloneTable(source)
        local fn = deps.cloneTable
        if type(fn) == "function" then
            return fn(source)
        end
        return source
    end

    local function normalizeMapId(mapId)
        local fn = deps.normalizeMapId
        if type(fn) == "function" then
            return fn(mapId)
        end
        return tonumber(mapId) or 1208
    end

    local function normalizeCoordinate(value, defaultValue)
        local fn = deps.normalizeCoordinate
        if type(fn) == "function" then
            return fn(value, defaultValue)
        end
        local v = tonumber(value)
        return v and math.floor(v) or defaultValue
    end

    function runtime.currentAccount()
        if type(系统参数) == "table" and tostring(系统参数.账号 or "") ~= "" then
            return tostring(系统参数.账号)
        end
        return "local_player"
    end

    function runtime.ensureIndexed(repo, account, roleId)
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

    function runtime.persistRoleToRepositories(account, roleId, roleData, mapId, posX, posY)
        local savedAny = false
        for _, moduleName in ipairs(repositoryModules) do
            if moduleName:match("text_repository$") and rawget(_G, "lfs") == nil then
                log("[save] repository 跳过: text_repository 缺少 lfs")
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
                            runtime.ensureIndexed(repo, account, roleId)
                        end)
                        if saveOk then
                            savedAny = true
                            log("[save] repository 保存成功: " .. moduleName)
                        else
                            log("[save] repository 保存失败: " .. moduleName .. " => " .. tostring(saveErr))
                        end
                        if type(repo.关闭) == "function" then
                            pcall(function()
                                repo:关闭()
                            end)
                        end
                    end
                else
                    log("[save] repository 模块不可用: " .. moduleName)
                end
            end
        end
        return savedAny
    end

    return runtime
end

return storage_runtime
