local Library = {}

local TweenService = game:GetService('TweenService')
local UserInputService = game:GetService('UserInputService')
local Players = game:GetService('Players')
local RunService = game:GetService('RunService')
local HttpService = game:GetService('HttpService')

local Theme = {
	Background = Color3.fromRGB(14, 14, 19),
	Secondary = Color3.fromRGB(20, 20, 27),
	Element = Color3.fromRGB(25, 25, 34),
	Hover = Color3.fromRGB(33, 33, 45),
	Input = Color3.fromRGB(39, 39, 52),
	Accent = Color3.fromRGB(139, 108, 255),
	AccentAlt = Color3.fromRGB(196, 112, 255),
	Text = Color3.fromRGB(238, 238, 245),
	Muted = Color3.fromRGB(136, 136, 158),
	Border = Color3.fromRGB(43, 43, 57)
}

local function Create(class, properties, parent)
	local object = Instance.new(class)

	for property, value in pairs(properties or {}) do
		object[property] = value
	end

	object.Parent = parent
	return object
end

local function Tween(object, properties, duration)
	local tween = TweenService:Create(
		object,
		TweenInfo.new(duration or 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
		properties
	)
	tween:Play()
	return tween
end

local function Corner(parent, radius)
	return Create('UICorner', {
		CornerRadius = UDim.new(0, radius or 8)
	}, parent)
end

local function Stroke(parent, color, transparency)
	return Create('UIStroke', {
		Color = color or Theme.Border,
		Transparency = transparency or 0,
		Thickness = 1,
		-- Border mode stops the stroke from outlining the text on buttons and textboxes
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	}, parent)
end

local function Gradient(parent)
	return Create('UIGradient', {
		Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt)
	}, parent)
end

local function Label(parent, text, size, color, font)
	return Create('TextLabel', {
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = color or Theme.Text,
		TextSize = size or 13,
		Font = font or Enum.Font.GothamMedium,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		Size = UDim2.fromScale(1, 1)
	}, parent)
end

local function Loop(object, properties, duration, reverses, delayTime)
	local tween = TweenService:Create(
		object,
		TweenInfo.new(duration, reverses and Enum.EasingStyle.Sine or Enum.EasingStyle.Linear,
			Enum.EasingDirection.InOut, -1, reverses or false, delayTime or 0),
		properties
	)
	tween:Play()
	return tween
end

local function Dot(parent, size, position, color, transparency)
	local dot = Create('Frame', {
		Size = UDim2.fromOffset(size, size),
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = position,
		BackgroundColor3 = color,
		BackgroundTransparency = transparency,
		BorderSizePixel = 0
	}, parent)
	Corner(dot, size)
	return dot
end

-- A border with a light that travels around the edge
local function AnimatedBorder(parent, thickness)
	local stroke = Stroke(parent, Color3.new(1, 1, 1))
	stroke.Thickness = thickness or 1.5

	local gradient = Create('UIGradient', {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.Accent),
			ColorSequenceKeypoint.new(0.25, Theme.Border),
			ColorSequenceKeypoint.new(0.5, Theme.AccentAlt),
			ColorSequenceKeypoint.new(0.75, Theme.Border),
			ColorSequenceKeypoint.new(1, Theme.Accent)
		})
	}, stroke)

	Loop(gradient, { Rotation = 360 }, 6)
end

-- Dot grid, soft rings and floating particles drawn behind the window contents
local function Background(parent, width, height)
	local layer = Create('Frame', {
		Size = UDim2.fromScale(1, 1),
		BackgroundTransparency = 1,
		ClipsDescendants = true,
		ZIndex = 0
	}, parent)

	for x = 14, width - 14, 22 do
		for y = 62, height - 14, 22 do
			-- dots get brighter towards the bottom right
			local strength = (x / math.max(width, 1) + y / math.max(height, 1)) / 2
			Dot(layer, 2, UDim2.fromOffset(x, y), Theme.Accent, 0.95 - strength * 0.25)
		end
	end

	for index, radius in ipairs({ 70, 120, 170 }) do
		local ring = Dot(layer, radius, UDim2.new(1, -90, 1, -90), Theme.Accent, 1)
		local stroke = Stroke(ring, Theme.Accent, 0.88)
		Loop(stroke, { Transparency = 0.97 }, 2.2, true, index * 0.35)
	end

	local random = Random.new()

	for _ = 1, 14 do
		local x = random:NextNumber(0.04, 0.96)
		local particle = Dot(layer, random:NextInteger(2, 4), UDim2.fromScale(x, 1.05),
			Theme.AccentAlt, random:NextNumber(0.45, 0.75))

		Loop(particle, { Position = UDim2.fromScale(x + random:NextNumber(-0.08, 0.08), -0.05) },
			random:NextNumber(7, 14), false, random:NextNumber(0, 6))
	end
end

