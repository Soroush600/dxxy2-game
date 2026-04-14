$path = Join-Path $PSScriptRoot "..\script\core_base\button_class.lua"
$text = Get-Content $path -Raw

if ($text -notmatch 'local mx = x') {
    throw "button_class.lua does not use passed x coordinate"
}

if ($text -notmatch 'local my = y') {
    throw "button_class.lua does not use passed y coordinate"
}

if ($text -notmatch '检查点\(mx,\s*my\)') {
    throw "button_class.lua does not route hit test through passed coordinates"
}

Write-Host "button_hit_test: ok"
