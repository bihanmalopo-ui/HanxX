--[[ 
      HANXXZZZ MODS V1.4 (FULL INTEGRATION)
    - New: KingItox Chams V1.0 (Highlight System)
    - Fix: Added Chams Toggle to Visual Scene
    - Fix: Added Knob (Bulatan Kecil) to Slider
    - Fix: Removed Close Delay (Instant Toggle)
    - Update: Icon Image Logo + Draggable System
    - Professional System Notification (Rayfield Style)
    - Added: Aimbot Smoothing Slider (Smooth to Snap)
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local TweenService = game:GetService("TweenService")

-- === 1. CONFIG GLOBALS ===
_G.Aimbot = true
_G.AimPart = "Head" 
_G.WallCheck = true
_G.FOVSize = 150
_G.Smoothing = 1 -- 1 = Snap, Higher = Smoother
_G.ShowFOV = true
_G.ESP_Box = true
_G.ESP_Line = true
_G.ESP_Name = true
_G.ESP_Dist = true
_G.ESP_Health = true
_G.ESP_Skeleton = true 
_G.ChamsEnabled = false -- Chams V1.0 Integration
_G.ESP_Color = Color3.fromRGB(255, 255, 255) 
_G.FOV_Color = Color3.fromRGB(0, 255, 255)
_G.ChamsColor = Color3.fromRGB(0, 255, 255)
_G.OutlineColor = Color3.fromRGB(255, 255, 255)

-- === 2. CHAMS LOGIC (HANXXZZ V14) ===
local function ApplyChams(player)
    if player == LocalPlayer then return end

    local function CreateHighlight(character)
        local old = character:FindFirstChild("KingItox_Chams")
        if old then old:Destroy() end

        if not _G.ChamsEnabled then return end

        local highlight = Instance.new("Highlight")
        highlight.Name = "KingItox_Chams"
        highlight.Parent = character
        highlight.FillColor = _G.ChamsColor
        highlight.OutlineColor = _G.OutlineColor
        highlight.FillTransparency = 0.5
        highlight.OutlineTransparency = 0
        highlight.Adornee = character
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    end

    if player.Character then CreateHighlight(player.Character) end
    player.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        CreateHighlight(char)
    end)
end

-- === 3. UI CONSTRUCTION ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HanxXZzz_V14"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

-- NOTIFICATION SYSTEM
local NotifHolder = Instance.new("Frame")
NotifHolder.Name = "NotifHolder"
NotifHolder.Parent = ScreenGui
NotifHolder.Size = UDim2.new(0, 300, 1, 0)
NotifHolder.Position = UDim2.new(1, -310, 0, 0)
NotifHolder.BackgroundTransparency = 1

local NotifList = Instance.new("UIListLayout")
NotifList.Parent = NotifHolder
NotifList.VerticalAlignment = Enum.VerticalAlignment.Bottom
NotifList.SortOrder = Enum.SortOrder.LayoutOrder
NotifList.Padding = UDim.new(0, 10)

local function Notify(title, text, duration)
    duration = duration or 5
    local NotifFrame = Instance.new("Frame")
    NotifFrame.Size = UDim2.new(1, 0, 0, 80)
    NotifFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    NotifFrame.BackgroundTransparency = 0.1
    NotifFrame.BorderSizePixel = 0
    NotifFrame.Position = UDim2.new(1.2, 0, 0, 0)
    NotifFrame.Parent = NotifHolder

    local NCorn = Instance.new("UICorner", NotifFrame)
    NCorn.CornerRadius = UDim.new(0, 8)
    local NStroke = Instance.new("UIStroke", NotifFrame)
    NStroke.Color = Color3.fromRGB(0, 255, 255)
    NStroke.Transparency = 0.6

    local NTitle = Instance.new("TextLabel", NotifFrame)
    NTitle.Size = UDim2.new(1, -20, 0, 30); NTitle.Position = UDim2.new(0, 15, 0, 5)
    NTitle.Text = title; NTitle.TextColor3 = Color3.fromRGB(0, 255, 255)
    NTitle.TextSize = 14; NTitle.Font = Enum.Font.GothamBold; NTitle.TextXAlignment = "Left"; NTitle.BackgroundTransparency = 1

    local NDesc = Instance.new("TextLabel", NotifFrame)
    NDesc.Size = UDim2.new(1, -30, 0, 40); NDesc.Position = UDim2.new(0, 15, 0, 30)
    NDesc.Text = text; NDesc.TextColor3 = Color3.fromRGB(200, 200, 200)
    NDesc.TextSize = 12; NDesc.Font = Enum.Font.Gotham; NDesc.TextWrapped = true; NDesc.TextXAlignment = "Left"; NDesc.TextYAlignment = "Top"; NDesc.BackgroundTransparency = 1

    local TimerBar = Instance.new("Frame", NotifFrame)
    TimerBar.Size = UDim2.new(1, 0, 0, 3); TimerBar.Position = UDim2.new(0, 0, 1, -3)
    TimerBar.BackgroundColor3 = Color3.fromRGB(0, 255, 255); TimerBar.BorderSizePixel = 0
    Instance.new("UICorner", TimerBar).CornerRadius = UDim.new(0, 8)

    TweenService:Create(NotifFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Position = UDim2.new(0, 0, 0, 0)}):Play()
    TweenService:Create(TimerBar, TweenInfo.new(duration, Enum.EasingStyle.Linear), {Size = UDim2.new(0, 0, 0, 3)}):Play()

    task.delay(duration, function()
        TweenService:Create(NotifFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quint), {Position = UDim2.new(1.2, 0, 0, 0), BackgroundTransparency = 1}):Play()
        task.wait(0.5); NotifFrame:Destroy()
    end)
