--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local UILabs = require(ReplicatedStorage.Packages["ui-labs"])
local vide = require(ReplicatedStorage.Packages.vide)
local AppRoot = require(script.Parent.AppRoot)

return UILabs.CreateVideStory({
	vide = vide,
	controls = {},
}, function(_props)
	return AppRoot.renderContent()
end)
