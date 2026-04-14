# 东海渔村大海龟气泡与弹窗样式优化 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make the East Sea Fish Village `大海龟` use the detailed bubble and popup styling from `15东海渔村NPC大海龟资源ID详单.md` without changing its existing click-to-battle flow.

**Architecture:** Keep the work localized to `script/bootstrap/love_game_entry.lua`. Add a small turtle-only bubble state machine in the map NPC render path, and add a turtle-only branch in the dialog renderer so the same `_dialogState` flow gets a distinct skin. Reuse the current `1501/1502` dialog service and the existing `开始比试` battle routing unchanged.

**Tech Stack:** Lua, LOVE2D, existing scene NPC rendering, existing dialog overlay renderer.

---

### Task 1: Add turtle-only bubble timing and wrapping

**Files:**
- Modify: `script/bootstrap/love_game_entry.lua`

- [ ] **Step 1: Add turtle bubble constants and a UTF-8 line wrapper**

Insert a local helper near the other top-level helpers:

```lua
local TURTLE_NPC_NAME = "大海龟"
local TURTLE_BUBBLE_TEXT = "我是一只大海龟，生活在这片海域"
local TURTLE_BUBBLE_VISIBLE_SECONDS = 5
local TURTLE_BUBBLE_HIDDEN_SECONDS = 5
local TURTLE_BUBBLE_TRIGGER_RADIUS = 150
local function wrapUtf8ByCount(text, maxCount)
    local lines = {}
    local current = {}
    local count = 0
    for char in tostring(text or ""):gmatch(utf8.charpattern) do
        current[#current + 1] = char
        count = count + 1
        if count >= maxCount then
            lines[#lines + 1] = table.concat(current)
            current = {}
            count = 0
        end
    end
    if #current > 0 then
        lines[#lines + 1] = table.concat(current)
    end
    return lines
end
```

This helper is used only for the turtle bubble. Do not reuse it for generic NPC text.

- [ ] **Step 2: Add a turtle bubble state machine inside `_drawLayerNPC`**

Update the NPC render loop so the turtle uses a dedicated timer:

```lua
local turtleState = love_game_entry._turtleBubbleState or {
    visible = false,
    nextToggleAt = 0,
    activeUntil = 0,
}
love_game_entry._turtleBubbleState = turtleState

local now = love.timer.getTime()
local playerX = tonumber(m.camX) or 0
local playerY = tonumber(m.camY) or 0
local isTurtle = tostring(npc.名称 or "") == TURTLE_NPC_NAME
if isTurtle then
    local dx = playerX - (tonumber(npc.x) or 0)
    local dy = playerY - (tonumber(npc.y) or 0)
    local near = dx * dx + dy * dy <= TURTLE_BUBBLE_TRIGGER_RADIUS * TURTLE_BUBBLE_TRIGGER_RADIUS
    if near then
        turtleState.activeUntil = now + TURTLE_BUBBLE_VISIBLE_SECONDS
        if turtleState.nextToggleAt == 0 then
            turtleState.visible = true
            turtleState.nextToggleAt = now + TURTLE_BUBBLE_VISIBLE_SECONDS
        end
    end
    if turtleState.nextToggleAt ~= 0 and now >= turtleState.nextToggleAt then
        turtleState.visible = not turtleState.visible
        turtleState.nextToggleAt = now + (turtleState.visible and TURTLE_BUBBLE_VISIBLE_SECONDS or TURTLE_BUBBLE_HIDDEN_SECONDS)
    end
    if turtleState.visible and now <= turtleState.activeUntil then
        local bubbleLines = wrapUtf8ByCount(TURTLE_BUBBLE_TEXT, 10)
        local bubbleFont = love.graphics.newFont("wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf", 14)
        local bubbleWidth = math.min(math.max(bubbleFont:getWidth(TURTLE_BUBBLE_TEXT) + 24, 120), 260)
        local bubbleHeight = math.max(#bubbleLines * bubbleFont:getHeight() + 16, 34)
        drawTurtleBubble(bubbleFont, bubbleLines, bubbleWidth, bubbleHeight, npcSX, npcSY)
    end
end
```

Keep the current NPC name overlay and hit detection untouched; the bubble is strictly additive.

