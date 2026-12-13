-- CLY ALL IN ONE

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local Act = RS:WaitForChild("Remotes"):WaitForChild("Act")

local SavedPosition
local Compact = false

local Gui = Instance.new("ScreenGui")
Gui.Name = "CLY_Delta"
Gui.ResetOnSpawn = false
Gui.Parent = game:GetService("CoreGui")

-- MAIN UI
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(270,330)
Main.Position = UDim2.new(0.5,-135,0.5,-165)
Main.BackgroundColor3 = Color3.fromRGB(22,22,30)
Main.BorderSizePixel = 0
Main.Parent = Gui
Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,42)
Header.BackgroundColor3 = Color3.fromRGB(35,35,48)
Header.Active = true
Header.Parent = Main
Instance.new("UICorner",Header).CornerRadius = UDim.new(0,12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-60,1,0)
Title.Position = UDim2.fromOffset(12,0)
Title.BackgroundTransparency = 1
Title.Text = "CLY ALL IN ONE"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = Header

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(38,30)
Minimize.Position = UDim2.new(1,-45,0,6)
Minimize.Text = "-"
Minimize.TextSize = 22
Minimize.Parent = Header

-- FLOATING LOGO
local Logo = Instance.new("ImageButton")
Logo.Name = "CLY_LOGO"
Logo.Size = UDim2.fromOffset(58,58)
Logo.Position = UDim2.new(0,15,0.5,-29)
Logo.BackgroundColor3 = Color3.fromRGB(15,15,25)
Logo.Image = "rbxassetid://83202089292674"
Logo.ScaleType = Enum.ScaleType.Crop
Logo.Parent = Gui
Instance.new("UICorner",Logo).CornerRadius = UDim.new(1,0)

local Stroke = Instance.new("UIStroke",Logo)
Stroke.Color = Color3.fromRGB(40,120,255)
Stroke.Thickness = 2

-- DRAG MAIN UI
local dragging = false
local dragStart
local startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if input.Position.X >= Minimize.AbsolutePosition.X then
            return
        end
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,startPos.X.Offset + delta.X,
            startPos.Y.Scale,startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- DRAG LOGO + TAP TO HIDE UI
local logoDragging = false
local logoMoved = false
local logoStart
local logoPosition

Logo.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        logoDragging = true
        logoMoved = false
        logoStart = input.Position
        logoPosition = Logo.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if logoDragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - logoStart

        if delta.Magnitude > 8 then
            logoMoved = true
        end

        Logo.Position = UDim2.new(
            logoPosition.X.Scale,
            logoPosition.X.Offset + delta.X,
            logoPosition.Y.Scale,
            logoPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if logoDragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1
    ) then
        logoDragging = false

        if not logoMoved then
            Main.Visible = not Main.Visible
        end
    end
end)

-- CONTENT SCROLL
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1,-12,1,-52)
Scroll.Position = UDim2.fromOffset(6,46)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 4
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.CanvasSize = UDim2.new(0,0,0,0)
Scroll.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,8)
Layout.Parent = Scroll

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0,4)
Padding.PaddingLeft = UDim.new(0,4)
Padding.PaddingRight = UDim.new(0,4)
Padding.Parent = Scroll

-- COMPACT PANEL
local CompactPanel = Instance.new("Frame")
CompactPanel.Size = UDim2.new(1,-12,0,100)
CompactPanel.Position = UDim2.fromOffset(6,46)
CompactPanel.BackgroundTransparency = 1
CompactPanel.Visible = false
CompactPanel.Parent = Main

local CompactLayout = Instance.new("UIListLayout")
CompactLayout.Padding = UDim.new(0,8)
CompactLayout.Parent = CompactPanel

-- BUTTON CREATOR
local function makeButton(parent,name,color)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1,-8,0,42)
    button.BackgroundColor3 = color
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Text = name
    button.Parent = parent
    Instance.new("UICorner",button).CornerRadius = UDim.new(0,8)
    return button
end

-- SAVE POINT
local Save = makeButton(
    CompactPanel,"SAVE POINT",Color3.fromRGB(45,100,175)
)

Save.MouseButton1Click:Connect(function()
    local character = Player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if root then
        SavedPosition = root.CFrame
        Save.Text = "POINT SAVED!"
        task.wait(1)
        Save.Text = "SAVE POINT"
    end
end)

-- TP TO SAVE
local TP = makeButton(
    CompactPanel,"TP TO SAVE",Color3.fromRGB(45,100,175)
)

TP.MouseButton1Click:Connect(function()
    local character = Player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if root and SavedPosition then
        root.CFrame = SavedPosition
    else
        TP.Text = "SAVE POINT FIRST!"
        task.wait(1)
        TP.Text = "TP TO SAVE"
    end
end)

-- FEATURE TOGGLES
local function createToggle(name,action,interval)
    local enabled = false

    local Button = makeButton(
        Scroll,name.." : OFF",Color3.fromRGB(150,40,40)
    )

    Button.MouseButton1Click:Connect(function()
        enabled = not enabled

        Button.Text = name..(enabled and " : ON" or " : OFF")
        Button.BackgroundColor3 = enabled
            and Color3.fromRGB(25,150,65)
            or Color3.fromRGB(150,40,40)

        if enabled then
            task.spawn(function()
                while enabled do
                    local ok,err = pcall(action)

                    if not ok then
                        warn(name,err)
                        enabled = false
                        Button.Text = name.." : OFF"
                        Button.BackgroundColor3 =
                            Color3.fromRGB(150,40,40)
                        break
                    end

                    task.wait(interval or 1)
                end
            end)
        end
    end)
end

-- OLD FEATURES
createToggle("BUY DAGGER",function()
    Act:FireServer("buy","dagger")
end)

createToggle("DONE + ELEVATOR",function()
    Act:FireServer("done")
    task.wait(0.2)
    Act:FireServer("elevator","ride",40)
end)

createToggle("BUY SWORD",function()
    Act:FireServer("buy","sword")
end)

createToggle("GO",function()
    Act:FireServer("go",0.30387835815773956)
end)

-- AUTO TP TO SAVE: 2 SECONDS
createToggle("AUTO TP TO SAVE",function()
    if not SavedPosition then
        return
    end

    local character = Player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if root then
        root.CFrame = SavedPosition
    end
end,2)

-- AUTO CHALLENGE: 2 SECONDS
createToggle("AUTO CHALLENGE",function()
    for _,obj in ipairs(workspace:GetDescendants()) do
        if obj:IsA("ProximityPrompt")
        and obj.ActionText == "Challenge" then

            obj:InputHoldBegin()
            task.wait(obj.HoldDuration)
            obj:InputHoldEnd()
            break
        end
    end
end,2)

-- MINIMIZE / EXPAND
Minimize.MouseButton1Click:Connect(function()
    Compact = not Compact

    Scroll.Visible = not Compact
    CompactPanel.Visible = Compact

    Main.Size = Compact
        and UDim2.fromOffset(270,155)
        or UDim2.fromOffset(270,330)

    Minimize.Text = Compact and "+" or "-"
end)