end

-- MAIN INTERFACE
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 460, 0, 350)
MainFrame.Position = UDim2.new(0.5, -230, 0.5, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.BackgroundTransparency = 0.15
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local Canvas = Instance.new("CanvasGroup")
Canvas.Size = UDim2.new(1, 0, 1, 0); Canvas.BackgroundTransparency = 1; Canvas.Parent = MainFrame

Instance.new("UIStroke", MainFrame).Color = Color3.fromRGB(0, 200, 255)
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 15)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 125, 1, 0); Sidebar.BackgroundColor3 = Color3.fromRGB(15, 15, 20); Sidebar.Parent = Canvas
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 15)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50); Title.Position = UDim2.new(0, 0, 0, 10); Title.BackgroundTransparency = 1
Title.Text = "KINGITOX"; Title.TextColor3 = Color3.fromRGB(0, 255, 255); Title.TextSize = 18; Title.Font = "GothamBold"; Title.Parent = Sidebar

local InfoPanel = Instance.new("Frame")
InfoPanel.Size = UDim2.new(1, -10, 0, 70); InfoPanel.Position = UDim2.new(0, 5, 1, -75); InfoPanel.BackgroundTransparency = 1; InfoPanel.Parent = Sidebar

local function CreateInfoLabel(text, pos, color)
    local L = Instance.new("TextLabel")
    L.Size = UDim2.new(1, 0, 0, 15); L.Position = pos; L.BackgroundTransparency = 1; L.Text = text
    L.TextColor3 = color or Color3.fromRGB(150, 150, 150); L.TextSize = 9; L.Font = "Code"; L.Parent = InfoPanel
    return L
end

local FPSLabel = CreateInfoLabel("FPS: --", UDim2.new(0,0,0,0), Color3.fromRGB(0, 255, 255))
local TimeLabel = CreateInfoLabel("JAM: --:--", UDim2.new(0,0,0,15))
CreateInfoLabel("V1.3 STABLE", UDim2.new(0,0,0,30))

local SceneContainer = Instance.new("Frame")
SceneContainer.Size = UDim2.new(1, -145, 1, -30); SceneContainer.Position = UDim2.new(0, 135, 0, 15); SceneContainer.BackgroundTransparency = 1; SceneContainer.Parent = Canvas

local Scenes = {}
local function CreateScene(name)
    local s = Instance.new("ScrollingFrame")
    s.Name = name .. "Scene"; s.Size = UDim2.new(1, 0, 1, 0); s.BackgroundTransparency = 1; s.Visible = false; s.ScrollBarThickness = 0; s.Parent = SceneContainer
    Instance.new("UIListLayout", s).Padding = UDim.new(0, 8); Scenes[name] = s; return s
