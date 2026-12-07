local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")

-- [[ GUI SETUP ]] --
local Gui = Instance.new("ScreenGui")
Gui.Name = "Gui_Bring_Ultra"
Gui.Parent = gethui()
Gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 320, 0, 420) -- Diperbesar untuk menu mode
Main.Position = UDim2.new(0.5, -160, 0.5, -210)
Main.BackgroundColor3 = Color3.fromRGB(25,25,30)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = Gui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0,8)

local Label = Instance.new("TextLabel", Main)
Label.Size = UDim2.new(1,0,0,40)
Label.BackgroundColor3 = Color3.fromRGB(35,35,40)
Label.Text = "BRING ULTRA EDITION"
Label.TextColor3 = Color3.new(1,1,1)
Label.Font = Enum.Font.GothamBold
Label.TextSize = 16
Label.BorderSizePixel = 0
Instance.new("UICorner", Label).CornerRadius = UDim.new(0,8)

local Box = Instance.new("TextBox", Main)
Box.Size = UDim2.new(0.85,0,0,35)
Box.Position = UDim2.new(0.075,0,0.14,0)
Box.PlaceholderText = "Player name here"
Box.Text = ""
Box.BackgroundColor3 = Color3.fromRGB(45,45,50)
Box.TextColor3 = Color3.new(1,1,1)
Box.Font = Enum.Font.GothamSemibold
Box.TextSize = 14
Box.BorderSizePixel = 0
Instance.new("UICorner", Box).CornerRadius = UDim.new(0,6)

local Button = Instance.new("TextButton", Main)
Button.Size = UDim2.new(0.85,0,0,40)
Button.Position = UDim2.new(0.075,0,0.27,0)
Button.Text = "Bring | Off"
Button.BackgroundColor3 = Color3.fromRGB(0,120,215)
Button.TextColor3 = Color3.new(1,1,1)
Button.Font = Enum.Font.GothamBold
Button.TextSize = 16
Button.BorderSizePixel = 0
Instance.new("UICorner", Button).CornerRadius = UDim.new(0,6)

-- MODE SELECTOR
local ModeLabel = Instance.new("TextLabel", Main)
ModeLabel.Size = UDim2.new(0.85,0,0,20)
ModeLabel.Position = UDim2.new(0.075,0,0.40,0)
ModeLabel.Text = "Current Mode: Tornado"
ModeLabel.TextColor3 = Color3.fromRGB(200,200,200)
ModeLabel.BackgroundTransparency = 1
ModeLabel.Font = Enum.Font.Gotham
ModeLabel.TextSize = 12

local ModeButton = Instance.new("TextButton", Main)
ModeButton.Size = UDim2.new(0.85,0,0,40)
ModeButton.Position = UDim2.new(0.075,0,0.43,0)
ModeButton.Text = "Next Mode >>"
ModeButton.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
ModeButton.TextColor3 = Color3.new(1,1,1)
ModeButton.Font = Enum.Font.GothamBold
ModeButton.TextSize = 16
ModeButton.BorderSizePixel = 0
Instance.new("UICorner", ModeButton).CornerRadius = UDim.new(0,6)

local CutRopeButton = Instance.new("TextButton", Main)
CutRopeButton.Size = UDim2.new(0.85,0,0,40)
CutRopeButton.Position = UDim2.new(0.075,0,0.57,0)
CutRopeButton.Text = "Cut Ropes | Off"
CutRopeButton.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
CutRopeButton.TextColor3 = Color3.new(1,1,1)
CutRopeButton.Font = Enum.Font.GothamBold
CutRopeButton.TextSize = 16
CutRopeButton.BorderSizePixel = 0
Instance.new("UICorner", CutRopeButton).CornerRadius = UDim.new(0,6)

local DelayBox = Instance.new("TextBox", Main)
DelayBox.Size = UDim2.new(0.25,0,0,35)
DelayBox.Position = UDim2.new(0.075,0,0.75,0)
DelayBox.PlaceholderText = "Delay (s)"
DelayBox.Text = "1"
DelayBox.BackgroundColor3 = Color3.fromRGB(45,45,50)
DelayBox.TextColor3 = Color3.new(1,1,1)
DelayBox.Font = Enum.Font.Gotham
DelayBox.TextSize = 14
DelayBox.BorderSizePixel = 0
Instance.new("UICorner", DelayBox).CornerRadius = UDim.new(0,6)

