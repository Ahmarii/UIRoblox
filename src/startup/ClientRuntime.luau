--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local AppRoot = require(ReplicatedStorage.Source.Features.App.UI.AppRoot)
local ClientRuntime = {}

function ClientRuntime.start()
	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui")
	AppRoot.mount(playerGui)
end

return ClientRuntime
