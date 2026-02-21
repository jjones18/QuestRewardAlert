-- MIT License
-- QuestRewardAlert - Alerts you when you encounter a quest with important reward choices.

-- ============================================================================
-- IMPORTANT QUEST LIST - EDIT THIS TABLE TO ADD/REMOVE QUESTS
-- ============================================================================
-- Keys are LOWERCASE quest names. The addon matches case-insensitively.
-- Fields:
--   zone    = where the quest is found (for your reference)
--   rewards = short description of the reward types
--   note    = advice on which reward to pick and for which classes
--
-- To add a quest: copy an existing entry, change the key to the lowercase
-- quest name, and fill in the fields. Use /reload in game to pick up changes.
-- ============================================================================

local IMPORTANT_QUESTS = {

    -- ========== HELLFIRE PENINSULA ==========
    ["overlord"] = {
        zone = "Hellfire Peninsula",
        rewards = "Trinkets",
        note = "All Roles. Great intro Defense Trinket for tanks.",
    },
    ["cruel intentions"] = {
        zone = "Hellfire Peninsula",
        rewards = "Trinkets",
        note = "All Roles. Great intro Defense Trinket for tanks.",
    },

    -- ========== ZANGARMARSH ==========
    ["fhwoor smash!"] = {
        zone = "Zangarmarsh",
        rewards = "Weapons",
        note = "Great Enhance Shaman Fist weapon.",
    },
    ["a spirit ally?"] = {
        zone = "Zangarmarsh (Horde Only)",
        rewards = "Caster Trinket",
        note = "Great for Mages, Priests, Warlocks, Ele Shaman, Boomkin.",
    },

    -- ========== TEROKKAR FOREST ==========
    ["torgos!"] = {
        zone = "Terokkar Forest",
        rewards = "Trinkets",
        note = "Great Hit Trinkets for Melee and Spell Hit.",
    },

    -- ========== NAGRAND ==========
    ["ring of blood: the final challenge"] = {
        zone = "Nagrand",
        rewards = "Weapons",
        note = "Good for Hunters, Dagger Rogues, HPal and Enh Shaman. Solid weapons overall but other classes get better upgrades from Nexus King Salhadaar.",
    },
    ["gavaxi"] = {
        zone = "Nagrand",
        rewards = "Healer Trinket",
        note = "Pre-Raid/BiS Healer Trinket. BiS for Resto Druid.",
    },
    ["the ultimate bloodsport"] = {
        zone = "Nagrand",
        rewards = "Offhands / Idols / Wands",
        note = "Great for all Healers, Warriors, Rogues and Hunters.",
    },
    ["forge camp: annihilated"] = {
        zone = "Nagrand",
        rewards = "Tank Chest, Agi Legs, Healer Helm",
        note = "HPal and Resto Shaman Helm, Surv Hunter legs, Tank chest.",
    },

    -- ========== BLADE'S EDGE MOUNTAINS ==========
    ["showdown"] = {
        zone = "Blade's Edge Mountains",
        rewards = "CLEFTHOOF HIDE LEGGINGS",
        note = "ALL MELEE CLASSES PICK CLEFTHOOF. IGNORE ALL OTHER OPTIONS. Pick off-spec over main-spec for legs. Also great caster helm.",
    },
    ["the hound-master"] = {
        zone = "Blade's Edge Mountains",
        rewards = "Necklaces",
        note = "Great for all roles. Scryer tanks should look at DPS/threat offspec necks. Better option in Netherstorm.",
    },

    -- ========== NETHERSTORM ==========
    ["nexus-king salhadaar"] = {
        zone = "Netherstorm",
        rewards = "Weapons",
        note = "Pre-Raid Feral Druid Staff, other solid caster weapons.",
    },
    ["the sigil of krasus"] = {
        zone = "Netherstorm",
        rewards = "Misc Armor",
        note = "Pre-Raid Feral Druid Belt, Pre-Heroics Pally Tank Legs.",
    },
    ["ar'kelos the guardian"] = {
        zone = "Netherstorm",
        rewards = "Melee Trinket, Healer Wand, Tank Cloak",
        note = "Pre-Raid Melee Trinket, Pre-Raid Priest Wand, Pre-Heroics Tank Cloak.",
    },
    ["dimensius the all-devouring"] = {
        zone = "Netherstorm",
        rewards = "Tank Trinket, Healer Armor",
        note = "Pre-Raid/BiS Pally Tank Trinket, HPal Legs or Chest.",
    },
    ["measuring warp energies"] = {
        zone = "Netherstorm",
        rewards = "1h Axe",
        note = "Great for Enhancement Shaman. 2.8 Speed. Pair with Nexus Claw in MH.",
    },
    ["special delivery to shattrath city"] = {
        zone = "Netherstorm",
        rewards = "SHATTRATH LEGGINGS",
        note = "RET PALADINS WILL NEVER REPLACE THIS. ALL MELEE AND TANKS SHOULD PICK THIS. DO NOT PICK THE PLATE CHEST.",
    },
    ["the flesh lies"] = {
        zone = "Netherstorm",
        rewards = "Flesh Handler's Gauntlets",
        note = "ALL MELEE PICK THESE. DO NOT PICK PLATE BRACERS. Pick off-spec over main-spec here. Also very good caster Boots.",
    },
    ["shutting down manaforge ara"] = {
        zone = "Netherstorm (Aldor: Healer Neck + Melee Ring / Scryer: Tank Neck + Caster Ring)",
        rewards = "Necklace or Ring",
        note = "Aldor: Pre-Raid Healer Neck and Melee Ring. Scryer: Pre-Raid Tank Neck and Caster Ring.",
    },

    -- ========== SHADOWMOON VALLEY ==========
    ["varedis must be stopped"] = {
        zone = "Shadowmoon Valley",
        rewards = "Weapons / Armor",
        note = "Pre-Raid Hunter Chest / Caster Sword. HUNTERS PICK CHEST, DO NOT PICK LEGS.",
    },
    ["dissension amongst the ranks..."] = {
        zone = "Shadowmoon Valley",
        rewards = "Rings",
        note = "Powerful Pre-Raid/BiS for all classes, especially Hunters, Rogues and Feral Druids.",
    },
    ["teron gorefiend, i am..."] = {
        zone = "Shadowmoon Valley",
        rewards = "Helmets",
        note = "Powerful Pre-Raid Helmets. ENHANCE AND HUNTERS PICK LEATHER, NOT MAIL.",
    },
    ["ally of the netherwing"] = {
        zone = "Shadowmoon Valley",
        rewards = "Offhands and Shield",
        note = "VERY GOOD PRE-RAID Shields and Caster offhands. Two separate shields for Warriors and Paladins.",
    },

    -- ========== DUNGEON QUESTS ==========
    ["someone else's hard work pays off"] = {
        zone = "Mana-Tombs",
        rewards = "Misc Armor",
        note = "Pre-Raid LEATHER healing gloves, great Heroic entry-level tank boots.",
    },
    ["hero of the brood"] = {
        zone = "Caverns of Time (Old Hillsbrad / Black Morass chain)",
        rewards = "Rings",
        note = "HIGHLY recommend anyone interested in tanking pick the tank ring. Incredibly powerful ring for raiding.",
    },
    ["brother against brother"] = {
        zone = "Sethekk Halls",
        rewards = "Necklaces",
        note = "Strong Necklaces for all roles. No agility option.",
    },
    ["the warlord's hideout"] = {
        zone = "The Steamvault",
        rewards = "Helmets",
        note = "Pre-Raid BiS Tank and DPS Helm. NO ONE SHOULD PICK MAIL. Hunters, Enh Shaman, Ret Pal pick Helm of the Claw. Solid Shadow Priest Cloth Helm.",
    },
    ["fel embers"] = {
        zone = "Shattered Halls (Alliance Only)",
        rewards = "Agility Shoulders",
        note = "Leather Agility Shoulders - great for Hunters before Beast Lord set. Can pick mail belt if no other options.",
    },

    -- NOTE: Dealer Jadyan in Netherstorm is a VENDOR, not a quest.
    -- Sells Void Talon (OH for Hunters) and Nexus-Claw (MH for Enh Shaman).
}

