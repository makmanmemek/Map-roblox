-- FISHING WORLD: generator map pulau tropis.
-- Pasang sebagai Script bernama WorldBuilder di ServerScriptService.
-- Script membuat pulau, laut, spawn, dermaga, dua toko, pohon palem,
-- batu, lampu, dan papan petunjuk secara otomatis saat game dimulai.

local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local oldMap = Workspace:FindFirstChild("FishingWorldMap")
if oldMap then
    oldMap:Destroy()
end

local map = Instance.new("Folder")
map.Name = "FishingWorldMap"
map.Parent = Workspace

Lighting.ClockTime = 14
Lighting.Brightness = 2
Lighting.Ambient = Color3.fromRGB(150, 160, 170)
Lighting.OutdoorAmbient = Color3.fromRGB(170, 180, 190)

local function part(name, size, position, color, material, shape, parent)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = position
    p.Anchored = true
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    if shape then p.Shape = shape end
    p.Parent = parent or map
    return p
end

local function makeTree(x, z, scale)
    scale = scale or 1
    local trunk = part("Palm Trunk", Vector3.new(2, 15, 2) * scale,
        Vector3.new(x, 8 * scale, z), Color3.fromRGB(130, 83, 48),
        Enum.Material.Wood)
    trunk.Shape = Enum.PartType.Cylinder
    trunk.Orientation = Vector3.new(0, 0, 5)

    local crownY = 16 * scale
    for i = 1, 6 do
        local angle = math.rad(i * 60)
        local leaf = part("Palm Leaf", Vector3.new(2, 1, 13) * scale,
            Vector3.new(x + math.cos(angle) * 4 * scale, crownY,
                z + math.sin(angle) * 4 * scale),
            Color3.fromRGB( forty or 55, 145, 65), Enum.Material.Grass)
        leaf.Shape = Enum.PartType.Block
        leaf.Orientation = Vector3.new(0, -math.deg(angle), -22)
    end
    part("Palm Crown", Vector3.new(3, 2, 3) * scale,
        Vector3.new(x, crownY, z), Color3.fromRGB(55, 125, 55),
        Enum.Material.Grass, Enum.PartType.Ball)
end

-- Laut luas mengelilingi pulau.
part("Ocean", Vector3.new(900, 4, 900), Vector3.new(0, -3, 0),
    Color3.fromRGB(35, 145, 190), Enum.Material.Water)

-- Pulau berlapis: pasir di bawah, rumput di atas.
part("Sandy Island", Vector3.new(230, 12, 230), Vector3.new(0, 2, 0),
    Color3.fromRGB(226, 204, 143), Enum.Material.Sand, Enum.PartType.Cylinder)
part("Grass Center", Vector3.new(180, 5, 180), Vector3.new(0, 9, 0),
    Color3.fromRGB(83, 155, 76), Enum.Material.Grass, Enum.PartType.Cylinder)

-- Jalan utama dan plaza.
part("Main Path", Vector3.new(18, 1, 95), Vector3.new(0, 12, 4),
    Color3.fromRGB(210, 185, 130), Enum.Material.Sand)
part("Town Plaza", Vector3.new(58, 1, 34), Vector3.new(0, 12, -38),
    Color3.fromRGB(220, 195, 140), Enum.Material.Sand)

-- Area spawn.
local spawn = Instance.new("SpawnLocation")
spawn.Name = "Island Spawn"
spawn.Size = Vector3.new(12, 1, 12)
spawn.Position = Vector3.new(0, 14, -55)
spawn.Anchored = true
spawn.Neutral = true
spawn.Color = Color3.fromRGB(80, 190, 120)
spawn.Material = Enum.Material.Neon
spawn.Parent = map

