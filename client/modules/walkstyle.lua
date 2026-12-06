-- Reads, requests and applies the local player's walking style, and puts it back when the game resets it
local shared = require 'configs.shared'
local config = require 'configs.client'

local playerState = LocalPlayer.state

local names = {}
for i = 1, #shared.styles do
    names[shared.styles[i].value] = shared.styles[i].name
end

local ignored = {}
for i = 1, #config.ignoredClipsets do
    ignored[joaat(config.ignoredClipsets[i])] = true
end

local walkstyle = {}

---@return string
function walkstyle.get()
    return playerState.walkstyle or 'default'
end

---@param style string?
---@return string
function walkstyle.getName(style)
    return names[style] or names.default
end

function walkstyle.load()
    TriggerServerEvent('xt-walkingstyles:server:loadWalkStyle')
end

---@param style string
---@param notify boolean?
function walkstyle.set(style, notify)
    lib.callback('xt-walkingstyles:server:setWalkStyle', false, function(result)
        if notify and result and not result.success then
            lib.notify({ description = locale(result.error), type = 'error' })
        end
    end, style)
end

---@param style string?
function walkstyle.apply(style)
    local ped = cache.ped

    if not style or style == 'default' then
        ResetPedMovementClipset(ped, 0.0)
    else
        local ok, err = pcall(lib.requestAnimSet, style)
        if not ok then return lib.print.warn(err) end

        SetPedMovementClipset(ped, style, 0.2)
    end

    ResetPedWeaponMovementClipset(ped)
    ResetPedStrafeClipset(ped)
end

function walkstyle.reconcile()
    local style = playerState.walkstyle
    if not style or style == 'default' or cache.vehicle then return end

    local current = GetPedMovementClipset(cache.ped)
    if current == joaat(style) or ignored[current] or config.isInjured() then return end

    walkstyle.apply(style)
end

return walkstyle
