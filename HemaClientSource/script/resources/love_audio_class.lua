-- love_audio_class.lua: LOVE2D 音频类兼容实现
-- 兼容 script/resources/fmod_class.lua 接口

local love_audio = {}
love_audio.__index = love_audio

function love_audio:初始化(文件, 类型, 文件指针, 文件大小, 初始位置)
    self._source = nil
    self._volume = 1.0
    self._looping = false
    self._playing = false
    self._paused = false
    self.isok = false
    self.文件 = 文件

    if 文件指针 and 文件大小 and 文件大小 > 0 then
        -- 内存数据 (来自 WDF/FSB)
        local ok, err = pcall(function()
            local ffi = require("ffi")
            local data_str = ffi.string(文件指针, 文件大小)
            local fileData = love.sound.newSoundData(
                love.filesystem.newFileData(data_str, "audio.wav")
            )
            self._source = love.audio.newSource(fileData)
            self.isok = true
        end)
        if not ok then
            -- 尝试 stream 降级
            pcall(function()
                local ffi = require("ffi")
                local data_str = ffi.string(文件指针, 文件大小)
                local fd = love.filesystem.newFileData(data_str, "audio.wav")
                self._source = love.audio.newSource(fd, "static")
                self.isok = true
            end)
        end
    elseif type(文件) == "string" and 文件 ~= "" then
        -- 文件路径
        local ok, err = pcall(function()
            -- 尝试 LOVE filesystem
            local info = love.filesystem.getInfo(文件)
            if info then
                self._source = love.audio.newSource(文件, "static")
                self.isok = true
                return
            end
            -- 尝试绝对路径 (io.open + FileData)
            local f = io.open(文件, "rb")
            if f then
                local data = f:read("*a")
                f:close()
                if data and #data > 0 then
                    local fd = love.filesystem.newFileData(data, 文件)
                    self._source = love.audio.newSource(fd, "static")
                    self.isok = true
                end
            end
        end)
    end
end

function love_audio:播放(循环)
    if not self._source then return self end
    if 循环 ~= nil then
        self._source:setLooping(循环 == true)
    end
    pcall(function() self._source:play() end)
    self._playing = true
    self._paused = false
    return self
end

function love_audio:停止()
    if self._source then
        pcall(function() self._source:stop() end)
    end
    self._playing = false
    self._paused = false
    return self
end

function love_audio:暂停()
    if self._source then
        pcall(function() self._source:pause() end)
    end
    self._paused = true
    return self
end

function love_audio:恢复()
    if self._source and self._paused then
        pcall(function() self._source:play() end)
        self._paused = false
    end
    return self
end

function love_audio:置音量(v)
    self._volume = (v or 100) / 100
    if self._source then
        pcall(function() self._source:setVolume(self._volume) end)
    end
    return self
end

function love_audio:取音量()
    return math.floor(self._volume * 100)
end

function love_audio:置位置(pos)
    if self._source and pos then
        pcall(function()
            local duration = self._source:getDuration("samples")
            if duration > 0 and pos < duration then
                self._source:seek(pos, "samples")
            end
        end)
    end
    return self
end

function love_audio:取位置()
    if self._source then
        local ok, pos = pcall(function() return self._source:tell("samples") end)
        if ok then return pos end
    end
    return 0
end

function love_audio:置模式(m) return self end
function love_audio:取模式() return 0 end
function love_audio:置循环点(a, b) return self end
function love_audio:置循环次数(n)
    if self._source and n then
        self._source:setLooping(n < 0 or n > 1)
    end
    return self
end

function love_audio:是否播放()
    if self._source then
        local ok, r = pcall(function() return self._source:isPlaying() end)
        if ok then return r end
    end
    return false
end
function love_audio:是否播放中() return self:是否播放() end

function love_audio:是否暂停()
    return self._paused
end

function love_audio:销毁()
    self:停止()
    self._source = nil
    self.isok = false
end

function love_audio:打开() return self end

-- Constructor
local function new(...)
    local obj = setmetatable({}, love_audio)
    obj:初始化(...)
    return obj
end

local love_audio_module = setmetatable({}, {
    __call = function(_, ...)
        return new(...)
    end,
})

return love_audio_module
