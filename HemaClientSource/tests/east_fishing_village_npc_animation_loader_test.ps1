$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$modelLibraryPath = Join-Path $PSScriptRoot "..\script\data_center\model_library.lua"

$loveEntryText = Get-Content $loveEntryPath -Raw
$modelLibraryText = Get-Content $modelLibraryPath -Raw

if ($loveEntryText -match 'ctrl\.资源:载入\(modelData\[5\], "网易WDF动画", modelData\[1\]\)') {
    throw "love_game_entry.lua still loads NPC stand animation with 网易WDF动画 instead of 网易假人动画"
}

if ($loveEntryText -notmatch 'ctrl\.资源:载入\(modelData\[5\], "网易假人动画", modelData\[1\]\)') {
    throw "love_game_entry.lua is missing 网易假人动画 loader in _createModelStandAnim"
}

if ($modelLibraryText -match 'elseif ch== "樵夫" then\s*[\r\n]+\s*chs\[1\] = 0x00000138\s*[\r\n]+\s*chs\[5\] = "npcmx\.wdf"') {
    throw "model_library.lua still maps 樵夫 to the static npcmx.wdf resource"
}

if ($modelLibraryText -notmatch 'elseif ch== "樵夫" then\s*[\r\n]+\s*chs\[1\] = 0x00256001\s*[\r\n]+\s*chs\[5\] = "zhsmx\.wdf"') {
    throw "model_library.lua is missing the documented 樵夫 special stand animation mapping"
}

Write-Host "east_fishing_village_npc_animation_loader_test: ok"
