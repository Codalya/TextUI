fx_version 'cerulean'
game 'gta5'

author 'Codalya'
description 'Advanced TextUI System'
version '1.0.0'

ui_page 'ui/coda.html'

client_scripts {
    'client/coda.lua'
}

server_scripts {
    'server/coda.lua'
}

files {
    'ui/coda.html',
    'ui/coda.css',
    'ui/coda.js'
}

exports {
    'ShowTextUI',
    'HideTextUI',
    'UpdateTextUI'
}
