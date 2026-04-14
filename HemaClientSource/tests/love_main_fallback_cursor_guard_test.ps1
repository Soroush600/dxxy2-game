$main = Get-Content "love_main.lua" -Raw

if ($main -notmatch 'local hasInGameCursor = false') {
    throw "love_main.lua does not track in-game cursor availability"
}

if ($main -notmatch 'if not hasInGameCursor then\s+drawFallbackCursor\(mx, my\)\s+end') {
    throw "love_main.lua does not guard fallback cursor drawing"
}

Write-Host "love_main_fallback_cursor_guard: ok"
