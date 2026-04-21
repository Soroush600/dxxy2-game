local validation_runtime = {}

function validation_runtime.new(deps)
    deps = deps or {}
    local runtime = {}
    local snapshotDir = "validation_snapshots"

    local function log(text)
        local writer = deps.writeProbe
        if type(writer) == "function" then
            writer(text)
        end
    end

    function runtime.captureValidationSnapshot(sceneName)
        local loveRef = deps.love or love
        if type(loveRef) ~= "table" or type(loveRef.filesystem) ~= "table" or type(loveRef.graphics) ~= "table" then
            return
        end
        local dir = snapshotDir .. "/current"
        loveRef.filesystem.createDirectory(dir)
        local filename = dir .. "/" .. tostring(sceneName) .. ".png"
        loveRef.graphics.captureScreenshot(function(imageData)
            local fileData = imageData:encode("png")
            loveRef.filesystem.write(filename, fileData)
            log("[snapshot] captured " .. tostring(sceneName) .. " -> " .. filename)
        end)
    end

    function runtime.exportValidationState(sceneName)
        local loveRef = deps.love or love
        if type(loveRef) ~= "table" or type(loveRef.filesystem) ~= "table" then
            return
        end
        local dir = snapshotDir .. "/state"
        loveRef.filesystem.createDirectory(dir)

        local getMapState = deps.getMapState
        local getBattleState = deps.getBattleState
        local getRealBattle = deps.getRealBattle
        local mapState = type(getMapState) == "function" and getMapState() or nil
        local battleState = type(getBattleState) == "function" and getBattleState() or nil
        local realBattle = type(getRealBattle) == "function" and getRealBattle() or nil
        local ctrl = rawget(_G, "tp")
        local lines = {}
        local battleUILayout = deps.battleUILayout

        lines[#lines + 1] = "scene=" .. tostring(sceneName)
        lines[#lines + 1] = "timestamp=" .. os.date("%Y-%m-%d %H:%M:%S")
        lines[#lines + 1] = "proc=" .. tostring(ctrl and ctrl.进程 or "nil")
        lines[#lines + 1] = "mapState=" .. ((mapState and "loaded") or "nil")
        lines[#lines + 1] = "battleState=" .. ((battleState and battleState.mode) or "nil")

        if type(mapState) == "table" then
            lines[#lines + 1] = "mapId=" .. tostring(mapState.mapId or "?")
            lines[#lines + 1] = "sceneFileMapId=" .. tostring(mapState.sceneFileMapId or mapState.mapId or "?")
            lines[#lines + 1] = "npcCount=" .. tostring(mapState.npcs and #mapState.npcs or 0)
            lines[#lines + 1] = "teleportCount=" .. tostring(mapState.teleports and #mapState.teleports or 0)
            lines[#lines + 1] = "camX=" .. tostring(math.floor(mapState.camX or 0))
            lines[#lines + 1] = "camY=" .. tostring(math.floor(mapState.camY or 0))
        end

        if type(battleState) == "table" then
            lines[#lines + 1] = "battleMode=" .. tostring(battleState.mode or "?")
            lines[#lines + 1] = "battleSource=" .. tostring(battleState.source or "?")
        end

        if type(realBattle) == "table" and type(battleUILayout) == "table" then
            local roleButtonCount, petButtonCount = battleUILayout.取命令按钮数量()
            local panelX, panelY = battleUILayout.取命令面板坐标()
            local roleAutoX, roleAutoY = battleUILayout.取命令按钮坐标("人物", roleButtonCount)
            local petAutoX, petAutoY = battleUILayout.取命令按钮坐标("召唤兽", petButtonCount)
            lines[#lines + 1] = "battleCommandPanel=" .. battleUILayout.格式化坐标(panelX, panelY)
            lines[#lines + 1] = "battleCommandRoleButtons=" .. tostring(roleButtonCount)
            lines[#lines + 1] = "battleCommandPetButtons=" .. tostring(petButtonCount)
            lines[#lines + 1] = "battleRoleAutoButton=" .. battleUILayout.格式化坐标(roleAutoX, roleAutoY)
            lines[#lines + 1] = "battlePetAutoButton=" .. battleUILayout.格式化坐标(petAutoX, petAutoY)
            if realBattle.战斗指令 and type(realBattle.战斗指令) == "table" then
                lines[#lines + 1] = "battleCommandVisible=" .. tostring(realBattle.战斗指令.命令版面 == true)
                lines[#lines + 1] = "battleCommandType=" .. tostring(realBattle.战斗指令.命令类型 or "")
                if realBattle.战斗指令.法术界面 then
                    lines[#lines + 1] = "battleSkillWindow=" .. battleUILayout.格式化坐标(realBattle.战斗指令.法术界面.x, realBattle.战斗指令.法术界面.y)
                end
                if realBattle.战斗指令.道具栏 then
                    lines[#lines + 1] = "battleItemWindow=" .. battleUILayout.格式化坐标(realBattle.战斗指令.道具栏.x, realBattle.战斗指令.道具栏.y)
                    local itemCloseX, itemCloseY = battleUILayout.取道具栏控件坐标("关闭按钮")
                    local itemSortX, itemSortY = battleUILayout.取道具栏控件坐标("整理按钮")
                    local itemDepositX, itemDepositY = battleUILayout.取道具栏控件坐标("存款按钮")
                    lines[#lines + 1] = "battleItemCloseButton=" .. battleUILayout.格式化坐标(realBattle.战斗指令.道具栏.x + itemCloseX, realBattle.战斗指令.道具栏.y + itemCloseY)
                    lines[#lines + 1] = "battleItemSortButton=" .. battleUILayout.格式化坐标(realBattle.战斗指令.道具栏.x + itemSortX, realBattle.战斗指令.道具栏.y + itemSortY)
                    lines[#lines + 1] = "battleItemDepositButton=" .. battleUILayout.格式化坐标(realBattle.战斗指令.道具栏.x + itemDepositX, realBattle.战斗指令.道具栏.y + itemDepositY)
                end
                if realBattle.战斗指令.召唤界面 then
                    lines[#lines + 1] = "battleSummonWindow=" .. battleUILayout.格式化坐标(realBattle.战斗指令.召唤界面.x, realBattle.战斗指令.召唤界面.y)
                    local summonCloseX, summonCloseY = battleUILayout.取召唤栏控件坐标("关闭按钮")
                    local summonUpX, summonUpY = battleUILayout.取召唤栏控件坐标("上翻按钮")
                    local summonConfirmX, summonConfirmY = battleUILayout.取召唤栏控件坐标("召唤按钮")
                    lines[#lines + 1] = "battleSummonCloseButton=" .. battleUILayout.格式化坐标(realBattle.战斗指令.召唤界面.x + summonCloseX, realBattle.战斗指令.召唤界面.y + summonCloseY)
                    lines[#lines + 1] = "battleSummonUpButton=" .. battleUILayout.格式化坐标(realBattle.战斗指令.召唤界面.x + summonUpX, realBattle.战斗指令.召唤界面.y + summonUpY)
                    lines[#lines + 1] = "battleSummonConfirmButton=" .. battleUILayout.格式化坐标(realBattle.战斗指令.召唤界面.x + summonConfirmX, realBattle.战斗指令.召唤界面.y + summonConfirmY)
                end
            end
            if realBattle.自动栏 then
                lines[#lines + 1] = "battleAutoWindow=" .. battleUILayout.格式化坐标(realBattle.自动栏.x, realBattle.自动栏.y)
                local autoCancelX, autoCancelY = battleUILayout.取自动栏控件坐标("取消按钮")
                local autoSettingX, autoSettingY = battleUILayout.取自动栏控件坐标("设置按钮")
                lines[#lines + 1] = "battleAutoCancelButton=" .. battleUILayout.格式化坐标(realBattle.自动栏.x + autoCancelX, realBattle.自动栏.y + autoCancelY)
                lines[#lines + 1] = "battleAutoSettingButton=" .. battleUILayout.格式化坐标(realBattle.自动栏.x + autoSettingX, realBattle.自动栏.y + autoSettingY)
                lines[#lines + 1] = "battleAutoRoleAction=" .. tostring(realBattle.自动栏:取自动语句(1) or "")
                lines[#lines + 1] = "battleAutoPetAction=" .. tostring(realBattle.自动栏:取自动语句(2) or "")
                lines[#lines + 1] = "battleAutoStrategy=" .. tostring(realBattle.自动栏:取自动策略() or "attack")
            end
            if realBattle.人物界面 then
                lines[#lines + 1] = "battleCharacterWindow=" .. battleUILayout.格式化坐标(realBattle.人物界面.x, realBattle.人物界面.y)
                local charCloseX, charCloseY = battleUILayout.取人物栏控件坐标("关闭按钮")
                local charResistX, charResistY = battleUILayout.取人物栏控件坐标("抗性按钮")
                local charSkillX, charSkillY = battleUILayout.取人物栏控件坐标("人物技能")
                lines[#lines + 1] = "battleCharacterCloseButton=" .. battleUILayout.格式化坐标(realBattle.人物界面.x + charCloseX, realBattle.人物界面.y + charCloseY)
                lines[#lines + 1] = "battleCharacterResistButton=" .. battleUILayout.格式化坐标(realBattle.人物界面.x + charResistX, realBattle.人物界面.y + charResistY)
                lines[#lines + 1] = "battleCharacterSkillButton=" .. battleUILayout.格式化坐标(realBattle.人物界面.x + charSkillX, realBattle.人物界面.y + charSkillY)
            end
            if realBattle.人物抗性 then
                lines[#lines + 1] = "battleCharacterResistWindow=" .. battleUILayout.格式化坐标(realBattle.人物抗性.x, realBattle.人物抗性.y)
            end
        end

        local renderState = rawget(_G, "renderState")
        if renderState then
            lines[#lines + 1] = "logicalW=" .. tostring(renderState.logicalWidth or "?")
            lines[#lines + 1] = "logicalH=" .. tostring(renderState.logicalHeight or "?")
            lines[#lines + 1] = "scale=" .. tostring(renderState.scale or "?")
        end

        loveRef.filesystem.write(dir .. "/" .. tostring(sceneName) .. ".txt", table.concat(lines, "\n"))
        log("[state] exported " .. tostring(sceneName))
    end

    function runtime.enterValidationScene(targetScene)
        local ctrl = rawget(_G, "tp")
        if not ctrl then
            return
        end
        local flow = require("script.bootstrap.love_flow_adapter")
        if targetScene == "title" then
            ctrl.进程 = 1
        elseif targetScene == "role_select" then
            ctrl.进程 = 6
        elseif targetScene == "main_city" then
            if ctrl.进程 ~= 4 then
                local roles = flow.loadLocalRoleList() or flow.defaultRoles or {}
                local selectedRole = roles[1] and roles[1].id or 100001
                flow.enterRole(selectedRole)
            end
        elseif targetScene == "battle_idle" then
            if ctrl.进程 ~= 4 then
                local roles = flow.loadLocalRoleList() or flow.defaultRoles or {}
                local selectedRole = roles[1] and roles[1].id or 100001
                flow.enterRole(selectedRole)
            end
        end
        log("[validate-scene] enter " .. tostring(targetScene))
    end

    return runtime
end

return validation_runtime
