pcall(function()
    if game.CoreGui:FindFirstChild("XFSS") then
        game.CoreGui.XFSS:Destroy()
    end
end)

local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local localUser = Players.LocalPlayer.Name

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XFSS"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
ScreenGui.Parent = game:GetService("CoreGui")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 480, 0, 550)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -275)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local GlassEffect = Instance.new("Frame")
GlassEffect.Name = "GlassEffect"
GlassEffect.Size = UDim2.new(1, 0, 1, 0)
GlassEffect.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
GlassEffect.BackgroundTransparency = 0.96
GlassEffect.BorderSizePixel = 0
GlassEffect.Parent = MainFrame

local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 50)
TitleBar.Position = UDim2.new(0, 0, 0, 0)
TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Size = UDim2.new(0.7, 0, 1, 0)
TitleLabel.Position = UDim2.new(0.05, 0, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "⛧ XFSS EXECUTOR ⛧"
TitleLabel.TextScaled = true
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextColor3 = Color3.fromRGB(0, 220, 255)
TitleLabel.TextStrokeTransparency = 0.7
TitleLabel.TextStrokeColor3 = Color3.fromRGB(0, 100, 150)
TitleLabel.Parent = TitleBar

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(0.92, 0, 0.2, 0)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
CloseButton.Text = "×"
CloseButton.TextColor3 = Color3.new(1, 1, 1)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.TextSize = 20
CloseButton.AutoButtonColor = false
CloseButton.Parent = TitleBar

local BorderTop = Instance.new("Frame")
BorderTop.Name = "BorderTop"
BorderTop.Size = UDim2.new(1, 0, 0, 2)
BorderTop.Position = UDim2.new(0, 0, 0, 0)
BorderTop.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
BorderTop.BorderSizePixel = 0
BorderTop.Parent = MainFrame

local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, -20, 1, -70)
ContentFrame.Position = UDim2.new(0, 10, 0, 60)
ContentFrame.BackgroundTransparency = 1
ContentFrame.BorderSizePixel = 0
ContentFrame.ScrollBarThickness = 6
ContentFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 200, 255)
ContentFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ContentFrame.Parent = MainFrame

local InputSection = Instance.new("Frame")
InputSection.Name = "InputSection"
InputSection.Size = UDim2.new(1, 0, 0, 140)
InputSection.Position = UDim2.new(0, 0, 0, 0)
InputSection.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
InputSection.BorderSizePixel = 0
InputSection.Parent = ContentFrame

local InputLabel = Instance.new("TextLabel")
InputLabel.Name = "InputLabel"
InputLabel.Size = UDim2.new(1, 0, 0, 30)
InputLabel.Position = UDim2.new(0, 0, 0, 0)
InputLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
InputLabel.Text = "📝 SCRIPT INPUT"
InputLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
InputLabel.Font = Enum.Font.GothamBold
InputLabel.TextSize = 14
InputLabel.BorderSizePixel = 0
InputLabel.Parent = InputSection

local TextboxContainer = Instance.new("ScrollingFrame")
TextboxContainer.Name = "TextboxContainer"
TextboxContainer.Size = UDim2.new(1, -20, 1, -40)
TextboxContainer.Position = UDim2.new(0, 10, 0, 35)
TextboxContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
TextboxContainer.BorderSizePixel = 0
TextboxContainer.ScrollBarThickness = 6
TextboxContainer.ScrollBarImageColor3 = Color3.fromRGB(0, 200, 255)
TextboxContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
TextboxContainer.Parent = InputSection