local EveryoneButton = Instance.new("TextButton", Main)
EveryoneButton.Size = UDim2.new(0.55,0,0,35)
EveryoneButton.Position = UDim2.new(0.35,0,0.75,0)
EveryoneButton.Text = "Bring to Everyone"
EveryoneButton.BackgroundColor3 = Color3.fromRGB(255,200,0)
EveryoneButton.TextColor3 = Color3.new(1,1,1)
EveryoneButton.Font = Enum.Font.GothamBold
EveryoneButton.TextSize = 14
EveryoneButton.BorderSizePixel = 0
Instance.new("UICorner", EveryoneButton).CornerRadius = UDim.new(0,6)

-- [[ LOGIC ]] --
local LocalPlayer = Players.LocalPlayer
local targetPart
local blackHoleActive = false
local cutRopesActive = false
local forcedParts = {} 
local RenderConnection

-- Mode System
local modes = {"Tornado", "Sphere Cloud", "DNA Spiral", "Chaos Jump", "Pulse Ring"}
local currentModeIndex = 1

local tornadoRadius = 20 
local tornadoSpeed = 6   
local tornadoHeight = 12 

RunService.Heartbeat:Connect(function()
    sethiddenproperty(LocalPlayer, "SimulationRadius", math.huge)
    if blackHoleActive then
        for part, _ in pairs(forcedParts) do
            if part.Parent then part.Velocity = Vector3.new(0, 0.01, 0) end
        end
    end
end)

local function clearAllParts()
    for part, data in pairs(forcedParts) do
        if data.Align then data.Align:Destroy() end
        if data.Attachment then data.Attachment:Destroy() end
        if part:FindFirstChild("Torque") then part:FindFirstChild("Torque"):Destroy() end
    end
    forcedParts = {}
end

local function breakConstraints(part)
    for _, obj in ipairs(part:GetDescendants()) do
        if obj:IsA("RopeConstraint") or obj:IsA("Weld") or obj:IsA("WeldConstraint") or 
           obj:IsA("SpringConstraint") or obj:IsA("ManualWeld") or obj:IsA("Beam") then
            obj:Destroy()
        end
    end
end

local function ForcePart(v)
    if forcedParts[v] then return end
    if v:IsA("BasePart") and not v.Anchored and 
       not v.Parent:FindFirstChildOfClass("Humanoid") and 
       not v.Parent:FindFirstChild("Head") and 
       v.Name ~= "Handle" and not v.Parent:IsA("Tool") then
        
        if cutRopesActive then breakConstraints(v) end
        
        for _, x in ipairs(v:GetChildren()) do
            if x:IsA("BodyMover") or x:IsA("RocketPropulsion") then x:Destroy() end
        end
        
        v.CanCollide = false
        v.Velocity = Vector3.new(0, 5, 0) 
        
        local Torque = Instance.new("Torque", v)
        Torque.Torque = Vector3.new(100000, 100000, 100000)
        
        local AlignPosition = Instance.new("AlignPosition", v)
        local Attachment = Instance.new("Attachment", v)
        AlignPosition.Mode = Enum.PositionAlignmentMode.OneAttachment
        AlignPosition.Attachment0 = Attachment
        AlignPosition.MaxForce = math.huge
        AlignPosition.MaxVelocity = math.huge
        AlignPosition.Responsiveness = 200
        
        forcedParts[v] = {
            Align = AlignPosition,
            Attachment = Attachment,
            Offset = math.random() * math.pi * 2,
            HeightOffset = math.random(-10, 10),
            SphereAngle = math.random() * math.pi, -- Untuk Sphere mode
            RandomSeed = math.random(1, 1000)      -- Untuk Chaos mode
        }
    end
end

