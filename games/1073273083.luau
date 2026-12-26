-- VARIABLES --

local runservice = game:GetService('RunService')
local players = game:GetService('Players')
local replicated = game:GetService('ReplicatedStorage')
local inputService = game:GetService('UserInputService')
local collectionService = game:GetService('CollectionService')

local player = players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local playerGui = player:WaitForChild('PlayerGui')


-- LIBRARY --

local library = loadstring(game:HttpGet(
    'https://raw.githubusercontent.com/attemptedZER0/Vanta/refs/heads/main/main.luau'
))()

local window = library:CreateWindow({
    Title = 'VANTA - COOK BURGERS (2026)',
    Subtitle = 'Cook Burgers menu',
    Theme = 'Ember',
    Size = UDim2.fromOffset(620, 420),
    Particles = 36,
    LoadingTime = 2.2,
})


-- TABS --

local gameTAB = window:CreateTab('Game', { icon = 'rbxassetid://12684121161', changesColor = true })
local playerTAB = window:CreateTab('Player', { icon = 'rbxassetid://117259180607823', changesColor = true })
local vehicleTAB = window:CreateTab('Vehicle', { icon = 'rbxassetid://13732918720', changesColor = true })


-- STATS --

local stats = {
    walkspeed = 20,
    vehicleWalls = true,
    spinArm = false,
    spinHead = false,
    armSpeed = 1,
    headSpeed = 1,
    vehicleSpeed = nil,
    vehicleAcceleration = 1,
    reach = 10,
    maxDistance = 16,
}

local function set(key, round)
    return function(value)
        stats[key] = round and math.floor(value) or value
    end
end


-- SHARED BUTTONS --

gameTAB:CreateSection('World')

local walls = gameTAB:CreateToggle({
    Name = 'Vehicle Walls',
    Description = 'Toggle vehicle barriers',
    Default = true,
    Callback = set('vehicleWalls'),
})


-- GAME TAB --

-- Vehicle Walls is also available in the Vehicle tab.


-- PLAYER TAB --

playerTAB:CreateSection('Movement')

playerTAB:CreateSlider({
    Name = 'Speed',
    Description = 'Walk speed',
    Min = 0,
    Max = 400,
    Default = 20,
    Callback = set('walkspeed', true),
})

playerTAB:CreateSection('Animation')

playerTAB:CreateToggle({
    Name = 'Spin Arm',
    Default = false,
    Callback = set('spinArm'),
})

playerTAB:CreateSlider({
    Name = 'Arm Spin Speed',
    Description = 'Positive is forward, negative is backwards',
    Min = -10,
    Max = 10,
    Increment = 0.5,
    Default = 1,
    Callback = set('armSpeed'),
})

playerTAB:CreateToggle({
    Name = 'Spin Head',
    Default = false,
    Callback = set('spinHead'),
})

playerTAB:CreateSlider({
    Name = 'Head Spin Speed',
    Description = 'Positive is forward, negative is backwards',
    Min = -10,
    Max = 10,
    Increment = 0.5,
    Default = 1,
    Callback = set('headSpeed'),
})

playerTAB:CreateSection('Items')

playerTAB:CreateSlider({
    Name = 'Reach',
    Description = 'How far away you can grab items',
    Min = 10,
    Max = 150,
    Default = 10,
    Callback = set('reach'),
})

playerTAB:CreateSlider({
    Name = 'Max Distance',
    Description = 'How far a held item can be before it drops',
    Min = 16,
    Max = 5000,
    Default = 16,
    Callback = set('maxDistance'),
})

playerTAB:CreateSection('Extras')

local deleteEnabled = false
local deleteBusy = false
local deleteSystemLoaded, deleteSystem = pcall(require, replicated.Systems.ClientSystem)

playerTAB:CreateToggle({
    Name = 'Delete Item',
    Description = 'Press the delete key while holding something',
    Default = false,
    
    Callback = function(value)
        deleteEnabled = value
    end,
})

