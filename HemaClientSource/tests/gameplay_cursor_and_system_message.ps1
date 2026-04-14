$runtime = Get-Content "script\runtime\love_runtime.lua" -Raw
if ($runtime -notmatch 'love\.mouse\.setVisible\(false\)') {
    throw "love_runtime.lua does not hide the OS cursor"
}

$entry = Get-Content "script\bootstrap\love_game_entry.lua" -Raw
if ($entry.Contains('if tp and tp.窗口 and tp.窗口.对话栏 and tp.窗口.对话栏.可视 then')) {
    throw "love_game_entry.lua still blocks map clicks while dialog is visible"
}

if ($entry.Contains('if proc == 4 and _useLegacyProc4Flow() and _mapState and type(_mapState) == "table" and not _battleState then')) {
    throw "love_game_entry.lua still gates map movement on legacy flow"
}

if (-not $entry.Contains('if proc == 4 and _mapState and type(_mapState) == "table" and not _battleState then')) {
    throw "love_game_entry.lua does not update map movement in proc 4"
}

if ($entry.Contains('local order = {"系统消息窗口", "消息框", "对话栏"')) {
    throw "love_game_entry.lua still renders dialog in the duplicate main-window pass"
}

$textBar = Get-Content "script\display\text_bar_1.lua" -Raw
if ($textBar -notmatch '_isLoveBackend' -or $textBar -notmatch 'return \{\s*创建 = function\(\)') {
    throw "text_bar_1.lua is not stubbed in LOVE"
}

if (-not $entry.Contains('systemWindow:接收消息((npcData.名称 or "NPC") .. "： " .. tostring(text or ""), "系统")')) {
    throw "love_game_entry.lua does not reroute NPC dialog to the system message window"
}

$controller = Get-Content "script\global\main_controller.lua" -Raw
if ($controller -match 'if pt then') {
    throw "main_controller.lua still gates mouse drawing on pt"
}

if ($controller -notmatch 'self\.鼠标:更新\(dt,x,y\)' -or $controller -notmatch 'self\.鼠标:显示\(dt,x,y\)') {
    throw "main_controller.lua does not draw the in-game cursor"
}

if ($controller -notmatch 'self\.窗口\.对话栏 = makeDialogStub\(\)' -or $controller -notmatch 'self\.窗口系统\.实例\["对话栏"\] = self\.窗口\.对话栏') {
    throw "main_controller.lua does not replace the LOVE dialog window with a stub"
}

$switcher = Get-Content "script\HMCJ\element_switch.lua" -Raw
if ($switcher -notmatch 'tp\.窗口\.对话栏\s*=\s*makeDialogStub\(\)' -or $switcher -notmatch 'if love ~= nil and love\.graphics ~= nil then') {
    throw "element_switch.lua still recreates the dialog window in LOVE"
}

$systemWindow = Get-Content "script\HMUI\system_message_window.lua" -Raw
if ($systemWindow -notmatch 'self\.可视 = not \(外部分屏 == true\)') {
    throw "system_message_window.lua does not default to the left-bottom info view"
}

if ($systemWindow -notmatch '设置右侧信息视图可视\(false\)') {
    throw "system_message_window.lua does not close the split information view"
}

if ($systemWindow -notmatch 'if self\.可视 then\s+return\s+end') {
    throw "system_message_window.lua does not guard repeated open calls"
}

$chatBox = Get-Content "script\HMCJ\chat_box.lua" -Raw
if (-not $chatBox.Contains('function 系统类_消息框:设置右侧信息视图可视')) {
    throw "chat_box.lua does not expose split information view control"
}

if (-not $chatBox.Contains('tp.窗口.系统消息窗口:打开()')) {
    throw "chat_box.lua does not reopen the system message window when split view closes"
}

if ($chatBox -notmatch '系统消息窗口\.可视 ~= true') {
    throw "chat_box.lua does not guard reopening the system message window"
}

Write-Host "gameplay_cursor_and_system_message: ok"
