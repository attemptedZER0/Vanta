local Players = game:GetService('Players')
local ReplicatedStorage = game:GetService('ReplicatedStorage')
local UserInputService = game:GetService('UserInputService')
local SoundService = game:GetService('SoundService')
local Debris = game:GetService('Debris')

local player = Players.LocalPlayer
local emotes = player.PlayerGui.PreRound_UI.Items_Frame.Category_Frames.Emotes.FirstCategory
local scrolling = emotes.ScrollingFrame
local display = emotes.Display
local holder = display.Holder
local realEquip = holder.Equip_Button
local animator = display.Holder_InnerIcon.InnerFrame.ViewportFrame.Dummy_Holder.Dummy_Model.Humanoid.Animator
local dummy = animator.Parent.Parent

local emoteData = ReplicatedStorage.Item_DataSets.Emotes
local EmoteRig = emoteData:WaitForChild('EmoteRig')
local Module = require(emoteData.DataSet)
local PropEmotes

local sounds = player.PlayerGui:WaitForChild('PreRound_UI')
	:WaitForChild('Items_Frame')
	:WaitForChild('ModuleScript')
	:WaitForChild('Emotes')

pcall(function()
	PropEmotes = require(emoteData.Props.PropEmotes)
end)

local function playSound(name)
	local original = sounds:FindFirstChild(name)
	if not original then return end

	local sound = original:Clone()
	sound.Parent = SoundService
	sound:Play()

	Debris:AddItem(sound, math.max(sound.TimeLength + 1, 3))
end

if _G.FakeDancesCleanup then
	_G.FakeDancesCleanup()
end

local connections = {}

local function connect(signal, fn)
	table.insert(connections, signal:Connect(fn))
end

local propRoot = dummy.Parent

if not _G.DummyBaseline or _G.DummyBaseline.root ~= propRoot then
	_G.DummyBaseline = { root = propRoot, parts = {} }

	for _, d in ipairs(propRoot:GetDescendants()) do
		_G.DummyBaseline.parts[d] = true
	end
end

local rarityNames

for _, root in ipairs({ ReplicatedStorage, player.PlayerGui }) do
	for _, inst in ipairs(root:GetDescendants()) do
		if inst.Name:find('RarityName') then
			rarityNames = inst
			break
		end
	end

	if rarityNames then
		break
	end
end

local fakeEquip = realEquip:Clone()
fakeEquip.Name = 'FakeEquip_Button'
fakeEquip.Visible = false
fakeEquip.Parent = holder

local selectedId, track, propCleanup, tool, toolId
local equipped = {}
local buttons = {}
local fakeFrames = {}

local function stopPreview()
	if track then
		track:Stop()
		track = nil
	end

	if propCleanup then
		pcall(propCleanup)
		propCleanup = nil
	end
end

local function clearProps()
	for _, d in ipairs(propRoot:GetDescendants()) do
		if not _G.DummyBaseline.parts[d] then
			d:Destroy()
		end
	end
end

local slotActive = false

local function paintSlot()
	if not tool then return end

	local outline = tool:FindFirstChild('Outline', true)
	if not outline then return end

	local name = slotActive and 'Color_Equipped' or 'Color_Unequipped'
	local color = tool:GetAttribute(name) or outline:GetAttribute(name)

	if not color then
		color = slotActive
			and Color3.fromRGB(90, 255, 120)
			or Color3.fromRGB(255, 255, 255)
	end

	if outline:IsA('UIStroke') then
		outline.Color = color
	elseif outline:IsA('ImageLabel') or outline:IsA('ImageButton') then
		outline.ImageColor3 = color
	elseif outline:IsA('GuiObject') then
		outline.BackgroundColor3 = color
	end

	for _, descendant in ipairs(outline:GetDescendants()) do
		if descendant:IsA('UIStroke') then
			descendant.Color = color
		elseif descendant:IsA('ImageLabel') or descendant:IsA('ImageButton') then
			descendant.ImageColor3 = color
		end
	end
end

local danceTrack
local dancingCharacter
local danceToken = 0
local collisionStates = {}
local collisionCharacter

local function disableCharacterCollision(character)
	if collisionCharacter == character then return end

	if collisionCharacter then
		for part, canCollide in pairs(collisionStates) do
			if part and part.Parent then
				part.CanCollide = canCollide
			end
		end
	end

	table.clear(collisionStates)
	collisionCharacter = character

	for _, part in ipairs(character:GetDescendants()) do
		if part:IsA('BasePart') and part.Name ~= 'HumanoidRootPart' then
			collisionStates[part] = part.CanCollide
			part.CanCollide = false
		end
	end
end

