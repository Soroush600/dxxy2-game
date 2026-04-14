$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

# 回归约束：接近目标点(dist < 4)时不应先更新朝向，否则会出现“回头一下”的抖动
if ($loveEntryText -match 'local direction = _resolvePlayerDirection\(dx, dy\)\s*if direction ~= _mapState\.playerDirection then[\s\S]*local dist = math\.sqrt\(dx \* dx \+ dy \* dy\)') {
    throw "love_game_entry.lua updates player direction before the near-target distance gate"
}

$directionAfterDistancePattern = 'local dist = math\.sqrt\(dx \* dx \+ dy \* dy\)\s*if dist < 4 then[\s\S]*?else[\s\S]*?local direction = _resolvePlayerDirection\(dx, dy\)\s*if direction ~= _mapState\.playerDirection then'
if ($loveEntryText -notmatch $directionAfterDistancePattern) {
    throw "love_game_entry.lua does not update player direction inside the movement branch after distance gating"
}

Write-Host "love_player_direction_no_head_snap_test: ok"
