-- @ScriptType: LocalScript
-- @RunContext: 0
local player = game:GetService("Players").LocalPlayer
while wait() do
	for _,carsinplayer in pairs(player.Cars:GetChildren()) do
		for _,frames in pairs(script.Parent.Parent.Background:GetChildren()) do
			if frames.Name == carsinplayer.Name then
				pcall(function()
					frames["Buy Button (Disapears When Car Is Purchased) "]:Destroy()
				end)
			end
		end
	end
end