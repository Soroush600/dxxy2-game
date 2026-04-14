$path = Join-Path $PSScriptRoot "..\script\HMCJ\mini_map.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('love.filesystem.getSource()')) {
    throw "mini_map.lua is missing a LOVE source-path fallback for smap PNG lookup"
}

if (-not $text.Contains('src .. "/" .. 文件')) {
    throw "mini_map.lua is not retrying smap PNG lookup against the LOVE source directory"
}

Write-Host "mini_map_smap_source_path_fallback_test: ok"
