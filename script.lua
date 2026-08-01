-- [[ Anime Card Farm - Ouroboros Style Farm Lite ]]
-- Auto Farm Pack + Auto Open + Auto Spawn
-- Gak pake UI gajelas, langsung jalan

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

-- === CONFIG (edit sesuka lo) ===
local CONFIG = {
    Pack = "Dynasty",  -- "Dynasty" atau "Grail"
    AutoOpen = true,
    AutoSpawn = true,
    Delay = 0.5,
}

-- === JANGAN UBAH DI BAWAH ===
local function getPackUI()
    local screenGui = LocalPlayer.PlayerGui:FindFirstChild("ScreenGui")
    if not screenGui then return nil end
    local shop = screenGui:FindFirstChild("Shop")
    if not shop then return nil end
    return shop:FindFirstChild("PackFrame")
end

local function buyPack(packName)
    local packUI = getPackUI()
    if not packUI then return false end
    
    for _, child in pairs(packUI:GetDescendants()) do
        if child:IsA("TextButton") and child.Name == packName then
            child:FireServer()
            return true
        end
    end
    return false
end

local function openCards()
    local screenGui = LocalPlayer.PlayerGui:FindFirstChild("ScreenGui")
    if not screenGui then return end
    
    for _, gui in pairs(screenGui:GetDescendants()) do
        if gui:IsA("TextButton") and gui.Name == "Open" then
            gui:FireServer()
        end
    end
end

local function spawnCard()
    local screenGui = LocalPlayer.PlayerGui:FindFirstChild("ScreenGui")
    if not screenGui then return end
    
    for _, gui in pairs(screenGui:GetDescendants()) do
        if gui:IsA("TextButton") and gui.Name == "Spawn" then
            gui:FireServer()
        end
    end
end

print("🔥 Auto Farm Started | Pack: " .. CONFIG.Pack)

while true do
    buyPack(CONFIG.Pack)
    wait(CONFIG.Delay)
    
    if CONFIG.AutoOpen then
        openCards()
        wait(0.2)
    end
    
    if CONFIG.AutoSpawn then
        spawnCard()
        wait(0.2)
    end
    
    wait(0.5)
end