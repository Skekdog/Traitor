local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")

local ActivePlace = require(ReplicatedStorage.Shared.ActivePlace)
local UIManager = require(ReplicatedStorage.Shared.Interface.UILib.UIManager)

require(script.Parent.Welcome)
require(script.Parent.GameState.CalledToCorpse)
require(script.Parent.Chat.ChatPrefix)
require(script.Parent.Chat.QuickChat.QuickChatUI)
require(script.Parent.Chat.ChatWindow)
require(script.Parent.Chat.TeamChat)
require(script.Parent.ServerBrowser)
require(script.Parent.Gamepad.MenuPicker)
require(script.Parent.Gamepad.ActionPicker)

for _, v in script.Parent.GameState:GetChildren() do
	if v:IsA("ModuleScript") then
		(require)(v)
	end
end

StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Health, false)

if ActivePlace.place.has_watermark then
	local ui = UIManager.RegisterUI(UIManager.UnregisteredUIs.Watermark) :: UIManager.UI & {Object: typeof(UIManager.UnregisteredUIs.Watermark)}
	ui.Object.Text = ActivePlace.name
	ui:ToggleVisible(true)
end

return nil