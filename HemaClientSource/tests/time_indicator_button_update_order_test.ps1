$path = Join-Path $PSScriptRoot "..\script\HMCJ\time_indicator.lua"
$text = Get-Content $path -Raw

$updatePos = $text.IndexOf('self.小地图:更新(x,y)')
$eventPos = $text.IndexOf('if self.小地图:事件判断()')

if ($updatePos -lt 0) {
    throw "time_indicator.lua is missing self.小地图:更新(x,y)"
}

if ($eventPos -lt 0) {
    throw "time_indicator.lua is missing the small-map button event handler"
}

if ($updatePos -gt $eventPos) {
    throw "time_indicator.lua handles the small-map click before updating button state"
}

Write-Host "time_indicator_button_update_order_test: ok"
