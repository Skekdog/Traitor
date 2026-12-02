local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Config = require(ReplicatedStorage.Config)

local currentPlaceName = ""
local currentPlace

if RunService:IsStudio() and game.PlaceId == 0 then
	currentPlace = Config.places[Config.dev_place]
else
	for name, place in Config.places do
		assert(place)

		if place.id == game.PlaceId then
			currentPlaceName = name
			currentPlace = place
			break
		end
	end
end

if not currentPlace then
	currentPlace = {
		has_watermark = false,
		id = 0,
		universe = "",
	}
end

assert(currentPlace)

local currentUniverse = Config.universes[currentPlace.universe]

local ActivePlace = {
	name = currentPlaceName,
	place = currentPlace,
	universe = currentUniverse,
	is_sandboxed = if currentUniverse then currentUniverse.is_sandboxed else false,
}

return table.freeze(ActivePlace)