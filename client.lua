local function loadModel(model)
    local hash = type(model) == 'number' and model or GetHashKey(model)
    RequestModel(hash)
    while not HasModelLoaded(hash) do
        Wait(10)
    end
    return hash
end

RegisterNetEvent('copyoutfit:read', function(requester)
    local ped = PlayerPedId()
    local outfit = {}
    for i = 0, 11 do
        outfit[i] = {
            drawable = GetPedDrawableVariation(ped, i),
            texture  = GetPedTextureVariation(ped, i),
            palette  = GetPedPaletteVariation(ped, i)
        }
    end
    TriggerServerEvent('copyoutfit:submit', outfit, requester)
end)

RegisterNetEvent('copyoutfit:apply', function(outfit)
    local ped = PlayerPedId()
    for component, data in pairs(outfit) do
        SetPedComponentVariation(ped, component, data.drawable, data.texture, data.palette)
    end
end)

RegisterNetEvent('copyoutfit:setModel', function(model)
    local hash = loadModel(model)
    SetPlayerModel(PlayerId(), hash)
    SetModelAsNoLongerNeeded(hash)
    TriggerServerEvent('esx:restoreLoadout')
end)

RegisterNetEvent('copyoutfit:resetModel', function()
    local hash = loadModel('mp_m_freemode_01')
    SetPlayerModel(PlayerId(), hash)
    SetModelAsNoLongerNeeded(hash)

    ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
        if skin then
            TriggerEvent('skinchanger:loadSkin', skin)
        else
            TriggerEvent('skinchanger:loadSkin', {sex = 0})
        end
    end)

    TriggerServerEvent('esx:restoreLoadout')
    SetEntityMaxHealth(PlayerPedId(), 199)
end)
