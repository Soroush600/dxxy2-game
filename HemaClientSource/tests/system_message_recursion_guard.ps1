$systemWindow = Get-Content "script\HMUI\system_message_window.lua" -Raw
$chatBox = Get-Content "script\HMCJ\chat_box.lua" -Raw

if ($systemWindow -notmatch 'if self\.可视 then\s+return\s+end') {
    throw 'system_message_window.lua does not guard repeated open calls'
}

if ($chatBox -notmatch '系统消息窗口\.可视 ~= true') {
    throw 'chat_box.lua does not guard reopening the system message window'
}

Write-Host 'system_message_recursion_guard: ok'