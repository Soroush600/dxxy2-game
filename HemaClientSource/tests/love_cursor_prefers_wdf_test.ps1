$controller = Get-Content "script\global\main_controller.lua" -Raw

if ($controller -match 'self\.鼠标\s*=\s*makeStubUI\(\{更新 = _noop, 显示 = _noop\}\)') {
    throw "main_controller.lua still initializes LOVE cursor directly as a stub"
}

if ($controller -notmatch 'pcall\(require,\s*"script/display/mouse"\)') {
    throw "main_controller.lua does not try to load script/display/mouse for LOVE cursor"
}

Write-Host "love_cursor_prefers_wdf: ok"
