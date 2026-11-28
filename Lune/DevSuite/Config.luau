local serde = require("@lune/serde")
local fs = require("@lune/fs")
local process = require("@lune/process")

local CONFIG_FILE = "config.json"
local configExists = fs.isFile(CONFIG_FILE)

type JSONValue = {[string]: {JSONValue} | {JSONValue} | boolean | number | string}

local Config = {}

local safeMeta = {
	__index = function()
		return {} :: JSONValue
	end
}

type Config = typeof(table.freeze(setmetatable({} :: JSONValue, safeMeta)))

-- Indexing a nil value returns an empty table so as to not crash the entire thing.
-- Cba to be properly type safe about this...

local default = table.freeze(setmetatable({}, safeMeta))

Config.Root = default

if not configExists then
	warn(`{process.cwd}{CONFIG_FILE} not found. Create it.`)
	return Config
end

local configContent = fs.readFile(CONFIG_FILE)
local success, config = pcall(serde.decode, "json" :: "json", configContent)

if not success then
	warn(`Failed to read {CONFIG_FILE}. Ensure it is valid JSON: {config}`)
	return Config
end

function Config.ReadNumber(tbl: Config, key: string): number?
	local value = tbl[key]
	return if typeof(value) == "number" then value else nil
end

function Config.ReadString(tbl: Config, key: string): string?
	local value = tbl[key]
	return if typeof(value) == "string" then value else nil
end

-- Note: have to check next key ~= "string", not next key == "number" because of empty arrays.
-- In that case, key would be nil
function Config.ReadArray(tbl: Config, key: string): {JSONValue}?
	local value = tbl[key]
	return if typeof(value) == "table" and typeof((next(tbl))) ~= "string" then (value :: unknown) :: {JSONValue} else nil
end

-- See note for ReadArray
function Config.ReadMap(tbl: Config, key: string): Config
	local value = tbl[key]
	return if typeof(value) == "table" and typeof((next(tbl))) ~= "number" then (value :: unknown) :: Config else default
end

function Config.ReadBoolean(tbl: Config, key: string): number?
	local value = tbl[key]
	return if typeof(value) == "number" then value else nil
end

local function deepFreeze(tbl: {}): ()
	for _, value in tbl do
		if typeof(value) == "table" then
			deepFreeze(value :: {})
		end
	end

	table.freeze(tbl)
end

setmetatable(config, safeMeta)
deepFreeze(config)

Config.Root = config

return table.freeze(Config)