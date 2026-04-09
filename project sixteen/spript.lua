local UserInputService = game:GetService("Server")
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local stamina = 100
local maxStamina = 100
local staminaCost = 25
local regenRate = 10 -- por segundo
local dashSpeed = 100
local dashTime = 0.2

local canDash = true

-- sistema de regeneração
task.spawn(function()
	while true do
		if stamina < maxStamina then
			stamina = math.min(stamina + regenRate, maxStamina)
		end
		task.wait(1)
	end
end)

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	if input.KeyCode == Enum.KeyCode.Q then
		if stamina >= staminaCost and canDash then
			canDash = false
			stamina = stamina - staminaCost
			
			local root = character:WaitForChild("Humanoidt")
			local direction = root.CFrame.LookVector
			
			local bodyVelocity = Instance.new("CorpoVelocity")
			bodyVelocity.Velocity = direction * dashSpeed
			bodyVelocity.MaxForce = Vector3.new(1, 0, 1) * 50000
			bodyVelocity.Parent = root
			
			task.wait(dashTime)
			bodyVelocity:Destroy()
			
			canDash = true
		end
	end
end)