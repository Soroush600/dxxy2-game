$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -match '_mapState\.playerAnim and type\(_mapState\.playerAnim\.更新\) == "function"') {
    throw "love_game_entry.lua still updates a single playerAnim in proc4"
}

if ($loveEntryText -notmatch 'currentPlayerAction = "静立"') {
    throw "love_game_entry.lua is missing default currentPlayerAction initialization"
}

if ($loveEntryText -notmatch '_mapState\.currentPlayerAction = action') {
    throw "love_game_entry.lua does not persist the resolved player action"
}

if ($loveEntryText -notmatch '_mapState\.moveTargetAction = \(button == 2\) and "奔跑" or "行走"') {
    if ($loveEntryText -notmatch 'local function _isRightClickButton\(button\)') {
        throw "love_game_entry.lua is missing explicit right-click button compatibility handling"
    }
}

if ($loveEntryText -notmatch 'button == 2' -or $loveEntryText -notmatch 'button == "r"' -or $loveEntryText -notmatch 'button == "right"') {
    throw "love_game_entry.lua right-click compatibility helper is incomplete"
}

if ($loveEntryText -notmatch 'if button ~= 1 and not _isRightClickButton\(button\) then return end') {
    throw "love_game_entry.lua mouse button entry guard is inconsistent with right-click compatibility handling"
}

if ($loveEntryText -notmatch '_mapState\.moveTargetAction = _isRightClickButton\(button\) and "奔跑" or "行走"') {
    throw "love_game_entry.lua does not map right-click movement directly to 奔跑"
}

if ($loveEntryText -notmatch '\.\. " button=" \.\. tostring\(button\)') {
    throw "love_game_entry.lua click probe is missing runtime button logging"
}

if ($loveEntryText -match 'local button = love_game_entry\._battleButton') {
    throw "love_game_entry.lua still shadows mouse button with battle button state"
}

if ($loveEntryText -notmatch 'local battleButton = love_game_entry\._battleButton') {
    throw "love_game_entry.lua is missing distinct battleButton naming in onMousePressed"
}

if ($loveEntryText -notmatch 'local action = _mapState\.moveTargetAction or \(\(_mapState\.moveTargetSpeed or 180\) >= 300 and "奔跑" or "行走"\)') {
    throw "love_game_entry.lua does not prefer explicit moveTargetAction before speed fallback"
}

if ($loveEntryText -notmatch '取两点角度a') {
    throw "love_game_entry.lua is missing angle-based player direction calculation"
}

if ($loveEntryText -notmatch '取八方向') {
    throw "love_game_entry.lua is missing 8-direction player direction calculation"
}

if ($loveEntryText -notmatch '取四至八方向') {
    throw "love_game_entry.lua is missing 4/8 direction normalization"
}

if ($loveEntryText -notmatch 'local activeAnim = m\.playerAnims and m\.playerAnims\[m\.currentPlayerAction or "静立"\]') {
    throw "love_game_entry.lua does not draw the active action animation"
}

Write-Host "love_player_animation_proc4_state_test: ok"