end

local CombatScene = CreateScene("Combat"); local VisualScene = CreateScene("Visual"); local SettingsScene = CreateScene("Settings")

local function CreateNavButton(name, icon)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0.8, 0, 0, 38); Btn.BackgroundColor3 = Color3.fromRGB(25, 25, 35); Btn.Text = icon; Btn.TextColor3 = Color3.new(1,1,1); Btn.Font = "GothamBold"; Btn.TextSize = 18; Btn.Parent = Sidebar
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)
    Btn.MouseButton1Click:Connect(function() for i, v in pairs(Scenes) do v.Visible = (i == name) end end)
end

local SidebarList = Instance.new("UIListLayout", Sidebar); SidebarList.Padding = UDim.new(0, 10); SidebarList.HorizontalAlignment = "Center"
local SidebarPad = Instance.new("UIPadding", Sidebar); SidebarPad.PaddingTop = UDim.new(0, 60); SidebarPad.Parent = Sidebar

CreateNavButton("Combat", "🎯"); CreateNavButton("Esp", "👁️"); CreateNavButton("Settings", "⚙️")
Scenes.Combat.Visible = true

-- COMPONENT: SLIDER
local function CreateSlider(parent, text, min, max, default, callback)
    local Frame = Instance.new("Frame", parent)
    Frame.Size = UDim2.new(1, -5, 0, 55); Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 32); Frame.BackgroundTransparency = 0.3; Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)
    local L = Instance.new("TextLabel", Frame); L.Size = UDim2.new(1, 0, 0, 30); L.Position = UDim2.new(0, 15, 0, 2); L.BackgroundTransparency = 1; L.Text = text .. ": " .. default; L.TextColor3 = Color3.fromRGB(220, 220, 220); L.TextSize = 11; L.Font = "Gotham"; L.TextXAlignment = "Left"
    local Bar = Instance.new("TextButton", Frame); Bar.Size = UDim2.new(0.85, 0, 0, 4); Bar.Position = UDim2.new(0.07, 0, 0.75, 0); Bar.BackgroundColor3 = Color3.fromRGB(50, 50, 60); Bar.Text = ""; Bar.AutoButtonColor = false
    local Fill = Instance.new("Frame", Bar); Fill.Size = UDim2.new((default-min)/(max-min), 0, 1, 0); Fill.BackgroundColor3 = Color3.fromRGB(0, 255, 255); Fill.BorderSizePixel = 0
    local Knob = Instance.new("Frame", Fill); Knob.Size = UDim2.new(0, 10, 0, 10); Knob.Position = UDim2.new(1, -5, 0.5, -5); Knob.BackgroundColor3 = Color3.new(1,1,1); Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)
    
    local function Update(input)
        local relativePos = math.clamp((input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
        Fill.Size = UDim2.new(relativePos, 0, 1, 0); local val = math.floor(min + (relativePos * (max - min))); L.Text = text .. ": " .. val; callback(val)
    end
    local dragging = false
    Bar.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true Update(i) end end)
    UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then Update(i) end end)
    UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
end

-- COMPONENT: TOGGLE
local function CreateToggle(parent, text, default, callback)
    local Frame = Instance.new("Frame", parent)
    Frame.Size = UDim2.new(1, -5, 0, 42); Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 32); Frame.BackgroundTransparency = 0.3; Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)
    local L = Instance.new("TextLabel", Frame); L.Size = UDim2.new(0.7, 0, 1, 0); L.Position = UDim2.new(0, 15, 0, 0); L.BackgroundTransparency = 1; L.Text = text; L.TextColor3 = Color3.fromRGB(220, 220, 220); L.TextSize = 13; L.Font = "Gotham"; L.TextXAlignment = "Left"
    local B = Instance.new("TextButton", Frame); B.Size = UDim2.new(0, 46, 0, 22); B.Position = UDim2.new(1, -60, 0.5, -11); B.BackgroundColor3 = default and Color3.fromRGB(0, 200, 255) or Color3.fromRGB(50, 50, 60); B.Text = ""; Instance.new("UICorner", B).CornerRadius = UDim.new(1, 0)
    local Dot = Instance.new("Frame", B); Dot.Size = UDim2.new(0, 16, 0, 16); Dot.Position = default and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 4, 0.5, -8); Dot.BackgroundColor3 = Color3.new(1,1,1); Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)
    
    local state = default
    B.MouseButton1Click:Connect(function()
        state = not state; callback(state)
        B.BackgroundColor3 = state and Color3.fromRGB(0, 200, 255) or Color3.fromRGB(50, 50, 60)
        Dot:TweenPosition(state and UDim2.new(1, -20, 0.5, -8) or UDim2.new(0, 4, 0.5, -8), "Out", "Quad", 0.1)
        Notify("HANXXZZZ", text .. " diubah ke: " .. tostring(state), 2)
    end)
