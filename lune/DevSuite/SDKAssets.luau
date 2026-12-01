local fs = require("@lune/fs")
local PublishSDKAsset = require("./PublishSDKAsset")
local GenerateAPITypeStubs = require("./GenerateAPITypeStubs")

local GAMEMODES_PATH = "Source/Shared/GameDefinition/Gamemodes"
local ITEMS_PATH = "Source/Shared/GameDefinition/Items"
local MAPS_PATH = "Assets/Maps"
local ASSETS_PATH = "Assets/Shared"
local INTERACTABLES_PATH = "Source/Shared/GameDefinition/Interactables"

local config = require("@config")

local assets: PublishSDKAsset.AssetsTable = {
	Map = {
		GetPath = function(name: string): string
			local mapPath = MAPS_PATH .. "/" .. name .. ".rbxm"
			assert(fs.isFile(mapPath), "Map file not found")

			return mapPath
		end,
	},

	Gamemode = {
		GetPath = function(name): string
			local gamemodePath = GAMEMODES_PATH .. "/" .. name

			if fs.isDir(gamemodePath) then
				return gamemodePath
			elseif fs.isFile(gamemodePath .. ".luau") then
				return gamemodePath .. ".luau"
			end

			error("Gamemode file not found")
		end
	},

	Items = config.sdk_assets.items,
	Assets = config.sdk_assets.assets,
	Interactables = config.sdk_assets.interactables,

	API = config.sdk_assets.api,

	GetPath = function(name): string
		if name == "Items" then
			return ITEMS_PATH
		elseif name == "Assets" then
			return ASSETS_PATH
		elseif name == "Interactables" then
			return INTERACTABLES_PATH
		elseif name == "API" then
			local path = GenerateAPITypeStubs.CreateFile()
			return path
		end

		error("Invalid asset")
	end,

	Cleanup = function(name): ()
		if name == "API" then
			GenerateAPITypeStubs.RemoveFile()
		end
	end,
}

for map, id in config.sdk_assets.maps do
	(assets.Map :: any)[map] = id
end

for gamemode, id in config.sdk_assets.gamemodes do
	(assets.Gamemode :: any)[gamemode] = id
end

print(assets)

return table.freeze(assets)