local function LoadingScreen(gui, name, duration)
	local card = Create('Frame', {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(300, 190),
		BackgroundColor3 = Theme.Background,
		BorderSizePixel = 0,
		ClipsDescendants = true
	}, gui)
	Corner(card, 16)
	AnimatedBorder(card, 2)

	local scale = Create('UIScale', { Scale = 0 }, card)
	TweenService:Create(scale, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
		{ Scale = 1 }):Play()

	-- Spinning orbit with a pulsing logo in the middle
	local orbit = Create('Frame', {
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0, 62),
		Size = UDim2.fromOffset(72, 72),
		BackgroundTransparency = 1
	}, card)

	for index = 0, 7 do
		local angle = math.rad(index * 45)
		Dot(orbit, 3 + index, UDim2.new(0.5, math.cos(angle) * 32, 0.5, math.sin(angle) * 32),
			Theme.Accent, 0.85 - index * 0.11)
	end

	Loop(orbit, { Rotation = 360 }, 1.4)

	local logo = Label(card, 'V', 28, Theme.Text, Enum.Font.GothamBlack)
	logo.AnchorPoint = Vector2.new(0.5, 0.5)
	logo.Position = UDim2.new(0.5, 0, 0, 62)
	logo.Size = UDim2.fromOffset(40, 40)
	logo.TextXAlignment = Enum.TextXAlignment.Center
	Loop(logo, { TextColor3 = Theme.AccentAlt }, 0.7, true)

	local heading = Label(card, name, 14, Theme.Text, Enum.Font.GothamBold)
	heading.Position = UDim2.fromOffset(20, 108)
	heading.Size = UDim2.new(1, -40, 0, 20)
	heading.TextXAlignment = Enum.TextXAlignment.Center

	local status = Label(card, '', 11, Theme.Muted, Enum.Font.Gotham)
	status.Position = UDim2.fromOffset(20, 130)
	status.Size = UDim2.new(1, -40, 0, 16)
	status.TextXAlignment = Enum.TextXAlignment.Center

	local track = Create('Frame', {
		Position = UDim2.fromOffset(30, 160),
		Size = UDim2.new(1, -60, 0, 5),
		BackgroundColor3 = Theme.Input,
		BorderSizePixel = 0
	}, card)
	Corner(track, 5)

	local fill = Create('Frame', {
		Size = UDim2.fromScale(0, 1),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0
	}, track)
	Corner(fill, 5)
	Gradient(fill)

	local steps = { 'Starting up...', 'Building interface...', 'Loading features...', 'Ready!' }

	for index, text in ipairs(steps) do
		status.Text = text
		Tween(fill, { Size = UDim2.fromScale(index / #steps, 1) }, duration / #steps)
		task.wait(duration / #steps)
	end

	task.wait(0.2)
	TweenService:Create(scale, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In),
		{ Scale = 0 }):Play()
	task.wait(0.27)
	card:Destroy()
end

local function Run(callback, ...)
	if callback then
		task.spawn(callback, ...)
	end
end

-- Removes every existing VantaUI, whether it is in CoreGui or PlayerGui
local function RemoveOld()
	local containers = {}

	pcall(function()
		table.insert(containers, game:GetService('CoreGui'))
	end)

	local player = Players.LocalPlayer
	local playerGui = player and player:FindFirstChildOfClass('PlayerGui')

	if playerGui then
		table.insert(containers, playerGui)
	end

	for _, container in ipairs(containers) do
		pcall(function()
			for _, child in ipairs(container:GetChildren()) do
				if child.Name == 'VantaUI' then
					-- Ask the old window to disconnect its events before it is removed
					local cleanup = child:FindFirstChild('Cleanup')

					if cleanup and cleanup:IsA('BindableFunction') then
						cleanup:Invoke()
					end

					child:Destroy()
				end
			end
		end)
	end
end

-- Gets rid of anything that was handed to window:Add
local function Cleanup(item)
	local kind = typeof(item)

	pcall(function()
		if kind == 'Instance' then
			item:Destroy()
		elseif kind == 'RBXScriptConnection' then
			item:Disconnect()
		elseif kind == 'function' then
			task.spawn(item)
		elseif kind == 'thread' then
			task.cancel(item)
		end
	end)
end

-- Settings are saved to the executor's workspace folder, one file per place ID
local SaveFolder = 'Vanta'
local CanSave = writefile ~= nil and readfile ~= nil and isfile ~= nil
	and makefolder ~= nil and isfolder ~= nil

local function SavePath()
	return SaveFolder .. '/' .. tostring(game.PlaceId) .. '.json'
end

local function LoadSettings()
	local data = {}

	if CanSave then
		pcall(function()
			if isfile(SavePath()) then
				local decoded = HttpService:JSONDecode(readfile(SavePath()))

				if type(decoded) == 'table' then
					data = decoded
				end
			end
		end)
	end

	return data
end

local function WriteSettings(data)
	if not CanSave then
		return
	end

	local ok, problem = pcall(function()
		if not isfolder(SaveFolder) then
			makefolder(SaveFolder)
		end

		writefile(SavePath(), HttpService:JSONEncode(data))
	end)

	if not ok then
		warn('Vanta: could not save settings: ' .. tostring(problem))
	end
end

local function IsPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch
end

local function GetGuiParent()
	-- CoreGui can only be written to from higher permission contexts
	local ok, coreGui = pcall(function()
		local service = game:GetService('CoreGui')
		local probe = Instance.new('Folder')
		probe.Parent = service
		probe:Destroy()
		return service
	end)

	if ok then
		return coreGui
	end

	warn('VantaUI: no access to CoreGui, using PlayerGui instead')
	return Players.LocalPlayer:WaitForChild('PlayerGui')
end

function Library:CreateWindow(options)
	options = options or {}

	local connections = {}

	local function Connect(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(connections, connection)
		return connection
	end

	-- Shared drag handling for the window and sliders (mouse and touch)
	local function Draggable(handle, onStart, onMove, onEnd)
		local active

		Connect(handle.InputBegan, function(input)
			if not active and IsPress(input) then
				active = input
				onStart(input)
			end
		end)

		Connect(UserInputService.InputChanged, function(input)
			if not active then
				return
			end

			local mouseMove = active.UserInputType == Enum.UserInputType.MouseButton1
				and input.UserInputType == Enum.UserInputType.MouseMovement

			if mouseMove or input == active then
				onMove(input)
			end
		end)

		Connect(UserInputService.InputEnded, function(input)
			if active and (input == active
				or input.UserInputType == Enum.UserInputType.MouseButton1) then
				active = nil

				if onEnd then
					onEnd()
				end
			end
		end)
	end

	local parent = GetGuiParent()
	RemoveOld()

	-- Loaded after RemoveOld so the old window has finished saving
	local saving = options.Save ~= false
	local settings = saving and LoadSettings() or {}
	local dirty = false
	local queued = false

	if saving and not CanSave then
		warn('Vanta: this executor has no file functions, settings will not be saved')
	end

	local function Flush()
		if saving and dirty then
			dirty = false
			WriteSettings(settings)
		end
	end

	local function Remember(key, value)
		if not saving or not key then
			return
		end

		settings[key] = value
		dirty = true

		-- Wait a moment so dragging a slider does not write the file constantly
		if not queued then
			queued = true

			task.delay(0.5, function()
				queued = false
				Flush()
			end)
		end
	end

	local gui = Create('ScreenGui', {
		Name = 'VantaUI',
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 100,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}, parent)

	local size = options.Size or UDim2.fromOffset(560, 390)
	local width, height = size.X.Offset, size.Y.Offset

	local main = Create('Frame', {
		AnchorPoint = Vector2.new(0.5, 0),
		Size = size,
		Position = UDim2.new(0.5, 0, 0.5, -height / 2),
		BackgroundColor3 = Theme.Background,
		BorderSizePixel = 0,
		ClipsDescendants = true,
		Active = true
	}, gui)

	Corner(main, 14)
	AnimatedBorder(main, 1.5)
	Background(main, width, height)
	main.Visible = false

	main.ZIndex = 2

	-- Soft glow: layers that follow the window, each wider and fainter than the last
	for _, layerInfo in ipairs({ { 3, 0.8 }, { 8, 0.9 }, { 15, 0.95 } }) do
		local glow = Create('Frame', {
			BackgroundTransparency = 1,
			ZIndex = 1,
			Visible = false
		}, gui)
		local glowCorner = Corner(glow, 14)
		local glowStroke = Stroke(glow, Theme.Accent, layerInfo[2])
		glowStroke.Thickness = layerInfo[1]
		Loop(glowStroke, { Transparency = math.min(layerInfo[2] + 0.06, 0.98) }, 2, true)

		local function Follow()
			local offset = main.AbsolutePosition - gui.AbsolutePosition
			local ratio = main.AbsoluteSize.X / math.max(width, 1)

			glow.Position = UDim2.fromOffset(offset.X, offset.Y)
			glow.Size = UDim2.fromOffset(main.AbsoluteSize.X, main.AbsoluteSize.Y)
			glow.Visible = main.Visible and main.AbsoluteSize.X > 1
			glowCorner.CornerRadius = UDim.new(0, 14 * math.min(ratio, 1))
		end

		for _, property in ipairs({ 'AbsolutePosition', 'AbsoluteSize', 'Visible' }) do
			Connect(main:GetPropertyChangedSignal(property), Follow)
		end
	end

	-- Shrinks the window on small screens and drives the open animation
	local scale = Create('UIScale', { Scale = 1 }, main)

	local function FitScale()
		local screen = gui.AbsoluteSize

		if screen.X <= 0 or width <= 0 or height <= 0 then
			return 1
		end

		return math.min(1, (screen.X - 20) / width, (screen.Y - 20) / height)
	end

	scale.Scale = FitScale()

	Connect(gui:GetPropertyChangedSignal('AbsoluteSize'), function()
		scale.Scale = FitScale()
	end)

	-- Top bar
	local topbar = Create('Frame', {
		Size = UDim2.new(1, 0, 0, 48),
		BackgroundTransparency = 1,
		Active = true
	}, main)

	local mark = Create('Frame', {
		Size = UDim2.fromOffset(4, 18),
		Position = UDim2.fromOffset(16, 15),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0
	}, topbar)
	Corner(mark, 4)
	Gradient(mark).Rotation = 90
	Loop(mark, { BackgroundTransparency = 0.45 }, 1.2, true)

	local title = Label(topbar, options.Title or 'Vanta', 15, Theme.Text, Enum.Font.GothamBold)
	title.Position = UDim2.fromOffset(30, 8)
	title.Size = UDim2.new(1, -190, 0, 18)

	local titleShine = Create('UIGradient', {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.Text),
			ColorSequenceKeypoint.new(0.5, Theme.AccentAlt),
			ColorSequenceKeypoint.new(1, Theme.Text)
		}),
		Offset = Vector2.new(-1, 0)
	}, title)
	Loop(titleShine, { Offset = Vector2.new(1, 0) }, 2.5, false, 1)

	local subtitle = Label(topbar, options.Subtitle or 'Vanta by ZER0', 10, Theme.Muted, Enum.Font.Gotham)
	subtitle.Position = UDim2.fromOffset(30, 26)
	subtitle.Size = UDim2.new(1, -190, 0, 14)

	local pill = Create('Frame', {
		Size = UDim2.fromOffset(66, 22),
		Position = UDim2.new(1, -146, 0, 13),
		BackgroundColor3 = Theme.Element,
		BorderSizePixel = 0
	}, topbar)
	Corner(pill, 22)
	Stroke(pill)

	local online = Dot(pill, 6, UDim2.new(0, 11, 0.5, 0), Color3.fromRGB(95, 230, 150), 0)
	Loop(online, { BackgroundTransparency = 0.65 }, 0.9, true)

	local fps = Label(pill, '-- FPS', 10, Theme.Muted, Enum.Font.GothamBold)
	fps.Position = UDim2.fromOffset(19, 0)
	fps.Size = UDim2.new(1, -21, 1, 0)

	local frames, elapsed = 0, 0

	Connect(RunService.RenderStepped, function(delta)
		frames = frames + 1
		elapsed = elapsed + delta

		if elapsed >= 0.5 then
			fps.Text = math.floor(frames / elapsed + 0.5) .. ' FPS'
			frames, elapsed = 0, 0
		end
	end)

	local divider = Create('Frame', {
		Size = UDim2.new(1, 0, 0, 1),
		Position = UDim2.fromOffset(0, 48),
		BackgroundColor3 = Color3.new(1, 1, 1),
		BorderSizePixel = 0
	}, main)

	local shimmer = Create('UIGradient', {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.Border),
			ColorSequenceKeypoint.new(0.5, Theme.AccentAlt),
			ColorSequenceKeypoint.new(1, Theme.Border)
		}),
		Offset = Vector2.new(-1, 0)
	}, divider)
	Loop(shimmer, { Offset = Vector2.new(1, 0) }, 2.8)

	local function WindowButton(text, offset, hoverColor)
		local button = Create('TextButton', {
			Size = UDim2.fromOffset(28, 28),
			Position = UDim2.new(1, offset, 0, 10),
			BackgroundColor3 = Theme.Element,
			Text = text,
			TextColor3 = Theme.Muted,
			TextSize = 18,
			Font = Enum.Font.GothamMedium,
			BorderSizePixel = 0,
			AutoButtonColor = false
		}, topbar)
		Corner(button, 8)

		Connect(button.MouseEnter, function()
			Tween(button, { BackgroundColor3 = hoverColor, TextColor3 = Theme.Text })
		end)

		Connect(button.MouseLeave, function()
			Tween(button, { BackgroundColor3 = Theme.Element, TextColor3 = Theme.Muted })
		end)

		return button
	end

	local minimize = WindowButton('−', -72, Theme.Hover)
	local close = WindowButton('×', -38, Color3.fromRGB(210, 70, 90))

	local dragStart, startPosition

	local saved = settings['window']

	if type(saved) == 'table' and tonumber(saved.x) and tonumber(saved.y) then
		local x, y = saved.x, saved.y
		local screen = gui.AbsoluteSize

		-- keep the title bar reachable if the screen is smaller than last time
		if screen.X > 0 then
			x = math.clamp(x, -screen.X / 2, screen.X / 2)
			y = math.clamp(y, -screen.Y / 2, screen.Y / 2 - 48)
		end

		main.Position = UDim2.new(0.5, x, 0.5, y)
	end

	Draggable(topbar, function(input)
		dragStart = input.Position
		startPosition = main.Position
	end, function(input)
		local delta = input.Position - dragStart

		main.Position = UDim2.new(
			startPosition.X.Scale,
			startPosition.X.Offset + delta.X,
			startPosition.Y.Scale,
			startPosition.Y.Offset + delta.Y
		)
	end, function()
		Remember('window', { x = main.Position.X.Offset, y = main.Position.Y.Offset })
	end)

	-- Sidebar
	local sidebar = Create('ScrollingFrame', {
		Size = UDim2.new(0, 140, 1, -105),
		Position = UDim2.fromOffset(0, 49),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y
	}, main)

	Create('UIListLayout', {
		Padding = UDim.new(0, 5),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, sidebar)

	Create('UIPadding', {
		PaddingTop = UDim.new(0, 12),
		PaddingBottom = UDim.new(0, 12),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10)
	}, sidebar)

	local sideDivider = Create('Frame', {
		Size = UDim2.new(0, 1, 1, -49),
		Position = UDim2.fromOffset(140, 49),
		BackgroundColor3 = Theme.Border,
		BorderSizePixel = 0
	}, main)

	-- Player card at the bottom of the sidebar
	local localPlayer = Players.LocalPlayer

	local profile = Create('Frame', {
		Size = UDim2.fromOffset(124, 44),
		Position = UDim2.new(0, 8, 1, -52),
		BackgroundColor3 = Theme.Element,
		BorderSizePixel = 0
	}, main)
	Corner(profile, 10)
	Stroke(profile)

	local avatar = Create('ImageLabel', {
		Size = UDim2.fromOffset(30, 30),
		Position = UDim2.fromOffset(7, 7),
		BackgroundColor3 = Theme.Input,
		BorderSizePixel = 0
	}, profile)
	Corner(avatar, 30)
	Stroke(avatar, Theme.Accent, 0.3)

	local displayName = Label(profile, localPlayer.DisplayName, 11, Theme.Text, Enum.Font.GothamBold)
	displayName.Position = UDim2.fromOffset(43, 7)
	displayName.Size = UDim2.new(1, -49, 0, 15)

	local userName = Label(profile, '@' .. localPlayer.Name, 10, Theme.Muted, Enum.Font.Gotham)
	userName.Position = UDim2.fromOffset(43, 22)
	userName.Size = UDim2.new(1, -49, 0, 14)

	task.spawn(function()
		local ok, image = pcall(function()
			return Players:GetUserThumbnailAsync(localPlayer.UserId,
				Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)

		if ok then
			avatar.Image = image
		end
	end)

	local content = Create('Frame', {
		Size = UDim2.new(1, -153, 1, -61),
		Position = UDim2.fromOffset(147, 55),
		BackgroundTransparency = 1
	}, main)

	local window = {}
	local currentTab
	local minimized = false

	local ready = false
	local hidden = false

	local dismissKeyPopup

	local function SetHidden(state)
		hidden = state

		-- the "press K" popup is no longer needed once the window is back
		if not hidden and dismissKeyPopup then
			dismissKeyPopup()
			dismissKeyPopup = nil
		end

		if not ready then
			return
		end

		main.Visible = not hidden

		if not hidden then
			scale.Scale = FitScale() * 0.85
			TweenService:Create(scale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
				{ Scale = FitScale() }):Play()
		end
	end

	Connect(minimize.MouseButton1Click, function()
		if not ready then
			return
		end

		minimized = not minimized

		local collapsed = UDim2.new(size.X.Scale, size.X.Offset, 0, 48)
		Tween(main, { Size = minimized and collapsed or size }, 0.25)

		minimize.Text = minimized and '+' or '−'
	end)

	local toggleKey = options.ToggleKey or Enum.KeyCode.K

	Connect(UserInputService.InputBegan, function(input, processed)
		if not processed and input.KeyCode == toggleKey then
			SetHidden(not hidden)
		end
	end)

	-- Elements made with control:Share() belong to one group, so they stay in sync
	local function JoinGroup(config, value, show)
		local group = config.Linked or { value = value, shows = {} }
		table.insert(group.shows, show)
		return group
	end

	local function Broadcast(group, source, value)
		group.value = value

		for _, show in ipairs(group.shows) do
			if show ~= source then
				show(value)
			end
		end
	end

	-- Adds control:Share(otherTab), which puts a linked copy of an element in another tab
	local function Shareable(control, method, config, group, key)
		function control:Share(otherTab)
			local copy = table.clone(config)
			copy.Linked = group
			copy.Flag = key

			if not key then
				copy.Save = false
			end

			return otherTab[method](otherTab, copy)
		end

		return control
	end

	local allTab -- shows a linked copy of everything from the other tabs
	local lastElement
	local tabCount = 0

	function window:CreateTab(name, icon)
		local tab = {}
		tabCount = tabCount + 1
		local tabIndex = tabCount

		-- line between this tab button and the one above it
		if tabIndex > 1 then
			Create('Frame', {
				Size = UDim2.new(1, -16, 0, 1),
				BackgroundColor3 = Theme.Border,
				BorderSizePixel = 0,
				LayoutOrder = tabIndex * 2 - 1
			}, sidebar)
		end

		local button = Create('TextButton', {
			Size = UDim2.new(1, 0, 0, 34),
			BackgroundColor3 = Theme.Element,
			BackgroundTransparency = 1,
			Text = '',
			BorderSizePixel = 0,
			AutoButtonColor = false,
			LayoutOrder = tabIndex * 2
		}, sidebar)
		Corner(button, 8)

		local indicator = Create('Frame', {
			Size = UDim2.fromOffset(3, 0),
			AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 0, 0.5, 0),
			BackgroundColor3 = Theme.Accent,
			BorderSizePixel = 0
		}, button)
		Corner(indicator, 3)

		local badge = Create('Frame', {
			Size = UDim2.fromOffset(22, 22),
			Position = UDim2.fromOffset(8, 6),
			BackgroundColor3 = Theme.Input,
			BorderSizePixel = 0,
			-- only shown when you pass an icon to CreateTab
			Visible = icon ~= nil
		}, button)
		Corner(badge, 7)

		local symbol = Label(badge, icon or '', 11, Theme.Text, Enum.Font.GothamBold)
		symbol.TextXAlignment = Enum.TextXAlignment.Center

		local caption = Label(button, name or 'Tab', 12, Theme.Muted)
		caption.Position = UDim2.fromOffset(icon and 38 or 12, 0)
		caption.Size = UDim2.new(1, icon and -44 or -18, 1, 0)

		local page = Create('ScrollingFrame', {
			Size = UDim2.fromScale(1, 1),
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = Theme.Accent,
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y,
			ScrollingDirection = Enum.ScrollingDirection.Y,
			Visible = false
		}, content)

		Create('UIListLayout', {
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder
		}, page)

		Create('UIPadding', {
			PaddingTop = UDim.new(0, 5),
			PaddingLeft = UDim.new(0, 5),
			PaddingRight = UDim.new(0, 9),
			PaddingBottom = UDim.new(0, 8)
		}, page)

		local this = {}

		function this.Deselect()
			page.Visible = false
			Tween(button, { BackgroundTransparency = 1 })
			Tween(caption, { TextColor3 = Theme.Muted })
			Tween(badge, { BackgroundColor3 = Theme.Input })
			Tween(indicator, { Size = UDim2.fromOffset(3, 0) })
		end

		local function Select()
			if currentTab == this then
				return
			end

			if currentTab then
				currentTab.Deselect()
			end

			currentTab = this
			page.Visible = true
			page.Position = UDim2.fromOffset(0, 18)
			Tween(page, { Position = UDim2.fromOffset(0, 0) }, 0.3)
			Tween(button, { BackgroundTransparency = 0 })
			Tween(caption, { TextColor3 = Theme.Text })
			Tween(badge, { BackgroundColor3 = Theme.Accent })
			Tween(indicator, { Size = UDim2.fromOffset(3, 18) })
		end

		Connect(button.MouseButton1Click, Select)

		if not currentTab then
			Select()
		end

		local order = 0

		local function CreateElement(elementHeight)
			order = order + 1

			local frame = Create('Frame', {
				Size = UDim2.new(1, 0, 0, elementHeight),
				BackgroundColor3 = Theme.Element,
				BackgroundTransparency = 0.12,
				BorderSizePixel = 0,
				ClipsDescendants = true,
				LayoutOrder = order
			}, page)
			Corner(frame, 9)
			local outline = Stroke(frame)
			lastElement = frame

			Connect(frame.MouseEnter, function()
				Tween(frame, { BackgroundColor3 = Theme.Hover })
				Tween(outline, { Color = Theme.Accent })
			end)

			Connect(frame.MouseLeave, function()
				Tween(frame, { BackgroundColor3 = Theme.Element })
				Tween(outline, { Color = Theme.Border })
			end)

			return frame
		end

		-- Small grey line under an element's name
		local function Description(parent, text, y, rightSpace)
			local description = Label(parent, text, 11, Theme.Muted, Enum.Font.Gotham)
			description.Position = UDim2.fromOffset(14, y)
			description.Size = UDim2.new(1, -14 - (rightSpace or 14), 0, 16)
			return description
		end

		-- Each element is saved as "Tab/Name" (or config.Flag if you give one)
		local function SaveKey(config, kind)
			if config.Save == false then
				return nil
			end

			return config.Flag or (tostring(name) .. '/' .. kind .. '/' .. tostring(config.Name or kind))
		end

		-- Deferred so the rest of your script finishes loading before the callback runs
		local function Restore(callback, value)
			if callback then
				task.defer(callback, value)
			end
		end

		function tab:CreateSection(text)
			order = order + 1

			local section = Label(page, string.upper(text or 'Section'), 10, Theme.Muted, Enum.Font.GothamBold)
			section.Size = UDim2.new(1, 0, 0, 20)
			section.LayoutOrder = order
			lastElement = section

			local line = Create('Frame', {
				BackgroundColor3 = Theme.Accent,
				BorderSizePixel = 0
			}, section)
			Gradient(line).Transparency = NumberSequence.new(0.3, 1)

			local function Fit()
				local start = section.TextBounds.X + 10
				line.Position = UDim2.new(0, start, 0.5, 0)
				line.Size = UDim2.new(1, -start, 0, 1)
			end

			Connect(section:GetPropertyChangedSignal('TextBounds'), Fit)
			Fit()
		end

		function tab:CreateToggle(config)
			config = config or {}

			local key = SaveKey(config, 'Toggle')
			local value = config.Default or false
			local restored = false

			if key and type(settings[key]) == 'boolean' then
				value = settings[key]
				restored = true
			end

			-- a shared copy takes the current value and must not run the callback again
			if config.Linked then
				value = config.Linked.value
				restored = false
			end

			local frame = CreateElement(config.Description and 58 or 44)

			local label = Label(frame, config.Name or 'Toggle', 13)
			label.Position = UDim2.fromOffset(14, 0)
			label.Size = UDim2.new(1, -70, 1, 0)

			if config.Description then
				label.Position = UDim2.fromOffset(14, 10)
				label.Size = UDim2.new(1, -70, 0, 18)
				Description(frame, config.Description, 31, 62)
			end

			-- The whole row is clickable, which is easier on touch screens
			local hitbox = Create('TextButton', {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = ''
			}, frame)

			local switch = Create('Frame', {
				Size = UDim2.fromOffset(38, 20),
				Position = UDim2.new(1, -50, 0.5, -10),
				BackgroundColor3 = value and Theme.Accent or Theme.Input,
				BorderSizePixel = 0
			}, frame)
			Corner(switch, 20)

			local knob = Create('Frame', {
				Size = UDim2.fromOffset(14, 14),
				Position = value and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0
			}, switch)
			Corner(knob, 20)

			local strip = Create('Frame', {
				Size = UDim2.new(0, 3, 1, -18),
				Position = UDim2.fromOffset(0, 9),
				BackgroundColor3 = Theme.AccentAlt,
				BackgroundTransparency = value and 0 or 1,
				BorderSizePixel = 0
			}, frame)
			Corner(strip, 3)

			local function Show(newValue)
				value = newValue and true or false
				Tween(strip, { BackgroundTransparency = value and 0 or 1 })

				Tween(switch, { BackgroundColor3 = value and Theme.Accent or Theme.Input })
				Tween(knob, { Position = value and UDim2.fromOffset(21, 3) or UDim2.fromOffset(3, 3) })

			end

			local group = JoinGroup(config, value, Show)

			local function Set(newValue)
				Show(newValue)
				Broadcast(group, Show, value)
				Remember(key, value)
				Run(config.Callback, value)
			end

			if restored then
				Restore(config.Callback, value)
			end

			Connect(hitbox.MouseButton1Click, function()
				Set(not value)
			end)

			local control = {}

			function control:Set(newValue)
				Set(newValue)
			end

			function control:Get()
				return value
			end

			return Shareable(control, 'CreateToggle', config, group, key)
		end

		function tab:CreateButton(config)
			config = config or {}

			local frame = CreateElement(config.Description and 56 or 40)

			local flash = Create('Frame', {
				Size = UDim2.fromScale(1, 1),
				BackgroundColor3 = Theme.Accent,
				BackgroundTransparency = 1,
				BorderSizePixel = 0
			}, frame)
			Corner(flash, 9)

			local click = Create('TextButton', {
				Size = UDim2.fromScale(1, 1),
				BackgroundTransparency = 1,
				Text = config.Name or 'Button',
				TextColor3 = Theme.Text,
				TextSize = 13,
				Font = Enum.Font.GothamMedium
			}, frame)

			if config.Description then
				click.Text = ''

				local label = Label(frame, config.Name or 'Button', 13)
				label.Position = UDim2.fromOffset(14, 9)
				label.Size = UDim2.new(1, -28, 0, 18)
				label.TextXAlignment = Enum.TextXAlignment.Center

				local description = Description(frame, config.Description, 30)
				description.TextXAlignment = Enum.TextXAlignment.Center
			end

			Connect(click.MouseButton1Click, function()
				flash.BackgroundTransparency = 0.65
				Tween(flash, { BackgroundTransparency = 1 }, 0.35)

				local ripple = Dot(frame, 10, UDim2.fromScale(0.5, 0.5), Theme.AccentAlt, 0.55)
				Tween(ripple, { Size = UDim2.fromOffset(420, 420), BackgroundTransparency = 1 }, 0.55)
				task.delay(0.6, ripple.Destroy, ripple)
				Run(config.Callback)
			end)

			return Shareable({}, 'CreateButton', config, nil, nil)
		end

		function tab:CreateTextbox(config)
			config = config or {}

			local key = SaveKey(config, 'Textbox')
			local restored = key ~= nil and type(settings[key]) == 'string'
			local extra = config.Description and 16 or 0
			local frame = CreateElement(68 + extra)

			local label = Label(frame, config.Name or 'Textbox', 12)
			label.Position = UDim2.fromOffset(14, 6)
			label.Size = UDim2.new(1, -28, 0, 20)

			if config.Description then
				Description(frame, config.Description, 26)
			end

			local input = Create('TextBox', {
				Size = UDim2.new(1, -24, 0, 28),
				Position = UDim2.fromOffset(12, 31 + extra),
				BackgroundColor3 = Theme.Secondary,
				Text = restored and settings[key] or config.Default or '',
				PlaceholderText = config.Placeholder or 'Enter text...',
				TextColor3 = Theme.Text,
				PlaceholderColor3 = Theme.Muted,
				TextSize = 12,
				Font = Enum.Font.Gotham,
				TextXAlignment = Enum.TextXAlignment.Left,
				ClearTextOnFocus = false,
				ClipsDescendants = true,
				BorderSizePixel = 0
			}, frame)
			Corner(input, 7)

			if config.Linked then
				input.Text = config.Linked.value
				restored = false
			end

			local function Show(text)
				input.Text = text
			end

			local group = JoinGroup(config, input.Text, Show)
			local outline = Stroke(input)

			Create('UIPadding', {
				PaddingLeft = UDim.new(0, 9),
				PaddingRight = UDim.new(0, 9)
			}, input)

			Connect(input.Focused, function()
				Tween(outline, { Color = Theme.Accent })
			end)

			Connect(input.FocusLost, function()
				Tween(outline, { Color = Theme.Border })
				Broadcast(group, Show, input.Text)
				Remember(key, input.Text)
				Run(config.Callback, input.Text)
			end)

			if restored then
				Restore(config.Callback, input.Text)
			end

			local control = {}

			function control:Get()
				return input.Text
			end

			function control:Set(value)
				input.Text = tostring(value)
				Broadcast(group, Show, input.Text)
				Remember(key, input.Text)
			end

			return Shareable(control, 'CreateTextbox', config, group, key)
		end

		function tab:CreateSlider(config)
			config = config or {}

			local minimum = config.Min or 0
			local maximum = config.Max or 100
			local range = math.max(maximum - minimum, 0.0001)
			local value = math.clamp(config.Default or minimum, minimum, maximum)
			local key = SaveKey(config, 'Slider')
			local restored = false

			if key and type(settings[key]) == 'number' then
				value = math.clamp(settings[key], minimum, maximum)
				restored = true
			end

			if config.Linked then
				value = config.Linked.value
				restored = false
			end

			local extra = config.Description and 16 or 0
			local frame = CreateElement(62 + extra)

			local label = Label(frame, config.Name or 'Slider', 12)
			label.Position = UDim2.fromOffset(14, 8)
			label.Size = UDim2.new(1, -90, 0, 20)

			if config.Description then
				Description(frame, config.Description, 29, 76)
			end

			local number = Create('TextBox', {
				Size = UDim2.fromOffset(56, 22),
				Position = UDim2.new(1, -68, 0, 7),
				BackgroundColor3 = Theme.Secondary,
				Text = tostring(value),
				TextColor3 = Theme.Accent,
				TextSize = 12,
				Font = Enum.Font.GothamBold,
				ClearTextOnFocus = false,
				BorderSizePixel = 0
			}, frame)
			Corner(number, 6)
			Stroke(number)

			-- Invisible hitbox that is much taller than the visible bar
			local hitbox = Create('TextButton', {
				Size = UDim2.new(1, -28, 0, 22),
				Position = UDim2.fromOffset(14, 34 + extra),
				BackgroundTransparency = 1,
				Text = ''
			}, frame)

			local bar = Create('Frame', {
				Size = UDim2.new(1, 0, 0, 6),
				Position = UDim2.new(0, 0, 0.5, -3),
				BackgroundColor3 = Theme.Input,
				BorderSizePixel = 0
			}, hitbox)
			Corner(bar, 8)

			local fill = Create('Frame', {
				Size = UDim2.fromScale((value - minimum) / range, 1),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0
			}, bar)
			Corner(fill, 8)
			Gradient(fill)

			local knob = Create('Frame', {
				Size = UDim2.fromOffset(12, 12),
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.fromScale((value - minimum) / range, 0.5),
				BackgroundColor3 = Color3.new(1, 1, 1),
				BorderSizePixel = 0,
				ZIndex = 2
			}, bar)
			Corner(knob, 12)
			Stroke(knob, Theme.Accent).Thickness = 2

			local function Show(newValue)
				value = newValue

				local percent = (value - minimum) / range
				fill.Size = UDim2.fromScale(percent, 1)
				knob.Position = UDim2.fromScale(percent, 0.5)
				number.Text = tostring(value)
			end

			local group = JoinGroup(config, value, Show)

			local function Set(newValue, onlyIfChanged)
				newValue = tonumber(newValue)

				if not newValue then
					number.Text = tostring(value)
					return
				end

				newValue = math.clamp(newValue, minimum, maximum)
				newValue = math.floor(newValue * 100 + 0.5) / 100

				local changed = newValue ~= value
				Show(newValue)

				if changed then
					Broadcast(group, Show, value)
					Remember(key, value)
				end

				if changed or not onlyIfChanged then
					Run(config.Callback, value)
				end
			end

			if restored then
				Restore(config.Callback, value)
			end

			local function Update(input)
				local percent = math.clamp(
					(input.Position.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1),
					0,
					1
				)

				Set(minimum + (maximum - minimum) * percent, true)
			end

			Draggable(hitbox, function(input)
				page.ScrollingEnabled = false
				Tween(knob, { Size = UDim2.fromOffset(18, 18) })
				Update(input)
			end, Update, function()
				page.ScrollingEnabled = true
				Tween(knob, { Size = UDim2.fromOffset(12, 12) })
			end)

			Connect(number.FocusLost, function()
				Set(number.Text)
			end)

			local control = {}

			function control:Get()
				return value
			end

			function control:Set(newValue)
				Set(newValue)
			end

			return Shareable(control, 'CreateSlider', config, group, key)
		end

		function tab:CreateDropdown(config)
			config = config or {}

			local values = config.Options or {}
			local selected = config.Default or values[1] or 'Select'
			local listHeight = math.min(#values, 5) * 30
			local open = false
			local key = SaveKey(config, 'Dropdown')
			local restored = false

			-- only restore a choice that is still one of the options
			if key and settings[key] ~= nil and table.find(values, settings[key]) then
				selected = settings[key]
				restored = true
			end

			if config.Linked then
				selected = config.Linked.value
				restored = false
			end

			local headerHeight = config.Description and 58 or 44
			local frame = CreateElement(headerHeight)

			local header = Create('TextButton', {
				Size = UDim2.new(1, 0, 0, headerHeight),
				BackgroundTransparency = 1,
				Text = ''
			}, frame)

			local label = Label(header, config.Name or 'Dropdown', 13)
			label.Position = UDim2.fromOffset(14, 0)
			label.Size = UDim2.new(0.5, -14, 1, 0)

			local current = Label(header, tostring(selected), 12, Theme.Accent)
			current.Position = UDim2.fromScale(0.5, 0)
			current.Size = UDim2.new(0.5, -34, 1, 0)
			current.TextXAlignment = Enum.TextXAlignment.Right

			local arrow = Label(header, '▼', 9, Theme.Muted)
			arrow.Position = UDim2.new(1, -28, 0, 0)
			arrow.Size = UDim2.new(0, 16, 1, 0)
			arrow.TextXAlignment = Enum.TextXAlignment.Center

			if config.Description then
				label.Position = UDim2.fromOffset(14, 10)
				label.Size = UDim2.new(0.5, -14, 0, 18)
				current.Position = UDim2.new(0.5, 0, 0, 10)
				current.Size = UDim2.new(0.5, -34, 0, 18)
				arrow.Position = UDim2.new(1, -28, 0, 10)
				arrow.Size = UDim2.fromOffset(16, 18)
				Description(header, config.Description, 31)
			end

			local list = Create('ScrollingFrame', {
				Size = UDim2.new(1, -16, 0, listHeight),
				Position = UDim2.fromOffset(8, headerHeight),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 2,
				ScrollBarImageColor3 = Theme.Accent,
				CanvasSize = UDim2.fromOffset(0, #values * 30)
			}, frame)

			Create('UIListLayout', {
				SortOrder = Enum.SortOrder.LayoutOrder
			}, list)

			local function SetOpen(state)
				open = state
				local target = open and (headerHeight + listHeight + 8) or headerHeight

				Tween(frame, { Size = UDim2.new(1, 0, 0, target) })
				Tween(arrow, { Rotation = open and 180 or 0 })
			end

			local items = {}

			local function Show(option)
				selected = option
				current.Text = tostring(option)

				for itemOption, item in pairs(items) do
					item.TextColor3 = itemOption == option and Theme.Accent or Theme.Text
				end
			end

			local group = JoinGroup(config, selected, Show)

			local function Choose(option)
				Show(option)
				Broadcast(group, Show, option)

				local kind = type(option)

				if kind == 'string' or kind == 'number' or kind == 'boolean' then
					Remember(key, option)
				end

				Run(config.Callback, option)
			end

			if restored then
				Restore(config.Callback, selected)
			end

			for index, option in ipairs(values) do
				local item = Create('TextButton', {
					Size = UDim2.new(1, -6, 0, 30),
					BackgroundColor3 = Theme.Input,
					BackgroundTransparency = 1,
					Text = tostring(option),
					TextColor3 = option == selected and Theme.Accent or Theme.Text,
					TextSize = 12,
					Font = Enum.Font.Gotham,
					BorderSizePixel = 0,
					AutoButtonColor = false,
					LayoutOrder = index
				}, list)
				Corner(item, 6)
				items[option] = item

				Connect(item.MouseEnter, function()
					Tween(item, { BackgroundTransparency = 0 }, 0.1)
				end)

				Connect(item.MouseLeave, function()
					Tween(item, { BackgroundTransparency = 1 }, 0.1)
				end)

				Connect(item.MouseButton1Click, function()
					SetOpen(false)
					Choose(option)
				end)
			end

			Connect(header.MouseButton1Click, function()
				SetOpen(not open)
			end)

			local control = {}

			function control:Get()
				return selected
			end

			function control:Set(value)
				if table.find(values, value) then
					Choose(value)
				end
			end

			return Shareable(control, 'CreateDropdown', config, group, key)
		end

		-- every element made here also gets a linked copy in the All tab
		if allTab then
			local added = 0

			for _, method in ipairs({ 'CreateToggle', 'CreateButton', 'CreateTextbox',
				'CreateSlider', 'CreateDropdown' }) do
				local original = tab[method]

				tab[method] = function(self, config)
					config = config or {}
					local control = original(self, config)

					-- copies made with :Share() are skipped, as is anything with All = false
					if not config.Linked and config.All ~= false then
						if added == 0 then
							allTab:CreateSection(name)
							lastElement.LayoutOrder = tabIndex * 1000
						end

						added = added + 1
						control:Share(allTab)
						lastElement.LayoutOrder = tabIndex * 1000 + added
					end

					return control
				end
			end
		end

		return tab
	end

	if options.AllTab ~= false then
		allTab = window:CreateTab('All')
	end

	local destroyed = false

	local toasts = Create('Frame', {
		AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -14, 1, -14),
		Size = UDim2.new(0, 260, 1, -28),
		BackgroundTransparency = 1,
		ZIndex = 3
	}, gui)

	Create('UIListLayout', {
		Padding = UDim.new(0, 8),
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
		SortOrder = Enum.SortOrder.LayoutOrder
	}, toasts)

	local toastOrder = 0

	-- window:Notify({ Title = 'Hi', Text = 'Message', Duration = 4, Button = 'OK' })
	-- Returns a function that closes the popup early
	function window:Notify(config)
		config = config or {}

		if not toasts.Parent then
			return
		end

		local duration = config.Duration or 4
		toastOrder = toastOrder + 1

		local holder = Create('Frame', {
			Size = UDim2.new(1, 0, 0, 58),
			BackgroundTransparency = 1,
			ClipsDescendants = true,
			LayoutOrder = toastOrder
		}, toasts)

		local toast = Create('Frame', {
			Size = UDim2.new(1, -4, 1, -4),
			Position = UDim2.new(1, 10, 0, 2),
			BackgroundColor3 = Theme.Secondary,
			BorderSizePixel = 0
		}, holder)
		Corner(toast, 10)
		Stroke(toast, Theme.Accent, 0.4)

		local heading = Label(toast, config.Title or 'Vanta', 12, Theme.Text, Enum.Font.GothamBold)
		heading.Position = UDim2.fromOffset(12, 8)
		heading.Size = UDim2.new(1, -24, 0, 16)

		local body = Label(toast, config.Text or '', 11, Theme.Muted, Enum.Font.Gotham)
		body.Position = UDim2.fromOffset(12, 26)
		body.Size = UDim2.new(1, -24, 0, 16)

		local closing = false

		local function Dismiss()
			if closing or not holder.Parent then
				return
			end

			closing = true
			Tween(toast, { Position = UDim2.new(1, 10, 0, 2) }, 0.3)
			task.delay(0.32, holder.Destroy, holder)
		end

		if config.Button then
			heading.Size = UDim2.new(1, -72, 0, 16)
			body.Size = UDim2.new(1, -72, 0, 16)

			local ok = Create('TextButton', {
				Size = UDim2.fromOffset(42, 26),
				Position = UDim2.new(1, -52, 0.5, -15),
				BackgroundColor3 = Color3.new(1, 1, 1),
				Text = '',
				BorderSizePixel = 0,
				AutoButtonColor = false
			}, toast)
			Corner(ok, 8)
			Gradient(ok)

			-- separate label so the gradient does not tint the text
			local okText = Label(ok, config.Button, 12, Color3.new(1, 1, 1), Enum.Font.GothamBold)
			okText.TextXAlignment = Enum.TextXAlignment.Center

			ok.MouseButton1Click:Connect(Dismiss)
		end

		local timer = Create('Frame', {
			Size = UDim2.new(1, -24, 0, 2),
			Position = UDim2.new(0, 12, 1, -7),
			BackgroundColor3 = Theme.Accent,
			BorderSizePixel = 0
		}, toast)

		Tween(toast, { Position = UDim2.fromOffset(2, 2) }, 0.35)
		TweenService:Create(timer, TweenInfo.new(duration, Enum.EasingStyle.Linear),
			{ Size = UDim2.fromOffset(0, 2) }):Play()

		task.delay(duration, Dismiss)

		return Dismiss
	end

	-- Loading screen, then the window unfolds: first sideways, then downwards
	task.spawn(function()
		if options.Loading ~= false then
			LoadingScreen(gui, options.Title or 'Vanta', math.max(options.LoadingTime or 2, 0.4))
		end

		if destroyed then
			return
		end

		main.Size = UDim2.new(0, 0, 0, 4)
		main.Visible = not hidden
		Tween(main, { Size = UDim2.new(size.X.Scale, size.X.Offset, 0, 4) }, 0.3)
		task.wait(0.3)
		Tween(main, { Size = size }, 0.45)
		task.wait(0.45)

		if destroyed then
			return
		end

		ready = true
		SetHidden(hidden)
		window:Notify({
			Title = 'Vanta',
			Text = "Loaded! Press '" .. toggleKey.Name .. "' to hide or show",
			Button = 'OK'
		})
	end)

	-- Use this for your own events so they disconnect along with the window
	function window:Connect(signal, callback)
		return Connect(signal, callback)
	end

	local tracked = {}

	-- Anything added here is removed with the window, including by a newer window.
	-- Accepts instances, connections, functions and task threads.
	function window:Add(item)
		if destroyed then
			Cleanup(item)
		else
			table.insert(tracked, item)
		end

		return item
	end

	function window:Destroy()
		if destroyed then
			return
		end

		destroyed = true
		Flush()

		for _, connection in ipairs(connections) do
			connection:Disconnect()
		end

		table.clear(connections)

		-- Newest first, so things are undone in reverse order
		for index = #tracked, 1, -1 do
			Cleanup(tracked[index])
		end

		table.clear(tracked)
		gui:Destroy()
	end

	Connect(close.MouseButton1Click, function()
		SetHidden(true)

		if dismissKeyPopup then
			dismissKeyPopup()
		end

		dismissKeyPopup = window:Notify({
			Title = 'Vanta',
			Text = "Press '" .. toggleKey.Name .. "' to open",
			Duration = 8,
			Button = 'OK'
		})
	end)

	-- Lets a newer copy of the script shut this window down
	local cleanup = Create('BindableFunction', { Name = 'Cleanup' })

	cleanup.OnInvoke = function()
		window:Destroy()
	end

	cleanup.Parent = gui

	-- Also clean up if something else destroys the window
	Connect(gui.Destroying, function()
		window:Destroy()
	end)

	return window
end

return Library
