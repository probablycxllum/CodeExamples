-- @ScriptType: Script
-- @RunContext: 0
local spawnposes = {}

function spawnCar(p,c)

	refreshSpawns()

	local pos = spawnposes[math.random(1,#spawnposes)]

	local oldspawn = {}

	if p ~= nil and c ~= nil and validateSpawns(pos) ~= false and checkCarExistients(p) ~= true then

		table.remove(oldspawn,oldspawn[1])

		local car = game.ReplicatedStorage.Cars[p.Team.Name][c]:Clone()
		car.Parent = workspace.Cars
		car.Name = p.Name.."_Car"

		table.insert(oldspawn,pos)

		local ch = car:GetChildren()

		for _, v in pairs(ch) do

			for _, v in pairs(v:GetChildren()) do

				table.insert(ch, v)

			end

			if v:IsA("BasePart") then

				car.PrimaryPart = v

				break

			end

		end

		setSpawnAvailable(pos,false)

		car:SetPrimaryPartCFrame(CFrame.new(pos))

		teleportUserToCar(p.Name)

		timer(5,pos)

	else

		spawnCar(p,c)			

	end

end


function refreshSpawns()
	for t in pairs(spawnposes) do
		spawnposes = {}
	end
	wait(.25)
	for _,poses in pairs(workspace.Spawns:GetChildren()) do
		if poses:IsA("Part") then
			table.insert(spawnposes,poses.Position)
		end
	end
end

function removeCar(p)
	local car = workspace.Cars:FindFirstChild(p.Name.."_Car")
	if car then
		car:Destroy()
	end
end

function validateSpawns(p)
	for _,getspawns in pairs(workspace.Spawns:GetChildren()) do
		if getspawns.Position == p then
			if getspawns.Free.Value == true then
				return true
			else
				return false
			end
		end
	end
end

function setSpawnAvailable(p,isFree)
	for _,spawn in pairs(workspace.Spawns:GetChildren()) do
		if spawn.Position == p then
			spawn.Free.Value = isFree
		end
	end
end

function teleportUserToCar(user)
	wait(1)
	local c = game.Workspace.Cars:FindFirstChild(user.."_Car")
	if c then
	local pos = (workspace.Cars[user.."_Car"].DriveSeat.Position)
	workspace[user]:MoveTo(pos)
	wait(.1)
	workspace[user].Humanoid.WalkSpeed = 16
	end
end

function timer(time,pos)
	task.wait(time) 
	setSpawnAvailable(pos,true)
end

function checkCarExistients(car)
	local car = workspace.Cars:FindFirstChild(car.Name.."_Car")
	if car then
		removeCar(car)
		return true
	else
		return false
	end	
end

game.ReplicatedStorage.spawn_car.OnServerEvent:Connect(function(p,c)
	if p.Cars:FindFirstChild(c) then
		spawnCar(p,c)
	end
end)