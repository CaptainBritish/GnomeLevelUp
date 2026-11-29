local ADDON_NAME, ns = ...

local BUTTON_NAME = "GnomeLevelUp"
local ICON_PATH = "Interface\\AddOns\\GnomeLevelUp\\Textures\\minimap-button.tga"
---@class GLUMinimapButton: LibDBIcon.button
---@field trainingBadge Frame|table
local iconButton
local trainingCount, countQueued = 0, false

function ns.RefreshMinimapTrainingCount()
    if not iconButton or countQueued then return end
    countQueued = true
    C_Timer.After(.35, function()
        countQueued = false
        local enabled = ns.db and ns.db.enabled ~= false and ns.db.minimapButtonShown ~= false
            and ns.db.minimapTrainingCount ~= false and ns.SupportsTrainerData()
        trainingCount = enabled and ns.GetUnlearnedTrainerCount(tonumber(UnitLevel("player")) or 0) or 0
        iconButton.trainingBadge.text:SetText(trainingCount > 9 and "9+" or tostring(trainingCount))
        iconButton.trainingBadge:SetShown(trainingCount > 0)
    end)
end

local function GetButtonDatabase()
    if ns.EnsureDatabase then ns.EnsureDatabase() end

    -- LibDBIcon stores the minimap position as an angle in minimapPos.
    if ns.db.minimapPos == nil then
        ns.db.minimapPos = ns.db.minimapAngle or 225
    end
    ns.db.hide = ns.db.minimapButtonShown == false
    return ns.db
end

local function OnClick(_, mouseButton)
    if mouseButton == "RightButton" then
        ns.ReplayLastLevelUp()
    elseif mouseButton == "MiddleButton" then
        ns.PreviewLevelUp()
    elseif ns.ToggleOptions then
        ns.ToggleOptions()
    end
end

local function OnTooltipShow(tooltip)
    tooltip:AddLine("GnomeLevelUp")
    if trainingCount > 0 then tooltip:AddLine(ns.L("%d skills left to train", trainingCount), 1, .82, 0) end
    tooltip:AddLine(ns.L("Click to open options"), 1, 1, 1)
    tooltip:AddLine(ns.L("Right-click: Replay last level-up"), 1, 1, 1)
    tooltip:AddLine(ns.L("Middle-click: Preview Level-Up"), 1, 1, 1)
    tooltip:AddLine(ns.L("Drag to move"), 1, 1, 1)
    ns.ApplyTooltipLocaleFont(tooltip)
end

function ns.SetMinimapButtonShown(shown)
    if not iconButton then return end

    ns.db.minimapButtonShown = shown ~= false
    ns.db.hide = not ns.db.minimapButtonShown
    local dbIcon = LibStub("LibDBIcon-1.0", true)
    if not dbIcon then return end

    if ns.db.hide then
        dbIcon:Hide(BUTTON_NAME)
    else
        dbIcon:Show(BUTTON_NAME)
    end
    ns.RefreshMinimapTrainingCount()
end

local function CreateMinimapButton()
    if iconButton or not Minimap then return end

    local broker = LibStub("LibDataBroker-1.1")
    local dbIcon = LibStub("LibDBIcon-1.0")
    local db = GetButtonDatabase()
    local dataObject = broker:NewDataObject(BUTTON_NAME, {
        type = "launcher",
        icon = ICON_PATH,
        OnClick = OnClick,
        OnTooltipShow = OnTooltipShow,
    })

    db.showInCompartment = true
    dbIcon:Register(BUTTON_NAME, dataObject, db)
    local button = dbIcon:GetMinimapButton(BUTTON_NAME)
    ---@cast button GLUMinimapButton
    iconButton = button
    ns.minimapButton = iconButton
    local badge = CreateFrame("Frame", nil, iconButton)
    badge:SetSize(16, 14)
    badge:SetPoint("BOTTOMRIGHT", iconButton, "BOTTOMRIGHT", 3, -1)
    badge:SetFrameLevel(iconButton:GetFrameLevel() + 4)
    badge:EnableMouse(false)
    local background = badge:CreateTexture(nil, "BACKGROUND")
    background:SetAllPoints()
    background:SetTexture("Interface\\AddOns\\GnomeLevelUp\\Textures\\minimap-badge.tga")
    background:SetVertexColor(.18, .08, .27, .95)
    badge.text = badge:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    badge.text:SetAllPoints();badge.text:SetTextColor(1, .82, 0)
    badge:Hide()
    iconButton.trainingBadge = badge
    ns.SetMinimapButtonShown(ns.db.minimapButtonShown ~= false)
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_LOGIN")
for _, event in ipairs({"PLAYER_ENTERING_WORLD", "PLAYER_LEVEL_UP", "SPELLS_CHANGED", "LEARNED_SPELL_IN_SKILL_LINE",
    "TRAINER_UPDATE", "TRAINER_CLOSED"}) do frame:RegisterEvent(event) end
frame:SetScript("OnEvent", function(_, event)
    if event == "PLAYER_LOGIN" then CreateMinimapButton() end
    ns.RefreshMinimapTrainingCount()
end)
