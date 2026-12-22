-- variables

local runservice = game:GetService('RunService')
local players = game:GetService('Players')

local player = players.LocalPlayer

-- library
local library = loadstring(game:HttpGet(
    'https://raw.githubusercontent.com/attemptedZER0/Vanta/refs/heads/main/main.luau'
    ))()

local window = library:CreateWindow({
    Title = 'VANTA - BATHE DA BABY (2026)',
    Size = UDim2.fromOffset(520, 380),
})

-- TABS --
local gameTAB = window:CreateTab('Game')
local playerTAB = window:CreateTab('Player')

-- stats --
local stats = {
    walkspeed = 16,
    ventDamage = true,
    esp = false,
}

local playerGui = player:WaitForChild('PlayerGui')

-- ESP --
local oldFolder = playerGui:FindFirstChild('VantaESP')

if oldFolder then
    oldFolder:Destroy()
end

local espFolder

local function getEspFolder()
    if not espFolder or espFolder.Parent ~= playerGui then
        espFolder = window:Add(Instance.new('Folder'))
        espFolder.Name = 'VantaESP'
        espFolder.Parent = playerGui
    end

    return espFolder
end

local function updateEsp()
    local folder = getEspFolder()

    -- remove highlights for players who left (or all of them when turned off)
    for _, highlight in folder:GetChildren() do
        if not stats['esp'] or not players:FindFirstChild(highlight.Name) then
            highlight:Destroy()
        end
    end

    if not stats['esp'] then
        return
    end

    for _, other in players:GetPlayers() do
        if other ~= player then
            local highlight = folder:FindFirstChild(other.Name)

            if not highlight then
                highlight = Instance.new('Highlight')
                highlight.Name = other.Name
                highlight.FillColor = Color3.fromRGB(139, 108, 255)
                highlight.FillTransparency = 0.6
                highlight.OutlineColor = Color3.new(1, 1, 1)
                highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                highlight.Parent = folder
            end

            -- keeps working after they respawn
            highlight.Adornee = other.Character
            highlight.Enabled = other.Character ~= nil
        end
    end
end









-- GAME TAB --

gameTAB:CreateToggle({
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

gameTAB:CreateToggle({
    Name = 'ESP',
    Description = 'Highlights every player through walls.',
    Default = false,
    Callback = function(value)
        stats['esp'] = value
        updateEsp()
    end
})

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




-- CONNECTIONS AND OTHERS --

window:Connect(runservice.RenderStepped, function()
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass('Humanoid')

    if humanoid then
        humanoid.WalkSpeed = stats['walkspeed']
    end

    updateEsp()
end)

window:Connect(workspace.Games_Folder.Active_Games.DescendantAdded, function(v)
    if v:IsA('BasePart') and v:FindFirstAncestorOfClass('Model') and v:FindFirstAncestorOfClass('Model').Name:find('Vent') then
        v.CanTouch = stats['ventDamage']
    end
end)
