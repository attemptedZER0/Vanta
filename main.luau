---------------------------------------------------------------------------
-- PART 1: paste directly ABOVE "function Library:CreateWindow(options)"
---------------------------------------------------------------------------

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

	local start, landed = os.clock(), false
	while card.Parent and os.clock() - start < duration do
		if not landed and os.clock() - start > 0.45 then
			landed = true
			waveStroke.Transparency = 0.1
			Tween(wave, { Size = UDim2.fromOffset(180, 180) }, 0.7)
			Tween(waveStroke, { Transparency = 1 }, 0.7)
			Tween(letter, { TextTransparency = 0 }, 0.3)
			Tween(title, { MaxVisibleGraphemes = utf8.len(name) or #name }, 0.5, Enum.EasingStyle.Linear)
			Tween(subtitle, { TextTransparency = 0 }, 0.8)
		end
		local width = track.AbsoluteSize.X
		if width > 0 then
			percent.Text = math.floor(math.clamp(fill.AbsoluteSize.X / width, 0, 1) * 100 + 0.5) .. '%'
		end
		task.wait()
	end

	if card.Parent then
		percent.Text = '100%'
		task.wait(0.15)
		Tween(scale, { Scale = fit * 1.15 }, 0.35)
		Tween(card, { GroupTransparency = 1 }, 0.35)
		Tween(shade, { BackgroundTransparency = 1 }, 0.35)
		task.wait(0.35)
	end
	card:Destroy()
	shade:Destroy()
end

local messageQueue, messageActive = {}, false

local function ShowNextMessage()
	if messageActive then
		return
	end
	local entry = table.remove(messageQueue, 1)
	if not entry then
		return
	end
	messageActive = true

	local config = entry.config
	local colors = {
		success = Color3.fromRGB(84, 214, 140),
		warning = Color3.fromRGB(245, 184, 70),
		error = Color3.fromRGB(240, 86, 100)
	}
	local accent = colors[config.Type] or Theme.Accent

	local gui = Create('ScreenGui', {
		Name = 'VantaMessage',
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 200,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	}, GetGuiParent())

	-- a button, so clicks do not fall through to the game
	local shade = Button(gui)
	shade.BackgroundColor3 = Color3.new(0, 0, 0)
	shade.Modal = true
	Tween(shade, { BackgroundTransparency = 0.45 }, 0.25)

	local text = tostring(config.Text or '')
	local textHeight = game:GetService('TextService'):GetTextSize(text, 13, Enum.Font.Gotham,
		Vector2.new(312, 10000)).Y + 2
	local viewHeight = math.min(textHeight, 180)
	local height = viewHeight + 126

	local card = Create('CanvasGroup', {
		Size = UDim2.fromOffset(360, height),
		Position = UDim2.fromScale(0.5, 0.5),
		AnchorPoint = Vector2.new(0.5, 0.5),
		BackgroundColor3 = Theme.Background,
		BorderSizePixel = 0,
		GroupTransparency = 1,
		ZIndex = 2
	}, gui)
	Corner(card, 14)
	Stroke(card, accent, 0.4)
	local fit = ScreenFit(gui, 360, height)
	local scale = Create('UIScale', { Scale = fit * 0.85 }, card)
	Box(card, UDim2.new(1, 0, 0, 3), nil, accent)

	local heading = Label(card, config.Title or 'Vanta message', 16, Theme.Text, Enum.Font.GothamBold)
	heading.Position = UDim2.fromOffset(20, 18)
	heading.Size = UDim2.new(1, -40, 0, 22)

	local scroller = Create('ScrollingFrame', {
		Position = UDim2.fromOffset(20, 50),
		Size = UDim2.fromOffset(320, viewHeight),
		CanvasSize = UDim2.fromOffset(0, textHeight),
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = accent
	}, card)
	local body = Label(scroller, text, 13, Theme.Muted, Enum.Font.Gotham)
	body.Size = UDim2.fromOffset(312, textHeight)
	body.TextWrapped = true
	body.TextTruncate = Enum.TextTruncate.None
	body.TextYAlignment = Enum.TextYAlignment.Top

	local closed = false
	function entry.dismiss()
		if closed then
			return
		end
		closed = true
		Tween(card, { GroupTransparency = 1 }, 0.2)
		Tween(scale, { Scale = fit * 0.9 }, 0.2)
		Tween(shade, { BackgroundTransparency = 1 }, 0.2)
		task.delay(0.22, function()
			gui:Destroy()
			messageActive = false
			ShowNextMessage()
		end)
	end

	local buttons = config.Buttons
	if not buttons or #buttons == 0 then
		buttons = { { Text = 'Got it' } }
	end
	local count = #buttons
	local buttonWidth = (320 - (count - 1) * 8) / count
	for index, info in ipairs(buttons) do
		local button = Button(card, UDim2.fromOffset(buttonWidth, 34),
			UDim2.fromOffset(20 + (index - 1) * (buttonWidth + 8), height - 58))
		button.BackgroundTransparency = 0
		button.BackgroundColor3 = index == 1 and accent or Theme.Input
		button.Text = info.Text or 'OK'
		button.TextColor3 = White
		button.TextSize = 12
		button.Font = Enum.Font.GothamBold
		button.TextTruncate = Enum.TextTruncate.AtEnd
		Corner(button, 8)
		button.MouseButton1Click:Connect(function()
			if not closed then
				entry.dismiss()
				Run(info.Callback)
			end
		end)
	end

	Tween(card, { GroupTransparency = 0 }, 0.25)
	Tween(scale, { Scale = fit }, 0.35, Enum.EasingStyle.Back)
	if config.Duration then
		task.delay(config.Duration, entry.dismiss)
	end
end

-- Library:Message('text') or Library:Message({ Title, Text, Type, Buttons, Duration })
-- Works with or without a window. Messages show one at a time.
function Library:Message(config)
	if type(config) ~= 'table' then
		config = { Text = config }
	end
	local entry = { config = config }
	table.insert(messageQueue, entry)
	ShowNextMessage()

	local handle = {}
	function handle.Close()
		local waiting = table.find(messageQueue, entry)
		if waiting then
			table.remove(messageQueue, waiting)
		elseif entry.dismiss then
			entry.dismiss()
		end
	end
	return handle
end

---------------------------------------------------------------------------
-- PART 2: near the bottom of CreateWindow, inside "task.spawn(function()",
-- REPLACE the whole "if options.Loading ~= false then ... end" block with:
---------------------------------------------------------------------------
--[==[
		if options.Loading ~= false then
			PlayIntro(gui, options)
		end
]==]

---------------------------------------------------------------------------
-- PART 3: paste just above "function window:Connect(signal, callback)"
---------------------------------------------------------------------------
--[==[
	function window:Message(config)
		local handle = Library:Message(config)
		window:Add(handle.Close) -- closes with the window
		return handle
	end
]==]
