$paths = @(
    (Join-Path $PSScriptRoot "..\script\bootstrap\title.lua"),
    (Join-Path $PSScriptRoot "..\script\bootstrap_legacy\title.lua")
)

foreach ($path in $paths) {
    $text = Get-Content $path -Raw
    if (-not $text.Contains('"wdf/sui/5.png"')) {
        throw "$path does not pin splash image to wdf/sui/5.png"
    }
    $forbidden = @('"wdf/sui/4.png"', '"wdf/sui/6.png"', '"wdf/sui/7.png"', '"wdf/sui/8.png"', '"wdf/sui/9.png"', '"wdf/sui/10.png"')
    foreach ($token in $forbidden) {
        if ($text.Contains($token)) {
            throw "$path still includes random splash candidate $token"
        }
    }
}

Write-Host "title_splash_fixed_image_test: ok"
