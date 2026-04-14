$commandPath = Join-Path $PSScriptRoot "..\script\battle\battle_command.lua"
$legacyPath = Join-Path $PSScriptRoot "..\script\battle\battle_command_legacy.lua"
$commandText = Get-Content $commandPath -Raw
$legacyText = Get-Content $legacyPath -Raw

if (-not $commandText.Contains('local function 取命令顺序编号(编号列表, 参战单位)')) {
    throw "battle_command.lua is missing command order resolver for role-first round start"
}
if (-not $commandText.Contains('if 单位类型 == "角色" then')) {
    throw "battle_command.lua does not prioritize role units in command order"
}
if (-not $commandText.Contains('local 单位索引 = tonumber(单位编号) or 单位编号')) {
    throw "battle_command.lua command order resolver does not normalize unit id type"
}
if (-not $commandText.Contains('self.单位编号=取命令顺序编号(编号,self.参战单位)')) {
    throw "battle_command.lua does not apply role-first order in 更新类型"
}
if (-not $commandText.Contains('self.单位编号=归一化命令单位编号列表(self.单位编号)')) {
    throw "battle_command.lua must normalize command unit ids to numeric indexes after ordering"
}
if (-not $commandText.Contains('if 首个人物操作对象 ~= nil then')) {
    throw "battle_command.lua does not force role-first 操作对象 at round start"
}
if (-not $commandText.Contains('战斗类.自动开关 ~= true and 单位.数据.自动战斗 == true')) {
    throw "battle_command.lua does not clear stale role auto state on manual round start"
}
if (-not $commandText.Contains('战斗命令 回合兜底插入人物 unit=')) {
    throw "battle_command.lua is missing role fallback insertion when 5503 only includes summon"
}
if ($commandText.Contains('and (tonumber(单位.气血 or 0) or 0) > 0 then')) {
    throw "battle_command.lua fallback role insertion should not require role HP > 0"
}
if (-not $commandText.Contains('function 战斗命令类:检查人物零血出手并跳过()')) {
    throw "battle_command.lua is missing zero-HP role action guard"
}
if (-not $commandText.Contains('零血跳过 = true')) {
    throw "battle_command.lua zero-HP role action guard should mark skipped command"
}

if (-not $legacyText.Contains('local function 取命令顺序编号(编号列表, 参战单位)')) {
    throw "battle_command_legacy.lua is missing command order resolver for role-first round start"
}
if (-not $legacyText.Contains('if 单位类型 == "角色" then')) {
    throw "battle_command_legacy.lua does not prioritize role units in command order"
}
if (-not $legacyText.Contains('local 单位索引 = tonumber(单位编号) or 单位编号')) {
    throw "battle_command_legacy.lua command order resolver does not normalize unit id type"
}
if (-not $legacyText.Contains('self.单位编号=取命令顺序编号(编号,self.参战单位)')) {
    throw "battle_command_legacy.lua does not apply role-first order in 更新类型"
}
if (-not $legacyText.Contains('self.单位编号=归一化命令单位编号列表(self.单位编号)')) {
    throw "battle_command_legacy.lua must normalize command unit ids to numeric indexes after ordering"
}
if (-not $legacyText.Contains('if 首个人物操作对象 ~= nil then')) {
    throw "battle_command_legacy.lua does not force role-first 操作对象 at round start"
}
if (-not $legacyText.Contains('战斗类.自动开关 ~= true and 单位.数据.自动战斗 == true')) {
    throw "battle_command_legacy.lua does not clear stale role auto state on manual round start"
}
if (-not $legacyText.Contains('战斗命令1 回合兜底插入人物 unit=')) {
    throw "battle_command_legacy.lua is missing role fallback insertion when 5503 only includes summon"
}
if ($legacyText.Contains('and (tonumber(单位.气血 or 0) or 0) > 0 then')) {
    throw "battle_command_legacy.lua fallback role insertion should not require role HP > 0"
}
if (-not $legacyText.Contains('function 战斗命令类:检查人物零血出手并跳过()')) {
    throw "battle_command_legacy.lua is missing zero-HP role action guard"
}
if (-not $legacyText.Contains('零血跳过 = true')) {
    throw "battle_command_legacy.lua zero-HP role action guard should mark skipped command"
}

Write-Host "battle_round_role_buttons_first_test: ok"
