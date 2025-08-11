server_script '@VortexFrontline/src/include/server.lua'
client_script '@VortexFrontline/src/include/client.lua'
fx_version 'cerulean'
game 'gta5'

author 'Meno'
description 'Vortex Networks Scoreboard'

shared_scripts {
    'config.lua'
}

client_scripts {
    'client/*.lua'
}
server_script {
    'server/*.lua'
}

ui_page 'web/index.html'

files {
    'web/index.html',
    'web/css/style.css',
    'web/js/script.js',
    'web/images/**/*'
}