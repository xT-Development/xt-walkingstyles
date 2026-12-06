fx_version 'cerulean'
game 'gta5'
use_experimental_fxv2_oal 'yes'
lua54 'yes'

author 'xT Development'
description 'Per-character walking styles, saved and synced'
version '3.0.0'

dependencies { 'ox_lib' }

shared_scripts { '@ox_lib/init.lua' }
client_scripts { 'client/main.lua' }
server_scripts { 'server/main.lua' }

files {
    'configs/shared.lua',
    'configs/client.lua',
    'client/modules/*.lua',
    'locales/*.json',
}

ox_lib 'locale'