-- ============================================================================
-- END OF QUEST LIST - You should not need to edit below this line.
-- ============================================================================

local addOnName = ...
local alertFrame = nil
local ALERT_DURATION = 0 -- 0 = stay until dismissed (quest frame closes)

local function LookupQuest(questTitle)
    if not questTitle then return nil end
    local lower = string.lower(questTitle)

    -- Exact match first
    local exact = IMPORTANT_QUESTS[lower]
    if exact then return exact end

    -- Substring fallback: check if any key is contained in the quest title
    -- or if the quest title is contained in any key. This handles minor
    -- name differences like "Overlord" vs "Overlord's Command".
    for key, data in pairs(IMPORTANT_QUESTS) do
        if string.find(lower, key, 1, true) or string.find(key, lower, 1, true) then
            return data
        end
    end

    return nil
end

-- ============================================================================
-- Alert Frame
-- ============================================================================

local function CreateAlertFrame()
    if alertFrame then return alertFrame end

    local f = CreateFrame("Frame", "QuestRewardAlertFrame", UIParent, "BackdropTemplate")
    f:SetSize(420, 1)
    f:SetPoint("TOP", UIParent, "TOP", 0, -80)
    f:SetFrameStrata("DIALOG")
    f:SetFrameLevel(100)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)

    f:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
        tile = true, tileSize = 32, edgeSize = 24,
        insets = { left = 5, right = 5, top = 5, bottom = 5 },
    })
    f:SetBackdropColor(0.1, 0.0, 0.0, 0.95)

    local glow = f:CreateTexture(nil, "BACKGROUND", nil, -1)
    glow:SetPoint("TOPLEFT", f, "TOPLEFT", -8, 8)
    glow:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 8, -8)
    glow:SetColorTexture(1.0, 0.2, 0.0, 0.25)
    f.glow = glow

    local header = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    header:SetPoint("TOP", f, "TOP", 0, -12)
    header:SetTextColor(1.0, 0.1, 0.1)
    header:SetText("!! IMPORTANT QUEST REWARD !!")
    f.header = header

    local questName = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
    questName:SetPoint("TOP", header, "BOTTOM", 0, -6)
    questName:SetWidth(390)
    questName:SetJustifyH("CENTER")
    questName:SetTextColor(1.0, 0.82, 0.0)
    f.questName = questName

    local rewardLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    rewardLabel:SetPoint("TOPLEFT", f, "TOPLEFT", 14, -60)
    rewardLabel:SetTextColor(0.7, 0.7, 0.7)
    rewardLabel:SetText("Rewards:")
    f.rewardLabel = rewardLabel

    local rewardText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    rewardText:SetPoint("LEFT", rewardLabel, "RIGHT", 4, 0)
    rewardText:SetWidth(320)
    rewardText:SetJustifyH("LEFT")
    rewardText:SetTextColor(0.4, 1.0, 0.4)
    f.rewardText = rewardText

    local noteText = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    noteText:SetPoint("TOPLEFT", rewardLabel, "BOTTOMLEFT", 0, -8)
    noteText:SetWidth(390)
    noteText:SetJustifyH("LEFT")
    noteText:SetWordWrap(true)
    noteText:SetTextColor(1.0, 1.0, 1.0)
    f.noteText = noteText

    local zoneText = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    zoneText:SetPoint("TOPLEFT", noteText, "BOTTOMLEFT", 0, -6)
    zoneText:SetWidth(390)
    zoneText:SetJustifyH("LEFT")
    zoneText:SetTextColor(0.6, 0.6, 0.6)
    f.zoneText = zoneText

    local closeBtn = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    closeBtn:SetPoint("TOPRIGHT", f, "TOPRIGHT", -2, -2)
    closeBtn:SetScript("OnClick", function() f:Hide() end)

    f:Hide()
    alertFrame = f
    return f
