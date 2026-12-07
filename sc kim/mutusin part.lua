local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "Gui"
Gui.Parent = gethui()
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Main Frame
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 320, 0, 270)
Main.Position = UDim2.new(0.5, -160, 0.5, -135)
Main.BackgroundColor3 = Color3.fromRGB(30,30,35)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius = UDim.new(0,8)

-- Title
local Label = Instance.new("TextLabel", Main)
Label.Size = UDim2.new(1,0,0,40)
Label.BackgroundColor3 = Color3.fromRGB(40,40,45)
Label.Text = "Bring Parts V3 By TengeMan"
Label.TextColor3 = Color3.new(1,1,1)
Label.Font = Enum.Font.GothamBold
Label.TextSize = 16
Label.BorderSizePixel = 0
Instance.new("UICorner", Label).CornerRadius = UDim.new(0,8)

-- Player Box
local Box = Instance.new("TextBox", Main)
Box.Size = UDim2.new(0.85,0,0,40)
Box.Position = UDim2.new(0.075,0,0.28,0)
Box.PlaceholderText = "Player here"
Box.Text = ""
Box.BackgroundColor3 = Color3.fromRGB(45,45,50)
Box.TextColor3 = Color3.new(1,1,1)
Box.Font = Enum.Font.GothamSemibold
Box.TextSize = 14
Box.BorderSizePixel = 0
Instance.new("UICorner", Box).CornerRadius = UDim.new(0,6)

-- Toggle Button
local Button = Instance.new("TextButton", Main)
Button.Size = UDim2.new(0.85,0,0,45)
Button.Position = UDim2.new(0.075,0,0.48,0)
Button.Text = "Bring | Off"
Button.BackgroundColor3 = Color3.fromRGB(0,120,215)
Button.TextColor3 = Color3.new(1,1,1)
Button.Font = Enum.Font.GothamBold
Button.TextSize = 16
Button.BorderSizePixel = 0
Instance.new("UICorner", Button).CornerRadius = UDim.new(0,6)

-- Delay Box
local DelayBox = Instance.new("TextBox", Main)
DelayBox.Size = UDim2.new(0.25,0,0,35)
DelayBox.Position = UDim2.new(0.075,0,0.70,0)
DelayBox.PlaceholderText = "Delay (s)"
DelayBox.Text = "1"
DelayBox.BackgroundColor3 = Color3.fromRGB(45,45,50)
DelayBox.TextColor3 = Color3.new(1,1,1)
DelayBox.Font = Enum.Font.Gotham
DelayBox.TextSize = 14
DelayBox.BorderSizePixel = 0
Instance.new("UICorner", DelayBox).CornerRadius = UDim.new(0,6)

-- Everyone Button
local EveryoneButton = Instance.new("TextButton", Main)
EveryoneButton.Size = UDim2.new(0.55,0,0,35)
EveryoneButton.Position = UDim2.new(0.35,0,0.70,0)
EveryoneButton.Text = "Bring Parts to Everyone"
EveryoneButton.BackgroundColor3 = Color3.fromRGB(255,200,0)
EveryoneButton.TextColor3 = Color3.new(1,1,1)
EveryoneButton.Font = Enum.Font.GothamBold
EveryoneButton.TextSize = 14
EveryoneButton.BorderSizePixel = 0
Instance.new("UICorner", EveryoneButton).CornerRadius = UDim.new(0,6)

-- Toggle GUI
local visible = true
UserInputService.InputBegan:Connect(function(i,gp)
	if i.KeyCode == Enum.KeyCode.RightControl and not gp then
		visible = not visible
		Main.Visible = visible
	end
end)

-- Network setup
local Folder = Instance.new("Folder", Workspace)
local Part = Instance.new("Part", Folder)
local Attachment1 = Instance.new("Attachment", Part)
Part.Anchored = true
Part.CanCollide = false
Part.Transparency = 1

local LocalPlayer = Players.LocalPlayer
local character
local targetPart
local blackHoleActive = false
local DescendantAddedConnection
local forcedParts = {}

getgenv().Network = getgenv().Network or {
	BaseParts = {},
	Velocity = Vector3.new(14,14,14)
}

