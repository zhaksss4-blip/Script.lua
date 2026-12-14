-- CLY ALL IN ONE
-- PLAYER | FARMING | SHOP

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Player = Players.LocalPlayer

local SavedPosition
local Compact = false

local Gui = Instance.new("ScreenGui")
Gui.Name = "CLY_Delta"
Gui.ResetOnSpawn = false
Gui.Parent = game:GetService("CoreGui")

-- MAIN
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(270,390)
Main.Position = UDim2.new(0.5,-135,0.5,-195)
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
Title.Size = UDim2.new(1,-55,1,0)
Title.Position = UDim2.fromOffset(12,0)
Title.BackgroundTransparency = 1
Title.Text = "CLY ALL IN ONE"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = Header

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(38,30)
Minimize.Position = UDim2.new(1,-45,0,6)
Minimize.Text = "-"
Minimize.Parent = Header

-- LOGO
local Logo = Instance.new("TextButton")
Logo.Size = UDim2.fromOffset(50,50)
Logo.Position = UDim2.new(0,15,0.5,-25)
Logo.Text = "CLY"
Logo.TextColor3 = Color3.new(1,1,1)
Logo.Font = Enum.Font.GothamBold
Logo.BackgroundColor3 = Color3.fromRGB(15,15,25)
Logo.Parent = Gui
Instance.new("UICorner",Logo).CornerRadius = UDim.new(1,0)

Logo.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- DRAG MAIN
local dragging = false
local dragStart
local startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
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
            startPos.X.Scale,startPos.X.Offset+delta.X,
            startPos.Y.Scale,startPos.Y.Offset+delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- BUTTON CREATOR
local function makeButton(parent,name,color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-8,0,38)
    b.BackgroundColor3 = color or Color3.fromRGB(45,100,175)
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 12
    b.Font = Enum.Font.GothamBold
    b.Text = name
    b.Parent = parent
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,8)
    return b
end

-- CONTENT
local Tabs = Instance.new("Frame")
Tabs.Size = UDim2.new(1,-12,0,34)
Tabs.Position = UDim2.fromOffset(6,48)
Tabs.BackgroundTransparency = 1
Tabs.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0,5)
TabLayout.Parent = Tabs

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1,-12,1,-92)
Content.Position = UDim2.fromOffset(6,88)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Pages = {}

for _,name in ipairs({"PLAYER","FARMING","SHOP"}) do
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.fromScale(1,1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.Visible = false
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0,7)
    layout.Parent = page

    Pages[name] = page
end

-- TAB CREATOR
local function makeTab(name)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(85,32)
    b.Text = name
    b.TextColor3 = Color3.new(1,1,1)
    b.BackgroundColor3 = Color3.fromRGB(45,70,110)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 11
    b.Parent = Tabs

    b.MouseButton1Click:Connect(function()
        for _,page in pairs(Pages) do
            page.Visible = false
        end
        Pages[name].Visible = true
    end)
end

makeTab("PLAYER")
makeTab("FARMING")
makeTab("SHOP")

Pages.PLAYER.Visible = true

-- TOGGLE UI
local function createToggle(parent,name)
    local enabled = false

    local button = makeButton(
        parent,name.." : OFF",
        Color3.fromRGB(150,40,40)
    )

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = name..
            (enabled and " : ON" or " : OFF")

        button.BackgroundColor3 = enabled
            and Color3.fromRGB(25,150,65)
            or Color3.fromRGB(150,40,40)
    end)

    return button
end

-- PLAYER
local SpeedInput = Instance.new("TextBox")
SpeedInput.Size = UDim2.new(1,-8,0,38)
SpeedInput.BackgroundColor3 = Color3.fromRGB(40,40,55)
SpeedInput.TextColor3 = Color3.new(1,1,1)
SpeedInput.PlaceholderText = "Speed nominal"
SpeedInput.Text = "16"
SpeedInput.TextSize = 12
SpeedInput.Parent = Pages.PLAYER

local SpeedButton = makeButton(
    Pages.PLAYER,"APPLY SPEED",
    Color3.fromRGB(35,130,75)
)

SpeedButton.MouseButton1Click:Connect(function()
    local value = tonumber(SpeedInput.Text)
    local char = Player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")

    if hum and value then
        hum.WalkSpeed = math.clamp(value,0,100)
        SpeedButton.Text = "SPEED APPLIED"
        task.wait(1)
        SpeedButton.Text = "APPLY SPEED"
    end
end)

createToggle(Pages.PLAYER,"FLY (UI ONLY)")
createToggle(Pages.PLAYER,"NOCLIP (UI ONLY)")

