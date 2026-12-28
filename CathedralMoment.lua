-- starter code from https://warcraft.wiki.gg/wiki/Event:ZONE_CHANGED

-- cooldown so that the track doesn't play literally every single time you enter the Square
local lastPlayed = nil
-- 5 minutes
local cooldown = 300

local function OnEvent(self, event, ...)
    if GetSubZoneText() == "Cathedral Square" then
        local now = GetTime()
        print("WELCOME TO THE CATHEDRAL SQUARE MOTHAFUCKAAAA")
        if lastPlayed == nil or now - lastPlayed >= cooldown then
            -- I found out that it exists as a music file under the ID 53251 per wago.tools
            -- Also, using PlayMusic() instead of PlaySound() should handle all the song transition stuff
            -- that I thought I would have to do
            PlayMusic(53251)
            lastPlayed = now

        end
    end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("ZONE_CHANGED_INDOORS")
frame:SetScript("OnEvent", OnEvent)