RunService.Heartbeat:Connect(function()
	sethiddenproperty(LocalPlayer,"SimulationRadius",math.huge)
	for _,p in ipairs(Network.BaseParts) do
		if p:IsDescendantOf(Workspace) then
			p.Velocity = Network.Velocity
		end
	end
end)

local function ForcePart(v)
if forcedParts[v] then return end
    -- Skip if it's a tool handle or part of a tool/character
    if v:IsA("BasePart") and not v.Anchored and 
       not v.Parent:FindFirstChildOfClass("Humanoid") and 
       not v.Parent:FindFirstChild("Head") and 
       v.Name ~= "Handle" and 
       not v.Parent:IsA("Tool") and 
       not v.Parent:IsA("HopperBin") then
        
        for _, x in ipairs(v:GetChildren()) do
            if x:IsA("BodyMover") or x:IsA("RocketPropulsion") then
                x:Destroy()
            end
        end
        
        if v:FindFirstChild("Attachment") then
            v:FindFirstChild("Attachment"):Destroy()
        end
        if v:FindFirstChild("AlignPosition") then
            v:FindFirstChild("AlignPosition"):Destroy()
        end
        if v:FindFirstChild("Torque") then
            v:FindFirstChild("Torque"):Destroy()
        end
        
        v.CanCollide = false
        local Torque = Instance.new("Torque", v)
        Torque.Torque = Vector3.new(100000, 100000, 100000)
        local AlignPosition = Instance.new("AlignPosition", v)
        local Attachment2 = Instance.new("Attachment", v)
        Torque.Attachment0 = Attachment2
        AlignPosition.MaxForce = math.huge
        AlignPosition.MaxVelocity = math.huge
        AlignPosition.Responsiveness = 200
        AlignPosition.Attachment0 = Attachment2
        AlignPosition.Attachment1 = Attachment1
forcedParts[v] = true
    end
end

local function toggleBlackHole()
	blackHoleActive = not blackHoleActive
	Button.Text = blackHoleActive and "Bring | On" or "Bring | Off"
	Button.BackgroundColor3 = blackHoleActive and Color3.fromRGB(0,180,0) or Color3.fromRGB(0,120,215)

	if blackHoleActive then
		for _,v in ipairs(Workspace:GetDescendants()) do
			ForcePart(v)
		end
		
		DescendantAddedConnection = Workspace.DescendantAdded:Connect(ForcePart)
		
		RenderConnection = RunService.RenderStepped:Connect(function()
	if not blackHoleActive then return end

	-- Follow player
	if targetPart and targetPart.Parent then
		Attachment1.WorldCFrame = targetPart.CFrame
	end

	-- Scan Workspace for any new parts
	for _, v in ipairs(Workspace:GetDescendants()) do
		ForcePart(v)
	end
end)
	else
		if DescendantAddedConnection then
	DescendantAddedConnection:Disconnect()
	DescendantAddedConnection = nil
end
if RenderConnection then
	RenderConnection:Disconnect()
	RenderConnection = nil
end
forcedParts = {}
	end
end

local function getPlayer(name)
	name = name:lower()
	for _,p in ipairs(Players:GetPlayers()) do
		if p.Name:lower():find(name) or p.DisplayName:lower():find(name) then
			return p
		end
	end
end

local selectedPlayer

Box.FocusLost:Connect(function(enter)
	if enter then
		selectedPlayer = getPlayer(Box.Text)
		if selectedPlayer then
			Box.Text = selectedPlayer.Name
		end
	end
end)

Button.MouseButton1Click:Connect(function()
	if selectedPlayer then
		character = selectedPlayer.Character or selectedPlayer.CharacterAdded:Wait()
		targetPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso")
		if targetPart then
			toggleBlackHole()
		end
	end
end)

-- Bring to everyone with delay
EveryoneButton.MouseButton1Click:Connect(function()
	local delayValue = tonumber(DelayBox.Text) or 1
	delayValue = math.clamp(delayValue, 0, 10)

	for _,plr in ipairs(Players:GetPlayers()) do
		if plr ~= LocalPlayer then
			character = plr.Character or plr.CharacterAdded:Wait()
			targetPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso")
			if targetPart then
				toggleBlackHole()
				task.wait(delayValue)
				if blackHoleActive then
					toggleBlackHole()
				end
			end
		end
	end
end)