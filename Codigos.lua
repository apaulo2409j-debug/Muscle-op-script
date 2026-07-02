if game.CoreGui:FindFirstChild("MuscleHambuguerHub") then
    game.CoreGui.MuscleHambuguerHub:Destroy()
end

local LocalPlayer = game:GetService("Players").LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

-- Interface Grafica
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "MuscleHambuguerHub"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.Position = UDim2.new(0.2, 0, 0.2, 0)
MainFrame.Size = UDim2.new(0, 360, 0, 240)
MainFrame.Active = true
MainFrame.Draggable = true

-- Botao de Hamburguer (☰)
local FloatingBtn = Instance.new("TextButton", ScreenGui)
FloatingBtn.Position = UDim2.new(0, 15, 0, 15)
FloatingBtn.Size = UDim2.new(0, 45, 0, 45)
FloatingBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
FloatingBtn.Text = "☰"
FloatingBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
FloatingBtn.TextSize = 28
FloatingBtn.Visible = false

-- Barra Superior
local TitleBar = Instance.new("Frame", MainFrame)
TitleBar.Size = UDim2.new(1, 0, 0, 35)
TitleBar.BackgroundColor3 = Color3.fromRGB(35, 35, 45)

local TitleText = Instance.new("TextLabel", TitleBar)
TitleText.Size = UDim2.new(0.5, 0, 1, 0)
TitleText.Position = UDim2.new(0.12, 0, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "Muscle Hub Pro ☰"
TitleText.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleText.TextSize = 14
TitleText.TextXAlignment = Enum.TextXAlignment.Left

local ToggleBtn = Instance.new("TextButton", TitleBar)
ToggleBtn.Size = UDim2.new(0, 35, 0, 35)
ToggleBtn.BackgroundTransparency = 1
ToggleBtn.Text = "☰"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 20

local CloseBtn = Instance.new("TextButton", TitleBar)
CloseBtn.Position = UDim2.new(0.9, 0, 0, 0)
CloseBtn.Size = UDim2.new(0.1, 0, 1, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)
ToggleBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false; FloatingBtn.Visible = true end)
FloatingBtn.MouseButton1Click:Connect(function() MainFrame.Visible = true; FloatingBtn.Visible = false end)

-- Menu Lateral (Abas)
local SideMenu = Instance.new("Frame", MainFrame)
SideMenu.Position = UDim2.new(0, 0, 0, 35)
SideMenu.Size = UDim2.new(0, 100, 1, -35)
SideMenu.BackgroundColor3 = Color3.fromRGB(30, 30, 35)

local ContentFarm = Instance.new("Frame", MainFrame)
ContentFarm.Position = UDim2.new(0, 100, 0, 35)
ContentFarm.Size = UDim2.new(1, -100, 1, -35)
ContentFarm.BackgroundTransparency = 1

local ContentRocks = Instance.new("Frame", MainFrame)
ContentRocks.Position = UDim2.new(0, 100, 0, 35)
ContentRocks.Size = UDim2.new(1, -100, 1, -35)
ContentRocks.BackgroundTransparency = 1
ContentRocks.Visible = false

local TabFarmBtn = Instance.new("TextButton", SideMenu)
TabFarmBtn.Size = UDim2.new(1, 0, 0, 40)
TabFarmBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
TabFarmBtn.Text = "Auto Farm"
TabFarmBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

local TabRocksBtn = Instance.new("TextButton", SideMenu)
TabRocksBtn.Size = UDim2.new(1, 0, 0, 40)
TabRocksBtn.Position = UDim2.new(0, 0, 0, 42)
TabRocksBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
TabRocksBtn.Text = "Auto Rock 🪨"
TabRocksBtn.TextColor3 = Color3.fromRGB(200, 200, 200)

TabFarmBtn.MouseButton1Click:Connect(function() ContentFarm.Visible = true; ContentRocks.Visible = false end)
TabRocksBtn.MouseButton1Click:Connect(function() ContentRocks.Visible = true; ContentFarm.Visible = false end)

-- Aba Auto Farm
local FarmLiftBtn = Instance.new("TextButton", ContentFarm)
local FarmAgilityBtn = Instance.new("TextButton", ContentFarm)
local FastToolsBtn = Instance.new("TextButton", ContentFarm)

local function configurarBotao(btn, txt, posY)
    btn.Position = UDim2.new(0.05, 0, posY, 0)
    btn.Size = UDim2.new(0.9, 0, 0, 38)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    btn.Text = txt
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 12
end
configurarBotao(FarmLiftBtn, "Auto Força: DESLIGADO", 0.08)
configurarBotao(FarmAgilityBtn, "Auto Agilidade: DESLIGADO", 0.38)
configurarBotao(FastToolsBtn, "Fast Tools ⚡: DESLIGADO", 0.68)

local autoLift, autoAgility, fastTools = false, false, false

FarmLiftBtn.MouseButton1Click:Connect(function()
    autoLift = not autoLift
    FarmLiftBtn.Text = autoLift and "Auto Força: LIGADO 🔥" or "Auto Força: DESLIGADO"
    FarmLiftBtn.BackgroundColor3 = autoLift and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(45, 45, 50)
end)

