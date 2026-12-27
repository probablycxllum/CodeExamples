-- @ScriptType: Script
-- @RunContext: 0
game.Players.PlayerAdded:connect(function(p)
	local stats = Instance.new("IntValue")
	stats.Name = "leaderstats"
	stats.Parent = p
	
	local money = Instance.new("IntValue")
	money.Name = "Money" -- The name that shows at the top change if you want
	money.Value = 90000 -- How much to start with
	money.Parent = stats
end)
