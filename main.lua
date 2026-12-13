
-- DELTA ALL IN ONE
-- Draggable UI + Hide/Show + Auto Toggle

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")

local Player = Players.LocalPlayer
local Act = RS:WaitForChild("Remotes"):WaitForChild("Act")

-- GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "DeltaAllInOne"
Gui.ResetOnSpawn = false

Gui.Parent = CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(260,230)
Main.Position = UDim2.new(0.5,-130,0.5,-115)
Main.BackgroundColor3 = Color3.fromRGB(25,25,32)
Main.Parent = Gui

Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,40)
Header.BackgroundColor3 = Color3.fromRGB(35,35,45)
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-55,1,0)
Title.BackgroundTransparency = 1
Title.Text = "DELTA ALL IN ONE"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextSize = 16
Title.Parent = Header

local Hide = Instance.new("TextButton")
Hide.Size = UDim2.fromOffset(45,30)
Hide.Position = UDim2.new(1,-50,0,5)
Hide.Text = "HIDE"
Hide.Parent = Header

-- BODY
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

-- HIDE / SHOW
local hidden = false

Hide.MouseButton1Click:Connect(function()
    hidden = not hidden
    Body.Visible = not hidden

    Main.Size = hidden
        and UDim2.fromOffset(260,40)
        or UDim2.fromOffset(260,230)

    Hide.Text = hidden and "SHOW" or "HIDE"
end)

-- AUTO TOGGLE
local function createToggle(name,y,action)
    local enabled = false

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1,-20,0,36)
    Button.Position = UDim2.fromOffset(10,y)
    Button.BackgroundColor3 = Color3.fromRGB(150,40,40)
    Button.TextColor3 = Color3.new(1,1,1)
    Button.TextSize = 14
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

-- BUY DAGGER
createToggle("BUY DAGGER",5,function()
    Act:FireServer("buy","dagger")
end)

-- DONE + ELEVATOR
createToggle("DONE + ELEVATOR",48,function()
    Act:FireServer("done")
    task.wait(0.2)
    Act:FireServer("elevator","ride",40)
end)

-- BUY SWORD
createToggle("BUY SWORD",91,function()
    Act:FireServer("buy","sword")
end)

-- GO
createToggle("GO",134,function()
    Act:FireServer("go",0.30387835815773956)
end)
