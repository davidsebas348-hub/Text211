-- ===============================
-- PANEL ESP FIX (DESTROY REAL)
-- ===============================

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- ===============================
-- GUARDADO GLOBAL
-- ===============================
getgenv().PanelESP = not getgenv().PanelESP
getgenv().PanelHighlights = getgenv().PanelHighlights or {}
getgenv().PanelConnection = getgenv().PanelConnection or nil

local ENABLED = getgenv().PanelESP
local highlights = getgenv().PanelHighlights

print("Panel ESP:", ENABLED and "🟢 ON" or "🔴 OFF")

-- ===============================
-- CONFIG
-- ===============================
local COLOR = Color3.fromRGB(0,255,0)

-- ===============================
-- CREAR ESP
-- ===============================
local function addESP(panel)
    if highlights[panel] then return end

    local highlight = Instance.new("Highlight")
    highlight.FillColor = COLOR
    highlight.FillTransparency = 0.6
    highlight.OutlineColor = COLOR
    highlight.Parent = panel

    highlights[panel] = highlight
end

-- ===============================
-- BORRAR TODO (REAL)
-- ===============================
local function clearAll()
    for panel, highlight in pairs(highlights) do
        if highlight then
            highlight:Destroy()
        end
    end
    table.clear(highlights)
end

-- ===============================
-- ESCANEAR
-- ===============================
local function scan()
    local folder = Workspace:FindFirstChild("PanelSpawn")
    if not folder then return end

    for _, obj in pairs(folder:GetDescendants()) do
        if obj:FindFirstChildWhichIsA("ProximityPrompt") then
            addESP(obj)
        end
    end
end

-- ===============================
-- CONTROL DEL LOOP
-- ===============================
if ENABLED then
    -- Evitar duplicados
    if getgenv().PanelConnection then
        getgenv().PanelConnection:Disconnect()
    end

    getgenv().PanelConnection = RunService.RenderStepped:Connect(function()
        scan()
    end)

else
    -- 🔴 APAGAR
    if getgenv().PanelConnection then
        getgenv().PanelConnection:Disconnect()
        getgenv().PanelConnection = nil
    end

    clearAll()
end
