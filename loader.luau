-- Vanta loader: runs the script that matches the current game's place ID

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

print('Vanta: loader started, place ID ' .. tostring(game.PlaceId))
print('Vanta: fetching ' .. url)

local ok, source = pcall(function()
    return game:HttpGet(url)
end)

if not ok or source == '404: Not Found' then
    warn('Vanta: could not load ' .. url .. ' (' .. tostring(source) .. ')')
    notify('No script found for this game (' .. tostring(game.PlaceId) .. ')')
    return
end

print('Vanta: downloaded ' .. #source .. ' characters')

local run, compileError = loadstring(source)

if not run then
    warn('Vanta: error in game script: ' .. tostring(compileError))
    notify('The script for this game has an error')
    return
end

print('Vanta: running game script')

local success, runError = pcall(run)

if not success then
    warn('Vanta: game script crashed: ' .. tostring(runError))
    notify('The script for this game crashed')
    return
end

print('Vanta: loaded')
