$path = "script\resources\love_sprite_class.lua"
$text = Get-Content $path -Raw

$start = $text.IndexOf('function love_sprite:是否选中(x, y)')
if ($start -lt 0) {
    throw "love_sprite:是否选中 not found"
}

$body = $text.Substring($start, [Math]::Min(400, $text.Length - $start))
if ($body -notmatch 'self\.x' -or $body -notmatch 'self\.y') {
    throw "love_sprite:是否选中 does not use display coordinates"
}
if ($body -match 'self\._regionX' -or $body -match 'self\._regionY') {
    throw "love_sprite:是否选中 still uses texture-region coordinates"
}

Write-Host "love_sprite_hit_test: ok"
