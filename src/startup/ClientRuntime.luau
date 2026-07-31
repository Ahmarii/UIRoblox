--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")

local AppRoot = require(ReplicatedStorage.Source.Features.App.UI.AppRoot)
local ClientRuntime = {}
local mountedCleanup = nil :: (() -> ())?

function ClientRuntime.start()

	local oldStarterLayout = StarterGui:FindFirstChild("AssetLayout")
	if oldStarterLayout ~= nil then
		oldStarterLayout:Destroy()
	end

	local player = Players.LocalPlayer
	local playerGui = player:WaitForChild("PlayerGui")

	local oldLayout = playerGui:FindFirstChild("AssetLayout")
	if oldLayout ~= nil then
		oldLayout:Destroy()
	end

	local existingApp = playerGui:FindFirstChild("UIRobloxApp")
	if existingApp ~= nil then
		existingApp:Destroy()
	end

	if mountedCleanup ~= nil then
		mountedCleanup()
		mountedCleanup = nil
	end

	mountedCleanup = AppRoot.mount(playerGui)
end

return ClientRuntime

