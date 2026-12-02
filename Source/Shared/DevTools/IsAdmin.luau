local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Config = require(ReplicatedStorage.Config)
local ActivePlace = require(ReplicatedStorage.Shared.ActivePlace)

local function isAdmin(user: number | Player): ()
	local id = if typeof(user) == "Instance" then user.UserId else user
	return table.find(Config.admins, id) or (id < 0 and Config.are_negative_user_ids_admin and RunService:IsStudio()) or (ActivePlace.is_sandboxed and workspace:GetAttribute("ServerHost") == id)
end

return isAdmin