local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Parent = player:WaitForChild("PlayerGui")

local button = Instance.new("TextButton")
button.Size = UDim2.fromOffset(70, 70)
button.Position = UDim2.new(1, -90, 0.5, 0)
button.Text = "LOCK"
button.TextScaled = true
button.Parent = gui

local locked = false

button.Activated:Connect(function()
    locked = not locked
    button.Text = locked and "UNLOCK" or "LOCK"
end)
local function findTarget()
    local myCharacter = player.Character
    local myRoot = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")
    if not myRoot then return nil end

    local closest
    local closestDistance = 60

    for _, other in Players:GetPlayers() do
        if other ~= player and other.Character then
            local root = other.Character:FindFirstChild("HumanoidRootPart")

            if root then
                local distance = (root.Position - myRoot.Position).Magnitude

                if distance < closestDistance then
                    closest = other
                    closestDistance = distance
                end
            end
        end
    end

    return closest
end
local target

button.Activated:Connect(function()
    locked = not locked

    if locked then
        target = findTarget()
        button.Text = "UNLOCK"
    else
        target = nil
        button.Text = "LOCK"
    end
end)
local RunService = game:GetService("RunService")
local camera = workspace.CurrentCamera

RunService.RenderStepped:Connect(function()
    if not locked or not target then return end

    local character = target.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if root then
        camera.CFrame = CFrame.lookAt(
            camera.CFrame.Position,
            root.Position
        )
    end
end)
