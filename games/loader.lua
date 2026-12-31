local BASE = "https://cresent-seven.vercel.app/games/"

-- Add one line per game: its PlaceId and its script file in public/games
local Games = {
    Example = { PlaceId = 123974602339071, File = "test.lua" },
}

local SelectedName, Selected
for name, data in pairs(Games) do
    if data.PlaceId == game.PlaceId then
        SelectedName, Selected = name, data
        break
    end
end

if not Selected then
    warn("[Cresent] Unsupported PlaceId:", game.PlaceId)
    return
end

local ok, err = pcall(function()
    local source = game:HttpGet(BASE .. Selected.File)
    local chunk = assert(loadstring(source))
    chunk()
end)

if ok then
    print("[Cresent] Loaded:", SelectedName)
else
    warn("[Cresent] Failed to load " .. SelectedName .. ": " .. tostring(err))
end