FarmAgilityBtn.MouseButton1Click:Connect(function()
    autoAgility = not autoAgility
    FarmAgilityBtn.Text = autoAgility and "Auto Agilidade: LIGADO ⚡" or "Auto Agilidade: DESLIGADO"
    FarmAgilityBtn.BackgroundColor3 = autoAgility and Color3.fromRGB(40, 160, 40) or Color3.fromRGB(45, 45, 50)
end)

FastToolsBtn.MouseButton1Click:Connect(function()
    fastTools = not fastTools
    FastToolsBtn.Text = fastTools and "Fast Tools: ATIVADO ⚡" or "Fast Tools ⚡: DESLIGADO"
    FastToolsBtn.BackgroundColor3 = fastTools and Color3.fromRGB(255, 140, 0) or Color3.fromRGB(45, 45, 50)
end)

-- Aba Auto Rock com Rolagem
local RockScrolling = Instance.new("ScrollingFrame", ContentRocks)
RockScrolling.Size = UDim2.new(1, 0, 1, 0)
RockScrolling.BackgroundTransparency = 1
RockScrolling.CanvasSize = UDim2.new(0, 0, 0, 420)
RockScrolling.ScrollBarThickness = 6

-- Lista Oficial de Pedras do Muscle Legends
local todasAsPedrasReais = {
    {n = "Tiny Rock", e = "Tiny Rock (0 Durability)"},
    {n = "Punching Rock", e = "Punching Rock (10 Durability)"},
    {n = "Large Rock", e = "Large Rock (100 Durability)"},
    {n = "Golden Rock", e = "Golden Rock (5K Durability)"},
    {n = "Frozen Rock", e = "Frozen Rock (150K Durability)"},
    {n = "Mythical Rock", e = "Mythical Rock (400K Durability)"},
    {n = "Eternal Rock", e = "Eternal Rock (750K Durability)"},
    {n = "Legends Rock", e = "Legends Rock (1M Durability)"},
    {n = "Muscle King Mountain", e = "Muscle King Mountain (5M Durability)"},
    {n = "Ancient Jungle Rock", e = "Ancient Jungle Rock (10M Durability)"}
}

local pedraAtiva = ""

for i, dados in ipairs(todasAsPedrasReais) do
    local Btn = Instance.new("TextButton", RockScrolling)
    Btn.Size = UDim2.new(0.9, 0, 0, 32)
    Btn.Position = UDim2.new(0.05, 0, 0, (i-1) * 36 + 10)
    Btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
    Btn.Text = dados.e
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.TextSize = 11
    
    Btn.MouseButton1Click:Connect(function()
        if pedraAtiva == dados.n then
            pedraAtiva = ""
            Btn.BackgroundColor3 = Color3.fromRGB(45, 45, 50)
        else
            pedraAtiva = dados.n
            for _, c in pairs(RockScrolling:GetChildren()) do
                if c:IsA("TextButton") then c.BackgroundColor3 = Color3.fromRGB(45, 45, 50) end
            end
            Btn.BackgroundColor3 = Color3.fromRGB(160, 40, 160)
        end
    end)
end

-- LOOP DE ATUALIZACAO FISICA (Puxa a pedra direto para a sua mao tridimensional)
RunService.Stepped:Connect(function()
    local char = LocalPlayer.Character
    if pedraAtiva ~= "" and char and char:FindFirstChild("RightHand") then
        local pedraReal = Workspace:FindFirstChild(pedraAtiva, true)
        if pedraReal and pedraReal:IsA("BasePart") then
            -- Força a pedra original a colar na sua mao direita
            pedraReal.CanCollide = false
            pedraReal.CFrame = char.RightHand.CFrame
        end
    end
end)

-- Motor Central do Script para Ferramentas e Cliques de Soco
task.spawn(function()
    while true do
        local char = LocalPlayer.Character
        local remoto = LocalPlayer:FindFirstChild("muscleEvent") or game:GetService("ReplicatedStorage"):FindFirstChild("muscleEvent")
        
        -- Auto Força / Fast Tools
        if autoLift and char then
            local tool = char:FindFirstChildOfClass("Tool")
            if tool then
                local burst = fastTools and 15 or 1
                for i = 1, burst do tool:Activate() end
            end
        end
        
        -- Auto Agilidade
        if autoAgility and char and remoto then
            remoto:FireServer("onTreadmill")
        end
        
        -- DISPARADOR DO BRING PUNCH (Soca a pedra acoplada na sua mao)
        if pedraAtiva ~= "" and char and char:FindFirstChild("RightHand") then
            local pedraReal = Workspace:FindFirstChild(pedraAtiva, true)
            if pedraReal and pedraReal:IsA("BasePart") then
                local burstSoco = fastTools and 25 or 2
                for i = 1, burstSoco do
                    -- Envia pacotes de toque direto na rocha que esta colada na sua mao
                    firetouchinterest(char.RightHand, pedraReal, 0)
                    firetouchinterest(char.RightHand, pedraReal, 1)
                    if remoto then remoto:FireServer("punchClick") end
                end
            end
        end
        
        if fastTools then RunService.Heartbeat:Wait() else task.wait(0.05) end
    end
end)
