-- KATAKURI V2 FINDER
-- DELTA EDITION

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")

local player = Players.LocalPlayer
local PLACE_ID = 7449423635

local gui = Instance.new("ScreenGui")
gui.Name = "KatakuriV2"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(290, 180)
frame.Position = UDim2.new(0.5, -145, 0.5, -90)
frame.BackgroundColor3 = Color3.fromRGB(25, 15, 30)
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 40)
title.Text = "KATAKURI V2 FINDER"
title.TextColor3 = Color3.fromRGB(255, 100, 190)
title.BackgroundTransparency = 1
title.Parent = frame

local input = Instance.new("TextBox")
input.Size = UDim2.new(0.85, 0, 0, 35)
input.Position = UDim2.new(0.075, 0, 0.32, 0)
input.PlaceholderText = "Digite o Job ID"
input.Text = ""
input.Parent = frame

local button = Instance.new("TextButton")
button.Size = UDim2.new(0.85, 0, 0, 40)
button.Position = UDim2.new(0.075, 0, 0.62, 0)
button.Text = "ENTRAR NO SERVIDOR"
button.BackgroundColor3 = Color3.fromRGB(190, 55, 140)
button.TextColor3 = Color3.new(1, 1, 1)
button.Parent = frame

button.MouseButton1Click:Connect(function()
    local id = input.Text:gsub("%s", "")

    if id == "" then
        button.Text = "INSIRA O JOB ID"
        return
    end

    button.Text = "CONECTANDO..."

    TeleportService:TeleportToPlaceInstance(
        PLACE_ID,
        id,
        player
    )
end)

gui.Parent = game:GetService("CoreGui")
