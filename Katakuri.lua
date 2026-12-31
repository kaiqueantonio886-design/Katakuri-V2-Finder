-- KATAKURI V2 FINDER 2.0
-- PUBLIC SERVER FINDER

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local PLACE_ID = 7449423635

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "KatakuriV2"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 220)
frame.Position = UDim2.new(0.5, -150, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(25, 15, 30)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.Text = "🍩 KATAKURI V2 FINDER"
title.TextColor3 = Color3.fromRGB(255, 100, 190)
title.BackgroundTransparency = 1
title.TextSize = 18
title.Parent = frame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 40)
status.Position = UDim2.new(0, 0, 0.3, 0)
status.Text = "Buscador preparado"
status.TextColor3 = Color3.new(1,1,1)
status.BackgroundTransparency = 1
status.Parent = frame

local search = Instance.new("TextButton")
search.Size = UDim2.new(0.85, 0, 0, 45)
search.Position = UDim2.new(0.075, 0, 0.55, 0)
search.Text = "BUSCAR SERVIDORES"
search.BackgroundColor3 = Color3.fromRGB(190, 55, 140)
search.TextColor3 = Color3.new(1,1,1)
search.Parent = frame

search.MouseButton1Click:Connect(function()
    status.Text = "A busca precisa de uma fonte externa."
    search.Text = "BUSCA INDISPONÍVEL"
end)

gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
