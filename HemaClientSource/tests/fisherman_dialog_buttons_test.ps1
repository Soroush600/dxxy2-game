$path = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$text = Get-Content $path -Raw
$flat = ($text -replace '\s+', ' ')

if (-not $flat.Contains('options = {"渔村北", "渔村东", "算了"}')) {
    throw "love_game_entry.lua is missing fisherman dialog options"
}

if ($text -notmatch 'tostring\((?:_dialogState|drawDialogState)\.npcName or ""\) == (?:FISHERMAN_NPC_NAME|C\.FISHERMAN_NPC_NAME)') {
    throw "love_game_entry.lua is missing fisherman turtle-style dialog rendering branch"
}

if ($text -notmatch '(?:_dialogState|dialogState)\.npcName == (?:FISHERMAN_NPC_NAME|C\.FISHERMAN_NPC_NAME) and optionText == "渔村北"') {
    throw "love_game_entry.lua is missing fisherman north teleport option handling"
}

if ($text -notmatch '(?:_dialogState|dialogState)\.npcName == (?:FISHERMAN_NPC_NAME|C\.FISHERMAN_NPC_NAME) and optionText == "渔村东"') {
    throw "love_game_entry.lua is missing fisherman east teleport option handling"
}

if ($text -notmatch 'newX = newX \+ 80' -or $text -notmatch 'newY = newY \+ 80') {
    throw "love_game_entry.lua is missing fisherman north spawn offset to avoid immediate teleport re-trigger"
}

if ($text -notmatch 'newX = newX - 80' -or $text -notmatch 'newY = newY - 80') {
    throw "love_game_entry.lua is missing fisherman east spawn offset to avoid immediate teleport re-trigger"
}

if ($text -notmatch 'or optionText == "算了"') {
    throw "love_game_entry.lua is missing fisherman cancel option close handling"
}

if (-not $flat.Contains('local titleText = tostring(npcState.npcName or "大海龟")')) {
    throw "love_game_entry.lua dialog renderer is still hard-coded to turtle title"
}

if (-not $flat.Contains('local dialogText = tostring(npcState.text or "是否开始今天的比试？")')) {
    throw "love_game_entry.lua dialog renderer is still hard-coded to turtle content"
}

if (-not $flat.Contains('local buttonList = (type(npcState.options) == "table" and #npcState.options > 0) and npcState.options or {"开始比试", "算了"}')) {
    throw "love_game_entry.lua dialog renderer is still hard-coded to turtle options"
}

if ($text -notmatch 'if titleText == (?:FISHERMAN_NPC_NAME|C\.FISHERMAN_NPC_NAME) then[\s\S]*portraitPkg = "npctx\.wdf"[\s\S]*portraitId = 0x00000001') {
    throw "love_game_entry.lua is not using fisherman portrait resource (npctx.wdf, 0x00000001)"
}

if ($text -notmatch 'local avatarScale = math\.min\(avatarW / avatarSrcW, avatarH / avatarSrcH\)') {
    throw "love_game_entry.lua dialog avatar is not scaled to fit the same turtle-sized box"
}

if ($text -notmatch 'pcall\(avatar\.显示, avatar, avatarDrawX, avatarDrawY, avatarScale\)') {
    throw "love_game_entry.lua dialog avatar draw call is not using fitted draw position/scale"
}

if ($text -notmatch 'avatarDrawY = avatarY \+ \(avatarH - avatarSrcH \* avatarScale\)') {
    throw "love_game_entry.lua dialog avatar bottom edge is not anchored to dialog top edge"
}

Write-Host "fisherman_dialog_buttons_test: ok"