local function restoreCharacterCollision(character)
	if character and collisionCharacter ~= character then return end

	for part, canCollide in pairs(collisionStates) do
		if part and part.Parent then
			part.CanCollide = canCollide
		end
	end

	table.clear(collisionStates)
	collisionCharacter = nil
end

local function removeEmoteRig(character)
	local rig = character and character:FindFirstChild('EmoteRig')

	if rig and not rig:GetAttribute('Permanent') then
		rig.Name = 'Temp_EmoteRig'

		task.spawn(function()
			if not character:GetAttribute('IsDiving') then
				task.wait(0.3)
			end

			rig:Destroy()

			if not (character:GetAttribute('IsDiving') or character:FindFirstChild('EmoteRig')) then
				local pivot = character:GetPivot()
				character:PivotTo(pivot - pivot.LookVector * 0.2)
			end
		end)
	end
end

local function applyEmoteRig(character, permanent)
	if character and character:FindFirstChild('EmoteRig') then
		return
	end

	local root = character and character:FindFirstChild('HumanoidRootPart')
	if not root then return end

	local pivot = root:GetPivot()
	local orientation = root.Orientation

	root:PivotTo(pivot * CFrame.Angles(0, 0, -math.rad(orientation.Z)))

	local rig = EmoteRig:Clone()
	local motor = rig:WaitForChild('LT'):WaitForChild('Motor6D')

	rig:PivotTo(root:GetPivot())
	motor.Part0 = root
	rig.Parent = character

	if permanent then
		rig:SetAttribute('Permanent', true)

		character:GetAttributeChangedSignal('IsDiving'):Connect(function()
			rig:SetAttribute('Permanent', nil)
			removeEmoteRig(character)
		end)
	end
end

local function playAnimationTrack(animationTrack, character, id)
	if character and character:GetAttribute('IsBaby') then
		disableCharacterCollision(character)
		applyEmoteRig(character)
	end

	animationTrack:Play()

	if PropEmotes and id then
		pcall(PropEmotes.playLocal, id, animationTrack)
	end
end

local function stopAnimationTrack(animationTrack, character)
	if character and character:GetAttribute('IsBaby') then
		removeEmoteRig(character)
		restoreCharacterCollision(character)
	end

	animationTrack:Stop()

	if PropEmotes then
		pcall(PropEmotes.stopLocal, animationTrack)
	end
end

local function stopDance()
	danceToken += 1

	if danceTrack then
		stopAnimationTrack(danceTrack, dancingCharacter)
		danceTrack = nil
	end

	if collisionCharacter then
		restoreCharacterCollision(collisionCharacter)
	end

	dancingCharacter = nil

	if slotActive then
		slotActive = false
		paintSlot()
	end
end

local function startDance(id)
	stopDance()

	slotActive = true
	paintSlot()

	local character = player.Character
	local humanoid = character and character:FindFirstChildOfClass('Humanoid')
	local root = character and character:FindFirstChild('HumanoidRootPart')

	if not (root and humanoid and humanoid.Health > 0) then
		slotActive = false
		paintSlot()
		return
	end

	local item = Module.Items[id]

	if not item or character:GetAttribute('DisableEmoteDive') then
		slotActive = false
		paintSlot()
		return
	end

	local characterAnimator = humanoid:FindFirstChildOfClass('Animator')

	if not characterAnimator then
		characterAnimator = Instance.new('Animator')
		characterAnimator.Parent = humanoid
	end

	local animation = item.AnimationInstance

	if not animation then
		animation = Instance.new('Animation')
		animation.AnimationId = item.AnimationId
	end

	local currentTrack = characterAnimator:LoadAnimation(animation)
	currentTrack.Looped = true
	currentTrack.Priority = Enum.AnimationPriority.Action2

	danceTrack = currentTrack
	dancingCharacter = character

	local currentToken = danceToken
	local jumpToStop = item.JumpToStop == true
	local jumped = false
	local jumpConnection

	playAnimationTrack(currentTrack, character, id)

	if jumpToStop then
		jumpConnection = humanoid.Jumping:Connect(function(active)
			if active then
				jumped = true
			end
		end)
	end

	task.spawn(function()
		if not currentTrack.IsPlaying then
			currentTrack:GetPropertyChangedSignal('IsPlaying'):Wait()
		end

		task.wait(0.3)

		while currentTrack.IsPlaying and currentToken == danceToken do
			task.wait()

			if player.Character ~= character
				or character:GetAttribute('IsCarried')
				or character:GetAttribute('IsTrapped')
				or character:GetAttribute('Carries') then
				break
			end

			if jumpToStop then
				if jumped
					or character:GetAttribute('IsDiving')
					or humanoid.Health <= 0 then
					break
				end
			else
				local velocity = root.AssemblyLinearVelocity

				if math.abs(velocity.X) > 2
					or math.abs(velocity.Z) > 2
					or character:GetAttribute('IsDiving') then
					break
				end
			end
		end

		if jumpConnection then
			jumpConnection:Disconnect()
		end

		if currentToken == danceToken and danceTrack == currentTrack then
			stopDance()
		end
	end)
