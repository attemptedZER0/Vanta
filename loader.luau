local baseUrl = 'https://raw.githubusercontent.com/attemptedZER0/Vanta/refs/heads/main/games/'
local url = baseUrl .. tostring(game.PlaceId) .. '.luau'

local function notify(text)
    pcall(function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Vanta',
            Text = text,
            Duration = 8,
            Button1 = 'OK',
        })
    end)
end

local ok, source = pcall(function()
    return game:HttpGet(url)
end)

if not ok or source == '404: Not Found' then
    warn('Vanta: could not load ' .. url .. ' (' .. tostring(source) .. ')')
    notify('No script found for this game (' .. tostring(game.PlaceId) .. ')')
    return
end

local run, compileError = loadstring(source)

if not run then
    warn('Vanta: error in game script: ' .. tostring(compileError))
    notify('The script for this game has an error')
    return
end

run()
