local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Config)
local Settings = require(script.Parent.Settings)
local UIManager = require(ReplicatedStorage.Shared.Interface.UILib.UIManager)
local SafeTeleport = require(ReplicatedStorage.Shared.Util.SafeTeleport)
local ConfirmationPrompt = require(ReplicatedStorage.Shared.Interface.Util.ConfirmationPrompt)
local SettingsUI = require(script.Parent.SettingsUI)

local function promptTeleport(name: string, placeId: number): ()
	ConfirmationPrompt(`Are you sure you want to go to {name}?`, function(response: boolean)
		if not response then
			return
		end

		SafeTeleport(placeId, {})
	end)
end

for name, place in Config.other_places do
	assert(place)

	SettingsUI.AddClickButton(name, "Other", "Other Games", nil, function()
		promptTeleport(name, place.id)
	end)
end

for name, place in Config.places do
	assert(place)

	if game.PlaceId == place.id then
		continue
	end

	local universe = Config.universes[place.universe]
	if not universe or (universe.is_sandboxed and Config.sandbox_requires_private_server) then
		continue
	end

	SettingsUI.AddClickButton(name .. " Place", "Other", Config.stylised_name, `Join the {name} place.`, function()
		promptTeleport(name .. " Place", place.id)
	end)
end

SettingsUI.AddClickButton("View Welcome", "Other", Config.stylised_name, nil, function()
	UIManager.WaitForUI("Welcome"):ToggleVisible(true)
end)

SettingsUI.AddClickButton("Sound Player", "Other", Config.stylised_name, nil, function()
	UIManager.WaitForUI("Sound Player"):ToggleVisible(true)
end)

SettingsUI.AddClickButton("Server Browser", "Other", Config.stylised_name, nil, function()
	UIManager.WaitForUI("ServerList"):ToggleVisible(true)
end)

SettingsUI.AddClickButton("Reset to Defaults", "Other", "Settings", "Resets all settings to their default values. Cannot be undone.", function()
	ConfirmationPrompt("Are you sure you want to reset all settings to their defaults?", function(response: boolean): ()
		if not response then
			return
		end

		for i, v in Settings.ResetAll() do
			SettingsUI.UpdateButtonValue(i, v)
		end
	end)
end)

return nil