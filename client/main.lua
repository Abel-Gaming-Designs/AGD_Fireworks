ESX = nil
local particleDict = "scr_indep_fireworks"
local fireworkOver = false
local fireWorks = {}
local blips = {}

-- ESX BASE --
Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(250)
	end
end)

----- CHAT SUGGESTIONS -----
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)
		TriggerEvent('chat:addSuggestion', '/setFirework', 'Sets firework', {
			{ name="FireWork Type", help="Battery / Rocket / Fountain" }
		})
	end
end)

----- COMMANDS -----
RegisterCommand('setFirework', function(source, args)
    -- Get player info
    local pedcoords = GetEntityCoords(GetPlayerPed(-1))
	local playerPed = GetPlayerPed(-1)

    -- Get firework type
    local fireworkType = args[1]

    -- Insert the placed firework to the table
    table.insert(fireWorks,
        {
            position = pedcoords,
            type = fireworkType
        }
    )

	-- Create the blip
	local blip = AddBlipForCoord(pedcoords)
	table.insert(blips, blip)
	SetBlipSprite(blip, 368)
	SetBlipColour(blip, 17)
	SetBlipScale(blip, 1.5)
	SetBlipDisplay(blip, 5)
	SetBlipAsShortRange(blip, true)
	BeginTextCommandSetBlipName("STRING")
	AddTextComponentString("Firework")
	EndTextCommandSetBlipName(blip)

	-- Insert the firework blip
	table.insert(blips, blip)

    --  Show Notification
    SuccessMessage('Firework placed!')
end, false)

RegisterCommand('startFireworkShow', function(source, args)
    TriggerServerEvent('AG_FIREWORKS:StartShow', fireWorks)
end, false)

RegisterCommand('clearFireworkBlips', function(source, args)
	for k,v in pairs(blips) do
		RemoveBlip(v)
	end
end, false)

----- EVENTS -----
RegisterNetEvent("AG_FIREWORKS:StopFireworkShow")
AddEventHandler("AG_FIREWORKS:StopFireworkShow", function()
	fireworkOver = true
	InfoMessage('The firework show has been ended!')
	for k,v in pairs(blips) do
		RemoveBlip(v)
	end
end)

RegisterNetEvent('AG_FIREWORKS:ClearClientFireworks')
AddEventHandler('AG_FIREWORKS:ClearClientFireworks', function()
	for k,v in pairs(fireWorks) do 
		fireWorks[k]=nil
	end
end)

RegisterNetEvent("AG_FIREWORKS:StartFireworkShow")
AddEventHandler("AG_FIREWORKS:StartFireworkShow", function(returnedFireWorks)
    for i = 1, #returnedFireWorks, 1 do
        local fireworkPos = vector3(returnedFireWorks[i].position.x, returnedFireWorks[i].position.y, returnedFireWorks[i].position.z)
        local fireworkType = returnedFireWorks[i].type
		--print(fireworkType)

        if fireworkType == "Battery" then
            TriggerServerEvent("AG_FIREWORKS:battery", fireworkPos)
        elseif fireworkType == "Rocket" then
			TriggerServerEvent("AG_FIREWORKS:rocket", fireworkPos)
		elseif fireworkType == "Fountain" then
			TriggerServerEvent("AG_FIREWORKS:fountain", fireworkPos)
        else
            TriggerServerEvent("AG_FIREWORKS:rocket", fireworkPos)
        end
    end
end)

RegisterNetEvent("AG_FIREWORKS:battery")
AddEventHandler("AG_FIREWORKS:battery", function(fireworkPos)
    RequestNamedPtfxAsset(particleDict)
    while not HasNamedPtfxAssetLoaded(particleDict) do
        Wait(1)
	end
	
	UseParticleFxAssetNextCall(particleDict)
	local particle = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_trailburst", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle2 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_trailburst", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle3 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_trailburst", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle4 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_trailburst", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle5 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_trailburst", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle6 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_trailburst", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle7 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_trailburst", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle8 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_trailburst", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(4000)
	UseParticleFxAssetNextCall(particleDict)
	local particle9 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_trailburst", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 1.8, false, false, false, false)

	if fireworkOver then
		return
	else
		TriggerEvent("AG_FIREWORKS:battery", fireworkPos)
	end
end)

RegisterNetEvent("AG_FIREWORKS:rocket")
AddEventHandler("AG_FIREWORKS:rocket", function(fireworkPos)
	while not HasNamedPtfxAssetLoaded(particleDict) do
        Wait(1)
    end
    UseParticleFxAssetNextCall(particleDict)
    local particle = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle2 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle3 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle4 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle5 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle6 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle7 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle8 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle9 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle10 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle11 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle12 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle13 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle14 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
    local particle15 = StartParticleFxNonLoopedAtCoord("scr_indep_firework_starburst", fireworkPos, 0.0, 0.0, 0.0, 2.5, false, false, false, false)
	Wait(1500)

	if fireworkOver then
		return
	else
		TriggerEvent("AG_FIREWORKS:rocket", fireworkPos)
	end
end)

RegisterNetEvent("AG_FIREWORKS:fountain")
AddEventHandler("AG_FIREWORKS:fountain", function(fireworkPos)
	RequestNamedPtfxAsset(particleDict)
    while not HasNamedPtfxAssetLoaded(particleDict) do
        Wait(1)
	end
	
	UseParticleFxAssetNextCall(particleDict)
	local particle = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_fountain", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle2 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_fountain", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle3 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_fountain", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle4 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_fountain", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(1500)
	UseParticleFxAssetNextCall(particleDict)
	local particle5 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_fountain", fireworkPos, 0.0, 0.0, 0.0, math.random() * 0.5 + 0.8, false, false, false, false)
	Wait(2500)
	UseParticleFxAssetNextCall(particleDict)
	local particle6 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_fountain", fireworkPos, 0.0, 0.0, 0.0, math.random() * 1.5 + 1.8, false, false, false, false)
	Wait(2500)
	UseParticleFxAssetNextCall(particleDict)
	local particle7 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_fountain", fireworkPos, 0.0, 0.0, 0.0, math.random() * 1.5 + 1.8, false, false, false, false)
	Wait(2500)
	UseParticleFxAssetNextCall(particleDict)
	local particle8 = StartNetworkedParticleFxNonLoopedAtCoord("scr_indep_firework_fountain", fireworkPos, 0.0, 0.0, 0.0, math.random() * 1.5 + 1.8, false, false, false, false)

	if fireworkOver then
		return
	else
		TriggerEvent("AG_FIREWORKS:fountain", fireworkPos)
	end
end)