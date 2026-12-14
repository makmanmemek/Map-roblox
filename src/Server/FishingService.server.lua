-- FISHING WORLD: pasang sebagai Script di ServerScriptService.
-- Pastikan FishConfig adalah ModuleScript di ReplicatedStorage/Config.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local configFolder = ReplicatedStorage:WaitForChild("Config")
local FishConfig = require(configFolder:WaitForChild("FishConfig"))

local remote = ReplicatedStorage:FindFirstChild("FishingEvent")
if not remote then
    remote = Instance.new("RemoteEvent")
    remote.Name = "FishingEvent"
    remote.Parent = ReplicatedStorage
end

local lastCastAt = {}

local function setupPlayer(player)
    local leaderstats = player:FindFirstChild("leaderstats")
    if not leaderstats then
        leaderstats = Instance.new("Folder")
        leaderstats.Name = "leaderstats"
        leaderstats.Parent = player
    end

    local coins = leaderstats:FindFirstChild("Coins")
    if not coins then
        coins = Instance.new("IntValue")
        coins.Name = "Coins"
        coins.Value = 0
        coins.Parent = leaderstats
    end
end

local function chooseRarity()
    local total = 0
    for _, weight in pairs(FishConfig.RarityWeights) do
        total += weight
    end

    local roll = math.random() * total
    local running = 0
    for rarity, weight in pairs(FishConfig.RarityWeights) do
        running += weight
        if roll <= running then
            return rarity
        end
    end
    return "Common"
end

local function chooseFish()
    local rarity = chooseRarity()
    local choices = {}

    for _, fish in ipairs(FishConfig.Fish) do
        if fish.Rarity == rarity then
            table.insert(choices, fish)
        end
    end

    if #choices == 0 then
        return FishConfig.Fish[1]
    end
    return choices[math.random(1, #choices)]
end

Players.PlayerAdded:Connect(setupPlayer)
for _, player in ipairs(Players:GetPlayers()) do
    setupPlayer(player)
end

Players.PlayerRemoving:Connect(function(player)
    lastCastAt[player] = nil
end)

remote.OnServerEvent:Connect(function(player, action)
    if action ~= "Cast" then
        return
    end

    local now = os.clock()
    local previous = lastCastAt[player] or 0
    if now - previous < FishConfig.Cooldown then
        remote:FireClient(player, "Wait", math.ceil(FishConfig.Cooldown - (now - previous)))
        return
    end
    lastCastAt[player] = now

    local fish = chooseFish()
    local stats = player:FindFirstChild("leaderstats")
    local coins = stats and stats:FindFirstChild("Coins")
    if not coins then
        return
    end

    coins.Value += fish.Coins
    remote:FireClient(player, "Caught", fish.Name, fish.Rarity, fish.Coins)
end)
