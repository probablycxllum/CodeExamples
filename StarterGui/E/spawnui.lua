-- @ScriptType: LocalScript
-- @RunContext: 0
wait()


local inputservice = game:GetService("UserInputService")
local Player = game:GetService'Players'.LocalPlayer
local character = Player.Character or Player.CharacterAdded:wait()

inputservice.InputBegan:connect(function(i,g)
	if i.UserInputType == Enum.UserInputType.Keyboard then
		if i.KeyCode == Enum.KeyCode.E then
			for _,spawnt in pairs(workspace.SpawnStation:GetChildren()) do
				local Mag = (spawnt.Position-character.HumanoidRootPart.Position).magnitude
				if Mag <= 7.8 then
					Player.PlayerGui.UIS[Player.Team.Name].Main.Disabled = false
					Player.PlayerGui.UIS[Player.Team.Name].Main.check.Disabled = false
					Player.PlayerGui.UIS[Player.Team.Name].Enabled = true
					break
				end
			end
		end
	end
end)


while true do
	script.Parent.icon.Visible = false
	for _,spawnt in pairs(workspace.SpawnStation:GetChildren()) do
		local Mag = (spawnt.Position-character.HumanoidRootPart.Position).magnitude
		if Mag <= 7.8 then
			local D3ToD2 = workspace.CurrentCamera:WorldToScreenPoint(spawnt.Position)
			script.Parent.icon.Visible = true
			script.Parent.icon.Position = UDim2.new(0,D3ToD2.x,0,D3ToD2.y)
			break
		else
			Player.PlayerGui.UIS[Player.Team.Name].Main.check.Disabled = true
			Player.PlayerGui.UIS[Player.Team.Name].Main.Disabled = true
			Player.PlayerGui.UIS[Player.Team.Name].Enabled = false
			break
		end
	end
	wait()
end