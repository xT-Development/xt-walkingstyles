# Contributing

## Layout
- `client/main.lua`, `server/main.lua`: wiring. Client modules in `client/modules/` are `local` and `return` a table.
- `configs/`: owner settings. `configs/shared.lua` is read by both sides; the server only accepts styles listed there. `configs/server.lua` and `configs/client.lua` carry the only framework-specific code (`charId`, `playerLoadedEvent`).
- `locales/en.json`: every player-facing string.

The server owns the `walkstyle` player statebag; clients never write it. There is no NUI to build.
