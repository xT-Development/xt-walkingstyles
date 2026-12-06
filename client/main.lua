-- Wires the walking styles command, menu event, statebag sync and exports
local config = require 'configs.client'
local walkstyle = require 'client.modules.walkstyle'
local menu = require 'client.modules.menu'

RegisterCommand(config.command, menu.open, false)
RegisterNetEvent('xt-walkstyles:client:openMenu', menu.open)
RegisterNetEvent(config.playerLoadedEvent, walkstyle.load)
walkstyle.load()

AddStateBagChangeHandler('walkstyle', ('player:%s'):format(cache.serverId), function(_, _, value)
    menu.refresh(value)
    walkstyle.apply(value)
end)

CreateThread(function()
    while true do
        walkstyle.reconcile()
        Wait(500)
    end
end)

exports('GetWalkStyle', walkstyle.get)
exports('GetWalkStyleName', walkstyle.getName)
exports('SetWalkStyle', walkstyle.set)
