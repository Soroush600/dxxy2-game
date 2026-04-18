$loveEntryPath = Join-Path $PSScriptRoot "..\script\bootstrap\love_game_entry.lua"
$loveEntryText = Get-Content $loveEntryPath -Raw

if ($loveEntryText -notmatch 'teleportEntryCooldown\s*=\s*0\.35') {
    throw "love_game_entry.lua is missing teleport entry cooldown config (0.35s)"
}

if ($loveEntryText -notmatch 'fadeDuration\s*=\s*0\.12') {
    throw "love_game_entry.lua is missing teleport fade duration config (0.12s)"
}

if ($loveEntryText -notmatch 'phase\s*=\s*sameMap and "teleport_out" or "fade_out"') {
    throw "love_game_entry.lua does not route same-map teleports through teleport_out"
}

if ($loveEntryText -notmatch 'elseif phase == "teleport_out" then') {
    throw "love_game_entry.lua is missing teleport_out transition branch"
}

if ($loveEntryText -notmatch 'transition\.phase = "teleport_in"') {
    throw "love_game_entry.lua is missing teleport_in follow-up transition"
}

if ($loveEntryText -notmatch 'elseif phase == "teleport_in" then') {
    throw "love_game_entry.lua is missing teleport_in transition branch"
}

if ($loveEntryText -notmatch 'elseif phase == "teleport_out" then\s*[\s\S]*alpha = math\.min\(1, timer / duration\)') {
    throw "love_game_entry.lua overlay does not fade out for teleport_out"
}

if ($loveEntryText -notmatch 'elseif phase == "teleport_in" then\s*[\s\S]*alpha = 1 - math\.min\(1, timer / duration\)') {
    throw "love_game_entry.lua overlay does not fade in for teleport_in"
}

Write-Host "love_teleport_fade_mode_test: ok"