end

-- COMPONENT: COLOR SELECTOR
local function CreateColorButton(parent, text, default, callback)
    local Frame = Instance.new("Frame", parent)
    Frame.Size = UDim2.new(1, -5, 0, 42); Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 32); Instance.new("UICorner", Frame)
    local L = Instance.new("TextLabel", Frame); L.Size = UDim2.new(0.6, 0, 1, 0); L.Position = UDim2.new(0, 15, 0, 0); L.BackgroundTransparency = 1; L.Text = text; L.TextColor3 = Color3.fromRGB(220, 220, 220)
    local ColorBtn = Instance.new("TextButton", Frame); ColorBtn.Size = UDim2.new(0, 60, 0, 22); ColorBtn.Position = UDim2.new(1, -75, 0.5, -11); ColorBtn.BackgroundColor3 = default; ColorBtn.Text = ""; Instance.new("UICorner", ColorBtn)
    local colors = {Color3.new(1,1,1), Color3.new(0,1,1), Color3.new(0,1,0), Color3.new(1,0,0), Color3.new(1,1,0), Color3.new(1,0,1)}
    local idx = 1
    ColorBtn.MouseButton1Click:Connect(function() idx = idx >= #colors and 1 or idx + 1; local c = colors[idx]; ColorBtn.BackgroundColor3 = c; callback(c) end)
end

-- POPULATE
CreateToggle(CombatScene, "Snap Aimbot", _G.Aimbot, function(v) _G.Aimbot = v end)
CreateToggle(CombatScene, "Wall Check", _G.WallCheck, function(v) _G.WallCheck = v end)
CreateSlider(CombatScene, "FOV Size", 50, 500, _G.FOVSize, function(v) _G.FOVSize = v end)
-- Fitur Baru: Aimbot Smoothing
CreateSlider(CombatScene, "Aimbot Smooth", 1, 10, _G.Smoothing, function(v) _G.Smoothing = v end)

local PartBtn = Instance.new("TextButton", CombatScene); PartBtn.Size = UDim2.new(1, -5, 0, 42); PartBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 32); PartBtn.Text = "Aim Part: " .. _G.AimPart; PartBtn.TextColor3 = Color3.new(1,1,1); Instance.new("UICorner", PartBtn)
PartBtn.MouseButton1Click:Connect(function() 
    if _G.AimPart == "Head" then _G.AimPart = "HumanoidRootPart"; PartBtn.Text = "Aim Part: Torso" 
    else _G.AimPart = "Head"; PartBtn.Text = "Aim Part: Head" end 
    Notify("HANXXZZZ", "Target diubah ke " .. _G.AimPart, 2)
end)

-- VISUALS POPULATE (Integrated Chams)
CreateToggle(VisualScene, "Enable Chams (Highlight)", _G.ChamsEnabled, function(v) 
    _G.ChamsEnabled = v 
    for _, p in pairs(Players:GetPlayers()) do ApplyChams(p) end 
end)
CreateToggle(VisualScene, "Esp Skeleton", _G.ESP_Skeleton, function(v) _G.ESP_Skeleton = v end)
CreateToggle(VisualScene, "Esp Box", _G.ESP_Box, function(v) _G.ESP_Box = v end)
CreateToggle(VisualScene, "Esp Line", _G.ESP_Line, function(v) _G.ESP_Line = v end)
CreateToggle(VisualScene, "Esp Health", _G.ESP_Health, function(v) _G.ESP_Health = v end)
CreateToggle(VisualScene, "Esp Distance", _G.ESP_Dist, function(v) _G.ESP_Dist = v end)
CreateToggle(VisualScene, "Esp Name", _G.ESP_Name, function(v) _G.ESP_Name = v end)

