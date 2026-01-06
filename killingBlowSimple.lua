local frame = CreateFrame("Frame")
frame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")

frame:SetScript("OnEvent", function()
    local _, subEvent,
        _, sourceGUID, sourceName, sourceFlags,
        _, destGUID, destName, destFlags =
        CombatLogGetCurrentEventInfo()

    if subEvent ~= "PARTY_KILL" then return end

    -- Only if YOU did the killing blow
    if sourceGUID ~= UnitGUID("player") then return end

    -- Only if target is a real player
    if bit.band(destFlags, COMBATLOG_OBJECT_TYPE_PLAYER) == 0 then return end

    -- Sound
    PlaySoundFile(KBDB.sound, "Master")

    -- Emote
    if KBDB.emote and destName then
        SendChatMessage(KBDB.emote .. " " .. destName, "EMOTE")
    end
end)