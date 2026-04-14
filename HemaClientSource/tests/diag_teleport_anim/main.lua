local projectRoot = os.getenv("HEMA_PROJECT_ROOT") or "d:/Code/10/HemaClientSource"
projectRoot = projectRoot:gsub("\\", "/")

package.path = table.concat({
    projectRoot .. "/?.lua",
    projectRoot .. "/?/init.lua",
    projectRoot .. "/script/?.lua",
    projectRoot .. "/script/?/init.lua",
    package.path,
}, ";")

wdf配置 = projectRoot .. "/wdf"

local function class(...)
    local supers = {...}
    local klass = {super = supers}
    local methods = {}

    local function create(instance, current, ...)
        for _, superClass in ipairs(current.super or {}) do
            create(instance, superClass, ...)
        end
        if current.初始化 then
            current.初始化(instance, ...)
        end
    end

    local function super(self, id, name, ...)
        return methods[id][name](self, ...)
    end

    methods[klass] = {运行父函数 = super}
    setmetatable(klass, {
        __newindex = methods[klass],
        __call = function(t, ...)
            local instance = {}
            setmetatable(instance, {__index = methods[klass]})
            create(instance, t, ...)
            return instance
        end
    })

    if #supers > 0 then
        setmetatable(methods[klass], {
            __index = function(_, key)
                for _, superClass in ipairs(supers) do
                    local value = methods[superClass] and methods[superClass][key] or nil
                    if value ~= nil then
                        return value
                    end
                end
            end
        })
    end

    return klass
end

_G.class = class
_G.引擎 = {
    取帧时间 = function()
        return 0.016
    end
}

local outputDir = os.getenv("HEMA_TELEPORT_DIAG_DIR") or (projectRoot .. "/tests/_artifacts/teleport_anim")
local logPath = outputDir .. "/diag.log"

local function ensureDir(path)
    os.execute(string.format('if not exist "%s" mkdir "%s"', path:gsub("/", "\\"), path:gsub("/", "\\")))
end

local function appendLog(text)
    ensureDir(outputDir)
    local file = io.open(logPath, "a")
    if file then
        file:write(tostring(text), "\n")
        file:close()
    end
end

local function saveFrame(anim, frameIndex)
    anim:置当前帧(frameIndex)
    anim:更新纹理()
    local frame = anim.信息组[frameIndex]
    if type(frame) ~= "table" or type(frame[1]) ~= "table" then
        return nil
    end
    local pngPath = string.format("%s/frame_%02d.png", outputDir, frameIndex)
    frame[1]:保存到文件(pngPath)
    return {
        frame = frameIndex,
        width = frame[1]:取宽度(),
        height = frame[1]:取高度(),
        keyX = frame[2] or 0,
        keyY = frame[3] or 0,
        path = pngPath,
    }
end

function love.load()
    appendLog("love.load:start")
    local ok, err = pcall(function()
        love.window.setMode(320, 240, {resizable = false})
        ensureDir(outputDir)
        appendLog("window-ready")

        local loaderFactory = require("script/resources/loader_class")
        appendLog("loader-required")
        local loader = loaderFactory()
        appendLog("loader-created")
        loader:打开()
        appendLog("loader-opened")

        local anim = loader:载入("dhdh.wdf", "网易WDF动画", 0x00000210)
        if type(anim) ~= "table" then
            error("failed to load teleport animation")
        end
        appendLog("anim-loaded")
        if type(anim.置方向) == "function" then
            anim:置方向(0)
        end

        local lines = {
            "frame,width,height,keyX,keyY,path"
        }
        local startFrame = anim:取开始帧() or 0
        local endFrame = math.min((anim:取结束帧() or startFrame), startFrame + 5)
        appendLog(string.format("frame-range:%d-%d", startFrame, endFrame))
        for frameIndex = startFrame, endFrame do
            local meta = saveFrame(anim, frameIndex)
            if meta then
                lines[#lines + 1] = string.format(
                    "%d,%d,%d,%d,%d,%s",
                    meta.frame,
                    meta.width,
                    meta.height,
                    meta.keyX,
                    meta.keyY,
                    meta.path
                )
                appendLog(string.format("saved:%d", frameIndex))
            end
        end

        local metaPath = string.format("%s/meta.txt", outputDir)
        local file = assert(io.open(metaPath, "w"))
        file:write(table.concat(lines, "\n"))
        file:close()
        appendLog("meta-written")
    end)
    if not ok then
        appendLog("error:" .. tostring(err))
    end
    appendLog("love.load:quit")
    love.event.quit()
end