local ScriptTextBox = Instance.new("TextBox")
ScriptTextBox.Name = "ScriptTextBox"
ScriptTextBox.Size = UDim2.new(1, 0, 0, 0)
ScriptTextBox.Position = UDim2.new(0, 5, 0, 5)
ScriptTextBox.AutomaticSize = Enum.AutomaticSize.Y
ScriptTextBox.ClearTextOnFocus = false
ScriptTextBox.PlaceholderText = "-- Enter require scripts here..."
ScriptTextBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
ScriptTextBox.TextColor3 = Color3.fromRGB(220, 220, 255)
ScriptTextBox.Text = ""
ScriptTextBox.TextWrapped = true
ScriptTextBox.TextXAlignment = Enum.TextXAlignment.Left
ScriptTextBox.TextYAlignment = Enum.TextYAlignment.Top
ScriptTextBox.BackgroundTransparency = 1
ScriptTextBox.MultiLine = true
ScriptTextBox.Font = Enum.Font.Code
ScriptTextBox.TextSize = 13
ScriptTextBox.Parent = TextboxContainer

local BackdoorSection = Instance.new("Frame")
BackdoorSection.Name = "BackdoorSection"
BackdoorSection.Size = UDim2.new(1, 0, 0, 140)
BackdoorSection.Position = UDim2.new(0, 0, 0, 150)
BackdoorSection.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
BackdoorSection.BorderSizePixel = 0
BackdoorSection.Parent = ContentFrame

local BackdoorLabel = Instance.new("TextLabel")
BackdoorLabel.Name = "BackdoorLabel"
BackdoorLabel.Size = UDim2.new(1, 0, 0, 30)
BackdoorLabel.Position = UDim2.new(0, 0, 0, 0)
BackdoorLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
BackdoorLabel.Text = "🔍 BACKDOOR SELECTION"
BackdoorLabel.TextColor3 = Color3.fromRGB(200, 200, 255)
BackdoorLabel.Font = Enum.Font.GothamBold
BackdoorLabel.TextSize = 14
BackdoorLabel.BorderSizePixel = 0
BackdoorLabel.Parent = BackdoorSection

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Name = "StatusLabel"
StatusLabel.Size = UDim2.new(1, -20, 0, 20)
StatusLabel.Position = UDim2.new(0, 10, 0, 35)
StatusLabel.BackgroundTransparency = 1
StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
StatusLabel.Text = "Scanning for backdoors..."
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 12
StatusLabel.Parent = BackdoorSection

local BackdoorDropdown = Instance.new("TextButton")
BackdoorDropdown.Name = "BackdoorDropdown"
BackdoorDropdown.Size = UDim2.new(1, -20, 0, 35)
BackdoorDropdown.Position = UDim2.new(0, 10, 0, 60)
BackdoorDropdown.Text = "▼ SELECT BACKDOOR"
BackdoorDropdown.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
BackdoorDropdown.TextColor3 = Color3.fromRGB(220, 220, 255)
BackdoorDropdown.Font = Enum.Font.GothamBold
BackdoorDropdown.TextSize = 13
BackdoorDropdown.AutoButtonColor = false
BackdoorDropdown.Parent = BackdoorSection

local DropdownList = Instance.new("ScrollingFrame")
DropdownList.Name = "DropdownList"
DropdownList.Size = UDim2.new(1, -20, 0, 0)
DropdownList.Position = UDim2.new(0, 10, 0, 100)
DropdownList.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
DropdownList.BorderSizePixel = 0
DropdownList.ClipsDescendants = true
DropdownList.ScrollBarThickness = 4
DropdownList.ScrollBarImageColor3 = Color3.fromRGB(0, 200, 255)
DropdownList.AutomaticCanvasSize = Enum.AutomaticSize.Y
DropdownList.Visible = false
DropdownList.Parent = BackdoorSection

local ButtonContainer = Instance.new("Frame")
ButtonContainer.Name = "ButtonContainer"
ButtonContainer.Size = UDim2.new(1, 0, 0, 60)
ButtonContainer.Position = UDim2.new(0, 0, 0, 300)
ButtonContainer.BackgroundTransparency = 1
ButtonContainer.Parent = ContentFrame

local ExecuteButton = Instance.new("TextButton")
ExecuteButton.Name = "ExecuteButton"
ExecuteButton.Size = UDim2.new(0.48, 0, 1, 0)
ExecuteButton.Position = UDim2.new(0, 0, 0, 0)
ExecuteButton.Text = "🚀 EXECUTE"
ExecuteButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
ExecuteButton.TextColor3 = Color3.new(1, 1, 1)
ExecuteButton.Font = Enum.Font.GothamBold
ExecuteButton.TextSize = 16
ExecuteButton.AutoButtonColor = false
ExecuteButton.Parent = ButtonContainer

