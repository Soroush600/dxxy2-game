local path_file_astar = {}

local function splitLines(text)
    local lines = {}
    if type(text) ~= "string" then
        return lines
    end
    text = text:gsub("^\239\187\191", "")
    text = text:gsub("\r\n", "\n")
    text = text:gsub("\r", "\n")
    for line in text:gmatch("([^\n]*)\n?") do
        if line == "" and #lines > 0 and #lines[#lines] == 0 then
            break
        end
        lines[#lines + 1] = line
    end
    while #lines > 0 and lines[#lines] == "" do
        table.remove(lines)
    end
    return lines
end

local function extractNumber(line)
    if type(line) ~= "string" then
        return nil
    end
    return tonumber(line:match("(%d+)"))
end

local function readPathText(path)
    if love and love.filesystem and love.filesystem.getInfo(path) then
        local text, size = love.filesystem.read(path)
        if type(text) == "string" and (size or #text) > 0 then
            return text
        end
    end
    local sourceRoot = love and love.filesystem and love.filesystem.getSource() or nil
    local fullPath = sourceRoot and (sourceRoot .. "/" .. path) or path
    local file = io.open(fullPath, "rb")
    if not file then
        return nil
    end
    local text = file:read("*a")
    file:close()
    return text
end

local function parsePathFile(text)
    local lines = splitLines(text)
    if #lines < 8 then
        return nil, "path file too short"
    end
    local gridWidth = extractNumber(lines[5])
    local gridHeight = extractNumber(lines[6])
    if not gridWidth or not gridHeight or gridWidth <= 0 or gridHeight <= 0 then
        return nil, "invalid path grid size"
    end
    local grid = {}
    for rowIndex = 1, gridHeight do
        local row = lines[7 + rowIndex]
        if type(row) ~= "string" or #row < gridWidth then
            return nil, "invalid path grid row"
        end
        grid[rowIndex] = row:sub(1, gridWidth)
    end
    return {
        gridWidth = gridWidth,
        gridHeight = gridHeight,
        grid = grid,
    }
end

local function createPathfinder(parsed)
    local grid = parsed.grid
    local gridWidth = parsed.gridWidth
    local gridHeight = parsed.gridHeight

    local pathfinder = {
        mode = "path_file",
        gridWidth = gridWidth,
        gridHeight = gridHeight,
    }

    function pathfinder:检查点(gridX, gridY)
        local x = math.floor(tonumber(gridX) or 0)
        local y = math.floor(tonumber(gridY) or 0)
        if x < 1 or y < 1 or x > self.gridWidth or y > self.gridHeight then
            return false
        end
        local row = grid[y]
        return row ~= nil and row:byte(x) == 48
    end

    function pathfinder:取最近点(gridX, gridY, maxRadius)
        local baseX = math.floor(tonumber(gridX) or 0)
        local baseY = math.floor(tonumber(gridY) or 0)
        if self:检查点(baseX, baseY) then
            return {x = baseX, y = baseY, distance = 0}
        end
        local radiusLimit = math.max(1, math.floor(tonumber(maxRadius) or 24))
        local bestNode = nil
        local bestDistance = math.huge
        for radius = 1, radiusLimit do
            for offsetY = -radius, radius do
                for offsetX = -radius, radius do
                    if math.abs(offsetX) == radius or math.abs(offsetY) == radius then
                        local candidateX = baseX + offsetX
                        local candidateY = baseY + offsetY
                        if self:检查点(candidateX, candidateY) then
                            local distance = math.abs(offsetX) + math.abs(offsetY)
                            if distance < bestDistance then
                                bestDistance = distance
                                bestNode = {x = candidateX, y = candidateY, distance = distance}
                            end
                        end
                    end
                end
            end
            if bestNode ~= nil then
                return bestNode
            end
        end
        return nil
    end

    function pathfinder:取路径(startX, startY, goalX, goalY)
        startX = math.floor(tonumber(startX) or 0)
        startY = math.floor(tonumber(startY) or 0)
        goalX = math.floor(tonumber(goalX) or 0)
        goalY = math.floor(tonumber(goalY) or 0)
        if not self:检查点(startX, startY) or not self:检查点(goalX, goalY) then
            return {}
        end
        if startX == goalX and startY == goalY then
            return {{x = startX, y = startY}}
        end

        local function nodeKey(gridX, gridY)
            return tostring(gridX) .. "," .. tostring(gridY)
        end

        local function heuristic(gridX, gridY)
            return math.max(math.abs(goalX - gridX), math.abs(goalY - gridY)) * 10
        end

        local neighbors = {
            {x = -1, y = 0, cost = 10},
            {x = 1, y = 0, cost = 10},
            {x = 0, y = -1, cost = 10},
            {x = 0, y = 1, cost = 10},
            {x = -1, y = -1, cost = 14},
            {x = 1, y = -1, cost = 14},
            {x = -1, y = 1, cost = 14},
            {x = 1, y = 1, cost = 14},
        }

        local openList = {{x = startX, y = startY, g = 0, h = heuristic(startX, startY)}}
        local openLookup = {[nodeKey(startX, startY)] = openList[1]}
        local bestCost = {[nodeKey(startX, startY)] = 0}
        local cameFrom = {}
        local closed = {}

        while #openList > 0 do
            local currentIndex = 1
            local current = openList[1]
            local currentScore = current.g + current.h
            for index = 2, #openList do
                local candidate = openList[index]
                local candidateScore = candidate.g + candidate.h
                if candidateScore < currentScore or (candidateScore == currentScore and candidate.h < current.h) then
                    currentIndex = index
                    current = candidate
                    currentScore = candidateScore
                end
            end

            table.remove(openList, currentIndex)
            openLookup[nodeKey(current.x, current.y)] = nil
            local currentKey = nodeKey(current.x, current.y)
            if current.x == goalX and current.y == goalY then
                local reversed = {{x = current.x, y = current.y}}
                local traceKey = currentKey
                while cameFrom[traceKey] do
                    local previous = cameFrom[traceKey]
                    reversed[#reversed + 1] = {x = previous.x, y = previous.y}
                    traceKey = nodeKey(previous.x, previous.y)
                end
                local path = {}
                for index = #reversed, 1, -1 do
                    path[#path + 1] = reversed[index]
                end
                return path
            end
            closed[currentKey] = true

            for index = 1, #neighbors do
                local neighbor = neighbors[index]
                local nextX = current.x + neighbor.x
                local nextY = current.y + neighbor.y
                local nextKey = nodeKey(nextX, nextY)
                if not closed[nextKey] and self:检查点(nextX, nextY) then
                    if neighbor.x ~= 0 and neighbor.y ~= 0 then
                        if not self:检查点(current.x + neighbor.x, current.y) or not self:检查点(current.x, current.y + neighbor.y) then
                            goto continue_neighbor
                        end
                    end
                    local tentativeCost = current.g + neighbor.cost
                    local previousCost = bestCost[nextKey]
                    if previousCost == nil or tentativeCost < previousCost then
                        bestCost[nextKey] = tentativeCost
                        cameFrom[nextKey] = {x = current.x, y = current.y}
                        local queued = openLookup[nextKey]
                        if queued then
                            queued.g = tentativeCost
                            queued.h = heuristic(nextX, nextY)
                        else
                            local node = {x = nextX, y = nextY, g = tentativeCost, h = heuristic(nextX, nextY)}
                            openList[#openList + 1] = node
                            openLookup[nextKey] = node
                        end
                    end
                end
                ::continue_neighbor::
            end
        end

        return {}
    end

    return pathfinder
end

function path_file_astar.load(sceneMapId)
    local mapId = math.floor(tonumber(sceneMapId) or 0)
    if mapId <= 0 then
        return nil, "invalid scene map id"
    end
    local relativePath = "wdf/scene/path/" .. tostring(mapId) .. ".path"
    local text = readPathText(relativePath)
    if type(text) ~= "string" or text == "" then
        return nil, "path file missing"
    end
    local parsed, parseError = parsePathFile(text)
    if not parsed then
        return nil, parseError
    end
    return createPathfinder(parsed)
end

return path_file_astar