end

local function ResizeAlertFrame()
    if not alertFrame then return end
    local bottomElement = alertFrame.zoneText
    if bottomElement and bottomElement:GetText() and bottomElement:GetText() ~= "" then
        local textBottom = bottomElement:GetStringHeight()
        local noteHeight = alertFrame.noteText:GetStringHeight()
        local totalHeight = 60 + alertFrame.rewardText:GetStringHeight() + 8 + noteHeight + 6 + textBottom + 16
        alertFrame:SetHeight(math.max(totalHeight, 100))
    else
        local noteHeight = alertFrame.noteText:GetStringHeight()
        local totalHeight = 60 + alertFrame.rewardText:GetStringHeight() + 8 + noteHeight + 16
        alertFrame:SetHeight(math.max(totalHeight, 90))
    end
end

local function ShowAlert(questTitle, data, isTurnIn)
    local f = CreateAlertFrame()

    if isTurnIn then
        f.header:SetText("!! CHOOSE YOUR REWARD CAREFULLY !!")
        f.header:SetTextColor(1.0, 0.0, 0.0)
        f:SetBackdropColor(0.15, 0.0, 0.0, 0.97)
        f.glow:SetColorTexture(1.0, 0.0, 0.0, 0.35)
    else
        f.header:SetText("!! IMPORTANT QUEST REWARD !!")
        f.header:SetTextColor(1.0, 0.4, 0.0)
        f:SetBackdropColor(0.1, 0.05, 0.0, 0.95)
        f.glow:SetColorTexture(1.0, 0.4, 0.0, 0.25)
    end

    f.questName:SetText(questTitle)
    f.rewardText:SetText(data.rewards or "")
    f.noteText:SetText(data.note or "")
    f.zoneText:SetText(data.zone and ("Zone: " .. data.zone) or "")

    f:Show()
    ResizeAlertFrame()

    if isTurnIn and PlaySound then
        PlaySound(8959)
    end
