
-- DELTA ALL IN ONE
-- Draggable UI + Hide/Show + Save Point + Teleport

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")

local Player = Players.LocalPlayer
local Act = RS:WaitForChild("Remotes"):WaitForChild("Act")

local SavedPosition = nil

local Gui = Instance.new("ScreenGui")
Gui.Name = "DeltaAllInOne"
Gui.ResetOnSpawn = false
Gui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(260,296)
Main.Position = UDim2.new(0.5,-130,0.5,-148)
Main.BackgroundColor3 = Color3.fromRGB(25,25,32)
Main.Parent = Gui

Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,40)
Header.BackgroundColor3 = Color3.fromRGB(35,35,45)
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-55,1,0)
Title.BackgroundTransparency = 1
Title.Text = "DELTA ALL IN ONE"
Title.TextColor3 = Color3.new(1,1,1)
Title.Parent = Header

local Hide = Instance.new("TextButton")
Hide.Size = UDim2.fromOffset(45,30)
Hide.Position = UDim2.new(1,-50,0,5)
Hide.Text = "HIDE"
Hide.Parent = Header

local Body = Instance.new("Frame")
Body.Size = UDim2.new(1,0,1,-40)
Body.Position = UDim2.fromOffset(0,40)
Body.BackgroundTransparency = 1
Body.Parent = Main

-- DRAG
local dragging = false
local dragStart, startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if input.Position.X > Hide.AbsolutePosition.X then return end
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

-- HIDE / SHOW
local hidden = false

Hide.MouseButton1Click:Connect(function()
    hidden = not hidden
    Body.Visible = not hidden
    Main.Size = hidden
        and UDim2.fromOffset(260,40)
        or UDim2.fromOffset(260,296)

    Hide.Text = hidden and "SHOW" or "HIDE"
end)

-- TOGGLE BUTTON
local function createToggle(name,y,action)
    local enabled = false

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1,-20,0,36)
    Button.Position = UDim2.fromOffset(10,y)
    Button.BackgroundColor3 = Color3.fromRGB(150,40,40)
    Button.TextColor3 = Color3.new(1,1,1)
    Button.Text = name.." : OFF"
    Button.Parent = Body

    Instance.new("UICorner",Button).CornerRadius = UDim.new(0,7)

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
                        Button.BackgroundColor3 = Color3.fromRGB(150,40,40)
                        break
                    end

                    task.wait(1)
                end
            end)
        end
    end)
end

-- SAVE POINT BUTTON
local function createButton(name,y,action)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1,-20,0,36)
    Button.Position = UDim2.fromOffset(10,y)
    Button.BackgroundColor3 = Color3.fromRGB(45,90,160)
    Button.TextColor3 = Color3.new(1,1,1)
    Button.Text = name
    Button.Parent = Body

    Instance.new("UICorner",Button).CornerRadius = UDim.new(0,7)

    Button.MouseButton1Click:Connect(function()
        action(Button)
    end)
end

-- FITUR
createToggle("BUY DAGGER",5,function()
    Act:FireServer("buy","dagger")
end)

createToggle("DONE + ELEVATOR",48,function()
    Act:FireServer("done")
    task.wait(0.2)
    Act:FireServer("elevator","ride",40)
end)

createToggle("BUY SWORD",91,function()
    Act:FireServer("buy","sword")
end)

createToggle("GO",134,function()
    Act:FireServer("go",0.30387835815773956)
end)

createButton("SAVE POINT",177,function(Button)
    local Character = Player.Character
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

    if Root then
        SavedPosition = Root.CFrame
        Button.Text = "POINT SAVED!"
        task.wait(1)
        Button.Text = "SAVE POINT"
    end
end)

createButton("TP TO SAVE",220,function(Button)
    local Character = Player.Character
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")

    if Root and SavedPosition then
        Root.CFrame = SavedPosition
    else
        Button.Text = "SAVE POINT FIRST!"
        task.wait(1)
        Button.Text = "TP TO SAVE"
    end
end)
