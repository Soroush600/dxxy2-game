local utils = {}
local utf8lib = utf8 or require("utf8")

function utils.cloneValue(source, lookup)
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
        copy[utils.cloneValue(key, lookup)] = utils.cloneValue(value, lookup)
    end
    return setmetatable(copy, getmetatable(source))
end

function utils.cloneTable(source)
    if type(source) ~= "table" then
        return source
    end
    local copy = {}
    for key, value in pairs(source) do
        copy[key] = utils.cloneTable(value)
    end
    return copy
end

function utils.normalizeMapId(mapId)
    local value = tonumber(mapId)
    if not value or value <= 0 then
        return 1208
    end
    if math.floor(value) == 1464 then
        return 1208
    end
    return math.floor(value)
end

function utils.normalizeCoordinate(value, defaultValue)
    local numberValue = tonumber(value)
    if not numberValue then
        return defaultValue
    end
    return math.floor(numberValue)
end

function utils.sanitizeUtf8(text)
    local s = tostring(text or "")
    if s == "" then
        return ""
    end
    local enc = package.loaded["script/runtime/text_encoding"] or require("script/runtime/text_encoding")
    if enc and type(enc.toUtf8) == "function" then
        return enc.toUtf8(s)
    end
    return s
end

function utils.wrapUtf8ByCount(text, maxCount)
    text = utils.sanitizeUtf8(text)
    local lines = {}
    local current = {}
    local count = 0
    for char in tostring(text or ""):gmatch(utf8lib.charpattern) do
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

function utils.randomRange(minValue, maxValue)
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

return utils
