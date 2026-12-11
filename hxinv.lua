-- hxkantp | Steal a Brainrot - Sadece Invisible
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer

-- Eski GUI varsa temizle
if CoreGui:FindFirstChild("hxkantp_INV") then
    CoreGui.hxkantp_INV:Destroy()
end

-- ANA GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "hxkantp_INV"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = CoreGui

-- İNV LOGOSU (Sol Alt Köşe)
local INVLogo = Instance.new("TextButton")
INVLogo.Size = UDim2.new(0, 55, 0, 55)
INVLogo.Position = UDim2.new(0, 20, 1, -75)
INVLogo.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
INVLogo.Text = "İNV"
INVLogo.TextColor3 = Color3.fromRGB(255, 30, 30)
INVLogo.TextSize = 18
INVLogo.Font = Enum.Font.GothamBold
INVLogo.AutoButtonColor = false
INVLogo.Parent = ScreenGui
Instance.new("UICorner", INVLogo).CornerRadius = UDim.new(1, 0)

local LogoStroke = Instance.new("UIStroke", INVLogo)
LogoStroke.Color = Color3.fromRGB(200, 20, 20)
LogoStroke.Thickness = 2.5

-- TEK BUTONLUK MENÜ (Logonun yanında açılır)
local MenuFrame = Instance.new("Frame")
MenuFrame.Size = UDim2.new(0, 180, 0, 65)
MenuFrame.Position = UDim2.new(0, 85, 1, -80)
MenuFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MenuFrame.BorderSizePixel = 0
MenuFrame.Visible = false
MenuFrame.Parent = ScreenGui
Instance.new("UICorner", MenuFrame).CornerRadius = UDim.new(0, 10)

local MenuStroke = Instance.new("UIStroke", MenuFrame)
MenuStroke.Color = Color3.fromRGB(200, 20, 20)
MenuStroke.Thickness = 2

-- INVISIBLE BUTONU
local InvisBtn = Instance.new("TextButton")
InvisBtn.Size = UDim2.new(1, -20, 0, 45)
InvisBtn.Position = UDim2.new(0, 10, 0, 10)
InvisBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
InvisBtn.Text = "👻 Görünmez: KAPALI"
InvisBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
InvisBtn.Font = Enum.Font.GothamBold
InvisBtn.TextSize = 14
InvisBtn.Parent = MenuFrame
Instance.new("UICorner", InvisBtn).CornerRadius = UDim.new(0, 6)

-- MANTIK (Menü Aç/Kapat)
INVLogo.MouseButton1Click:Connect(function()
    MenuFrame.Visible = not MenuFrame.Visible
end)

-- GÖRÜNMEZLİK MANTIĞI
local isInvisible = false

local function makeInvisible(state)
    local char = LP.Character
    if not char then return end

    -- Karakterin tüm parçalarını bul ve görünmez yap
    for _, part in pairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            if state then
                part.LocalTransparencyModifier = 1
                part.Transparency = 1
            else
                if part.Name ~= "HumanoidRootPart" then
                    part.LocalTransparencyModifier = 0
                    part.Transparency = 0
                end
            end
        elseif part:IsA("Decal") or part:IsA("Texture") then
            part.Transparency = state and 1 or 0
        end
    end

    -- Eğer elinde bir Brainrot tutuyorsa onu da görünmez yap
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Model") and obj:FindFirstChild("Humanoid") then
            local isWeldedToMe = false
            for _, child in pairs(obj:GetChildren()) do
                if child:IsA("Weld") or child:IsA("Motor6D") then
                    if (child.Part0 and child.Part0:IsDescendantOf(char)) or (child.Part1 and child.Part1:IsDescendantOf(char)) then
                        isWeldedToMe = true
                        break
                    end
                end
            end

            if isWeldedToMe then
                for _, part in pairs(obj:GetDescendants()) do
                    if part:IsA("BasePart") then
                        if state then
                            part.LocalTransparencyModifier = 1
                            part.Transparency = 1
                        else
                            part.LocalTransparencyModifier = 0
                            part.Transparency = 0
                        end
                    end
                end
            end
        end
    end
end

InvisBtn.MouseButton1Click:Connect(function()
    isInvisible = not isInvisible
    InvisBtn.Text = "👻 Görünmez: " .. (isInvisible and "AÇIK" or "KAPALI")
    InvisBtn.BackgroundColor3 = isInvisible and Color3.fromRGB(150, 0, 0) or Color3.fromRGB(50, 50, 50)
    makeInvisible(isInvisible)
end)

-- Karakter ölürse görünmezliği sıfırla
LP.CharacterAdded:Connect(function()
    isInvisible = false
    InvisBtn.Text = "👻 Görünmez: KAPALI"
    InvisBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
end)

-- LOGO NABIZ ANİMASYONU
task.spawn(function()
    while ScreenGui.Parent do
        TweenService:Create(LogoStroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 5}):Play()
        task.wait(0.8)
        TweenService:Create(LogoStroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 2.5}):Play()
        task.wait(0.8)
    end
end)
