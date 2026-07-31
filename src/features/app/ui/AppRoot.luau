--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Promise = require(ReplicatedStorage.Packages.Promise)
local vide = require(ReplicatedStorage.Packages.vide)

local create = vide.create
local mount = vide.mount
local source = vide.source
local spring = vide.spring
local action = vide.action

local AppRoot = {}

local BUTTON_SIZE = Vector2.new(182, 182)
local SWEEP_DURATION = 0.34
local SWEEP_DELAY = 0.07
local SWEEP_START = Vector2.new(-1.1, 0)
local SWEEP_END = Vector2.new(1.1, 0)

function AppRoot.renderContent(): Frame
	local isPressed = source(false)
	local buttonScale, configureButtonScale = spring(function()
		return if isPressed() then 1.08 else 1
	end, 0.15, 0.6)

	local releaseToken = 0

	local function releaseButton()
		if not isPressed() then
			return
		end

		isPressed(false)
		releaseToken += 1
		local token = releaseToken

		Promise.delay(0.12):andThen(function()
			if token ~= releaseToken or isPressed() then
				return
			end

			configureButtonScale({ impulse = 2.5 })
		end)
	end

	return create("Frame")({
		Name = "Root",
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),

		[1] = create("ImageLabel")({
			Name = "Image2",
			BackgroundTransparency = 1,
			Position = UDim2.new(UDim.new(0.5, 0), UDim.new(0.5, 13)),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Size = UDim2.fromOffset(220, 220),
			Image = "rbxassetid://134219784464167",
			ScaleType = Enum.ScaleType.Fit,
		}),

		[2] = create("Frame")({
			Name = "RotateFrame",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 0.6,
			ZIndex = 4,
			Rotation = spring(function()
				local randomRotation = math.random(-360, 360)
				return if isPressed() then randomRotation else randomRotation
			end, 1, 0.6),
			Position = UDim2.fromScale(0.5, 0.5),
			[1] = create("ImageLabel")({
				Name = "Image3",
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(0, 80),
				Size = UDim2.fromOffset(78, 78),
				Image = "rbxassetid://73821790209273",
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 4,
			}),
		}),

		[3] = create("Frame")({
			Name = "Image1Shell",
			AnchorPoint = Vector2.new(0.5, 0.5),
			BackgroundTransparency = 1,
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(BUTTON_SIZE.X, BUTTON_SIZE.Y),
			ZIndex = 2,

			[1] = create("ImageButton")({
				Name = "Image1Button",
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(BUTTON_SIZE.X, BUTTON_SIZE.Y),
				Image = "rbxassetid://127521576596042",
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 2,
				MouseButton1Down = function()
					isPressed(true)
				end,
				MouseButton1Up = function()
					releaseButton()
				end,
				MouseLeave = function()
					releaseButton()
				end,

				[1] = create("UIScale")({
					Scale = function()
						return buttonScale()
					end,
				}),

				[2] = create("Sound")({
					Name = "ClickSound",
					SoundId = "rbxassetid://120775155573180",
					Volume = 0.65,
					PlayOnRemove = false,
				}),

				[3] = create("UIAspectRatioConstraint")({
					AspectRatio = 1,
				}),
			}),

			[2] = create("ImageLabel")({
				Name = "Image1HighlightOverlay",
				AnchorPoint = Vector2.new(0.5, 0.5),
				BackgroundTransparency = 1,
				Position = UDim2.fromScale(0.5, 0.5),
				Size = UDim2.fromOffset(BUTTON_SIZE.X, BUTTON_SIZE.Y),
				Image = "rbxassetid://105550243206460",
				ImageTransparency = 0.08,
				ScaleType = Enum.ScaleType.Fit,
				ZIndex = 3,

				[1] = create("UIGradient")({
					Name = "SweepGradient",
					Color = ColorSequence.new({
						ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
						ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
					}),
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(0.34, 1),
						NumberSequenceKeypoint.new(0.5, 0.05),
						NumberSequenceKeypoint.new(0.66, 1),
						NumberSequenceKeypoint.new(1, 1),
					}),
					Rotation = -145,
					Offset = SWEEP_START,
				}),
			}),

			[3] = action(function(instance)
				local shell = instance :: Frame
				local button = shell:FindFirstChild("Image1Button")
				local overlay = shell:FindFirstChild("Image1HighlightOverlay")
				local sound = button and button:FindFirstChild("ClickSound")
				local gradient = overlay and overlay:FindFirstChild("SweepGradient")
				if button == nil or not button:IsA("ImageButton") then
					return
				end
				if overlay == nil or not overlay:IsA("ImageLabel") then
					return
				end
				if sound == nil or not sound:IsA("Sound") then
					return
				end
				if gradient == nil or not gradient:IsA("UIGradient") then
					return
				end

				local sweepElapsed = 0
				local sweepDelayElapsed = 0
				local sweeping = false

				local movement = RunService.RenderStepped:Connect(function(dt)
					if not sweeping then
						return
					end

					if sweepDelayElapsed < SWEEP_DELAY then
						sweepDelayElapsed += dt
						return
					end

					sweepElapsed += dt
					local alpha = math.clamp(sweepElapsed / SWEEP_DURATION, 0, 1)
					local easedAlpha = if alpha < 0.5
						then 0.5 * (1 - ((1 - (alpha * 2)) ^ 2))
						else 0.5 + (0.5 * (((alpha - 0.5) * 2) ^ 2))
					gradient.Offset = SWEEP_START:Lerp(SWEEP_END, easedAlpha)

					if alpha >= 1 then
						sweeping = false
						sweepDelayElapsed = 0
						gradient.Offset = SWEEP_START
					end
				end)

				button.Activated:Connect(function()
					sound:Play()
				end)

				button.MouseEnter:Connect(function()
					sweepElapsed = 0
					sweepDelayElapsed = 0
					sweeping = true
					gradient.Offset = SWEEP_START
				end)

				button.MouseLeave:Connect(function()
					sweeping = false
					sweepDelayElapsed = 0
					gradient.Offset = SWEEP_START
				end)

				shell.Destroying:Connect(function()
					movement:Disconnect()
				end)
			end),
		}),
	})
end

function AppRoot.render(): ScreenGui
	return create("ScreenGui")({
		Name = "UIRobloxApp",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		IgnoreGuiInset = true,

		[1] = AppRoot.renderContent(),
	})
end

function AppRoot.mount(parent: Instance)
	return mount(AppRoot.render, parent)
end

return AppRoot
