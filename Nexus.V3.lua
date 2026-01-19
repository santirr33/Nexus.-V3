-- NEXUS V3 ULTRA FINAL (AUTO-SHOOT + HITBOX 40)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Limpieza
if CoreGui:FindFirstChild("NexusUltraFinal") then CoreGui.NexusUltraFinal:Destroy() end

local sg = Instance.new("ScreenGui", CoreGui)
sg.Name = "NexusUltraFinal"

-- VARIABLES GLOBALES
_G.NexusToggles = _G.NexusToggles or {
    Aim = false, Danger = false, Wallbang = false, 
    Chams = false, Proximity = false, 
    HitboxAct = false, GodMode = false, UltraClip = false,
    AutoShoot = false
}
_G.HitValue = 40 -- FIJADO EN 40 SEGÚN TU PETICIÓN

-- 1. BOTÓN APERTURA
local openBtn = Instance.new("TextButton", sg)
openBtn.Size = UDim2.new(0, 55, 0, 55)
openBtn.Position = UDim2.new(0, 20, 0.5, -27)
openBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
openBtn.BackgroundTransparency = 0.2
openBtn.Text = "N"
openBtn.TextColor3 = Color3.fromRGB(0, 255, 150)
openBtn.Font = Enum.Font.GothamBold
openBtn.TextSize = 25
Instance.new("UICorner", openBtn).CornerRadius = UDim.new(1, 0)
local stroke = Instance.new("UIStroke", openBtn)
stroke.Color = Color3.fromRGB(0, 255, 150)
stroke.Thickness = 2

-- 2. PANEL PRINCIPAL
local main = Instance.new("Frame", sg)
main.Size = UDim2.new(0, 600, 0, 420)
main.Position = UDim2.new(0.5, -300, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
main.BackgroundTransparency = 0.1
main.Visible = false
main.Active = true
main.Draggable = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 20)

openBtn.MouseButton1Click:Connect(function() main.Visible = not main.Visible end)

-- SECCIONES
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0, 120, 1, 0)
sidebar.BackgroundColor3 = Color3.new(0,0,0)
sidebar.BackgroundTransparency = 0.5
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, 20)

local content = Instance.new("Frame", main)
content.Size = UDim2.new(1, -140, 1, -20)
content.Position = UDim2.new(0, 130, 0, 10)
content.BackgroundTransparency = 1

local sections = { 
    Aim = Instance.new("ScrollingFrame", content), 
    Visual = Instance.new("ScrollingFrame", content), 
    Hitbox = Instance.new("ScrollingFrame", content) 
}

for _, s in pairs(sections) do 
    s.Size = UDim2.new(1, 0, 1, 0)
    s.Visible = false
    s.BackgroundTransparency = 1
    s.ScrollBarThickness = 0
end
sections.Aim.Visible = true

-- FUNCIÓN CREAR BOTONES
local function createToggle(txt, parent, key)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(0.95, 0, 0, 40)
    b.Position = UDim2.new(0, 0, 0, (#parent:GetChildren() * 45))
    b.Text = "   " .. txt
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.Gotham
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    
    local ind = Instance.new("Frame", b)
    ind.Size = UDim2.new(0, 10, 0.5, 0)
    ind.Position = UDim2.new(1, -20, 0.25, 0)
    ind.BackgroundColor3 = _G.NexusToggles[key] and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
    Instance.new("UICorner", ind).CornerRadius = UDim.new(1, 0)

    b.MouseButton1Click:Connect(function()
        _G.NexusToggles[key] = not _G.NexusToggles[key]
        ind.BackgroundColor3 = _G.NexusToggles[key] and Color3.new(0, 1, 0) or Color3.new(1, 0, 0)
    end)
end

-- AGREGAR FUNCIONES
createToggle("Aimbot Master", sections.Aim, "Aim")
createToggle("Auto Shoot (Insta Kill)", sections.Aim, "AutoShoot")
createToggle("Wallbang (Paredes)", sections.Aim, "Wallbang")
createToggle("Peligro (Auto-Lock)", sections.Aim, "Danger")
createToggle("Chams (Rayos X)", sections.Visual, "Chams")
createToggle("Ultra Clip (Noclip)", sections.Visual, "UltraClip")
createToggle("Activar Hitbox (40)", sections.Hitbox, "HitboxAct")
createToggle("GOD MODE (Inmortal)", sections.Hitbox, "GodMode")

-- NAVEGACIÓN
local function nav(t, s, y)
    local b = Instance.new("TextButton", sidebar); b.Size = UDim2.new(1,0,0,50); b.Position = UDim2.new(0,0,0,y); b.Text = t; b.BackgroundColor3 = Color3.fromRGB(20,20,20); b.TextColor3 = Color3.new(1,1,1); b.Font = Enum.Font.GothamBold
    b.MouseButton1Click:Connect(function() for _, v in pairs(sections) do v.Visible = false end s.Visible = true end)
end
nav("AIMBOT", sections.Aim, 50); nav("VISUAL", sections.Visual, 105); nav("HITBOX", sections.Hitbox, 160)

-- 3. BUCLE DE LÓGICA
RunService.RenderStepped:Connect(function()
    local myChar = LocalPlayer.Character
    if not myChar then return end

    -- God Mode & Noclip
    if _G.NexusToggles.GodMode and myChar:FindFirstChild("Humanoid") then
        myChar.Humanoid.Health = myChar.Humanoid.MaxHealth
    end
    if _G.NexusToggles.UltraClip then
        for _, p in pairs(myChar:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
    end

    local targetHead = nil
    local shortestDist = math.huge

    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local head = p.Character:FindFirstChild("Head")
            local hrp = p.Character:FindFirstChild("HumanoidRootPart")
            
            if hrp and head then
                -- HITBOX DE 40
                if _G.NexusToggles.HitboxAct then
                    hrp.Size = Vector3.new(40, 40, 40)
                    hrp.Transparency = 0.8
                    hrp.Color = Color3.new(1,0,0)
                    hrp.Material = Enum.Material.Neon
                    hrp.CanCollide = false
                else
                    hrp.Size = Vector3.new(2, 2, 1)
                    hrp.Transparency = 1
                end

                -- CHAMS
                local cham = p.Character:FindFirstChild("NexusCham")
                if _G.NexusToggles.Chams then
                    if not cham then
                        cham = Instance.new("Highlight", p.Character)
                        cham.Name = "NexusCham"
                        cham.FillColor = Color3.new(1,0,0)
                    end
                elseif cham then cham:Destroy() end

                -- DETECCIÓN PARA AIMBOT
                local pos, vis = Camera:WorldToViewportPoint(head.Position)
                if vis or _G.NexusToggles.Wallbang then
                    local mDist = (Vector2.new(pos.X, pos.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                    if mDist < shortestDist then shortestDist = mDist; targetHead = head end
                end
            end
        end
    end

    -- EJECUCIÓN DE AIMBOT Y AUTO-SHOOT
    if targetHead and _G.NexusToggles.Aim then
        Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, targetHead.Position), 0.2)
        
        -- AUTO-SHOOT: Dispara si el objetivo está en la mira
        if _G.NexusToggles.AutoShoot then
            mouse1press() -- Simula presionar el gatillo
            task.wait(0.05)
            mouse1release() -- Simula soltar el gatillo
        end
    end
end)
