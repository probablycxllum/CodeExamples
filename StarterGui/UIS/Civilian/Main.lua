-- @ScriptType: LocalScript
-- @RunContext: 0
wait()

for _,frames in pairs(script.Parent.Background:GetChildren()) do
	if frames:FindFirstChild("Buy Button (Disapears When Car Is Purchased) ") then
		frames["Buy Button (Disapears When Car Is Purchased) "].MouseButton1Click:Connect(function()
			game.ReplicatedStorage.buy_car:FireServer(frames.Name)
		end)
	end
end

for _,frames in pairs(script.Parent.Background:GetChildren()) do
	if frames:FindFirstChild("Spawn Button") then
		frames["Spawn Button"].MouseButton1Click:Connect(function()
			game.ReplicatedStorage.spawn_car:FireServer(frames.Name)
		end)
	end
end
