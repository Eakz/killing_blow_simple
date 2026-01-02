local frame = CreateFrame("Frame")
frame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")

frame:SetScript("OnEvent", function()
    local _, subEvent,
        _, sourceGUID, sourceName, sourceFlags,
        _, destGUID, destName, destFlags =
        CombatLogGetCurrentEventInfo()

    if subEvent ~= "PARTY_KILL" then return end

end)