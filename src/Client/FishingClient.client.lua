-- FISHING WORLD: pasang sebagai LocalScript di StarterPlayer/StarterPlayerScripts.
-- Tombol ini dibuat otomatis agar bisa digunakan di HP maupun PC.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local remote = ReplicatedStorage:WaitForChild("FishingEvent")

local gui = Instance.new("ScreenGui")
gui.Name = "FishingGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Name = "FishButton"
button.Size = UDim2.fromOffset(190, 58)
button.Position = UDim2.new(0.5, -95, 1, -95)
button.BackgroundColor3 = Color3.fromRGB(20, 130, 160)
button.TextColor3 = Color3.new(1, 1, 1)
button.TextScaled = true
button.Font = Enum.Font.GothamBold
button.Text = "🎣 MEMANCING"
button.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = button

local message = Instance.new("TextLabel")
message.Name = "ResultMessage"
message.Size = UDim2.fromOffset(300, 48)
message.Position = UDim2.new(0.5, -150, 1, -155)
message.BackgroundTransparency = 1
message.TextColor3 = Color3.new(1, 1, 1)
message.TextStrokeTransparency = 0.35
message.TextScaled = true
message.Font = Enum.Font.GothamBold
message.Text = "Dekati area air, lalu tekan tombol!"
message.Parent = gui

local busy = false

button.Activated:Connect(function()
    if busy then
        return
    end
    busy = true
    button.Text = "MENUNGGU..."
    remote:FireServer("Cast")
    task.delay(1, function()
        busy = false
        button.Text = "🎣 MEMANCING"
    end)
end)

remote.OnClientEvent:Connect(function(result, a, b, c)
    if result == "Caught" then
        message.Text = "Dapat " .. tostring(a) .. " (" .. tostring(b) .. ") +" .. tostring(c) .. " koin!"
    elseif result == "Wait" then
        message.Text = "Tunggu " .. tostring(a) .. " detik sebelum memancing lagi."
    end
end)
