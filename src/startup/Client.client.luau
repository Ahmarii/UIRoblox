--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ClientRuntime = require(ReplicatedStorage.Source.StartUp.ClientRuntime)

ClientRuntime.start()
