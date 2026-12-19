
-- BRAINROT COMMAND CENTER V2
-- LocalScript
-- StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "BrainrotHub"
gui.ResetOnSpawn = false
gui.Parent = player.PlayerGui

local function corner(obj)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 9)
    c.Parent = obj
end

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(290, 420)
main.Position = UDim2.new(0.5, -145, 0.5, -210)
main.BackgroundColor3 = Color3.fromRGB(17, 19, 29)
main.Active = true
main.Draggable = true
main.Parent = gui
corner(main)

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = Color3.fromRGB(28, 35, 55)
header.Text = "BRAINROT COMMAND CENTER"
header.TextColor3 = Color3.fromRGB(75, 190, 255)
header.Font = Enum.Font.GothamBold
header.TextSize = 15
header.Parent = main
corner(header)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -20, 0, 30)
status.Position = UDim2.fromOffset(10, 375)
status.BackgroundTransparency = 1
status.Text = "STATUS: READY"
status.TextColor3 = Color3.fromRGB(100, 255, 150)
status.Font = Enum.Font.GothamBold
status.TextSize = 12
status.Parent = main

local settings = {
    AutoPickup = false,
    RareFinder = false,
    AdminAlerts = false,
    AutoLeave = false,
    CodeAlerts = false
}

local function button(name, y, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.9, 0, 0, 37)
    b.Position = UDim2.new(0.05, 0, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(35, 42, 62)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.Text = name
    b.Parent = main
    corner(b)
    b.MouseButton1Click:Connect(callback)
    return b
end

local function toggle(label, key, y)
    local b

    local function update()
        b.Text = label .. ": " ..
            (settings[key] and "ON" or "OFF")
        b.BackgroundColor3 = settings[key]
            and Color3.fromRGB(20, 115, 85)
            or Color3.fromRGB(35, 42, 62)
    end

    b = button(label .. ": OFF", y, function()
        settings[key] = not settings[key]
        update()
        status.Text = label .. " " ..
            (settings[key] and "ENABLED" or "DISABLED")
    end)

    update()
end

toggle("Auto Pickup", "AutoPickup", 60)
toggle("Rare Finder", "RareFinder", 104)
toggle("Admin Abuse Alerts", "AdminAlerts", 148)
toggle("Auto Leave", "AutoLeave", 192)
toggle("Code Alerts", "CodeAlerts", 236)

button("SERVER HOPPER", 280, function()
    status.Text = "SERVER HOPPER READY"
    -- Connect to your own server discovery system.
end)

button("LEAVE SERVER", 324, function()
    player:Kick("You left the server.")
end)

local open = Instance.new("TextButton")
open.Size = UDim2.fromOffset(95, 40)
open.Position = UDim2.new(0, 15, 0.5, 0)
open.BackgroundColor3 = Color3.fromRGB(25, 100, 180)
open.Text = "OPEN HUB"
open.TextColor3 = Color3.new(1, 1, 1)
open.Font = Enum.Font.GothamBold
open.TextSize = 13
open.Parent = gui
corner(open)

open.MouseButton1Click:Connect(function()
    main.Visible = not main.Visible
    open.Text = main.Visible and "HIDE HUB" or "OPEN HUB"
end)

print("Brainrot Command Center loaded!")