local ClearButton = Instance.new("TextButton")
ClearButton.Name = "ClearButton"
ClearButton.Size = UDim2.new(0.48, 0, 1, 0)
ClearButton.Position = UDim2.new(0.52, 0, 0, 0)
ClearButton.Text = "🗑️ CLEAR"
ClearButton.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
ClearButton.TextColor3 = Color3.new(1, 1, 1)
ClearButton.Font = Enum.Font.GothamBold
ClearButton.TextSize = 16
ClearButton.AutoButtonColor = false
ClearButton.Parent = ButtonContainer

local ScriptsSection = Instance.new("Frame")
ScriptsSection.Name = "ScriptsSection"
ScriptsSection.Size = UDim2.new(1, 0, 0, 50)
ScriptsSection.Position = UDim2.new(0, 0, 0, 370)
ScriptsSection.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
ScriptsSection.BorderSizePixel = 0
ScriptsSection.Parent = ContentFrame

local ScriptsButton = Instance.new("TextButton")
ScriptsButton.Name = "ScriptsButton"
ScriptsButton.Size = UDim2.new(1, 0, 1, 0)
ScriptsButton.Position = UDim2.new(0, 0, 0, 0)
ScriptsButton.Text = "📚 PREMIUM SCRIPTS LIBRARY ▼"
ScriptsButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
ScriptsButton.TextColor3 = Color3.fromRGB(220, 220, 255)
ScriptsButton.Font = Enum.Font.GothamBold
ScriptsButton.TextSize = 14
ScriptsButton.AutoButtonColor = false
ScriptsButton.Parent = ScriptsSection

local ScriptsDropdown = Instance.new("ScrollingFrame")
ScriptsDropdown.Name = "ScriptsDropdown"
ScriptsDropdown.Size = UDim2.new(1, 0, 0, 0)
ScriptsDropdown.Position = UDim2.new(0, 0, 0, 430)
ScriptsDropdown.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
ScriptsDropdown.BorderSizePixel = 0
ScriptsDropdown.ClipsDescendants = true
ScriptsDropdown.ScrollBarThickness = 4
ScriptsDropdown.ScrollBarImageColor3 = Color3.fromRGB(0, 200, 255)
ScriptsDropdown.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScriptsDropdown.Visible = false
ScriptsDropdown.Parent = ContentFrame

local function ApplyRoundedCorners(instance)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = instance
end

ApplyRoundedCorners(MainFrame)
ApplyRoundedCorners(InputSection)
ApplyRoundedCorners(BackdoorSection)
ApplyRoundedCorners(BackdoorDropdown)
ApplyRoundedCorners(DropdownList)
ApplyRoundedCorners(ExecuteButton)
ApplyRoundedCorners(ClearButton)
ApplyRoundedCorners(ScriptsSection)
ApplyRoundedCorners(ScriptsDropdown)
ApplyRoundedCorners(CloseButton)
ApplyRoundedCorners(TextboxContainer)

local function SetupButtonHover(button, hoverColor, originalColor)
    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {
            BackgroundColor3 = hoverColor
        }):Play()
    end)
    
    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {
            BackgroundColor3 = originalColor
        }):Play()
    end)
end

SetupButtonHover(ExecuteButton, Color3.fromRGB(0, 180, 255), Color3.fromRGB(0, 150, 255))
SetupButtonHover(ClearButton, Color3.fromRGB(255, 110, 110), Color3.fromRGB(255, 80, 80))
SetupButtonHover(BackdoorDropdown, Color3.fromRGB(50, 50, 75), Color3.fromRGB(40, 40, 60))
SetupButtonHover(ScriptsButton, Color3.fromRGB(50, 50, 75), Color3.fromRGB(40, 40, 60))

