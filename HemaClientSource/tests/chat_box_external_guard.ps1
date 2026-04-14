$files = @(
    "script\ui\chat_box_external.lua",
    "script\HMCJ\chat_box_external.lua"
)

foreach ($file in $files) {
    $text = Get-Content $file -Raw
    if (-not $text.Contains('local 在窗口内 = 聊天框.是否在窗口内()') -or -not $text.Contains('if 在窗口内 and')) {
        throw "$file does not guard external chat button handling with window hit testing"
    }
}

Write-Host "chat_box_external_guard: ok"
