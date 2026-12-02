local AssetService = game:GetService("AssetService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ActivePlace = require(ReplicatedStorage.Shared.ActivePlace)
local CheckAssetPermission = require(script.Parent.CheckAssetPermission)
local RoundHandler = require(script.Parent.Parent.RoundHandler)

local module = {}

function module.LoadBoss(assetId: number): ()
	if not ActivePlace.is_sandboxed then
		error("Custom bosses are only available in sandbox.")
	end

	CheckAssetPermission(assetId)

	local bossScript = AssetService:LoadAssetAsync(assetId):FindFirstChildWhichIsA("Instance")
	if not bossScript then
		error("Asset is not a valid boss")
	end

	bossScript.Sandboxed = false

	local round = RoundHandler.Round()

	local bosses: Instance = round:GetMap().Structure:FindFirstChild("Bosses") or Instance.new("Configuration")
	if not bosses.Parent then
		bosses.Name = "Bosses"
		bosses.Parent = round:GetMap().Structure
	end

	local existingBoss = bosses:FindFirstChild(bossScript.Name)
	if existingBoss then
		existingBoss:Destroy()
	end

	bossScript.Parent = bosses
	RoundHandler.Round():LoadBoss((require)(bossScript))
end

return table.freeze(module)