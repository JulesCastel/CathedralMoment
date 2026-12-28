-- starter code from https://warcraft.wiki.gg/wiki/Event:ZONE_CHANGED

local function OnEvent(self, event, ...)
    print(event, GetSubZoneText())
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("ZONE_CHANGED_INDOORS")
frame:SetScript("OnEvent", OnEvent)