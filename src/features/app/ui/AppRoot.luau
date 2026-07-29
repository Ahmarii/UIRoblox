--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local vide = require(ReplicatedStorage.Packages.vide)

local create = vide.create
local mount = vide.mount

local AppRoot = {}

function AppRoot.render(): ScreenGui
	return create("ScreenGui")({
		Name = "UIRobloxApp",
		ResetOnSpawn = false,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,

		[1] = create("Frame")({
			Name = "Canvas",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0.5, 0.5),
			Size = UDim2.fromOffset(420, 240),
			BackgroundColor3 = Color3.fromRGB(20, 24, 31),
			BorderSizePixel = 0,

			[1] = create("UICorner")({
				CornerRadius = UDim.new(0, 16),
			}),

			[2] = create("TextLabel")({
				Name = "Title",
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(24, 20),
				Size = UDim2.new(1, -48, 0, 30),
				Font = Enum.Font.GothamBold,
				Text = "UIRoblox Sandbox",
				TextColor3 = Color3.fromRGB(245, 247, 250),
				TextSize = 24,
				TextXAlignment = Enum.TextXAlignment.Left,
			}),

			[3] = create("TextLabel")({
				Name = "Body",
				BackgroundTransparency = 1,
				Position = UDim2.fromOffset(24, 64),
				Size = UDim2.new(1, -48, 0, 72),
				Font = Enum.Font.Gotham,
				Text = "Rojo, Wally, Vide, Charm, Ripple, and UI Labs are wired. Start building in src/features/app/ui/AppRoot.luau.",
				TextColor3 = Color3.fromRGB(190, 198, 210),
				TextSize = 16,
				TextWrapped = true,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextYAlignment = Enum.TextYAlignment.Top,
			}),
		}),
	})
end

function AppRoot.mount(parent: Instance)
	return mount(AppRoot.render, parent)
end

return AppRoot
