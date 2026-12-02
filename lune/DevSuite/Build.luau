local fs = require("@lune/fs")
local net = require("@lune/net")
local serde = require("@lune/serde")
local roblox = require("@lune/roblox")
local BuildLib = require("@lib/BuildLib")
local Env = require("@lib/Env")

local BASE_URL = "https://apis.roblox.com/universes/v1/{universeId}/places/{placeId}/versions?versionType=Published"

local NAME = require("@placename")

local Build = {}

local config = require("@config")

function Build.Build(placeName: string, shouldPublish: boolean?): ()
	local place = assert(config.places[placeName], `Missing entry for place {placeName} in config.luau`)
	local placeId = place.id

	local universeName = place.universe
	local universe = assert(config.universes[universeName], `Missing entry for universe {universeName} in config.luau`)
	local universeId = universe.id

	local PROJECT_FILE_PATH = "build.project.json"

	local game = BuildLib(NAME, PROJECT_FILE_PATH)

	local serviceProperties: {[string]: {[string]: any}} = {
		Lighting = {
			LightingStyle = (roblox :: any).Enum.LightingStyle.Soft, -- no type def exists for Enum, but it does exist
			PrioritizeLightingQuality = true,
		},

		Players = {
			BanningEnabled = not universe.is_sandboxed,
		},

		AssetService = {
			AllowInsertFreeAssets = universe.is_sandboxed,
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

	print(`Built {NAME} for {placeName} place.`)

	if not shouldPublish then
		return
	end

	local API_KEY = Env.PUBLISH_API_KEY or error("Missing PUBLISH_API_KEY in .env")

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
	print(`Uploaded {NAME} with version: {serde.decode("json", response.body).versionNumber} to {placeName} place.`)
end

return table.freeze(Build)