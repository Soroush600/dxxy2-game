$entry = Get-Content "script\bootstrap\love_game_entry.lua" -Raw

if ($entry -notmatch 'local function _enforceSoftwareCursorOnly\(\)') {
    throw "love_game_entry.lua does not define _enforceSoftwareCursorOnly"
}

if ($entry -notmatch 'setVisible[^\r\n]*false') {
    throw "love_game_entry.lua does not force-hide hardware cursor"
}

if ($entry -notmatch 'function love_game_entry\.update\(dt\)[\s\S]*?_enforceSoftwareCursorOnly\(\)') {
    throw "love_game_entry.update does not enforce software cursor mode"
}

if ($entry -notmatch 'function love_game_entry\.draw\(\)[\s\S]*?_enforceSoftwareCursorOnly\(\)') {
    throw "love_game_entry.draw does not enforce software cursor mode"
}

Write-Host "love_hardware_cursor_hidden_in_entry: ok"
