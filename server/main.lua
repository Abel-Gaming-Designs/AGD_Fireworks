ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterCommand("stopfireworkshow", function(source)
    TriggerClientEvent("AG_FIREWORKS:StopFireworkShow", -1)
    TriggerClientEvent('AG_FIREWORKS:ClientNotification', source, 'Firework show stopped!')
    TriggerClientEvent('AG_FIREWORKS:ClearClientFireworks', source)
end)

RegisterNetEvent('AG_FIREWORKS:StartShow')
AddEventHandler('AG_FIREWORKS:StartShow', function(fireWorks)
    TriggerClientEvent('AG_FIREWORKS:StartFireworkShow', -1, fireWorks)
end)

RegisterNetEvent("AG_FIREWORKS:battery")
AddEventHandler("AG_FIREWORKS:battery", function(fireworkPos)
    TriggerClientEvent("AG_FIREWORKS:battery", -1, fireworkPos)
end)

RegisterNetEvent("AG_FIREWORKS:rocket")
AddEventHandler("AG_FIREWORKS:rocket", function(fireworkPos)
    TriggerClientEvent("AG_FIREWORKS:rocket", -1, fireworkPos)
end)

RegisterNetEvent("AG_FIREWORKS:fountain")
AddEventHandler("AG_FIREWORKS:fountain", function(fireworkPos)
    TriggerClientEvent("AG_FIREWORKS:fountain", -1, fireworkPos)
end)