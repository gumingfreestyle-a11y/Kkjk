-- NOVIX | Minimal purple movement panel
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local PURPLE = Color3.fromRGB(151, 92, 255)
local DARK = Color3.fromRGB(19, 17, 27)
local PANEL = Color3.fromRGB(29, 25, 40)
local MUTED = Color3.fromRGB(170, 161, 190)
local WHITE = Color3.fromRGB(248, 245, 255)

local old = playerGui:FindFirstChild("NOVIX_UI")
if old then old:Destroy() end

local gui = Instance.new("ScreenGui")
gui.Name = "NOVIX_UI"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = playerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 12)
    c.Parent = obj
end

local function stroke(obj, color, transparency)
    local s = Instance.new("UIStroke")
    s.Color = color or PURPLE
    s.Transparency = transparency or 0.45
    s.Thickness = 1
    s.Parent = obj
end

local function make(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end

local panel = make("Frame", {
    Name = "Main", Size = UDim2.fromOffset(285, 330),
    Position = UDim2.new(0, 22, 0.5, -165),
    BackgroundColor3 = DARK, BorderSizePixel = 0,
}, gui)
corner(panel, 18); stroke(panel, PURPLE, 0.25)

local top = make("Frame", {Size = UDim2.new(1, 0, 0, 62), BackgroundColor3 = PANEL, BorderSizePixel = 0}, panel)
corner(top, 18)
make("Frame", {Position = UDim2.new(0,0,1,-18), Size = UDim2.new(1,0,0,18), BackgroundColor3 = PANEL, BorderSizePixel = 0}, top)

local logo = make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(16, 8), Size = UDim2.new(1,-55,0,27),
    Font = Enum.Font.GothamBold, Text = "N O V I X", TextColor3 = WHITE,
    TextSize = 20, TextXAlignment = Enum.TextXAlignment.Left,
}, top)
local sub = make("TextLabel", {
    BackgroundTransparency = 1, Position = UDim2.fromOffset(17, 34), Size = UDim2.new(1,-30,0,16),
    Font = Enum.Font.Gotham, Text = "MOVEMENT CONTROL", TextColor3 = MUTED,
    TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left,
}, top)

local close = make("TextButton", {
    Position = UDim2.new(1,-39,0,14), Size = UDim2.fromOffset(25,25),
    BackgroundColor3 = Color3.fromRGB(65,48,86), Text = "×", TextColor3 = WHITE,
    Font = Enum.Font.GothamBold, TextSize = 18, BorderSizePixel = 0,
}, top)
corner(close, 8)

local content = make("Frame", {BackgroundTransparency = 1, Position = UDim2.fromOffset(14,76), Size = UDim2.new(1,-28,1,-88)}, panel)
make("UIListLayout", {Padding = UDim.new(0,9), SortOrder = Enum.SortOrder.LayoutOrder}, content)

local function sectionLabel(text)
    return make("TextLabel", {BackgroundTransparency = 1, Size = UDim2.new(1,0,0,16),
        Font = Enum.Font.GothamSemibold, Text = text, TextColor3 = MUTED,
        TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left}, content)
end

local function actionRow(title, description, buttonText)
    local row = make("Frame", {Size = UDim2.new(1,0,0,55), BackgroundColor3 = PANEL, BorderSizePixel = 0}, content)
    corner(row, 11)
    make("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(11,7), Size = UDim2.new(1,-105,0,20),
        Font = Enum.Font.GothamSemibold, Text = title, TextColor3 = WHITE, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left}, row)
    make("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(11,28), Size = UDim2.new(1,-105,0,16),
        Font = Enum.Font.Gotham, Text = description, TextColor3 = MUTED, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left}, row)
    local btn = make("TextButton", {Position = UDim2.new(1,-78,0.5,-15), Size = UDim2.fromOffset(67,30),
        BackgroundColor3 = Color3.fromRGB(67,51,91), Text = buttonText, TextColor3 = WHITE,
        Font = Enum.Font.GothamBold, TextSize = 10, BorderSizePixel = 0, AutoButtonColor = true}, row)
    corner(btn, 9)
    return btn
end

local function settingRow(title, initial, minValue, maxValue, callback)
    local row = make("Frame", {Size = UDim2.new(1,0,0,48), BackgroundColor3 = PANEL, BorderSizePixel = 0}, content)
    corner(row, 11)
    make("TextLabel", {BackgroundTransparency = 1, Position = UDim2.fromOffset(11,0), Size = UDim2.new(1,-130,1,0),
        Font = Enum.Font.GothamSemibold, Text = title, TextColor3 = WHITE, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left}, row)
    local value = initial
    local val = make("TextLabel", {BackgroundTransparency = 1, Position = UDim2.new(1,-91,0,0), Size = UDim2.fromOffset(34,48),
        Font = Enum.Font.GothamBold, Text = tostring(value), TextColor3 = PURPLE, TextSize = 12}, row)
    local minus = make("TextButton", {Position = UDim2.new(1,-53,0.5,-13), Size = UDim2.fromOffset(22,26),
        BackgroundColor3 = Color3.fromRGB(65,48,86), Text = "−", TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 16, BorderSizePixel = 0}, row)
    local plus = make("TextButton", {Position = UDim2.new(1,-27,0.5,-13), Size = UDim2.fromOffset(22,26),
        BackgroundColor3 = Color3.fromRGB(65,48,86), Text = "+", TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 16, BorderSizePixel = 0}, row)
    corner(minus,7); corner(plus,7)
    local function set(v)
        value = math.clamp(v, minValue, maxValue)
        val.Text = tostring(value)
        callback(value)
    end
    minus.Activated:Connect(function() set(value - 5) end)
    plus.Activated:Connect(function() set(value + 5) end)
    return set
