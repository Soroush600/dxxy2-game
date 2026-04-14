-- m4_scene.lua: M4 验证场景
-- 测试: 富文本、粒子系统、包围盒、backend_selector扩展、根文件LOVE重定向
local m4_scene = {}

local results = {}
local allDone = false
local probeFile = "m4_probe.txt"
local startTime = 0

local function log(msg)
    results[#results + 1] = msg
    love.filesystem.append(probeFile, msg .. "\r\n")
end

local function test(name, cond)
    local status = cond and "PASS" or "FAIL"
    log("[" .. status .. "] " .. name)
    return cond
end

function m4_scene.load()
    love.filesystem.write(probeFile, "=== M4 Test Start ===\r\n")
    startTime = love.timer.getTime()
    local ok_count = 0
    local total = 0

    -- T1: backend_selector has getParticleClass
    total = total + 1
    local bs = require("script/resources/backend_selector")
    if test("T1 backend_selector.getParticleClass exists", type(bs.getParticleClass) == "function") then ok_count = ok_count + 1 end

    -- T2: backend_selector has getBoundingBoxClass
    total = total + 1
    if test("T2 backend_selector.getBoundingBoxClass exists", type(bs.getBoundingBoxClass) == "function") then ok_count = ok_count + 1 end

    -- T3: getParticleClass returns love_particle_class
    total = total + 1
    local ParticleCls = bs.getParticleClass()
    local particle = ParticleCls()
    if test("T3 love_particle_class instantiation", particle ~= nil and type(particle.更新) == "function") then ok_count = ok_count + 1 end

    -- T4: particle 置指针 + 启动/停止/更新
    total = total + 1
    particle:置指针(nil)
    particle:启动()
    particle:更新(0.016)
    particle:停止()
    if test("T4 particle lifecycle (置指针/启动/更新/停止)", particle.isok == true) then ok_count = ok_count + 1 end

    -- T5: particle 坐标/缩放
    total = total + 1
    particle:置坐标(100, 200)
    particle:置缩放(2.0)
    if test("T5 particle 置坐标/置缩放", particle._x == 100 and particle._y == 200 and particle._scale == 2.0) then ok_count = ok_count + 1 end

    -- T6: getBoundingBoxClass returns love_bounding_box
    total = total + 1
    local BBCls = bs.getBoundingBoxClass()
    local bb = BBCls(10, 20, 100, 50)
    if test("T6 love_bounding_box instantiation", bb ~= nil and bb._x == 10 and bb._y == 20) then ok_count = ok_count + 1 end

    -- T7: bounding box collision detection
    total = total + 1
    local hit = bb:是否碰撞(50, 40)
    local miss = bb:是否碰撞(200, 200)
    if test("T7 bounding_box collision (hit/miss)", hit == true and miss == false) then ok_count = ok_count + 1 end

    -- T8: bounding box 取宽高
    total = total + 1
    local w, h = bb:取宽高()
    if test("T8 bounding_box 取宽高", w == 100 and h == 50) then ok_count = ok_count + 1 end

    -- T9: root gge_bounding_box.lua redirects to love_bounding_box
    total = total + 1
    local bb2 = require("gge_bounding_box")(5, 5, 10, 10)
    if test("T9 gge_bounding_box root redirect", bb2 ~= nil and bb2._w == 10) then ok_count = ok_count + 1 end

    -- T10: root gge_bounding_box_2.lua redirects
    total = total + 1
    local bb3 = require("gge_bounding_box_2")(0, 0, 20, 20)
    if test("T10 gge_bounding_box_2 root redirect", bb3 ~= nil and bb3._w == 20) then ok_count = ok_count + 1 end

    -- T11: root gge_text_class.lua redirects to love_text_class
    total = total + 1
    local TextCls = require("gge_text_class")
    local txt = TextCls()
    if test("T11 gge_text_class root redirect", txt ~= nil and type(txt.显示) == "function") then ok_count = ok_count + 1 end

    -- T12: root gge_particle_class.lua redirects to love_particle_class
    total = total + 1
    local PCls2 = require("gge_particle_class")
    local p2 = PCls2()
    if test("T12 gge_particle_class root redirect", p2 ~= nil and type(p2.更新) == "function") then ok_count = ok_count + 1 end

    -- T13: love_sprite_class 置区域/置颜色 chaining (returns self)
    total = total + 1
    local SpriteCls = bs.getSpriteClass()
    local spr = SpriteCls()
    local chainResult = spr:置区域(0, 0, 50, 50)
    local chainResult2 = chainResult and chainResult:置颜色(0xFFFF0000)
    if test("T13 sprite 置区域/置颜色 chaining", chainResult == spr and chainResult2 == spr) then ok_count = ok_count + 1 end

    -- T14: rich_text_class instantiation in LOVE mode
    total = total + 1
    local rtOk, rtErr = pcall(function()
        local rt = require("script/system_special/rich_text_class")(400, 200)
        rt:添加元素("P", 0xFFFF1493)
        rt:添加文本("Hello #P/测试文本#")
    end)
    if not rtOk then log("  T14 error: " .. tostring(rtErr)) end
    if test("T14 rich_text_class LOVE instantiation + 添加文本", rtOk) then ok_count = ok_count + 1 end

    -- T15: engine.画线 works
    total = total + 1
    local lineOk = pcall(function()
        local engine = require("engine")
        engine.画线(0, 0, 100, 100, 0xFFFFFF)
    end)
    if test("T15 engine.画线 function", lineOk) then ok_count = ok_count + 1 end

    -- T16: FPS check (deferred - checked in draw after a few frames)
    total = total + 1
    log("[WAIT] T16 FPS >= 30 (checking after warmup)")

    log(string.format("\n=== M4 Result: %d/%d PASS (T16 deferred) ===", ok_count, total - 1))
    m4_scene._ok_count = ok_count
    m4_scene._total = total
    m4_scene._fpsChecked = false
    allDone = true
end

local _frameCount = 0
function m4_scene.update(dt)
    _frameCount = _frameCount + 1
end

function m4_scene.draw()
    -- Deferred FPS check after warmup
    if allDone and not m4_scene._fpsChecked and _frameCount > 90 then
        m4_scene._fpsChecked = true
        local fps = love.timer.getFPS()
        if test("T16 FPS >= 30 (actual: " .. fps .. ")", fps >= 30) then
            m4_scene._ok_count = m4_scene._ok_count + 1
        end
        -- Update final count
        results[#results] = nil -- remove deferred placeholder
        log(string.format("\n=== M4 Final: %d/%d PASS ===", m4_scene._ok_count, m4_scene._total))
    end

    love.graphics.setColor(0.1, 0.1, 0.15, 1)
    love.graphics.rectangle("fill", 0, 0, 800, 600)

    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.print("=== M4 Verification ===", 20, 10)

    local y = 35
    for i, line in ipairs(results) do
        if line:find("%[PASS%]") then
            love.graphics.setColor(0, 1, 0, 1)
        elseif line:find("%[FAIL%]") then
            love.graphics.setColor(1, 0, 0, 1)
        else
            love.graphics.setColor(1, 1, 0.5, 1)
        end
        love.graphics.print(line, 20, y)
        y = y + 18
    end

    love.graphics.setColor(1, 1, 1, 1)

    if allDone then
        love.graphics.print("(probe written to " .. probeFile .. ")", 20, y + 10)
    end
end

function m4_scene.keypressed(key)
end

function m4_scene.mousepressed(x, y, button)
end

return m4_scene
