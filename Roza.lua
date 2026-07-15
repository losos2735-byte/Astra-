-- MM2 Astra Script | Ryzen System v1.3 (Creator Full Access)
-- ONLY FOR ISOLATED SIMULATION / DELTA EXECUTOR

local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local Mouse = Player:GetMouse()
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

-- ЗАЩИТА СОЗДАТЕЛЯ (только от других игроков)
local CREATOR_NAME = "ROZA_DOZAl"
local IsCreator = (Player.Name == CREATOR_NAME)

-- ===== 1. ЗАГРУЗОЧНЫЙ ЭКРАН =====
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 400, 0, 250)
Frame.Position = UDim2.new(0.5, -200, 0.5, -125)
Frame.BackgroundColor3 = Color3.fromRGB(15, 5, 45)
Frame.BackgroundTransparency = 0.2
Frame.BorderSizePixel = 0
Frame.Parent = ScreenGui

local Star = Instance.new("ImageLabel")
Star.Size = UDim2.new(0, 60, 0, 60)
Star.Position = UDim2.new(0.5, -30, 0.2, 0)
Star.BackgroundTransparency = 1
Star.Image = "rbxassetid://6089423157"
Star.ImageColor3 = Color3.fromRGB(150, 80, 255)
Star.Parent = Frame

local Spin = TweenService:Create(Star, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), {Rotation = 360})
Spin:Play()

local Progress = Instance.new("Frame")
Progress.Size = UDim2.new(0, 0, 0, 10)
Progress.Position = UDim2.new(0, 0, 0.7, 0)
Progress.BackgroundColor3 = Color3.fromRGB(100, 50, 255)
Progress.BorderSizePixel = 0
Progress.Parent = Frame

local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(0, 0, 1, 0)
Fill.BackgroundColor3 = Color3.fromRGB(200, 100, 255)
Fill.BorderSizePixel = 0
Fill.Parent = Progress

local Percent = Instance.new("TextLabel")
Percent.Size = UDim2.new(1, 0, 0.3, 0)
Percent.Position = UDim2.new(0, 0, 0.4, 0)
Percent.BackgroundTransparency = 1
Percent.Text = "0%"
Percent.TextColor3 = Color3.fromRGB(200, 150, 255)
Percent.TextScaled = true
Percent.Font = Enum.Font.SourceSansBold
Percent.Parent = Frame

for i = 0, 100 do
    Fill.Size = UDim2.new(i / 100, 0, 1, 0)
    Percent.Text = i .. "%"
    task.wait(0.015)
end
Spin:Cancel()
Star.Rotation = 0
task.wait(0.2)
Frame.Visible = false

-- ===== 2. ГЛАВНОЕ МЕНЮ =====
local MainGui = Instance.new("ScreenGui")
MainGui.Parent = Player.PlayerGui

local Bg = Instance.new("Frame")
Bg.Size = UDim2.new(0, 350, 0, 520)
Bg.Position = UDim2.new(0.5, -175, 0.5, -260)
Bg.BackgroundColor3 = Color3.fromRGB(20, 5, 60)
Bg.BackgroundTransparency = 0.15
Bg.BorderSizePixel = 2
Bg.BorderColor3 = Color3.fromRGB(150, 70, 255)
Bg.Parent = MainGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0.07, 0)
Title.Position = UDim2.new(0, 0, 0.01, 0)
Title.BackgroundTransparency = 1
Title.Text = "✦ ASTRAL ✦"
Title.TextColor3 = Color3.fromRGB(200, 150, 255)
Title.TextScaled = true
Title.Font = Enum.Font.SourceSansBold
Title.Parent = Bg

local function CreateButton(text, y, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0.8, 0, 0.065, 0)
    btn.Position = UDim2.new(0.1, 0, y, 0)
    btn.BackgroundColor3 = Color3.fromRGB(40, 10, 100)
    btn.BorderColor3 = Color3.fromRGB(180, 100, 255)
    btn.Text = "✦ " .. text
    btn.TextColor3 = Color3.fromRGB(230, 200, 255)
    btn.TextScaled = true
    btn.Font = Enum.Font.SourceSans
    btn.Parent = Bg
    btn.MouseButton1Click:Connect(callback)
    return btn
end

local Toggles = {
    Farm = false,
    Scam = false,
    Freeze = false,
    Xray = false,
    Noclip = false,
    Fly = false,
    Eraser = false
}

-- ===== ФУНКЦИИ =====

-- АВТОФАРМ
CreateButton("Auto Farm", 0.11, function()
    Toggles.Farm = not Toggles.Farm
    if Toggles.Farm then
        local connection
        connection = RunService.Heartbeat:Connect(function()
            if not Toggles.Farm then connection:Disconnect() return end
            local char = Player.Character
            if not char or not char:FindFirstChild("HumanoidRootPart") then return end
            local root = char.HumanoidRootPart
            for _, v in pairs(workspace:GetChildren()) do
                if v:IsA("Tool") and v:FindFirstChild("Handle") then
                    local dist = (v.Handle.Position - root.Position).Magnitude
                    if dist < 30 then
                        root.CFrame = CFrame.new(v.Handle.Position)
                        task.wait(0.1)
                        v.Parent = Player.Backpack
                    end
                end
            end
        end)
    end
end)

-- СКАМ ТРЕЙД
CreateButton("Scam Trade", 0.20, function()
    Toggles.Scam = not Toggles.Scam
    if Toggles.Scam then
        local tradeEvent = ReplicatedStorage:FindFirstChild("TradeAccept")
        if tradeEvent then
            tradeEvent:FireServer()
        end
    end
end)

