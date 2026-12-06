<p align="center">
  <img src=".github/assets/readme-header.png" alt="xT Walking Styles: per-character walking styles, saved and synced. Runs on QBX, ESX, Ox and ND." width="100%">
</p>

<p align="center">
  <a href="https://github.com/xT-Development/xt-walkingstyles/releases/latest/download/xt-walkingstyles.zip"><img src=".github/assets/download.png" alt="Download xt-walkingstyles" width="280"></a>
</p>

# xt-walkingstyles

Players pick a walking style from a menu, and it sticks: it's saved per character, comes back on every login and survives restarts.

Docs: https://docs.xthrasherrr.dev/free-resources/walking-styles · Support: [Discord](https://discord.xthrasherrr.dev)

## Features
- `/walks` opens a menu of 120+ walking styles, with search by name or clipset
- The menu stays open while you walk, so you can try styles on the move
- Each character keeps their own style
- The style comes back after clothing menus, model changes, respawns and getting out of a vehicle
- Crouching, walking sticks, injured walks and randol_medical effects are left alone
- No SQL to install

## Dependencies
ox_lib and a framework: Qbox, ESX, ox_core, ND_Core or your own.

Start order: ox_lib, your framework, then xt-walkingstyles.

## Quick start
1. Drop `xt-walkingstyles` into your resources and `ensure` it after your framework.
2. Not on Qbox? Set `charId` in `configs/server.lua` and `playerLoadedEvent` in `configs/client.lua`; examples for ESX, ox_core and ND_Core sit beside each.

## Configuration
| File | Holds |
|---|---|
| `configs/shared.lua` | the walking styles in the menu |
| `configs/client.lua` | the menu command, your framework's character-loaded event, the clipsets a walking style never overrides, and when your medical resource takes over the walk |
| `configs/server.lua` | how to get a player's character id from your framework |

## Client exports
```lua
exports['xt-walkingstyles']:GetWalkStyle()            -- 'default' or the clipset
exports['xt-walkingstyles']:GetWalkStyleName(style)   -- the style's menu name
exports['xt-walkingstyles']:SetWalkStyle(style)       -- style must be listed in configs/shared.lua
```

