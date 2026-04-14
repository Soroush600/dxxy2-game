$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -notmatch 'local function _createPlayerAnimationSet\(modelName, direction\)') {
    throw "love_game_entry.lua is missing _createPlayerAnimationSet"
}

if ($loveEntryText -notmatch 'return ctrl\.资源:载入\(modelData\[5\], "网易WDF动画", animId\)') {
    throw "love_game_entry.lua is missing 网易WDF动画 player animation loading"
}

if ($loveEntryText -notmatch 'playerAnims\["静立"\]') {
    throw "love_game_entry.lua is missing playerAnims[`"静立`"] assignment"
}

if ($loveEntryText -notmatch 'playerAnims\["行走"\]') {
    throw "love_game_entry.lua is missing playerAnims[`"行走`"] assignment"
}

if ($loveEntryText -notmatch 'playerAnims\["奔跑"\]') {
    throw "love_game_entry.lua is missing playerAnims[`"奔跑`"] assignment"
}

if ($loveEntryText -notmatch 'local walkId = modelData\[2\] or standId') {
    throw "love_game_entry.lua is missing stand fallback for walk animation"
}

if ($loveEntryText -notmatch 'local runId = modelData\[3\] or standId') {
    throw "love_game_entry.lua is missing stand fallback for run animation"
}

Write-Host "love_player_animation_loader_test: ok"
