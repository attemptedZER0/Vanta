local Library = {}

local TweenService = game:GetService('TweenService')
local UserInputService = game:GetService('UserInputService')

local Theme = {
    Background = Color3.fromRGB(18, 18, 23),
    Secondary = Color3.fromRGB(26, 26, 33),
    Element = Color3.fromRGB(34, 34, 43),
    Accent = Color3.fromRGB(145, 105, 255),
    Text = Color3.fromRGB(240, 240, 245),
    Muted = Color3.fromRGB(145, 145, 160),
    Border = Color3.fromRGB(48, 48, 60)
}

local function Create(class, properties, parent)
    local object = Instance.new(class)

    for property, value in pairs(properties or {}) do
        object[property] = value
    end

    object.Parent = parent
    return object
end

local function Corner(parent, radius)
    Create('UICorner', {
        CornerRadius = UDim.new(0, radius or 8)
    }, parent)
end

local function Stroke(parent)
    Create('UIStroke', {
        Color = Theme.Border,
        Thickness = 1
    }, parent)
end

local function Label(parent, text, size, color)
    return Create('TextLabel', {
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or Theme.Text,
        TextSize = size or 13,
        Font = Enum.Font.Gotham,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.fromScale(1, 1)
    }, parent)
end

local function MakeDraggable(frame, handle)
    local dragging = false
    local dragStart
    local startPosition

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = frame.Position
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if not dragging then
            return
        end

        if input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch then
            local delta = input.Position - dragStart

            frame.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

