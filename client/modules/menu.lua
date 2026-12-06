-- Builds the walking styles list menu, which stays open while the player walks, and its search results
local shared = require 'configs.shared'
local walkstyle = require 'client.modules.walkstyle'

local MENU_ID = 'walkingstyles_menu'

local menu = {}
local openQuery
local search

local function show(query, current)
    local options = {}
    local startIndex

    if not query then
        options[1] = { label = locale('menu.search'), icon = 'magnifying-glass', args = { search = true } }
    end

    for i = 1, #shared.styles do
        local style = shared.styles[i]

        if not query or style.name:lower():find(query, 1, true) or style.value:lower():find(query, 1, true) then
            local selected = style.value == current

            options[#options + 1] = {
                label = style.name,
                icon = selected and 'circle-check' or nil,
                args = { value = style.value },
                close = false,
            }

            if selected then startIndex = #options end
        end
    end

    if not options[1] then
        lib.notify({ description = locale('error.none_found'), type = 'error' })
        return show(nil, current)
    end

    openQuery = query

    lib.registerMenu({
        id = MENU_ID,
        title = locale(query and 'menu.results' or 'menu.title'),
        options = options,
        onClose = function()
            if query then show(nil, walkstyle.get()) end
        end,
    }, function(_, _, args)
        if args.search then return search() end
        walkstyle.set(args.value, true)
    end)

    lib.hideMenu()
    lib.showMenu(MENU_ID, startIndex)
end

search = function()
    local input = lib.inputDialog(locale('menu.search_title'), {
        { type = 'input', label = locale('menu.search_label'), required = true },
    })

    show(input and input[1]:lower(), walkstyle.get())
end

function menu.open()
    show(nil, walkstyle.get())
end

---@param current string?
function menu.refresh(current)
    if lib.getOpenMenu() == MENU_ID then show(openQuery, current or 'default') end
end

return menu
