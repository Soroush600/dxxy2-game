# LOVE Player Animation State Design

## Goal

Upgrade the LOVE2D main-scene player renderer from a single looping animation to a state-based animation system that supports `静立`、`行走`、`奔跑`, matching the movement behavior described in `docs/06游戏玩家动画实现分析.md`.

## Scope

In scope:

- LOVE2D main-scene player rendering in `script/bootstrap/love_game_entry.lua`
- Player animation resource loading for `静立` / `行走` / `奔跑`
- Runtime state switching based on current LOVE movement state
- Direction synchronization across all loaded player animations
- Regression tests covering loader behavior and proc4 render/update path
- A local git backup commit before implementation work begins

Out of scope:

- Battle animation states such as `攻击` / `施法` / `防御` / `被击中` / `死亡`
- Full migration to `script/global/character.lua` as the live LOVE player object
- Other scene actors such as remote players, summons, or NPCs
- Fly mounts, weapon overlays, fashion, transform state, or battle-only action systems

## Current State

The LOVE main-scene renderer currently uses a single `playerAnim` object created by `_createModelStandAnim()`. That means:

- The player always renders as a stand animation regardless of movement state.
- Movement state exists in the LOVE map flow, but it is not reflected in the selected animation resource.
- The classic GGE player implementation in `script/global/character.lua` already uses three animation channels (`静立` / `行走` / `奔跑`), so LOVE behavior is currently behind the existing game logic.

## Design Summary

The LOVE player renderer will keep its current lightweight map-state architecture, but the player animation storage will be expanded from a single object to a small state container:

```lua
playerAnims = {
  ["静立"] = ...,
  ["行走"] = ...,
  ["奔跑"] = ...,
}
currentPlayerAction = "静立"
```

This keeps the LOVE implementation localized while aligning it with the shape of the classic player animation model.

## Architecture

### 1. Animation Resource Loading

Introduce a dedicated LOVE-side helper that loads the player animation set for one model using `引擎.取大话模型()`:

- `资源[1]` → `静立`
- `资源[2]` → `行走`
- `资源[3]` → `奔跑`

The helper must:

- use `"网易WDF动画"` for player animations, consistent with the existing player implementation
- tolerate missing `行走` / `奔跑` IDs by falling back to `静立`
- apply the current direction to each loaded animation

This stays separate from the NPC helper because NPCs now intentionally use `"网易假人动画"` and have different lifecycle needs.

### 2. State Model

LOVE map state will carry an explicit action field for the player:

- `静立`: no move target, or target reached
- `行走`: active move target with normal speed
- `奔跑`: active move target with fast speed, such as right-click/high-speed movement

The state source remains the current LOVE movement system rather than introducing a second movement controller.

### 3. Update Flow

During `love_game_entry.update(dt)` when proc4 map state is active:

- update the currently active player animation each frame
- optionally keep the inactive animations direction-synchronized without advancing them
- update action state before rendering, so draw always reflects the latest motion state

This avoids running all three animations every frame and keeps runtime cost small.

### 4. Draw Flow

Replace the current single-animation draw path in `_drawLayerCharacter()` with:

1. resolve active action from `_mapState.currentPlayerAction`
2. fetch `playerAnims[currentAction]`
3. draw that animation at the player anchor point
4. keep the current fallback placeholder draw only if animation loading failed

The existing name label and HUD controls stay unchanged.

### 5. Direction Handling

When the player changes direction, the renderer must call `置方向()` on:

- `静立`
- `行走`
- `奔跑`

This mirrors the existing classic player code and prevents stale direction on the next state switch.

## Data Flow

1. LOVE map loads role/model data.
2. LOVE player animation helper resolves stand/walk/run resources from `引擎.取大话模型()`.
3. `_mapState.playerAnims` stores the animation table.
4. Movement input updates target position and speed.
5. LOVE movement logic derives `currentPlayerAction`.
6. Update step advances the active animation.
7. Draw step renders the action-specific animation.

## Error Handling

If player animation loading is incomplete:

- missing `行走` / `奔跑` resources fall back to `静立`
- complete load failure falls back to the current placeholder circle/head render
- no new runtime hard-failure path should be introduced

If direction update fails on one animation instance, the others should still continue to render.

## Testing Strategy

Implementation must follow TDD.

Required tests:

1. Loader regression:
   - assert LOVE player animation creation loads `静立` / `行走` / `奔跑`
   - assert fallback to stand occurs if walk/run IDs are absent

2. Proc4 path regression:
   - assert steady proc4 render path uses action-aware player animation selection instead of a single `playerAnim`

3. Scene validation:
   - reuse LOVE East Fishing Village validation to ensure the map still enters proc4 correctly after player animation changes

## Files Expected To Change

- `script/bootstrap/love_game_entry.lua`
- one or more `tests/*.ps1` files for LOVE player animation regression
- no planned changes to classic GGE player runtime files unless implementation reveals a hard dependency

## Risks

### Risk 1: LOVE and classic player animation logic diverge further

Mitigation:

- keep the LOVE state names identical to classic (`静立` / `行走` / `奔跑`)
- keep resource lookup aligned with `引擎.取大话模型()`

### Risk 2: proc4 has multiple render paths

Mitigation:

- explicitly cover both update and steady render path in regression tests
- do not fix only `_mapState` preview code without checking proc4 stabilized rendering

### Risk 3: walk/run determination feels inconsistent

Mitigation:

- use the existing LOVE move target speed split as the first implementation rule
- delay any richer motion heuristics until after the three-state baseline works

## Acceptance Criteria

- A fresh LOVE run shows the player in `静立` when idle.
- Left-click or normal-speed movement shows `行走`.
- Fast/right-click movement shows `奔跑`.
- Direction changes are reflected correctly after switching among those states.
- Existing LOVE East Fishing Village validation still passes.
- The implementation starts with a new backup commit before code changes.
