local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source.lua"))()
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Window = Rayfield:CreateWindow({
    Name = "Kube Hub LITE",
    LoadingTitle = "Injecting Chaos...",
    LoadingSubtitle = "Made for Vynq & akz07",
    ConfigurationSaving = { Enabled = false },
    Discord = { Enabled = false },
    KeySystem = false
})
local flyEnabled = false
Window:CreateToggle({
    Name = "Enable Fly",
    CurrentValue = false,
    Callback = function(Value)
        flyEnabled = Value
        if flyEnabled then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"))()
        else
            -- stopping fly depends on the loaded script
            -- many public fly scripts don't have disable functions
        end
    end
})
local espEnabled = false
Window:CreateToggle({
    Name = "Enable ESP",
    CurrentValue = false,
    Callback = function(Value)
        espEnabled = Value
        if espEnabled then
            loadstring(game:HttpGet("https://raw.githubusercontent.com/ArcherDevelopment/RobloxESP/main/ESP.lua"))()
        else
            -- same note: many public ESP scripts lack disable functionality
        end
    end
})
local UtilityTab = Window:CreateTab("Utility", 4483362458)

UtilityTab:CreateButton({
    Name = "Teleport to Nearest Player",
    Callback = function()
        local closest = nil
        local shortest = math.huge
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local dist = (LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                if dist < shortest then
                    shortest = dist
                    closest = player
                end
            end
        end
        if closest and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = closest.Character.HumanoidRootPart.CFrame + Vector3.new(2, 0, 0)
        end
    end
})

local spinning = false
local angle = 0
local radius = 5
local orbitConnection

local function getNearest()
    local closest = nil
    local shortest = math.huge
    for _, player in pairs(Players:GetPlayers()) do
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
            orbitConnection = RunService.RenderStepped:Connect(function(deltaTime)
                local target = getNearest()
                if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart")
                and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                    angle = angle + deltaTime * 2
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