CloseButton.MouseEnter:Connect(function()
    TweenService:Create(CloseButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(255, 100, 100)
    }):Play()
end)

CloseButton.MouseLeave:Connect(function()
    TweenService:Create(CloseButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    }):Play()
end)

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local function AnimateBorder()
    while BorderTop.Parent do
        local r = math.random(150, 255)
        local g = math.random(150, 255)
        local b = math.random(150, 255)
        local color = Color3.fromRGB(r, g, b)
        
        TweenService:Create(BorderTop, TweenInfo.new(0.08, Enum.EasingStyle.Linear), {
            BackgroundColor3 = color
        }):Play()
        
        task.wait(0.08)
    end
end

task.spawn(AnimateBorder)

local Backdoors = {}
local SelectedBackdoor = nil
local DropdownOpen = false
local ScriptsOpen = false

local function UpdateDropdownList()
    for _, child in pairs(DropdownList:GetChildren()) do
        if child:IsA("TextButton") then
            child:Destroy()
        end
    end
    
    for index, remote in pairs(Backdoors) do
        local button = Instance.new("TextButton")
        button.Name = "BackdoorButton_" .. index
        button.Size = UDim2.new(1, 0, 0, 32)
        button.Position = UDim2.new(0, 0, 0, (index-1) * 32)
        button.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
        button.TextColor3 = Color3.fromRGB(220, 220, 255)
        button.Text = "⚡ " .. remote.Name
        button.TextXAlignment = Enum.TextXAlignment.Left
        button.Font = Enum.Font.Gotham
        button.TextSize = 12
        button.AutoButtonColor = false
        button.Parent = DropdownList
        
        SetupButtonHover(button, Color3.fromRGB(45, 45, 65), Color3.fromRGB(35, 35, 50))
        
        button.MouseButton1Click:Connect(function()
            SelectedBackdoor = remote
            BackdoorDropdown.Text = "✓ " .. remote.Name
            TweenService:Create(DropdownList, TweenInfo.new(0.25), {
                Size = UDim2.new(1, -20, 0, 0)
            }):Play()
            task.wait(0.25)
            DropdownList.Visible = false
            DropdownOpen = false
        end)
    end
end

local function ScanForBackdoors()
    for _, item in pairs(game:GetDescendants()) do
        if item:IsA("RemoteEvent") then
            local nameLower = item.Name:lower()
            if nameLower:find("server") or nameLower:find("exec") or nameLower:find("load") or nameLower:find("backdoor") then
                table.insert(Backdoors, item)
            end
        end
    end
end

ScanForBackdoors()

if #Backdoors > 0 then
    SelectedBackdoor = Backdoors[1]
    BackdoorDropdown.Text = "✓ " .. SelectedBackdoor.Name
    StatusLabel.Text = "✅ " .. tostring(#Backdoors) .. " BACKDOORS FOUND"
    StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 150)
    UpdateDropdownList()
else
    StatusLabel.Text = "❌ NO BACKDOORS FOUND"
    StatusLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
    BackdoorDropdown.Text = "NO BACKDOORS AVAILABLE"
    BackdoorDropdown.BackgroundColor3 = Color3.fromRGB(60, 30, 30)
end

