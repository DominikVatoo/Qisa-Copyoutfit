local ESX = exports['es_extended']:getSharedObject()
local pendingCopy = {}

local function hasPermission(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end
    return xPlayer.getGroup() == 'projektleitung'
end

RegisterCommand('copy', function(source, args)
    if not hasPermission(source) then return end

    local target = tonumber(args[1])
    if not target or not ESX.GetPlayerFromId(target) then return end

    pendingCopy[target] = source
    TriggerClientEvent('copyoutfit:read', target, source)
end)

RegisterNetEvent('copyoutfit:submit', function(outfit, requester)
    local src = source
    if pendingCopy[src] ~= requester then return end

    pendingCopy[src] = nil
    TriggerClientEvent('copyoutfit:apply', requester, outfit)
end)

RegisterCommand('setped', function(source, args)
    if not hasPermission(source) then return end

    local target = tonumber(args[1])
    if not target or not args[2] then return end

    TriggerClientEvent('copyoutfit:setModel', target, args[2])
end)

RegisterCommand('resetped', function(source, args)
    if not hasPermission(source) then return end

    local target = tonumber(args[1])
    if not target then return end

    TriggerClientEvent('copyoutfit:resetModel', target)
end)

AddEventHandler('playerDropped', function()
    pendingCopy[source] = nil
end)
