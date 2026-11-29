local serde = require("@lune/serde")
local fs = require("@lune/fs")
local process = require("@lune/process")

local CONFIG_FILE = "config.json"
local configExists = fs.isFile(CONFIG_FILE)

type JSONKey = string | number
type JSONMap = {[string]: JSONValue}
type JSONArray = {JSONValue}
type JSONTable = {[string | number]: JSONValue}
type JSONValue = JSONTable | boolean | number | string

local Config = {}

-- Indexing a nil value returns an empty table so as to not crash the entire thing.
-- Cba to be properly type safe about this...

function Config.ReadNumber(tbl: JSONTable, key: JSONKey): number?
    local value = tbl[key]
    if typeof(value) == "number" then
        return value
    else
        warn("Invalid value for " .. key)
        return nil
    end
end

function Config.ReadString(tbl: JSONTable, key: JSONKey): string?
    local value = tbl[key]
    if typeof(value) == "string" then
        return value
    else
        warn("Invalid value for " .. key)
        return nil
    end
end

function Config.ReadArray(tbl: JSONTable, key: JSONKey): JSONArray?
    local value = tbl[key]
    if typeof(value) == "table" and typeof((next(tbl))) ~= "string" then
        return value :: JSONArray
    else
        warn("Invalid value for " .. key)
        return nil
    end
end

function Config.ReadMap(tbl: JSONTable, key: JSONKey): JSONMap
    local value = tbl[key]
    if typeof(value) == "table" and typeof((next(tbl))) ~= "number" then
        return value :: JSONMap
    else
        warn("Invalid value for " .. key)
        return {}
    end
end

function Config.ReadBoolean(tbl: JSONTable, key: JSONKey): boolean?
    local value = tbl[key]
    if typeof(value) == "boolean" then
        return value
    else
        warn("Invalid value for " .. key)
        return nil
    end
end

Config.Root = {}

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

if typeof(config) ~= "table" then
	warn(`Failed to read {CONFIG_FILE}. Expected table-like JSON.`)
	return Config
end

local function deepFreeze(tbl: {}): ()
	for _, value in tbl do
		if typeof(value) == "table" then
			deepFreeze(value :: {})
		end
	end

	table.freeze(tbl)
end

deepFreeze(config)

Config.Root = config

return table.freeze(Config)