local function toggleBlackHole()
    blackHoleActive = not blackHoleActive
    Button.Text = blackHoleActive and "Bring | On" or "Bring | Off"
    Button.BackgroundColor3 = blackHoleActive and Color3.fromRGB(0,180,0) or Color3.fromRGB(0,120,215)

    if blackHoleActive then
        for _,v in ipairs(Workspace:GetDescendants()) do ForcePart(v) end
        
        RenderConnection = RunService.RenderStepped:Connect(function()
            if not blackHoleActive or not targetPart then return end
            local t = tick()
            local mode = modes[currentModeIndex]

            for part, data in pairs(forcedParts) do
                if part.Parent then
                    local pos = targetPart.Position
                    
                    if mode == "Tornado" then
                        local angle = (t * tornadoSpeed) + data.Offset
                        pos = pos + Vector3.new(math.sin(angle)*tornadoRadius, math.sin(t*2)*tornadoHeight + data.HeightOffset, math.cos(angle)*tornadoRadius)
                    
                    elseif mode == "Sphere Cloud" then
                        local angleX = (t * 0.5) + data.Offset
                        local angleY = data.SphereAngle
                        pos = pos + Vector3.new(math.sin(angleY)*math.cos(angleX)*tornadoRadius, math.cos(angleY)*tornadoRadius, math.sin(angleY)*math.sin(angleX)*tornadoRadius)
                    
                    elseif mode == "DNA Spiral" then
                        local side = (data.Offset > math.pi) and 1 or -1
                        local angle = (t * tornadoSpeed) + data.Offset
                        local y = (math.sin(t) * 10) + data.HeightOffset
                        pos = pos + Vector3.new(math.sin(angle)*tornadoRadius*side, y, math.cos(angle)*tornadoRadius*side)
                    
                    elseif mode == "Chaos Jump" then
                        local noise = math.sin(t * 10 + data.RandomSeed) * 5
                        pos = pos + Vector3.new(math.random(-5,5)+noise, math.random(-5,5)+noise, math.random(-5,5)+noise)
                    
                    elseif mode == "Pulse Ring" then
                        local pulse = (math.sin(t * 3) + 1) * 10 + 10
                        local angle = (t * tornadoSpeed) + data.Offset
                        pos = pos + Vector3.new(math.sin(angle)*pulse, data.HeightOffset, math.cos(angle)*pulse)
                    end
                    
                    data.Align.Position = pos
                else
                    forcedParts[part] = nil
                end
            end
        end)
    else
        if RenderConnection then RenderConnection:Disconnect() end
        clearAllParts()
    end
end

-- Cycle Mode Button
ModeButton.MouseButton1Click:Connect(function()
    currentModeIndex = currentModeIndex + 1
    if currentModeIndex > #modes then currentModeIndex = 1 end
    ModeLabel.Text = "Current Mode: " .. modes[currentModeIndex]
end)

CutRopeButton.MouseButton1Click:Connect(function()
    cutRopesActive = not cutRopesActive
    CutRopeButton.Text = cutRopesActive and "Cut Ropes | On" or "Cut Ropes | Off"
    CutRopeButton.BackgroundColor3 = cutRopesActive and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(180, 50, 50)
end)

local function getPlayer(name)
    name = name:lower()
    for _,p in ipairs(Players:GetPlayers()) do
        if p.Name:lower():find(name) or p.DisplayName:lower():find(name) then return p end
    end
end

local selectedPlayer
Box.FocusLost:Connect(function(enter)
    if enter then
        selectedPlayer = getPlayer(Box.Text)
        if selectedPlayer then Box.Text = selectedPlayer.Name end
    end
end)

Button.MouseButton1Click:Connect(function()
    if selectedPlayer then
        local character = selectedPlayer.Character or selectedPlayer.CharacterAdded:Wait()
        targetPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso")
        if targetPart then toggleBlackHole() end
    end
end)

EveryoneButton.MouseButton1Click:Connect(function()
    local delayValue = tonumber(DelayBox.Text) or 1
    for _,plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local character = plr.Character or plr.CharacterAdded:Wait()
            targetPart = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Torso")
            if targetPart then
                toggleBlackHole()
                task.wait(delayValue)
                if blackHoleActive then toggleBlackHole() end
            end
        end
    end
end)

UserInputService.InputBegan:Connect(function(i,gp)
    if i.KeyCode == Enum.KeyCode.RightControl and not gp then
        Main.Visible = not Main.Visible
    end
end)