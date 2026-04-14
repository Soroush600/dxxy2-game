$controllerPath = Join-Path $PSScriptRoot "..\script\global\main_controller.lua"
$controllerText = Get-Content $controllerPath -Raw
$compact = ($controllerText -replace '\s+', '')

if ($controllerText -match 'if self\.窗口\.文本栏\.可视 or self\.窗口\.对话栏\.可视') {
    throw "main_controller.lua still sets message focus when text bar is visible"
}

Write-Host "chat_input_focus_no_group_hide_test: ok"