-- FARMING
local Save = makeButton(Pages.FARMING,"SAVE POINT")

Save.MouseButton1Click:Connect(function()
    local char = Player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")

    if root then
        SavedPosition = root.CFrame
        Save.Text = "POINT SAVED!"
        task.wait(1)
        Save.Text = "SAVE POINT"
    end
end)

local TP = makeButton(Pages.FARMING,"TP TO SAVE")

TP.MouseButton1Click:Connect(function()
    local char = Player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")

    if root and SavedPosition then
        root.CFrame = SavedPosition
    else
        TP.Text = "SAVE POINT FIRST!"
        task.wait(1)
        TP.Text = "TP TO SAVE"
    end
end)

local AutoTP = false

local AutoButton = makeButton(
    Pages.FARMING,"AUTO TP TO SAVE : OFF",
    Color3.fromRGB(150,40,40)
)

AutoButton.MouseButton1Click:Connect(function()
    AutoTP = not AutoTP

    AutoButton.Text = AutoTP
        and "AUTO TP TO SAVE : ON"
        or "AUTO TP TO SAVE : OFF"

    AutoButton.BackgroundColor3 = AutoTP
        and Color3.fromRGB(25,150,65)
        or Color3.fromRGB(150,40,40)

    if AutoTP then
        task.spawn(function()
            while AutoTP do
                local char = Player.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")

                if root and SavedPosition then
                    root.CFrame = SavedPosition
                end

                task.wait(2)
            end
        end)
    end
end)

-- START / GO
local StartButton = makeButton(Pages.FARMING,"START")

StartButton.MouseButton1Click:Connect(function()
    Act:FireServer("go", 0)
end)

-- FINISH / DONE
local FinishButton = makeButton(Pages.FARMING,"FINISH")

FinishButton.MouseButton1Click:Connect(function()
    Act:FireServer("done")
end)

-- SHOP
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Act = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Act")

local function createShopToggle(itemName, itemId)
    local enabled = false

    local button = makeButton(
        Pages.SHOP,
        itemName .. " : OFF",
        Color3.fromRGB(150,40,40)
    )

    button.MouseButton1Click:Connect(function()
        enabled = not enabled

        button.Text = itemName ..
            (enabled and " : ON" or " : OFF")

        button.BackgroundColor3 = enabled
            and Color3.fromRGB(25,150,65)
            or Color3.fromRGB(150,40,40)

        if enabled then
            task.spawn(function()
                while enabled do
                    if itemId == "wooden" then
                        Act:FireServer("buy", "wooden")
                    elseif itemId == "stone" then
                        Act:FireServer("buy", "stone")
                    elseif itemId == "iron" then
                        Act:FireServer("buy", "iron")
                    elseif itemId == "gold" then
                        Act:FireServer("buy", "gold")
                    elseif itemId == "diamond" then
                        Act:FireServer("buy", "diamond")
                    elseif itemId == "obsidian" then
                        Act:FireServer("buy", "obsidian")
                    elseif itemId == "pickaxe" then
                        Act:FireServer("buy", "pickaxe")
                    elseif itemId == "dagger" then
                        Act:FireServer("buy", "dagger")
                    elseif itemId == "sword" then
                        Act:FireServer("buy", "sword")
                    elseif itemId == "axe" then
                        Act:FireServer("buy", "axe")
                    elseif itemId == "shield" then
                        Act:FireServer("buy", "shield")
                    elseif itemId == "bow" then
                        Act:FireServer("buy", "bow")
                    end

                    task.wait(3)
                end
            end)
        end
    end)
end

createShopToggle("Wooden Crate", "wooden")
createShopToggle("Stone Crate", "stone")
createShopToggle("Iron Crate", "iron")
createShopToggle("Gold Crate", "gold")
createShopToggle("Diamond Crate", "diamond")
createShopToggle("Obsidian Crate", "obsidian")
createShopToggle("Pickaxe Crate", "pickaxe")
createShopToggle("Dagger Crate", "dagger")
createShopToggle("Sword Crate", "sword")
createShopToggle("Axe Crate", "axe")
createShopToggle("Shield Crate", "shield")
createShopToggle("Bow Crate", "bow")

-- MINIMIZE
Minimize.MouseButton1Click:Connect(function()
    Compact = not Compact

    Content.Visible = not Compact
    Tabs.Visible = not Compact

    Main.Size = Compact
        and UDim2.fromOffset(270,48)
        or UDim2.fromOffset(270,390)

    Minimize.Text = Compact and "+" or "-"
end)