-- variables

local runservice = game:GetService('RunService')
local players = game:GetService('Players')

local player = players.LocalPlayer

-- library
local library = loadstring(game:HttpGet(
	'https://raw.githubusercontent.com/attemptedZER0/Vanta/refs/heads/main/main.luau'
	))()

local window = library:CreateWindow({
	Title = 'VANTA - Flying Tesla Roadster (2026)',
})

-- TABS --
local gameTAB = window:CreateTab('Game', { icon = 'rbxassetid://12684121161', changesColor = true })
local telsaTAB = window:CreateTab('Tesla', { icon = 'rbxassetid://13732918720', changesColor = true })

-- stats --
local stats = {
	infSpeed = false,
	infGas = false,
	autofarmCoins = true,
}









-- GAME TAB --

gameTAB:CreateToggle({
	Name = 'Autofarm coins',
	Description = 'Autofarms coins',
	Default = false,
	Callback = function(value)
		stats['autofarmCoins'] = value
	end
})

-- TESLA TAB --

telsaTAB:CreateToggle({
	Name = 'Infinite Speed',
	Default = false,
	Callback = function(value)
		stats['infSpeed'] = value
	end
})

telsaTAB:CreateToggle({
	Name = 'Infinite Gas',
	Default = false,
	Callback = function(value)
		stats['infGas'] = value
	end
})

-- CONNECTIONS AND OTHERS --

window:Connect(runservice.RenderStepped, function()
	if workspace.Roadsters[`{player.Name}_Roadster`] then
		workspace.Roadsters[`{player.Name}_Roadster`]:SetAttribute('InfiniteGas', stats['infGas'])
		workspace.Roadsters[`{player.Name}_Roadster`]:SetAttribute('TopSpeedMul', stats['infSpeed'] and math.huge or 1)
		
		if stats['autofarmCoins'] then
			local traffic = workspace.RoadsterTrafficLive:GetChildren()
			if #traffic <= 0 then return end

			local randomCar = traffic[math.random(1, #traffic)]
			
			for _, v in pairs(randomCar:GetDescendants()) do
				if v:IsA('BasePart') then
					v.CanCollide = false
					v.Transparency = 1
				elseif v:IsA('Decal') then
					v.Transparency = 1
				elseif v:IsA('ParticleEmitter') then
					v.Size = NumberSequence.new(0)
				end
			end
            randomCar:PivotTo(workspace.Roadsters[`{game.Players.LocalPlayer.Name}_Roadster`]:GetPivot())
		end
	end
end)
