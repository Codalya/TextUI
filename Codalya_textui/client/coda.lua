local isTextUIOpen = false
local currentData = {}

RegisterCommand('testui1', function()
    exports['Codalya_textui']:ShowTextUI('Appuyez sur ~b~E~s~ pour interagir', 'info')
end, false)

RegisterCommand('testui2', function()
    exports['Codalya_textui']:ShowTextUI('Appuyez sur ~r~F~s~ pour ouvrir le menu', 'warning')
end, false)

RegisterCommand('testui3', function()
    exports['Codalya_textui']:ShowTextUI('Zone interdite ~r~!~s~', 'error')
end, false)

RegisterCommand('testui4', function()
    exports['Codalya_textui']:ShowTextUI('Action réussie avec succès', 'success')
end, false)

RegisterCommand('testui5', function()
    exports['Codalya_textui']:ShowTextUI('[~g~G~s~] Ranger l\'arme • [~r~H~s~] Dégainer', 'custom')
end, false)

RegisterCommand('hideui', function()
    exports['Codalya_textui']:HideTextUI()
end, false)

RegisterCommand('updateui', function()
    exports['Codalya_textui']:UpdateTextUI('Texte mis à jour dynamiquement!', 'info')
end, false)

function ShowTextUI(text, type)
    if not type then type = 'info' end

    isTextUIOpen = true
    currentData = {text = text, type = type}

    SendNUIMessage({
        action = 'show',
        text = text,
        type = type
    })
end

function HideTextUI()
    if not isTextUIOpen then return end

    isTextUIOpen = false
    currentData = {}

    SendNUIMessage({
        action = 'hide'
    })
end

function UpdateTextUI(text, type)
    if not isTextUIOpen then return end

    if type then
        currentData.type = type
    end
    currentData.text = text

    SendNUIMessage({
        action = 'update',
        text = text,
        type = type or currentData.type
    })
end

exports('ShowTextUI', ShowTextUI)
exports('HideTextUI', HideTextUI)
exports('UpdateTextUI', UpdateTextUI)

RegisterNetEvent('Codalya_textui:client:show')
AddEventHandler('Codalya_textui:client:show', function(text, type)
    ShowTextUI(text, type)
end)

RegisterNetEvent('Codalya_textui:client:hide')
AddEventHandler('Codalya_textui:client:hide', function()
    HideTextUI()
end)

RegisterNetEvent('Codalya_textui:client:update')
AddEventHandler('Codalya_textui:client:update', function(text, type)
    UpdateTextUI(text, type)
end)

AddEventHandler('onResourceStop', function(resourceName)
    if GetCurrentResourceName() ~= resourceName then return end
    HideTextUI()
end)
