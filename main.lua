-- CLY ALL IN ONE

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local SavedPosition
local Compact = false

local Gui = Instance.new("ScreenGui")
Gui.Name = "CLY_Delta"
Gui.ResetOnSpawn = false
Gui.Parent = game:GetService("CoreGui")

-- MAIN UI
local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(280, 390)
Main.Position = UDim2.new(0.5,-140,0.5,-195)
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
Title.TextSize = 15
Title.Parent = Header

local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(38,30)
Minimize.Position = UDim2.new(1,-45,0,6)
Minimize.Text = "-"
Minimize.Parent = Header

-- FLOATING LOGO
local Logo = Instance.new("TextButton")
Logo.Size = UDim2.fromOffset(48,48)
Logo.Position = UDim2.new(0,15,0.5,-24)
Logo.Text = "CLY"
Logo.TextColor3 = Color3.new(1,1,1)
Logo.Font = Enum.Font.GothamBold
Logo.BackgroundColor3 = Color3.fromRGB(15,15,25)
Logo.Parent = Gui
Instance.new("UICorner",Logo).CornerRadius = UDim.new(1,0)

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

Logo.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- TAB BUTTONS
local Tabs = Instance.new("Frame")
Tabs.Size = UDim2.new(1,-12,0,38)
Tabs.Position = UDim2.fromOffset(6,48)
Tabs.BackgroundTransparency = 1
Tabs.Parent = Main

local TabLayout = Instance.new("UIListLayout")
TabLayout.FillDirection = Enum.FillDirection.Horizontal
TabLayout.Padding = UDim.new(0,5)
TabLayout.Parent = Tabs

-- CONTENT
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1,-12,1,-94)
Content.Position = UDim2.fromOffset(6,90)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Pages = {}

for _,name in ipairs({"PLAYER","FARMING","SHOP"}) do
    local Page = Instance.new("ScrollingFrame")
    Page.Name = name
    Page.Size = UDim2.fromScale(1,1)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.ScrollBarThickness = 4
    Page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Page.CanvasSize = UDim2.new(0,0,0,0)
    Page.Visible = false
    Page.Parent = Content

    local Layout = Instance.new("UIListLayout")
    Layout.Padding = UDim.new(0,8)
    Layout.Parent = Page

    Pages[name] = Page
end

local function makeButton(parent,name,color)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-8,0,42)
    b.BackgroundColor3 = color or Color3.fromRGB(45,100,175)
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 14
    b.Font = Enum.Font.GothamBold
    b.Text = name
    b.Parent = parent
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,8)
    return b
end

local function makeTab(name)
    local b = Instance.new("TextButton")
    b.Size = UDim2.fromOffset(85,34)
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

-- PLAYER: SPEED
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Size = UDim2.new(1,-8,0,30)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "WALK SPEED"
SpeedLabel.TextColor3 = Color3.new(1,1,1)
SpeedLabel.Font = Enum.Font.GothamBold
SpeedLabel.Parent = Pages.PLAYER

local SpeedInput = Instance.new("TextBox")
SpeedInput.Size = UDim2.new(1,-8,0,40)
SpeedInput.BackgroundColor3 = Color3.fromRGB(40,40,55)
SpeedInput.TextColor3 = Color3.new(1,1,1)
SpeedInput.PlaceholderText = "Masukkan speed (contoh: 16)"
SpeedInput.Text = "16"
SpeedInput.Parent = Pages.PLAYER

local SpeedButton = makeButton(
    Pages.PLAYER,"APPLY SPEED",Color3.fromRGB(35,130,75)
)

SpeedButton.MouseButton1Click:Connect(function()
    local value = tonumber(SpeedInput.Text)
    local char = Player.Character
    local humanoid = char and char:FindFirstChildOfClass("Humanoid")

    if humanoid and value then
        humanoid.WalkSpeed = math.clamp(value,0,100)
        SpeedButton.Text = "SPEED APPLIED"
        task.wait(1)
        SpeedButton.Text = "APPLY SPEED"
    end
end)

-- PLAYER: STATUS
makeButton(Pages.PLAYER,"FLY - SERVER IMPLEMENTATION REQUIRED",
    Color3.fromRGB(70,70,85))

makeButton(Pages.PLAYER,"NOCLIP - SERVER IMPLEMENTATION REQUIRED",
    Color3.fromRGB(70,70,85))

-- FARMING: SAVE POINT
local Save = makeButton(
    Pages.FARMING,"SAVE POINT"
)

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

-- TP TO SAVE
local TP = makeButton(
    Pages.FARMING,"TP TO SAVE"
)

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

-- AUTO TP
local AutoTP = false

local AutoButton = makeButton(
    Pages.FARMING,"AUTO TP TO SAVE : OFF"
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

-- FARMING: START / FINISH
makeButton(Pages.FARMING,"START")
makeButton(Pages.FARMING,"FINISH")

-- SHOP
local Items = {
    "Wooden Crate",
    "Stone Crate",
    "Iron Crate",
    "Gold Crate",
    "Diamond Crate",
    "Obsidian Crate",
    "Pickaxe Crate",
    "Dagger Crate",
    "Sword Crate",
    "Axe Crate",
    "Shield Crate",
    "Bow Crate"
}

for _,item in ipairs(Items) do
    makeButton(
        Pages.SHOP,
        item,
        Color3.fromRGB(120,85,35)
    )
end

-- MINIMIZE
Minimize.MouseButton1Click:Connect(function()
    Compact = not Compact
    Content.Visible = not Compact
    Tabs.Visible = not Compact

    Main.Size = Compact
        and UDim2.fromOffset(280,48)
        or UDim2.fromOffset(280,390)

    Minimize.Text = Compact and "+" or "-"
end)