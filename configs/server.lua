-- Owner hook that tells the resource which character a player is on
return {
    -- returns the loaded character's unique id, or nil when no character is loaded; walking styles save under it
    charId = function(source)
        local player = exports.qbx_core:GetPlayer(source)
        return player and player.PlayerData.citizenid

        -- esx:     local xPlayer = exports.es_extended:getSharedObject().GetPlayerFromId(source)
        --          return xPlayer and xPlayer.identifier
        -- ox_core: local player = exports.ox_core:GetPlayer(source)
        --          return player and player.stateId
        -- nd_core: local player = exports.ND_Core:getPlayer(source)
        --          return player and tostring(player.id)
    end,
}
