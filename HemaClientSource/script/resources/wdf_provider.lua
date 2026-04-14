-- wdf_provider.lua: 纯 Lua WDF 读取后端
-- 复用 script/resources/WDF.lua

local wdf_provider = {}
wdf_provider.__index = wdf_provider

function wdf_provider.new()
    local self = setmetatable({}, wdf_provider)
    self.packs = {}  -- path -> WDF object
    return self
end

function wdf_provider:attachPack(path, password)
    if not path then return false end

    -- Try to load the WDF module
    local ok, WDF = pcall(require, "script/resources/WDF")
    if not ok then
        ok, WDF = pcall(require, "WDF")
    end
    if not ok then
        return false
    end

    local pack = WDF.new and WDF.new(path) or nil
    if pack then
        self.packs[path] = pack
        return true
    end
    return false
end

function wdf_provider:has(hash)
    for _, pack in pairs(self.packs) do
        if pack.has and pack:has(hash) then
            return true
        end
    end
    return false
end

function wdf_provider:readByHash(hash)
    for _, pack in pairs(self.packs) do
        if pack.readByHash then
            local data = pack:readByHash(hash)
            if data and #data > 0 then
                return data
            end
        end
    end
    return nil
end

function wdf_provider:readOffset(hash)
    for _, pack in pairs(self.packs) do
        if pack.readOffset then
            return pack:readOffset(hash)
        end
    end
    return nil
end

return wdf_provider
