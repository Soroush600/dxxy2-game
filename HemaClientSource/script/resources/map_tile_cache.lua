-- map_tile_cache.lua: LOVE2D 地图瓦片缓存
-- 避免 map_class 在 LOVE 模式下频繁创建 tile 纹理对象

local map_tile_cache = {}
map_tile_cache.__index = map_tile_cache

local bs = require("script/resources/backend_selector")
local _textureClass = bs.getTextureClass()

function map_tile_cache.new()
    return setmetatable({
        _tiles = {},       -- key="col_row" → {texture, lastUsed}
        _maxAge = 5.0,     -- 超过此秒数的远端瓦片可回收
        _clock = 0,
    }, map_tile_cache)
end

function map_tile_cache:getTile(key)
    local entry = self._tiles[key]
    if entry then
        entry.lastUsed = self._clock
        return entry.texture
    end
    return nil
end

function map_tile_cache:storeTile(key, texture)
    self._tiles[key] = {
        texture = texture,
        lastUsed = self._clock,
    }
end

function map_tile_cache:tick(dt)
    self._clock = self._clock + (dt or 0)
end

function map_tile_cache:releaseFarTiles(centerCol, centerRow, radius)
    local toRemove = {}
    for key, entry in pairs(self._tiles) do
        local col, row = key:match("^(%d+)_(%d+)$")
        if col and row then
            col, row = tonumber(col), tonumber(row)
            if math.abs(col - centerCol) > radius or math.abs(row - centerRow) > radius then
                if self._clock - entry.lastUsed > self._maxAge then
                    toRemove[#toRemove + 1] = key
                end
            end
        end
    end
    for _, key in ipairs(toRemove) do
        local entry = self._tiles[key]
        if entry and entry.texture and entry.texture.释放 then
            entry.texture:释放()
        end
        self._tiles[key] = nil
    end
end

function map_tile_cache:preloadRange(mapObj, colMin, colMax, rowMin, rowMax, wdfData)
    -- 预载指定范围的瓦片纹理
    for row = rowMin, rowMax do
        for col = colMin, colMax do
            local key = col .. "_" .. row
            if not self._tiles[key] then
                -- 尝试从 map 对象获取纹理数据
                local ok, tex = pcall(function()
                    if mapObj and mapObj.取纹理 then
                        local data = mapObj:取纹理(row * (colMax - colMin + 1) + col)
                        if data then
                            local t = _textureClass()
                            if t.从字节加载 then
                                t:从字节加载(data, key .. ".tile")
                            end
                            return t
                        end
                    end
                    return nil
                end)
                if ok and tex and tex.是否可用 and tex:是否可用() then
                    self:storeTile(key, tex)
                end
            end
        end
    end
end

function map_tile_cache:clear()
    for key, entry in pairs(self._tiles) do
        if entry and entry.texture and entry.texture.释放 then
            entry.texture:释放()
        end
    end
    self._tiles = {}
end

return map_tile_cache