end

local function toggleSlot()
	if not tool then return end

	if slotActive then
		stopDance()
	else
		startDance(toolId)
	end
end

connect(UserInputService.InputBegan, function(input)
	if UserInputService:GetFocusedTextBox() then return end

	if input.KeyCode == Enum.KeyCode.Four then
		toggleSlot()
	elseif tool and (
		input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch
	) then
		local pos = input.Position
		local corner = tool.AbsolutePosition
		local size = tool.AbsoluteSize

		if pos.X >= corner.X and pos.X <= corner.X + size.X
			and pos.Y >= corner.Y and pos.Y <= corner.Y + size.Y then
			toggleSlot()
		end
	end
end)

local function refreshTool()
	stopDance()

	if tool then
		tool:Destroy()
		tool = nil
	end

	if not toolId then
		slotActive = false
		return
	end

	local slot = player.PlayerGui.Inventory_UI.Backpack_Frame.Hotbar.EmotesButton

	tool = slot:Clone()
	tool.Name = 'FakeEmotes'

	local icon = tool.Tool

	if not (icon:IsA('ImageLabel') or icon:IsA('ImageButton')) then
		icon = icon:FindFirstChildWhichIsA('ImageLabel', true)
	end

	if icon then
		icon.Image = buttons[toolId].InnerFrame.InnerIcon.Image
		icon.Visible = true

		local ratio = icon:FindFirstChildOfClass('UIAspectRatioConstraint')
			or Instance.new('UIAspectRatioConstraint')

		ratio.AspectRatio = 1
		ratio.Parent = icon
		icon.ScaleType = Enum.ScaleType.Fit
	end

	tool.Name_Label.Text = Module.Items[toolId].Name
	tool.Name_Label.Visible = true
	tool.Visible = true
	tool.Parent = slot.Parent

	paintSlot()

	if slotActive then
		startDance(toolId)
	end
end

connect(player.CharacterAdded, function()
	task.spawn(function()
		local playerGui = player:WaitForChild('PlayerGui')
		local inventory = playerGui:WaitForChild('Inventory_UI')
		local backpack = inventory:WaitForChild('Backpack_Frame')
		local hotbar = backpack:WaitForChild('Hotbar')

		hotbar:WaitForChild('EmotesButton')
		task.wait(0.5)

		if toolId then
			refreshTool()
		end
	end)
end)

local function setEquipLook(isEquipped)
	fakeEquip.Image = isEquipped
		and 'rbxassetid://15719447795'
		or 'rbxassetid://15767674407'

	fakeEquip.HoverImage = isEquipped
		and 'rbxassetid://15719444396'
		or 'rbxassetid://15767675161'

	fakeEquip.Label.Text = isEquipped and 'Unequip' or 'Equip'
	fakeEquip.Label.UIStroke.Color = isEquipped
		and Color3.fromRGB(108, 2, 2)
		or Color3.fromRGB(9, 129, 1)
end

local function hideRealButtons()
	if not selectedId then return end

	realEquip.Visible = false
	holder.Auto_Button.Visible = false
end

connect(realEquip:GetPropertyChangedSignal('Visible'), hideRealButtons)
connect(holder.Auto_Button:GetPropertyChangedSignal('Visible'), hideRealButtons)

local function select(id)
	local button = buttons[id]
	local item = Module.Items[id]

	stopPreview()
	clearProps()

	selectedId = id

	holder.Offsale.Visible = false
	holder.Normal.Visible = true
	holder.Normal.Label_Name.Text = item.Name
	holder.Normal.Label_Name.UIStroke.Color = button.ImageColor3
	holder.Label_Tag.TextHolder.Text = item.Tag or ''
	holder.Label_Tag.BackgroundColor3 = button.Title_Label.UIStroke.Color
	holder.Label_Rarity.BackgroundColor3 = button.ImageColor3

	local rarity = tostring(item.Rarity)

	holder.Label_Rarity.TextHolder.Text = (rarityNames and rarityNames:GetAttribute(rarity))
		or ('Rarity ' .. rarity)

	hideRealButtons()

	holder.PriceBuy_Button.Visible = false
	holder.RobuxBuy_Button.Visible = false

	local star = display:FindFirstChild('FavoriteStarHolder')

	if star then
		star.Visible = false
	end

	setEquipLook(equipped[id] ~= nil)
	fakeEquip.Visible = true

	for _, playing in ipairs(animator:GetPlayingAnimationTracks()) do
		playing:Stop()
	end

	local animation = item.AnimationInstance

	if not animation then
		animation = Instance.new('Animation')
		animation.AnimationId = item.AnimationId
	end

	track = animator:LoadAnimation(animation)
	track.Looped = true
	track:Play()

	if PropEmotes then
		propCleanup = PropEmotes.preview(id, dummy)
	end
