local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local currentPlayer = nil

local function createRoundedRect(x, y, w, h, color)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, w, 0, h)
	frame.Position = UDim2.new(0, x, 0, y)
	frame.BackgroundColor3 = color
	frame.BorderSizePixel = 0
	frame.Parent = nil
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 10)
	corner.Parent = frame
	return frame
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FEAdminPanel"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = createRoundedRect(0, 0, 460, 560, Color3.fromRGB(30, 30, 30))
mainFrame.Position = UDim2.new(0.5, -230, 0.5, -280)
mainFrame.Parent = screenGui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "FE Admin Panel"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 30, 0, 30)
closeBtn.Position = UDim2.new(1, -35, 0, 10)
closeBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.new(1, 1, 1)
closeBtn.TextScaled = true
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = mainFrame
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeBtn

local function toggleGui()
	mainFrame.Visible = not mainFrame.Visible
end

closeBtn.MouseButton1Click:Connect(toggleGui)

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 30, 0, 30)
minimizeBtn.Position = UDim2.new(1, -70, 0, 10)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 180, 0)
minimizeBtn.Text = "−"
minimizeBtn.TextColor3 = Color3.new(1, 1, 1)
minimizeBtn.TextScaled = true
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = mainFrame
local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 8)
minCorner.Parent = minimizeBtn

local function toggleMinimize()
	if mainFrame.Size.Y.Offset == 560 then
		TweenService:Create(mainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 460, 0, 60)}):Play()
	else
		TweenService:Create(mainFrame, TweenInfo.new(0.3), {Size = UDim2.new(0, 460, 0, 560)}):Play()
	end
end

minimizeBtn.MouseButton1Click:Connect(toggleMinimize)

local openBtn = Instance.new("TextButton")
openBtn.Size = UDim2.new(0, 80, 0, 40)
openBtn.Position = UDim2.new(0.5, -40, 1, 20)
openBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
openBtn.Text = "OPEN"
openBtn.TextColor3 = Color3.new(1, 1, 1)
openBtn.TextScaled = true
openBtn.Font = Enum.Font.GothamBold
openBtn.Parent = screenGui
local openCorner = Instance.new("UICorner")
openCorner.CornerRadius = UDim.new(0, 8)
openCorner.Parent = openBtn

local dragging = false
local dragStart
local startPos

