local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Config = require(ReplicatedStorage.Config)

local currentPlaceName = ""
local currentPlace

for name, place in Config.places do
	assert(place)

	if place.id == game.PlaceId then
		currentPlaceName = name
		currentPlace = place
		break
	end
end

local currentUniverse = Config.universes[currentPlace.universe]

local ActivePlace = {
	name = currentPlaceName,
	place = currentPlace,
	universe = currentUniverse,
	is_sandboxed = if currentUniverse then currentUniverse.is_sandboxed else false,
}

return table.freeze(ActivePlace)