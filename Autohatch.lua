local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local Camera = workspace.CurrentCamera

-- Globalne promenljive za Auto Egg (GitHub Loadstring)
local eggRunning = false
local eggSpeed = 0.32
local removeAnimation = false
local githubUrl = "https://raw.githubusercontent.com/blazzekillerr-lgtm/Fastautohatch/refs/heads/main/Fastautohatch.lua"

-- Globalne promenljive za Auto Clicker
local clickerRunning = false
local clicksPerFrame = 5

----------------------------------------
-- 1. SMOOTH & DRAGGABLE MOBILE GUI
----------------------------------------
local stariGui = playerGui:FindFirstChild("AutoEggAndClicker")
if stariGui then stariGui:Destroy() end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AutoEggAndClicker"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 320, 0, 340)
frame.Position = UDim2.new(0.5, -160, 0.5, -170)
frame.BackgroundColor3 = Color3.fromRGB(24, 24, 24)
frame.Active = true
frame.Parent = screenGui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(55, 55, 55)
stroke.Thickness = 1.5
stroke.Parent = frame

local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 45)
titleBar.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
titleBar.Parent = frame
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 1, 0)
title.BackgroundTransparency = 1
title.Text = "GitHub Egg + Clicker"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = titleBar

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 40)
status.Position = UDim2.new(0, 10, 0, 50)
status.BackgroundTransparency = 1
status.Text = "Uhvati gornju traku i pomeraj meni prstom!"
status.TextColor3 = Color3.fromRGB(0, 255, 120)
status.TextSize = 13
status.Font = Enum.Font.Gotham
status.TextWrapped = true
status.Parent = frame

----------------------------------------
-- KOD ZA POMERANJE NA DODIR (DRAG SYSTEM)
----------------------------------------
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

----------------------------------------
-- KONTROLE ZA AUTO EGG
----------------------------------------
local eggToggle = Instance.new("TextButton")
eggToggle.Size = UDim2.new(0.85, 0, 0, 45)
eggToggle.Position = UDim2.new(0.075, 0, 0, 95)
eggToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
eggToggle.Text = "AUTO EGG: OFF"
eggToggle.TextColor3 = Color3.fromRGB(255, 80, 80)
eggToggle.TextSize = 15
eggToggle.Font = Enum.Font.GothamBold
eggToggle.Parent = frame
Instance.new("UICorner", eggToggle).CornerRadius = UDim.new(0, 8)

local animToggle = Instance.new("TextButton")
animToggle.Size = UDim2.new(0.85, 0, 0, 35)
animToggle.Position = UDim2.new(0.075, 0, 0, 150)
animToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
animToggle.Text = "Brisi Animacije: OFF"
animToggle.TextColor3 = Color3.fromRGB(255, 80, 80)
animToggle.TextSize = 13
animToggle.Font = Enum.Font.GothamSemibold
animToggle.Parent = frame
Instance.new("UICorner", animToggle).CornerRadius = UDim.new(0, 6)

local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(0.5, 0, 0, 25)
speedLabel.Position = UDim2.new(0.075, 0, 0, 195)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Brzina Jaja: 0.32s"
speedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
speedLabel.TextSize = 13
speedLabel.Font = Enum.Font.Gotham
speedLabel.Parent = frame

local speedSlider = Instance.new("TextBox")
speedSlider.Size = UDim2.new(0.35, 0, 0, 25)
speedSlider.Position = UDim2.new(0.55, 0, 0, 195)
speedSlider.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
speedSlider.Text = "0.32"
speedSlider.TextColor3 = Color3.fromRGB(255, 255, 255)
speedSlider.TextSize = 13
speedSlider.Font = Enum.Font.Gotham
speedSlider.Parent = frame
Instance.new("UICorner", speedSlider).CornerRadius = UDim.new(0, 6)

----------------------------------------
-- KONTROLE ZA AUTO CLICKER
----------------------------------------
local line = Instance.new("Frame")
line.Size = UDim2.new(0.85, 0, 0, 2)
line.Position = UDim2.new(0.075, 0, 0, 235)
line.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
line.BorderSizePixel = 0
line.Parent = frame

local clickerToggle = Instance.new("TextButton")
clickerToggle.Size = UDim2.new(0.85, 0, 0, 45)
clickerToggle.Position = UDim2.new(0.075, 0, 0, 255)
clickerToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
clickerToggle.Text = "FAST CLICKER: OFF"
clickerToggle.TextColor3 = Color3.fromRGB(255, 80, 80)
clickerToggle.TextSize = 15
clickerToggle.Font = Enum.Font.GothamBold
clickerToggle.Parent = frame
Instance.new("UICorner", clickerToggle).CornerRadius = UDim.new(0, 8)

----------------------------------------
-- LOGIKA ZA AUTO EGG (LOADSTRING POZIV)
----------------------------------------
local function toggleEgg()
    eggRunning = not eggRunning
    
    if eggRunning then
        eggToggle.Text = "AUTO EGG: ON"
        eggToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 80)
        eggToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        eggToggle.Text = "AUTO EGG: OFF"
        eggToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        eggToggle.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end

task.spawn(function()
    while true do
        if eggRunning then
            pcall(function()
                loadstring(game:HttpGet(githubUrl))()
            end)
            task.wait(eggSpeed)
        else
            task.wait(0.2)
        end
    end
end)

playerGui.DescendantAdded:Connect(function(v)
    if not removeAnimation then return end
    local name = v.Name:lower()
    if name:find("hatch") or name:find("opening") or name:find("result") or name:find("eggopen") or name:find("effect") then
        task.wait()
        v:Destroy()
    end
end)

local function toggleAnimation()
    removeAnimation = not removeAnimation
    if removeAnimation then
        animToggle.Text = "Brisi Animacije: ON"
        animToggle.TextColor3 = Color3.fromRGB(50, 255, 50)
    else
        animToggle.Text = "Brisi Animacije: OFF"
        animToggle.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end

----------------------------------------
-- LOGIKA ZA AUTO CLICKER
----------------------------------------
clickerToggle.MouseButton1Click:Connect(function()
    clickerRunning = not clickerRunning
    if clickerRunning then
        clickerToggle.Text = "FAST CLICKER: ON"
        clickerToggle.BackgroundColor3 = Color3.fromRGB(0, 170, 80)
        clickerToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        clickerToggle.Text = "FAST CLICKER: OFF"
        clickerToggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        clickerToggle.TextColor3 = Color3.fromRGB(255, 80, 80)
    end
end)

RunService.Heartbeat:Connect(function()
    if clickerRunning then
        local x = Camera.ViewportSize.X / 2
        local y = Camera.ViewportSize.Y / 2
        
        for i = 1, clicksPerFrame do
            VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
            VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
        end
    end
end)

----------------------------------------
-- POVEZIVANJE INPUTA
----------------------------------------
eggToggle.MouseButton1Click:Connect(toggleEgg)
animToggle.MouseButton1Click:Connect(toggleAnimation)

speedSlider.FocusLost:Connect(function(enterPressed)
    if enterPressed then
        local newSpeed = tonumber(speedSlider.Text)
        if newSpeed and newSpeed >= 0.05 then
            eggSpeed = newSpeed
            speedLabel.Text = "Brzina Jaja: " .. string.format("%.2f", eggSpeed) .. "s"
        else
            eggSpeed = 0.05
            speedSlider.Text = "0.05"
            speedLabel.Text = "Brzina Jaja: 0.05s (Max)"
        end
    end
end)