BackdoorDropdown.MouseButton1Click:Connect(function()
    if #Backdoors == 0 then return end
    
    if DropdownOpen then
        TweenService:Create(DropdownList, TweenInfo.new(0.25), {
            Size = UDim2.new(1, -20, 0, 0)
        }):Play()
        task.wait(0.25)
        DropdownList.Visible = false
    else
        DropdownList.Visible = true
        UpdateDropdownList()
        local height = math.min(#Backdoors * 32, 160)
        TweenService:Create(DropdownList, TweenInfo.new(0.25), {
            Size = UDim2.new(1, -20, 0, height)
        }):Play()
    end
    DropdownOpen = not DropdownOpen
end)

ExecuteButton.MouseButton1Click:Connect(function()
    if SelectedBackdoor then
        ExecuteButton.Text = "EXECUTING..."
        ExecuteButton.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
        
        task.spawn(function()
            SelectedBackdoor:FireServer(ScriptTextBox.Text)
            task.wait(0.5)
            ExecuteButton.Text = "🚀 EXECUTE"
            ExecuteButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
        end)
    end
end)

ClearButton.MouseButton1Click:Connect(function()
    ScriptTextBox.Text = ""
end)

local ScriptNames = {
    "👁️ All Seeing Hand",
    "🎮 K00pgui V9",
    "❄️ Polaria",
    "⚡ SonicElijahMania Gui",
    "😊 Happy Hub SS",
    "🎨 Dryq74 Gui",
    "🐕 Project Shiba",
    "📱 Ipadkidd Gui Reborn",
    "🛡️ Protokidd Gui",
    "🚀 Flying Spaceship",
}

local ScriptCodes = {
    ('require(5375399205).Player("%s")'):format(localUser),
    ('require(17145849501).v9("%s")'):format(localUser),
    ('require(123255432303221):Pload("%s")'):format(localUser),
    ('require(10973009971).sonic("%s")'):format(localUser),
    ('require(78790302691160):Hload("%s")'):format(localUser),
    ('require(134839673375508).Dryq74gui("%s")'):format(localUser),
    ('require(92709411293895):shiba("%s")'):format(localUser),
    ('require(110476458714336).ipadgui("%s")'):format(localUser),
    ('require(95513395921670).protokidd("%s")'):format(localUser),
    ('require(4922372692).load("%s")'):format(localUser),
    ('require(5686002742):Fire("%s")'):format(localUser),
}

for i = 1, #ScriptNames do
    local button = Instance.new("TextButton")
    button.Name = "ScriptButton_" .. i
    button.Size = UDim2.new(1, 0, 0, 38)
    button.Position = UDim2.new(0, 0, 0, (i-1) * 38)
    button.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    button.TextColor3 = Color3.fromRGB(220, 220, 255)
    button.Text = ScriptNames[i]
    button.Font = Enum.Font.Gotham
    button.TextSize = 13
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.AutoButtonColor = false
    button.Parent = ScriptsDropdown
    
    SetupButtonHover(button, Color3.fromRGB(45, 45, 65), Color3.fromRGB(35, 35, 50))
    
    button.MouseButton1Click:Connect(function()
        ScriptTextBox.Text = ScriptCodes[i]
        if ScriptsOpen then
            ScriptsButton.MouseButton1Click:Fire()
        end
    end)
end

ScriptsButton.MouseButton1Click:Connect(function()
    if ScriptsOpen then
        TweenService:Create(ScriptsDropdown, TweenInfo.new(0.25), {
            Size = UDim2.new(1, 0, 0, 0)
        }):Play()
        task.wait(0.25)
        ScriptsDropdown.Visible = false
        ScriptsButton.Text = "📚 PREMIUM SCRIPTS LIBRARY ▼"
    else
        ScriptsDropdown.Visible = true
        local height = math.min(#ScriptNames * 38, 190)
        TweenService:Create(ScriptsDropdown, TweenInfo.new(0.25), {
            Size = UDim2.new(1, 0, 0, height)
        }):Play()
        ScriptsButton.Text = "📚 PREMIUM SCRIPTS LIBRARY ▲"
    end
    ScriptsOpen = not ScriptsOpen
end)

local Shadow = Instance.new("ImageLabel")
Shadow.Name = "Shadow"
Shadow.Size = UDim2.new(1, 10, 1, 10)
Shadow.Position = UDim2.new(0, -5, 0, -5)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://5554236805"
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.7
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceScale = 0.05
Shadow.SliceCenter = Rect.new(23, 23, 277, 277)
Shadow.ZIndex = -1
Shadow.Parent = MainFrame

local function SetHighZIndex(instance)
    instance.ZIndex = 10
    for _, child in pairs(instance:GetChildren()) do
        if child:IsA("GuiObject") then
            child.ZIndex = 11
            SetHighZIndex(child)
        end
    end
end

SetHighZIndex(ScreenGui)