end

local function setSlotText(id, text)
	local label = buttons[id]:FindFirstChild('Equipped')

	if label then
		label.Text = text
	end
end

connect(fakeEquip.MouseButton1Click, function()
	playSound('Sound_ClickEquip')

	local id = selectedId
	if not id then return end

	local wasEquipped = toolId == id

	if toolId then
		equipped[toolId] = nil
		setSlotText(toolId, '')
		toolId = nil
	end

	if not wasEquipped then
		equipped[id] = 1
		toolId = id
		setSlotText(id, '1')
	end

	setEquipLook(equipped[id] ~= nil)
	refreshTool()
end)

connect(fakeEquip.MouseEnter, function()
	playSound('Sound_HoverEquip')
end)

local function makeButton(source, parent)
	local id = source:GetAttribute('Id')

	if not id or not Module.Items[id] then return end

	local button = source:Clone()
	button.Active = true
	button.Parent = parent
	buttons[id] = button

	local label = button:FindFirstChild('Equipped')

	if label then
		label.Text = ''
	end

	local crown = button:FindFirstChild('AutoEquippedIndicator')

	if crown then
		crown:Destroy()
	end

	for _, property in ipairs({ 'Visible', 'LayoutOrder' }) do
		connect(source:GetPropertyChangedSignal(property), function()
			button[property] = source[property]
		end)
	end

	local inner = button.InnerFrame

	connect(button.MouseButton1Click, function()
		playSound('Sound_ClickHexagon')
		inner.Size = UDim2.fromScale(0.9, 0.9)
		select(id)
	end)

	connect(button.MouseEnter, function()
		playSound('Sound_HoverHexagon')
		inner.Size = UDim2.fromScale(1.05, 1.05)
	end)

	connect(button.MouseLeave, function()
		inner.Size = UDim2.fromScale(0.9, 0.9)
	end)
end

local unowned = scrolling.Unowned

for _, name in ipairs({ 'Dances', 'Actions', 'Favorites' }) do
	local real = scrolling[name]
	local fake = real:Clone()

	fake.Name = 'Fake' .. name

	for _, child in ipairs(fake:GetChildren()) do
		if child:IsA('GuiButton') then
			child:Destroy()
		end
	end

	fake.Parent = scrolling
	fakeFrames[real] = fake

	for _, child in ipairs(real:GetChildren()) do
		if child:IsA('GuiButton') then
			makeButton(child, fake)
		end
	end

	real.Visible = false

	connect(real:GetPropertyChangedSignal('Visible'), function()
		real.Visible = false
	end)
end

for _, child in ipairs(unowned:GetChildren()) do
	if child:IsA('GuiButton') then
		makeButton(child, fakeFrames[scrolling.Dances])
	end
end

unowned.Visible = false

for _, child in ipairs(scrolling.Shop:GetChildren()) do
	if child:IsA('GuiButton') then
		connect(child.MouseButton1Click, function()
			selectedId = nil
			fakeEquip.Visible = false
			stopPreview()
		end)
	end
end

local remotes = ReplicatedStorage.Replication.Events.Items.Emote
local data = player:WaitForChild('Emotes')

task.spawn(function()
	local ids = {}

	for i = 1, Module.MaxEquip do
		local id = data:GetAttribute(i)

		if id and id ~= '' then
			table.insert(ids, id)
		end
	end

	local auto = data:GetAttribute('5')

	if auto and auto ~= '' then
		remotes.AutoEquip:FireServer(auto, false)
		task.wait(0.3)
	end

	for _, id in ipairs(ids) do
		remotes.Equip:FireServer(id, '')
		task.wait(0.3)
	end
end)

local first = next(buttons)

if first then
	select(first)
end

_G.FakeDancesCleanup = function()
	for _, c in ipairs(connections) do
		c:Disconnect()
	end

	stopDance()
	stopPreview()
	clearProps()

	if tool then
		tool:Destroy()
	end

	for real, fake in pairs(fakeFrames) do
		real.Visible = true
		fake:Destroy()
	end

	unowned.Visible = true
	fakeEquip:Destroy()
end
