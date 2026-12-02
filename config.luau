export type Config = {
	universes: {[string]: {
		id: number,
		is_sandboxed: boolean,
	}?},

	places: {[string]: {
		id: number,
		universe: string,
		has_watermark: boolean,
	}?},

	other_places: {[string]: {
		id: number,
	}?},

	dev_place: string,
	sandbox_requires_private_server: boolean,

	badges: {[string]: number?},
	gamepasses: {[string]: number?},
	admins: {number},

	are_negative_user_ids_admin: boolean,

	file_name: string,
	stylised_name: string,
	ascii_art: string,

	sdk_uploader_url: string,

	sdk_assets: {
		maps: {[string]: number?},
		gamemodes: {[string]: number?},

		items: number,
		assets: number,
		interactables: number,

		api: number,
	},
}

local config: Config = table.freeze({
	-- You may add or remove universes as needed
	universes = {
		Main = {
			id = 1031123722,
			is_sandboxed = false,
		},

		Labs = {
			id = 8817594273,
			is_sandboxed = true,
		},
	},

	-- You may add or remove other places as needed.
	-- These show up in settings as other games that players can join,
	-- or can be joined via console commands.
	other_places = {
		Imperium = {
			id = 110109018598423,
		},
	},

	-- You may add or remove places as needed.
	-- These can be joined in the settings menu or via console commands.
	places = {
		Main = {
			id = 2848381272,
			universe = "Main",
			has_watermark = false,
		},

		Test = {
			id = 70750259318059,
			universe = "Main",
			has_watermark = true,
		},

		Labs = {
			id = 118757439615813,
			universe = "Labs",
			has_watermark = true,
		},
	},

	-- The configuration used when "Start Developing" is selected in the dev suite
	dev_place = "Labs",

	-- If enabled, sandboxed universes cannot be joined without a private server
	sandbox_requires_private_server = true,

	-- Badges are referenced by name in code.
	-- Removing an entry here will prevent it from being awarded.
	badges = {
		["Tester Town"] = 2136698808,
	},

	-- Gamepasses are referenced by name in code.
	-- Removing an entry here will prevent tge gamepass from being used.
	gamepasses = {
		["Sound Player"] = 1841589925,
	},

	-- A list of user IDs to grant full admin perms (in the console).
	admins = {
		965735486,
	},

	-- If enabled, negative user IDs will be made admin, but only in Studio.
	-- Negative user IDs are used when running multiple test clients in Studio.
	-- Historically they were also assigned to guest accounts.
	are_negative_user_ids_admin = true,

	-- Maps an SDK asset to its published ID.
	-- Maps and gamemodes can be added or removed as needed,
	-- the other assets are special-cased in the dev suite code.

	-- Set an asset ID to 0 to create a new asset.
	-- The new asset ID will be output when running Publish SDK Asset
	-- in the dev suite. You may then update the asset ID here.
	sdk_assets = {
		maps = {
			TestMap = 109123324659232,
			Facility = 126472909699829,
			Sukirizoto = 121790724497492,
			Skylands = 109269001994028,
			Shipment = 111376337891096,
			Skeld = 94677942107411,
			Asylum = 93744135881809,
			International = 111754873876743,
		},

		gamemodes = {
			Traitor = 119447016204491,
			Framed = 139092719483295,
			Elimination = 81237358985439,
			PropHunt = 108921425683278,
			FloodEscape = 75479763575801,
		},

		items = 81535955487145,
		assets = 104086335415869,
		interactables = 114739037638623,

		api = 117390899198330,
	},

	-- The base URL for the uploader. Must end with a slash.
	sdk_uploader_url = "https://traitor-uploader.gurkz.me/",

	-- The file name to use when building.
	file_name = "Traitor.rbxl",

	-- The stylised name to show in various menus.
	stylised_name = "Traitor!",

	-- Some fun ascii art to show in the dev suite :)
	ascii_art = [[
|-----------------------------------------------------------------------|
|                                                                       |
|  _______   _____               _____   _______    ____    _____    _  |
| |__   __| |  __ \      /\     |_   _| |__   __|  / __ \  |  __ \  | | |
|    | |    | |__) |    /  \      | |      | |    | |  | | | |__) | | | |
|    | |    |  _  /    / /\ \     | |      | |    | |  | | |  _  /  | | |
|    | |    | | \ \   / ____ \   _| |_     | |    | |__| | | | \ \  |_| |
|    |_|    |_|  \_\ /_/    \_\ |_____|    |_|     \____/  | |  \_| (_) |
|                                                                       |
|-----------------------------------------------------------------------|
]],
})

return config