CreateColorButton(SettingsScene, "ESP Color", _G.ESP_Color, function(c) _G.ESP_Color = c end)
CreateColorButton(SettingsScene, "FOV Color", _G.FOV_Color, function(c) _G.FOV_Color = c end)
CreateToggle(SettingsScene, "Show FOV Circle", _G.ShowFOV, function(v) _G.ShowFOV = v end)

-- DRAG & TOGGLE SYSTEM
local function EnableDrag(f)
    local d, p
    f.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then d = i.Position p = f.Position end end)
    UIS.InputChanged:Connect(function(i) if d and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local dl = i.Position - d f.Position = UDim2.new(p.X.Scale, p.X.Offset + dl.X, p.Y.Scale, p.Y.Offset + dl.Y) end end)
    UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then d = nil end end)
end

local OpenBtn = Instance.new("ImageButton", ScreenGui)
OpenBtn.Size = UDim2.new(0, 60, 0, 60); OpenBtn.Position = UDim2.new(0, 20, 0, 150); OpenBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 20); OpenBtn.Image = "rbxassetid://134707255194162"; Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", OpenBtn).Color = Color3.fromRGB(0, 255, 255)
OpenBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

EnableDrag(OpenBtn); EnableDrag(MainFrame)

-- === 4. CORE LOGICS ===
local function IsVisible(targetPart)
    if not _G.WallCheck then return true end
    local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude; params.FilterDescendantsInstances = {LocalPlayer.Character, targetPart.Parent, Camera}
    local result = workspace:Raycast(Camera.CFrame.Position, (targetPart.Position - Camera.CFrame.Position).Unit * (targetPart.Position - Camera.CFrame.Position).Magnitude, params)
    return result == nil
end

local circle = Drawing.new("Circle"); circle.Thickness = 2; circle.Filled = false

local drawings = {}
local function CreateESP(player)
    if player == LocalPlayer then return end
    drawings[player] = {
        l1 = Drawing.new("Line"), l2 = Drawing.new("Line"), l3 = Drawing.new("Line"), l4 = Drawing.new("Line"),
        line = Drawing.new("Line"), name = Drawing.new("Text"), dist = Drawing.new("Text"), health = Drawing.new("Line"),
        skeleton = {}
    }
    local d = drawings[player]
    d.name.Size = 14; d.name.Center = true; d.name.Outline = true; d.dist.Size = 13; d.dist.Center = true; d.dist.Outline = true
    for i=1, 6 do d.skeleton[i] = Drawing.new("Line"); d.skeleton[i].Thickness = 1 end
end

for _, p in pairs(Players:GetPlayers()) do CreateESP(p); ApplyChams(p) end
Players.PlayerAdded:Connect(function(p) CreateESP(p); ApplyChams(p) end)

