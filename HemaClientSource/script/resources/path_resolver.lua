-- path_resolver.lua: 统一资源路径归一化

local path_resolver = {}

function path_resolver.normalizeSeparators(path)
    if not path then return "" end
    return path:gsub("\\", "/")
end

function path_resolver.isAbsolute(path)
    if not path then return false end
    path = path_resolver.normalizeSeparators(path)
    -- Windows: C:/ or D:/ etc.
    if path:match("^%a:/") then return true end
    -- Unix-style absolute
    if path:sub(1, 1) == "/" then return true end
    return false
end

function path_resolver.join(base, child)
    if not child or child == "" then return base end
    if path_resolver.isAbsolute(child) then return child end
    base = path_resolver.normalizeSeparators(base or ".")
    child = path_resolver.normalizeSeparators(child)
    if base:sub(-1) == "/" then
        return base .. child
    end
    return base .. "/" .. child
end

function path_resolver.exists(path)
    if not path then return false end
    local f = io.open(path, "rb")
    if f then f:close(); return true end
    return false
end

function path_resolver.resolvePath(path, roots)
    if not path then return nil end
    path = path_resolver.normalizeSeparators(path)

    -- If absolute and exists, return directly
    if path_resolver.isAbsolute(path) and path_resolver.exists(path) then
        return path
    end

    -- Try each root
    roots = roots or {"."}
    for _, root in ipairs(roots) do
        local full = path_resolver.join(root, path)
        if path_resolver.exists(full) then
            return full
        end
    end

    return nil
end

return path_resolver