- [ ] **Step 3: Render the turtle bubble above the NPC head**

Use the existing overlay font, but draw the turtle bubble with the detailed styling:

```lua
local bubbleFont = love.graphics.newFont("wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf", 14)
love.graphics.setFont(bubbleFont)
love.graphics.setColor(0, 0, 0, 0.30)
love.graphics.rectangle("fill", bubbleX, bubbleY, bubbleW, bubbleH, 8, 8)
love.graphics.setColor(0.5, 1, 0.5, 0.5)
love.graphics.rectangle("line", bubbleX, bubbleY, bubbleW, bubbleH, 8, 8)
love.graphics.setColor(1, 1, 1, 1)
for i, line in ipairs(bubbleLines) do
    love.graphics.printf(line, bubbleX + 5, bubbleY + 5 + (i - 1) * 14, bubbleW - 10, "center")
end
```

Use the NPC screen position already computed in `_drawLayerNPC` and keep the bubble centered above the turtle.

```lua
local function drawTurtleBubble(font, bubbleLines, bubbleW, bubbleH, npcSX, npcSY)
    local bubbleX = math.floor(npcSX - bubbleW / 2)
    local bubbleY = math.floor(npcSY - bubbleH - 18)
    love.graphics.setFont(font)
    love.graphics.setColor(0, 0, 0, 0.30)
    love.graphics.rectangle("fill", bubbleX, bubbleY, bubbleW, bubbleH, 8, 8)
    love.graphics.setColor(0.5, 1, 0.5, 0.5)
    love.graphics.rectangle("line", bubbleX, bubbleY, bubbleW, bubbleH, 8, 8)
    love.graphics.setColor(1, 1, 1, 1)
    for i, line in ipairs(bubbleLines) do
        love.graphics.printf(line, bubbleX + 5, bubbleY + 5 + (i - 1) * font:getHeight(), bubbleW - 10, "center")
    end
end
```

- [ ] **Step 4: Verify the bubble path**

Run:

```powershell
rg -n "TURTLE_NPC_NAME|TURTLE_BUBBLE_|wrapUtf8ByCount|_turtleBubbleState" script/bootstrap/love_game_entry.lua
love .
```

Expected:
- `大海龟` bubble constants and helper are present in `love_game_entry.lua`.
- LOVE starts without new script errors.

### Task 2: Add a turtle-only dialog skin

**Files:**
- Modify: `script/bootstrap/love_game_entry.lua`

- [ ] **Step 1: Add cached 18pt and 14pt dialog fonts**

Add a small font helper near `_drawDialog`:

```lua
local function getTurtleDialogFont(size)
    local cacheKey = size == 18 and "_turtleDialogTitleFont" or "_turtleDialogBodyFont"
    local cached = love_game_entry[cacheKey]
    if cached then
        return cached
    end
    local fontPath = "wdf/font/AlibabaPuHuiTi-3-55-Regular.ttf"
    local font = love.filesystem.getInfo(fontPath) and love.graphics.newFont(fontPath, size) or love.graphics.newFont(size)
    love_game_entry[cacheKey] = font
    return font
end
```

Use this helper only for the turtle dialog skin; leave the existing generic dialog font path alone for other NPCs.

- [ ] **Step 2: Branch `_drawDialog` on `npcName == "大海龟"`**

Keep the current generic `_dialogState` renderer, but insert a turtle-only branch before it:

```lua
local isTurtleDialog = (_dialogState.npcName == TURTLE_NPC_NAME)
if isTurtleDialog then
    local titleFont = getTurtleDialogFont(18)
    local bodyFont = getTurtleDialogFont(14)
    local buttonFont = getTurtleDialogFont(14)
    local dialogText = "是否开始今天的比试？"
    local buttonList = {"开始比试", "算了"}
    drawTurtleDialog(titleFont, bodyFont, buttonFont, dialogText, buttonList)
    return
end
```

The generic branch must remain the fallback for all other NPCs.

- [ ] **Step 3: Draw the detailed turtle popup layout**

Render the turtle popup with the detailed visual rules:

