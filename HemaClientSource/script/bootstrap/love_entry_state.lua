local state = {
    mapState = nil,
    battleState = nil,
    dialogState = nil,
    battleSettlement = nil,
    mapTransition = nil,
}

local love_entry_state = {}

function love_entry_state.get()
    return state
end

function love_entry_state.resetSession()
    state.mapState = nil
    state.battleState = nil
    state.dialogState = nil
    state.battleSettlement = nil
    state.mapTransition = nil
    return state
end

function love_entry_state.getMapState()
    return state.mapState
end

function love_entry_state.setMapState(value)
    state.mapState = value
    return value
end

function love_entry_state.getBattleState()
    return state.battleState
end

function love_entry_state.setBattleState(value)
    state.battleState = value
    return value
end

function love_entry_state.getDialogState()
    return state.dialogState
end

function love_entry_state.setDialogState(value)
    state.dialogState = value
    return value
end

function love_entry_state.getBattleSettlement()
    return state.battleSettlement
end

function love_entry_state.setBattleSettlement(value)
    state.battleSettlement = value
    return value
end

function love_entry_state.getMapTransition()
    return state.mapTransition
end

function love_entry_state.setMapTransition(value)
    state.mapTransition = value
    return value
end

return love_entry_state
