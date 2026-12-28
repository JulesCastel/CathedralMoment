-- starter code from https://warcraft.wiki.gg/wiki/Event:ZONE_CHANGED

-- cooldown so that the track doesn't play literally every single time you enter the Square
local lastPlayed = nil
-- 5 minutes
local cooldown = 300


local function OnEvent(self, event, ...)
    if GetSubZoneText() == "Cathedral Square" then
        local now = GetTime()
        if (lastPlayed == nil) or (now - lastPlayed >= cooldown) then
            -- I found out that it exists as a music file under the ID 53251 per wago.tools
            -- So I can use PlayMusic() instead of PlaySound() to handle all the song transition stuff
            PlayMusic(53251)
            lastPlayed = now

            -- prevents the song from looping and hands back music control
            -- Sacred 02 is approximately 19.096 seconds long
            C_Timer.After(19.096, function()
                StopMusic()
            end)
        end
    end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("ZONE_CHANGED_INDOORS")
frame:SetScript("OnEvent", OnEvent)