end

sectionLabel("MOVEMENT")
local flyButton = actionRow("Flight", "Enable / disable flying", "OFF")
local speedButton = actionRow("Fast run", "Enable / disable speed", "OFF")
sectionLabel("CUSTOMIZE")

local character, humanoid, root
local flying, fastRun = false, false
local walkSpeed, flySpeed = 32, 55
local flyVelocity, flyGyro
local upHeld, downHeld = false, false

local function getCharacter()
    character = player.Character or player.CharacterAdded:Wait()
    humanoid = character:WaitForChild("Humanoid")
    root = character:WaitForChild("HumanoidRootPart")
end
getCharacter()

local function setWalkSpeed()
    if humanoid then humanoid.WalkSpeed = fastRun and walkSpeed or 16 end
end

local function stopFly()
    flying = false
    if flyVelocity then flyVelocity:Destroy(); flyVelocity = nil end
    if flyGyro then flyGyro:Destroy(); flyGyro = nil end
    if humanoid then humanoid.PlatformStand = false end
    flyButton.Text = "OFF"
    flyButton.BackgroundColor3 = Color3.fromRGB(67,51,91)
end

local function startFly()
    if not root or not humanoid then return end
    flying = true
    humanoid.PlatformStand = true
    flyVelocity = Instance.new("BodyVelocity")
    flyVelocity.MaxForce = Vector3.new(1e6,1e6,1e6)
    flyVelocity.P = 1e4
    flyVelocity.Velocity = Vector3.zero
    flyVelocity.Parent = root
    flyGyro = Instance.new("BodyGyro")
    flyGyro.MaxTorque = Vector3.new(1e6,1e6,1e6)
    flyGyro.P = 1e4
    flyGyro.CFrame = root.CFrame
    flyGyro.Parent = root
    flyButton.Text = "ON"
    flyButton.BackgroundColor3 = PURPLE
end

flyButton.Activated:Connect(function()
    if flying then stopFly() else startFly() end
end)
speedButton.Activated:Connect(function()
    fastRun = not fastRun
    setWalkSpeed()
    speedButton.Text = fastRun and "ON" or "OFF"
    speedButton.BackgroundColor3 = fastRun and PURPLE or Color3.fromRGB(67,51,91)
end)

settingRow("Run speed", walkSpeed, 16, 100, function(v) walkSpeed = v; setWalkSpeed() end)
settingRow("Fly speed", flySpeed, 10, 150, function(v) flySpeed = v end)

-- Mobile vertical flight controls
local up = make("TextButton", {Visible = false, AnchorPoint = Vector2.new(1,1), Position = UDim2.new(1,-22,1,-150), Size = UDim2.fromOffset(52,45),
    BackgroundColor3 = Color3.fromRGB(67,51,91), Text = "▲", TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 18, BorderSizePixel = 0}, gui)
local down = make("TextButton", {Visible = false, AnchorPoint = Vector2.new(1,1), Position = UDim2.new(1,-22,1,-98), Size = UDim2.fromOffset(52,45),
    BackgroundColor3 = Color3.fromRGB(67,51,91), Text = "▼", TextColor3 = WHITE, Font = Enum.Font.GothamBold, TextSize = 18, BorderSizePixel = 0}, gui)
corner(up,10); corner(down,10)
up.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then upHeld = true end end)
up.InputEnded:Connect(function() upHeld = false end)
down.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then downHeld = true end end)
down.InputEnded:Connect(function() downHeld = false end)

RunService.RenderStepped:Connect(function()
    up.Visible = flying and UIS.TouchEnabled
    down.Visible = flying and UIS.TouchEnabled
    if flying and root and flyVelocity and flyGyro then
        local camera = workspace.CurrentCamera
        local move = humanoid.MoveDirection
        local vertical = (upHeld and 1 or 0) - (downHeld and 1 or 0)
        flyVelocity.Velocity = (move * flySpeed) + Vector3.new(0, vertical * flySpeed, 0)
        if camera then flyGyro.CFrame = CFrame.lookAt(root.Position, root.Position + camera.CFrame.LookVector) end
    end
end)

player.CharacterAdded:Connect(function()
    stopFly()
    task.wait(0.25)
    getCharacter()
    setWalkSpeed()
end)

-- Drag panel from its header (mouse and touch)
do
    local dragging, dragStart, startPos = false, nil, nil
    top.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = panel.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            panel.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

local minimized = false
close.Activated:Connect(function()
    minimized = not minimized
    content.Visible = not minimized
    panel.Size = minimized and UDim2.fromOffset(285,62) or UDim2.fromOffset(285,330)
    close.Text = minimized and "+" or "×"
end)

-- Restore movement settings when the script is removed
script.Destroying:Connect(function()
    stopFly()
    if humanoid then humanoid.WalkSpeed = 16 end
end)
