-- 4D Hub Lite - Universal Executor Version (Keyless, No Tab Icon)

repeat task.wait() until game:IsLoaded()
repeat task.wait() until game:GetService("Players").LocalPlayer.Character

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")

-- Load Rayfield Library
local Rayfield = nil
local success, err = pcall(function()
    Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source.lua"))()
end)
if not success or not Rayfield then
    warn("Rayfield failed to load: " .. tostring(err))
    return
end

------------------------------------------------
-- Main Window
------------------------------------------------
local Window = Rayfield:CreateWindow({
    Name = "4D Hub Lite",
    LoadingTitle = "Injecting Chaos...",
    LoadingSubtitle = "Made For Vynq And AKZ07",
    ConfigurationSaving = { Enabled = false },
    Discord = { Enabled = false },
    KeySystem = false -- keyless
})

------------------------------------------------
-- Fly Toggle
------------------------------------------------
Window:CreateToggle({
    Name = "Enable Fly",
    CurrentValue = false,
    Callback = function(Value)
        if Value then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"))()
        end
    end
})

------------------------------------------------
-- ESP Toggle
------------------------------------------------
Window:CreateToggle({
    Name = "Enable ESP",
    CurrentValue = false,
    Callback = function(Value)
        if Value then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/ArcherDevelopment/RobloxESP/main/ESP.lua"))()
        end
    end
})

------------------------------------------------
-- Utility Tab
------------------------------------------------
local UtilityTab = Window:CreateTab("Utility") -- no ID, default icon

-- Teleport to nearest player
UtilityTab:CreateButton({
    Name = "Teleport to Nearest Player",
    Callback = function()
        if not (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")) then return end
        local closest, shortest = nil, math.huge
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local dist = (LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                if dist < shortest then
                    shortest = dist
                    closest = player
                end
            end
        end
        if closest then
            LocalPlayer.Character.HumanoidRootPart.CFrame = closest.Character.HumanoidRootPart.CFrame + Vector3.new(2, 0, 0)
        end
    end
})

------------------------------------------------
-- Orbit Spin Nearest Player Toggle
------------------------------------------------
local spinning = false
local angle, radius = 0, 5
local orbitConnection

local function getNearest()
    if not (LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")) then return nil end
    local closest, shortest = nil, math.huge
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
            if dist < shortest then
                shortest = dist
                closest = player
            end
        end
    end
    return closest
end

UtilityTab:CreateToggle({
    Name = "Orbit Spin Nearest Player",
    CurrentValue = false,
    Callback = function(Value)
        spinning = Value
        if spinning then
            orbitConnection = RunService.RenderStepped:Connect(function(dt)
                local target = getNearest()
                if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
                    angle = angle + dt * 2
                    local x = math.cos(angle) * radius
                    local z = math.sin(angle) * radius
                    LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(
                        target.Character.HumanoidRootPart.Position + Vector3.new(x, 0, z),
                        target.Character.HumanoidRootPart.Position
                    )
                end
            end)
        else
            if orbitConnection then
                orbitConnection:Disconnect()
                orbitConnection = nil
            end
        end
    end
})