playerTAB:CreateKeybind({
    Name = 'Delete Item Key',
    Default = Enum.KeyCode.T,
    Callback = function()
        if not deleteEnabled or deleteBusy or not deleteSystemLoaded then
            return
        end

        local state = deleteSystem.state
        local object = state.grabbedObject
        if not object then
            return
        end

        deleteBusy = true

        local beam = workspace.CurrentCamera:FindFirstChild('LaserGrabberEffect' .. player.UserId)
        if beam then
            beam:Destroy()
        end

        state.grabbedObject = nil
        for _, mover in ipairs(collectionService:GetTagged('clientPhysics')) do
            mover:Destroy()
        end

        local started = os.clock()
        while os.clock() - started < 0.3 and object:IsDescendantOf(workspace) do
            object:PivotTo(CFrame.new(20.54, 63.835, -379.36))
            local part = object:IsA('BasePart') and object or object.PrimaryPart
            if part then
                part.AssemblyLinearVelocity = Vector3.new(0, -10, 0)
                part.AssemblyAngularVelocity = Vector3.zero
            end
            runservice.Heartbeat:Wait()
        end

        state.grabbedObject = object
        deleteSystem.grabObject(nil)
        deleteBusy = false
    end,
})

playerTAB:CreateSection('Characters')

playerTAB:CreateButton({
    Name = 'Become Rat',
    Callback = function()
        if player.Gameplay.Value == 'rat' then
            say('You are already a rat')
        else
            local pivot = character:GetPivot()
            workspace.Entities.Items.Potion.ContextAction:FireServer()
            player.Character:PivotTo(pivot)
        end
    end,
})


-- VEHICLE TAB --

vehicleTAB:CreateSection('Barriers')
walls:Share(vehicleTAB)

vehicleTAB:CreateSection('Driving')

vehicleTAB:CreateSlider({
    Name = 'Vehicle Speed',
    Description = 'Top speed of the vehicle you drive',
    Min = 0,
    Max = 200,
    Default = 40,
    Callback = set('vehicleSpeed', true),
})

vehicleTAB:CreateSlider({
    Name = 'Vehicle Acceleration',
    Description = '1 is normal, higher gets up to speed faster',
    Min = 1,
    Max = 10,
    Increment = 0.5,
    Default = 1,
    Suffix = 'x',
    Callback = set('vehicleAcceleration'),
})


-- CONNECTIONS AND OTHERS --

-- ANIMATION SPIN --

local animationRemote = replicated.Systems.AnimationsSystem.Network
local spinners = {
    {
        toggle = 'spinArm',
        speed = 'armSpeed',
        attribute = 'LocalArmAngle',
        remoteName = 'ArmAngle',
        direction = -1,
        normal = 0,
        angle = 0,
        active = false,
    },
    {
        toggle = 'spinHead',
        speed = 'headSpeed',
        attribute = 'LocalNeckAngle',
        remoteName = 'NeckAngle',
        direction = -1,
        normal = math.pi / 2,
        angle = 0,
        active = false,
    },
}

local function setAngle(spinner, angle)
    local currentCharacter = player.Character
    if currentCharacter and currentCharacter.Parent and currentCharacter.Parent.Name == 'Employees' then
        currentCharacter:SetAttribute(spinner.attribute, angle)
        animationRemote:FireServer(spinner.remoteName, angle)
    end
end

local function stopSpinner(spinner)
    if spinner.active then
        spinner.active = false
        setAngle(spinner, spinner.normal)
    end
end

local function updateSpin(deltaTime)
    for _, spinner in ipairs(spinners) do
        if stats[spinner.toggle] then
            spinner.active = true
            spinner.angle = (spinner.angle + stats[spinner.speed] * spinner.direction * math.pi * 2 * deltaTime) % (math.pi * 2)
            setAngle(spinner, spinner.angle)
        else
            stopSpinner(spinner)
        end
    end
end

window:Connect(runservice.PreAnimation, updateSpin)
window:Add(function()
    for _, spinner in ipairs(spinners) do
        stopSpinner(spinner)
    end
end)


-- VEHICLE SETTINGS --

local originalValues = {}