function Library:CreateWindow(options)
    options = options or {}

    local player = game:GetService('Players').LocalPlayer
    local playerGui = player:WaitForChild('PlayerGui')

    local gui = Create('ScreenGui', {
        Name = 'VantaUI',
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }, playerGui)

    local main = Create('Frame', {
        Size = options.Size or UDim2.fromOffset(520, 380),
        Position = UDim2.new(0.5, -260, 0.5, -190),
        BackgroundColor3 = Theme.Background,
        BorderSizePixel = 0,
        ClipsDescendants = true
    }, gui)

    Corner(main, 12)
    Stroke(main)

    local topbar = Create('Frame', {
        Size = UDim2.new(1, 0, 0, 45),
        BackgroundColor3 = Theme.Secondary,
        BorderSizePixel = 0
    }, main)

    local title = Label(topbar, 'VANTA', 16, Theme.Accent)
    title.Position = UDim2.fromOffset(15, 0)
    title.Size = UDim2.new(1, -100, 1, 0)
    title.Font = Enum.Font.GothamBold

    local minimize = Create('TextButton', {
        Size = UDim2.fromOffset(32, 30),
        Position = UDim2.new(1, -42, 0, 7),
        BackgroundColor3 = Theme.Element,
        Text = '−',
        TextColor3 = Theme.Text,
        TextSize = 22,
        Font = Enum.Font.GothamBold,
        BorderSizePixel = 0
    }, topbar)

    Corner(minimize, 7)

    MakeDraggable(main, topbar)

    local sidebar = Create('Frame', {
        Size = UDim2.new(0, 135, 1, -45),
        Position = UDim2.fromOffset(0, 45),
        BackgroundColor3 = Theme.Secondary,
        BorderSizePixel = 0
    }, main)

    Create('UIListLayout', {
        Padding = UDim.new(0, 7),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, sidebar)

    Create('UIPadding', {
        PaddingTop = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10)
    }, sidebar)

    local content = Create('Frame', {
        Size = UDim2.new(1, -145, 1, -55),
        Position = UDim2.fromOffset(140, 50),
        BackgroundTransparency = 1
    }, main)

    local window = {}
    local tabs = {}
    local currentTab
    local minimized = false
    local originalSize = main.Size

    minimize.MouseButton1Click:Connect(function()
        minimized = not minimized

        TweenService:Create(main, TweenInfo.new(0.2), {
            Size = minimized and UDim2.new(
                originalSize.X.Scale,
                originalSize.X.Offset,
                0,
                45
            ) or originalSize
        }):Play()

        minimize.Text = minimized and '+' or '−'
    end)

    function window:CreateTab(name)
        local tab = {}

        local button = Create('TextButton', {
            Size = UDim2.new(1, 0, 0, 34),
            BackgroundColor3 = Theme.Element,
            Text = name,
            TextColor3 = Theme.Muted,
            TextSize = 12,
            Font = Enum.Font.GothamMedium,
            BorderSizePixel = 0
        }, sidebar)

        Corner(button, 7)

        local page = Create('ScrollingFrame', {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.Accent,
            CanvasSize = UDim2.new()
        }, content)

        local layout = Create('UIListLayout', {
            Padding = UDim.new(0, 9),
            SortOrder = Enum.SortOrder.LayoutOrder
        }, page)

        Create('UIPadding', {
            PaddingTop = UDim.new(0, 5),
            PaddingLeft = UDim.new(0, 5),
            PaddingRight = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8)
        }, page)

        layout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
            page.CanvasSize = UDim2.fromOffset(0, layout.AbsoluteContentSize.Y + 15)
        end)

        local function Select()
            if currentTab then
                currentTab.page.Visible = false
                currentTab.button.BackgroundColor3 = Theme.Element
                currentTab.button.TextColor3 = Theme.Muted
            end

            currentTab = {
                page = page,
                button = button
            }

            page.Visible = true
            button.BackgroundColor3 = Theme.Accent
            button.TextColor3 = Color3.new(1, 1, 1)
        end

        button.MouseButton1Click:Connect(Select)
        page.Visible = false

        local function CreateElement(height)
            return Create('Frame', {
                Size = UDim2.new(1, 0, 0, height),
                BackgroundColor3 = Theme.Secondary,
                BorderSizePixel = 0
            }, page)
        end

        function tab:CreateToggle(config)
            config = config or {}

            local value = config.Default or false
            local frame = CreateElement(43)
            Corner(frame, 8)

            local label = Label(frame, config.Name or 'Toggle', 13)
            label.Position = UDim2.fromOffset(12, 0)
            label.Size = UDim2.new(1, -65, 1, 0)

            local switch = Create('TextButton', {
                Size = UDim2.fromOffset(34, 19),
                Position = UDim2.new(1, -46, 0.5, -9),
                BackgroundColor3 = value and Theme.Accent or Theme.Element,
                Text = '',
                BorderSizePixel = 0,
                AutoButtonColor = false
            }, frame)

            Corner(switch, 20)

            local knob = Create('Frame', {
                Size = UDim2.fromOffset(13, 13),
                Position = value and UDim2.fromOffset(18, 3) or UDim2.fromOffset(3, 3),
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0
            }, switch)

            Corner(knob, 20)

            local function Set(newValue)
                value = newValue

                TweenService:Create(switch, TweenInfo.new(0.15), {
                    BackgroundColor3 = value and Theme.Accent or Theme.Element
                }):Play()

                TweenService:Create(knob, TweenInfo.new(0.15), {
                    Position = value and UDim2.fromOffset(18, 3) or UDim2.fromOffset(3, 3)
                }):Play()

                if config.Callback then
                    config.Callback(value)
                end
            end

            switch.MouseButton1Click:Connect(function()
                Set(not value)
            end)

            local control = {}

            function control:Set(newValue)
                Set(newValue)
            end

            function control:Get()
                return value
            end

            return control
        end

        function tab:CreateButton(config)
            config = config or {}

            local frame = CreateElement(40)
            Corner(frame, 8)

            local click = Create('TextButton', {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Text = config.Name or 'Button',
                TextColor3 = Theme.Text,
                TextSize = 13,
                Font = Enum.Font.GothamMedium
            }, frame)

            click.MouseButton1Click:Connect(function()
                if config.Callback then
                    config.Callback()
                end
            end)
        end

        function tab:CreateTextbox(config)
            config = config or {}

            local frame = CreateElement(60)
            Corner(frame, 8)

            local label = Label(frame, config.Name or 'Textbox', 12)
            label.Position = UDim2.fromOffset(12, 4)
            label.Size = UDim2.new(1, -24, 0, 20)

            local input = Create('TextBox', {
                Size = UDim2.new(1, -24, 0, 27),
                Position = UDim2.fromOffset(12, 28),
                BackgroundColor3 = Theme.Element,
                Text = config.Default or '',
                PlaceholderText = config.Placeholder or 'Enter text...',
                TextColor3 = Theme.Text,
                PlaceholderColor3 = Theme.Muted,
                TextSize = 12,
                Font = Enum.Font.Gotham,
                ClearTextOnFocus = false,
                BorderSizePixel = 0
            }, frame)

            Corner(input, 6)

            input.FocusLost:Connect(function()
                if config.Callback then
                    config.Callback(input.Text)
                end
            end)

            local control = {}

            function control:Get()
                return input.Text
            end

            function control:Set(value)
                input.Text = tostring(value)
            end

            return control
        end
        
        
        function tab:CreateSlider(config)
            config = config or {}
        
            local minimum = config.Min or 0
            local maximum = config.Max or 100
            local value = math.clamp(config.Default or minimum, minimum, maximum)
        
            local frame = CreateElement(65)
            Corner(frame, 8)
        
            local label = Label(frame, config.Name or 'Slider', 12)
            label.Position = UDim2.fromOffset(12, 5)
            label.Size = UDim2.new(1, -85, 0, 20)
        
            local number = Create('TextBox', {
                Size = UDim2.fromOffset(55, 23),
                Position = UDim2.new(1, -67, 0, 4),
                BackgroundColor3 = Theme.Element,
                Text = tostring(value),
                TextColor3 = Theme.Accent,
                TextSize = 12,
                Font = Enum.Font.GothamMedium,
                ClearTextOnFocus = false,
                BorderSizePixel = 0,
                TextXAlignment = Enum.TextXAlignment.Center
            }, frame)
        
            Corner(number, 5)
        
            local bar = Create('TextButton', {
                Size = UDim2.new(1, -24, 0, 6),
                Position = UDim2.fromOffset(12, 43),
                BackgroundColor3 = Theme.Element,
                Text = '',
                BorderSizePixel = 0,
                AutoButtonColor = false
            }, frame)
        
            Corner(bar, 8)
        
            local fill = Create('Frame', {
                Size = UDim2.fromScale(
                    (value - minimum) / math.max(maximum - minimum, 0.0001),
                    1
                ),
                BackgroundColor3 = Theme.Accent,
                BorderSizePixel = 0
            }, bar)
        
            Corner(fill, 8)
        
            local dragging = false
        
            local function Set(newValue)
                newValue = tonumber(newValue)
        
                if not newValue then
                    number.Text = tostring(value)
                    return
                end
        
                value = math.clamp(newValue, minimum, maximum)
                value = math.floor(value * 100 + 0.5) / 100
        
                local percent = (value - minimum) / math.max(maximum - minimum, 0.0001)
        
                fill.Size = UDim2.fromScale(percent, 1)
                number.Text = tostring(value)
        
                if config.Callback then
                    config.Callback(value)
                end
            end
        
            local function Update(input)
                local percent = math.clamp(
                    (input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X,
                    0,
                    1
                )
        
                Set(minimum + (maximum - minimum) * percent)
            end
        
            bar.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    Update(input)
                end
            end)
        
            UserInputService.InputChanged:Connect(function(input)
                if dragging and (
                    input.UserInputType == Enum.UserInputType.MouseMovement
                    or input.UserInputType == Enum.UserInputType.Touch
                ) then
                    Update(input)
                end
            end)
        
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1
                or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)
        
            number.FocusLost:Connect(function()
                local typedValue = tonumber(number.Text)
        
                if typedValue then
                    Set(typedValue)
                else
                    number.Text = tostring(value)
                end
            end)
        
            local control = {}
        
            function control:Get()
                return value
            end
        
            function control:Set(newValue)
                Set(newValue)
            end
        
            return control
        end
        

        function tab:CreateDropdown(config)
            config = config or {}

            local values = config.Options or {}
            local selected = config.Default or values[1] or 'Select'

            local frame = CreateElement(43)
            Corner(frame, 8)

            local dropdown = Create('TextButton', {
                Size = UDim2.new(1, -16, 1, -8),
                Position = UDim2.fromOffset(8, 4),
                BackgroundColor3 = Theme.Element,
                Text = (config.Name or 'Dropdown') .. ': ' .. tostring(selected) .. '  ▼',
                TextColor3 = Theme.Text,
                TextSize = 12,
                Font = Enum.Font.Gotham,
                BorderSizePixel = 0
            }, frame)

            Corner(dropdown, 6)

            local open = false
            local menu

            local function Close()
                if menu then
                    menu:Destroy()
                    menu = nil
                end

                open = false
                frame.Size = UDim2.new(1, 0, 0, 43)
            end

            dropdown.MouseButton1Click:Connect(function()
                if open then
                    Close()
                    return
                end

                open = true
                frame.Size = UDim2.new(1, 0, 0, 43 + math.min(#values, 5) * 30)

                menu = Create('Frame', {
                    Size = UDim2.new(1, -16, 0, math.min(#values, 5) * 30),
                    Position = UDim2.fromOffset(8, 43),
                    BackgroundColor3 = Theme.Secondary,
                    BorderSizePixel = 0,
                    ZIndex = 5
                }, frame)

                Corner(menu, 6)

                Create('UIListLayout', {
                    Padding = UDim.new(0, 2)
                }, menu)

                for _, option in ipairs(values) do
                    local item = Create('TextButton', {
                        Size = UDim2.new(1, 0, 0, 28),
                        BackgroundColor3 = Theme.Element,
                        Text = tostring(option),
                        TextColor3 = Theme.Text,
                        TextSize = 12,
                        Font = Enum.Font.Gotham,
                        BorderSizePixel = 0,
                        ZIndex = 6
                    }, menu)

                    item.MouseButton1Click:Connect(function()
                        selected = option
                        dropdown.Text = (config.Name or 'Dropdown') .. ': ' .. tostring(selected) .. '  ▼'
                        Close()

                        if config.Callback then
                            config.Callback(selected)
                        end
                    end)
                end
            end)

            local control = {}

            function control:Get()
                return selected
            end

            function control:Set(value)
                if table.find(values, value) then
                    selected = value
                    dropdown.Text = (config.Name or 'Dropdown') .. ': ' .. tostring(value) .. '  ▼'

                    if config.Callback then
                        config.Callback(value)
                    end
                end
            end

            return control
        end

        return tab
    end

    function window:Destroy()
        gui:Destroy()
    end

    return window
end

return Library
