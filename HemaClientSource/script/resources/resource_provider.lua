-- resource_provider.lua: 统一资源访问接口

local path_resolver = require("script/resources/path_resolver")

local resource_provider = {}
resource_provider.__index = resource_provider

function resource_provider.new(rootDir)
    local self = setmetatable({}, resource_provider)
    self.searchPaths = {}
    self.packs = {}  -- wdf providers
    self.rootDir = rootDir or "."
    return self
end

function resource_provider:addPath(path)
    path = path_resolver.normalizeSeparators(path)
    self.searchPaths[#self.searchPaths + 1] = path
end

function resource_provider:attachPack(path, password)
    -- Delegate to wdf_provider if available
    if self._wdfProvider then
        return self._wdfProvider:attachPack(path, password)
    end
    return false
end

function resource_provider:setWdfProvider(provider)
    self._wdfProvider = provider
end

function resource_provider:exists(path)
    if not path then return false end
    -- Try direct path
    if path_resolver.exists(path) then return true end

    -- Try search paths
    for _, sp in ipairs(self.searchPaths) do
        local full = path_resolver.join(sp, path)
        if path_resolver.exists(full) then return true end
    end

    -- Try root-relative
    local full = path_resolver.join(self.rootDir, path)
    if path_resolver.exists(full) then return true end

    return false
end

function resource_provider:getSize(path)
    local resolved = self:resolveDisk(path)
    if resolved then
        local f = io.open(resolved, "rb")
        if f then
            local size = f:seek("end")
            f:close()
            return size
        end
    end
    return 0
end

function resource_provider:loadBytes(path)
    local resolved = self:resolveDisk(path)
    if resolved then
        local f = io.open(resolved, "rb")
        if f then
            local data = f:read("*a")
            f:close()
            return data
        end
    end
    return nil
end

function resource_provider:resolveDisk(path)
    if not path then return nil end

    -- Direct
    if path_resolver.exists(path) then return path end

    -- Search paths
    for _, sp in ipairs(self.searchPaths) do
        local full = path_resolver.join(sp, path)
        if path_resolver.exists(full) then return full end
    end

    -- Root relative
    local full = path_resolver.join(self.rootDir, path)
    if path_resolver.exists(full) then return full end

    return nil
end

return resource_provider
