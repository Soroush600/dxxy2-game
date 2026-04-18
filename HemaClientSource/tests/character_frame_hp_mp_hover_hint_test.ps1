$path = Join-Path $PSScriptRoot "..\script\HMCJ\character_frame.lua"
$text = Get-Content $path -Raw

$mustContain = @(
    'love.graphics.rectangle("fill"',
    'love.graphics.setColor(0,0,0,0.55)',
    'format("%d/%d"',
    'tp.提示 and type(tp.提示.自定义) == "function"'
)

foreach ($pattern in $mustContain) {
    if (-not $text.Contains($pattern)) {
        throw "character_frame.lua is missing expected hover-hint logic fragment: $pattern"
    }
}

Write-Host "character_frame_hp_mp_hover_hint_test: ok"

