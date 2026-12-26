local Library = {}

local TweenService = game:GetService('TweenService')
local UserInputService = game:GetService('UserInputService')
local Players = game:GetService('Players')
local RunService = game:GetService('RunService')
local HttpService = game:GetService('HttpService')

local Theme = {
	Background = Color3.fromRGB(15, 15, 21),
	Secondary = Color3.fromRGB(20, 20, 28),
	Element = Color3.fromRGB(25, 25, 35),
	Hover = Color3.fromRGB(32, 32, 45),
	Input = Color3.fromRGB(42, 42, 57),
	Accent = Color3.fromRGB(139, 108, 255),
	AccentAlt = Color3.fromRGB(196, 112, 255),
	Text = Color3.fromRGB(240, 240, 247),
	Muted = Color3.fromRGB(166, 166, 188),
	Border = Color3.fromRGB(44, 44, 60)
}

-- options.Theme = one of these names, or a table that overrides any Theme colour.
-- Users can also pick one in Vanta Settings (click the profile picture).
local PresetOrder = { 'Violet', 'Ocean', 'Ember', 'Rose', 'Mint', 'Crimson', 'Gold', 'Sunset', 'Mono', 'Midnight', 'Grill' }
local Presets = {}
Presets.Violet = {
	Accent = Color3.fromRGB(139, 108, 255),
	AccentAlt = Color3.fromRGB(196, 112, 255),
	Background = Color3.fromRGB(15, 15, 21),
	Secondary = Color3.fromRGB(20, 20, 28),
	Element = Color3.fromRGB(25, 25, 35),
	Hover = Color3.fromRGB(32, 32, 45),
	Input = Color3.fromRGB(42, 42, 57),
	Border = Color3.fromRGB(44, 44, 60),
	Muted = Color3.fromRGB(166, 166, 188),
	Text = Color3.fromRGB(240, 240, 247)
}
Presets.Ocean = {
	Accent = Color3.fromRGB(58, 142, 255),
	AccentAlt = Color3.fromRGB(70, 214, 232),
	Background = Color3.fromRGB(11, 16, 24),
	Secondary = Color3.fromRGB(15, 22, 33),
	Element = Color3.fromRGB(20, 29, 43),
	Hover = Color3.fromRGB(27, 39, 57),
	Input = Color3.fromRGB(37, 52, 74),
	Border = Color3.fromRGB(38, 54, 77),
	Muted = Color3.fromRGB(155, 174, 198),
	Text = Color3.fromRGB(240, 240, 247)
}
Presets.Ember = {
	Accent = Color3.fromRGB(255, 122, 66),
	AccentAlt = Color3.fromRGB(255, 184, 76),
	Background = Color3.fromRGB(20, 15, 13),
	Secondary = Color3.fromRGB(28, 20, 17),
	Element = Color3.fromRGB(36, 26, 22),
	Hover = Color3.fromRGB(48, 34, 28),
	Input = Color3.fromRGB(63, 45, 36),
	Border = Color3.fromRGB(66, 47, 38),
	Muted = Color3.fromRGB(196, 171, 158),
	Text = Color3.fromRGB(240, 240, 247)
}
Presets.Rose = {
	Accent = Color3.fromRGB(240, 82, 140),
	AccentAlt = Color3.fromRGB(255, 134, 170),
	Background = Color3.fromRGB(21, 14, 19),
	Secondary = Color3.fromRGB(29, 19, 26),
	Element = Color3.fromRGB(37, 24, 33),
	Hover = Color3.fromRGB(49, 31, 44),
	Input = Color3.fromRGB(64, 41, 57),
	Border = Color3.fromRGB(67, 43, 60),
	Muted = Color3.fromRGB(196, 161, 183),
	Text = Color3.fromRGB(240, 240, 247)
}
Presets.Mint = {
	Accent = Color3.fromRGB(46, 190, 136),
	AccentAlt = Color3.fromRGB(110, 226, 170),
	Background = Color3.fromRGB(11, 18, 17),
	Secondary = Color3.fromRGB(15, 25, 23),
	Element = Color3.fromRGB(20, 33, 30),
	Hover = Color3.fromRGB(27, 44, 40),
	Input = Color3.fromRGB(36, 58, 52),
	Border = Color3.fromRGB(38, 61, 55),
	Muted = Color3.fromRGB(152, 185, 175),
	Text = Color3.fromRGB(240, 240, 247)
}
Presets.Crimson = {
	Accent = Color3.fromRGB(224, 52, 72),
	AccentAlt = Color3.fromRGB(255, 100, 90),
	Background = Color3.fromRGB(17, 11, 13),
	Secondary = Color3.fromRGB(25, 15, 18),
	Element = Color3.fromRGB(33, 20, 23),
	Hover = Color3.fromRGB(45, 26, 30),
	Input = Color3.fromRGB(60, 34, 40),
	Border = Color3.fromRGB(63, 36, 42),
	Muted = Color3.fromRGB(190, 155, 160),
	Text = Color3.fromRGB(240, 240, 247)
}
Presets.Gold = {
	Accent = Color3.fromRGB(214, 162, 40),
	AccentAlt = Color3.fromRGB(245, 208, 92),
	Background = Color3.fromRGB(17, 16, 12),
	Secondary = Color3.fromRGB(24, 22, 16),
	Element = Color3.fromRGB(32, 29, 21),
	Hover = Color3.fromRGB(43, 39, 28),
	Input = Color3.fromRGB(57, 52, 37),
	Border = Color3.fromRGB(60, 54, 39),
	Muted = Color3.fromRGB(188, 180, 156),
	Text = Color3.fromRGB(240, 240, 247)
}
Presets.Sunset = {
	Accent = Color3.fromRGB(255, 94, 124),
	AccentAlt = Color3.fromRGB(255, 166, 82),
	Background = Color3.fromRGB(22, 14, 28),
	Secondary = Color3.fromRGB(30, 19, 38),
	Element = Color3.fromRGB(39, 25, 49),
	Hover = Color3.fromRGB(51, 33, 63),
	Input = Color3.fromRGB(66, 43, 80),
	Border = Color3.fromRGB(70, 46, 84),
	Muted = Color3.fromRGB(194, 166, 202),
	Text = Color3.fromRGB(240, 240, 247)
}
Presets.Mono = {
	Accent = Color3.fromRGB(130, 140, 162),
	AccentAlt = Color3.fromRGB(188, 196, 214),
	Background = Color3.fromRGB(14, 14, 15),
	Secondary = Color3.fromRGB(20, 20, 22),
	Element = Color3.fromRGB(27, 27, 30),
	Hover = Color3.fromRGB(36, 36, 40),
	Input = Color3.fromRGB(48, 48, 53),
	Border = Color3.fromRGB(51, 51, 57),
	Muted = Color3.fromRGB(170, 170, 178),
	Text = Color3.fromRGB(240, 240, 247)
}
Presets.Midnight = {
	Accent = Color3.fromRGB(86, 120, 255),
	AccentAlt = Color3.fromRGB(160, 90, 255),
	Background = Color3.fromRGB(2, 2, 4),
	Secondary = Color3.fromRGB(8, 8, 12),
	Element = Color3.fromRGB(13, 13, 19),
	Hover = Color3.fromRGB(21, 21, 31),
	Input = Color3.fromRGB(31, 31, 45),
	Border = Color3.fromRGB(33, 33, 48),
	Muted = Color3.fromRGB(150, 152, 178),
	Text = Color3.fromRGB(240, 240, 247)
}

Presets.Grill = {
	Accent = Color3.fromRGB(255, 176, 46),
	AccentAlt = Color3.fromRGB(232, 72, 52),
	Background = Color3.fromRGB(23, 19, 18),
	Secondary = Color3.fromRGB(31, 25, 23),
	Element = Color3.fromRGB(42, 34, 31),
	Hover = Color3.fromRGB(54, 43, 38),
	Input = Color3.fromRGB(70, 56, 49),
	Border = Color3.fromRGB(82, 65, 55),
	Muted = Color3.fromRGB(190, 172, 160),
	Text = Color3.fromRGB(255, 244, 228)
}

local White = Color3.new(1, 1, 1)

local function Create(class, properties, parent)
	local object = Instance.new(class)
	for property, value in pairs(properties or {}) do
		object[property] = value
	end
	object.Parent = parent
	return object
end

local function Tween(object, properties, duration, style)
	local tween = TweenService:Create(object,
		TweenInfo.new(duration or 0.18, style or Enum.EasingStyle.Quart, Enum.EasingDirection.Out), properties)
	tween:Play()
	return tween
end

local function Corner(parent, radius)
	return Create('UICorner', { CornerRadius = UDim.new(0, radius or 8) }, parent)
end

local function Stroke(parent, color, transparency)
	return Create('UIStroke', {
		Color = color or Theme.Border,
		Transparency = transparency or 0,
		Thickness = 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	}, parent)
end

local function Gradient(parent)
	return Create('UIGradient', { Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt) }, parent)
end

local function Box(parent, size, position, color, radius)
	local box = Create('Frame', {
		Size = size,
		Position = position or UDim2.new(),
		BackgroundColor3 = color or Theme.Element,
		BackgroundTransparency = color == false and 1 or 0,
		BorderSizePixel = 0
	}, parent)
	if radius then
		Corner(box, radius)
	end
	return box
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

local function Button(parent, size, position)
	return Create('TextButton', {
		Size = size or UDim2.fromScale(1, 1),
		Position = position or UDim2.new(),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		AutoButtonColor = false,
		Text = ''
	}, parent)
end

local function Input(parent, size, position, text)
	local input = Create('TextBox', {
		Size = size,
		Position = position,
		BackgroundColor3 = Theme.Secondary,
		BorderSizePixel = 0,
		Text = text or '',
		TextColor3 = Theme.Text,
		PlaceholderColor3 = Theme.Muted,
		TextSize = 12,
		Font = Enum.Font.Gotham,
		ClearTextOnFocus = false,
		ClipsDescendants = true
	}, parent)
	Corner(input, 7)
	local outline = Stroke(input)
	input.Focused:Connect(function()
		Tween(outline, { Color = Theme.Accent })
	end)
	input.FocusLost:Connect(function()
		Tween(outline, { Color = Theme.Border })
	end)
	return input
end

local function Run(callback, ...)
	if callback then
		task.spawn(callback, ...)
	end
end