local function makeShop(name, center, wallColor, signText)
    local x, y, z = center.X, center.Y, center.Z
    local model = Instance.new("Model")
    model.Name = name
    model.Parent = map

    part("Floor", Vector3.new(30, 2, 22), Vector3.new(x, y, z),
        Color3.fromRGB(130, 91, 57), Enum.Material.WoodPlanks, nil, model)
    part("Back Wall", Vector3.new(30, 13, 2), Vector3.new(x, y + 7, z - 10),
        wallColor, Enum.Material.Wood, nil, model)
    part("Left Wall", Vector3.new(2, 13, 20), Vector3.new(x - 14, y + 7, z),
        wallColor, Enum.Material.Wood, nil, model)
    part("Right Wall", Vector3.new(2, 13, 20), Vector3.new(x + 14, y + 7, z),
        wallColor, Enum.Material.Wood, nil, model)
    part("Roof", Vector3.new(36, 3, 28), Vector3.new(x, y + 15, z),
        Color3.fromRGB(155, 75, 48), Enum.Material.WoodPlanks, nil, model)
    part("Counter", Vector3.new(20, 4, 4), Vector3.new(x, y + 3, z + 6),
        Color3.fromRGB(115, 75, 42), Enum.Material.Wood, nil, model)

    local sign = part("Shop Sign", Vector3.new(22, 5, 1),
        Vector3.new(x, y + 12, z + 11), Color3.fromRGB(25, 95, 110),
        Enum.Material.Wood, nil, model)
    local surface = Instance.new("SurfaceGui")
    surface.Face = Enum.NormalId.Front
    surface.Parent = sign
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.Text = signText
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = surface
end

makeShop("Fishing Gear Shop", Vector3.new(-43, 13, -38),
    Color3.fromRGB(191, 143, 88), "FISHING GEAR")
makeShop("Fish Market", Vector3.new(43, 13, -38),
    Color3.fromRGB(160, 125, 83), "FISH MARKET")

-- Dermaga memanjang dari pantai menuju laut.
part("Dock Main", Vector3.new(22, 3, 78), Vector3.new(0, 10, 145),
    Color3.fromRGB(125, 83, 50), Enum.Material.WoodPlanks)
for _, x in ipairs({-9, 9}) do
    for z = 115, 180, 13 do
        part("Dock Support", Vector3.new(3, 13, 3), Vector3.new(x, 3, z),
            Color3.fromRGB(95, 65, 42), Enum.Material.Wood)
    end
end
part("Dock Platform", Vector3.new(42, 3, 25), Vector3.new(0, 10, 190),
    Color3.fromRGB(125, 83, 50), Enum.Material.WoodPlanks)

-- Pohon palem di tepi pulau.
for _, point in ipairs({
    {-72, -65}, {72, -65}, {-82, 0}, {82, 0},
    {-68, 65}, {68, 65}, {-35, 78}, {35, 78},
    {-95, 35}, {95, 35}
}) do
    makeTree(point[1], point[2], 0.8)
end

-- Batu dekorasi.
for i = 1, 14 do
    local angle = math.rad(i * (360 / 14))
    local x = math.cos(angle) * 92
    local z = math.sin(angle) * 92
    local rock = part("Island Rock", Vector3.new(8, 5, 7),
        Vector3.new(x, 12, z), Color3.fromRGB(105, 110, 105),
        Enum.Material.Rock, Enum.PartType.Ball)
    rock.Orientation = Vector3.new(i * 7, i * 13, i * 5)
end

-- Papan informasi dekat spawn.
local board = part("Welcome Board", Vector3.new(24, 12, 1),
    Vector3.new(0, 20, -72), Color3.fromRGB(90, 55, 32), Enum.Material.Wood)
local gui = Instance.new("SurfaceGui")
gui.Face = Enum.NormalId.Front
gui.Parent = board
local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.fromScale(1, 1)
textLabel.BackgroundTransparency = 1
textLabel.Text = "FISHING WORLD\nSelamat datang!\nPergi ke dermaga untuk memancing."
textLabel.TextColor3 = Color3.fromRGB(255, 245, 210)
textLabel.TextScaled = true
textLabel.Font = Enum.Font.GothamBold
textLabel.Parent = gui

print("FISHING WORLD map generator selesai membuat pulau awal.")