end

local function HideAlert()
    if alertFrame and alertFrame:IsShown() then
        alertFrame:Hide()
    end
end

-- ============================================================================
-- Event Handling
-- ============================================================================

local QRA = CreateFrame("Frame")
QRA:RegisterEvent("ADDON_LOADED")

function QRA:ADDON_LOADED(loadedName)
    if loadedName ~= addOnName then return end

    QRA:RegisterEvent("QUEST_DETAIL")
    QRA:RegisterEvent("QUEST_COMPLETE")
    QRA:RegisterEvent("QUEST_PROGRESS")

    if QuestFrame then
        QuestFrame:HookScript("OnHide", function()
            HideAlert()
        end)
    end

    if SelectQuestLogEntry then
        hooksecurefunc("SelectQuestLogEntry", function(questIndex)
            if not questIndex or questIndex == 0 then return end
            local questLogTitleText, _, _, isHeader = GetQuestLogTitle(questIndex)
            if isHeader then
                HideAlert()
                return
            end
            local data = LookupQuest(questLogTitleText)
            if data then
                ShowAlert(questLogTitleText, data, false)
            else
                HideAlert()
            end
        end)
    end

    if QuestLog_SetSelection then
        hooksecurefunc("QuestLog_SetSelection", function(questIndex)
            if not questIndex or questIndex == 0 then return end
            local questLogTitleText, _, _, isHeader = GetQuestLogTitle(questIndex)
            if isHeader then
                HideAlert()
                return
            end
            local data = LookupQuest(questLogTitleText)
            if data then
                ShowAlert(questLogTitleText, data, false)
            else
                HideAlert()
            end
        end)
    end

    if QuestLogFrame then
        QuestLogFrame:HookScript("OnHide", function()
            HideAlert()
        end)
    end

    print("|cFFFF6600QuestRewardAlert|r loaded - " .. self:CountQuests() .. " important quests tracked")
end

function QRA:CountQuests()
    local count = 0
    for _ in pairs(IMPORTANT_QUESTS) do
        count = count + 1
    end
    return count
end

function QRA:QUEST_DETAIL()
    local questTitle = GetTitleText()
    local data = LookupQuest(questTitle)
    if data then
        ShowAlert(questTitle, data, false)
    end
end

function QRA:QUEST_COMPLETE()
    local questTitle = GetTitleText()
    local data = LookupQuest(questTitle)
    if data then
        ShowAlert(questTitle, data, true)
    end
end

function QRA:QUEST_PROGRESS()
    local questTitle = GetTitleText()
    local data = LookupQuest(questTitle)
    if data then
        ShowAlert(questTitle, data, false)
    end
end

QRA:SetScript("OnEvent", function(self, event, ...)
    if self[event] then
        return self[event](self, ...)
    end
end)

-- Slash command to list all tracked quests
SLASH_QUESTREWARDALERT1 = "/qra"
SlashCmdList["QUESTREWARDALERT"] = function(msg)
    local cmd = string.lower(msg or "")
    if cmd == "list" then
        print("|cFFFF6600QuestRewardAlert|r - Tracked quests:")
        local sorted = {}
        for name, data in pairs(IMPORTANT_QUESTS) do
            table.insert(sorted, { name = name, data = data })
        end
        table.sort(sorted, function(a, b) return a.data.zone < b.data.zone end)
        for _, entry in ipairs(sorted) do
            print("  |cFFFFFF00" .. entry.name .. "|r - " .. entry.data.rewards .. " (" .. entry.data.zone .. ")")
        end
    elseif cmd == "test" then
        local testName, testData
        for name, data in pairs(IMPORTANT_QUESTS) do
            testName = name
            testData = data
            break
        end
        if testName then
            ShowAlert(testName, testData, true)
            print("|cFFFF6600QuestRewardAlert|r - Showing test alert for: " .. testName)
        end
    else
        print("|cFFFF6600QuestRewardAlert|r Commands:")
        print("  |cFFFFFF00/qra list|r - List all tracked quests")
        print("  |cFFFFFF00/qra test|r - Show a test alert")
    end
end