```lua
local function drawTurtleDialog(titleFont, bodyFont, buttonFont, dialogText, buttonList)
    local sw = love.graphics.getWidth()
    local sh = love.graphics.getHeight()
    local panelW = math.min(520, sw - 60)
    local panelH = 228
    local panelX = math.floor(sw / 2 - panelW / 2)
    local panelY = math.floor(sh / 2 - panelH / 2)
    local mx, my = love.mouse.getPosition()
    love.graphics.setColor(0.1, 0.1, 0.1, 0.7)
    love.graphics.rectangle("fill", panelX, panelY, panelW, panelH, 6, 6)
    love.graphics.setColor(0.8, 0.8, 0.2, 1)
    love.graphics.rectangle("line", panelX, panelY, panelW, panelH, 6, 6)
    love.graphics.setFont(titleFont)
    love.graphics.setColor(1, 0.8, 0.2, 1)
    love.graphics.print("大海龟", panelX + 20, panelY + 10)
    love.graphics.setFont(bodyFont)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf(dialogText, panelX + 20, panelY + 40, panelW - 40, "left")
    love_game_entry._dialogButtons = {}
    local optY = panelY + 74
    for i, optionText in ipairs(buttonList) do
        local optX = panelX + 20
        local optW = panelW - 40
        local optH = 28
        local hovered = mx >= optX and mx <= optX + optW and my >= optY and my <= optY + optH
        love.graphics.setFont(buttonFont)
        love.graphics.setColor(hovered and {1, 0, 0, 1} or {0, 1, 0, 1})
        love.graphics.rectangle("fill", optX, optY, optW, optH, 4, 4)
        love.graphics.setColor(0.8, 0.8, 0.2, 1)
        love.graphics.rectangle("line", optX, optY, optW, optH, 4, 4)
        love.graphics.setColor(1, 1, 1, 1)
        love.graphics.printf(optionText, optX, optY + 5, optW, "center")
        love_game_entry._dialogButtons[i] = {x = optX, y = optY, w = optW, h = optH, text = optionText}
        optY = optY + 32
    end
    local closeX, closeY, closeS = panelX + panelW - 28, panelY + 6, 20
    local closeHover = mx >= closeX and mx <= closeX + closeS and my >= closeY and my <= closeY + closeS
    love.graphics.setColor(closeHover and {1, 0.3, 0.3, 1} or {0.7, 0.7, 0.7, 0.8})
    love.graphics.print("X", closeX + 4, closeY + 1)
    love_game_entry._dialogCloseButton = {x = closeX, y = closeY, w = closeS, h = closeS}
end
```

For the buttons:

```lua
local hovered = mx >= optX and mx <= optX + optW and my >= optY and my <= optY + optH
love.graphics.setColor(hovered and {1, 0, 0, 1} or {0, 1, 0, 1})
```

Keep the button labels as `开始比试` and `算了`, and leave the existing 1502 click dispatch unchanged so the battle flow still works.

- [ ] **Step 4: Verify the dialog skin path**

Run:

```powershell
rg -n "getTurtleDialogFont|isTurtleDialog|开始比试|算了|大海龟" script/bootstrap/love_game_entry.lua
love .
```

Expected:
- The turtle dialog branch is present.
- LOVE starts without new script errors.
- The existing click-to-battle flow still routes through the current 1502 handler.

### Task 3: Validate the full turtle interaction in-game

**Files:**
- Test only: no file changes

- [ ] **Step 1: Launch the game and go to 东海渔村**

Open map `1464` and confirm the turtle appears at the corrected in-scene position.

- [ ] **Step 2: Check the bubble**

Walk within `150` pixels of `大海龟` and confirm the bubble appears, stays visible for `5` seconds, then hides for `5` seconds, with the exact text and styling from the spec.

- [ ] **Step 3: Check the popup**

Click `大海龟` and confirm the popup uses the dedicated skin, with `开始比试` and `算了` shown as the only options.

- [ ] **Step 4: Check battle entry and cancel**

Choose `开始比试` and confirm it still enters the existing trial battle flow. Reopen the dialog and choose `算了`; confirm it closes cleanly.

- [ ] **Step 5: Optional backup**

If the flow looks correct, create a git bundle backup of the repo state before moving on.
