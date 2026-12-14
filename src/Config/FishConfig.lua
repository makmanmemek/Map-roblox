-- FISHING WORLD: konfigurasi ikan.
-- Simpan sebagai ModuleScript bernama FishConfig di ReplicatedStorage/Config.

local FishConfig = {}

FishConfig.Cooldown = 4
FishConfig.RarityWeights = {
    Common = 60,
    Uncommon = 25,
    Rare = 10,
    Epic = 4,
    Legendary = 1,
}

FishConfig.Fish = {
    { Name = "Ikan Teri", Rarity = "Common", Coins = 5 },
    { Name = "Ikan Mas", Rarity = "Common", Coins = 8 },
    { Name = "Ikan Lele", Rarity = "Common", Coins = 10 },
    { Name = "Ikan Nila", Rarity = "Common", Coins = 12 },
    { Name = "Ikan Mujair", Rarity = "Common", Coins = 14 },
    { Name = "Ikan Kembung", Rarity = "Common", Coins = 16 },
    { Name = "Ikan Gurame", Rarity = "Uncommon", Coins = 25 },
    { Name = "Ikan Patin", Rarity = "Uncommon", Coins = 30 },
    { Name = "Ikan Bawal", Rarity = "Uncommon", Coins = 35 },
    { Name = "Ikan Kakap", Rarity = "Uncommon", Coins = 40 },
    { Name = "Ikan Tongkol", Rarity = "Uncommon", Coins = 45 },
    { Name = "Ikan Baronang", Rarity = "Rare", Coins = 70 },
    { Name = "Ikan Kerapu", Rarity = "Rare", Coins = 85 },
    { Name = "Ikan Tuna", Rarity = "Rare", Coins = 100 },
    { Name = "Ikan Marlin", Rarity = "Epic", Coins = 180 },
    { Name = "Ikan Arwana", Rarity = "Epic", Coins = 220 },
    { Name = "Ikan Hiu", Rarity = "Epic", Coins = 250 },
    { Name = "Ikan Pari Emas", Rarity = "Legendary", Coins = 500 },
    { Name = "Ikan Naga", Rarity = "Legendary", Coins = 750 },
    { Name = "Paus Kristal", Rarity = "Legendary", Coins = 1000 },
}

return FishConfig
