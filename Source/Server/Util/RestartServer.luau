local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local ServerStorage = game:GetService("ServerStorage")
local ProfileManager = require(ServerScriptService.PlayerData.ProfileManager)
local SafeTeleport = require(ReplicatedStorage.Shared.Util.SafeTeleport)

-- Ideally, this would create a new server that can be publically joinable.
-- AFAICT this isn't possible, options are join ANY server or join a new reserved server.

local options = Instance.new("TeleportOptions")
options.ReservedServerId = HttpService:GenerateGUID(false)

return function(timeDelay: number)
    if ServerStorage:GetAttribute("ServerLocked") then
        return
    end
    ServerStorage:SetAttribute("ServerLocked", true)
    ProfileManager.ReleaseAllProfiles()
    task.delay(timeDelay, SafeTeleport, game.PlaceId, Players:GetPlayers(), options)
end