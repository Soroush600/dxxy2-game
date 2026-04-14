$paths = @(
    (Join-Path $PSScriptRoot "..\script\bootstrap\title.lua"),
    (Join-Path $PSScriptRoot "..\script\bootstrap_legacy\title.lua")
)

foreach ($path in $paths) {
    $text = Get-Content $path -Raw
    if ($text -notmatch 'local 暂时跳过主题视频 = true') {
        throw "$path missing temporary skip-video switch"
    }
    if (-not $text.Contains('if 暂时跳过主题视频 then') -or -not $text.Contains('切换到菜单阶段(self)')) {
        throw "$path does not bypass theme video stage after splash"
    }
}

Write-Host "title_skip_theme_video_test: ok"
