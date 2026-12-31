
-- Roblox LocalScript
-- Place inside StarterPlayerScripts

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "CustomControlUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Name = "MainWindow"
frame.Size = UDim2.fromOffset(280, 220)
frame.Position = UDim2.new(0.5, -140, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(28, 30, 40)
frame.AutomaticSize = Enum.AutomaticSize.Y
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius =
    UDim.new(0, 12)

local padding = Instance.new("UIPadding")
padding.PaddingTop = UDim.new(0, 12)
padding.PaddingBottom = UDim.new(0, 12)
padding.PaddingLeft = UDim.new(0, 14)
padding.PaddingRight = UDim.new(0, 14)
padding.Parent = frame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 10)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = frame

local function createLabel(text, height)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, height)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextSize = 16
    label.Font = Enum.Font.GothamBold
    label.Parent = frame
    return label
end

local title = createLabel("CUSTOM UI", 30)

local speedLabel = createLabel("Speed: 16", 25)

local slider = Instance.new("TextButton")
slider.Size = UDim2.new(1, 0, 0, 12)
slider.BackgroundColor3 = Color3.fromRGB(65, 70, 85)
slider.Text = ""
slider.AutoButtonColor = false
slider.Parent = frame

Instance.new("UICorner", slider).CornerRadius =
    UDim.new(1, 0)

local fill = Instance.new("Frame")
fill.Size = UDim2.fromScale(0.5, 1)
fill.BackgroundColor3 = Color3.fromRGB(80, 160, 255)
fill.Parent = slider

Instance.new("UICorner", fill).CornerRadius =
    UDim.new(1, 0)

local dragging = false
local speed = 16

local function updateSpeed(x)
    local percent = math.clamp(
        (x - slider.AbsolutePosition.X) /
        slider.AbsoluteSize.X, 0, 1
    )

    speed = math.floor(8 + percent * 42)

    fill.Size = UDim2.fromScale(percent, 1)
    speedLabel.Text = "Speed: " .. speed

    local character = player.Character
    local humanoid = character and
        character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.WalkSpeed = speed
    end
end

slider.InputBegan:Connect(function(input)
    if input.UserInputType ==
        Enum.UserInputType.MouseButton1 then
        dragging = true
        updateSpeed(input.Position.X)
    end
end)

game:GetService("UserInputService").InputChanged:Connect(
    function(input)
        if dragging and input.UserInputType ==
            Enum.UserInputType.MouseMovement then
            updateSpeed(input.Position.X)
        end
    end
)

game:GetService("UserInputService").InputEnded:Connect(
    function(input)
        if input.UserInputType ==
            Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end
)

-- Draggable window
local UIS = game:GetService("UserInputService")
local windowDragging = false
local dragStart, startPosition

title.InputBegan:Connect(function(input)
    if input.UserInputType ==
        Enum.UserInputType.MouseButton1 then
        windowDragging = true
        dragStart = input.Position
        startPosition = frame.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if windowDragging and input.UserInputType ==
        Enum.UserInputType.MouseMovement then

        local delta = input.Position - dragStart

        frame.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType ==
        Enum.UserInputType.MouseButton1 then
        windowDragging = false
    end
end)

-- Reset button
local reset = Instance.new("TextButton")
reset.Size = UDim2.new(1, 0, 0, 35)
reset.BackgroundColor3 = Color3.fromRGB(65, 100, 170)
reset.Text = "RESET SPEED"
reset.TextColor3 = Color3.new(1, 1, 1)
reset.Font = Enum.Font.GothamBold
reset.TextSize = 14
reset.Parent = frame

Instance.new("UICorner", reset).CornerRadius =
    UDim.new(0, 8)

reset.MouseButton1Click:Connect(function()
    speed = 16
    fill.Size = UDim2.fromScale(8/50, 1)
    speedLabel.Text = "Speed: 16"

    local humanoid = player.Character
        and player.Character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.WalkSpeed = 16
    end
end)