mainFrame.InputBegan:Connect(function(input
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = mainFrame.Position
	end
end)

UserInputService.InputChanged:Connect(function(input
	if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local delta = input.Position - dragStart
		mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

UserInputService.InputEnded:Connect(function(input
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = false
	end
end)

local playerListFrame = createRoundedRect(20, 70, 300, 180, Color3.fromRGB(45, 45, 45))
playerListFrame.Parent = mainFrame
local playerListCorner = Instance.new("UICorner")
playerListCorner.CornerRadius = UDim.new(0, 8)
playerListCorner.Parent = playerListFrame

local playerList = Instance.new("ScrollingFrame")
playerList.Size = UDim2.new(1, -10, 1, -10)
playerList.Position = UDim2.new(0, 5, 0, 5)
playerList.BackgroundTransparency = 1
playerList.ScrollBarThickness = 6
playerList.Parent = playerListFrame

local uiListLayout = Instance.new("UIListLayout")
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.Padding = UDim.new(0, 4)
uiListLayout.Parent = playerList

local function refreshPlayers()
	playerList:ClearAllChildren()
	playerList.CanvasSize = UDim2.new(0, 0, 0, 0)
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr \~= player then
			local btn = Instance.new("TextButton")
			btn.Size = UDim2.new(1, -8, 0, 40)
			btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
			btn.Text = plr.Name
			btn.TextColor3 = Color3.new(1, 1, 1)
			btn.TextScaled = true
			btn.Font = Enum.Font.Gotham
			btn.Parent = playerList
			local btnCorner = Instance.new("UICorner")
			btnCorner.CornerRadius = UDim.new(0, 6)
			btnCorner.Parent = btn

			btn.MouseButton1Click:Connect(function()
				currentPlayer = plr
				for _, child in ipairs(playerList:GetChildren()) do
					if child:IsA("TextButton") then
						child.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
					end
				end
				btn.BackgroundColor3 = Color3.fromRGB(90, 90, 90)
			end)
		end
	end
	uiListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		playerList.CanvasSize = UDim2.new(0, 0, 0, uiListLayout.AbsoluteContentSize.Y)
	end)
end

refreshPlayers()
Players.PlayerAdded:Connect(refreshPlayers)
Players.PlayerRemoving:Connect(refreshPlayers)

local function addButton(text, yPos, color)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0, 340, 0, 50)
	btn.Position = UDim2.new(0.5, -170, 0, yPos)
	btn.BackgroundColor3 = color or Color3.fromRGB(60, 60, 60)
	btn.Text = text
	btn.TextColor3 = Color3.new(1, 1, 1)
	btn.TextScaled = true
	btn.Font = Enum.Font.GothamBold
	btn.Parent = mainFrame
	local btnCorner = Instance.new("UICorner")
	btnCorner.CornerRadius = UDim.new(0, 8)
	btnCorner.Parent = btn
	return btn
end

addButton("Kill All", 100, Color3.fromRGB(220, 50, 50))
addButton("Kill Aura", 160, Color3.fromRGB(220, 50, 50))
addButton("Kick Player", 220, Color3.fromRGB(220, 50, 50))
addButton("Jail", 280, Color3.fromRGB(255, 200, 50))
addButton("No Jail", 340, Color3.fromRGB(100, 255, 100))
addButton("Fling", 400, Color3.fromRGB(255, 100, 100))
addButton("No Fling", 460, Color3.fromRGB(100, 255, 100))
addButton("Freeze Player", 520, Color3.fromRGB(255, 255, 255))
addButton("No Freeze", 580, Color3.fromRGB(255, 255, 255))
addButton("Teleport Player", 640, Color3.fromRGB(100, 255, 255))

local function createJail(char)
	local root = char:WaitForChild("HumanoidRootPart")
	root.Anchored = true
	root.Transparency = 0.7
	root.Color = Color3.fromRGB(255, 0, 0)
	root.Size = Vector3.new(12, 12, 12)
	root.CFrame = root.CFrame + Vector3.new(0, 6, 0)
	root.CanCollide = true
	local jailHighlight = Instance.new("Highlight")
	jailHighlight.FillColor = Color3.fromRGB(255, 0, 0)
	jailHighlight.OutlineColor = Color3.new(1, 1, 1)
	jailHighlight.FillTransparency = 0.4
	jailHighlight.Parent = char
end

addButton("Jail", 280).MouseButton1Click:Connect(function()
	if currentPlayer then
		local char = currentPlayer.Character
		if char and char:FindFirstChild("HumanoidRootPart") then
			createJail(char)
		end
	end
end)

addButton("No Jail", 340).MouseButton1Click:Connect(function()
	if currentPlayer then
		local char = currentPlayer.Character
		if char and char:FindFirstChild("HumanoidRootPart") then
			local root = char.HumanoidRootPart
			root.Anchored = false
			root.Transparency = 0
			root.Color = Color3.fromRGB(255, 255, 255)
			root.Size = Vector3.new(2, 5, 1)
			root.CFrame = root.CFrame + Vector3.new(0, 5, 0)
		end
	end
end)

addButton("Fling", 400).MouseButton1Click:Connect(function()
	if currentPlayer then
		local char = currentPlayer.Character
		if char then
			local root = char:WaitForChild("HumanoidRootPart")
			local humanoid = char:WaitForChild("Humanoid")
			humanoid.PlatformStand = true
			for _, v in pairs(char:GetChildren()) do
				if v:IsA("BasePart") then v.CanCollide = false end
			end
			RunService.RenderStepped:Connect(function()
				if char then char:PivotTo(char:GetPivot() * CFrame.new(0, 0, 50)) end
			end)
		end
	end
end)

addButton("No Fling", 460).MouseButton1Click:Connect(function()
	if currentPlayer then
		local char = currentPlayer.Character
		if char then
			local root = char:WaitForChild("HumanoidRootPart")
			local humanoid = char:WaitForChild("Humanoid")
			humanoid.PlatformStand = false
			root.Anchored = false
			for _, v in pairs(char:GetChildren()) do
				if v:IsA("BasePart") then v.CanCollide = true end
			end
		end
	end
end)

addButton("Freeze Player", 520).MouseButton1Click:Connect(function()
	if currentPlayer then
		local char = currentPlayer.Character
		if char then
			local root = char:WaitForChild("HumanoidRootPart")
			root.Anchored = true
		end
	end
end)

addButton("No Freeze", 580).MouseButton1Click:Connect(function()
	if currentPlayer then
		local char = currentPlayer.Character
		if char then
			local root = char:WaitForChild("HumanoidRootPart")
			root.Anchored = false
		end
	end
end)

addButton("Kill All", 100).MouseButton1Click:Connect(function()
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr \~= player then
			local char = plr.Character
			if char then
				local hum = char:WaitForChild("Humanoid")
				hum.Health = 0
			end
		end
	end
end)

addButton("Kill Aura", 160).MouseButton1Click:Connect(function()
	if currentPlayer then
		local char = currentPlayer.Character
		if char then
			local hum = char:WaitForChild("Humanoid")
			hum.Health = 0
		end
	end
end)

addButton("Kick Player", 220).MouseButton1Click:Connect(function()
	if currentPlayer then
		Players:KickPlayer(currentPlayer, "Admin kick")
	end
end)

addButton("Teleport Player", 640).MouseButton1Click:Connect(function()
	if currentPlayer then
		local char = currentPlayer.Character
		if char then
			local root = char:WaitForChild("HumanoidRootPart")
			player.Character:WaitForChild("HumanoidRootPart").CFrame = root.CFrame * CFrame.new(0, 5, 0)
		end
	end
end)

openBtn.MouseButton1Click:Connect(function()
	refreshPlayers()
	mainFrame.Visible = true
end)
