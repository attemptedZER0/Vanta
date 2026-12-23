-- variables

local runservice = game:GetService('RunService')
local players = game:GetService('Players')

local player = players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

-- library
local library = loadstring(game:HttpGet(
	'https://raw.githubusercontent.com/attemptedZER0/Vanta/refs/heads/main/main.luau'
	))()

local window = library:CreateWindow({
	Title = 'VANTA - BATHE DA BABY (2026)',
})


-- TABS --
local gameTAB = window:CreateTab('Game', { icon = 'rbxassetid://12684121161', changesColor = true })
local playerTAB = window:CreateTab('Player', { icon = 'rbxassetid://117259180607823', changesColor = true })
local chefTAB = window:CreateTab('Chef', { icon = 'rbxassetid://15696310886', changesColor = true })
local babyTAB = window:CreateTab('Baby', { icon = 'rbxassetid://96974977822903', changesColor = true })


-- stats --
local stats = {
	walkspeed = 16,
	ventDamage = true,
	esp = false,
	reach = 4,
	diveCooldown = 3,
	antiPumpkin = false,
	revealStreaks = false,
	removeDiveCooldown = false,
}

local playerGui = player:WaitForChild('PlayerGui')


-- ESP --
local oldFolder = playerGui:FindFirstChild('VantaESP')
if oldFolder then oldFolder:Destroy() end

local espFolder


-- SHARED BUTTONS --


local reach = chefTAB:CreateSlider({
	Name = 'Reach',
	Min = 4,
	Max = 10,
	Default = 4,
	Callback = function(value)
		stats['reach'] = value
	end
})

local ventDamage = babyTAB:CreateToggle({
	Name = 'Vent Damage',
	Description = 'Vents hurt the player.',
	Default = true,
	Callback = function(value)
		stats['ventDamage'] = value

		for _, v in workspace.Games_Folder.Active_Games:GetDescendants() do
			if v:IsA('BasePart') and v:FindFirstAncestorOfClass('Model') and v:FindFirstAncestorOfClass('Model').Name:find('Vent') then
				v.CanTouch = value
			end
		end
	end
})

local antiPumpkin = babyTAB:CreateToggle({
	Name = 'Anti Pumpkin',
	Description = "Disables the Pumpkin Trap's affects.",
	Callback = function(value)
		stats['antiPumpkin'] = value
	end
})


-- GAME TAB --

gameTAB:CreateToggle({
	Name = 'ESP',
	Description = 'Highlights players through walls. (Red = Chef, Blue = Baby)',
	Default = false,
	Callback = function(value)
		stats['esp'] = value
	end
})

gameTAB:CreateToggle({
	Name = 'Reveal Streaks (untested)',
	Description = 'Reveal streaks of all players.',
	Default = false,
	Callback = function(value)
		stats['revealStreaks'] = value
	end
})

ventDamage:Share(gameTAB)

antiPumpkin:Share(gameTAB)

reach:Share(gameTAB)


-- PLAYER TAB --

playerTAB:CreateSlider({
	Name = 'Speed',
	Min = 0,
	Max = 200,
	Default = 16,
	Callback = function(value)
		value = math.floor(value)
		stats['walkspeed'] = value
	end
})

playerTAB:CreateButton({
	Name = 'Get all emotes',
	Description = 'Receive every emote in the game.',
	Callback = function(value)
		if workspace:GetAttribute('AllEmotesLoaded') then return end
		workspace:SetAttribute('AllEmotesLoaded', true)

		loadstring(game:HttpGet('https://raw.githubusercontent.com/attemptedZER0/Vanta/refs/heads/main/games/scripts/FREE%20EMOTES%20(Bathe%20Da%20Baby).luau'))()
		library:Message('Successfully received all emotes!')
	end
})


-- BABY TAB --

babyTAB:CreateToggle({
	Name = 'Remove Dive Cooldown',
	Description = "Remove Diving's Cooldown",
	Default = false,
	Callback = function(value)
		stats['removeDiveCooldown'] = value
	end
})