local function IsPress(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch
end

local function ToHex(color)
	return string.format('#%02X%02X%02X', math.floor(color.R * 255 + 0.5),
		math.floor(color.G * 255 + 0.5), math.floor(color.B * 255 + 0.5))
end

local function FromHex(text)
	local r, g, b = tostring(text):match('^#?(%x%x)(%x%x)(%x%x)$')
	if r then
		return Color3.fromRGB(tonumber(r, 16), tonumber(g, 16), tonumber(b, 16))
	end
end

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

local function GetGuiParent()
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
	return Players.LocalPlayer:WaitForChild('PlayerGui')
end

local function ScreenFit(gui, width, height)
	local screen = gui.AbsoluteSize
	if screen.X <= 0 then
		return 1
	end
	return math.clamp(math.min((screen.X - 20) / width, (screen.Y - 20) / height), 0.3, 1)
end

local function PlayIntro(gui, options)
	local duration = math.max(options.LoadingTime or 2.4, 1)
	local name = options.Title or 'Vanta'

	local shade = Box(gui, UDim2.fromScale(1, 1), nil, Color3.new(0, 0, 0))
	shade.BackgroundTransparency = 1
	shade.ZIndex = 10
	Tween(shade, { BackgroundTransparency = 0.35 }, 0.4)

	local card = Create('CanvasGroup', {
		Size = UDim2.fromOffset(360, 280),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ZIndex = 11
	}, gui)
	local fit = ScreenFit(gui, 360, 280)
	local scale = Create('UIScale', { Scale = fit }, card)

	local function Centered(object, y)
		object.AnchorPoint = Vector2.new(0.5, 0.5)
		object.Position = UDim2.new(0.5, 0, 0, y)
		return object
	end

	-- comet ring orbiting the logo
	local ring = Centered(Box(card, UDim2.fromOffset(0, 0), nil, false, 100), 100)
	local ringStroke = Stroke(ring, White)
	ringStroke.Thickness = 2.5
	local comet = Gradient(ringStroke)
	comet.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0),
		NumberSequenceKeypoint.new(0.55, 1),
		NumberSequenceKeypoint.new(1, 1)
	})
	TweenService:Create(comet, TweenInfo.new(1.1, Enum.EasingStyle.Linear,
		Enum.EasingDirection.InOut, -1), { Rotation = 360 }):Play()

	-- shockwave when the logo lands
	local wave = Centered(Box(card, UDim2.fromOffset(60, 60), nil, false, 100), 100)
	local waveStroke = Stroke(wave, Theme.Accent, 1)
	waveStroke.Thickness = 2

	local mark = Centered(Box(card, UDim2.fromOffset(0, 0), nil, White, 18), 100)
	mark.Rotation = -180
	Gradient(mark).Rotation = 45
	local letter = Centered(Label(card, string.upper(string.sub(name, 1, 1)), 30, White, Enum.Font.GothamBlack), 100)
	letter.Size = UDim2.fromOffset(60, 60)
	letter.TextXAlignment = Enum.TextXAlignment.Center
	letter.TextTransparency = 1

	Tween(ring, { Size = UDim2.fromOffset(108, 108) }, 0.6, Enum.EasingStyle.Back)
	Tween(mark, { Size = UDim2.fromOffset(66, 66), Rotation = 0 }, 0.7, Enum.EasingStyle.Back)

	local title = Centered(Label(card, name, 24, Theme.Text, Enum.Font.GothamBlack), 190)
	title.Size = UDim2.fromOffset(320, 30)
	title.TextXAlignment = Enum.TextXAlignment.Center
	title.MaxVisibleGraphemes = 0

	local subtitle = Centered(Label(card, options.Subtitle or 'Vanta by ZER0', 12, Theme.Muted, Enum.Font.Gotham), 216)
	subtitle.Size = UDim2.fromOffset(320, 18)
	subtitle.TextXAlignment = Enum.TextXAlignment.Center
	subtitle.TextTransparency = 1

	local track = Centered(Box(card, UDim2.fromOffset(200, 3), nil, Theme.Input, 3), 246)
	local fill = Box(track, UDim2.fromScale(0, 1), nil, White, 3)
	Gradient(fill)
	Tween(fill, { Size = UDim2.fromScale(1, 1) }, duration, Enum.EasingStyle.Sine)

	local percent = Centered(Label(card, '0%', 10, Theme.Muted, Enum.Font.GothamBold), 264)
	percent.Size = UDim2.fromOffset(200, 14)
	percent.TextXAlignment = Enum.TextXAlignment.Center

	local extras = options.Effects ~= false

	-- sparks live outside the card so they are not cut off at its edges
	local stage = Box(gui, UDim2.new(), UDim2.new(0.5, 0, 0.5, -40 * fit), false)
	stage.ZIndex = 12
	Create('UIScale', { Scale = fit }, stage)

	local function Spark(diameter, color)
		local spark = Box(stage, UDim2.fromOffset(diameter, diameter), nil, color, diameter)
		spark.AnchorPoint = Vector2.new(0.5, 0.5)
		return spark
	end

	local function At(angle, radius)
		return UDim2.fromOffset(math.cos(angle) * radius, math.sin(angle) * radius)
	end

	local function Explode(amount, reach, time)
		for index = 1, amount do
			local angle = index / amount * math.pi * 2 + math.random() * 0.3
			local spark = Spark(math.random(3, 6), index % 3 == 0 and White
				or index % 2 == 0 and Theme.Accent or Theme.AccentAlt)
			spark.Position = At(angle, 30)
			Tween(spark, {
				Position = At(angle, reach * (0.6 + math.random() * 0.6)),
				Size = UDim2.fromOffset(0, 0),
				BackgroundTransparency = 0.7
			}, time)
			task.delay(time + 0.05, spark.Destroy, spark)
		end
	end

	local satellites = {}
	if extras then
		-- energy gathers into the middle just before the logo lands
		for index = 1, 30 do
			local angle = index / 30 * math.pi * 2 + math.random() * 0.4
			local spark = Spark(math.random(3, 6), index % 2 == 0 and Theme.Accent or Theme.AccentAlt)
			spark.Position = At(angle, 130 + math.random() * 120)
			spark.BackgroundTransparency = 1
			TweenService:Create(spark, TweenInfo.new(0.3 + math.random() * 0.17, Enum.EasingStyle.Quad,
				Enum.EasingDirection.In), {
				Position = At(angle, 6),
				Size = UDim2.fromOffset(1, 1),
				BackgroundTransparency = 0
			}):Play()
			task.delay(0.5, spark.Destroy, spark)
		end

		-- three lights with tails that orbit once the logo is in place
		for orbit = 1, 3 do
			for tail = 1, 5 do
				local spark = Spark(8 - tail, orbit == 2 and Theme.AccentAlt or Theme.Accent)
				spark.Visible = false
				table.insert(satellites, { dot = spark, orbit = orbit, tail = tail })
			end
		end

		-- gradient shimmer across the title
		title.TextColor3 = White
		local shimmer = Create('UIGradient', {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.Text),
				ColorSequenceKeypoint.new(0.4, Theme.Accent),
				ColorSequenceKeypoint.new(0.6, Theme.AccentAlt),
				ColorSequenceKeypoint.new(1, Theme.Text)
			}),
			Offset = Vector2.new(-1, 0)
		}, title)
		Tween(shimmer, { Offset = Vector2.new(1, 0) }, duration, Enum.EasingStyle.Linear)
	end

	local head = Box(fill, UDim2.fromOffset(9, 9), UDim2.fromScale(1, 0.5), White, 9)
	head.AnchorPoint = Vector2.new(0.5, 0.5)
	local headGlow = Stroke(head, Theme.AccentAlt, 0.5)
	headGlow.Thickness = 4

	local skipped = false
	local skip = Button(gui)
	skip.ZIndex = 13
	skip.MouseButton1Click:Connect(function()
		skipped = true
	end)

	local start, landed = os.clock(), false
	while card.Parent and not skipped and os.clock() - start < duration do
		if not landed and os.clock() - start > 0.45 then
			landed = true
			waveStroke.Transparency = 0.1
			Tween(wave, { Size = UDim2.fromOffset(180, 180) }, 0.7)
			Tween(waveStroke, { Transparency = 1 }, 0.7)
			Tween(letter, { TextTransparency = 0 }, 0.3)
			Tween(title, { MaxVisibleGraphemes = utf8.len(name) or #name }, 0.5, Enum.EasingStyle.Linear)
			Tween(subtitle, { TextTransparency = 0 }, 0.8)
			if extras then
				Explode(28, 150, 0.8)
				mark.Size = UDim2.fromOffset(82, 82)
				Tween(mark, { Size = UDim2.fromOffset(66, 66), Rotation = 0 }, 0.45, Enum.EasingStyle.Back)
			end
		end
		if landed then
			local now = os.clock() - start
			for _, satellite in ipairs(satellites) do
				local angle = now * 3.2 + satellite.orbit * math.pi * 2 / 3 - satellite.tail * 0.14
				satellite.dot.Visible = true
				satellite.dot.Position = At(angle, 68)
				satellite.dot.BackgroundTransparency = (satellite.tail - 1) * 0.18
			end
		end
		local width = track.AbsoluteSize.X
		if width > 0 then
			local done = math.clamp(fill.AbsoluteSize.X / width, 0, 1)
			local status = done < 0.35 and 'Loading theme' or done < 0.7 and 'Building interface' or 'Almost ready'
			percent.Text = status .. '  ·  ' .. math.floor(done * 100 + 0.5) .. '%'
		end
		task.wait()
	end

	skip:Destroy()
	if card.Parent then
		percent.Text = 'Ready  ·  100%'
		fill.Size = UDim2.fromScale(1, 1)
		if extras then
			for _, satellite in ipairs(satellites) do
				satellite.dot.Visible = false
			end
			Explode(36, 230, 0.55)
			Tween(ring, { Size = UDim2.fromOffset(240, 240) }, 0.35)
			Tween(ringStroke, { Transparency = 1 }, 0.35)
		end
		task.wait(0.15)
		Tween(scale, { Scale = fit * 1.15 }, 0.35)
		Tween(card, { GroupTransparency = 1 }, 0.35)
		Tween(shade, { BackgroundTransparency = 1 }, 0.35)
		task.wait(0.35)
	end
	card:Destroy()
	shade:Destroy()
	task.delay(0.4, stage.Destroy, stage)
end

-- ============ Visual effects ============

local ActiveLoops = {} -- endless animations of the window being built

local function Loop(object, properties, duration, reverses, style)
	local tween = TweenService:Create(object, TweenInfo.new(duration, style or Enum.EasingStyle.Sine,
		Enum.EasingDirection.InOut, -1, reverses == true), properties)
	tween:Play()
	table.insert(ActiveLoops, tween)
	return tween
end

local function Dot(parent, diameter, color, transparency)
	local dot = Box(parent, UDim2.fromOffset(diameter, diameter), nil, color, diameter)
	dot.AnchorPoint = Vector2.new(0.5, 0.5)
	dot.BackgroundTransparency = transparency or 0
	return dot
end

-- expanding circle where the user clicked (x, y are offsets inside parent)
local function Ripple(parent, x, y)
	local circle = Dot(parent, 0, Theme.Accent, 0.65)
	circle.Position = UDim2.fromOffset(x, y)
	circle.ZIndex = 4
	Tween(circle, { Size = UDim2.fromOffset(170, 170), BackgroundTransparency = 1 }, 0.5)
	task.delay(0.55, circle.Destroy, circle)
end

-- little spray of sparks
local function Burst(parent, position, amount, distance)
	for index = 1, amount or 10 do
		local angle = (index / (amount or 10)) * math.pi * 2 + math.random() * 0.5
		local reach = (distance or 16) * (1 + math.random())
		local spark = Dot(parent, math.random(3, 5), index % 2 == 0 and Theme.Accent or Theme.AccentAlt)
		spark.Position = position
		spark.ZIndex = 5
		Tween(spark, {
			Position = position + UDim2.fromOffset(math.cos(angle) * reach, math.sin(angle) * reach),
			Size = UDim2.fromOffset(0, 0),
			BackgroundTransparency = 0.6
		}, 0.45)
		task.delay(0.5, spark.Destroy, spark)
	end
end

-- a band of light that crosses a row once
local function Shine(parent)
	local shine = Box(parent, UDim2.fromScale(1, 1), nil, White, 9)
	shine.ZIndex = 3
	local gradient = Create('UIGradient', {
		Rotation = 0,
		Offset = Vector2.new(-1, 0),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.35, 1),
			NumberSequenceKeypoint.new(0.5, 0.88),
			NumberSequenceKeypoint.new(0.65, 1),
			NumberSequenceKeypoint.new(1, 1)
		})
	}, shine)
	Tween(gradient, { Offset = Vector2.new(1, 0) }, 0.55, Enum.EasingStyle.Sine)
	task.delay(0.6, shine.Destroy, shine)
end

-- every theme has its own particle effect
local ThemeEffects = {
	Violet = 'Constellation', Ocean = 'Bubbles', Ember = 'Embers', Rose = 'Petals', Mint = 'Fireflies',
	Crimson = 'Rain', Gold = 'Sparkles', Sunset = 'Waves', Mono = 'Snow', Midnight = 'Constellation', Grill = 'Embers'
}

