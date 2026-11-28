local fs = require("@lune/fs")
local PublishSDKAsset = require("./PublishSDKAsset")
local GenerateAPITypeStubs = require("./GenerateAPITypeStubs")

local GAMEMODES_PATH = "Source/Shared/GameDefinition/Gamemodes"
local ITEMS_PATH = "Source/Shared/GameDefinition/Items"
local MAPS_PATH = "Assets/Maps"
local ASSETS_PATH = "Assets/Shared"
local INTERACTABLES_PATH = "Source/Shared/GameDefinition/Interactables"

local config = require("./Config")
local configAssets = config.ReadMap(config.Root, "sdk_assets")

local assets: PublishSDKAsset.AssetsTable = {
	Map = {
		TestMap = config.ReadNumber(configAssets, "TestMap") or 0,
		Facility = config.ReadNumber(configAssets, "Facility") or 0,

		GetPath = function(name: string): string
			local mapPath = MAPS_PATH .. "/" .. name .. ".rbxm"
			assert(fs.isFile(mapPath), "Map file not found")

			return mapPath
		end,
	},

	Gamemode = {
		Traitor = config.ReadNumber(configAssets, "Traitor") or 0,
		Framed = config.ReadNumber(configAssets, "Framed") or 0,
		Elimination = config.ReadNumber(configAssets, "Elimination") or 0,
		PropHunt = config.ReadNumber(configAssets, "PropHunt") or 0,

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

	Items = config.ReadNumber(configAssets, "Items") or 0,
	Assets = config.ReadNumber(configAssets, "Assets") or 0,
	Interactables = config.ReadNumber(configAssets, "Interactables") or 0,

	API = config.ReadNumber(configAssets, "API") or 0,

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
	end
}

return table.freeze(assets)