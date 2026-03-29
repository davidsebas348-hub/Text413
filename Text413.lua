getgenv().AUTO_ACTIVATE2 = not getgenv().AUTO_ACTIVATE2

if not getgenv().AUTO_ACTIVATE2 then
    return
end

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local minHealth = 100
local maxHealth = 100

--------------------------------------------------
-- FUNCIONES
--------------------------------------------------

local function getHealth()
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        return humanoid.Health
    end
end

local function isToolValid(tool)
    if not tool:IsA("Tool") then return false end

    local stats = tool:FindFirstChild("ToolStats")
    if not stats then return false end

    local heal = stats:FindFirstChild("HealthRestore")
    if not heal then return false end

    local health = getHealth()

    if health and health <= minHealth and (health + heal.Value <= maxHealth) then
        return true
    end
end

--------------------------------------------------
-- LOOP
--------------------------------------------------

task.spawn(function()
    while getgenv().AUTO_ACTIVATE2 do

        local health = getHealth()

        if health and health < maxHealth then

            for _, tool in ipairs(character:GetChildren()) do
                if isToolValid(tool) then
                    pcall(function()
                        tool:Activate()
                    end)
                    break
                end
            end

        end

        task.wait(0.3)
    end
end)
