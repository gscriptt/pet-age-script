local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- RemoteEvent for changing pet age
local changeAgeEvent = Instance.new("RemoteEvent")
changeAgeEvent.Name = "ChangePetAge"
changeAgeEvent.Parent = ReplicatedStorage

-- Listen for requests from players
changeAgeEvent.OnServerEvent:Connect(function(player)
	local char = player.Character
	if not char then return end

	local tool = char:FindFirstChildWhichIsA("Tool")
	if tool and tool:FindFirstChild("Age") then
		local currentAge = tonumber(tool.Age.Value)
		if currentAge and currentAge < 100 then
			tool.Age.Value = currentAge + 1
		end
	end
end)

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer

local petGui = player:WaitForChild("PlayerGui"):WaitForChild("PetGUI")
local petInfo = petGui:WaitForChild("PetInfo")
local addAgeButton = petGui:WaitForChild("AddAgeButton")

local changeAgeEvent = ReplicatedStorage:WaitForChild("ChangePetAge")

-- Function to update GUI display
local function updateGUI()
	local char =
