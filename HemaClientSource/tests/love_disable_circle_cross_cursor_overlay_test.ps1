$entry = Get-Content "script\bootstrap\love_game_entry.lua" -Raw

if ($entry -match 'love\.graphics\.line\(screenX - 3,\s*screenY,\s*screenX \+ 3,\s*screenY\)' -or
    $entry -match 'love\.graphics\.line\(screenX,\s*screenY - 3,\s*screenX,\s*screenY \+ 3\)' -or
    $entry -match 'love\.graphics\.circle\("line",\s*screenX,\s*screenY,\s*outerRadius\)') {
    throw "love_game_entry.lua still draws circle-cross overlay marker"
}

Write-Host "love_disable_circle_cross_cursor_overlay: ok"
