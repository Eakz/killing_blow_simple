KBDB = KBDB or {
    sound = "Sound\\Interface\\PVPFlagCapturedHorde.wav",
    emote = "hug",
}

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


local panel = CreateFrame("Frame")
panel.name = "Killing Blow Sound"

local title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", 16, -16)
title:SetText("Killing Blow Sound")

local subtitle = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
subtitle:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -8)
subtitle:SetText("Play sound and emote when you kill a real player")

local sounds = {
    ["Horde Flag"] = "Sound\\Interface\\PVPFlagCapturedHorde.wav",
    ["Alliance Flag"] = "Sound\\Interface\\PVPFlagCapturedAlliance.wav",
    ["Level Up"] = "Sound\\Interface\\LevelUp.wav",
    ["Ready Check"] = "Sound\\Interface\\ReadyCheck.wav",
}

local soundDropDown = CreateFrame("Frame", "KBSoundDropdown", panel, "UIDropDownMenuTemplate")
soundDropDown:SetPoint("TOPLEFT", subtitle, "BOTTOMLEFT", -16, -20)

UIDropDownMenu_SetWidth(soundDropDown, 200)
UIDropDownMenu_SetText(soundDropDown, "Select Sound")

UIDropDownMenu_Initialize(soundDropDown, function(self)
    for name, path in pairs(sounds) do
        local info = UIDropDownMenu_CreateInfo()
        info.text = name
        info.func = function()
            KBDB.sound = path
            UIDropDownMenu_SetText(soundDropDown, name)
            PlaySoundFile(path, "Master")
        end
        UIDropDownMenu_AddButton(info)
    end
end)

local emoteLabel = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
emoteLabel:SetPoint("TOPLEFT", soundDropDown, "BOTTOMLEFT", 16, -20)
emoteLabel:SetText("Emote (without target):")

local emoteBox = CreateFrame("EditBox", nil, panel, "InputBoxTemplate")
emoteBox:SetSize(200, 30)
emoteBox:SetPoint("TOPLEFT", emoteLabel, "BOTTOMLEFT", 0, -5)
emoteBox:SetAutoFocus(false)
emoteBox:SetText(KBDB.emote or "")

emoteBox:SetScript("OnEnterPressed", function(self)
    KBDB.emote = self:GetText()
    self:ClearFocus()
end)

