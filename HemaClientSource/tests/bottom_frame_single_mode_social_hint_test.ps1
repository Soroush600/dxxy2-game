$path = Join-Path $PSScriptRoot "..\script\HMCJ\bottom_frame.lua"
$text = Get-Content $path -Raw

if (-not $text.Contains('local function 写入单机提示文本(文本)')) {
    throw "bottom_frame.lua is missing single-player hint writer helper"
}

if (-not $text.Contains('tp.窗口.消息框.添加文本')) {
    throw "bottom_frame.lua does not mirror single-player hint to chat message box"
}

if (-not $text.Contains('tp.窗口.系统消息窗口.接收消息')) {
    throw "bottom_frame.lua does not mirror single-player hint to system message window"
}

if (-not $text.Contains('"xt"')) {
    throw "bottom_frame.lua does not send single-player hint with xt system channel code"
}

if (-not $text.Contains('单机提示社交功能("单机模式下暂不支持好友功能")')) {
    throw "bottom_frame.lua is missing single-player hint for friend button"
}

if (-not $text.Contains('单机提示社交功能("单机模式下暂不支持组队功能")')) {
    throw "bottom_frame.lua is missing single-player hint for team button"
}

if (-not $text.Contains('单机提示社交功能("单机模式下暂不支持帮派功能")')) {
    throw "bottom_frame.lua is missing single-player hint for guild button"
}

if (-not $text.Contains('local 组队按钮命中 = 引擎.鼠标弹起(左键)')) {
    throw "bottom_frame.lua is missing explicit left-click hit test for team button"
}

if (-not $text.Contains('elseif  self.UI_组队:事件判断() or 组队按钮命中 or (keyaz(KEY.ALT) and keyax(KEY.T)) and not tp.消息栏焦点  then')) {
    throw "bottom_frame.lua is missing team button branch with explicit hit path"
}

if (-not $text.Contains('单机提示社交功能("单机模式下暂不支持攻击交互功能")')) {
    throw "bottom_frame.lua is missing single-player hint for attack button"
}

if (-not $text.Contains('单机提示社交功能("单机模式下暂不支持给予交互功能")')) {
    throw "bottom_frame.lua is missing single-player hint for give button"
}

if (-not $text.Contains('local function 是否单机模式启用()')) {
    throw "bottom_frame.lua is missing robust single-player mode detector"
}

Write-Host "bottom_frame_single_mode_social_hint_test: ok"
