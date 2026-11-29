local fs = require("@lune/fs")
local net = require("@lune/net")
local serde = require("@lune/serde")
local roblox = require("@lune/roblox")
local BuildLib = require("@lib/BuildLib")
local Env = require("@lib/Env")

local BASE_URL = "https://apis.roblox.com/universes/v1/{universeId}/places/{placeId}/versions?versionType=Published"

local NAME = require("@placename")

local Build = {}

export type PlaceName = "Main" | "Test" | "Labs"

local config = require("./Config")

local configPlaceIds = config.ReadMap(config.Root, "place_ids")
local PLACE_IDS: {[PlaceName]: number} = {
	Main = config.ReadNumber(configPlaceIds, "MainPlace") or 0,
	Test = config.ReadNumber(configPlaceIds, "TestPlace") or 0,
	Labs = config.ReadNumber(configPlaceIds, "Labs") or 0,
}

Build.PLACE_IDS = PLACE_IDS

local configUniverseIds = config.ReadMap(config.Root, "universe_ids")
local UNIVERSE_IDS = {
	Main = config.ReadNumber(configUniverseIds, "Main"),
	Labs = config.ReadNumber(configUniverseIds, "Labs"),
}

function Build.Build(place: PlaceName, shouldPublish: boolean?): ()
	local API_KEY = Env.APIKEY or error("Missing APIKEY in .env")
	local placeId = Build.PLACE_IDS[place]

	local universeId = if place == "Labs" then UNIVERSE_IDS.Labs else UNIVERSE_IDS.Main

	local PROJECT_FILE_PATH = "build.project.json"

	local game = BuildLib(NAME, PROJECT_FILE_PATH)

	local serviceProperties: {[string]: {[string]: any}} = {
		Lighting = {
			LightingStyle = (roblox :: any).Enum.LightingStyle.Soft, -- no type def exists for Enum, but it does exist
			PrioritizeLightingQuality = true,
		},
		Players = {
			BanningEnabled = place ~= "Labs",
		},
		AssetService = {
			AllowInsertFreeAssets = place == "Labs",
		},
	}

	for serviceName, properties in serviceProperties do
		local service = game:GetService(serviceName)
		for property, value in properties do
			service[property] = value
		end
	end

	local result = roblox.serializePlace(game)

	fs.writeFile(NAME, result)

	print(`Built {NAME} for {place} place.`)

	if not shouldPublish then
		return
	end

	local response = net.request({
		url = BASE_URL:gsub("{universeId}", tostring(universeId)):gsub("{placeId}", tostring(placeId)),
		method = "POST",
		headers = {
			["x-api-key"] = API_KEY,
			["Content-Type"] = "application/octet-stream",
		},
		body = result,
	})

	assert(response.ok, `Failed to upload {NAME}: {response.body}`)
	print(`Uploaded {NAME} with version: {serde.decode("json", response.body).versionNumber} to {place} place.`)
end

return table.freeze(Build)