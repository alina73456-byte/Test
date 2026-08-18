-- RoleDisplay.lua (LocalScript, лежит в StarterPlayerScripts)
-- Показывает игроку его роль через UI, когда сервер её назначает

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local RoundEvents = ReplicatedStorage:WaitForChild("RoundEvents")
local RoleAssigned = RoundEvents:WaitForChild("RoleAssigned")
local RoundStatus = RoundEvents:WaitForChild("RoundStatus")

-- Простой UI для отображения роли
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RoleUI"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local label = Instance.new("TextLabel")
label.Size = UDim2.new(0, 200, 0, 50)
label.Position = UDim2.new(0, 20, 0, 20)
label.BackgroundTransparency = 0.3
label.BackgroundColor3 = Color3.new(0, 0, 0)
label.TextColor3 = Color3.new(1, 1, 1)
label.TextScaled = true
label.Font = Enum.Font.GothamBold
label.Text = ""
label.Parent = screenGui

RoleAssigned.OnClientEvent:Connect(function(role)
	label.Text = "Роль: " .. role

	if role == "Murderer" then
		label.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
	elseif role == "Detective" then
		label.BackgroundColor3 = Color3.fromRGB(0, 100, 150)
	else
		label.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
	end
end)

RoundStatus.OnClientEvent:Connect(function(status, extra)
	if status == "WaitingForPlayers" then
		label.Text = "Ожидание игроков..."
		label.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
	elseif status == "RoundStarted" then
		print("Раунд начался, длительность:", extra)
	elseif status == "RoundEnded" then
		label.Text = "Раунд окончен: " .. tostring(extra)
	end
end)
