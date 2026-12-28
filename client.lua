local function notify(message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(false, false)
end

local vehicle, cap

RegisterCommand('limit', function(_, args)
    if args[1] == 'off' then
        vehicle = nil
        return notify('Limiter off')
    end
    local speed, unit = tonumber(args[1]), args[2] or 'kmh'
    if not speed or speed < 1 or speed > 300 or (unit ~= 'kmh' and unit ~= 'mph') then
        return notify('Use /limit 1-300 [kmh|mph] or /limit off')
    end
    local ped = PlayerPedId()
    local car = GetVehiclePedIsIn(ped, false)
    if car == 0 or GetPedInVehicleSeat(car, -1) ~= ped then
        return notify('Take the driver seat first.')
    end
    vehicle = car
    cap = speed * (unit == 'mph' and 0.44704 or 1/3.6)
    notify(('Limiter: %g %s'):format(speed, unit))
end, false)

CreateThread(function()
    while true do
        if vehicle then
            if not DoesEntityExist(vehicle) or GetPedInVehicleSeat(vehicle, -1) ~= PlayerPedId() then
                vehicle = nil
            elseif GetEntitySpeed(vehicle) >= cap then
                DisableControlAction(0, 71, true)
            end
        end
        Wait(vehicle and 0 or 150)
    end
end)
