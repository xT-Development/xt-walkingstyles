-- Loads each character's saved walking style into their statebag and saves changes to resource KVP
local config = require 'configs.server'
local shared = require 'configs.shared'

local validStyles = {}
for i = 1, #shared.styles do
    validStyles[shared.styles[i].value] = true
end

local nextChange = {}

local function kvpKey(charId)
    return ('%s_walkstyle'):format(charId)
end

RegisterNetEvent('xt-walkingstyles:server:loadWalkStyle', function()
    local src = source
    local charId = config.charId(src)
    if not charId then return end

    local style = GetResourceKvpString(kvpKey(charId))
    style = validStyles[style] and style or 'default'

    local state = Player(src).state
    if state.walkstyle ~= style then state:set('walkstyle', style, true) end
end)

lib.callback.register('xt-walkingstyles:server:setWalkStyle', function(source, style)
    local now = GetGameTimer()
    if (nextChange[source] or 0) > now then return { success = false, error = 'error.too_fast' } end
    nextChange[source] = now + 500

    if not validStyles[style] then
        lib.print.warn(('player %s asked for walking style %s, which is not in configs/shared.lua'):format(source, tostring(style):sub(1, 64)))
        return { success = false, error = 'error.invalid_style' }
    end

    local charId = config.charId(source)
    if not charId then return { success = false, error = 'error.not_loaded' } end

    SetResourceKvp(kvpKey(charId), style)
    Player(source).state:set('walkstyle', style, true)

    return { success = true }
end)

AddEventHandler('playerDropped', function()
    nextChange[source] = nil
end)
