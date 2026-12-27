-- @ScriptType: Script
-- @RunContext: 0
local DSS = game:GetService("DataStoreService")
local Data  = DSS:GetDataStore("TestData")

game:GetService("Players").PlayerRemoving:Connect(function(player)
	local info = {Money=player.leaderstats.Money.Value,Cars={}}
	for _,player in pairs(player.Cars:GetChildren()) do
		table.insert(info.Cars,player.Name)
	end
	Data:SetAsync(player.UserId,info)
end)

game:GetService("Players").PlayerAdded:Connect(function(player)
	local getdata = Data:GetAsync(player.UserId)
	
	if not getdata then
		local statf = Instance.new("Model",player)
		statf.Name = "leaderstats"
		local money = Instance.new("IntValue")
		money.Name = "Money"
		money.Value = 90000
		money.Parent = statf
		money.Changed:Connect(function(val)
			local info = {Money=player.leaderstats.Money.Value,Cars={}}
			for _,player in pairs(player.Cars:GetChildren()) do
				table.insert(info.Cars,player.Name)
			end
			Data:SetAsync(player.UserId,info)
		end)
		
		local carf = Instance.new("Folder",player)
		carf.Name = "Cars"
		return
	end
	
	local statf = Instance.new("Model",player)
	statf.Name = "leaderstats"
	local money = Instance.new("IntValue")
	money.Name = "Money"
	money.Value = getdata["Money"]
	money.Parent = statf
	money.Changed:Connect(function(val)
		local info = {Money=player.leaderstats.Money.Value,Cars={}}
		for _,player in pairs(player.Cars:GetChildren()) do
			table.insert(info.Cars,player.Name)
		end
		Data:SetAsync(player.UserId,info)
	end)
	
	local carf = Instance.new("Folder",player)
	carf.Name = "Cars"
	for _,cars in pairs( getdata["Cars"] ) do
		local x = Instance.new("StringValue",carf)
		x.Name = cars
	end
end)


function saveCars(p)
	local info = {Money=p.leaderstats.Money.Value,Cars={}}
	for _,player in pairs(p.Cars:GetChildren()) do
		table.insert(info.Cars,player.Name)
	end
	Data:SetAsync(p.UserId,info)
end

function buyCar(car,user)
	if user.leaderstats.Money.Value>=game.ReplicatedStorage.Cars[user.Team.Name]:FindFirstChild(car):FindFirstChild("Price").Value then
		if user.Cars:FindFirstChild(car) then return end;
		user.leaderstats.Money.Value=user.leaderstats.Money.Value-game.ReplicatedStorage.Cars[user.Team.Name]:FindFirstChild(car):FindFirstChild("Price").Value
		local f = Instance.new("StringValue")
		f.Name = car
		f.Parent = user.Cars
		--local findcar = game.ReplicatedStorage.Cars[user.Team.Name][car]:Clone()
		--findcar.Parent = user.Cars
		saveCars(user)
		return true
	end
end

game.ReplicatedStorage.buy_car.OnServerEvent:Connect(function(player,car)
	buyCar(car,player)
end)