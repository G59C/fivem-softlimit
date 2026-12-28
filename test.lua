local commands = {}
function RegisterCommand(name, fn) commands[name] = fn end
function BeginTextCommandThefeedPost() end
local message
function AddTextComponentSubstringPlayerName(text) message = text end
function EndTextCommandThefeedPostTicker() end
local step, blocked, driver = nil, false, 1
function CreateThread(fn) step = coroutine.wrap(fn) end
Wait = coroutine.yield
function PlayerPedId() return 1 end
function GetVehiclePedIsIn() return 2 end
function GetPedInVehicleSeat() return driver end
function DoesEntityExist() return true end
function GetEntitySpeed() return 21 end
function DisableControlAction(_, id) blocked = id == 71 end
dofile('client.lua')
commands.limit(0,{'72'})
step()
assert(blocked)
blocked = false
commands.limit(0,{'50','mph'})
step()
assert(not blocked)
driver = 3
assert(step() == 150)
commands.limit(0,{'0'})
assert(message:find('Use'))
-- Cancelling while still driving releases the throttle.
driver = 1
commands.limit(0,{'30'})
commands.limit(0,{'off'})
blocked = false
assert(step() == 150 and not blocked)
print('Passed fivem-softlimit')
