
-- DELTA ALL IN ONE
-- Draggable + Minimize + Save Point + Teleport

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local Act = RS:WaitForChild("Remotes"):WaitForChild("Act")

local SavedPosition = nil
local Compact = false

local Gui = Instance.new("ScreenGui")
Gui.Name = "DeltaAllInOne"
Gui.ResetOnSpawn = false
Gui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(270,330)
Main.Position = UDim2.new(0.5,-135,0.5,-165)
Main.BackgroundColor3 = Color3.fromRGB(25,25,32)
Main.BorderSizePixel = 0
Main.Active = true
Main.Parent = Gui

Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,42)
Header.BackgroundColor3 = Color3.fromRGB(35,35,48)
Header.BorderSizePixel = 0
Header.Active = true
Header.Parent = Main

Instance.new("UICorner",Header).CornerRadius = UDim.new(0,12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-65,1,0)
Title.Position = UDim2.fromOffset(12,0)
Title.BackgroundTransparency = 1
Title.Text = "DELTA ALL IN ONE"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(38,30)
Minimize.Position = UDim2.new(1,-45,0,6)
Minimize.Text = "-"
Minimize.TextSize = 23
Minimize.Font = Enum.Font.GothamBold
Minimize.BackgroundColor3 = Color3.fromRGB(65,65,80)
Minimize.TextColor3 = Color3.new(1,1,1)
Minimize.Parent = Header

Instance.new("UICorner",Minimize).CornerRadius = UDim.new(0,7)

-- DRAG UI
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
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- MAIN SCROLL
local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1,-12,1,-52)
Scroll.Position = UDim2.fromOffset(6,46)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 4
Scroll.CanvasSize = UDim2.new(0,0,0,0)
Scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Scroll.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,8)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Scroll

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0,4)
Padding.PaddingBottom = UDim.new(0,5)
Padding.PaddingLeft = UDim.new(0,4)
Padding.PaddingRight = UDim.new(0,4)
Padding.Parent = Scroll

-- COMPACT PANEL
local CompactPanel = Instance.new("Frame")
CompactPanel.Size = UDim2.new(1,-12,0,90)
CompactPanel.Position = UDim2.fromOffset(6,46)
CompactPanel.BackgroundTransparency = 1
CompactPanel.Visible = false
CompactPanel.Parent = Main

local CompactLayout = Instance.new("UIListLayout")
CompactLayout.Padding = UDim.new(0,8)
CompactLayout.Parent = CompactPanel

-- BUTTON CREATOR
local function makeButton(parent,name,color)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1,-8,0,42)
    Button.BackgroundColor3 = color
    Button.TextColor3 = Color3.new(1,1,1)
    Button.TextSize = 14
    Button.Font = Enum.Font.GothamBold
    Button.Text = name
    Button.Parent = parent

    Instance.new("UICorner",Button).CornerRadius = UDim.new(0,8)
    return Button
end

-- SAVE POINT
local SaveButton = makeButton(
    CompactPanel,
    "SAVE POINT",
    Color3.fromRGB(45,100,175)
)

SaveButton.MouseButton1Click:Connect(function()
    local Character = Player.Character
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

    if Root then
        SavedPosition = Root.CFrame
        SaveButton.Text = "POINT SAVED!"
        task.wait(1)
        SaveButton.Text = "SAVE POINT"
    end
end)

-- TELEPORT
local TPButton = makeButton(
    CompactPanel,
    "TP TO SAVE",
    Color3.fromRGB(45,100,175)
)

TPButton.MouseButton1Click:Connect(function()
    local Character = Player.Character
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

    if Root and SavedPosition then
        Root.CFrame = SavedPosition
    else
        TPButton.Text = "SAVE POINT FIRST!"
        task.wait(1)
        TPButton.Text = "TP TO SAVE"
    end
end)

-- TOGGLE CREATOR
local function createToggle(name,action)
    local enabled = false
    local Button = makeButton(
        Scroll,
        name.." : OFF",
        Color3.fromRGB(150,40,40)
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

                    task.wait(1)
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

-- MINIMIZE / RESTORE
Minimize.MouseButton1Click:Connect(function()
    Compact = not Compact

    Scroll.Visible = not Compact
    CompactPanel.Visible = Compact

    if Compact then
        Main.Size = UDim2.fromOffset(270,145)
        Minimize.Text = "+"
    else
        Main.Size = UDim2.fromOffset(270,330)
        Minimize.Text = "-"
    end
end)
