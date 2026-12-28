-- starter code from https://warcraft.wiki.gg/wiki/Event:ZONE_CHANGED

local function OnEvent(self, event, ...)
    if GetSubZoneText() == "Cathedral Square" then
        print("WELCOME TO THE CATHEDRAL SQUARE MOTHAFUCKAAAA")
        -- Per Wowhead, the sound ID for "Sacred 02" is 6076 https://www.wowhead.com/sound=6076/moment-sacred02
        PlaySound(6076)
    end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("ZONE_CHANGED_INDOORS")
frame:SetScript("OnEvent", OnEvent)