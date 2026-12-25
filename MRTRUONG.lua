
-- MRTRUONG HUB | DORAEMON EDITION
-- Free UI for Roblox Studio
-- Place inside a LocalScript

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "MRTRUONG_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(290, 410)
main.Position = UDim2.new(0.5, -145, 0.5, -205)
main.BackgroundColor3 = Color3.fromRGB(17, 32, 61)
main.Active = true
main.Draggable = true
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 16)

local border = Instance.new("UIStroke", main)
border.Color = Color3.fromRGB(50, 170, 255)
border.Thickness = 2

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -50, 0, 55)
title.BackgroundTransparency = 1
title.Text = "🐱 MRTRUONG HUB"
title.TextColor3 = Color3.fromRGB(100, 205, 255)
title.Font = Enum.Font.GothamBold
title.TextSize = 21
title.Parent = main

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 35)
close.Position = UDim2.new(1, -42, 0, 9)
close.Text = "X"
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(210, 65, 70)
close.Parent = main
Instance.new("UICorner", close)

local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.fromOffset(10, 65)
scroll.Size = UDim2.new(1, -20, 1, -75)
scroll.BackgroundTransparency = 1
scroll.ScrollBarThickness = 3
scroll.CanvasSize = UDim2.new(0, 0, 0, 620)
scroll.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 8)
layout.Parent = scroll

local features = {
    "🎄 Christmas Candy Tracker",
    "🍬 Candy Progress",
    "🐉 Race V2 Progress",
    "🔥 Race V3 Progress",
    "⚡ Race V4 Progress",
    "🌕 Full Moon Tracker",
    "🏝 Mirage Island Tracker",
    "🌐 Server Event Tracker",
    "🍎 Fruit Awakening Tracker",
    "🗺 Island Teleport Guide",
    "🔄 Server Hop Guide",
}

local function createButton(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 43)
    button.BackgroundColor3 = Color3.fromRGB(32, 66, 108)
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.Text = name .. " : OFF"
    button.Parent = scroll

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 9)

    local enabled = false

    button.MouseButton1Click:Connect(function()
        enabled = not enabled
        button.Text = name ..
            (enabled and " : ON" or " : OFF")

        button.BackgroundColor3 = enabled
            and Color3.fromRGB(25, 145, 100)
            or Color3.fromRGB(32, 66, 108)
    end)
end

for _, name in ipairs(features) do
    createButton(name)
end

close.MouseButton1Click:Connect(function()
    main.Visible = false
end)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(115, 42)
open.Position = UDim2.new(0, 15, 0.45, 0)
open.Text = "🐱 MRTRUONG"
open.TextSize = 13
open.Font = Enum.Font.GothamBold
open.TextColor3 = Color3.new(1,1,1)
open.BackgroundColor3 = Color3.fromRGB(25, 125, 220)
open.Parent = gui
Instance.new("UICorner", open)

open.MouseButton1Click:Connect(function()
    main.Visible = true
end)