-- CONNECTIONS AND OTHERS --

window:Connect(runservice.RenderStepped, function()
	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass('Humanoid')

	if humanoid then
		humanoid.WalkSpeed = stats['walkspeed']
	end

	-- ANTI PUMPKIN
	if playerGui:FindFirstChild('ScreenGui_PumpkinOverlay') then
		playerGui.ScreenGui_PumpkinOverlay.Enabled = false
	end
	if game.Lighting:FindFirstChild('ScreenBlur') then
		game.Lighting.ScreenBlur.Enabled = false
	end
	if character and character:FindFirstChild('AbilityPumpkin') then
		character.AbilityPumpkin:Destroy()
	end

	-- ESP
	if not espFolder or espFolder.Parent ~= playerGui then
		espFolder = window:Add(Instance.new('Folder'))
		espFolder.Name = 'VantaESP'
		espFolder.Parent = playerGui
	end
	for _, highlight in espFolder:GetChildren() do
		if not stats['esp'] or not players:FindFirstChild(highlight.Name) then
			highlight:Destroy()
		end
	end

	for _, other in players:GetPlayers() do
		if other ~= player then
			local otherCharacter = other.Character

			-- ESP
			if stats['esp'] and otherCharacter and otherCharacter:FindFirstChild('HumanoidRootPart') then
				local highlight = espFolder:FindFirstChild(other.Name)
				local parts = #otherCharacter:GetDescendants()

				if highlight and (highlight.Adornee ~= otherCharacter or highlight:GetAttribute('Parts') ~= parts) then
					highlight:Destroy()
					highlight = nil
				end

				if not highlight then
					highlight = Instance.new('Highlight')
					highlight.Name = other.Name
					highlight.FillColor = otherCharacter:GetAttribute('IsBaby') and Color3.new(0, 1, 1) or Color3.new(1, 0, 0)
					highlight.FillTransparency = 0.6
					highlight.OutlineColor = Color3.new(1, 1, 1)
					highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
					highlight.Adornee = otherCharacter
					highlight:SetAttribute('Parts', parts)
					highlight.Parent = espFolder
				end
			end

			-- REACH
			if otherCharacter and otherCharacter:GetAttribute('IsBaby') then
				local root = otherCharacter:FindFirstChild('HumanoidRootPart')
				local prompt = root and root:FindFirstChild('Mom')

				if prompt and prompt:IsA('ProximityPrompt') then
					prompt.MaxActivationDistance = stats['reach']
				end
			end

			if otherCharacter and otherCharacter:FindFirstChild('Head') and otherCharacter:FindFirstChild('Head'):FindFirstChild('BillboardGui') then
				if other:GetAttribute('Winstreak') == 0 then 
					otherCharacter.Head.BillboardGui.Frame.Stats.Streak.Visible = false
					continue 
				end

				otherCharacter.Head.BillboardGui.Frame.Stats.Streak.Visible = (stats['revealStreaks'] and true or (other.UI_Settings:GetAttribute('Display_FlexStreak') == 'On'))
				otherCharacter.Head.BillboardGui.Frame.Stats.Streak.Text = `🔥 {other:GetAttribute('Winstreak')}`
			end
		end
	end
end)

-- VENT DAMAGE
window:Connect(workspace.Games_Folder.Active_Games.DescendantAdded, function(v)
	if v:IsA('BasePart') and v:FindFirstAncestorOfClass('Model') and v:FindFirstAncestorOfClass('Model').Name:find('Vent') then
		v.CanTouch = stats['ventDamage']
	end
end)

-- REMOVE DIVE COOLDOWN

local function setupCharacter(char)
	character = char

	local function update()
		if not character:GetAttribute('IsDiving') and stats['removeDiveCooldown'] then
			task.delay(0.1, function()
				character:SetAttribute('Can_Dive', true)
			end)
		end
	end

	character:GetAttributeChangedSignal('IsDiving'):Connect(update)
	update()
end

player.CharacterAdded:Connect(setupCharacter)
setupCharacter(character)
