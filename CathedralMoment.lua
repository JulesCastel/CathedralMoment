-- starter code from https://warcraft.wiki.gg/wiki/Event:ZONE_CHANGED

local function OnEvent(self, event, ...)
    if GetSubZoneText() == "Cathedral Square" then
        print("WELCOME TO THE CATHEDRAL SQUARE MOTHAFUCKAAAA")
        PlaySound(SOUNDKIT.READY_CHECK)
    end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("ZONE_CHANGED_INDOORS")
frame:SetScript("OnEvent", OnEvent)