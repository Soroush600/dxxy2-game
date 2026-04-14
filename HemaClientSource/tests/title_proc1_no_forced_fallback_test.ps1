$entryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$entryText = Get-Content $entryPath -Raw

if ($entryText -match 'if proc == 1 or proc == 3 or proc == 6 then\s+love_game_entry\._drawFallback\(ctrl\)\s+end') {
    throw "love_game_entry.lua still forces fallback rendering in proc 1"
}

Write-Host "title_proc1_no_forced_fallback_test: ok"
