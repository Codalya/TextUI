RegisterCommand('testuiserver', function(source, args, rawCommand)
    local message = table.concat(args, ' ') or 'Message depuis le serveur'
    TriggerClientEvent('Codalya_textui:client:show', source, message, 'info')
end, false)

RegisterCommand('hideuiserver', function(source, args, rawCommand)
    TriggerClientEvent('Codalya_textui:client:hide', source)
end, false)

RegisterNetEvent('Codalya_textui:server:showAll')
AddEventHandler('Codalya_textui:server:showAll', function(text, type)
    TriggerClientEvent('Codalya_textui:client:show', -1, text, type)
end)

RegisterNetEvent('Codalya_textui:server:hideAll')
AddEventHandler('Codalya_textui:server:hideAll', function()
    TriggerClientEvent('Codalya_textui:client:hide', -1)
end)

function ShowTextUIToPlayer(source, text, type)
    TriggerClientEvent('Codalya_textui:client:show', source, text, type)
end

function HideTextUIFromPlayer(source)
    TriggerClientEvent('Codalya_textui:client:hide', source)
end

function ShowTextUIToAll(text, type)
    TriggerClientEvent('Codalya_textui:client:show', -1, text, type)
end

function HideTextUIFromAll()
    TriggerClientEvent('Codalya_textui:client:hide', -1)
end

exports('ShowTextUIToPlayer', ShowTextUIToPlayer)
exports('HideTextUIFromPlayer', HideTextUIFromPlayer)
exports('ShowTextUIToAll', ShowTextUIToAll)
exports('HideTextUIFromAll', HideTextUIFromAll)
