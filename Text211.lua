-- ======================
-- SCRIPT 2: GUI SELECTOR DE COLOR ESP
-- ======================

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Lista de colores
local Colors = {
    {Name="Rojo",      Color=Color3.fromRGB(255,0,0)},
    {Name="Blanco",    Color=Color3.fromRGB(255,255,255)},
    {Name="Gris",      Color=Color3.fromRGB(150,150,150)},
    {Name="Verde Vivo",Color=Color3.fromRGB(0,255,0)},
    {Name="Rainbow",   Rainbow=true},
    {Name="Morado",    Color=Color3.fromRGB(160,70,255)},
    {Name="Rosado",    Color=Color3.fromRGB(255,100,180)},
    {Name="Piel",      Color=Color3.fromRGB(255,205,148)},
    {Name="Pixelado",  Color=Color3.fromRGB(80,80,80)},
    {Name="Dorado",    Color=Color3.fromRGB(255,200,60)},
}

local index = 1
getgenv().ESP_COLOR = Colors[1].Color
getgenv().ESP_RAINBOW = false

-- eliminar GUI vieja
if player.PlayerGui:FindFirstChild("ESPColorGUI") then
    player.PlayerGui.ESPColorGUI:Destroy()
end

-- crear GUI
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "ESPColorGUI"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0, 260, 0, 120)
frame.Position = UDim2.new(0.5, -130, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Active = true
frame.Draggable = true

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, -40, 0, 30)
title.Position = UDim2.new(0, 10, 0, 0)
title.Text = "ESP COLOR"
title.TextColor3 = Color3.new(1,1,1)
title.BackgroundTransparency = 1
title.Font = Enum.Font.SourceSansBold
title.TextSize = 18

local close = Instance.new("TextButton", frame)
close.Size = UDim2.new(0, 30, 0, 30)
close.Position = UDim2.new(1, -35, 0, 0)
close.Text = "X"
close.BackgroundColor3 = Color3.fromRGB(150,50,50)
close.TextColor3 = Color3.new(1,1,1)

local left = Instance.new("TextButton", frame)
left.Size = UDim2.new(0, 40, 0, 40)
left.Position = UDim2.new(0, 10, 0, 50)
left.Text = "<"

local right = Instance.new("TextButton", frame)
right.Size = UDim2.new(0, 40, 0, 40)
right.Position = UDim2.new(1, -50, 0, 50)
right.Text = ">"

local label = Instance.new("TextLabel", frame)
label.Size = UDim2.new(1, -120, 0, 40)
label.Position = UDim2.new(0, 60, 0, 50)
label.BackgroundTransparency = 1
label.TextColor3 = Color3.new(1,1,1)
label.Font = Enum.Font.SourceSans
label.TextSize = 16

-- actualizar color
local function update()
    local data = Colors[index]
    label.Text = data.Name

    if data.Rainbow then
        getgenv().ESP_RAINBOW = true
    else
        getgenv().ESP_RAINBOW = false
        getgenv().ESP_COLOR = data.Color
    end
end

left.MouseButton1Click:Connect(function()
    index -= 1
    if index < 1 then index = #Colors end
    update()
end)

right.MouseButton1Click:Connect(function()
    index += 1
    if index > #Colors then index = 1 end
    update()
end)

close.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

update()

-- el ESP creator

-- ===============================
-- PANEL ESP + TOGGLE INVISIBLE
-- ===============================

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer

-- ===============================
-- Toggle global
-- ===============================
if _G.PanelESP == nil then
    _G.PanelESP = false
end

_G.PanelESP = not _G.PanelESP -- cambia estado cada ejecución
local ESP_ENABLED = _G.PanelESP

-- ===============================
-- Colores
-- ===============================
getgenv().ESP_COLOR = getgenv().ESP_COLOR or Color3.fromRGB(0,255,0)
getgenv().ESP_RAINBOW = getgenv().ESP_RAINBOW or false

-- ===============================
-- Tabla para highlights
-- ===============================
local highlights = {}

-- Crear ESP para un panel
local function addPanelESP(panel)
    if not panel:IsA("BasePart") and not panel:FindFirstChildOfClass("BasePart") then return end
    if highlights[panel] then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "PanelESP"
    highlight.FillColor = getgenv().ESP_COLOR
    highlight.FillTransparency = 0.6
    highlight.OutlineColor = getgenv().ESP_COLOR
    highlight.OutlineTransparency = 0
    highlight.Enabled = ESP_ENABLED -- aplica toggle
    highlight.Parent = panel

    highlights[panel] = highlight
end

-- Escanear paneles y crear ESP si no existe
local function scanPanels()
    local panelFolder = Workspace:FindFirstChild("PanelSpawn")
    if not panelFolder then return end

    for _, panel in ipairs(panelFolder:GetDescendants()) do
        if panel:FindFirstChildWhichIsA("ProximityPrompt") then
            addPanelESP(panel)
        end
    end
end

-- ===============================
-- Actualizar visibilidad según toggle y colores
-- ===============================
RunService.RenderStepped:Connect(function()
    scanPanels()

    for panel, highlight in pairs(highlights) do
        if highlight and highlight.Parent then
            -- Toggle visible/invisible
            highlight.Enabled = ESP_ENABLED

            -- Color
            if ESP_ENABLED then
                if getgenv().ESP_RAINBOW then
                    local t = tick() * 2
                    local r = math.sin(t) * 127 + 128
                    local g = math.sin(t + 2) * 127 + 128
                    local b = math.sin(t + 4) * 127 + 128
                    highlight.FillColor = Color3.fromRGB(r,g,b)
                    highlight.OutlineColor = Color3.fromRGB(r,g,b)
                else
                    highlight.FillColor = getgenv().ESP_COLOR
                    highlight.OutlineColor = getgenv().ESP_COLOR
                end
            end
        end
    end
end)

-- ===============================
-- Limpiar panel si desaparece
-- ===============================
local panelFolder = Workspace:FindFirstChild("PanelSpawn")
if panelFolder then
    panelFolder.DescendantRemoving:Connect(function(desc)
        if highlights[desc] then
            highlights[desc]:Destroy()
            highlights[desc] = nil
        end
    end)
end

-- ===============================
-- Función para toggle manual
-- ===============================
function TogglePanelESP()
    _G.PanelESP = not _G.PanelESP
end