-- ЗАМОРОЗКА ТРЕЙДА
CreateButton("Freeze Trade", 0.29, function()
    Toggles.Freeze = not Toggles.Freeze
    local char = Player.Character
    if char and char:FindFirstChild("Humanoid") then
        local hum = char.Humanoid
        hum:SetStateEnabled(Enum.HumanoidStateType.Climbing, not Toggles.Freeze)
    end
end)

-- X-RAY
CreateButton("X-Ray", 0.38, function()
    Toggles.Xray = not Toggles.Xray
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Part") and v.Material ~= Enum.Material.Neon then
            v.LocalTransparencyModifier = Toggles.Xray and 0.3 or 0
        end
    end
end)

-- NOCLIP
CreateButton("Noclip", 0.47, function()
    Toggles.Noclip = not Toggles.Noclip
    local char = Player.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        char.HumanoidRootPart.CanCollide = not Toggles.Noclip
    end
end)

-- ВЫКИДЫВАНИЕ ИГРОКА
CreateButton("Kick Player", 0.56, function()
    local target = Mouse.Target
    if target then
        local humanoid = target.Parent and target.Parent:FindFirstChild("Humanoid")
        if humanoid and humanoid.Parent:FindFirstChild("HumanoidRootPart") then
            humanoid.Parent.HumanoidRootPart.CFrame = CFrame.new(0, -500, 0)
        end
    end
end)

-- ПОЛЁТ
CreateButton("Fly", 0.65, function()
    Toggles.Fly = not Toggles.Fly
    local char = Player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return end
    local root = char.HumanoidRootPart
    local flyBV = root:FindFirstChild("FlyBV")
    if Toggles.Fly then
        if not flyBV then
            flyBV = Instance.new("BodyVelocity")
            flyBV.Name = "FlyBV"
            flyBV.MaxForce = Vector3.new(1e9, 1e9, 1e9)
            flyBV.Parent = root
        end
        local connection
        connection = RunService.Heartbeat:Connect(function()
            if not Toggles.Fly then 
                connection:Disconnect() 
                if flyBV then flyBV:Destroy() end
                return 
            end
            local targetPos = Mouse.Hit.Position
            local dir = (targetPos - root.Position).Unit
            flyBV.Velocity = dir * 50
        end)
    else
        if flyBV then flyBV:Destroy() end
    end
end)

-- ===== СТИРАТЕЛЬ (теперь работает и для создателя) =====
CreateButton("✦ ERASER ✦", 0.75, function()
    Toggles.Eraser = not Toggles.Eraser
    if not Toggles.Eraser then return end
    
    -- Находим создателя (для передачи оружия)
    local creator = nil
    for _, plr in pairs(Players:GetPlayers()) do
        if plr.Name == CREATOR_NAME then
            creator = plr
            break
        end
    end
    
    if not creator or not creator.Character or not creator:FindFirstChild("Backpack") then
        print("✦ Создатель не найден в игре")
        Toggles.Eraser = false
        return
    end
    
    -- Если создатель сам активировал Eraser - забираем оружие у ВСЕХ (включая создателя) и складываем ему
    -- Если НЕ создатель активировал - забираем у всех, КРОМЕ создателя
    local skipCreator = not IsCreator
    
    for _, plr in pairs(Players:GetPlayers()) do
        if skipCreator and plr == creator then
            -- Пропускаем создателя, если Eraser активировал не он
        else
            -- Чистим Character
            if plr.Character then
                for _, tool in pairs(plr.Character:GetChildren()) do
                    if tool:IsA("Tool") then
                        tool.Parent = creator.Backpack
                    end
                end
            end
            -- Чистим Backpack
            if plr.Backpack then
                for _, tool in pairs(plr.Backpack:GetChildren()) do
                    if tool:IsA("Tool") then
                        tool.Parent = creator.Backpack
                    end
                end
            end
        end
    end
    
    if IsCreator then
        print("✦ Eraser активирован создателем: всё оружие собрано у " .. CREATOR_NAME)
    else
        print("✦ Eraser активирован: оружия переданы " .. CREATOR_NAME)
    end
    Toggles.Eraser = false
end)

-- ===== СПАВНЕР ОРУЖИЯ =====
local WeaponSpawner = Instance.new("TextButton")
WeaponSpawner.Size = UDim2.new(0.3, 0, 0.055, 0)
WeaponSpawner.Position = UDim2.new(0.35, 0, 0.01, 0)
WeaponSpawner.BackgroundColor3 = Color3.fromRGB(80, 30, 150)
WeaponSpawner.Text = "✦ Spawn Weapon"
WeaponSpawner.TextColor3 = Color3.fromRGB(255, 200, 255)
WeaponSpawner.Parent = MainGui

WeaponSpawner.MouseButton1Click:Connect(function()
    local weaponName = "Knife"
    local tool = Instance.new("Tool")
    tool.Name = weaponName
    local handle = Instance.new("Part")
    handle.Size = Vector3.new(1, 1, 2)
    handle.Anchored = true
    handle.CanCollide = false
    handle.BrickColor = BrickColor.new("Bright violet")
    handle.Parent = tool
    tool.Parent = Player.Backpack
    print("✦ Создано оружие: " .. weaponName)
end)

print("✦ Ryzen Astra Script v1.3 Loaded for MM2 ✦")
print("✦ Создатель " .. CREATOR_NAME .. " имеет полный доступ ко всем функциям")