local function findConfiguration()
    local currentCharacter = player.Character
    local humanoid = currentCharacter and currentCharacter:FindFirstChildOfClass('Humanoid')
    local seat = humanoid and humanoid.SeatPart
    if not seat or not seat:IsA('VehicleSeat') then
        return nil
    end

    local model = seat.Parent
    while model and model ~= workspace do
        local configuration = model:FindFirstChild('Configuration')
        if configuration and configuration:FindFirstChild('MaxSpeed') then
            return configuration
        end
        model = model.Parent
    end
    return nil
end

local function remember(object)
    if originalValues[object] == nil then
        originalValues[object] = object.Value
    end
    return originalValues[object]
end

local function updateVehicle()
    local configuration = findConfiguration()
    if not configuration then
        return
    end

    if stats['vehicleSpeed'] then
        local maxSpeed = configuration.MaxSpeed
        remember(maxSpeed)
        maxSpeed.Value = stats['vehicleSpeed']
    end

    local torque = configuration:FindFirstChild('DrivingTorque')
    if torque then
        torque.Value = remember(torque) * stats['vehicleAcceleration']
    end
end

window:Connect(runservice.Heartbeat, updateVehicle)
window:Add(function()
    for object, original in pairs(originalValues) do
        object.Value = original
    end
end)


-- ITEM REACH --

local reachLoaded, clientSystem, grabSettings = pcall(function()
    local system = require(replicated.Systems.ClientSystem)
    local configuration = require(replicated.Configurations.GameplayConfiguration)
    return system, configuration.DEFAULT_GRAB_SETTINGS
end)

local function isItem(object)
    local entities = workspace:FindFirstChild('Entities')
    local gameplay = workspace:FindFirstChild('Gameplay')
    if not entities or not object.Parent then
        return false
    end
    if object:FindFirstChild('SpawnGrabProtection') or object:FindFirstChild('AnchorLockItemServer') then
        return false
    end
    return object.Parent == entities:FindFirstChild('Items')
        or (object.Parent.Name == 'Items' and gameplay ~= nil and object:IsDescendantOf(gameplay))
end

local function findItem(root, targetCharacter)
    local camera = workspace.CurrentCamera
    local point = inputService.TouchEnabled and camera.ViewportSize / 2 or inputService:GetMouseLocation()
    local ray = camera:ViewportPointToRay(point.X, point.Y)

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { targetCharacter }

    local hit = workspace:Raycast(ray.Origin, ray.Direction * 200, params)
    local object = hit and hit.Instance
    while object and object ~= workspace do
        if isItem(object) then
            if (hit.Position - root.Position).Magnitude <= stats['reach'] then
                return object, hit.Instance
            end
            return nil
        end
        object = object.Parent
    end
    return nil
end

local function updateReach()
    grabSettings.maxRangeKeepItem = stats['maxDistance']

    local currentCharacter = player.Character
    local root = currentCharacter and currentCharacter:FindFirstChild('HumanoidRootPart')
    local state = clientSystem.state
    if not root or currentCharacter.Parent.Name ~= 'Employees' then
        return
    end

    if state.hoveredObject or state.grabbedObject or currentCharacter:FindFirstChildOfClass('Tool') then
        return
    end

    local item, part = findItem(root, currentCharacter)
    if item then
        state.hoveredObject = item
        state.hoveredBasePart = part
        state.canGrab = true
    end
end

if reachLoaded then
    window:Connect(runservice.Heartbeat, updateReach)
    window:Add(function()
        grabSettings.maxRangeKeepItem = 16
    end)
else
    warn('Reach: could not load the game modules: ' .. tostring(clientSystem))
end


-- PLAYER AND WORLD UPDATES --

window:Connect(runservice.RenderStepped, function()
    local currentCharacter = player.Character
    local humanoid = currentCharacter and currentCharacter:FindFirstChildOfClass('Humanoid')

    if humanoid then
        humanoid.WalkSpeed = stats['walkspeed']
    end

    local wallsFolder = workspace.CurrentCamera:FindFirstChild('VehiclesWalls')
    if wallsFolder then
        for _, part in pairs(wallsFolder:GetChildren()) do
            if part:IsA('BasePart') then
                part.CanCollide = stats['vehicleWalls']
            end
        end
    end
end)
