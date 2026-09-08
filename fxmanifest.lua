fx_version 'cerulean'
game 'gta5'

author 'DJONTOP_143'
description 'Job Center with ox_lib and ox_target'
version '1.0.0'

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client/*.lua'
}

server_scripts {
    'server/*.lua'
}