RunService.RenderStepped:Connect(function(dt)
    FPSLabel.Text = "FPS: " .. math.floor(1/dt); TimeLabel.Text = "JAM: " .. os.date("%H:%M:%S")
    circle.Visible = _G.ShowFOV; circle.Position = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2); circle.Radius = _G.FOVSize; circle.Color = _G.FOV_Color
    
    local closest = nil; local shortestDist = _G.FOVSize
    for p, d in pairs(drawings) do
        local char = p.Character; local head = char and char:FindFirstChild("Head"); local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if head and hrp and char:FindFirstChild("Humanoid") and char.Humanoid.Health > 0 then
            local pos, vis = Camera:WorldToViewportPoint(hrp.Position)
            if vis then
                local bS = 2500 / pos.Z; local x, y = pos.X - bS/2, pos.Y - bS/2
                for i=1,4 do d["l"..i].Visible = _G.ESP_Box; d["l"..i].Color = _G.ESP_Color end
                if _G.ESP_Box then
                    d.l1.From, d.l1.To = Vector2.new(x, y), Vector2.new(x+bS, y)
                    d.l2.From, d.l2.To = Vector2.new(x+bS, y), Vector2.new(x+bS, y+bS)
                    d.l3.From, d.l3.To = Vector2.new(x+bS, y+bS), Vector2.new(x, y+bS)
                    d.l4.From, d.l4.To = Vector2.new(x, y+bS), Vector2.new(x, y)
                end
                
                local function DrawBone(idx, p1, p2)
                    local line = d.skeleton[idx]
                    if p1 and p2 and _G.ESP_Skeleton then
                        local v1, vis1 = Camera:WorldToViewportPoint(p1.Position)
                        local v2, vis2 = Camera:WorldToViewportPoint(p2.Position)
                        if vis1 and vis2 then line.Visible = true; line.From = Vector2.new(v1.X, v1.Y); line.To = Vector2.new(v2.X, v2.Y); line.Color = _G.ESP_Color
                        else line.Visible = false end
                    else line.Visible = false end
                end
                DrawBone(1, head, char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"))
                DrawBone(2, char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"), char:FindFirstChild("LeftUpperArm") or char:FindFirstChild("Left Arm"))
                DrawBone(3, char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"), char:FindFirstChild("RightUpperArm") or char:FindFirstChild("Right Arm"))
                DrawBone(4, char:FindFirstChild("LowerTorso") or char:FindFirstChild("Torso"), char:FindFirstChild("LeftUpperLeg") or char:FindFirstChild("Left Leg"))
                DrawBone(5, char:FindFirstChild("LowerTorso") or char:FindFirstChild("Torso"), char:FindFirstChild("RightUpperLeg") or char:FindFirstChild("Right Leg"))
                DrawBone(6, char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso"), char:FindFirstChild("LowerTorso") or char:FindFirstChild("Torso"))

                d.line.Visible = _G.ESP_Line; d.line.Color = _G.ESP_Color; d.line.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y); d.line.To = Vector2.new(pos.X, pos.Y + bS/2)
                d.name.Visible = _G.ESP_Name; d.name.Color = _G.ESP_Color; d.name.Text = p.Name; d.name.Position = Vector2.new(pos.X, y - 18)
                d.dist.Visible = _G.ESP_Dist; d.dist.Color = _G.ESP_Color; d.dist.Text = "["..math.floor((Camera.CFrame.Position-hrp.Position).Magnitude).."m]"; d.dist.Position = Vector2.new(pos.X, y - 5)
                d.health.Visible = _G.ESP_Health; if _G.ESP_Health then local hp = char.Humanoid.Health/char.Humanoid.MaxHealth; d.health.From = Vector2.new(x-6, y+bS); d.health.To = Vector2.new(x-6, y+bS-(bS*hp)); d.health.Color = Color3.fromHSV(hp*0.33, 1, 1) end

                local tp = char:FindFirstChild(_G.AimPart)
                if tp then local mag = (Vector2.new(pos.X, pos.Y) - circle.Position).Magnitude; if mag < shortestDist and IsVisible(tp) then shortestDist = mag; closest = tp end end
            else
                for i=1,4 do d["l"..i].Visible = false end d.line.Visible = false; d.name.Visible = false; d.dist.Visible = false; d.health.Visible = false; for i=1,6 do d.skeleton[i].Visible = false end
            end
        else
            for i=1,4 do d["l"..i].Visible = false end d.line.Visible = false; d.name.Visible = false; d.dist.Visible = false; d.health.Visible = false; for i=1,6 do d.skeleton[i].Visible = false end
        end
    end
    -- AIMBOT LOGIC WITH SMOOTHING
    if closest and _G.Aimbot then 
        local targetCFrame = CFrame.lookAt(Camera.CFrame.Position, closest.Position)
        local smoothAmount = 1 / _G.Smoothing -- Menghitung faktor lerp (1 = snap)
        Camera.CFrame = Camera.CFrame:Lerp(targetCFrame, smoothAmount) 
    end
end)

Notify("HANXXZZ MODS V14", "Skrip dimuat! Selamat beraksi, King.", 5)