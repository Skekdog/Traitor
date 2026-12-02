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

	sdk_assets: {
		maps: {[string]: number?},
		gamemodes: {[string]: number?},

		items: number,
		assets: number,
		interactables: number,

		api: number,
	},
}

local config: Config = table.freeze {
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

	other_places = {
		Imperium = {
			id = 110109018598423,
		},
	},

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

	dev_place = "labs",
	sandbox_requires_private_server = true,

	badges = {
		["Tester Town"] = 2136698808,
	},

	gamepasses = {
		["Sound Player"] = 1841589925,
	},

	admins = {
		965735486,
	},

	are_negative_user_ids_admin = true,

	sdk_assets = {
		maps = {
			TestMap = 109123324659232,
			Facility = 126472909699829,
		},

		gamemodes = {
			Traitor = 119447016204491,
			Framed = 139092719483295,
			Elimination = 81237358985439,
			PropHunt = 108921425683278,
		},

		items = 81535955487145,
		assets = 104086335415869,
		interactables = 114739037638623,

		api = 117390899198330,
	},

	file_name = "Traitor.rbxl",
	stylised_name = "Traitor!",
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
}

return config