-- Aurora glows, themed particles and a cursor light, all behind the window content
local function CreateBackdrop(main, width, height, scale, Connect, adaptive)
	local layer = Box(main, UDim2.fromOffset(width, height), nil, false)
	layer.Name = 'Backdrop'
	layer.ZIndex = 0

	-- soft blobs made of stacked faint circles
	local diameter = math.floor(math.min(width, height) * 0.62)
	local margin = diameter / 2 + 4
	for index, color in ipairs({ Theme.Accent, Theme.AccentAlt }) do
		local orb = Box(layer, UDim2.fromOffset(0, 0), nil, false)
		for ring = 1, 6 do
			Dot(orb, math.floor(diameter * ring / 6), color, 0.98)
		end
		local left = UDim2.fromOffset(margin, index == 1 and margin or height - margin)
		local right = UDim2.fromOffset(width - margin, index == 1 and height - margin or margin)
		orb.Position = left
		Loop(orb, { Position = right }, 11 + index * 3, true)
	end

	-- shooting star for the night-sky themes (rotated objects are not clipped, so it stays inside)
	local comet = Box(layer, UDim2.fromOffset(64, 2), nil, White, 2)
	comet.AnchorPoint = Vector2.new(0.5, 0.5)
	comet.Rotation = 25
	comet.BackgroundTransparency = 1
	Create('UIGradient', {
		Color = ColorSequence.new(Theme.Accent, White),
		Transparency = NumberSequence.new(1, 0)
	}, comet)
	local untilComet = 2

	-- the cursor belongs to the background: a soft light with a tail, under the rows
	local glow = Box(layer, UDim2.new(), nil, false)
	glow.Visible = false
	local glowCircles = {}
	for _, size in ipairs({ 130, 92, 60, 32 }) do
		table.insert(glowCircles, Dot(glow, size, Theme.Accent, 0.955))
	end
	local tail = {}
	for index = 1, 8 do
		local dot = Dot(layer, 9 - index, Theme.AccentAlt, 0.2 + index * 0.085)
		dot.Visible = false
		tail[index] = { dot = dot, x = 0, y = 0 }
	end

	local lines = {}
	for index = 1, 45 do
		local line = Box(layer, UDim2.new(), nil, Theme.Accent)
		line.AnchorPoint = Vector2.new(0.5, 0.5)
		line.Visible = false
		lines[index] = line
	end

	local particles = {}
	local effect = 'Constellation'
	local amount, active, lineCap = 0, 0, 0
	local used, shown, ticks = 0, 0, 0
	local frames, elapsed = 0, 0
	local cursorOn = true
	local cursorShown = false
	local glowX, glowY = 0, 0

	local function Random(low, high)
		return low + math.random() * (high - low)
	end

	-- builds the shape one particle needs for the current effect
	local function Shape(index)
		local color = index % 3 == 0 and Theme.AccentAlt or Theme.Accent
		local p = {
			x = Random(10, width - 10), y = Random(10, height - 10),
			vx = Random(-9, 9), vy = -Random(4, 18),
			ox = 0, oy = 0, pushX = 0, pushY = 0,
			phase = Random(0, 6), size = math.random(2, 4)
		}
		if effect == 'Bubbles' then
			p.size = math.random(5, 15)
			p.dot = Dot(layer, p.size, color, 0.93)
			Stroke(p.dot, color, 0.35)
		elseif effect == 'Petals' then
			p.size = math.random(7, 11)
			p.dot = Dot(layer, p.size, index % 2 == 0 and Theme.AccentAlt or Theme.Accent, 0.25)
			p.dot.Size = UDim2.fromOffset(p.size, math.floor(p.size * 0.6))
		elseif effect == 'Rain' then
			p.dot = Dot(layer, 2, color, 0.35)
			p.dot.Size = UDim2.fromOffset(1, math.random(9, 16))
			p.dot.Rotation = 12
		elseif effect == 'Sparkles' then
			p.size = math.random(7, 13)
			p.dot = Box(layer, UDim2.new(), nil, false)
			p.across = Dot(p.dot, 1, color)
			p.down = Dot(p.dot, 1, color)
		elseif effect == 'Fireflies' then
			p.dot = Dot(layer, 3, Theme.AccentAlt)
			p.halo = Dot(p.dot, 11, Theme.Accent, 0.8)
			p.halo.Position = UDim2.fromScale(0.5, 0.5)
		elseif effect == 'Snow' then
			p.dot = Dot(layer, p.size + 1, White, 0.3)
		elseif effect == 'Waves' then
			p.row = index % 3
			p.x = Random(10, width - 10)
			p.dot = Dot(layer, 3, color, 0.25)
		elseif effect == 'Warp' then
			p.angle, p.distance = Random(0, math.pi * 2), Random(10, width / 2)
			p.dot = Dot(layer, 2, index % 4 == 0 and Theme.AccentAlt or White)
		else
			p.dot = Dot(layer, p.size, color, 0.3)
		end
		return p
	end

	local function Rebuild()
		for _, p in ipairs(particles) do
			p.dot:Destroy()
		end
		particles = {}
		for index = 1, amount do
			particles[index] = Shape(index)
		end
		for _, line in ipairs(lines) do
			line.Visible = false
			line.BackgroundColor3 = Theme.Accent
		end
		shown = 0
		active = amount
		lineCap = math.min(#lines, math.floor(amount * 1.5))
		comet.Visible = effect == 'Constellation' or effect == 'Warp'
		for _, circle in ipairs(glowCircles) do
			circle.BackgroundColor3 = Theme.Accent
		end
		for _, point in ipairs(tail) do
			point.dot.BackgroundColor3 = effect == 'Snow' and White or Theme.AccentAlt
		end
	end

	-- moves one particle along its own path and returns where it is
	local function Move(p, step, now)
		if effect == 'Bubbles' then
			p.y = p.y - (10 + p.size * 1.6) * step
			p.x = p.x + math.sin(now * 1.6 + p.phase) * 10 * step
		elseif effect == 'Embers' then
			p.y = p.y - (24 + p.phase * 7) * step
			p.x = p.x + math.sin(now * 2.5 + p.phase) * 18 * step
			-- they cool and shrink on the way up
			local heat = math.max(p.y / height, 0.15)
			p.dot.Size = UDim2.fromOffset(1 + 4 * heat, 1 + 4 * heat)
			p.dot.BackgroundTransparency = 0.75 - 0.6 * heat + 0.15 * math.sin(now * 9 + p.phase)
		elseif effect == 'Petals' then
			p.y = p.y + (14 + p.phase * 3) * step
			p.x = p.x + (math.sin(now + p.phase) * 22 + 6) * step
			p.dot.Rotation = math.sin(now * 1.4 + p.phase) * 70
		elseif effect == 'Rain' then
			p.y = p.y + (190 + p.phase * 22) * step
			p.x = p.x - (40 + p.phase * 4) * step
		elseif effect == 'Sparkles' then
			p.y = p.y + 4 * step
			local glint = math.max(math.sin(now * 2.2 + p.phase * 2), 0)
			local length = p.size * glint
			p.across.Size = UDim2.fromOffset(length, 1)
			p.down.Size = UDim2.fromOffset(1, length)
			-- jump somewhere new while invisible
			if glint == 0 and math.random() < 0.02 then
				p.x, p.y = Random(10, width - 10), Random(10, height - 10)
			end
		elseif effect == 'Fireflies' then
			p.phase = p.phase + Random(-2, 2) * step
			p.x = p.x + math.cos(p.phase + now * 0.4) * 16 * step
			p.y = p.y + math.sin(p.phase * 1.3 + now * 0.5) * 16 * step
			local pulse = 0.5 + 0.5 * math.sin(now * 3 + p.phase * 3)
			p.dot.BackgroundTransparency = 0.7 - 0.7 * pulse
			p.halo.BackgroundTransparency = 0.95 - 0.2 * pulse
		elseif effect == 'Snow' then
			p.y = p.y + (12 + p.phase * 4) * step
			p.x = p.x + math.sin(now + p.phase) * 9 * step
		elseif effect == 'Waves' then
			p.x = p.x + (16 + p.row * 9) * step
			p.y = height * (0.42 + p.row * 0.22) + math.sin(p.x * 0.022 + now * 1.3 + p.row * 2) * 24
		elseif effect == 'Warp' then
			p.distance = p.distance + (10 + p.distance * 0.55) * step
			local x = width / 2 + math.cos(p.angle) * p.distance
			local y = height / 2 + math.sin(p.angle) * p.distance
			if x < 10 or x > width - 10 or y < 10 or y > height - 10 then
				p.angle, p.distance = Random(0, math.pi * 2), Random(8, 40)
				x, y = width / 2 + math.cos(p.angle) * p.distance, height / 2 + math.sin(p.angle) * p.distance
			end
			p.x, p.y = x, y
			local size = 1 + p.distance / 90
			p.dot.Size = UDim2.fromOffset(size, size)
			p.dot.BackgroundTransparency = math.max(0.8 - p.distance / 150, 0.05)
		else
			p.x = p.x + p.vx * step
			p.y = p.y + p.vy * step
			if (p.phase * 10 + ticks) % 3 < 1 then
				p.dot.BackgroundTransparency = 0.35 + 0.3 * math.sin(now * 2 + p.phase)
			end
		end
		-- wrap round the edges
		if p.x < 10 then p.x = width - 10 elseif p.x > width - 10 then p.x = 10 end
		if p.y < 10 then p.y = height - 10 elseif p.y > height - 10 then p.y = 10 end
	end

	local pointer
	Connect(UserInputService.InputChanged, function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement
			or input.UserInputType == Enum.UserInputType.Touch then
			pointer = Vector2.new(input.Position.X, input.Position.Y)
		end
	end)
	-- a finger lifting should not leave an invisible cursor behind
	Connect(UserInputService.InputEnded, function(input)
		if input.UserInputType == Enum.UserInputType.Touch then
			pointer = nil
		end
	end)

	-- push particles away from a point; they drift back afterwards
	local function Blast(x, y, force)
		for _, p in ipairs(particles) do
			local dx, dy = p.x + p.ox - x, p.y + p.oy - y
			local distance = math.sqrt(dx * dx + dy * dy)
			if distance > 0.1 and distance < 160 then
				local push = (1 - distance / 160) * force
				p.pushX = p.pushX + dx / distance * push
				p.pushY = p.pushY + dy / distance * push
			end
		end
	end

	Connect(main.InputBegan, function(input)
		if IsPress(input) and scale.Scale > 0 then
			local offset = (Vector2.new(input.Position.X, input.Position.Y) - layer.AbsolutePosition) / scale.Scale
			Blast(offset.X, offset.Y, 80)
		end
	end)

	local function Link(ax, ay, bx, by, reach)
		local dx, dy = bx - ax, by - ay
		-- compare squares first, so most pairs never need a square root
		local squared = dx * dx + dy * dy
		if squared >= reach * reach or used >= lineCap then
			return
		end
		local distance = math.sqrt(squared)
		used = used + 1
		local line = lines[used]
		line.Position = UDim2.fromOffset((ax + bx) / 2, (ay + by) / 2)
		line.Size = UDim2.fromOffset(distance, 1)
		line.Rotation = math.deg(math.atan2(dy, dx))
		line.BackgroundTransparency = 0.68 + 0.32 * (distance / reach)
		if used > shown then
			line.Visible = true
		end
	end

	local function HideCursor()
		if cursorShown then
			cursorShown = false
			glow.Visible = false
			for _, point in ipairs(tail) do
				point.dot.Visible = false
			end
		end
	end

	local function Cursor(x, y, step)
		if not cursorShown then
			cursorShown = true
			glow.Visible = true
			glowX, glowY = x, y
			for _, point in ipairs(tail) do
				point.x, point.y = x, y
				point.dot.Visible = true
			end
		end
		local follow = math.min(step * 14, 1)
		glowX, glowY = glowX + (x - glowX) * follow, glowY + (y - glowY) * follow
		glow.Position = UDim2.fromOffset(glowX, glowY)
		local leadX, leadY = x, y
		for _, point in ipairs(tail) do
			point.x = point.x + (leadX - point.x) * math.min(step * 20, 1)
			point.y = point.y + (leadY - point.y) * math.min(step * 20, 1)
			point.dot.Position = UDim2.fromOffset(point.x, point.y)
			leadX, leadY = point.x, point.y
		end
	end

	local waited = 0
	Connect(RunService.RenderStepped, function(delta)
		if not main.Visible or not layer.Visible then
			return
		end
		waited = waited + delta
		frames = frames + 1
		elapsed = elapsed + delta
		if waited < 1 / 45 then
			return
		end
		local step = math.min(waited, 0.1)
		waited = 0
		ticks = ticks + 1
		-- drop particles when the frame rate is low, bring them back when it recovers
		if adaptive and elapsed >= 2 then
			local rate = frames / elapsed
			frames, elapsed = 0, 0
			if rate < 40 then
				active = math.max(math.min(10, amount), math.floor(active * 0.7))
			elseif rate > 52 then
				active = math.min(amount, active + 3)
			end
			lineCap = math.min(#lines, math.floor(active * 1.5))
			for index, p in ipairs(particles) do
				p.dot.Visible = index <= active
			end
		end

		if comet.Visible then
			untilComet = untilComet - step
			if untilComet <= 0 and active == amount and amount > 0 then
				untilComet = Random(3, 7)
				local x, y = Random(50, width - 200), Random(30, height - 110)
				comet.Position = UDim2.fromOffset(x, y)
				comet.BackgroundTransparency = 0
				Tween(comet, { Position = UDim2.fromOffset(x + 145, y + 68), BackgroundTransparency = 1 },
					0.8, Enum.EasingStyle.Sine)
			end
		end

		local mouseX, mouseY
		if cursorOn and pointer and scale.Scale > 0 then
			local offset = (pointer - layer.AbsolutePosition) / scale.Scale
			if offset.X > 0 and offset.Y > 0 and offset.X < width and offset.Y < height then
				mouseX, mouseY = offset.X, offset.Y
			end
		end
		if mouseX then
			Cursor(mouseX, mouseY, step)
		else
			HideCursor()
		end

		local now = os.clock()
		local fade = math.max(1 - step * 2.5, 0)
		-- fireflies are drawn to the cursor, everything else makes way for it
		local pull = effect == 'Fireflies' and -2 or 5
		for index = 1, active do
			local p = particles[index]
			Move(p, step, now)
			if mouseX then
				local dx, dy = p.x + p.ox - mouseX, p.y + p.oy - mouseY
				local distance = math.sqrt(dx * dx + dy * dy)
				if distance > 8 and distance < 70 then
					local force = (70 - distance) * pull * step
					p.pushX = p.pushX + dx / distance * force
					p.pushY = p.pushY + dy / distance * force
				end
			end
			p.ox = (p.ox + p.pushX * 4 * step) * fade
			p.oy = (p.oy + p.pushY * 4 * step) * fade
			p.pushX, p.pushY = p.pushX * fade, p.pushY * fade
			p.dot.Position = UDim2.fromOffset(math.clamp(p.x + p.ox, 10, width - 10),
				math.clamp(p.y + p.oy, 10, height - 10))
		end

		used = 0
		if effect == 'Constellation' then
			for a = 1, active do
				local p = particles[a]
				local x, y = p.x + p.ox, p.y + p.oy
				if mouseX then
					Link(x, y, mouseX, mouseY, 100)
				end
				for b = a + 1, active do
					Link(x, y, particles[b].x + particles[b].ox, particles[b].y + particles[b].oy, 58)
				end
			end
		end
		-- only touch the lines that were showing last time
		for index = used + 1, shown do
			lines[index].Visible = false
		end
		shown = used
	end)

	return {
		layer = layer,
		Blast = Blast,
		SetAmount = function(value)
			amount = math.floor(value)
			Rebuild()
		end,
		SetEffect = function(name)
			effect = name
			Rebuild()
		end,
		SetCursor = function(state)
			cursorOn = state
			if not state then
				HideCursor()
			end
		end
	}
end

-- Library:Message('text') or Library:Message({ Title, Text, Type, Buttons, Duration })
-- A pop-up in the bottom right corner. Works with or without a window.
local function ToastHolder()
	local parent = GetGuiParent()
	local gui = parent:FindFirstChild('VantaMessage')
	if not gui then
		gui = Create('ScreenGui', {
			Name = 'VantaMessage',
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			DisplayOrder = 200,
			ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		}, parent)
		local list = Box(gui, UDim2.new(0, 270, 1, -28), UDim2.new(1, -14, 1, -14), false)
		list.Name = 'Toasts'
		list.AnchorPoint = Vector2.new(1, 1)
		Create('UIListLayout', {
			Padding = UDim.new(0, 8),
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			SortOrder = Enum.SortOrder.LayoutOrder
		}, list)
	end
	return gui:WaitForChild('Toasts')
end

function Library:Message(config)
	if type(config) ~= 'table' then
		config = { Text = config }
	end
	local colors = {
		success = Color3.fromRGB(84, 214, 140),
		warning = Color3.fromRGB(245, 184, 70),
		error = Color3.fromRGB(240, 86, 100)
	}
	local color = colors[config.Type] or Theme.Accent
	local buttons = config.Buttons or {}
	local text = tostring(config.Text or '')
	local textHeight = math.clamp(game:GetService('TextService'):GetTextSize(text, 11, Enum.Font.Gotham,
		Vector2.new(232, 1000)).Y, 14, 200)
	local height = textHeight + 46 + (#buttons > 0 and 34 or 0)

	local holder = Box(ToastHolder(), UDim2.new(1, 0, 0, height), nil, false)
	holder.ClipsDescendants = true
	holder.LayoutOrder = math.floor(os.clock() * 1000) % 2000000000
	local toast = Box(holder, UDim2.new(1, -4, 1, -4), UDim2.new(1, 10, 0, 2), Theme.Secondary, 10)
	Stroke(toast)
	Box(toast, UDim2.new(0, 3, 1, -20), UDim2.fromOffset(8, 10), color, 3)

	local heading = Label(toast, config.Title or 'Vanta', 12, Theme.Text, Enum.Font.GothamBold)
	heading.Position = UDim2.fromOffset(20, 8)
	heading.Size = UDim2.fromOffset(232, 16)
	local message = Label(toast, text, 11, Theme.Muted, Enum.Font.Gotham)
	message.Position = UDim2.fromOffset(20, 26)
	message.Size = UDim2.fromOffset(232, textHeight)
	message.TextWrapped = true
	message.TextYAlignment = Enum.TextYAlignment.Top

	local closing = false
	local function Dismiss()
		if closing or not holder.Parent then
			return
		end
		closing = true
		Tween(toast, { Position = UDim2.new(1, 10, 0, 2) }, 0.25)
		task.delay(0.27, holder.Destroy, holder)
	end

	local width = (238 - (#buttons - 1) * 6) / math.max(#buttons, 1)
	for index, info in ipairs(buttons) do
		local button = Button(toast, UDim2.fromOffset(width, 26),
			UDim2.fromOffset(20 + (index - 1) * (width + 6), textHeight + 34))
		button.BackgroundTransparency = 0
		button.BackgroundColor3 = Theme.Input
		button.Text = info.Text or 'OK'
		button.TextColor3 = Theme.Text
		button.TextSize = 12
		button.Font = Enum.Font.GothamBold
		button.TextTruncate = Enum.TextTruncate.AtEnd
		Corner(button, 7)
		button.MouseButton1Click:Connect(function()
			if not closing then
				Dismiss()
				Run(info.Callback)
			end
		end)
	end

	Tween(toast, { Position = UDim2.fromOffset(2, 2) }, 0.3)
	-- with buttons it waits for a click, unless a Duration is given
	local duration = config.Duration or (#buttons == 0 and 5)
	task.delay(0.3, function()
		if holder.Parent then
			Shine(toast)
		end
	end)
	if duration then
		local timer = Box(toast, UDim2.new(1, -24, 0, 2), UDim2.new(0, 12, 1, -3), color, 2)
		TweenService:Create(timer, TweenInfo.new(duration, Enum.EasingStyle.Linear),
			{ Size = UDim2.fromOffset(0, 2) }):Play()
		task.delay(duration, Dismiss)
	end
	return { Close = Dismiss }
end

local ThemeKeys = { 'Background', 'Secondary', 'Element', 'Hover', 'Input', 'Accent', 'AccentAlt',
	'Text', 'Muted', 'Border' }

-- Live theme switching finds colours by value, so no two theme colours may be identical
local function ApplyPalette(palette)
	for key, color in pairs(palette) do
		Theme[key] = color
	end
	local used = { ['#FFFFFF'] = true, ['#000000'] = true }
	for _, key in ipairs(ThemeKeys) do
		local color = Theme[key]
		while used[ToHex(color)] do
			local blue = math.floor(color.B * 255 + 0.5)
			color = Color3.fromRGB(math.floor(color.R * 255 + 0.5), math.floor(color.G * 255 + 0.5),
				(blue + 255) % 256)
		end
		Theme[key] = color
		used[ToHex(color)] = true
	end
end

function Library:CreateWindow(options)
	options = options or {}

	-- options.Effects = false turns the animated extras off
	-- options.Particles = number of particles (default 30), or false for none
	local animated = options.Effects ~= false -- looping ambient animations
	local defaultParticles = 0
	if animated and options.Particles ~= false then
		defaultParticles = math.clamp(tonumber(options.Particles) or 30, 0, 60)
	end

	local connections = {}
	local function Connect(signal, callback)
		local connection = signal:Connect(callback)
		table.insert(connections, connection)
		return connection
	end

	-- One pair of global listeners handles every drag (window, sliders, colour pickers)
	local drag
	local function Draggable(handle, onStart, onMove, onEnd)
		Connect(handle.InputBegan, function(input)
			if not drag and IsPress(input) then
				drag = { input = input, move = onMove, stop = onEnd }
				onStart(input)
			end
		end)
	end

	Connect(UserInputService.InputChanged, function(input)
		if drag and (input == drag.input or (input.UserInputType == Enum.UserInputType.MouseMovement
			and drag.input.UserInputType == Enum.UserInputType.MouseButton1)) then
			drag.move(input)
		end
	end)

	Connect(UserInputService.InputEnded, function(input)
		if drag and (input == drag.input or input.UserInputType == Enum.UserInputType.MouseButton1) then
			local stop = drag.stop
			drag = nil
			if stop then
				stop()
			end
		end
	end)

	local parent = GetGuiParent()
	RemoveOld()

	ActiveLoops = {}
	local loops = ActiveLoops

	local saving = options.Save ~= false
	local settings = saving and LoadSettings() or {}
	local dirty, queued = false, false

	-- choices made in Vanta Settings
	local prefs = type(settings.__vanta) == 'table' and settings.__vanta or {}

	-- the theme the script asked for, used until the user picks another
	local basePalette = table.clone(Presets.Violet)
	local requested = options.Theme
	if type(requested) == 'string' then
		requested = Presets[requested]
	end
	for key, color in pairs(requested or {}) do
		basePalette[key] = color
	end
	ApplyPalette(Presets[prefs.theme] or basePalette)

	local effects = animated -- click and hover effects
	if type(prefs.effects) == 'boolean' then
		effects = prefs.effects
	end
	local particleAmount = math.clamp(tonumber(prefs.particles) or defaultParticles, 0, 60)
	local userScale = math.clamp(tonumber(prefs.size) or 1, 0.8, 1.2)
	local repaints = {} -- things to redraw after a theme change
	-- the particle effect follows the theme
	local defaultEffect = ThemeEffects[type(options.Theme) == 'string' and options.Theme or 'Violet']
		or 'Constellation'
	local effectName = ThemeEffects[prefs.theme] or defaultEffect
	local trailOn = animated
	if type(prefs.trail) == 'boolean' then
		trailOn = prefs.trail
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

	local size = options.Size or UDim2.fromOffset(580, 400)
	local width, height = size.X.Offset, size.Y.Offset
	local topHeight, sideWidth = 52, 150

	local main = Box(gui, size, UDim2.new(0.5, 0, 0.5, -height / 2), Theme.Background, 14)
	main.AnchorPoint = Vector2.new(0.5, 0)
	main.ClipsDescendants = true
	main.Active = true
	main.Visible = false
	main.ZIndex = 2

	-- Signature detail: a slow light travelling round the border
	local border = Stroke(main, White)
	border.Thickness = 1.5
	local borderLight = Create('UIGradient', {
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.Accent),
			ColorSequenceKeypoint.new(0.18, Theme.Border),
			ColorSequenceKeypoint.new(0.32, Theme.Border),
			ColorSequenceKeypoint.new(0.5, Theme.AccentAlt),
			ColorSequenceKeypoint.new(0.68, Theme.Border),
			ColorSequenceKeypoint.new(0.82, Theme.Border),
			ColorSequenceKeypoint.new(1, Theme.Accent)
		})
	}, border)
	Loop(borderLight, { Rotation = 360 }, 8, false, Enum.EasingStyle.Linear)

	-- Static soft glow that follows the window
	for _, layer in ipairs({ { 4, 0.86 }, { 10, 0.93 }, { 18, 0.97 } }) do
		local glow = Box(gui, UDim2.new(), nil, false, 14)
		glow.ZIndex = 1
		glow.Visible = false
		local halo = Stroke(glow, Theme.Accent, layer[2])
		halo.Thickness = layer[1]
		if animated then
			Loop(halo, { Transparency = math.min(layer[2] + 0.07, 1) }, 2.6, true)
		end

		local function Follow()
			local offset = main.AbsolutePosition - gui.AbsolutePosition
			glow.Position = UDim2.fromOffset(offset.X, offset.Y)
			glow.Size = UDim2.fromOffset(main.AbsoluteSize.X, main.AbsoluteSize.Y)
			glow.Visible = main.Visible and main.AbsoluteSize.X > 1
		end

		for _, property in ipairs({ 'AbsolutePosition', 'AbsoluteSize', 'Visible' }) do
			Connect(main:GetPropertyChangedSignal(property), Follow)
		end
	end

	local scale = Create('UIScale', { Scale = 1 }, main)
	local function FitScale()
		local screen = gui.AbsoluteSize
		if screen.X <= 0 or width <= 0 or height <= 0 then
			return 1
		end
		return math.clamp(math.min((screen.X - 20) / width, (screen.Y - 20) / height, userScale), 0.3, 1.2)
	end
	scale.Scale = FitScale()
	Connect(gui:GetPropertyChangedSignal('AbsoluteSize'), function()
		scale.Scale = FitScale()
	end)

	local backdrop = CreateBackdrop(main, width, height, scale, Connect, options.AutoQuality ~= false)
	backdrop.SetEffect(effectName)
	backdrop.SetAmount(particleAmount)
	backdrop.SetCursor(trailOn)
	backdrop.layer.Visible = particleAmount > 0

	-- Ripple where a button was pressed
	local function Ripples(hitbox, target)
		Connect(hitbox.InputBegan, function(input)
			if effects and IsPress(input) and scale.Scale > 0 then
				local offset = (Vector2.new(input.Position.X, input.Position.Y) - target.AbsolutePosition) / scale.Scale
				Ripple(target, offset.X, offset.Y)
			end
		end)
	end

	-- Top bar
	local topbar = Box(main, UDim2.new(1, 0, 0, topHeight), nil, false)
	topbar.Active = true

	local mark = Box(topbar, UDim2.fromOffset(28, 28), UDim2.fromOffset(14, 12), White, 9)
	Gradient(mark).Rotation = 45
	local letter = Label(mark, string.upper(string.sub(options.Title or 'Vanta', 1, 1)), 15, White, Enum.Font.GothamBlack)
	letter.TextXAlignment = Enum.TextXAlignment.Center
	if animated then
		local pulse = Stroke(mark, Theme.Accent, 0.35)
		pulse.Thickness = 1
		Loop(pulse, { Thickness = 5, Transparency = 0.95 }, 1.4, true)
	end

	local title = Label(topbar, options.Title or 'Vanta', 14, Theme.Text, Enum.Font.GothamBold)
	title.Position = UDim2.fromOffset(52, 10)
	title.Size = UDim2.new(1, -330, 0, 18)
	if animated then
		title.TextColor3 = White
		local flow = Create('UIGradient', {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.Text),
				ColorSequenceKeypoint.new(0.35, Theme.Accent),
				ColorSequenceKeypoint.new(0.65, Theme.AccentAlt),
				ColorSequenceKeypoint.new(1, Theme.Text)
			}),
			Offset = Vector2.new(-0.6, 0)
		}, title)
		Loop(flow, { Offset = Vector2.new(0.6, 0) }, 3.5, true)
	end

	local subtitle = Label(topbar, options.Subtitle or 'Vanta by ZER0', 11, Theme.Muted, Enum.Font.Gotham)
	subtitle.Position = UDim2.fromOffset(52, 28)
	subtitle.Size = UDim2.new(1, -330, 0, 14)

	local search = Input(topbar, UDim2.fromOffset(176, 28), UDim2.new(1, -258, 0, 12))
	search.PlaceholderText = 'Search this tab'

	local function WindowButton(text, offset, hoverColor)
		local button = Button(topbar, UDim2.fromOffset(28, 28), UDim2.new(1, offset, 0, 12))
		button.BackgroundColor3 = hoverColor
		button.Text = text
		button.TextColor3 = Theme.Muted
		button.TextSize = 18
		button.Font = Enum.Font.GothamMedium
		Corner(button, 8)
		Connect(button.MouseEnter, function()
			Tween(button, { BackgroundTransparency = 0, TextColor3 = Theme.Text })
		end)
		Connect(button.MouseLeave, function()
			Tween(button, { BackgroundTransparency = 1, TextColor3 = Theme.Muted })
		end)
		return button
	end

	local minimize = WindowButton('−', -72, Theme.Hover)
	local close = WindowButton('×', -40, Color3.fromRGB(210, 70, 90))

	-- Everything under the top bar has a fixed height, so minimising just clips it
	local body = Box(main, UDim2.new(1, 0, 0, height - topHeight), UDim2.fromOffset(0, topHeight), false)
	local divider = Box(body, UDim2.new(1, 0, 0, 1), nil, animated and White or Theme.Border)
	if animated then
		local beam = Create('UIGradient', {
			Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Theme.Border),
				ColorSequenceKeypoint.new(0.35, Theme.Border),
				ColorSequenceKeypoint.new(0.5, Theme.AccentAlt),
				ColorSequenceKeypoint.new(0.65, Theme.Border),
				ColorSequenceKeypoint.new(1, Theme.Border)
			}),
			Offset = Vector2.new(-0.7, 0)
		}, divider)
		Loop(beam, { Offset = Vector2.new(0.7, 0) }, 3, false)
	end
	Box(body, UDim2.new(0, 1, 1, 0), UDim2.fromOffset(sideWidth, 0), Theme.Border)

	local dragStart, startPosition, dragGoal
	local saved = settings.window
	if type(saved) == 'table' and tonumber(saved.x) and tonumber(saved.y) then
		local x, y = saved.x, saved.y
		local screen = gui.AbsoluteSize
		if screen.X > 0 then
			x = math.clamp(x, -screen.X / 2, screen.X / 2)
			y = math.clamp(y, -screen.Y / 2, screen.Y / 2 - 48)
		end
		main.Position = UDim2.new(0.5, x, 0.5, y)
	end

	Draggable(topbar, function(input)
		dragStart, startPosition = input.Position, main.Position
	end, function(input)
		local delta = input.Position - dragStart
		dragGoal = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X,
			startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
		Tween(main, { Position = dragGoal }, 0.14, Enum.EasingStyle.Quad)
	end, function()
		if dragGoal then
			Remember('window', { x = dragGoal.X.Offset, y = dragGoal.Y.Offset })
		end
	end)

	-- Sidebar
	local sidebar = Create('ScrollingFrame', {
		Size = UDim2.new(0, sideWidth, 1, -64),
		Position = UDim2.fromOffset(0, 1),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 0,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y
	}, body)
	Create('UIListLayout', { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, sidebar)
	Create('UIPadding', {
		PaddingTop = UDim.new(0, 10),
		PaddingBottom = UDim.new(0, 10),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10)
	}, sidebar)

	-- one highlight that glides between tabs
	local highlight = Box(body, UDim2.fromOffset(sideWidth - 20, 34), UDim2.fromOffset(10, 11), White, 8)
	highlight.ZIndex = 0
	highlight.Visible = false
	Create('UIGradient', {
		Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt),
		Transparency = NumberSequence.new(0.65, 0.93)
	}, highlight)
	Gradient(Box(highlight, UDim2.fromOffset(3, 18), UDim2.fromOffset(0, 8), White, 3)).Rotation = 90

	local currentButton
	local function MoveHighlight(animate)
		if not currentButton or scale.Scale <= 0 or currentButton.AbsoluteSize.X <= 1 then
			return
		end
		local offset = (currentButton.AbsolutePosition - body.AbsolutePosition) / scale.Scale
		local position = UDim2.fromOffset(offset.X, offset.Y)
		if animate then
			Tween(highlight, { Position = position }, 0.3, Enum.EasingStyle.Back)
		else
			highlight.Position = position
		end
		-- hide it when the selected tab is scrolled out of the sidebar
		highlight.Visible = offset.Y > -10 and offset.Y < height - topHeight - 90
	end

	-- one soft light that follows the cursor over whichever row is hovered
	local spotlight = Box(nil, UDim2.new(), nil, false)
	spotlight.ZIndex = 0
	for _, diameter in ipairs({ 160, 120, 84, 50 }) do
		Dot(spotlight, diameter, Theme.Accent, 0.97)
	end

	local localPlayer = Players.LocalPlayer
	local profile = Box(body, UDim2.fromOffset(sideWidth - 16, 48), UDim2.new(0, sideWidth / 2, 1, -32), Theme.Secondary, 10)
	profile.AnchorPoint = Vector2.new(0.5, 0.5)
	local avatar = Create('ImageLabel', {
		Size = UDim2.fromOffset(32, 32),
		Position = UDim2.fromOffset(8, 8),
		BackgroundColor3 = Theme.Input,
		BorderSizePixel = 0
	}, profile)
	Corner(avatar, 32)
	profile.BackgroundTransparency = 0.15
	local profileBorder = Stroke(profile)
	local profileGrow = Create('UIScale', { Scale = 1 }, profile)
	local avatarRing = Stroke(avatar, White)
	avatarRing.Thickness = 1.5
	local ringLight = Gradient(avatarRing)
	if animated then
		Loop(ringLight, { Rotation = 360 }, 3, false, Enum.EasingStyle.Linear)
	end

	local displayName = Label(profile, localPlayer.DisplayName, 11, Theme.Text, Enum.Font.GothamBold)
	displayName.Position = UDim2.fromOffset(48, 9)
	displayName.Size = UDim2.new(1, -52, 0, 15)

	local fps = Label(profile, '-- FPS', 11, Theme.Muted, Enum.Font.Gotham)
	fps.Position = UDim2.fromOffset(48, 25)
	fps.Size = UDim2.new(1, -52, 0, 14)

	local frames, elapsed = 0, 0
	Connect(RunService.RenderStepped, function(delta)
		frames = frames + 1
		elapsed = elapsed + delta
		if elapsed >= 0.5 then
			fps.Text = math.floor(frames / elapsed + 0.5) .. ' FPS'
			frames, elapsed = 0, 0
		end
	end)

	task.spawn(function()
		local ok, image = pcall(function()
			return Players:GetUserThumbnailAsync(localPlayer.UserId,
				Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
		end)
		if ok then
			avatar.Image = image
		end
	end)

	local content = Box(body, UDim2.new(1, -sideWidth - 9, 1, -11), UDim2.fromOffset(sideWidth + 5, 6), false)

	local fade = Box(body, UDim2.new(1, -sideWidth - 16, 0, 22),
		UDim2.new(0, sideWidth + 5, 1, -27), Theme.Background)
	fade.ZIndex = 2
	Create('UIGradient', { Rotation = 90, Transparency = NumberSequence.new(1, 0.05) }, fade)

	local window = {}
	local currentTab
	local minimized, ready, hidden, destroyed = false, false, false, false
	local settingsOpen = false
	local CloseSettings
	local listening = false -- true while a keybind is waiting for a key
	local dismissKeyPopup
	local toggleKey = options.ToggleKey or Enum.KeyCode.K

	-- Touch users have no keyboard, so give them a button to bring the window back
	local reopen = Button(gui, UDim2.fromOffset(120, 36), UDim2.new(0.5, -60, 0, 64))
	reopen.BackgroundTransparency = 0
	reopen.BackgroundColor3 = Theme.Secondary
	reopen.Text = 'Open ' .. (options.Title or 'Vanta')
	reopen.TextColor3 = Theme.Text
	reopen.TextSize = 12
	reopen.Font = Enum.Font.GothamBold
	reopen.TextTruncate = Enum.TextTruncate.AtEnd
	reopen.Visible = false
	Corner(reopen, 18)
	Stroke(reopen, Theme.Accent)

	local function Shockwave()
		if not effects or destroyed or hidden then
			return
		end
		local half = main.AbsoluteSize / 2
		local center = main.AbsolutePosition - gui.AbsolutePosition + half
		local ring = Box(gui, UDim2.fromOffset(half.X * 2, half.Y * 2),
			UDim2.fromOffset(center.X, center.Y), false, 16)
		ring.AnchorPoint = Vector2.new(0.5, 0.5)
		local stroke = Stroke(ring, Theme.Accent, 0.15)
		stroke.Thickness = 3
		Tween(ring, { Size = UDim2.fromOffset(half.X * 2 + 70, half.Y * 2 + 70) }, 0.6)
		Tween(stroke, { Transparency = 1, Thickness = 1, Color = Theme.AccentAlt }, 0.6)
		task.delay(0.65, ring.Destroy, ring)
		backdrop.Blast(width / 2, height / 2, 100)
	end

	local function SetPlaying(playing)
		for _, tween in ipairs(loops) do
			if playing then
				tween:Play()
			else
				tween:Pause()
			end
		end
	end

	-- a solid sheet in theme colours that covers the window while it folds
	local cover = Box(main, UDim2.fromScale(1, 1), nil, White, 14)
	cover.ZIndex = 8
	cover.Visible = false
	Gradient(cover).Rotation = 25

	local transition -- set while the window is folding or unfolding
	local function Settle()
		if not transition then
			return
		end
		for _, tween in ipairs(transition.tweens) do
			tween:Cancel()
		end
		main.Size = transition.size
		main.Position = transition.position
		cover.Visible = false
		topbar.Visible = true
		body.Visible = true
		backdrop.layer.Visible = not minimized and particleAmount > 0
		transition = nil
	end

	local function Animate(object, goal, time, direction)
		local tween = TweenService:Create(object, TweenInfo.new(time, Enum.EasingStyle.Quart, direction), goal)
		tween:Play()
		table.insert(transition.tweens, tween)
	end

	-- resize the window around its centre
	local function Fold(foldWidth, foldHeight, time, direction)
		local position = transition.position
		local lift = (transition.size.Y.Offset - foldHeight) * scale.Scale / 2
		local goal = {
			Size = UDim2.fromOffset(foldWidth, foldHeight),
			Position = UDim2.new(position.X.Scale, position.X.Offset, position.Y.Scale, position.Y.Offset + lift)
		}
		if time == 0 then
			main.Size, main.Position = goal.Size, goal.Position
		else
			Animate(main, goal, time, direction)
		end
	end

	local function ShowContents(state)
		topbar.Visible = state
		body.Visible = state
		backdrop.layer.Visible = state and not minimized and particleAmount > 0
	end

	local visibilityChange = 0
	local function SetHidden(state)
		visibilityChange = visibilityChange + 1
		local change = visibilityChange
		hidden = state
		if not hidden and dismissKeyPopup then
			dismissKeyPopup()
			dismissKeyPopup = nil
		end
		if not ready then
			return
		end
		reopen.Visible = hidden and UserInputService.TouchEnabled
		Settle()

		local function After(delay, callback)
			task.delay(delay, function()
				if change == visibilityChange and not destroyed then
					callback()
				end
			end)
		end
		local function Begin()
			scale.Scale = FitScale()
			transition = {
				size = minimized and UDim2.fromOffset(width, topHeight) or size,
				position = main.Position,
				tweens = {}
			}
		end

		if hidden then
			local function Finish()
				main.Visible = false
				Settle()
				SetPlaying(false) -- nothing keeps animating out of sight
			end
			if not effects or not main.Visible then
				Finish()
				return
			end
			Begin()
			cover.Visible = true
			cover.BackgroundTransparency = 1
			Animate(cover, { BackgroundTransparency = 0 }, 0.12, Enum.EasingDirection.Out)
			After(0.12, function()
				ShowContents(false)
				-- fold into a line of light...
				Fold(width, 3, 0.22, Enum.EasingDirection.InOut)
				After(0.22, function()
					local center = main.AbsolutePosition - gui.AbsolutePosition + main.AbsoluteSize / 2
					-- ...which pulls into a point and bursts
					Fold(0, 3, 0.18, Enum.EasingDirection.In)
					After(0.18, function()
						Finish()
						local point = UDim2.fromOffset(center.X, center.Y)
						Burst(gui, point, 22, 45)
						local flash = Dot(gui, 8, White)
						flash.Position = point
						flash.ZIndex = 5
						Tween(flash, { Size = UDim2.fromOffset(130, 130), BackgroundTransparency = 1 }, 0.35)
						task.delay(0.4, flash.Destroy, flash)
					end)
				end)
			end)
		else
			SetPlaying(true)
			if not effects or main.Visible then
				main.Visible = true
				return
			end
			Begin()
			ShowContents(false)
			cover.Visible = true
			cover.BackgroundTransparency = 0
			Fold(0, 3, 0)
			main.Visible = true
			Fold(width, 3, 0.16, Enum.EasingDirection.Out)
			After(0.16, function()
				Fold(width, transition.size.Y.Offset, 0.26, Enum.EasingDirection.Out)
				After(0.26, function()
					ShowContents(true)
					Animate(cover, { BackgroundTransparency = 1 }, 0.25, Enum.EasingDirection.Out)
					if currentTab then
						currentTab.Sweep()
					end
					After(0.25, function()
						Settle()
						Shockwave()
					end)
				end)
			end)
		end
	end

	Connect(reopen.MouseButton1Click, function()
		SetHidden(false)
	end)

	Connect(minimize.MouseButton1Click, function()
		if not ready or transition then
			return
		end
		minimized = not minimized
		search.Visible = not minimized and not settingsOpen
		-- rotated lines ignore clipping, so hide the backdrop while minimised
		backdrop.layer.Visible = not minimized and particleAmount > 0
		Tween(main, { Size = minimized and UDim2.fromOffset(width, topHeight) or size }, 0.25)
		minimize.Text = minimized and '+' or '−'
	end)

	Connect(UserInputService.InputBegan, function(input, processed)
		if not processed and not listening and input.KeyCode == toggleKey then
			SetHidden(not hidden)
		end
	end)

	local function Filter()
		if not currentTab then
			return
		end
		local query = string.lower(search.Text)
		local visibleSections = {}
		for _, row in ipairs(currentTab.rows) do
			local match = query == '' or string.find(row.text, query, 1, true) ~= nil
			row.frame.Visible = match
			if match and row.section then
				visibleSections[row.section] = true
			end
		end
		for _, section in ipairs(currentTab.sections) do
			section.Visible = query == '' or visibleSections[section] == true
		end
	end
	Connect(search:GetPropertyChangedSignal('Text'), Filter)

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

	local allTab, lastElement
	local tabCount = 0

	function window:CreateTab(name, icon)
		local tab = {}
		tabCount = tabCount + 1
		local tabIndex = tabCount

		local button = Button(sidebar, UDim2.new(1, 0, 0, 34))
		button.BackgroundColor3 = White
		button.LayoutOrder = tabIndex
		button.ClipsDescendants = true
		Corner(button, 8)
		Create('UIGradient', {
			Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt),
			Transparency = NumberSequence.new(0.7, 0.96)
		}, button)
		Ripples(button, button)

		Connect(button:GetPropertyChangedSignal('AbsolutePosition'), function()
			if currentButton == button then
				MoveHighlight(false)
			end
		end)

		-- icon can be nothing (first letter), a symbol, an image id, or
		-- { icon = 'rbxassetid://123', changesColor = true } to follow the theme
		local image, changesColor = icon, false
		if type(icon) == 'table' then
			image, changesColor = icon.icon, icon.changesColor == true
		end
		if type(image) == 'number' or (type(image) == 'string' and string.match(image, '^%d+$')) then
			image = 'rbxassetid://' .. image
		end
		local isImage = type(image) == 'string' and string.find(image, '^rbx') ~= nil

		local badge = Box(button, UDim2.fromOffset(20, 20), UDim2.fromOffset(19, 17), Theme.Input, 6)
		badge.AnchorPoint = Vector2.new(0.5, 0.5)
		local badgePop = Create('UIScale', { Scale = 1 }, badge)
		local picture
		if isImage then
			-- pictures sit straight on the tab, without a square behind them
			badge.BackgroundTransparency = 1
			picture = Create('ImageLabel', {
				Size = UDim2.fromOffset(18, 18),
				Position = UDim2.fromOffset(1, 1),
				BackgroundTransparency = 1,
				ScaleType = Enum.ScaleType.Fit,
				Image = image,
				ImageColor3 = changesColor and Theme.Accent or White
			}, badge)
		else
			local mark = Label(badge, image or string.upper(string.sub(tostring(name or 'Tab'), 1, 1)), 11,
				changesColor and Theme.Accent or Theme.Text, Enum.Font.GothamBold)
			mark.TextXAlignment = Enum.TextXAlignment.Center
		end

		local caption = Label(button, name or 'Tab', 12, Theme.Muted)
		caption.Position = UDim2.fromOffset(37, 0)
		caption.Size = UDim2.new(1, -43, 1, 0)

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
		Create('UIListLayout', { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, page)
		Create('UIPadding', {
			PaddingTop = UDim.new(0, 4),
			PaddingLeft = UDim.new(0, 4),
			PaddingRight = UDim.new(0, 9),
			PaddingBottom = UDim.new(0, 8)
		}, page)

		local this = { rows = {}, sections = {} }

		-- light sweeps down the rows one after another
		function this.Sweep()
			if not effects then
				return
			end
			local shown = 0
			for _, row in ipairs(this.rows) do
				if not row.plain and row.frame.Visible then
					row.frame.BackgroundTransparency = 1
					task.delay(shown * 0.045, function()
						Tween(row.frame, { BackgroundTransparency = 0.14 }, 0.3)
						if row.frame.Parent then
							Shine(row.frame)
						end
					end)
					shown = shown + 1
					if shown >= 12 then
						break
					end
				end
			end
		end

		Connect(button.MouseEnter, function()
			if currentTab ~= this then
				Tween(button, { BackgroundTransparency = 0.6 })
				Tween(caption, { TextColor3 = Theme.Text })
			end
		end)
		Connect(button.MouseLeave, function()
			if currentTab ~= this then
				Tween(button, { BackgroundTransparency = 1 })
				Tween(caption, { TextColor3 = Theme.Muted })
			end
		end)

		function this.Deselect()
			page.Visible = false
			Tween(badge, { BackgroundColor3 = Theme.Input })
			if picture and changesColor then
				Tween(picture, { ImageColor3 = Theme.Accent })
			end
			Tween(button, { BackgroundTransparency = 1 })
			Tween(caption, { TextColor3 = Theme.Muted })
		end

		local function Select()
			if CloseSettings then
				CloseSettings()
			end
			if currentTab == this then
				return
			end
			if currentTab then
				currentTab.Deselect()
			end
			currentTab = this
			search.Text = ''
			Filter()
			page.Visible = true
			page.Position = UDim2.fromOffset(0, 10)
			Tween(page, { Position = UDim2.new() }, 0.22)
			Tween(button, { BackgroundTransparency = 1 })
			Tween(caption, { TextColor3 = Theme.Text })
			currentButton = button
			-- tinted symbols keep a dark badge so they stay visible
			Tween(badge, { BackgroundColor3 = (changesColor and not picture) and Theme.Input or Theme.Accent })
			if picture and changesColor then
				Tween(picture, { ImageColor3 = Theme.AccentAlt })
			end
			MoveHighlight(highlight.Visible)
			if effects then
				badgePop.Scale = 0.55
				Tween(badgePop, { Scale = 1 }, 0.35, Enum.EasingStyle.Back)
					this.Sweep()
			end
		end

		Connect(button.MouseButton1Click, Select)
		if not currentTab then
			Select()
		end

		local order = 0
		local currentSection

		local function CreateElement(elementHeight, searchText, plain)
			order = order + 1
			local frame = Box(page, UDim2.new(1, 0, 0, elementHeight), nil, Theme.Element, 12)
			Create('UIGradient', {
				Rotation = 90,
				Color = ColorSequence.new(White, Color3.fromRGB(212, 212, 212))
			}, frame)
			frame.ClipsDescendants = true
			frame.LayoutOrder = order
			-- slightly see-through so the particles show behind it
			frame.BackgroundTransparency = 0.14
			local outline = Stroke(frame, Theme.Border, 0.45)
			local accentBar
			if not plain then
				accentBar = Box(frame, UDim2.fromOffset(3, 0), UDim2.fromOffset(0, elementHeight / 2), White, 3)
				accentBar.AnchorPoint = Vector2.new(0, 0.5)
				Gradient(accentBar).Rotation = 90
			end
			lastElement = frame
			if not plain then
				Connect(frame.MouseEnter, function()
					if not effects then
						return
					end
					spotlight.Parent = frame
					spotlight.Visible = false
				end)
				Connect(frame.InputChanged, function(input)
					if effects and spotlight.Parent == frame and scale.Scale > 0
						and input.UserInputType == Enum.UserInputType.MouseMovement then
						local offset = (Vector2.new(input.Position.X, input.Position.Y)
							- frame.AbsolutePosition) / scale.Scale
						spotlight.Position = UDim2.fromOffset(offset.X, offset.Y)
						spotlight.Visible = true
					end
				end)
				Connect(frame.MouseLeave, function()
					if spotlight.Parent == frame then
						spotlight.Visible = false
					end
				end)
			end
			table.insert(this.rows, {
				frame = frame,
				section = currentSection,
				plain = plain,
				text = string.lower(tostring(searchText or ''))
			})
			if not plain then
				Connect(frame.InputBegan, function(input)
					if effects and IsPress(input) then
						Tween(outline, { Thickness = 2.5, Transparency = 0 }, 0.08)
					end
				end)
				Connect(frame.InputEnded, function(input)
					if IsPress(input) then
						Tween(outline, { Thickness = 1 }, 0.35, Enum.EasingStyle.Back)
					end
				end)
			end
			Connect(frame.MouseEnter, function()
				Tween(frame, { BackgroundColor3 = Theme.Hover })
				Tween(outline, { Transparency = 0.35, Color = Theme.Accent })
				if accentBar then
					Tween(accentBar, { Size = UDim2.fromOffset(3, elementHeight - 20) })
				end
			end)
			Connect(frame.MouseLeave, function()
				Tween(frame, { BackgroundColor3 = Theme.Element })
				Tween(outline, { Transparency = 0.45, Color = Theme.Border })
				if accentBar then
					Tween(accentBar, { Size = UDim2.fromOffset(3, 0) })
				end
			end)
			return frame
		end

		-- Name (and optional description) on the left of a row
		local function Heading(frame, config, fallback, rightSpace)
			local label = Label(frame, config.Name or fallback, 13)
			label.Position = UDim2.fromOffset(14, config.Description and 9 or 0)
			label.Size = UDim2.new(1, -14 - rightSpace, 0, config.Description and 18 or 42)
			if config.Description then
				local description = Label(frame, config.Description, 12, Theme.Muted, Enum.Font.Gotham)
				description.Position = UDim2.fromOffset(14, 28)
				description.Size = UDim2.new(1, -14 - rightSpace, 0, 16)
			end
			return label, config.Description and 52 or 42
		end

		local function Words(config)
			return (config.Name or '') .. ' ' .. (config.Description or '')
		end

		local function SaveKey(config, kind)
			if config.Save == false then
				return nil
			end
			return config.Flag or (tostring(name) .. '/' .. kind .. '/' .. tostring(config.Name or kind))
		end

		local function Restore(callback, value)
			if callback then
				task.defer(callback, value)
			end
		end

		function tab:CreateSection(text)
			order = order + 1
			local section = Label(page, text or 'Section', 13, Theme.Accent, Enum.Font.GothamBlack)
			section.Size = UDim2.new(1, 0, 0, 24)
			section.LayoutOrder = order
			section.TextYAlignment = Enum.TextYAlignment.Bottom
			local underline = Box(section, UDim2.new(0, 46, 0, 2), UDim2.new(0, 0, 1, 2), White, 2)
			Create('UIGradient', {
				Color = ColorSequence.new(Theme.Accent, Theme.AccentAlt),
				Transparency = NumberSequence.new(0, 1)
			}, underline)
			currentSection = section
			lastElement = section
			table.insert(this.sections, section)
		end

		function tab:CreateLabel(config)
			if type(config) ~= 'table' then
				config = { Text = config }
			end
			local frame = CreateElement(36, config.Text, true)
			frame.AutomaticSize = Enum.AutomaticSize.Y
			local label = Label(frame, tostring(config.Text or ''), 12, Theme.Muted, Enum.Font.Gotham)
			label.Size = UDim2.new(1, 0, 0, 36)
			label.AutomaticSize = Enum.AutomaticSize.Y
			label.TextWrapped = true
			label.TextTruncate = Enum.TextTruncate.None
			Create('UIPadding', {
				PaddingLeft = UDim.new(0, 14),
				PaddingRight = UDim.new(0, 14),
				PaddingTop = UDim.new(0, 4),
				PaddingBottom = UDim.new(0, 4)
			}, label)
			local group = JoinGroup(config, label.Text, function(value)
				label.Text = value
			end)
			label.Text = group.value
			local control = {}
			function control:Set(value)
				Broadcast(group, nil, tostring(value))
			end
			return Shareable(control, 'CreateLabel', config, group, nil)
		end

		function tab:CreateToggle(config)
			config = config or {}
			local key = SaveKey(config, 'Toggle')
			local value = config.Default or false
			local restored = false
			if key and type(settings[key]) == 'boolean' then
				value, restored = settings[key], true
			end
			if config.Linked then
				value, restored = config.Linked.value, false
			end

			local frame = CreateElement(config.Description and 52 or 42, Words(config))
			Heading(frame, config, 'Toggle', 62)
			local switch = Box(frame, UDim2.fromOffset(38, 20), UDim2.new(1, -50, 0.5, -10),
				value and Theme.Accent or Theme.Input, 20)
			local glowFill = Box(switch, UDim2.fromScale(1, 1), nil, White, 20)
			glowFill.BackgroundTransparency = value and 0 or 1
			Gradient(glowFill)
			local switchGlow = Stroke(switch, Theme.Accent, value and 0.6 or 1)
			switchGlow.Thickness = 3
			local knob = Box(switch, UDim2.fromOffset(14, 14), UDim2.fromOffset(value and 21 or 3, 3), White, 20)
			knob.ZIndex = 2
			local hitbox = Button(frame)
			Ripples(hitbox, frame)

			local function Show(newValue)
				value = newValue and true or false
				Tween(switch, { BackgroundColor3 = value and Theme.Accent or Theme.Input })
				Tween(glowFill, { BackgroundTransparency = value and 0 or 1 })
				Tween(switchGlow, { Transparency = value and 0.6 or 1 })
				Tween(knob, { Size = UDim2.fromOffset(21, 14),
					Position = UDim2.fromOffset(value and 14 or 3, 3) }, 0.1)
				task.delay(0.1, function()
					Tween(knob, { Size = UDim2.fromOffset(14, 14),
						Position = UDim2.fromOffset(value and 21 or 3, 3) }, 0.3, Enum.EasingStyle.Back)
				end)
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
				if value and effects then
					Burst(frame, UDim2.new(1, -31, 0.5, 0))
				end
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
			local frame = CreateElement(config.Description and 52 or 42, Words(config))
			local flash = Box(frame, UDim2.fromScale(1, 1), nil, Theme.Accent, 9)
			flash.BackgroundTransparency = 1
			Heading(frame, config, 'Button', 44)
			local arrow = Label(frame, '›', 22, Theme.Accent)
			arrow.Position = UDim2.new(1, -26, 0, -1)
			arrow.Size = UDim2.new(0, 14, 1, 0)

			local hitbox = Button(frame)
			Ripples(hitbox, frame)
			Connect(hitbox.MouseEnter, function()
				Tween(arrow, { Position = UDim2.new(1, -20, 0, -1) }, 0.25, Enum.EasingStyle.Back)
			end)
			Connect(hitbox.MouseLeave, function()
				Tween(arrow, { Position = UDim2.new(1, -26, 0, -1) })
			end)
			Connect(hitbox.MouseButton1Click, function()
				if effects then
					Burst(frame, UDim2.new(1, -20, 0.5, 0))
				end
				flash.BackgroundTransparency = 0.7
				Tween(flash, { BackgroundTransparency = 1 }, 0.4)
				Run(config.Callback)
			end)
			-- a group (even an empty one) marks shared copies, so they are not copied twice
			return Shareable({}, 'CreateButton', config, config.Linked or { shows = {} }, nil)
		end

		function tab:CreateTextbox(config)
			config = config or {}
			local key = SaveKey(config, 'Textbox')
			local restored = key ~= nil and type(settings[key]) == 'string'
			local top = config.Description and 50 or 32
			local frame = CreateElement(top + 38, Words(config))
			local label = Heading(frame, config, 'Textbox', 14)
			if not config.Description then
				label.Size = UDim2.new(1, -28, 0, 32)
			end

			local input = Input(frame, UDim2.new(1, -24, 0, 28), UDim2.fromOffset(12, top),
				restored and settings[key] or config.Default or '')
			input.PlaceholderText = config.Placeholder or 'Enter text'
			input.TextXAlignment = Enum.TextXAlignment.Left
			Create('UIPadding', { PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9) }, input)
			if config.Linked then
				input.Text, restored = config.Linked.value, false
			end

			local function Show(text)
				input.Text = text
			end
			local group = JoinGroup(config, input.Text, Show)

			local function Commit()
				Broadcast(group, Show, input.Text)
				Remember(key, input.Text)
			end
			Connect(input.FocusLost, function()
				Commit()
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
				Commit()
			end
			return Shareable(control, 'CreateTextbox', config, group, key)
		end

		function tab:CreateSlider(config)
			config = config or {}
			local minimum = config.Min or 0
			local maximum = config.Max or 100
			local range = math.max(maximum - minimum, 0.0001)
			-- wide whole-number sliders step by 1, everything else by 0.01
			local whole = range > 10 and minimum % 1 == 0 and maximum % 1 == 0 and (config.Default or 0) % 1 == 0
			local step = config.Increment or (whole and 1 or 0.01)
			local value = math.clamp(config.Default or minimum, minimum, maximum)
			local key = SaveKey(config, 'Slider')
			local restored = false
			if key and type(settings[key]) == 'number' then
				value, restored = math.clamp(settings[key], minimum, maximum), true
			end
			if config.Linked then
				value, restored = config.Linked.value, false
			end

			local top = config.Description and 48 or 32
			local frame = CreateElement(top + 24, Words(config))
			local label = Heading(frame, config, 'Slider', 90)
			if not config.Description then
				label.Size = UDim2.new(1, -104, 0, 34)
			end

			local function Format(number)
				return tostring(number) .. (config.Suffix or '')
			end
			local number = Input(frame, UDim2.fromOffset(64, 22), UDim2.new(1, -76, 0, 7), Format(value))
			number.TextColor3 = Theme.Accent
			number.Font = Enum.Font.GothamBold
			number.BackgroundColor3 = Theme.Input
			number:FindFirstChildOfClass('UICorner').CornerRadius = UDim.new(1, 0)

			local hitbox = Button(frame, UDim2.new(1, -28, 0, 20), UDim2.fromOffset(14, top))
			local bar = Box(hitbox, UDim2.new(1, 0, 0, 8), UDim2.new(0, 0, 0.5, -4), Theme.Input, 8)
			local fill = Box(bar, UDim2.fromScale((value - minimum) / range, 1), nil, White, 6)
			Gradient(fill)
			local knob = Box(bar, UDim2.fromOffset(14, 14), UDim2.fromScale((value - minimum) / range, 0.5), White, 14)
			knob.AnchorPoint = Vector2.new(0.5, 0.5)
			local knobGlow = Stroke(knob, Theme.Accent, 0)
			knobGlow.Thickness = 3

			local function Show(newValue)
				value = newValue
				local percent = (value - minimum) / range
				Tween(fill, { Size = UDim2.fromScale(percent, 1) }, 0.12, Enum.EasingStyle.Quad)
				Tween(knob, { Position = UDim2.fromScale(percent, 0.5) }, 0.12, Enum.EasingStyle.Quad)
				number.Text = Format(value)
			end
			local group = JoinGroup(config, value, Show)

			local function Set(newValue, onlyIfChanged)
				newValue = tonumber(newValue)
				if not newValue then
					number.Text = Format(value)
					return
				end
				newValue = minimum + math.floor((newValue - minimum) / step + 0.5) * step
				newValue = math.clamp(math.floor(newValue * 10000 + 0.5) / 10000, minimum, maximum)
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
				local percent = math.clamp((input.Position.X - bar.AbsolutePosition.X)
					/ math.max(bar.AbsoluteSize.X, 1), 0, 1)
				Set(minimum + (maximum - minimum) * percent, true)
			end
			Draggable(hitbox, function(input)
				page.ScrollingEnabled = false
				Tween(knob, { Size = UDim2.fromOffset(18, 18) })
				Tween(knobGlow, { Thickness = 6, Transparency = 0.7 })
				Tween(number, { TextSize = 15 }, 0.2, Enum.EasingStyle.Back)
				Update(input)
			end, Update, function()
				page.ScrollingEnabled = true
				Tween(knob, { Size = UDim2.fromOffset(14, 14) })
				Tween(knobGlow, { Thickness = 3, Transparency = 0 })
				Tween(number, { TextSize = 12 })
			end)
			Connect(number.FocusLost, function()
				Set((string.match(number.Text, '%-?%d*%.?%d+')))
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

		-- config.Multi = true lets several options be picked (value is then a list)
		function tab:CreateDropdown(config)
			config = config or {}
			local multi = config.Multi == true
			local values = config.Options or {}
			local key = SaveKey(config, 'Dropdown')
			local restored = false
			local selected = config.Default or (not multi and values[1]) or nil
			if multi then
				selected = type(selected) == 'table' and table.clone(selected) or {}
			end

			local stored = key and settings[key]
			if multi and type(stored) == 'table' then
				selected, restored = table.clone(stored), true
			elseif not multi and stored ~= nil and table.find(values, stored) then
				selected, restored = stored, true
			end

			local group = config.Linked or { value = selected, shows = {}, options = values }
			if config.Linked then
				selected, values, restored = group.value, group.options, false
			end

			local headerHeight = config.Description and 52 or 42
			local frame = CreateElement(headerHeight, Words(config))
			local header = Button(frame, UDim2.new(1, 0, 0, headerHeight))
			Ripples(header, frame)
			local label = Heading(header, config, 'Dropdown', 190)
			label.TextTruncate = Enum.TextTruncate.AtEnd

			local current = Label(header, '', 12, Theme.Accent)
			current.Position = UDim2.new(1, -184, 0, 0)
			current.Size = UDim2.new(0, 150, 1, 0)
			current.TextXAlignment = Enum.TextXAlignment.Right
			local arrow = Label(header, '▼', 9, Theme.Muted)
			arrow.Position = UDim2.new(1, -28, 0, 0)
			arrow.Size = UDim2.new(0, 16, 1, 0)
			arrow.TextXAlignment = Enum.TextXAlignment.Center

			local list = Create('ScrollingFrame', {
				Position = UDim2.fromOffset(8, headerHeight),
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ScrollBarThickness = 2,
				ScrollBarImageColor3 = Theme.Accent
			}, frame)
			Create('UIListLayout', { SortOrder = Enum.SortOrder.LayoutOrder }, list)

			local open = false
			local items = {}
			local function ListHeight()
				return math.min(#values, 5) * 30
			end
			local function SetOpen(state)
				open = state
				Tween(frame, { Size = UDim2.new(1, 0, 0, headerHeight + (open and ListHeight() + 8 or 0)) })
				Tween(arrow, { Rotation = open and 180 or 0 })
			end

			local function IsSelected(option)
				if multi then
					return table.find(selected, option) ~= nil
				end
				return selected == option
			end

			local function Show(value)
				selected = value
				if multi then
					local names = {}
					for _, option in ipairs(selected) do
						table.insert(names, tostring(option))
					end
					current.Text = #names > 0 and table.concat(names, ', ') or 'None'
				else
					current.Text = selected ~= nil and tostring(selected) or 'Select'
				end
				for option, item in pairs(items) do
					item.TextColor3 = IsSelected(option) and Theme.Accent or Theme.Text
					item.BackgroundTransparency = IsSelected(option) and 0.4 or 1
				end
			end

			local function Choose(value)
				Show(value)
				Broadcast(group, Show, value)
				Remember(key, value)
				Run(config.Callback, value)
			end

			local function Build()
				values = group.options
				for _, item in pairs(items) do
					item:Destroy()
				end
				items = {}
				list.Size = UDim2.new(1, -16, 0, ListHeight())
				list.CanvasSize = UDim2.fromOffset(0, #values * 30)
				for index, option in ipairs(values) do
					local item = Button(list, UDim2.new(1, -6, 0, 30))
					item.BackgroundColor3 = Theme.Input
					item.Text = tostring(option)
					item.TextSize = 12
					item.Font = Enum.Font.Gotham
					item.LayoutOrder = index
					Corner(item, 6)
					items[option] = item
					item.MouseButton1Click:Connect(function()
						if multi then
							local nextValue = table.clone(selected)
							local found = table.find(nextValue, option)
							if found then
								table.remove(nextValue, found)
							else
								table.insert(nextValue, option)
							end
							Choose(nextValue)
						else
							SetOpen(false)
							Choose(option)
						end
					end)
				end
				Show(group.value)
			end

			table.insert(group.shows, Show)
			group.builds = group.builds or {}
			table.insert(group.builds, Build)
			Build()

			if restored then
				Restore(config.Callback, selected)
			end
			Connect(header.MouseButton1Click, function()
				SetOpen(not open)
			end)

			local control = {}
			function control:Get()
				return multi and table.clone(selected) or selected
			end
			function control:Set(value)
				if multi and type(value) == 'table' then
					Choose(table.clone(value))
				elseif not multi and table.find(group.options, value) then
					Choose(value)
				end
			end
			-- replace the list at runtime, e.g. when the player list changes
			function control:SetOptions(newOptions)
				group.options = table.clone(newOptions)
				-- drop choices that no longer exist
				if multi then
					local kept = {}
					for _, option in ipairs(group.value) do
						if table.find(group.options, option) then
							table.insert(kept, option)
						end
					end
					group.value = kept
				elseif not table.find(group.options, group.value) then
					group.value = group.options[1]
				end
				for _, build in ipairs(group.builds) do
					build()
				end
				SetOpen(false)
			end
			return Shareable(control, 'CreateDropdown', config, group, key)
		end

		function tab:CreateKeybind(config)
			config = config or {}
			local key = SaveKey(config, 'Keybind')
			local value = config.Default and config.Default.Name or 'None'
			if key and type(settings[key]) == 'string' then
				value = settings[key]
			end
			if config.Linked then
				value = config.Linked.value
			end

			local frame = CreateElement(config.Description and 52 or 42, Words(config))
			Heading(frame, config, 'Keybind', 110)
			local button = Button(frame, UDim2.fromOffset(84, 24), UDim2.new(1, -96, 0.5, -12))
			button.BackgroundTransparency = 0
			button.BackgroundColor3 = Theme.Input
			button.TextColor3 = Theme.Text
			button.TextSize = 11
			button.Font = Enum.Font.GothamBold
			Corner(button, 6)

			local waiting = false
			local function Show(newValue)
				value = newValue
				button.Text = value
			end
			Show(value)
			local group = JoinGroup(config, value, Show)

			local function Set(newValue)
				Show(newValue)
				Broadcast(group, Show, value)
				Remember(key, value)
				Run(config.Changed, value)
			end

			Connect(button.MouseButton1Click, function()
				waiting, listening = true, true
				button.Text = 'Press a key'
			end)

			Connect(UserInputService.InputBegan, function(input, processed)
				if waiting then
					if input.UserInputType == Enum.UserInputType.Keyboard then
						waiting = false
						-- wait a frame so the same press does not also trigger anything
						task.defer(function()
							listening = false
						end)
						local pressed = input.KeyCode.Name
						if pressed == 'Escape' then
							Show(value)
						else
							Set(pressed == 'Backspace' and 'None' or pressed)
						end
					end
				elseif not config.Linked and not processed and not listening and input.KeyCode.Name == group.value then
					Run(config.Callback)
				end
			end)

			local control = {}
			function control:Get()
				return value
			end
			function control:Set(keyCode)
				Set(typeof(keyCode) == 'EnumItem' and keyCode.Name or tostring(keyCode))
			end
			return Shareable(control, 'CreateKeybind', config, group, key)
		end

		function tab:CreateColorPicker(config)
			config = config or {}
			local key = SaveKey(config, 'Color')
			local value = config.Default or Theme.Accent
			local restored = false
			if key and FromHex(settings[key]) then
				value, restored = FromHex(settings[key]), true
			end
			if config.Linked then
				value, restored = config.Linked.value, false
			end

			local headerHeight = config.Description and 52 or 42
			local frame = CreateElement(headerHeight, Words(config))
			local header = Button(frame, UDim2.new(1, 0, 0, headerHeight))
			Ripples(header, frame)
			Heading(header, config, 'Color', 70)
			local swatch = Box(header, UDim2.fromOffset(38, 20), UDim2.new(1, -50, 0.5, -10), value, 6)
			Stroke(swatch, White, 0.75)

			-- square: saturation across, brightness down
			local square = Button(frame, UDim2.new(1, -24, 0, 90), UDim2.fromOffset(12, headerHeight))
			square.BackgroundTransparency = 0
			Corner(square, 7)
			local saturation = Create('UIGradient', {}, square)
			local shade = Box(square, UDim2.fromScale(1, 1), nil, Color3.new(0, 0, 0), 7)
			Create('UIGradient', { Rotation = 90, Transparency = NumberSequence.new(1, 0) }, shade)
			local cursor = Box(square, UDim2.fromOffset(10, 10), nil, White, 10)
			cursor.AnchorPoint = Vector2.new(0.5, 0.5)
			Stroke(cursor, Color3.new(0, 0, 0))

			local hueBar = Button(frame, UDim2.new(1, -24, 0, 12), UDim2.fromOffset(12, headerHeight + 100))
			hueBar.BackgroundTransparency = 0
			hueBar.BackgroundColor3 = White
			Corner(hueBar, 6)
			local points = {}
			for index = 0, 6 do
				table.insert(points, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV(index / 6, 1, 1)))
			end
			Create('UIGradient', { Color = ColorSequence.new(points) }, hueBar)
			local hueCursor = Box(hueBar, UDim2.fromOffset(4, 16), nil, White, 2)
			hueCursor.AnchorPoint = Vector2.new(0.5, 0.5)
			Stroke(hueCursor, Color3.new(0, 0, 0))

			local hue, sat, bright = Color3.toHSV(value)
			local function Paint()
				swatch.BackgroundColor3 = value
				saturation.Color = ColorSequence.new(White, Color3.fromHSV(hue, 1, 1))
				cursor.Position = UDim2.fromScale(sat, 1 - bright)
				hueCursor.Position = UDim2.fromScale(hue, 0.5)
			end
			local function Show(color)
				value = color
				hue, sat, bright = Color3.toHSV(color)
				Paint()
			end
			Paint()
			table.insert(repaints, Paint)
			local group = JoinGroup(config, value, Show)

			local function Commit()
				Broadcast(group, Show, value)
				Remember(key, ToHex(value))
				Run(config.Callback, value)
			end
			local function FromHSV()
				value = Color3.fromHSV(hue, sat, bright)
				Paint()
				Commit()
			end

			local function Picker(handle, apply)
				local function Update(input)
					local x = (input.Position.X - handle.AbsolutePosition.X) / math.max(handle.AbsoluteSize.X, 1)
					local y = (input.Position.Y - handle.AbsolutePosition.Y) / math.max(handle.AbsoluteSize.Y, 1)
					apply(math.clamp(x, 0, 1), math.clamp(y, 0, 1))
					FromHSV()
				end
				Draggable(handle, function(input)
					page.ScrollingEnabled = false
					Update(input)
				end, Update, function()
					page.ScrollingEnabled = true
				end)
			end
			Picker(square, function(x, y)
				sat, bright = x, 1 - y
			end)
			Picker(hueBar, function(x)
				hue = x
			end)

			local open = false
			Connect(header.MouseButton1Click, function()
				open = not open
				Tween(frame, { Size = UDim2.new(1, 0, 0, headerHeight + (open and 122 or 0)) })
			end)
			if restored then
				Restore(config.Callback, value)
			end

			local control = {}
			function control:Get()
				return value
			end
			function control:Set(color)
				Show(color)
				Commit()
			end
			return Shareable(control, 'CreateColorPicker', config, group, key)
		end

		if allTab then
			local added = 0
			for _, method in ipairs({ 'CreateToggle', 'CreateButton', 'CreateTextbox', 'CreateSlider',
				'CreateDropdown', 'CreateKeybind', 'CreateColorPicker' }) do
				local original = tab[method]
				tab[method] = function(self, config)
					config = config or {}
					local control = original(self, config)
					if not config.Linked and config.All ~= false then
						if added == 0 then
							allTab:CreateSection(name)
							lastElement.LayoutOrder = tabIndex * 1000
						end
						added = added + 1
						control:Share(allTab)
						lastElement.LayoutOrder = tabIndex * 1000 + added
						Filter()
					end
					return control
				end
			end
		end

		return tab
	end

	-- ============ Vanta Settings (click the profile picture) ============

	local function SavePref(key, value)
		prefs[key] = value
		Remember('__vanta', prefs)
	end

	local function Retheme(palette)
		local old = table.clone(Theme)
		ApplyPalette(palette)
		local map = {}
		for key, color in pairs(old) do
			map[ToHex(color)] = Theme[key]
		end

		local function Swap(object, property)
			local replacement = map[ToHex(object[property])]
			if replacement then
				object[property] = replacement
			end
		end

		local function Recolor(object)
			if object:GetAttribute('VantaKeep') then
				return
			end
			if object:IsA('GuiObject') then
				Swap(object, 'BackgroundColor3')
				if object:IsA('TextLabel') or object:IsA('TextButton') or object:IsA('TextBox') then
					Swap(object, 'TextColor3')
				end
				if object:IsA('TextBox') then
					Swap(object, 'PlaceholderColor3')
				end
				if object:IsA('ScrollingFrame') then
					Swap(object, 'ScrollBarImageColor3')
				end
			end
			if object:IsA('ImageLabel') then
				Swap(object, 'ImageColor3')
			end
			if object:IsA('UIStroke') then
				Swap(object, 'Color')
			elseif object:IsA('UIGradient') then
				local points = {}
				for _, point in ipairs(object.Color.Keypoints) do
					table.insert(points, ColorSequenceKeypoint.new(point.Time, map[ToHex(point.Value)] or point.Value))
				end
				object.Color = ColorSequence.new(points)
			end
		end

		for _, object in ipairs(gui:GetDescendants()) do
			Recolor(object)
		end
		-- the spotlight may not be parented to a row right now
		for _, object in ipairs(spotlight:GetDescendants()) do
			Recolor(object)
		end
		for _, repaint in ipairs(repaints) do
			repaint()
		end
		backdrop.SetEffect(effectName)
	end

	local panel = Create('ScrollingFrame', {
		Size = content.Size,
		Position = content.Position,
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = Theme.Accent,
		CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false
	}, body)
	Create('UIListLayout', { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, panel)
	Create('UIPadding', {
		PaddingTop = UDim.new(0, 4),
		PaddingLeft = UDim.new(0, 4),
		PaddingRight = UDim.new(0, 9),
		PaddingBottom = UDim.new(0, 8)
	}, panel)

	local refreshers = {}
	local function Refresh()
		for _, refresh in ipairs(refreshers) do
			refresh()
		end
	end

	local function Card(order, cardHeight)
		local card = Box(panel, UDim2.new(1, 0, 0, cardHeight), nil, Theme.Element, 9)
		card.BackgroundTransparency = 0.15
		card.LayoutOrder = order
		card.ClipsDescendants = true
		Stroke(card)
		return card
	end

	local function TextButtonIn(parent, text, size, position)
		local button = Button(parent, size, position)
		button.BackgroundTransparency = 0
		button.BackgroundColor3 = Theme.Input
		button.Text = text
		button.TextColor3 = Theme.Text
		button.TextSize = 11
		button.Font = Enum.Font.GothamBold
		Corner(button, 7)
		Ripples(button, button)
		button.ClipsDescendants = true
		return button
	end

	local header = Box(panel, UDim2.new(1, 0, 0, 30), nil, false)
	header.LayoutOrder = 1
	local heading = Label(header, 'Vanta Settings', 15, Theme.Text, Enum.Font.GothamBlack)
	heading.Position = UDim2.fromOffset(4, 0)

	-- theme cards
	local themeCard = Card(2, 34 + math.ceil(#PresetOrder / 3) * 40)
	local themeTitle = Label(themeCard, 'Theme', 12, Theme.Muted, Enum.Font.GothamBold)
	themeTitle.Position = UDim2.fromOffset(12, 6)
	themeTitle.Size = UDim2.new(1, -24, 0, 20)
	local grid = Box(themeCard, UDim2.new(1, -20, 1, -38), UDim2.fromOffset(10, 30), false)
	Create('UIGridLayout', {
		CellSize = UDim2.new(1 / 3, -5, 0, 34),
		CellPadding = UDim2.fromOffset(6, 6),
		SortOrder = Enum.SortOrder.LayoutOrder
	}, grid)

	for index, name in ipairs(PresetOrder) do
		local palette = Presets[name]
		local choice = TextButtonIn(grid, '')
		choice.LayoutOrder = index
		local outline = Stroke(choice, Theme.Accent, 1)
		outline.Thickness = 1.5

		local preview = Box(choice, UDim2.fromOffset(22, 22), UDim2.fromOffset(6, 6), White, 22)
		preview:SetAttribute('VantaKeep', true)
		Create('UIGradient', {
			Color = ColorSequence.new(palette.Accent, palette.AccentAlt),
			Rotation = 45
		}, preview):SetAttribute('VantaKeep', true)

		local caption = Label(choice, name, 11, Theme.Text, Enum.Font.GothamBold)
		caption.Position = UDim2.fromOffset(35, 3)
		caption.Size = UDim2.new(1, -38, 0, 15)
		local effectCaption = Label(choice, ThemeEffects[name], 9, Theme.Muted, Enum.Font.Gotham)
		effectCaption.Position = UDim2.fromOffset(35, 18)
		effectCaption.Size = UDim2.new(1, -38, 0, 12)

		table.insert(refreshers, function()
			outline.Transparency = prefs.theme == name and 0 or 1
		end)
		Connect(choice.MouseButton1Click, function()
			effectName = ThemeEffects[name]
			Retheme(palette)
			SavePref('theme', name)
			Refresh()
			Shockwave()
		end)
	end

	-- a row with a title and a few options on the right
	local function Choices(order, title, list, get, set)
		local card = Card(order, 42)
		local label = Label(card, title, 12)
		label.Position = UDim2.fromOffset(12, 0)
		label.Size = UDim2.new(0, 130, 1, 0)
		for index, info in ipairs(list) do
			local choice = TextButtonIn(card, info[1], UDim2.fromOffset(56, 26),
				UDim2.new(1, -10 - (#list - index + 1) * 60 + 4, 0, 8))
			table.insert(refreshers, function()
				choice.BackgroundColor3 = get() == info[2] and Theme.Accent or Theme.Input
			end)
			Connect(choice.MouseButton1Click, function()
				set(info[2])
				Refresh()
			end)
		end
	end

	local function SetParticles(amount)
		particleAmount = amount
		backdrop.SetAmount(amount)
		backdrop.layer.Visible = amount > 0 and not minimized
	end

	local function SetEffects(state)
		effects = state
		if not state then
			spotlight.Visible = false
		end
	end

	local function SetSize(value)
		userScale = value
		scale.Scale = FitScale()
	end

	Choices(3, 'Particles', { { 'Off', 0 }, { 'Low', 14 }, { 'Normal', 30 }, { 'High', 50 } }, function()
		return particleAmount
	end, function(amount)
		SetParticles(amount)
		SavePref('particles', amount)
	end)

	Choices(4, 'Cursor light', { { 'Off', false }, { 'On', true } }, function()
		return trailOn
	end, function(state)
		trailOn = state
		backdrop.SetCursor(state)
		SavePref('trail', state)
	end)

	Choices(5, 'Click effects', { { 'Off', false }, { 'On', true } }, function()
		return effects
	end, function(state)
		SetEffects(state)
		SavePref('effects', state)
	end)

	Choices(6, 'Menu size', { { 'Small', 0.85 }, { 'Normal', 1 }, { 'Large', 1.15 } }, function()
		return userScale
	end, function(value)
		SetSize(value)
		SavePref('size', value)
	end)

	-- menu key
	local defaultKey = toggleKey
	if type(prefs.key) == 'string' then
		pcall(function()
			toggleKey = Enum.KeyCode[prefs.key]
		end)
	end
	local keyCard = Card(7, 42)
	local keyLabel = Label(keyCard, 'Menu key', 12)
	keyLabel.Position = UDim2.fromOffset(12, 0)
	keyLabel.Size = UDim2.new(0, 130, 1, 0)
	local keyButton = TextButtonIn(keyCard, toggleKey.Name, UDim2.fromOffset(100, 26), UDim2.new(1, -110, 0, 8))
	local waitingForKey = false
	Connect(keyButton.MouseButton1Click, function()
		waitingForKey, listening = true, true
		keyButton.Text = 'Press a key'
	end)
	Connect(UserInputService.InputBegan, function(input)
		if waitingForKey and input.UserInputType == Enum.UserInputType.Keyboard then
			waitingForKey = false
			task.defer(function()
				listening = false
			end)
			if input.KeyCode.Name ~= 'Escape' then
				toggleKey = input.KeyCode
				SavePref('key', toggleKey.Name)
			end
			keyButton.Text = toggleKey.Name
		end
	end)

	local reset = TextButtonIn(panel, 'Reset to defaults', UDim2.new(1, 0, 0, 32))
	reset.LayoutOrder = 8
	Connect(reset.MouseButton1Click, function()
		table.clear(prefs)
		Remember('__vanta', prefs)
		effectName = defaultEffect
		Retheme(basePalette)
		SetParticles(defaultParticles)
		SetEffects(animated)
		SetSize(1)
		trailOn = animated
		backdrop.SetCursor(trailOn)
		toggleKey = defaultKey
		keyButton.Text = toggleKey.Name
		Refresh()
	end)

	-- divider, then the Discord invite
	local divide = Box(panel, UDim2.new(1, 0, 0, 13), nil, false)
	divide.LayoutOrder = 9
	Box(divide, UDim2.new(1, -16, 0, 1), UDim2.new(0, 8, 0.5, 0), Theme.Border)

	local discord = TextButtonIn(panel, 'Join our Discord', UDim2.new(1, 0, 0, 36))
	discord.LayoutOrder = 10
	discord.TextSize = 12
	discord.BackgroundColor3 = Color3.fromRGB(88, 101, 242)

	local discordLogo = 'rbxassetid://7948857489'
	local textWidth = game:GetService('TextService'):GetTextSize(discord.Text, discord.TextSize,
		discord.Font, Vector2.new(1000, 36)).X
	Create('ImageLabel', {
		Size = UDim2.fromOffset(18, 18),
		Position = UDim2.new(0.5, textWidth / 2 + 6, 0.5, -9),
		BackgroundTransparency = 1,
		ScaleType = Enum.ScaleType.Fit,
		Image = discordLogo
	}, discord)

	local joining = false
	Connect(discord.MouseButton1Click, function()
		if joining then
			return
		end
		joining = true

		local code = 'DgGB4CTnd9'
		local link = 'https://discord.gg/' .. code
		local clipboard = setclipboard or toclipboard
		local copied = clipboard ~= nil and pcall(clipboard, link)

		local opened = false
		local send = request or http_request or (syn and syn.request) or (http and http.request)
		if send then
			local body = HttpService:JSONEncode({
				cmd = 'INVITE_BROWSER',
				args = { code = code },
				nonce = HttpService:GenerateGUID(false)
			})
			-- Discord listens on the first free port in this range
			for port = 6463, 6472 do
				local ok, response = pcall(send, {
					Url = 'http://127.0.0.1:' .. port .. '/rpc?v=1',
					Method = 'POST',
					Headers = { ['Content-Type'] = 'application/json', Origin = 'https://discord.com' },
					Body = body
				})
				if ok and type(response) == 'table' and response.StatusCode == 200 then
					opened = true
					break
				end
			end
		end

		window:Message({
			Title = 'Discord',
			Text = opened and 'Check your Discord app to accept the invite'
				or copied and 'Invite link copied, paste it into your browser'
				or 'Join at ' .. link,
			Type = opened and 'success' or 'warning',
			Duration = 6
		})
		joining = false
	end)

	-- the profile card opens and closes the page
	local profileButton = Button(profile)
	profileButton.ZIndex = 3
	local profileOutline = Stroke(avatar, Theme.Accent, 1)

	CloseSettings = function()
		if not settingsOpen then
			return
		end
		settingsOpen = false
		-- stop waiting for a key if the page is closed first
		if waitingForKey then
			waitingForKey, listening = false, false
			keyButton.Text = toggleKey.Name
		end
		panel.Visible = false
		content.Visible = true
		search.Visible = not minimized
	end

	Connect(profileButton.MouseEnter, function()
		Tween(profileGrow, { Scale = 1.07 }, 0.25, Enum.EasingStyle.Back)
		Tween(profileBorder, { Color = Theme.Accent })
		Tween(profileOutline, { Transparency = 0 })
	end)
	Connect(profileButton.MouseLeave, function()
		Tween(profileGrow, { Scale = 1 })
		Tween(profileBorder, { Color = Theme.Border })
		Tween(profileOutline, { Transparency = 1 })
	end)
	-- a quick squeeze when pressed, which also gives touch users feedback
	Connect(profileButton.MouseButton1Down, function()
		Tween(profileGrow, { Scale = 0.96 }, 0.1)
	end)
	Connect(profileButton.MouseButton1Up, function()
		Tween(profileGrow, { Scale = 1.07 }, 0.2, Enum.EasingStyle.Back)
	end)
	Connect(profileButton.MouseButton1Click, function()
		if UserInputService.TouchEnabled then
			task.delay(0.25, function()
				Tween(profileGrow, { Scale = 1 })
			end)
		end
		if settingsOpen then
			CloseSettings()
			return
		end
		settingsOpen = true
		Refresh()
		content.Visible = false
		search.Visible = false
		panel.Visible = true
		panel.Position = content.Position + UDim2.fromOffset(0, 14)
		Tween(panel, { Position = content.Position }, 0.25)
	end)

	if options.AllTab ~= false then
		allTab = window:CreateTab('All', options.AllIcon
			or { icon = 'rbxassetid://119800046596514', changesColor = true })
	end

	-- window:Notify({ Title, Text, Type = 'success' | 'warning' | 'error', Duration, Button })
	function window:Notify(config)
		config = config or {}
		if destroyed then
			return
		end
		local handle = Library:Message({
			Title = config.Title,
			Text = config.Text,
			Type = config.Type,
			Duration = config.Duration or 4,
			Buttons = config.Button and { { Text = config.Button } }
		})
		window:Add(handle.Close)
		return handle.Close
	end

	function window:Message(config)
		local handle = Library:Message(config)
		window:Add(handle.Close) -- closes with the window
		return handle
	end

	function window:Connect(signal, callback)
		return Connect(signal, callback)
	end

	local tracked = {}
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
			Title = 'Window hidden',
			Text = UserInputService.TouchEnabled and 'Tap the Open button to bring it back'
				or "Press '" .. toggleKey.Name .. "' to open",
			Duration = 6
		})
	end)

	local cleanup = Create('BindableFunction', { Name = 'Cleanup' })
	cleanup.OnInvoke = function()
		window:Destroy()
	end
	cleanup.Parent = gui
	Connect(gui.Destroying, function()
		window:Destroy()
	end)

	task.spawn(function()
		if options.Loading ~= false then
			PlayIntro(gui, options)
		end
		if destroyed then
			return
		end

		ready = true
		SetHidden(hidden)
		window:Notify({
			Title = options.Title or 'Vanta',
			Text = "Press '" .. toggleKey.Name .. "' to hide or show",
			Type = 'success'
		})
	end)

	return window
end

return Library
