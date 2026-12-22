
function tab:CreateSlider(config)
    config = config or {}

    local minimum = config.Min or 0
    local maximum = config.Max or 100
    local value = math.clamp(config.Default or minimum, minimum, maximum)

    local frame = CreateElement(65)
    Corner(frame, 8)

    local label = Label(frame, config.Name or 'Slider', 12)
    label.Position = UDim2.fromOffset(12, 5)
    label.Size = UDim2.new(1, -75, 0, 20)

    local number = Create('TextBox', {
        Size = UDim2.fromOffset(55, 23),
        Position = UDim2.new(1, -67, 0, 4),
        BackgroundColor3 = Theme.Element,
        Text = tostring(value),
        TextColor3 = Theme.Accent,
        TextSize = 12,
        Font = Enum.Font.GothamMedium,
        ClearTextOnFocus = false,
        BorderSizePixel = 0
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

    local function Set(newValue, callback)
        newValue = tonumber(newValue)

        if not newValue then
            return
        end

        value = math.clamp(newValue, minimum, maximum)
        value = math.floor(value * 100 + 0.5) / 100

        local percent = (value - minimum) / math.max(maximum - minimum, 0.0001)

        fill.Size = UDim2.fromScale(percent, 1)
        number.Text = tostring(value)

        if callback ~= false and config.Callback then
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
