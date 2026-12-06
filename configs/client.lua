-- Owner settings for the walking styles menu, the framework load event and the walks it leaves alone
return {
    -- chat command that opens the walking styles menu
    command = 'walks',

    -- client event your framework fires on character load: 'esx:playerLoaded', 'ox:playerLoaded', 'ND:characterLoaded'
    playerLoadedEvent = 'QBCore:Client:OnPlayerLoaded',

    -- movement clipsets from other resources that a saved walking style never overrides
    ignoredClipsets = {
        'move_lester_caneup',       -- walking stick
        'move_ped_crouched',        -- crouched
        'move_m@injured',           -- injured
        'move_f@injured',
    },

    -- return true while your medical resource controls the player's walk, so the saved style waits
    isInjured = function()
        if GetResourceState('randol_medical') ~= 'started' then return false end

        local state = LocalPlayer.state
        return state.hasEffect or (state.bleeding or 0) >= 35
    end,
}
