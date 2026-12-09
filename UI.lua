local ADDON_NAME, ns = ...

local BASE_BG_FADE_DURATION = 0.25
local BASE_CONTENT_FADE_DURATION = 0.30
local BASE_STAT_STAGGER_BASE = 0.30
local BASE_STAT_STAGGER_STEP = 0.08
local BASE_STAT_SLIDE_DURATION = 0.30
local STAT_SLIDE_DISTANCE_X = 50      -- pixels each stat line slides in from
local UI_METRICS = {
    statLineHeight = 26, minimumStatLineHeight = 18,
    abilityTopGap = 8, modernAbilityPadding = 12, texturedAbilityPadding = 24,
    horizontalStatsOnlyPortraitInset = 12, horizontalStatsOnlyOffset = 24,
    horizontalTopPadding = 8, horizontalBottomPadding = 12,
    horizontalTimelinePadding = 2,
    texturedVerticalBottomPadding = 20, texturedHorizontalMaxBottomPadding = 8,
    verticalStatsHeadingGap = 18, levelTextBaseScale = 1.43, levelTextBaseOffset = -2, maxLevelTextScale = 1.20,
    portraitLevelGap = 9, horizontalPortraitLevelGap = 9,
    automaticCloseSpeed = .85, manualCloseSpeed = 2,
    modernCloseSeconds = .60, texturedCloseSeconds = .5, dividerRevealSeconds = .60,
    textMeasurementLimit = 512,
    scrollbarThickness = 8,
    recordLabelCycle = 2, recordLabelFade = .2,
    scrollbarHitInsetX = 6, statScrollbarHitInsetY = 4, abilityScrollbarHitInsetY = 5,
    verticalPortraitGrowth = 1.25,
    modernVerticalFadeTail = 52, modernVerticalStatsFadeTail = 84, modernVerticalBottomLineGap = 8,
}
local STAT_LINE_HEIGHT = UI_METRICS.statLineHeight
local DEFAULT_FONT_PATH = ns.DEFAULT_FONT_PATH or "Fonts\\FRIZQT__.TTF"
local SECTION_DIVIDER_HEIGHT = 3
local SEPARATOR_TEXTURE = "Interface\\AddOns\\GnomeLevelUp\\Textures\\seperator"
local DEFAULT_SECTION_PADDING = 8
local WHITE_COLOR = { 1, 1, 1 }
local BLACK_COLOR = { 0, 0, 0 }
local content

local FRAME_WIDTH = 460
local TEXT_WIDTH = FRAME_WIDTH - 60
local DEFAULT_TEXT_WIDTH = TEXT_WIDTH
local COMPACT_MAX_SKILLS = 5
local MODEL_VIEWPORT_RATIO = 0.952
local PLAYER_PORTRAIT_SIZE = 90
local CLASS_ICON_SIZE = PLAYER_PORTRAIT_SIZE
local PORTRAIT_RING_PADDING = 6

local function IsPlayerPortrait()
    return ns.db and (ns.GetEffectivePortraitMode() == "player" or ns.GetEffectivePortraitMode() == "player3d")
end

local function PortraitBaseSize()
    return IsPlayerPortrait() and PLAYER_PORTRAIT_SIZE or CLASS_ICON_SIZE
end

local function PortraitScale()
    local scale = tonumber(ns.db and ns.db.playerPortraitScale) or 1.0
    return math.max(0.5, math.min(2.0, scale))
end

local function PortraitIconSize()
    return IsPlayerPortrait() and PortraitBaseSize() * PortraitScale()
        * (ns.db and ns.db.horizontalMode and 1.6 * (content and content.portraitFit or 1) or UI_METRICS.verticalPortraitGrowth) or CLASS_ICON_SIZE
end

local function PortraitArtworkSize()
    return PortraitIconSize() * (ns.db and ns.GetEffectivePortraitMode() == "player" and 0.95 or 1)
end

local function PortraitRingSize()
    if ns.db and ns.GetEffectivePortraitMode() == "none" then return 0 end
    local padding = PORTRAIT_RING_PADDING
    if IsPlayerPortrait() and ns.db and not ns.db.horizontalMode then
        padding = padding * UI_METRICS.verticalPortraitGrowth
    end
    return PortraitIconSize() + padding
end

local function PortraitRingScale()
    local scale = tonumber(ns.db and ns.db[ns.GetPortraitRingSettingKey("Scale")]) or 1.0
    return math.max(0.5, math.min(2.0, scale))
end

local function ModelPortraitDiameter()
    local size = PortraitIconSize()
    if ns.db and ns.HasPortraitRingArtwork() then
        size = math.min(size, PortraitRingSize() * PortraitRingScale() * 0.90)
    end
    return math.max(1, size)
end

local function ModelViewportRatio()
    local size = math.max(25, math.min(300, ns.GetPlayerModelSetting("portraitModelViewportSize")))
    return MODEL_VIEWPORT_RATIO * size / 100
end

local render = {}

-- Model-depth masking adapted from Animated Default Portraits by dvd (2026).
-- See THIRD_PARTY_NOTICES.md. Texture masks alone cannot clip PlayerModel.
local modelMaskState
function render.ConfigurePortraitMask(mask)
    if not mask.portraitMaskConfigured then mask:MakeCurrentCameraCustom() end
    mask:SetCameraFacing(math.pi / 2)
    mask:SetPosition(0.1118, 0, -0.2837)
    mask:SetCameraPosition(0, 14 * 0.6, 0)
    mask:SetCameraRoll(mask.portraitMaskRoll)
    mask.portraitMaskConfigured = true
    if modelMaskState then modelMaskState.inset, modelMaskState.scale = nil, nil end
end

local function UpdateModelMaskGeometry(diameter)
    if not modelMaskState then return end
    local model = content.playerModel
    local opening = diameter * math.max(25, math.min(300,
        ns.GetPlayerModelSetting("portraitModelMaskSize"))) / 100
    local inset = (model:GetWidth() - opening) / 2 - 130 * opening
    if modelMaskState.inset ~= inset then
        for _, mask in ipairs(modelMaskState.models) do mask:SetViewInsets(inset, inset, inset, inset) end
        modelMaskState.inset = inset
    end
    -- Model cameras use diagonal FOV. The mask was calibrated at 16:9;
    -- compensate for screen aspect so a given opening stays the same size.
    local width, height = UIParent:GetWidth(), UIParent:GetHeight()
    local aspect = height > 0 and width > 0 and width / height or 16 / 9
    local fovScale = math.sqrt((1 + aspect * aspect) / (1 + (16 / 9)^2))
    local scale = 0.6 * fovScale / math.max(0.01, model:GetEffectiveScale())
    if modelMaskState.scale ~= scale then
        for _, mask in ipairs(modelMaskState.models) do mask:SetModelScale(scale) end
        modelMaskState.scale = scale
    end
end

local function CreateModelMask()
    local model = content.playerModel
    local models = {}
    for i = 1, 2 do
        local mask = CreateFrame("Model", nil, model)
        mask:SetFrameStrata("BACKGROUND")
        mask:SetFixedFrameStrata(true)
        mask:SetFrameLevel(0)
        mask:SetFixedFrameLevel(true)
        mask:SetAllPoints(model)
        mask.portraitMaskRoll = -0.17 + (i - 1) * math.pi / 12
        if mask.SetKeepModelOnHide then mask:SetKeepModelOnHide(true) end
        -- The asset can finish loading after the initial camera setup.
        pcall(mask.SetScript, mask, "OnModelLoaded", function(self)
            self.portraitMaskConfigured = nil
            render.ConfigurePortraitMask(self)
        end)
        mask:SetModel(587744) -- Built-in gears model with a circular opening.
        mask:SetPaused(true)
        render.ConfigurePortraitMask(mask)
        -- Nonzero alpha keeps depth occlusion active without a visible cover.
        mask:SetIgnoreParentAlpha(true)
        mask:SetAlpha(0.0001)
        mask:SetModelAlpha(0.0001)
        models[i] = mask
    end
    modelMaskState = { models = models }
    content.modelMasks = models
    UpdateModelMaskGeometry(ModelPortraitDiameter())
end

local function PortraitRingOffset()
    local offset = ns.db and ns.db[ns.GetPortraitRingSettingKey("Offset")]
    return tonumber(offset and offset.x) or 0, tonumber(offset and offset.y) or 0
end

local function Speed()
    local mult = (ns.db and ns.db.animSpeedMultiplier) or 1.0
    if mult <= 0 then mult = 1.0 end
    return mult
end

local function SectionPadding()
    local padding = ns.GetSectionPadding and ns.GetSectionPadding() or DEFAULT_SECTION_PADDING
    return math.max(0, math.min(30, padding))
end

local function IsCompactLayout()
    return ns.db and (ns.db.horizontalMode == true or ns.db.compactMode == true)
end

local function IsHorizontalLayout()
    return ns.db and ns.db.horizontalMode == true
end

local function PortraitColumnWidth()
    if ns.db and ns.GetEffectivePortraitMode() == "none" then return IsCompactLayout() and 110 or 140 end
    local offsetX = PortraitRingOffset()
    return math.max(IsCompactLayout() and 140 or 176, PortraitRingSize() * PortraitRingScale() + math.abs(offsetX) * 2 + 24)
end

local function HorizontalColumnCount()
    if content and not ns.AbilitySectionVisible(content.currentTrainerAbilities) then return 1 end
    return content and #(content.currentWarlockPetAbilities or {}) > 0 and 3 or 2
end

local function TrainingWidth(viewport)
    return math.max(1, (viewport.horizontalWidth or TEXT_WIDTH) * (viewport.layoutScale or 1))
end

local function SectionGap()
    local padding = SectionPadding()
    if IsCompactLayout() and IsHorizontalLayout() then return padding end
    return IsCompactLayout() and math.max(2, padding - 2) or padding
end

local function AbilityIconGap()
    return IsCompactLayout() and 6 or 10
end

local function UseHorizontalAbilityScroll()
    return ns.db and (ns.db.useHorizontalAbilityScroll == true or IsCompactLayout())
end

local frame = CreateFrame("Frame", "GnomeLevelUpFrame", UIParent)
frame:SetSize(FRAME_WIDTH, 300) -- height is recomputed to fit the content on every show
frame:SetPoint("CENTER", UIParent, "CENTER", 0, 90)
frame:SetFrameStrata("HIGH")
frame:SetClampedToScreen(true)
frame:SetMovable(true)
-- SavedVariables own both layout positions; do not also restore WoW's layout cache.
if type(frame.SetDontSavePosition) == "function" then frame:SetDontSavePosition(true) end
if type(frame.SetUserPlaced) == "function" then frame:SetUserPlaced(false) end
frame:EnableMouse(true)
frame:RegisterForDrag("LeftButton")
frame:SetScript("OnDragStart", function(self)
    if ns.db and ns.db.lockFramePosition then return end
    render.dragging = true
    self:StartMoving()
end)
frame:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    render.dragging = nil
    if not ns.db or ns.db.lockFramePosition then return end
    -- Capture the dragged anchor before clearing the native layout-cache flag.
    local point, _, relativePoint, x, y = self:GetPoint(1)
    if point and relativePoint and x and y then
        ns.db[IsHorizontalLayout() and "horizontalFramePosition" or "framePosition"] = {
            point = point,
            relativePoint = relativePoint,
            x = x,
            y = y,
        }
        -- Rebase ongoing record-row growth on the user's new position.
        render.timeRowOrigin = {height = self:GetHeight(), point = {point, UIParent, relativePoint, x, y}}
        if type(self.SetUserPlaced) == "function" and self:IsMovable() then self:SetUserPlaced(false) end
        ns.PositionFrame(self)
        if ns.SaveActiveProfile then ns.SaveActiveProfile() end
    end
end)
frame:SetScript("OnMouseUp", function(self, button)
    if button == "RightButton" and ns.db and ns.db.rightClickClose then
        ns.DismissLevelUp()
    end
end)
ns.levelUpFrame = frame
frame:Hide()

local closeButton = CreateFrame("Button", nil, frame)
closeButton:SetSize(30, 30)
closeButton:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -8, -8)
closeButton:SetFrameLevel(frame:GetFrameLevel() + 10)
local closeText = closeButton:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
closeText:SetAllPoints()
closeText:SetJustifyH("CENTER")
closeText:SetJustifyV("MIDDLE")
closeText:SetTextColor(1, 1, 1, 1)
local closeIcon = closeButton:CreateTexture(nil, "OVERLAY")
closeIcon:SetPoint("CENTER")
closeIcon:SetSize(24, 24)

do
    local button = CreateFrame("Button", nil, frame)
    render.pinButton = button
    button:SetSize(24, 30)
    button:SetPoint("RIGHT", closeButton, "LEFT", 0, 0)
    button:SetFrameLevel(closeButton:GetFrameLevel())
    if button.RegisterForClicks then button:RegisterForClicks("LeftButtonUp") end
    local glyph = button:CreateTexture(nil, "OVERLAY")
    glyph:SetPoint("LEFT", button, "LEFT", 2, 0)
    glyph:SetSize(20, 20)
    glyph:Hide()
    local glyphText = button:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    glyphText:SetPoint("CENTER", glyph, "CENTER")
    glyphText:Hide()
    local glyphStyle, glyphFontSize
    local fallbackGlyphs = { xbox = "Y", playstation = "△", nintendo = "X" }
    function render.RefreshPinGlyph(style)
        local size = ns.GetThemeFontSize("pinGlyph", 12)
        if glyphFontSize ~= size then
            glyphFontSize = size
            glyphText:SetFont(DEFAULT_FONT_PATH, size, "")
        end
        if glyphStyle == style then return end
        glyphStyle = style
        local hint = fallbackGlyphs[style]
        button:SetWidth(hint and 44 or 24)
        local hasAtlas = hint and ns.ApplyControllerGlyph(glyph, "pin", style)
        glyph:SetShown(hasAtlas == true)
        if hint then glyphText:SetText(hint) end
        glyphText:SetShown(hint ~= nil and not hasAtlas)
    end
    local pieces = {}
    for _, shape in ipairs({ {10, 2, 6}, {5, 5, 2.5}, {12, 2, -1}, {2, 5, -4.5} }) do
        local piece = button:CreateTexture(nil, "OVERLAY")
        piece:SetSize(shape[1], shape[2])
        piece:SetPoint("CENTER", button, "RIGHT", -12, shape[3])
        pieces[#pieces + 1] = piece
    end
    local pausedByOptions = false
    local pinHighlighted
    local function ShowTooltip()
        if not GameTooltip then return end
        GameTooltip:SetOwner(button, "ANCHOR_TOP")
        GameTooltip:SetText(ns.L(render.pinned and "Unpin level-up popup" or "Pin level-up popup"))
        if pausedByOptions then GameTooltip:AddLine(ns.L("Preview paused by Options."), .8, .8, .8) end
        GameTooltip:Show()
    end
    function render.UpdatePinButton(optionsPaused)
        pausedByOptions = optionsPaused == true
        local highlighted = render.pinned or pausedByOptions
        if pinHighlighted ~= highlighted then
            pinHighlighted = highlighted
            for _, piece in ipairs(pieces) do
                if highlighted then piece:SetColorTexture(1, .82, .25, 1)
                else piece:SetColorTexture(1, 1, 1, .7) end
            end
        end
        if GameTooltip and GameTooltip.IsOwned and GameTooltip:IsOwned(button) then
            if frame:IsShown() and button:IsMouseEnabled() then ShowTooltip() else GameTooltip:Hide() end
        end
    end
    button:SetScript("OnEnter", ShowTooltip)
    local function HideTooltip()
        if GameTooltip and GameTooltip.IsOwned and GameTooltip:IsOwned(button) then GameTooltip:Hide() end
    end
    button:SetScript("OnLeave", HideTooltip)
    button:SetScript("OnHide", HideTooltip)
    function render.TogglePin()
        if not frame:IsShown() or frame.closingInputSuppressed then return end
        render.pinned = not render.pinned
        ns.RefreshPreviewSuspension()
    end
    button:SetScript("OnClick", function()
        if ns.db and not ns.db.clickThrough then render.TogglePin() end
    end)
    render.UpdatePinButton()
end

local lastControllerUIState
local function SyncControllerDefaults(active)
    if ns.db then
        if active and ns.db.ignoreMouseoverDelayUserSet ~= true then
            ns.db.ignoreMouseoverDelay = true
        elseif not active and lastControllerUIState == true
            and ns.db.ignoreMouseoverDelayUserSet ~= true then
            ns.db.ignoreMouseoverDelay = false
        end
    end
    lastControllerUIState = active == true
end

local function IsControllerUIActive()
    if ns.GetCurrentFlavor() == "retail" then
        SyncControllerDefaults(false)
        return false
    end
    local detected = false
    -- Match the controller mode used by the options window.
    local style
    local explicitKeyboardStyle = false
    if type(GetCVar) == "function" then
        local ok, value = pcall(GetCVar, "InputDeviceInterfaceStyle")
        if ok then
            style = value
            explicitKeyboardStyle = value == "0" or value == "keyboard"
        end
    end
    if style == "1" or style == "gamepad" then
        SyncControllerDefaults(true)
        return true
    end
    -- Prefer C_CVar; legacy GetCVar can return the previous interface style.
    if C_CVar and type(C_CVar.GetCVar) == "function" then
        local ok, value = pcall(C_CVar.GetCVar, "InputDeviceInterfaceStyle")
        if ok and (value == "1" or value == "gamepad") then
            SyncControllerDefaults(true)
            return true
        end
        if ok and (value == "0" or value == "keyboard") then explicitKeyboardStyle = true end
    end
    if explicitKeyboardStyle then
        SyncControllerDefaults(false)
        return false
    end
    if C_GamePad and type(C_GamePad.IsEnabled) == "function" then
        local ok, enabled = pcall(C_GamePad.IsEnabled)
        if ok and enabled == true then detected = true end
    end
    -- Fall back to the UI-mode CVar when C_GamePad.IsEnabled is unavailable.
    if not detected and type(GetCVarBool) == "function" then
        local ok, enabled = pcall(GetCVarBool, "GamePadEnable")
        if ok and enabled == true then detected = true end
    end
    if not detected and type(GetCVar) == "function" then
        local ok, enabled = pcall(GetCVar, "GamePadEnable")
        if ok and (enabled == "1" or enabled == "true") then detected = true end
    end
    SyncControllerDefaults(detected)
    return detected
end
ns.IsControllerUIActive = IsControllerUIActive

local function ControllerLabelStyle()
    -- Forever does not expose a stable controller-family API to addons. Let
    -- the player choose the glyph family once instead of guessing from CVars.
    local style = ns.db and ns.db.controllerGlyphStyle
    if style == "none" then return "none" end
    if style == "playstation" or style == "nintendo" then return style end
    return "xbox"
end

local closeLabelStyle, closeLabelFontSize
local function RefreshCloseButtonLabel()
    frame.gluControllerActive = IsControllerUIActive()
    local style = frame.gluControllerActive and ControllerLabelStyle() or "none"
    render.RefreshPinGlyph(closeButton.gluGamePadEnabled and style or "none")
    if render.RefreshSkillRevealGlyph then
        render.RefreshSkillRevealGlyph(style, closeButton.gluGamePadEnabled == true and frame.gluControllerActive)
    end
    local size = ns.GetThemeFontSize("closeButton", 12)
    if closeLabelStyle == style and closeLabelFontSize == size then return end
    closeLabelStyle, closeLabelFontSize = style, size
    if style == "none" then
        closeIcon:Hide()
        closeText:SetFont(DEFAULT_FONT_PATH, size, "")
        closeText:SetText("X")
        closeText:Show()
        return
    end

    local atlasApplied = ns.ApplyControllerGlyph(closeIcon, "back", style)
    if atlasApplied then
        closeIcon:SetSize(24, 24)
        closeText:Hide()
        closeIcon:Show()
    else
        -- The text fallback keeps controller mode usable on clients that have
        -- the gamepad API but do not expose the new atlas regions to addons.
        closeIcon:Hide()
        closeText:SetFont(DEFAULT_FONT_PATH, size, "")
        closeText:SetText(style == "nintendo" and "A" or "B")
        closeText:Show()
    end
end
ns.RefreshControllerGlyph = RefreshCloseButtonLabel
ns.RefreshCloseButton = RefreshCloseButtonLabel

-- CVAR_UPDATE is not emitted consistently by Forever when a controller is
-- unplugged. Poll only while the popup is visible so the glyph disappears
-- promptly without adding a permanent update loop to the addon.
local controllerGlyphElapsed = 0
frame:SetScript("OnUpdate", function(_, elapsed)
    controllerGlyphElapsed = controllerGlyphElapsed + (elapsed or 0)
    if controllerGlyphElapsed < 0.20 then return end
    controllerGlyphElapsed = 0
    RefreshCloseButtonLabel()
end)

local function IsControllerBackButton(button)
    return button == "PAD2"
        or button == "PADB"
        or button == "PADBACK"
        or button == "GAMEPAD_BUTTON_B"
        or button == "GAMEPAD_B"
end

-- Route popup actions through the same Forever gamepad receiver.
if (ns.GetCurrentFlavor() ~= "retail")
    and type(closeButton.EnableGamePadButton) == "function" then
    closeButton:EnableGamePadButton(true)
    closeButton.gluGamePadEnabled = true
    closeButton:SetScript("OnGamePadButtonDown", function(_, button)
        button = tostring(button or ""):upper()
        if IsControllerBackButton(button) then
            ns.DismissLevelUp()
        elseif frame.gluControllerActive then
            local style = ControllerLabelStyle()
            if (style == "nintendo" and (button == "PAD3" or button == "PADX"))
                or (style ~= "nintendo" and (button == "PAD4" or button == "PADY" or button == "PADTRIANGLE"
                    or button == "GAMEPAD_BUTTON_Y" or button == "GAMEPAD_Y")) then
                render.TogglePin()
            elseif (style == "nintendo" and (button == "PAD4" or button == "PADY"))
                or (style ~= "nintendo" and (button == "PAD3" or button == "PADX" or button == "PADSQUARE"
                    or button == "GAMEPAD_BUTTON_X" or button == "GAMEPAD_X")) then
                render.RevealAllControllerSkills()
            elseif button == "PAD1" then
                if render.RevealNextSkill then render.RevealNextSkill() end
            elseif button == "PADDUP" then
                render.MoveControllerAbility("up")
            elseif button == "PADDDOWN" then
                render.MoveControllerAbility("down")
            elseif button == "PADDLEFT" then
                render.MoveControllerAbility("left")
            elseif button == "PADDRIGHT" then
                render.MoveControllerAbility("right")
            end
        end
    end)
end
closeButton:SetScript("OnClick", function() ns.DismissLevelUp() end)
RefreshCloseButtonLabel()

function ns.ApplyFrameStrata(strata)
    local ok = pcall(frame.SetFrameStrata, frame, strata or "HIGH")
    if not ok then
        frame:SetFrameStrata("HIGH")
    end
end

function ns.ApplyFrameLock(locked)
    frame:SetMovable(locked ~= true)
end

local closingInputState

function ns.SetClosingClickThrough(active)
    if active then
        if closingInputState then return end
        closingInputState = {}
        frame.closingInputSuppressed = true
        render.RefreshSkillRevealGlyph()
        local function Suppress(widget)
            closingInputState[#closingInputState + 1] = {
                widget = widget,
                mouse = widget.IsMouseEnabled and widget:IsMouseEnabled() or false,
                wheel = widget.IsMouseWheelEnabled and widget:IsMouseWheelEnabled() or false,
            }
            if widget.EnableMouse then widget:EnableMouse(false) end
            if widget.EnableMouseWheel then widget:EnableMouseWheel(false) end
            if widget.GetChildren then for _, child in ipairs({widget:GetChildren()}) do Suppress(child) end end
        end
        Suppress(frame)
        if GameTooltip then GameTooltip:Hide() end
    else
        frame.closingInputSuppressed = nil
        if not closingInputState then return end
        for _, state in ipairs(closingInputState) do
            if state.widget.EnableMouse then state.widget:EnableMouse(state.mouse) end
            if state.widget.EnableMouseWheel then state.widget:EnableMouseWheel(state.wheel) end
        end
        closingInputState = nil
        ns.ApplyClickThrough(ns.db and ns.db.clickThrough)
    end
end

function ns.ApplyClickThrough(enabled)
    -- A click-through popup must not consume mouse input from the game world.
    local interactive = enabled ~= true and not frame.closingInputSuppressed
    frame:EnableMouse(interactive)
    if closeButton and closeButton.EnableMouse then
        closeButton:EnableMouse(interactive)
    end
    render.pinButton:EnableMouse(interactive)
    if not interactive and GameTooltip and GameTooltip.IsOwned and GameTooltip:IsOwned(render.pinButton) then
        GameTooltip:Hide()
    end
    if render.RefreshTimelineMouse then render.RefreshTimelineMouse() end
    if render.RefreshStatScrollMouse then render.RefreshStatScrollMouse() end
end

function ns.PositionFrame(f)
    if f == frame and render.dragging then return false end
    local horizontal = IsHorizontalLayout()
    local key = horizontal and "horizontalFramePosition" or "framePosition"
    local fallback = horizontal and ns.defaults.horizontalFramePosition or ns.defaults.framePosition
    local position = ns.db and ns.db[key]
    -- Older profiles sometimes carried the vertical default into this slot.
    local legacyCenter = horizontal and type(position) == "table"
        and position.point == "CENTER" and position.relativePoint == "CENTER"
        and (position.x or 0) == 0 and (position.y or 90) == 90
    if type(position) ~= "table" or not position.point or not position.relativePoint or legacyCenter then
        position = fallback
    end
    f:ClearAllPoints()
    f:SetPoint(position.point, UIParent, position.relativePoint, position.x or fallback.x, position.y or fallback.y)
    return false
end

-- Clip the repeated edge bands a few pixels inside the outside frame edge.
-- Their regions still run beneath the corner textures at both ends.
local backgroundWidth, backgroundHeight, backgroundHorizontal, backgroundHasPet
-- LayoutCustomBackground performs a large number of anchor and size updates.
-- Keep a small invalidation counter so repeated popup/layout refreshes do not
-- rebuild an unchanged nine-slice background.
local backgroundLayoutVersion = 0
local laidOutBackgroundVersion = -1

local bg = CreateFrame("Frame", nil, frame)
bg:SetAllPoints(frame)
bg.modern = bg:CreateTexture(nil, "BACKGROUND", nil, -8)
bg.modern:SetTexture("Interface\\AddOns\\GnomeLevelUp\\Textures\\modern-veil.tga")
bg.modern:SetPoint("CENTER", bg, "CENTER")
bg.modern:SetSize(FRAME_WIDTH, 300)
if bg.CreateMaskTexture then
    local softEdge = bg:CreateMaskTexture()
    softEdge:SetAllPoints(bg.modern)
    softEdge:SetTexture("Interface\\AddOns\\GnomeLevelUp\\Textures\\modern-veil.tga", "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    bg.modern:AddMaskTexture(softEdge)
    bg.modernMask = softEdge
end
function bg.HideModernBackgroundFlash()
    if bg.modernFlashLeft then
        bg.modernFlashLeft:Hide()
        bg.modernFlashRight:Hide()
    end
    bg.modern:SetAlpha(1)
end

local function PaintModernFlash(texture, direction, startR, startG, startB, endR, endG, endB, opacity)
    texture:SetVertexColor(1, 1, 1, 1)
    if texture.SetGradient and type(CreateColor) == "function" then
        texture:SetGradient(direction, CreateColor(startR, startG, startB, opacity), CreateColor(endR, endG, endB, opacity))
    else
        -- Forever retains the gradient API removed from current Retail definitions.
        ---@cast texture { SetGradientAlpha: fun(self: Texture, orientation: string, ...: number) }
        texture.SetGradientAlpha(texture, direction, startR, startG, startB, opacity, endR, endG, endB, opacity)
    end
end

function bg.ShowModernBackgroundFlash(color, hue, strength, opacity, coverage, fromTop)
    if fromTop then coverage = .30 end
    if not bg.modernFlashLeft then
        for _, side in ipairs({"Left", "Right"}) do
            local texture = bg:CreateTexture(nil, "BACKGROUND", nil, -8)
            texture:SetTexture("Interface\\AddOns\\GnomeLevelUp\\Textures\\modern-veil.tga")
            if bg.modernMask then texture:AddMaskTexture(bg.modernMask) end
            bg["modernFlash" .. side] = texture
        end
    end
    local left, right = bg.modernFlashLeft, bg.modernFlashRight
    left:SetPoint("TOPLEFT", bg.modern, "TOPLEFT", 0, 0)
    if fromTop then
        local height = bg.modern:GetHeight()
        left:SetTexCoord(0, 1, 0, coverage)
        right:SetTexCoord(0, 1, coverage, 1)
        left:SetPoint("BOTTOMRIGHT", bg.modern, "BOTTOMRIGHT", 0, height * (1 - coverage))
        right:SetPoint("TOPLEFT", bg.modern, "TOPLEFT", 0, -height * coverage)
    else
        local width = bg.modern:GetWidth()
        left:SetTexCoord(0, coverage, 0, 1)
        right:SetTexCoord(coverage, 1, 0, 1)
        left:SetPoint("BOTTOMRIGHT", bg.modern, "BOTTOMRIGHT", -width * (1 - coverage), 0)
        right:SetPoint("TOPLEFT", bg.modern, "TOPLEFT", width * coverage, 0)
    end
    right:SetPoint("BOTTOMRIGHT", bg.modern, "BOTTOMRIGHT", 0, 0)
    local r, g, b = hue[1] + (color[1] - hue[1]) * strength,
        hue[2] + (color[2] - hue[2]) * strength, hue[3] + (color[3] - hue[3]) * strength
    local startR, startG, startB, endR, endG, endB = r, g, b, hue[1], hue[2], hue[3]
    -- Vertical gradients run from bottom to top, so the class colour is last.
    if fromTop then startR, startG, startB, endR, endG, endB = hue[1], hue[2], hue[3], r, g, b end
    local direction = fromTop and "VERTICAL" or "HORIZONTAL"
    local gradient, solid = fromTop and right or left, fromTop and left or right
    PaintModernFlash(gradient, direction, startR, startG, startB, endR, endG, endB, opacity)
    -- Reset the pooled region's gradient too when its role changes on rotation.
    if fromTop then PaintModernFlash(solid, direction, r, g, b, r, g, b, opacity)
    else PaintModernFlash(solid, direction, hue[1], hue[2], hue[3], hue[1], hue[2], hue[3], opacity) end
    -- Top-down flashes hold their colour over the top 30%, then fade
    -- to the background hue at the bottom. Horizontal flashes keep their split.
    bg.modern:SetAlpha(0)
    bg.modernFlashLeft:Show()
    right:Show()
end

bg.modernAccents = {}
for _, edge in ipairs({ "TOP", "BOTTOM" }) do
    local line = bg:CreateTexture(nil, "BACKGROUND", nil, -5)
    line:SetTexture(SEPARATOR_TEXTURE)
    line:SetSize(FRAME_WIDTH * 0.94, 2)
    line:SetPoint(edge, bg, edge, 0, edge == "TOP" and -20 or 20)
    bg.modernAccents[#bg.modernAccents + 1] = line
end

-- Custom backgrounds use a nine-slice so corners keep their shape while the
-- center can be scaled or tiled to fit the dynamically sized panel.
local BACKGROUND_PIECES = {
    "topLeft", "top", "topRight", "left", "center", "right",
    "bottomLeft", "bottom", "bottomRight",
}
local EDGE_PIECES = {
    top = true,
    bottom = true,
    left = true,
    right = true,
}
bg.customPieces = {}
for _, name in ipairs(BACKGROUND_PIECES) do
    -- Edge bands sit below the corners, allowing their repeats to continue
    -- underneath the corner artwork without leaking over it.
    local subLevel = EDGE_PIECES[name] and -7 or -6
    local texture = bg:CreateTexture(nil, "BACKGROUND", nil, subLevel)
    texture:Hide()
    bg.customPieces[name] = texture
end

-- The center/background must remain underneath the entire nine-slice, including
-- the corner squares. Edge bands are drawn below corners so authored corner
-- alpha can reveal the neighboring edge art instead of the game world.
--
-- Draw order: center backing (-8) -> continuous edge bands (-7) -> authored
-- corner pieces (-6).
bg.customBackingPieces = {}
bg.customBackingPieces.center = bg:CreateTexture(nil, "BACKGROUND", nil, -8)
bg.customBackingPieces.center:Hide()

local CORNER_UNDERLAYS = {
    { key = "topLeftTop",      source = "top" },
    { key = "topRightTop",     source = "top" },
    { key = "bottomLeftBottom",  source = "bottom" },
    { key = "bottomRightBottom", source = "bottom" },
    { key = "topLeftLeft",     source = "left" },
    { key = "bottomLeftLeft",  source = "left" },
    { key = "topRightRight",   source = "right" },
    { key = "bottomRightRight",source = "right" },
}
for _, info in ipairs(CORNER_UNDERLAYS) do
    local texture = bg:CreateTexture(nil, "BACKGROUND", nil, -7)
    texture:Hide()
    bg.customBackingPieces[info.key] = texture
end

local function GetBackgroundTheme()
    local selected = ns.GetSelectedCompositeTheme()
    if selected then return selected end
    local wanted = ns.db and ns.db.backgroundTheme
    for _, theme in ipairs(ns.CUSTOM_BACKGROUND_THEMES or {}) do
        if theme.value == wanted then return theme end
    end
end

-- Textured themes use a fixed content inset, independent of border artwork.
local function ThemeContentInset()
    return ns.db and ns.GetEffectiveBackgroundMode() ~= "MODERN" and ns.GetParticleValue(ns.FRAME_INSET_SETTING, "value") or 0
end

local BackgroundStyle = ns.GetBackgroundStyle
local SetBackgroundPiece = ns.PaintThemePiece

local function LayoutCustomBackground(theme)
    ns.LayoutThemeFrame(theme, bg, bg.customPieces, bg.customBackingPieces.center,
        frame:GetWidth(), frame:GetHeight())
    -- Continuous edges already run beneath the corners; old underlays stay hidden.
    for _, info in ipairs(CORNER_UNDERLAYS) do bg.customBackingPieces[info.key]:Hide() end
end

local function ModernBackdropWidth(width)
    local hasPet = IsHorizontalLayout() and content.petSpellsHeader and content.petSpellsHeader:IsShown()
    return width + (hasPet and 48 or 0)
end

function bg.GetModernFadeTail()
    if IsHorizontalLayout() then return 0 end
    return ns.NewAbilitiesEnabled() and UI_METRICS.modernVerticalFadeTail or UI_METRICS.modernVerticalStatsFadeTail
end

local function LayoutBackground()
    local w, h = frame:GetWidth(), frame:GetHeight()
    local custom = ns.db and ns.GetEffectiveBackgroundMode() == "CUSTOM"
    local horizontal = IsHorizontalLayout()
    local hasPet = horizontal and content.petSpellsHeader and content.petSpellsHeader:IsShown() or false
    local fadeTail = bg.GetModernFadeTail()
    if w == backgroundWidth and h == backgroundHeight and horizontal == backgroundHorizontal and hasPet == backgroundHasPet
        and bg.fadeTail == fadeTail
        and (not custom or laidOutBackgroundVersion == backgroundLayoutVersion) then
        return
    end
    backgroundWidth, backgroundHeight, backgroundHorizontal, backgroundHasPet = w, h, horizontal, hasPet
    bg.fadeTail = fadeTail
    bg.modern:ClearAllPoints()
    bg.modern:SetPoint("CENTER", bg, "CENTER", 0, -fadeTail / 2)
    bg.modern:SetSize(ModernBackdropWidth(w), h + fadeTail)
    for i, line in ipairs(bg.modernAccents) do
        line.fullWidth = w * 0.94
        line:SetWidth(line.fullWidth)
        line:ClearAllPoints()
        if i == 1 then line:SetPoint("TOP", bg, "TOP", 0, -20)
        else line:SetPoint("BOTTOM", bg, "BOTTOM", 0, horizontal and 20 or -UI_METRICS.modernVerticalBottomLineGap) end
    end
    local theme = GetBackgroundTheme()
    if theme then LayoutCustomBackground(theme) end
    if custom and theme and BackgroundStyle() == "fill" then
        -- Geometry can change without a colour/texture selection (for example
        -- when the timing row expands). Recalculate the crop for those bounds.
        SetBackgroundPiece(bg.customBackingPieces.center, "center", theme.textures.center,
            bg.appliedOpacity or ns.GetBackgroundFillOpacity(), false)
    end
    laidOutBackgroundVersion = backgroundLayoutVersion
end
LayoutBackground()

-- Keep background opacity separate from the content animation.
function ns.ApplyBackgroundAppearance(opacityOverride)
    backgroundLayoutVersion = backgroundLayoutVersion + 1
    -- Fill coordinates depend on the destination dimensions for this layout.
    LayoutBackground()
    local theme = GetBackgroundTheme()
    local backgroundMode = ns.GetEffectiveBackgroundMode()
    local useCustom = backgroundMode == "CUSTOM" and theme ~= nil
    local themeTextures = theme and theme.textures or nil
    bg.modern:SetShown(not useCustom)
    local modernColor = ns.db and ns.db.backgroundColor or BLACK_COLOR
    local opacity = opacityOverride or (ns.db and ns.db.bgOpacity) or 0.70
    local fillOpacity = ns.GetBackgroundFillOpacity(opacity)
    if ns.db and ns.db.backgroundMode == "CUSTOM" and backgroundMode == "MODERN" then
        local preferences = ns.db.themeHuePreferences
        local modern = preferences and preferences.background and preferences.background.NONE
        modernColor = modern and modern.color or BLACK_COLOR
        opacity = .80
        fillOpacity = opacity * (modern and modern.opacity or 1)
    end
    bg.appliedOpacity = fillOpacity
    bg.HideModernBackgroundFlash()
    bg.modern:SetVertexColor(modernColor[1], modernColor[2], modernColor[3], fillOpacity)
    local accent = ns.db and ns.db.colors and ns.db.colors.animatedElements or WHITE_COLOR
    for _, line in ipairs(bg.modernAccents) do
        line:SetShown(not useCustom)
        line:SetVertexColor(accent[1], accent[2], accent[3], opacity * 0.65)
    end
    if not useCustom then themeTextures = nil end
    for _, name in ipairs(BACKGROUND_PIECES) do
        local piece = bg.customPieces[name]
        if useCustom and name ~= "center" then
            local texture = themeTextures and themeTextures[name]
            SetBackgroundPiece(piece, name, texture, opacity, true)
        else
            -- The authored center slice is rendered by the dedicated backing
            -- layer so it is never double-blended. That backing extends beneath
            -- edges and corners; authored corner textures remain above it.
            piece:Hide()
        end
    end

    -- Deep center backing: use the center texture across the whole frame so
    -- transparent corner pixels reveal theme artwork instead of the world.
    local alpha = fillOpacity
    if useCustom then
        local centerTexture = themeTextures and themeTextures.center
        SetBackgroundPiece(bg.customBackingPieces.center, "center", centerTexture, alpha, false)
        for _, info in ipairs(CORNER_UNDERLAYS) do
            bg.customBackingPieces[info.key]:Hide()
        end
    else
        for _, piece in pairs(bg.customBackingPieces) do
            piece:Hide()
        end
    end
    LayoutBackground()
    if ns.RefreshMaxBackgroundTint then ns.RefreshMaxBackgroundTint(true) end
end

function ns.ApplyBackgroundOpacity(opacity)
    opacity = math.max(0, math.min(0.995, opacity or 0.70))
    ns.ApplyBackgroundAppearance(opacity)
end
ns.ApplyBackgroundAppearance()

content = CreateFrame("Frame", nil, frame)
content:SetAllPoints(frame)
ns.InstallLevelTimeline(render, frame, bg.modernAccents[2], bg.customPieces.bottom)

-- Fade portrait artwork as one layer, hidden while textures are rebuilt.
content.portraitArtwork = CreateFrame("Frame", nil, frame)
content.portraitArtwork:SetAllPoints(content)
content.portraitArtwork:SetFrameLevel(content:GetFrameLevel())
content.portraitArtwork:Hide()
local portraitPreparing = false
local entranceTimeline
-- Menus request suspension without changing the popup timer or page state.
local previewState = { active = false, timeoutPaused = false }

    -- Store every text layer so a font change updates the whole panel.
content.fontElements = {}
content.textLayers = {}
local function RegisterFontElement(fs, sizeOverride, flagsOverride)
    local _, size, flags = fs:GetFont()
    local entry = {
        fs = fs,
        size = sizeOverride or size,
        flags = flagsOverride or flags or "",
    }
    content.fontElements[#content.fontElements + 1] = entry
    return entry
end

function ns.ApplyFont(fontPath)
    if ns.RefreshThemeTypography then ns.RefreshThemeTypography() end
    fontPath = ns.GetPopupFontPath(fontPath)
    for _, entry in ipairs(content.fontElements) do
        if entry.fs == content.statsHeader or entry.fs.gluHeaderOwner == content.statsHeader then
            entry.fs.gluThemeFontRole = content.statPage == "secondary" and "secondaryStatsHeader" or "statsHeader"
        end
        local scale = entry.fs.gluFontScaleKey and ns.GetTextScale(entry.fs.gluFontScaleKey) or 1
        entry.fs:SetFont(fontPath, ns.GetThemeFontSize(entry.fs.gluThemeFontRole or "body", entry.size) * scale, entry.flags)
        if entry.fs.gluStatText then entry.fs.gluFixedStatHeight = nil end
    end
    if render.RefreshSectionDividers then render.RefreshSectionDividers() end
    local statSize = ns.GetThemeFontSize("stats", 20)
    for _, role in ipairs({"statLabel", "statOld", "statArrow", "statNew", "statDelta"}) do statSize = math.max(statSize, ns.GetThemeFontSize(role, 20)) end
    local statScale = ns.GetTextScale("statTextScale") * statSize / 20
    local statSizeChanged = render.appliedStatScale ~= statScale
    render.appliedStatScale = statScale
    STAT_LINE_HEIGHT = math.max(UI_METRICS.minimumStatLineHeight, math.ceil(UI_METRICS.statLineHeight * statScale))
    render.fitKey, render.headingFitKey = nil, nil
    for _, fs in ipairs(content.statLinePool or {}) do
        fs.statWordLayoutKey, fs.statWordMetricKey = nil, nil
        fs.slideFrame:SetHeight(STAT_LINE_HEIGHT)
    end
    if render.SyncScaledText then render.SyncScaledText() end
    if statSizeChanged and render.ReflowStatsForFont and frame:IsShown() then render.ReflowStatsForFont() end
    content.levelTimeMetricKey = nil
    if render.MeasureLevelTime then render.MeasureLevelTime() end
    if render.StylePaceRecord then render.StylePaceRecord() end
    RefreshCloseButtonLabel()
    if ns.RefreshVisualEffects then ns.RefreshVisualEffects() end
    if frame:IsShown() and ns.RefreshPopupLayout then ns.RefreshPopupLayout() end
end

local GLOW_ALPHA = 0.15
local GLOW_DIRS = {
    { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 },
    { -1, -1 }, { 1, 1 }, { -1, 1 }, { 1, -1 },
}

local function CurrentShadowAlpha(text)
    if text and text.wordLayoutActive then return 0 end
    if ns.db and ns.db.showTextShadow == false then return 0 end
    return text and text.glowAlpha or GLOW_ALPHA
end

local function EnsureGlowLayers(main)
    if main.glowsReady then return end
    main.glowsReady = true
    main.glows = main.glows or {}
    local r, g, b = main:GetTextColor()
    local fontPath, fontSize, fontFlags = main:GetFont()
    -- Restore the authored coloured glow. A faint native drop shadow cannot
    -- reproduce the coverage of the original eight offset text layers.
    for i, dir in ipairs(GLOW_DIRS) do
        local glow = main:GetParent():CreateFontString(nil, "ARTWORK", main.template)
        if fontPath and fontSize then glow:SetFont(fontPath, fontSize, fontFlags or "") end
        local glowOffsetY = tonumber(main.glowOffsetY) or 0
        glow:SetPoint("TOPLEFT", main, "TOPLEFT", dir[1] * main.glowRadius, dir[2] * main.glowRadius + glowOffsetY)
        glow:SetPoint("TOPRIGHT", main, "TOPRIGHT", dir[1] * main.glowRadius, dir[2] * main.glowRadius + glowOffsetY)
        glow:SetText(main:GetText() or "")
        if main.GetJustifyH then glow:SetJustifyH(main:GetJustifyH()) end
        if main.GetJustifyV then glow:SetJustifyV(main:GetJustifyV()) end
        -- The level label has intrinsic sizing from its font template. Adding
        -- explicit width/height while it is still empty shifts its glow above
        -- the later populated text, so keep that one glow set intrinsically.
        if not main.glowUseIntrinsicSize then
            if main.GetWidth then glow:SetWidth(main:GetWidth()) end
            if main.GetHeight then glow:SetHeight(main:GetHeight()) end
            if main.GetWordWrap then glow:SetWordWrap(main:GetWordWrap()) end
        end
        -- Text colour has full alpha; only the region alpha fades the glow.
        glow:SetTextColor(r or 1, g or 1, b or 1, 1)
        glow:SetAlpha(CurrentShadowAlpha(main))
        glow:SetShown(main:IsShown())
        main.glows[i] = glow
        glow.gluHeaderOwner = main
        glow.gluFontScaleKey = main.gluFontScaleKey
        glow.gluThemeFontRole = main.gluThemeFontRole
        RegisterFontElement(glow, main.gluStatText and 20 or main.gluFontBaseSize)
    end
end

-- Wrapped text can grow after a compact-layout width change or after a long
-- weapon-skill list is assigned. Keep the main FontString and every glow copy
-- at the same measured height so neither gets clipped or visually detached.
local function SyncTextGeometry(main)
    if not main or main.glowUseIntrinsicSize then return end
    local width = main.GetWidth and main:GetWidth() or 0
    if not width or width <= 0 then return end
    local measured = main.GetStringHeight and main:GetStringHeight() or 0
    local requestedLines = tonumber(main.wrapLineCount) or 0
    local height = math.max(18, tonumber(measured) or 0, requestedLines * 14)
    main:SetHeight(height)
    if main.gluStatText then main.gluFixedStatHeight = true end
    for _, glow in ipairs(main.glows or {}) do
        glow:SetWidth(width)
        glow:SetHeight(height)
        if glow.SetWordWrap and main.GetWordWrap then glow:SetWordWrap(main:GetWordWrap()) end
    end
end

local function NewText(parent, template, radius)
    local main = parent:CreateFontString(nil, "OVERLAY", template)
    main.glows = {}
    main.template = template
    main.glowRadius = radius
    content.textLayers[#content.textLayers + 1] = main
    return main
end

function ns.ApplyTextShadow(enabled)
    for _, text in ipairs(content.textLayers) do
        if enabled ~= false then EnsureGlowLayers(text) end
        local alpha = (enabled == false or text.wordLayoutActive) and 0 or (text.glowAlpha or GLOW_ALPHA)
        for _, glow in ipairs(text.glows) do
            glow:SetAlpha((text.slideFrame and 1 or (text.lineAlpha or 1)) * alpha)
            if glow.animationAlpha then glow.animationAlpha:SetToAlpha(alpha) end
        end
    end
end

    -- Apply the same property to the main text and its glow copies.
local function ApplyToTextLayers(text, method, ...)
    text[method](text, ...)
    for _, glow in ipairs(text.glows) do
        glow[method](glow, ...)
    end
    if method == "SetFont" and text.gluStatText then text.gluFixedStatHeight = nil end
    if method == "SetWidth" or method == "SetWordWrap"
        or (method == "SetText" and not (text.gluStatText and text.gluFixedStatHeight)) then
        SyncTextGeometry(text)
    end
end

local function RegisterGlowFont(main, size, flags)
    main.gluFontBaseSize = size or select(2, main:GetFont())
    main.gluFontScaleKey = main.gluStatText and "statTextScale"
        or main == content.levelTimeText and "timeTextScale"
        or (main == content.levelText or main == content.statsHeader or main == content.spellsHeader
            or main == content.petSpellsHeader) and "headingTextScale" or nil
    main.gluThemeFontRole = main.gluThemeFontRole or main.gluStatText and "stats"
        or main == content.levelText and "level"
        or main == content.levelTimeText and "time"
        or main == content.statsHeader and "statsHeader"
        or main == content.spellsHeader and "abilitiesHeader"
        or main == content.petSpellsHeader and "petAbilitiesHeader"
        or main == content.title and "title"
        or main == content.weaponSkillsText and "weaponSkills"
        or main == content.noAbilitiesText and "noAbilities"
        or "body"
    for _, glow in ipairs(main.glows) do
        glow.gluHeaderOwner = main
        glow.gluFontScaleKey = main.gluFontScaleKey
        glow.gluThemeFontRole = main.gluThemeFontRole
    end
    RegisterFontElement(main, size, flags)
end

function render.SyncScaledText()
    for _, text in ipairs(content.textLayers) do
        if text.gluFontScaleKey == "headingTextScale" or text.gluStatText then SyncTextGeometry(text) end
    end
end

local function EnsureAllTextGlows()
    if ns.db and ns.db.showTextShadow == false then return end
    for _, text in ipairs(content.textLayers) do EnsureGlowLayers(text) end
end

local function ColorOf(key)
    local c = ns.db and ns.db.colors and ns.db.colors[key]
    return c or ns.defaults.colors[key]
end

local CLASS_COLOR_KEYS = {
    title = true,
    level = true,
    statsHeader = true,
    abilitiesHeader = true,
    abilityName = true,
    portraitBorder = true,
    animatedElements = true,
    divider = true,
}

local function ActiveColor(key)
    if ns.db and ns.db.useClassColors and CLASS_COLOR_KEYS[key] then
        local color = ns.GetClassColor(key)
        if color then return color end
    end
    return ColorOf(key)
end

function render.HexRGB(r, g, b)
    return string.format("|cff%02x%02x%02x", math.floor(r * 255 + 0.5), math.floor(g * 255 + 0.5), math.floor(b * 255 + 0.5))
end

local function Hex(c)
    return string.format("|cff%02x%02x%02x",
        math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5))
end

local function SetTextColorKey(main, key)
    local c = ActiveColor(key)
    ApplyToTextLayers(main, "SetTextColor", c[1], c[2], c[3])
end

local CIRCLE_MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local CLASS_ICON_SHEET = "Interface\\GLUES\\CHARACTERCREATE\\UI-CHARACTERCREATE-CLASSES"

content.portraitAnchor = CreateFrame("Frame", nil, content.portraitArtwork)
content.portraitAnchor:SetSize(PortraitRingSize(), PortraitRingSize())
content.portraitAnchor:SetPoint("TOP", content, "TOP", 0, -SectionPadding())

content.classRing = content.portraitArtwork:CreateTexture(nil, "ARTWORK", nil, 1)
content.classRing:SetSize(PortraitRingSize(), PortraitRingSize())
content.classRing:SetPoint("CENTER", content.portraitAnchor, "CENTER")
content.classRing:SetColorTexture(1, 0.82, 0.2, 1)

content.classIcon = content.portraitArtwork:CreateTexture(nil, "ARTWORK", nil, 2)
content.classIcon:SetSize(PortraitArtworkSize(), PortraitArtworkSize())
content.classIcon:SetPoint("CENTER", content.portraitAnchor, "CENTER", 0, 0)
content.classIcon:SetTexture(CLASS_ICON_SHEET)

-- Custom themes may provide an authored frame around the portrait. It sits
-- above the icon and replaces the normal colour-only ring when enabled.
content.classRingGraphic = content.portraitArtwork:CreateTexture(nil, "ARTWORK", nil, 3)
content.classRingGraphic:SetSize(PortraitRingSize(), PortraitRingSize())
content.classRingGraphic:SetPoint("CENTER", content.portraitAnchor, "CENTER", 0, 0)
content.classRingGraphic:Hide()

-- Desaturate spells/starburst_blue.blp before applying Animated Elements colour.
content.portraitStarburst = content:CreateTexture(nil, "ARTWORK", nil, -2)
content.portraitStarburst:SetTexture(405924)
content.portraitStarburst:SetDesaturated(true)
content.portraitStarburst:SetBlendMode("ADD")
content.portraitStarburst:SetPoint("CENTER", content.classRing, "CENTER")
content.portraitStarburst:Hide()

content.portraitPulse = content:CreateTexture(nil, "ARTWORK", nil, -1)
content.portraitPulse:SetTexture("Interface\\AddOns\\GnomeLevelUp\\Textures\\Backgrounds\\circle-frame.tga")
content.portraitPulse:SetDesaturated(true)
content.portraitPulse:SetBlendMode("ADD")
content.portraitPulse:SetPoint("CENTER", content.classRing, "CENTER")
content.portraitPulse:Hide()

if content.portraitArtwork.CreateMaskTexture then
    local ringMask = content.portraitArtwork:CreateMaskTexture()
    ringMask:SetAllPoints(content.classRing)
    ringMask:SetTexture(CIRCLE_MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    content.classRing:AddMaskTexture(ringMask)

    local iconMask = content.portraitArtwork:CreateMaskTexture()
    iconMask:SetAllPoints(content.classIcon)
    iconMask:SetTexture(CIRCLE_MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
    content.classIcon:AddMaskTexture(iconMask)
end

function render.PortraitLevelGap()
    if IsHorizontalLayout() then return UI_METRICS.horizontalPortraitLevelGap end
    if not IsHorizontalLayout() and IsPlayerPortrait() and ns.HasPortraitRingArtwork() then
        local _, offsetY = PortraitRingOffset()
        return UI_METRICS.portraitLevelGap + math.max(0, PortraitRingSize() * (PortraitRingScale() - 1) / 2 - offsetY)
    end
    return UI_METRICS.portraitLevelGap
end

function ns.RefreshPortraitGeometry(skipEffects)
    if not content.classRing or not content.classIcon or not content.classRingGraphic then return end

    local position = IsPlayerPortrait() and ns.db and ns.db.playerPortraitPosition or {}
    local x = IsPlayerPortrait() and (tonumber(position.x) or 0) or 0
    local y = IsPlayerPortrait() and (tonumber(position.y) or 0) or 0
    local ringSize = math.max(1, PortraitRingSize())

    content.portraitAnchor:SetSize(ringSize, ringSize)
    content.portraitAnchor:ClearAllPoints()
    if IsHorizontalLayout() then
        local inset = ns.NewAbilitiesEnabled() and 0 or UI_METRICS.horizontalStatsOnlyPortraitInset
        content.portraitAnchor:SetPoint("CENTER", content, "LEFT", 24 + PortraitColumnWidth() / 2 + x + inset, y)
    else
        content.portraitAnchor:SetPoint("TOP", content, "TOP", x, -SectionPadding() + y)
    end
    content.classRing:SetSize(ringSize, ringSize)
    content.classIcon:SetSize(PortraitArtworkSize(), PortraitArtworkSize())
    if content.playerModel and ns.db and ns.GetEffectivePortraitMode() == "player3d" then
        local diameter = ModelPortraitDiameter()
        -- Leave room for the full portrait; the depth mask trims its outer edge.
        content.playerModel:SetSize(diameter * ModelViewportRatio(), diameter * ModelViewportRatio())
        content.modelBacking:SetSize(diameter, diameter)
        UpdateModelMaskGeometry(diameter)
        local anchor = ns.db and ns.HasPortraitRingArtwork() and content.classRingGraphic or content.portraitAnchor
        for _, region in ipairs({content.playerModel, content.modelBacking}) do
            region:ClearAllPoints()
            region:SetPoint("CENTER", anchor, "CENTER")
        end
    end
    content.classRingGraphic:SetSize(ringSize * PortraitRingScale(), ringSize * PortraitRingScale())
    local ringOffsetX, ringOffsetY = PortraitRingOffset()
    content.classRingGraphic:ClearAllPoints()
    content.classRingGraphic:SetPoint("CENTER", content.portraitAnchor, "CENTER", ringOffsetX, ringOffsetY)

    if content.levelText then
        content.levelText:ClearAllPoints()
        if ns.db and ns.GetEffectivePortraitMode() == "none" then
            if IsHorizontalLayout() then
                content.levelText:SetPoint("CENTER", content, "LEFT", 24 + PortraitColumnWidth() / 2, 0)
            else
                content.levelText:SetPoint("TOP", content, "TOP", 0, -SectionPadding() - 6)
            end
        else
            content.levelText:SetPoint("TOP", content.portraitAnchor, "BOTTOM", 0, -render.PortraitLevelGap())
        end
    end
    if content.title then
        content.title:ClearAllPoints()
        content.title:SetPoint("TOP", content, "TOP", 0, -(SectionPadding() + ringSize + 6))
    end
    if not skipEffects and ns.RefreshVisualEffects then ns.RefreshVisualEffects() end
end

local FALLBACK_CLASS_COORDS = {
    WARRIOR = { 0, 0.25, 0, 0.25 },       MAGE = { 0.25, 0.5, 0, 0.25 },
    ROGUE = { 0.5, 0.75, 0, 0.25 },       DRUID = { 0.75, 1, 0, 0.25 },
    HUNTER = { 0, 0.25, 0.25, 0.5 },      SHAMAN = { 0.25, 0.5, 0.25, 0.5 },
    PRIEST = { 0.5, 0.75, 0.25, 0.5 },    WARLOCK = { 0.75, 1, 0.25, 0.5 },
    PALADIN = { 0, 0.25, 0.5, 0.75 },     DEATHKNIGHT = { 0.25, 0.5, 0.5, 0.75 },
    MONK = { 0.5, 0.75, 0.5, 0.75 },      DEMONHUNTER = { 0.75, 1, 0.5, 0.75 },
}

-- Rebuild the camera before applying offsets, whether loading or editing live.
-- PlayerModel caches its projection when the viewport changes size or scale.
function ns.GetPortraitPreviewTuning()
    local test = content.portraitLoadTest
    if type(test) == "table" and test.druidForm then return test.tuning end
end

function ns.ResetDebugPreviewSettings()
    local test = content.portraitLoadTest
    if type(test) == "table" and test.druidForm then
        test.tuning = ns.DefaultDruidPortraitSettings(test.displayID, test.formID)
    elseif test then
        content.portraitLoadTest = nil
        if content.playerModel then content.playerModel:Hide() end
        ns.RefreshClassIcon()
    end
    content.weatherTest = nil
    render.ResetWeatherMotes()
end

function render.AssignPortraitDisplay(model, displayID, source)
    model:ClearModel()
    if model.ClearTransform then model:ClearTransform() end
    if model.ZeroCachedCenterXY then model:ZeroCachedCenterXY() end
    model.loadReceived, model.portraitSource = false, source
    return model:SetDisplayInfo(displayID)
end

function ns.PrintPortraitDiagnostics()
    local model = content.playerModel
    local function Value(value)
        if issecretvalue and issecretvalue(value) then return "restricted" end
        return value == nil and "-" or tostring(value)
    end
    local function Read(method)
        if not model or type(model[method]) ~= "function" then return "-" end
        local ok, a, b, c = pcall(model[method], model)
        if not ok then return "unavailable" end
        if b ~= nil or c ~= nil then return Value(a) .. "," .. Value(b) .. "," .. Value(c) end
        return Value(a)
    end
    local state = ns.GetDruidPortraitState()
    local metadata = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
    local version = metadata and metadata(ADDON_NAME, "Version") or "unknown"
    print("GLU portrait " .. Value(version) .. ": key=" .. Value(state.identity) .. ", form=" .. Value(state.formID)
        .. ", playerDisplay=" .. Value(state.displayID) .. ", modelDisplay=" .. Read("GetDisplayInfo") .. ", file=" .. Read("GetModelFileID"))
    print("GLU portrait: source=" .. Value(model and model.portraitSource) .. ", modelScale=" .. Read("GetModelScale")
        .. ", position=" .. Read("GetPosition") .. ", facing=" .. Read("GetFacing"))
    local values = {}
    for _, spec in ipairs(ns.MODEL_SETTINGS) do values[#values + 1] = spec.key .. "=" .. Value(ns.GetPlayerModelSetting(spec.key)) end
    print("GLU portrait: " .. table.concat(values, ", "))
    print("GLU mask: screen=" .. Value(UIParent:GetWidth()) .. "x" .. Value(UIParent:GetHeight())
        .. ", viewport=" .. Read("GetWidth") .. "x" .. Read("GetHeight") .. ", effectiveScale=" .. Read("GetEffectiveScale")
        .. ", maskScale=" .. Value(modelMaskState and modelMaskState.scale) .. ", inset=" .. Value(modelMaskState and modelMaskState.inset))
end

function render.ApplyPlayerModelCamera(model)
    model = model or content.playerModel
    if not model or model.applyingCamera then return end
    model.applyingCamera = true
    local displayID = model.GetDisplayInfo and model:GetDisplayInfo()
    if issecretvalue and issecretvalue(displayID) then displayID = nil end
    local identityChanged = ns.RefreshPlayerModelIdentity(type(content.portraitLoadTest) ~= "table" and displayID or nil)
    model:SetModelScale(ns.GetPlayerModelSetting("portraitModelScale") / 100)
    -- Do not let the previous pose/offset become the next camera's baseline.
    model:SetFacing(0)
    model:SetPosition(0, 0, 0)
    model:RefreshCamera()
    model:SetPortraitZoom(1)
    model:SetCamDistanceScale(0.68)
    model:SetFacing(math.rad(ns.GetPlayerModelSetting("portraitModelRotation")))
    model:SetPosition(ns.GetPlayerModelSetting("portraitModelX"), ns.GetPlayerModelSetting("portraitModelY"), ns.GetPlayerModelSetting("portraitModelZ"))
    model:SetPaused(ns.db and (ns.db.backgroundAnimations == false) or false)
    model.cameraWidth, model.cameraHeight, model.cameraScale = model:GetWidth(), model:GetHeight(), model:GetEffectiveScale()
    model.applyingCamera = nil
    if identityChanged and ns.optionsPanel and ns.optionsPanel:IsShown() and ns.RefreshOptionsPanel then ns.RefreshOptionsPanel() end
end

function render.SyncPlayerModelCamera()
    local model = content.playerModel
    if not model or not model.portraitLoaded or not ns.db or ns.GetEffectivePortraitMode() ~= "player3d" then return end
    if model.cameraWidth ~= model:GetWidth() or model.cameraHeight ~= model:GetHeight()
        or model.cameraScale ~= model:GetEffectiveScale() then
        render.TryPlayerModelCamera(model)
    end
end

function ns.ApplyPlayerModelSettings()
    ns.RefreshPlayerModelIdentity()
    ns.RefreshPortraitGeometry(true)
    if ns.GetEffectivePortraitMode() ~= "player3d" then ns.RefreshClassIcon(); return end
    if content.playerModel and content.playerModel.portraitLoaded then
        render.TryPlayerModelCamera(content.playerModel)
    else
        render.ApplyPlayerModelCamera()
    end
end

local function SetPlayerPortraitTexture(texture)
    texture:SetTexCoord(0, 1, 0, 1)
    if SetPortraitTexture then
        SetPortraitTexture(texture, "player")
    else
        texture:SetTexture("Interface\\CHARACTERFRAME\\TempPortrait")
    end
end

function render.SetClassPortraitTexture(texture)
    local _, classToken = UnitClass("player")
    local coords = (CLASS_ICON_TCOORDS and CLASS_ICON_TCOORDS[classToken])
        or FALLBACK_CLASS_COORDS[classToken]
    if not coords then return false end
    texture:SetTexture(CLASS_ICON_SHEET)
    texture:SetTexCoord(coords[1], coords[2], coords[3], coords[4])
    return true
end

function render.SetModelLayersShown(shown)
    content.modelBacking:SetShown(shown)
    local showMasks = shown and content.portraitLoadTest ~= "unmasked"
    for _, mask in ipairs(content.modelMasks) do mask:SetShown(showMasks) end
end

function render.ReportPlayerModelFailure(model, reason, failure)
    if content.portraitLoadTest then return end
    ns.RecordError("portrait", reason, {
        source = previewState.active and "preview" or "level_up", level = content.currentReachedLevel,
        unitAssigned = model.unitAssigned, modelLoadedEvent = model.loadReceived, unitModelReady = model.unitModelReady,
        modelFileID = model.lastModelFileID, fallback = model.fallbackKind, loadAttempt = model.loadToken,
        milestone = content.isMilestone, maximum = content.isMaxLevel,
    }, failure)
end

function render.ReadPlayerModelReady(model)
    if model.formDisplayBound or type(content.portraitLoadTest) == "table" then return true end
    if not IsUnitModelReadyForUI then return true end
    local ready = IsUnitModelReadyForUI("player")
    if issecretvalue and issecretvalue(ready) then
        model.unitModelReady = "<restricted>"
        return false
    end
    model.unitModelReady = not not ready
    return model.unitModelReady
end

function render.CheckPlayerModel(model)
    if not render.ReadPlayerModelReady(model) then return false end
    if model.GetModelFileID then
        local fileID = model:GetModelFileID()
        if issecretvalue and issecretvalue(fileID) then
            model.lastModelFileID = "<restricted>"
            return false
        end
        model.lastModelFileID = fileID
        if not fileID or fileID <= 0 then return false end
    end
    return true
end

function render.ShowPlayerModelFallback(model)
    model.portraitLoaded, model.portraitRevealPending = false, nil
    model:SetAlpha(0)
    model:SetModelAlpha(0)
    render.SetModelLayersShown(false)
    content.modelFallback:Show()
end

function render.TryPlayerModelCamera(model)
    local ok, failure = xpcall(function() render.ApplyPlayerModelCamera(model) end, ns.CaptureErrorTrace)
    if not ok then
        model.cameraFailed, model.loadReported, model.applyingCamera = true, true, nil
        render.ShowPlayerModelFallback(model)
        render.ReportPlayerModelFailure(model, "model_setup_failed", failure)
    end
    return ok
end

local function FinishPlayerModelLoad(model)
    if not model.unitAssigned or not model.loadReceived or model.loadDelayed or model.portraitLoaded
        or model.portraitRevealPending or not model:IsShown()
        or not frame:IsShown() or frame.closingInputSuppressed or ns.GetEffectivePortraitMode() ~= "player3d" or model.cameraFailed then return end
    local ok, ready = xpcall(function() return render.CheckPlayerModel(model) end, ns.CaptureErrorTrace)
    if not ok then
        if not model.loadReported then
            model.loadReported = true
            render.ReportPlayerModelFailure(model, "model_readiness_check_failed", ready)
        end
        return
    end
    if not ready or not render.TryPlayerModelCamera(model) then return end
    -- SetUnit can retain unit-specific scale/camera data that SetDisplayInfo
    -- previews do not have. Bind the exact live appearance through the same path.
    if not model.formDisplayBound and type(content.portraitLoadTest) ~= "table" then
        local displayID = ns.GetLiveDruidPortraitDisplayID()
        if displayID then
            model.formDisplayBound, model.unitAssigned, model.loadReceived = true, false, false
            local assignedOK, assigned = xpcall(function()
                return render.AssignPortraitDisplay(model, displayID, "live-display-fallback")
            end, ns.CaptureErrorTrace)
            model.unitAssigned = assignedOK and ((issecretvalue and issecretvalue(assigned)) or assigned ~= false)
            if not model.unitAssigned then
                render.ShowPlayerModelFallback(model)
                render.ReportPlayerModelFailure(model, "model_assignment_failed", assignedOK and nil or assigned)
                return
            end
            FinishPlayerModelLoad(model)
            return
        end
    end
    local maskOK, failure = xpcall(function()
        if content.portraitLoadTest ~= "unmasked" then
            for _, mask in ipairs(content.modelMasks) do render.ConfigurePortraitMask(mask) end
            UpdateModelMaskGeometry(content.modelBacking:GetWidth())
        end
    end, ns.CaptureErrorTrace)
    if not maskOK then
        model.loadReported, model.cameraFailed = true, true
        render.ReportPlayerModelFailure(model, "model_layers_setup_failed", failure)
        return
    end
    render.SetModelLayersShown(true)
    local token = model.loadToken
    model.portraitRevealPending = true
    -- Give the client a frame to apply the camera and depth mask before drawing.
    C_Timer.After(0, function()
        if model.loadToken ~= token or not model.portraitRevealPending then return end
        model.portraitRevealPending = nil
        if not model:IsShown() or not frame:IsShown() or frame.closingInputSuppressed
            or ns.GetEffectivePortraitMode() ~= "player3d" then return end
        if model.cameraWidth ~= model:GetWidth() or model.cameraHeight ~= model:GetHeight()
            or model.cameraScale ~= model:GetEffectiveScale() then
            FinishPlayerModelLoad(model)
            return
        end
        model.portraitLoaded = true
        model:SetModelAlpha(1)
        model:SetAlpha(1)
        content.modelFallback:Hide()
    end)
end

local function LoadPlayerPortraitModel(model)
    model.loadToken = (model.loadToken or 0) + 1
    local token = model.loadToken
    model.portraitLoaded, model.unitAssigned, model.loadReceived = false, false, false
    model.loadReported, model.cameraFailed, model.lastModelFileID, model.unitModelReady = nil, nil, nil, nil
    local portraitTest = content.portraitLoadTest
    model.formDisplayBound = nil
    model.loadDelayed = portraitTest == "delay"
    local fallback = content.modelFallback
    local readyOK, ready = pcall(render.ReadPlayerModelReady, model)
    local hasPlayerPortrait = readyOK and ready and pcall(SetPlayerPortraitTexture, fallback)
    if hasPlayerPortrait then
        model.fallbackKind = "player_2d"
    elseif render.SetClassPortraitTexture(fallback) then
        model.fallbackKind = "class_icon"
    else
        fallback:SetTexCoord(0, 1, 0, 1)
        fallback:SetTexture("Interface\\CHARACTERFRAME\\TempPortrait")
        model.fallbackKind = "placeholder"
    end
    render.ShowPlayerModelFallback(model)
    local loadError = not readyOK and ns.CaptureErrorTrace(ready) or nil
    if portraitTest ~= "fail" then
        local ok, assigned = xpcall(function()
            if type(portraitTest) == "table" then
                return render.AssignPortraitDisplay(model, portraitTest.displayID, "preview-display")
            end
            ns.RefreshPlayerModelIdentity()
            local displayID = ns.GetLiveDruidPortraitDisplayID(true)
            if displayID then
                model.formDisplayBound = true
                return render.AssignPortraitDisplay(model, displayID, "live-display")
            end
            model.portraitSource = "player-unit"
            return model:SetUnit("player")
        end, ns.CaptureErrorTrace)
        -- Older clients may return nothing. An explicit false rejects the assignment.
        model.unitAssigned = ok and ((issecretvalue and issecretvalue(assigned)) or assigned ~= false)
        if not ok then loadError = assigned end
    end
    FinishPlayerModelLoad(model)
    C_Timer.After(1.5, function()
        if model.loadToken == token and not model.loadReported and model:IsShown()
            and frame:IsShown() and not frame.closingInputSuppressed and ns.GetEffectivePortraitMode() == "player3d" then
            -- A model can lose its data after OnModelLoaded has already fired.
            if model.portraitLoaded then
                local ok, stillReady = xpcall(function() return render.CheckPlayerModel(model) end, ns.CaptureErrorTrace)
                if not ok or not stillReady then
                    model.loadReported = true
                    render.ShowPlayerModelFallback(model)
                    render.ReportPlayerModelFailure(model, ok and "model_became_unready" or "model_readiness_check_failed",
                        not ok and stillReady or nil)
                end
                return
            end
            FinishPlayerModelLoad(model)
            if model.portraitLoaded or model.portraitRevealPending or model.loadReported then return end
            model.loadReported = true
            local message = model.unitAssigned and "3D Portrait render failed: The player model did not load in time."
                or "3D Portrait render failed: Could not assign the player model."
            print("|cffff4040GnomeLevelUp|r: " .. ns.L(message))
            render.ReportPlayerModelFailure(model, model.unitAssigned and "model_load_timeout" or "model_assignment_failed",
                loadError)
        end
    end)
    if model.loadDelayed then
        C_Timer.After(2.5, function()
            if model.loadToken ~= token then return end
            model.loadDelayed = false
            FinishPlayerModelLoad(model)
        end)
    end
end

-- Unit updates belong to the visible popup, so leaving a form can restore 3D
-- even though the model itself was hidden for the 2D fallback.
frame:RegisterUnitEvent("UNIT_PORTRAIT_UPDATE", "player")
frame:RegisterUnitEvent("UNIT_MODEL_CHANGED", "player")
frame:SetScript("OnEvent", function()
    if not frame:IsShown() or content.portraitLoadTest then return end
    local model = content.playerModel
    local wasShown = model and model:IsShown()
    local identityChanged = ns.RefreshPlayerModelIdentity()
    ns.RefreshClassIcon()
    if wasShown and model:IsShown() and ns.GetEffectivePortraitMode() == "player3d" then LoadPlayerPortraitModel(model) end
    if identityChanged and ns.optionsPanel and ns.optionsPanel:IsShown() and ns.RefreshOptionsPanel then ns.RefreshOptionsPanel() end
end)

function ns.RefreshClassIcon()
    ns.RefreshPlayerModelIdentity()
    ns.RefreshPortraitGeometry()
    -- None removes the portrait artwork and its reserved header space.
    local portraitMode = ns.db and ns.GetEffectivePortraitMode() or "class"
    if content.playerModel and portraitMode ~= "player3d" then
        content.playerModel:Hide()
        content.modelFallback:Hide()
    end
    if portraitMode == "player3d" then
        if not content.playerModel then
            local model = CreateFrame("PlayerModel", nil, content.portraitArtwork)
            model:Hide()
            model:SetAlpha(0)
            model:SetModelAlpha(0)
            model:SetFrameLevel(content.portraitArtwork:GetFrameLevel() + 1)
            model:SetPoint("CENTER", content.portraitAnchor, "CENTER")
            model:SetSize(ModelPortraitDiameter() * ModelViewportRatio(), ModelPortraitDiameter() * ModelViewportRatio())
            model:EnableMouse(false)
            model:SetClipsChildren(true)
            model:SetModelDrawLayer("ARTWORK")
            -- WoW Forever can hide models that draw into an offscreen buffer.
            -- This is a client renderer difference, independent of the data mode.
            if ns.GetClientFlavor() == "retail" then
                model:SetFlattensRenderLayers(true)
                model:SetIsFrameBuffer(true)
            end
            model:SetScript("OnModelLoaded", function(self)
                self.loadReceived = true
                FinishPlayerModelLoad(self)
            end)
            model:SetScript("OnShow", LoadPlayerPortraitModel)
            model:SetScript("OnHide", function(self)
                self.loadToken = (self.loadToken or 0) + 1
                self.portraitLoaded, self.portraitRevealPending, self.loadReported = false, nil, nil
                self.unitAssigned, self.loadReceived = false, false
                render.SetModelLayersShown(false)
                content.modelFallback:Hide()
                self:ClearModel()
            end)
            content.playerModel = model
            -- The authored ring stays above the model, sharing its parent fade.
            local overlay = CreateFrame("Frame", nil, content.portraitArtwork)
            overlay:SetAllPoints(content.portraitArtwork)
            overlay:SetFrameLevel(model:GetFrameLevel() + 1)
            content.classRingGraphic:SetParent(overlay)
            -- Keep the fill above the solid ring. The fallback has its own overlay.
            content.modelBacking = content.portraitArtwork:CreateTexture(nil, "ARTWORK", nil, 2)
            content.modelBacking:SetSize(ModelPortraitDiameter(), ModelPortraitDiameter())
            content.modelBacking:SetPoint("CENTER", content.portraitAnchor, "CENTER")
            local mask = content.portraitArtwork:CreateMaskTexture()
            mask:SetAllPoints(content.modelBacking)
            mask:SetTexture(CIRCLE_MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
            content.modelBacking:AddMaskTexture(mask)
            content.modelFallback = overlay:CreateTexture(nil, "ARTWORK", nil, 2)
            content.modelFallback:SetAllPoints(content.modelBacking)
            local fallbackMask = overlay:CreateMaskTexture()
            fallbackMask:SetAllPoints(content.modelFallback)
            fallbackMask:SetTexture(CIRCLE_MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
            content.modelFallback:AddMaskTexture(fallbackMask)
            CreateModelMask()
            render.SetModelLayersShown(false)
            content.modelFallback:Hide()
        end
        local model = content.playerModel
        content.classIcon:Hide()
        content.classRing:Show()
        model:SetAlpha(not portraitPreparing and model.portraitLoaded and 1 or 0)
        content.playerModel:SetShown(not portraitPreparing and content.portraitArtwork:IsShown())
        ns.RefreshPortraitRing()
        return
    end
    if portraitMode == "none" then
        content.classIcon:Hide()
        content.classRing:Hide()
        content.classRingGraphic:Hide()
        return
    end
    if portraitMode == "player" then
        SetPlayerPortraitTexture(content.classIcon)
        content.classIcon:Show()
        content.classRing:Show()
        ns.RefreshPortraitRing()
        return
    end

    if render.SetClassPortraitTexture(content.classIcon) then
        content.classIcon:Show()
        content.classRing:Show()
        ns.RefreshPortraitRing()
    else
        content.classIcon:Hide()
        content.classRing:Hide()
        content.classRingGraphic:Hide()
    end
end

function ns.RefreshPortraitRing()
    if not content.classRingGraphic then return end
    local db = ns.db or {}
    if content.modelBacking then
        local fill = BLACK_COLOR
        if db.classColourPortraitBackground then
            local _, class = UnitClass("player")
            fill = ns.CLASS_COLORS[class] or BLACK_COLOR
        end
        content.modelBacking:SetColorTexture(fill[1], fill[2], fill[3], 1)
    end
    render.portraitGlintRadius = .5
    if ns.GetEffectivePortraitMode() == "none" then
        content.classRing:Hide()
        content.classRingGraphic:Hide()
        return
    end
    local reference = ns.GetSelectedPortraitRingReference()
    local enabled = ns.HasPortraitRingArtwork()
        and ((type(reference) == "string" and reference ~= "")
            or (type(reference) == "table" and reference.atlas))
    local ringColor = enabled and (db.portraitRingColor or { 1, 1, 1 })
        or (db.colors and db.colors.portraitBorder) or { 1, 0.82, 0.20 }
    -- The solid ring uses Portrait Border; authored textures use Portrait Ring Hue.
    content.classRing:SetColorTexture(ringColor[1], ringColor[2], ringColor[3], 1)
    if not enabled then
        content.classRingGraphic:Hide()
        content.classRing:Show()
        return
    end

    local applied = ns.ApplyPortraitRingTexture(content.classRingGraphic, reference)
    if applied then
        -- Metal artwork has transparent padding; follow the visible ring rather
        -- than the outer texture bounds. Match the actual applied reference.
        for _, ring in pairs(ns.PORTRAIT_RING_TEXTURES or {}) do
            if ring.texture == reference then
                render.portraitGlintRadius = ring.glintRadius or .5
                break
            end
        end
        local tint = ringColor
        content.classRingGraphic:SetVertexColor(tint[1], tint[2], tint[3], 1)
        content.classRingGraphic:SetTexCoord(0, 1, 0, 1)
        content.classRing:Hide()
        content.classRingGraphic:Show()
    else
        content.classRingGraphic:Hide()
        content.classRing:Show()
    end
end

-- The addon panel starts with the player's icon and level. Blizzard's own
-- congratulatory title is disabled separately in HideBlizzardLevelUp.lua.
content.title = NewText(content, "GameFontNormalHuge", 3)
content.title:SetPoint("TOP", content, "TOP", 0, -(SectionPadding() + PortraitRingSize() + 6))
ApplyToTextLayers(content.title, "SetText", "")
ApplyToTextLayers(content.title, "SetShown", false)
RegisterGlowFont(content.title)

content.levelText = NewText(content, "GameFontNormalLarge", 2)
content.levelText:SetPoint("TOP", content.portraitAnchor, "BOTTOM", 0, -render.PortraitLevelGap())
content.levelText.glowUseIntrinsicSize = true
RegisterGlowFont(content.levelText, select(2, content.levelText:GetFont()) * UI_METRICS.levelTextBaseScale + UI_METRICS.levelTextBaseOffset)

content.statsHeader = NewText(content, "GameFontNormalLarge", 2)
content.statsHeader:SetPoint("TOP", content.levelText, "BOTTOM", 0, -UI_METRICS.verticalStatsHeadingGap)
ApplyToTextLayers(content.statsHeader, "SetText", ns.L(content.statPage == "secondary" and "Secondary Stats" or "Stats Gained"))
RegisterGlowFont(content.statsHeader)

content.statsContainer = CreateFrame("ScrollFrame", nil, content)
content.statsContainer:SetWidth(TEXT_WIDTH)
content.statsContainer:SetHeight(1)
content.statsContainer:SetClipsChildren(true)
content.statRows = CreateFrame("Frame", nil, content.statsContainer)
content.statRows:SetSize(TEXT_WIDTH, 1)
content.statsContainer:SetScrollChild(content.statRows)
content.statRows:SetPoint("TOPLEFT", content.statsContainer, "TOPLEFT", 0, 0)
content.statSlider = CreateFrame("Slider", nil, content)
content.statSlider:SetOrientation("VERTICAL")
content.statSlider:SetPoint("TOPLEFT", content.statsContainer, "TOPRIGHT", 8, 0)
content.statSlider:SetPoint("BOTTOMLEFT", content.statsContainer, "BOTTOMRIGHT", 8, 0)
content.statSlider:SetWidth(UI_METRICS.scrollbarThickness)
content.statSlider:SetHitRectInsets(-UI_METRICS.scrollbarHitInsetX, -UI_METRICS.scrollbarHitInsetX,
    -UI_METRICS.statScrollbarHitInsetY, -UI_METRICS.statScrollbarHitInsetY)
content.statSlider:SetMinMaxValues(0, 0)
content.statSlider:SetValueStep(1)
content.statSlider:SetObeyStepOnDrag(false)
content.statSlider:SetThumbTexture("Interface\\Buttons\\WHITE8X8")
content.statSlider:Hide()
content.statScrollTrack = content:CreateTexture(nil, "ARTWORK")
content.statScrollTrack:SetTexture("Interface\\Buttons\\WHITE8X8")
content.statScrollTrack:SetVertexColor(1, 1, 1, .25)
content.statScrollTrack:SetPoint("TOP", content.statSlider, "TOP", 0, 0)
content.statScrollTrack:SetPoint("BOTTOM", content.statSlider, "BOTTOM", 0, 0)
content.statScrollTrack:SetWidth(2)
content.statScrollTrack:Hide()
content.statSlider:SetScript("OnValueChanged", function(_, value)
    content.statsContainer:SetVerticalScroll(value or 0)
end)

function render.RefreshStatScrollMouse()
    local interactive = (content.statScrollMaximum or 0) > 0
        and not frame.closingInputSuppressed and not (ns.db and ns.db.clickThrough)
    content.statsContainer:EnableMouseWheel(interactive)
    content.statSlider:EnableMouse(interactive)
    content.statSlider:EnableMouseWheel(interactive)
end

function render.ScrollStats(_, delta)
    if frame.closingInputSuppressed or ns.db and ns.db.clickThrough then return end
    local value = content.statSlider:GetValue() or 0
    content.statSlider:SetValue(math.max(0, math.min(content.statScrollMaximum or 0, value - delta * STAT_LINE_HEIGHT)))
end
content.statsContainer:SetScript("OnMouseWheel", render.ScrollStats)
content.statSlider:SetScript("OnMouseWheel", render.ScrollStats)

function render.UpdateStatScroll(count, reset)
    local visibleRows = content.statPageRowCount or math.max(1, count)
    local height = visibleRows * STAT_LINE_HEIGHT
    content.statsContainer:SetHeight(height)
    content.statRows:SetHeight(math.max(height, count * STAT_LINE_HEIGHT))
    content.statScrollMaximum = math.max(0, count * STAT_LINE_HEIGHT - height)
    local value = reset and 0 or math.min(content.statSlider:GetValue() or 0, content.statScrollMaximum)
    content.statSlider:SetMinMaxValues(0, content.statScrollMaximum)
    content.statSlider:SetValue(value)
    content.statsContainer:SetVerticalScroll(value)
    content.statsContainer:UpdateScrollChildRect()
    content.statSlider:SetShown(content.statScrollMaximum > 0)
    content.statScrollTrack:SetShown(content.statScrollMaximum > 0)
    local alpha = render.statPages and render.statPages.phase == "exiting" and 0 or 1
    render.Alpha(content.statSlider, alpha)
    render.Alpha(content.statScrollTrack, alpha)
    local thumb = content.statSlider:GetThumbTexture()
    if thumb then
        thumb:SetVertexColor(1, 1, 1, .8)
        thumb:SetSize(UI_METRICS.scrollbarThickness, render.ScrollThumbLength(height, content.statRows:GetHeight(), 12))
    end
    render.RefreshStatScrollMouse()
end
content.statLinePool = {}

-- Use the supplied alpha strip so the separator keeps the same soft fade on every client.
local function CreateSectionDivider(parent)
    local divider = CreateFrame("Frame", nil, parent)
    divider:SetSize(TEXT_WIDTH, SECTION_DIVIDER_HEIGHT)
    divider.texture = divider:CreateTexture(nil, "ARTWORK")
    divider.texture:SetTexture(SEPARATOR_TEXTURE)
    divider.texture:SetPoint("CENTER", divider, "CENTER")
    divider.texture:SetSize(TEXT_WIDTH, SECTION_DIVIDER_HEIGHT)
    divider.texture:SetTexCoord(0, 1, 0, 1)
    return divider
end

local function SetSectionDividerColor(divider, color)
    local themed = ns.GetSelectedThemeDivider()
    if themed then
        divider.texture:SetVertexColor(themed.hue[1], themed.hue[2], themed.hue[3], 1)
    else
        divider.texture:SetVertexColor(color[1], color[2], color[3], ns.db and ns.db.useClassColors and .7 or 1)
    end
end

content.statsHeaderDivider = CreateSectionDivider(content)
content.statsBottomDivider = CreateSectionDivider(content)
content.timeBottomDivider = CreateSectionDivider(content)
content.abilitiesDivider = CreateSectionDivider(content)
content.petDivider = CreateSectionDivider(content)
content.petHeaderDivider = CreateSectionDivider(content)
content.weaponDivider = CreateSectionDivider(content)
function render.RefreshSectionDividers()
    local themed = ns.GetSelectedThemeDivider()
    SECTION_DIVIDER_HEIGHT = themed and themed.height or 3
    if render.SetAbilityDividerHeight then render.SetAbilityDividerHeight(SECTION_DIVIDER_HEIGHT) end
    local color = ns.db and ns.db.colors and ns.db.colors.divider or WHITE_COLOR
    for _, divider in ipairs({content.statsHeaderDivider, content.statsBottomDivider, content.timeBottomDivider,
        content.abilitiesDivider, content.petDivider, content.petHeaderDivider, content.weaponDivider}) do
        divider:SetHeight(SECTION_DIVIDER_HEIGHT)
        divider.texture:SetTexture(themed and themed.texture or SEPARATOR_TEXTURE)
        divider.texture:SetHeight(SECTION_DIVIDER_HEIGHT)
        SetSectionDividerColor(divider, color)
    end
end
content.statsHeaderDivider:SetPoint("TOP", content.statsHeader, "BOTTOM", 0, -SectionGap())
content.statsContainer:SetPoint("TOP", content.statsHeaderDivider, "BOTTOM", 0, -SectionGap())

content.spellsHeader = NewText(content, "GameFontNormalLarge", 2)
ApplyToTextLayers(content.spellsHeader, "SetText", ns.L("Abilities"))
RegisterGlowFont(content.spellsHeader)

content.levelTimeText = NewText(content, "GameFontHighlightSmall", 1.5)
content.levelTimeText.glowAlpha = 0.08
for _, glow in ipairs(content.levelTimeText.glows) do glow:SetAlpha(content.levelTimeText.glowAlpha) end
content.levelTimeText:SetWidth(TEXT_WIDTH)
content.levelTimeText:SetHeight(18)
ApplyToTextLayers(content.levelTimeText, "SetJustifyH", "CENTER")
ApplyToTextLayers(content.levelTimeText, "SetJustifyV", "BOTTOM")
ApplyToTextLayers(content.levelTimeText, "SetTextColor", 0.25, 1.0, 0.25)
RegisterGlowFont(content.levelTimeText)
content.levelTimeBaseFontSize = select(2, content.levelTimeText:GetFont())
ApplyToTextLayers(content.levelTimeText, "SetShown", false)

function render.LevelTimeFontSize()
    return ns.GetThemeFontSize("time", content.levelTimeBaseFontSize + (IsHorizontalLayout() and 2 or 1)) * ns.GetTextScale("timeTextScale")
end

function render.LevelTimeBottomInset()
    local scale = math.max(.001, content:GetScale())
    -- Keep the two-line record block centred on the original timer position.
    return math.max(4 / scale, 26 / scale - (content.paceRowExtra or 0) / 2)
end

function render.MeasureLevelTime()
    local horizontal = IsHorizontalLayout()
    local size = render.LevelTimeFontSize()
    local path = ns.GetPopupFontPath(ns.db and ns.db.customFontPath)
    local text = content.levelTimeText:GetText() or ""
    if horizontal and content.maxLevelPlayedTime then
        local width = render.MeasureTextWidth(path, size, "", text)
        size = size * math.min(1, TEXT_WIDTH / math.max(1, width))
    end
    local key = path .. ":" .. size .. ":" .. TEXT_WIDTH .. ":" .. text
    if content.levelTimeMetricKey ~= key then
        ApplyToTextLayers(content.levelTimeText, "SetFont", path, size, "")
        ApplyToTextLayers(content.levelTimeText, "SetWidth", TEXT_WIDTH)
        ApplyToTextLayers(content.levelTimeText, "SetWordWrap", true)
        ApplyToTextLayers(content.levelTimeText, "SetHeight", 0)
        local lines = text:find("\n", 1, true) and 2 or 1
        content.levelTimeNaturalHeight = math.max((size + 4) * lines, content.levelTimeText:GetStringHeight() or 0)
        content.levelTimeMetricKey = key
    end
    ApplyToTextLayers(content.levelTimeText, "SetJustifyV", horizontal and "BOTTOM" or "MIDDLE")
    ApplyToTextLayers(content.levelTimeText, "SetHeight", (content.levelTimeNaturalHeight or 18)
        + (horizontal and 0 or (content.paceRowExtra or 0)))
end

local ABILITY_ICON_SIZE = 40
local function NormalAbilityIconSize()
    return ABILITY_ICON_SIZE * (IsHorizontalLayout() and 1.1 or 1)
end
local function NewAbilityIconSize()
    return (ns.GetCurrentFlavor() == "retail" and 48 or ABILITY_ICON_SIZE * 1.05)
        * (IsHorizontalLayout() and 1.1 or 1)
end
local function AbilityCostHeight()
    return math.max(ns.GetPopupAbilityCostSize(), ns.GetPopupAbilityCostSize("petAbilityCosts")) + 3
end
local ABILITY_COST_GAP = 1
local ABILITY_COST_TOP_PADDING = 0

function render.AbilitySectionPadding()
    return math.min(6, SectionGap())
end

local MONEY_ICON_PATHS = {
    gold = "Interface\\MoneyFrame\\UI-GoldIcon",
    silver = "Interface\\MoneyFrame\\UI-SilverIcon",
    copper = "Interface\\MoneyFrame\\UI-CopperIcon",
}

function render.FormatTrainerCost(cost, maxParts)
    cost = tonumber(cost)
    if not cost or cost <= 0 then return nil end

    local gold = math.floor(cost / 10000)
    local silver = math.floor((cost % 10000) / 100)
    local copper = cost % 100
    local parts = {}
    local function AddPart(amount, currency)
        if amount > 0 and #parts < (maxParts or 2) then
            parts[#parts + 1] = string.format("%d|T%s:10:10:0:0|t", amount, MONEY_ICON_PATHS[currency])
        end
    end
    AddPart(gold, "gold")
    AddPart(silver, "silver")
    AddPart(copper, "copper")
    return #parts > 0 and table.concat(parts, " ") or nil
end

function render.AddTrainerCostTooltipLine(cost)
    local price = render.FormatTrainerCost(cost, 3)
    if price then GameTooltip:AddLine(ns.L("Learning cost: %s", price), 1, 1, 1) end
end

function render.FormatPaceTime(seconds)
    seconds = math.floor(seconds)
    local hours, minutes, remaining = math.floor(seconds / 3600), math.floor(seconds % 3600 / 60), seconds % 60
    if hours > 0 then return ns.L("%dh %02dm %02ds", hours, minutes, remaining) end
    if minutes > 0 then return ns.L("%dm %02ds", minutes, remaining) end
    return ns.L("%ds", remaining)
end

local function TrainerCostsVisible(inlineOnly)
    --@do-not-package@
    -- SSTEST: local screenshot presentation only.
    if content.screenshotPreview then return content.screenshotPreview.costs == true end
    --@end-do-not-package@
    if inlineOnly then return ns.TrainerCostsEnabled() end
    return ns.TrainerCostsInTooltips()
end

local function AbilityCellHeight(iconSize)
    iconSize = iconSize or ABILITY_ICON_SIZE
    if TrainerCostsVisible(true) then
        if IsHorizontalLayout() then return iconSize + ABILITY_COST_GAP + AbilityCostHeight() end
        return iconSize + ABILITY_COST_GAP + AbilityCostHeight() + ABILITY_COST_TOP_PADDING
    end
    return iconSize + (IsHorizontalLayout() and AbilityIconGap() or 0)
end

local SCROLLBAR_HEIGHT = 10
ns.InstallSkillReveal(render, content, frame, function() return ActiveColor("abilityName") end)

ns.InstallAbilityList(render, content, frame, {
    metrics = UI_METRICS,
    GetTextWidth = function() return TEXT_WIDTH end,
    IsPortraitPreparing = function() return portraitPreparing end,
    IsHorizontalLayout = IsHorizontalLayout,
    NewAbilityIconSize = NewAbilityIconSize,
    NormalAbilityIconSize = NormalAbilityIconSize,
    Speed = Speed,
    AbilityCellHeight = AbilityCellHeight,
    AbilityIconGap = AbilityIconGap,
    TrainerCostsVisible = TrainerCostsVisible,
    AbilityCostHeight = AbilityCostHeight,
    IsCompactLayout = IsCompactLayout,
    UseHorizontalAbilityScroll = UseHorizontalAbilityScroll,
    ApplyToTextLayers = ApplyToTextLayers,
    ABILITY_ICON_SIZE = ABILITY_ICON_SIZE,
    ABILITY_COST_GAP = ABILITY_COST_GAP,
    ABILITY_COST_TOP_PADDING = ABILITY_COST_TOP_PADDING,
    COMPACT_MAX_SKILLS = COMPACT_MAX_SKILLS,
    DEFAULT_FONT_PATH = DEFAULT_FONT_PATH,
    BASE_STAT_STAGGER_BASE = BASE_STAT_STAGGER_BASE,
    BASE_STAT_STAGGER_STEP = BASE_STAT_STAGGER_STEP,
    BASE_STAT_SLIDE_DURATION = BASE_STAT_SLIDE_DURATION,
    SCROLLBAR_HEIGHT = SCROLLBAR_HEIGHT,
    ABILITY_POP_DISTANCE = 24,
    SECTION_DIVIDER_HEIGHT = SECTION_DIVIDER_HEIGHT,
})

content.abilityViewport, content.abilityRow = render.CreateAbilityViewport()
content.abilityIconPool = {}
content.currentTrainerAbilities = {}

content.petSpellsHeader = NewText(content, "GameFontNormalLarge", 2)
ApplyToTextLayers(content.petSpellsHeader, "SetText", ns.L("Grimoires"))
RegisterGlowFont(content.petSpellsHeader)
content.petAbilityViewport, content.petAbilityRow = render.CreateAbilityViewport()
content.petAbilityIconPool = {}
content.currentWarlockPetAbilities = {}
ApplyToTextLayers(content.petSpellsHeader, "Hide")
content.petAbilityViewport:Hide()

render.InstallAbilityController()

content.weaponSkillsText = NewText(content, "GameFontHighlightSmall", 1.5)
content.weaponSkillsText:SetWidth(TEXT_WIDTH)
content.weaponSkillsText:SetHeight(36)
ApplyToTextLayers(content.weaponSkillsText, "SetJustifyH", "CENTER")
ApplyToTextLayers(content.weaponSkillsText, "SetJustifyV", "TOP")
ApplyToTextLayers(content.weaponSkillsText, "SetWordWrap", true)
RegisterGlowFont(content.weaponSkillsText)
ApplyToTextLayers(content.weaponSkillsText, "SetShown", false)

content.noAbilitiesText = NewText(content.abilityRow, "GameFontHighlightSmall", 1.5)
content.noAbilitiesText:SetPoint("CENTER", content.abilityRow, "CENTER", 0, 0)
ApplyToTextLayers(content.noAbilitiesText, "SetJustifyH", "CENTER")
ApplyToTextLayers(content.noAbilitiesText, "SetJustifyV", "MIDDLE")
RegisterGlowFont(content.noAbilitiesText)
ApplyToTextLayers(content.noAbilitiesText, "SetText", ns.L("No unlearned skills available"))

function render.RefreshAbilityHeader()
    ApplyToTextLayers(content.spellsHeader, "SetText", ns.L("Abilities"))
end

-- These headings are created before SavedVariables load. Core refreshes them
-- after selecting the saved language, before any level-up can be displayed.
function ns.RefreshLocalizedPopupText()
    if content.currentReachedLevel then
        ApplyToTextLayers(content.levelText, "SetText", content.levelRangeStart
            and ns.L("Level %d - %d", content.levelRangeStart, content.currentReachedLevel)
            or ns.L("Level %d", content.currentReachedLevel))
    end
    ApplyToTextLayers(content.statsHeader, "SetText", ns.L(content.statPage == "secondary" and "Secondary Stats" or "Stats Gained"))
    render.RefreshAbilityHeader()
    ApplyToTextLayers(content.petSpellsHeader, "SetText", ns.L("Grimoires"))
    ApplyToTextLayers(content.noAbilitiesText, "SetText", ns.L("No unlearned skills available"))
    if frame:IsShown() then ns.RefreshStatTextLayout() end
end

-- Match the right column edge to the portrait/level column's visible left edge.
function render.HorizontalEndPadding()
    local mode = ns.db and ns.GetEffectivePortraitMode()
    local x = IsPlayerPortrait() and tonumber(ns.db.playerPortraitPosition and ns.db.playerPortraitPosition.x) or 0
    local centre = 24 + PortraitColumnWidth() / 2 + (x or 0)
    local left = centre - content.levelText:GetStringWidth() / 2
    if mode ~= "none" then
        left = math.min(left, centre - PortraitRingSize() / 2)
        if ns.db and ns.HasPortraitRingArtwork() then
            local offsetX = PortraitRingOffset()
            left = math.min(left, centre + offsetX - PortraitRingSize() * PortraitRingScale() / 2)
        end
    end
    return math.max(0, left)
end

function render.HorizontalTrailingWidth()
    -- Without Grimoires the shared scrollbar sits beyond the last column.
    return HorizontalColumnCount() == 2 and (content.abilityViewport.scrollMaximum or 0) > 0
        and (10 + SCROLLBAR_HEIGHT / 2) or 0
end

local MeasureStatContentWidth
local FitStatFont
local function ApplyPopupWidth()
    local compact = IsCompactLayout()
    local gap = compact and 6 or 10
    local textWidth = compact
        and (COMPACT_MAX_SKILLS * NewAbilityIconSize() + (COMPACT_MAX_SKILLS - 1) * gap)
        or DEFAULT_TEXT_WIDTH
    if compact and ns.db and ns.db.emphasizeStatGains then textWidth = textWidth + 40 end
    local horizontal = IsHorizontalLayout()
    local fontChanged
    if not horizontal and FitStatFont then fontChanged = FitStatFont(textWidth, compact) end
    if not compact then
        textWidth = math.max(textWidth, MeasureStatContentWidth and MeasureStatContentWidth() or 0)
    end
    local horizontalChromeWidth
    if horizontal then
        textWidth = math.max(420, compact and textWidth or (MeasureStatContentWidth and MeasureStatContentWidth() or 0))
        local scale = ns.GetPopupScale()
        local columnCount = HorizontalColumnCount()
        local trainingWidth = columnCount == 1 and 0 or TrainingWidth(content.abilityViewport)
        if columnCount == 3 then trainingWidth = trainingWidth + TrainingWidth(content.petAbilityViewport) + 28 end
        local screenWidth = UIParent:GetWidth() / scale
        horizontalChromeWidth = PortraitColumnWidth() + trainingWidth + 60 + render.HorizontalEndPadding() + render.HorizontalTrailingWidth()
        local fitMargin = 28
        if not ns.NewAbilitiesEnabled() then
            -- Mirror the portrait column and its gutters on the empty side of the stats.
            local left = 24 + PortraitColumnWidth() + 18
            local right = math.max(18, math.min(left, screenWidth - left - 160))
            horizontalChromeWidth, fitMargin = left + right, 0
        end
        local available = screenWidth - horizontalChromeWidth - fitMargin
        textWidth = math.max(160, math.min(textWidth, available))
        if FitStatFont then fontChanged = FitStatFont(textWidth, true) or fontChanged end
    end
    if not horizontal then
        local available = math.max(160, UIParent:GetWidth() / ns.GetPopupScale() - 60)
        if textWidth > available then
            textWidth = available
            if FitStatFont then fontChanged = FitStatFont(textWidth, true) or fontChanged end
        end
    end
    local sidePadding = 30
    local frameWidth = textWidth + (horizontalChromeWidth or sidePadding * 2)
    if TEXT_WIDTH == textWidth and FRAME_WIDTH == frameWidth then
        if fontChanged and ns.RefreshStatTextLayout then ns.RefreshStatTextLayout() end
        return
    end
    TEXT_WIDTH = textWidth
    FRAME_WIDTH = frameWidth
    frame:SetWidth(FRAME_WIDTH)
    content.statsContainer:SetWidth(TEXT_WIDTH)
    content.statRows:SetWidth(TEXT_WIDTH)
    render.MeasureLevelTime()
    content.weaponSkillsText:SetWidth(TEXT_WIDTH)
    SyncTextGeometry(content.weaponSkillsText)
    for _, fs in ipairs(content.statLinePool) do
        ApplyToTextLayers(fs, "SetWidth", TEXT_WIDTH)
        fs.slideFrame:SetWidth(TEXT_WIDTH)
    end
    for _, divider in ipairs({
        content.statsHeaderDivider, content.statsBottomDivider, content.timeBottomDivider,
        content.abilitiesDivider, content.petDivider, content.petHeaderDivider, content.weaponDivider,
    }) do
        divider:SetWidth(TEXT_WIDTH)
    end
    for _, viewport in ipairs({ content.abilityViewport, content.petAbilityViewport }) do
        local width = horizontal and (viewport.horizontalWidth or TEXT_WIDTH) or TEXT_WIDTH
        viewport:SetWidth(width)
        viewport.row:SetWidth(width)
    end
    if ns.RefreshStatTextLayout then ns.RefreshStatTextLayout() end
end

local function AnchorBelow(frame, anchor, gap)
    frame:ClearAllPoints()
    frame:SetPoint("TOP", anchor, "BOTTOM", 0, -gap)
end

render.FitSectionHeadings = ns.CreatePopupHeadingFitter({render = render, content = content,
    IsHorizontalLayout = IsHorizontalLayout, TrainingWidth = TrainingWidth,
    ApplyToTextLayers = ApplyToTextLayers, DEFAULT_FONT_PATH = DEFAULT_FONT_PATH, SyncTextGeometry = SyncTextGeometry,
    GetTextWidth = function() return TEXT_WIDTH end})

local PositionSections = ns.CreatePopupSectionPositioner({render = render, content = content,
    IsHorizontalLayout = IsHorizontalLayout, TrainingWidth = TrainingWidth,
    ApplyToTextLayers = ApplyToTextLayers, AnchorBelow = AnchorBelow,
    SectionGap = SectionGap, PortraitColumnWidth = PortraitColumnWidth,
    horizontalStatsOnlyOffset = UI_METRICS.horizontalStatsOnlyOffset,
    verticalStatsHeadingGap = UI_METRICS.verticalStatsHeadingGap,
    GetTextWidth = function() return TEXT_WIDTH end})

-- Choose the direction used by each stat line animation.
local function LineDirection(index)
    local mode = (ns.db and ns.db.statSlideDirection) or "alternate"
    if mode == "none" then return 0 end
    if mode == "left" then return -1 end
    if mode == "right" then return 1 end
    return (index % 2 == 1) and -1 or 1
end

ns.InstallPopupRenderHelpers(render)

local ApplyStatLineText
local activeLineAnims = {}
local activeIconAnims = {}
function render.IsAbilityIconAnimating(icon)
    return activeIconAnims[icon] ~= nil
end

local function SetLineAlpha(fs, alpha)
    fs.lineAlpha = alpha
    if fs.slideFrame then
        -- One parent alpha keeps rich text and all glow copies in lockstep.
        -- Hide zero-alpha rows so rebuilding them cannot expose stale glyphs.
        render.Alpha(fs.slideFrame, alpha)
        render.Shown(fs.slideFrame, alpha > 0)
        render.Alpha(fs, fs.wordLayoutActive and 0 or 1)
        for _, glow in ipairs(fs.glows) do render.Alpha(glow, CurrentShadowAlpha(fs)) end
    else
        render.Alpha(fs, alpha)
        for _, glow in ipairs(fs.glows) do render.Alpha(glow, alpha * CurrentShadowAlpha(fs)) end
    end
end

local function EntranceAlpha(stage, age, moving)
    if not moving or not stage then return 1 end
    local duration = math.max(0.001, stage.finish - stage.start)
    local t = math.max(0, math.min(1, (age - stage.start) / duration))
    if render.closing then
        -- All stages reverse together, preserving any partially completed entrance.
        local closing = render.closing
        t = math.max(0, math.min(1, (closing.startAge - stage.start) / duration))
        if stage == entranceTimeline.abilities or stage == entranceTimeline.petAbilities then
            duration = BASE_STAT_SLIDE_DURATION / closing.speed
        end
        t = math.max(0, t - closing.age / duration)
    end
    return 1 - (1 - t) ^ 2
end

local function UpdateDividerEntrance(divider, stage, age, moving, fullWidth, isAccent)
    local texture = isAccent and divider or divider.texture
    local alpha = EntranceAlpha(stage, age, moving)
    local reveal = 1
    if ns.db and moving and stage and (isAccent and ns.GetEffectiveBackgroundMode() == "MODERN"
        or ns.db.backgroundAnimations ~= false and not ns.db.reducedMotion and ns.db.dividerReveal) then
        -- Let the full-opacity centre expand slowly enough to read as motion.
        local duration = UI_METRICS.dividerRevealSeconds / (render.closing and render.closing.speed or Speed())
        local t = math.max(0, math.min(1, (age - stage.start) / duration))
        if render.closing then
            t = math.max(0, math.min(1, (render.closing.startAge - stage.start) / duration) - render.closing.age / duration)
        end
        reveal = t * t * (3 - 2 * t)
        alpha = math.min(1, t * 6)
    end
    render.Alpha(divider, alpha)
    local width = math.max(0.001, (fullWidth or TEXT_WIDTH) * reveal)
    if texture:GetWidth() ~= width then texture:SetWidth(width) end
    if divider.lastReveal ~= reveal then
        texture:SetTexCoord((1 - reveal) / 2, (1 + reveal) / 2, 0, 1)
        divider.lastReveal = reveal
    end
    render.Shown(texture, reveal > 0)
    return reveal
end

local function UpdateSectionEntrance(age, moving)
    local plan = entranceTimeline
    if not plan or render.sectionComplete == plan then return false end
    SetLineAlpha(content.levelText, EntranceAlpha(plan.portrait, age, moving))
    SetLineAlpha(content.statsHeader, EntranceAlpha(plan.statsHeader, age, moving))
    SetLineAlpha(content.levelTimeText, EntranceAlpha(plan.levelTime, age, moving))
    SetLineAlpha(content.spellsHeader, EntranceAlpha(plan.abilitiesHeader, age, moving))
    SetLineAlpha(content.petSpellsHeader, EntranceAlpha(plan.petHeader, age, moving))
    SetLineAlpha(content.weaponSkillsText, EntranceAlpha(plan.weapon, age, moving))
    -- Viewports also gate empty messages, prices and scrollbars. Per-icon pop
    -- animations keep their own stagger inside the matching section's window.
    render.Alpha(content.abilityViewport, EntranceAlpha(plan.abilities, age, moving))
    render.Alpha(content.petAbilityViewport, EntranceAlpha(plan.petAbilities, age, moving))
    if IsHorizontalLayout() and not render.closing then
        render.Alpha(content.abilityViewport.slider, EntranceAlpha(plan.abilities, age, moving))
        render.Alpha(content.abilityViewport.scrollTrack, EntranceAlpha(plan.abilities, age, moving))
    end
    UpdateDividerEntrance(content.statsHeaderDivider, plan.statsHeader, age, moving)
    UpdateDividerEntrance(content.statsBottomDivider, plan.statsBottom, age, moving)
    UpdateDividerEntrance(content.timeBottomDivider, plan.levelTime, age, moving)
    UpdateDividerEntrance(content.abilitiesDivider, plan.abilitiesHeader, age, moving, IsHorizontalLayout() and TrainingWidth(content.abilityViewport) or nil)
    UpdateDividerEntrance(content.petDivider, plan.petHeader, age, moving)
    UpdateDividerEntrance(content.petHeaderDivider, plan.petHeader, age, moving, IsHorizontalLayout() and TrainingWidth(content.petAbilityViewport) or nil)
    UpdateDividerEntrance(content.weaponDivider, plan.weapon, age, moving)
    if ns.db and ns.GetEffectiveBackgroundMode() == "MODERN" then
        for i, line in ipairs(bg.modernAccents) do
            local reveal = UpdateDividerEntrance(line, plan.background, age, moving, line.fullWidth, true)
            if i == 1 then
                render.Size(bg.modern, math.max(0.001, ModernBackdropWidth(FRAME_WIDTH) * reveal), frame:GetHeight() + bg.GetModernFadeTail())
                bg.modern:SetTexCoord((1 - reveal) / 2, (1 + reveal) / 2, 0, 1)
            end
        end
    end
    local chromeAlpha = EntranceAlpha(plan.background, age, moving)
    render.Alpha(closeButton, chromeAlpha)
    render.Alpha(render.pinButton, chromeAlpha)
    if not moving or age >= plan.finish then render.sectionComplete = plan end
    return moving and age < plan.finish
end

local function SetLineShown(fs, shown)
    ApplyToTextLayers(fs, "SetShown", shown)
end

-- Ability icons keep native entrance animations. Stat rows move as one frame
-- so their text and glow cannot finish on different frames.
local ABILITY_POP_DISTANCE = 24
local statSlideDriver = CreateFrame("Frame", nil, content.statsContainer)

local function StopLineAnimation(fs)
    activeLineAnims[fs] = nil
    if not next(activeLineAnims) then statSlideDriver:SetScript("OnUpdate", nil) end
end

local function UpdateStatSlides(_, elapsed)
    local perf = ns.PerfStart("stat_animation_frame")
    for fs, motion in pairs(activeLineAnims) do
        motion.age = motion.age + elapsed
        local t = math.max(0, math.min(1, (motion.age - motion.delay) / motion.duration))
        local eased = 1 - (1 - t) ^ 3
        local startX = ns.db and ns.db.statSlideDirection == "none" and 0 or motion.startX
        local x = startX * (1 - eased)
        if x ~= motion.lastX then
            -- Keep the existing anchor while moving, so font geometry is not
            -- discarded during the fade.
            fs.slideFrame:SetPoint("TOP", motion.container, "TOP", x, motion.y)
            motion.lastX = x
        end
        local countFinished = true
        local countOpacity = 1
        if fs.statData and not fs.statData.gainOnly then
            local target = fs.statData.new - fs.statData.old
            local count = ns.db and ns.db.emphasizeStatGains and not ns.db.reducedMotion
            -- Begin with the row's slide; keep counting after it lands so the
            -- changing main value remains readable at full opacity as well.
            local progress = math.max(0, math.min(1,
                (motion.age - motion.delay) / motion.countDuration))
            local amount = count and progress < 1
                and math.floor(math.abs(target) * (1 - (1 - progress) ^ 2) + 0.5) * (target < 0 and -1 or 1) or target
            countFinished = not count or progress >= 1 or target == 0
            if count and target ~= 0 then
                local easedOpacity = progress * progress * (3 - 2 * progress)
                countOpacity = 0.72 + 0.28 * easedOpacity
            end
            if fs.displayGain ~= amount then fs.displayGain = amount; ApplyStatLineText(fs) end
        end
        SetLineAlpha(fs, t * t * countOpacity)
        if t == 1 and countFinished then activeLineAnims[fs] = nil end
    end
    if not next(activeLineAnims) then statSlideDriver:SetScript("OnUpdate", nil) end
    ns.PerfEnd(perf)
end

local function StartLineAnimation(fs, container, startX, y, delay, duration, timingScale)
    StopLineAnimation(fs)
    fs.statGlintSoundPlayed = false
    timingScale = timingScale or 1
    fs.slideFrame:SetWidth(TEXT_WIDTH)
    fs.slideFrame:ClearAllPoints()
    local totals = fs.statData and not fs.statData.gainOnly and fs.statData
    fs.countFinishAt = totals and totals.new ~= totals.old
        and ns.db and ns.db.emphasizeStatGains and not ns.db.reducedMotion
        and delay + timingScale / Speed() or nil
    fs.displayGain = totals and (ns.db and ns.db.emphasizeStatGains and not ns.db.reducedMotion and 0 or totals.new - totals.old) or nil
    ApplyStatLineText(fs)
    fs.slideFrame:SetPoint("TOP", container, "TOP", startX, y)
    SetLineAlpha(fs, 0)
    fs.entranceMotion = { container = container, startX = startX, y = y, delay = delay, duration = duration }
    activeLineAnims[fs] = {
        container = container, startX = startX, y = y,
        delay = delay, duration = duration, age = 0, lastX = startX,
        countDuration = timingScale / Speed(),
    }
    statSlideDriver:SetScript("OnUpdate", UpdateStatSlides)
    SetLineShown(fs, true)
end

-- Unused pooled rows must release their data as well as hiding the label.
-- Otherwise a later style refresh can show their separate gain suffix again.
local function ReleaseStatLine(fs)
    StopLineAnimation(fs)
    fs.statData, fs.plainText, fs.displayGain, fs.gainFlash = nil, nil, nil, 0
    fs.entranceEnd, fs.countFinishAt = nil, nil
    if fs.statTextCache then fs.statTextCache.name, fs.statTextCache.plain = nil, nil end
    SetLineShown(fs, false)
    fs.slideFrame:Hide()
    if fs.gainCounter then ApplyToTextLayers(fs.gainCounter, "Hide") end
    for _, word in ipairs(fs.statWords or {}) do ApplyToTextLayers(word, "Hide") end
end

local function GetStatLine(index)
    local pool = content.statLinePool
    if pool[index] then return pool[index] end

    local fontPath = ns.GetPopupFontPath(ns.db and ns.db.customFontPath)
    local holder = CreateFrame("Frame", nil, content.statRows)
    holder.modernShade = holder:CreateTexture(nil, "BACKGROUND")
    holder.modernShade:SetAllPoints(holder)
    holder.modernShade:SetTexture("Interface\\AddOns\\GnomeLevelUp\\Textures\\modern-row.tga")
    holder.modernShade:SetVertexColor(0.24, 0.21, 0.16, 0.42)
    holder:SetSize(TEXT_WIDTH, STAT_LINE_HEIGHT)
    local fs = NewText(holder, "GameFontHighlight", 2)
    fs.slideFrame = holder
    fs.gluStatText = true
    fs:SetPoint("TOP", holder, "TOP")
    fs:SetWidth(TEXT_WIDTH)
    ApplyToTextLayers(fs, "SetJustifyH", "CENTER")
    ApplyToTextLayers(fs, "SetWordWrap", false)
    RegisterGlowFont(fs, 20, "")
    ApplyToTextLayers(fs, "SetFont", fontPath, ns.GetThemeFontSize("stats", 20) * ns.GetTextScale("statTextScale"), "")
    if not ns.db or ns.db.showTextShadow ~= false then EnsureGlowLayers(fs) end
    local counter = NewText(holder, "GameFontHighlight", 2)
    counter.slideFrame = holder
    counter.gluStatText = true
    counter:SetJustifyH("LEFT")
    counter:SetJustifyV("MIDDLE")
    counter:SetWordWrap(false)
    counter.gluThemeFontRole = "statDelta"
    counter:SetHeight(STAT_LINE_HEIGHT)
    RegisterGlowFont(counter, 20, "")
    ApplyToTextLayers(counter, "SetFont", fontPath, ns.GetThemeFontSize("stats", 20) * ns.GetTextScale("statTextScale"), "")
    if not ns.db or ns.db.showTextShadow ~= false then EnsureGlowLayers(counter) end
    fs.gainCounter = counter
    ApplyToTextLayers(counter, "Hide")
    SetLineShown(fs, false)

    pool[index] = fs
    return fs
end

local function StartIconPop(icon, container, x, y, delay, duration, skipAnimation)
    if not icon.animationGroup then
        local group = icon:CreateAnimationGroup()
        local translation = group:CreateAnimation("Translation")
        local alpha = group:CreateAnimation("Alpha")
        group:SetScript("OnFinished", function()
            if icon.animationContainer then
                icon:ClearAllPoints()
                icon:SetPoint("CENTER", icon.animationContainer, "CENTER",
                    icon.animationX or 0, icon.animationY or 0)
            end
            icon:SetScale(1)
            icon:SetAlpha(1)
            icon:Show()
            activeIconAnims[icon] = nil
        end)
        icon.animationGroup = group
        icon.animationTranslation = translation
        icon.animationAlpha = alpha
    end
    icon.entranceMotion = { delay = delay, duration = duration, skip = skipAnimation }
    activeIconAnims[icon] = nil
    if icon.animationGroup then icon.animationGroup:Stop() end
    icon.animationContainer, icon.animationX, icon.animationY = container, x, y
    if skipAnimation then
        icon:ClearAllPoints()
        icon:SetPoint("CENTER", container, "CENTER", x, y)
        icon:SetScale(1)
        icon:SetAlpha(1)
        icon:Show()
        return
    end
    activeIconAnims[icon] = true
    icon.animationContainer = container
    icon.animationX = x
    icon.animationY = y
    icon:ClearAllPoints()
    icon:SetPoint("CENTER", container, "CENTER", x, y - ABILITY_POP_DISTANCE)
    icon:SetScale(1)
    icon:SetAlpha(0)
    icon:Show()

    local translation = icon.animationTranslation
    translation:SetOffset(0, ABILITY_POP_DISTANCE)
    translation:SetDuration(duration)
    translation:SetStartDelay(delay)
    translation:SetSmoothing("OUT")

    local alpha = icon.animationAlpha
    alpha:SetFromAlpha(0)
    alpha:SetToAlpha(1)
    alpha:SetDuration(duration)
    alpha:SetStartDelay(delay)
    alpha:SetSmoothing("IN")
    icon.animationGroup:Play()
end

local function StopIconAnimation(icon)
    activeIconAnims[icon] = nil
    if icon.animationGroup then icon.animationGroup:Stop() end
end

render.StartIconPop = StartIconPop
render.StopIconAnimation = StopIconAnimation

function render.RevealScrolledAbility(icon)
    -- Clipped native animations can leave a pooled icon transparent. Once it
    -- scrolls into view, use its settled position instead of replaying entrance.
    StopIconAnimation(icon)
    icon:SetPoint("CENTER", icon.animationContainer, "CENTER", icon.animationX, icon.animationY)
    icon:SetScale(1)
    icon:SetAlpha(1)
end

local function NewSparkTexture(parent, layer)
    local texture = parent:CreateTexture(nil, layer or "OVERLAY")
    texture:SetTexture("Interface\\Cooldown\\star4")
    texture:SetDesaturated(true)
    texture:SetBlendMode("ADD")
    texture:Hide()
    return texture
end

function render.HideAbilityTooltips(icon)
    if render.rankTooltip and (not icon or render.rankTooltipOwner == icon) then
        render.rankTooltip:Hide()
        render.rankTooltipOwner = nil
    end
    if GameTooltip and icon and GameTooltip.IsOwned and GameTooltip:IsOwned(icon) then GameTooltip:Hide() end
end

function render.ShowPreviousRank(icon)
    local tooltip = render.rankTooltip
    if not tooltip then
        tooltip = CreateFrame("GameTooltip", "GnomeLevelUpPreviousRankTooltip", UIParent, "GameTooltipTemplate")
        tooltip:SetClampedToScreen(true)
        render.rankTooltip = tooltip
        GameTooltip:HookScript("OnHide", function() render.HideAbilityTooltips() end)
    end
    tooltip:SetOwner(icon, "ANCHOR_NONE")
    tooltip:SetSpellByID(icon.previousRankSpellID, false, true)
    tooltip:AddLine(ns.L("Current rank"), 1, .82, .20)
    ns.ApplyTooltipLocaleFont(tooltip)
    tooltip:Show()
    render.rankTooltipOwner = icon

    local gap = 8
    local scale = UIParent:GetEffectiveScale()
    local currentScale = tooltip:GetEffectiveScale() / scale
    local nextScale = GameTooltip:GetEffectiveScale() / scale
    local currentWidth = tooltip:GetWidth() * currentScale
    local nextWidth = GameTooltip:GetWidth() * nextScale
    local screenWidth = UIParent:GetWidth()
    local x = icon:GetCenter()
    x = (x or screenWidth / 2) * icon:GetEffectiveScale() / scale
    local pairWidth = currentWidth + gap + nextWidth
    local left = math.max(gap, math.min(screenWidth - pairWidth - gap, x - pairWidth / 2))
    local tallest = math.max(tooltip:GetHeight() * currentScale, GameTooltip:GetHeight() * nextScale)
    local top = (icon:GetTop() or 0) * icon:GetEffectiveScale() / scale
    local screenHeight = UIParent:GetHeight()
    if top + gap + tallest <= screenHeight then
        top = top + gap + tallest
    else
        top = math.max(tallest, (icon:GetBottom() or 0) * icon:GetEffectiveScale() / scale - gap)
    end
    top = math.min(screenHeight, top)
    tooltip:ClearAllPoints()
    GameTooltip:ClearAllPoints()
    if pairWidth + 2 * gap <= screenWidth then
        tooltip:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left / currentScale, top / currentScale)
        GameTooltip:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", (left + currentWidth + gap) / nextScale, top / nextScale)
    else
        GameTooltip:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", gap / nextScale, screenHeight / nextScale)
        tooltip:SetPoint("TOPLEFT", GameTooltip, "BOTTOMLEFT", 0, -gap / currentScale)
    end
end

function render.GetAbilityIcon(index, row, pool)
    row = row or content.abilityRow
    pool = pool or content.abilityIconPool
    if pool[index] then return pool[index] end

    local btn = CreateFrame("Button", nil, row)
    btn:SetSize(ABILITY_ICON_SIZE, ABILITY_ICON_SIZE)
    btn:EnableMouseWheel(true)
    btn:SetScript("OnMouseWheel", function(_, delta)
        local viewport = row.viewport
        local scroll = viewport:GetScript("OnMouseWheel")
        if scroll then scroll(viewport, delta) end
    end)

    local tex = btn:CreateTexture(nil, "ARTWORK")
    tex:SetAllPoints()
    tex:SetTexCoord(0.08, 0.92, 0.08, 0.92) -- trim the default spell-icon border
    btn.icon = tex

    local costText = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    costText:SetHeight(AbilityCostHeight())
    costText:SetPoint("TOP", btn, "BOTTOM", 0, -ABILITY_COST_GAP)
    costText:SetJustifyH("CENTER")
    costText:SetJustifyV("TOP")
    costText:SetWordWrap(false)
    costText.gluThemeFontRole = "abilityCosts"
    btn.costFont = RegisterFontElement(costText, ns.GetAbilityCostSize())
    costText:SetTextColor(1, 1, 1, 1)
    costText:Hide()
    btn.costText = costText

    local border = btn:CreateTexture(nil, "OVERLAY")
    border:SetAllPoints()
    border:SetColorTexture(1, 0.82, 0.2, 0.9)
    border:SetPoint("TOPLEFT", -1, 1)
    border:SetPoint("BOTTOMRIGHT", 1, -1)
    border:SetDrawLayer("BORDER")
    btn.border = border

    local glow = btn:CreateTexture(nil, "OVERLAY")
    glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
    glow:SetDesaturated(true)
    glow:SetBlendMode("ADD")
    glow:SetSize(ABILITY_ICON_SIZE * 1.85, ABILITY_ICON_SIZE * 1.85)
    glow:SetPoint("CENTER")
    glow:SetVertexColor(1, 0.82, 0.20)
    glow:Hide()
    btn.newAbilityGlow = glow
    btn.cornerSparkles = {}
    btn.ambientSparkle = NewSparkTexture(btn)

    btn:SetScript("OnEnter", function(self)
        if frame.closingInputSuppressed then return end
        if render.IsSkillConcealed(self) then return end
        if render.AbilityTooltipDelayed(self) then render.WaitForAbilityTooltip(self);return end
        render.HideAbilityTooltips()
        local compare = self.previousRankSpellID and self.spellID and GameTooltip.SetSpellByID
            and ns.GetCurrentFlavor() == "forever"
        GameTooltip:SetOwner(self, compare and "ANCHOR_NONE" or "ANCHOR_TOP")
        if self.spellID and GameTooltip.SetSpellByID then
            if compare then GameTooltip:SetSpellByID(self.spellID, false, true)
            else GameTooltip:SetSpellByID(self.spellID) end
        elseif self.spellName then
            GameTooltip:SetText(self.spellName, 1, 1, 1, 1)
        end
        if compare or ns.db and ns.db.highlightNewAbilities and self.isNewAbility ~= nil then
            GameTooltip:AddLine(ns.L(self.isNewAbility and "New ability" or "Rank upgrade"), 1, 0.82, 0.20)
        end
        if self.trainerCost and TrainerCostsVisible() then
            render.AddTrainerCostTooltipLine(self.trainerCost)
        end
        if self.savedBeastTraining then
            GameTooltip:AddLine(ns.L("Saved Beast Training"), 1, .82, .2)
            local lastSeen = ns.GetSavedBeastTrainingLastSeen(self.beastTrainingPetGUID, self.beastTrainingKey)
            local stamp = type(lastSeen) == "number" and date and date("%Y-%m-%d %H:%M", lastSeen)
            GameTooltip:AddLine(stamp and ns.L("Last refreshed: %s", stamp) or ns.L("Last refreshed: unknown"), .8, .8, .8)
            GameTooltip:AddLine(ns.L("Open Beast Training to refresh this list."), .8, .8, .8, true)
        end
        if compare then ns.ApplyTooltipLocaleFont(GameTooltip) end
        GameTooltip:Show()
        if compare then render.ShowPreviousRank(self) end
    end)
    local function LeaveAbility(self)
        render.CancelAbilityTooltip(self)
        render.HideAbilityTooltips(self)
    end
    btn:SetScript("OnLeave", LeaveAbility)
    btn:HookScript("OnHide", LeaveAbility)
    btn:Hide()

    pool[index] = btn
    return btn
end

local function UpdateWeaponSkillText(unlearnedWeaponSkills)
    local hideRetailWeapons = not ns.SupportsTrainerData()
    --@do-not-package@
    -- SSTEST: local screenshot presentation only.
    if content.screenshotPreview and content.screenshotPreview.weapons then hideRetailWeapons = false end
    --@end-do-not-package@
    if hideRetailWeapons then unlearnedWeaponSkills = {} end
    content.currentWeaponSkills = unlearnedWeaponSkills or {}
    local enabled = ns.WeaponTrainingAvailable() and ns.db.showWeaponSkills ~= false
    --@do-not-package@
    -- SSTEST: local screenshot presentation only.
    if content.screenshotPreview and content.screenshotPreview.weapons then enabled = true end
    --@end-do-not-package@
    if not ns.NewAbilitiesEnabled() or not enabled or type(unlearnedWeaponSkills) ~= "table" or #unlearnedWeaponSkills == 0 then
        ApplyToTextLayers(content.weaponSkillsText, "SetShown", false)
        ApplyToTextLayers(content.weaponSkillsText, "SetText", "")
        PositionSections()
        return false
    end

    local names = {}
    local compact = IsCompactLayout()
    local maxNames = compact and 5 or math.huge
    local totalNames = 0
    for _, skill in ipairs(unlearnedWeaponSkills) do
        local name
        if type(skill) == "table" and skill.name then
            name = skill.name
        elseif type(skill) == "string" then
            name = skill
        end
        if name then
            totalNames = totalNames + 1
            if #names < maxNames then names[#names + 1] = name end
        end
    end
    if #names == 0 then
        ApplyToTextLayers(content.weaponSkillsText, "SetShown", false)
        ApplyToTextLayers(content.weaponSkillsText, "SetText", "")
        PositionSections()
        return false
    end

    local more = totalNames > #names and " & more..." or ""
    local maxCharacters = compact and 30 or 54
    local maxItemsPerLine = compact and 2 or 3
    local lines, currentLine = {}, ""
    local currentItems = 0
    for _, name in ipairs(names) do
        local candidate = currentLine == "" and name or (currentLine .. ", " .. name)
        if currentLine ~= "" and (currentItems >= maxItemsPerLine or #candidate > maxCharacters) then
            lines[#lines + 1] = currentLine
            currentLine = name
            currentItems = 1
        else
            currentLine = candidate
            currentItems = currentItems + 1
        end
    end
    if currentLine ~= "" then lines[#lines + 1] = currentLine end
    if #lines == 0 then lines[1] = "" end
    lines[#lines] = lines[#lines] .. more
    local displayText = table.concat(lines, "\n")
    content.weaponSkillsText.wrapLineCount = #lines
    ApplyToTextLayers(content.weaponSkillsText, "SetText",
        ns.L("Weapon skills: %s", displayText))
    SetTextColorKey(content.weaponSkillsText, "statLabel")
    ApplyToTextLayers(content.weaponSkillsText, "SetShown", true)
    PositionSections()
    return true
end

-- Cache unconstrained glyph widths, not fitted boxes. The font tuple and locale
-- invalidate measurements naturally; changing column width still reruns fitting.
-- Bounding the cache prevents previews/counters from retaining unlimited strings.
function render.MeasureTextWidth(fontPath, fontSize, fontFlags, text)
    fontPath, fontFlags, text = fontPath or DEFAULT_FONT_PATH, fontFlags or "", text or ""
    local locale = ns.GetLocale()
    local cache = render.textMeasurements
    if not cache or cache.locale ~= locale then
        cache = { locale = locale, count = 0, widths = {} }
        render.textMeasurements = cache
    end
    local key = table.concat({fontPath, tostring(fontSize), fontFlags, text}, "\031")
    local cached = cache.widths[key]
    if cached then return cached end
    if not render.textMeasureFont then
        -- This region must remain measurable while the popup is hidden.
        local measure = UIParent:CreateFontString(nil, "ARTWORK")
        measure:SetAlpha(0)
        measure:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", 0, -64)
        measure:SetWordWrap(false)
        measure:Show()
        render.textMeasureFont = measure
    end
    local measure = render.textMeasureFont
    measure:SetFont(fontPath, fontSize, fontFlags)
    measure:SetWidth(0)
    measure:SetHeight(0)
    measure:SetText(text)
    local width = measure:GetStringWidth() or 0
    if cache.count >= UI_METRICS.textMeasurementLimit then cache.widths, cache.count = {}, 0 end
    cache.widths[key], cache.count = width, cache.count + 1
    return width
end

UI_METRICS.statFontRoles = {"statLabel", "statOld", "statArrow", "statNew", "statDelta"}
function render.StatPartFontSize(fs, index)
    local _, size = fs:GetFont()
    return size * ns.GetThemeFontSize(UI_METRICS.statFontRoles[index], 20) / ns.GetThemeFontSize("stats", 20)
end

function render.UseStatWords()
    if ns.db and ns.db.equalStatWidths then return true end
    for _,role in ipairs(UI_METRICS.statFontRoles) do
        if ns.GetThemeFontSize(role,20) ~= ns.GetThemeFontSize("stats",20) then return true end
    end
    return false
end

local function MeasureStatText(textRegion, text, part)
    local fontPath, fontSize, fontFlags = textRegion:GetFont()
    if part then fontSize = render.StatPartFontSize(textRegion, part) end
    return render.MeasureTextWidth(fontPath, fontSize, fontFlags, text)
end

local function GainCounterWidth(fs, target, stat)
    local path, size, flags = fs:GetFont()
    size = render.StatPartFontSize(fs, 5)
    local digits = #ns.FormatStatInteger(math.abs(target))
    if fs.gainWidthPath ~= path or fs.gainWidthSize ~= size or fs.gainWidthFlags ~= flags or fs.gainWidthDigits ~= digits or fs.gainWidthUnit ~= (stat and stat.unit) then
        local width = 0
        for digit = 0, 9 do
            local number = string.rep(tostring(digit), digits)
            width = math.max(width, MeasureStatText(fs, ns.FormatStatGain(tonumber(number), stat), 5), MeasureStatText(fs, ns.FormatStatGain(-tonumber(number), stat), 5))
        end
        -- Native FontStrings can ellipsize a box sized exactly to glyph
        -- advances. Leave room for rounding, kerning and the glow outline.
        fs.gainWidthPath, fs.gainWidthSize, fs.gainWidthFlags, fs.gainWidthDigits = path, size, flags, digits
        fs.gainWidthUnit = stat and stat.unit
        fs.gainReservedWidth = math.ceil(width) + 12
    end
    return fs.gainReservedWidth
end

ns.InstallPopupStatMetrics(render, content, GetStatLine, MeasureStatText, GainCounterWidth)

local function StatGainColor(flash, data)
    local color = data and data.new < data.old and {1, .2, .2} or ColorOf("statNew")
    flash = (flash or 0) * ns.GetEffectIntensity()
    -- Blend a white highlight over the normal gain colour, independent of tint.
    return color[1] + (1 - color[1]) * flash, color[2] + (1 - color[2]) * flash, color[3] + (1 - color[3]) * flash
end

local function BuildStatLineText(data, tracking, gainFlash, omitGain, displayValue)
    if not data then return "" end
    if data.gainOnly then
        return string.format("%s%s: |r%s%+.0f|r", Hex(ColorOf("statLabel")),
            ns.GetStatDisplayLabel(data), Hex(ColorOf("statNew")), data.gainOnly)
    end
    local spaces = string.rep(" ", math.max(0, tonumber(tracking) or 0))
    local value = displayValue == nil and data.new or displayValue
    if ns.db and ns.db.emphasizeStatGains then
        local label = ColorOf("statLabel")
        local r, g, b = StatGainColor(gainFlash, data)
        local gainHex = render.HexRGB(r, g, b)
        local base = string.format("%s%s: %s%s |r%s->%s %s|r",
            Hex(label),
            ns.GetStatDisplayLabel(data), ns.FormatStatTotal(data.old, data), spaces, gainHex, spaces, ns.FormatStatTotal(value, data))
        return omitGain and base or (base .. gainHex .. (ns.FormatStatGain(data.new - data.old, data) .. "|r"))
    end
    local base = string.format("%s: %s%s %s->%s %s|r",
        ns.GetStatDisplayLabel(data), ns.FormatStatTotal(data.old, data), spaces, Hex(ColorOf("statNew")), spaces, ns.FormatStatTotal(value, data))
    return base
end

-- Reserve the whole value column before counting. Left justification keeps
-- the label and old value fixed even when a proportional-font digit changes.
local function CountingBaseWidth(fs, data, tracking)
    local path, size, flags = fs:GetFont()
    local threshold = ns.GetStatAbbreviationThreshold()
    if fs.countBasePath ~= path or fs.countBaseSize ~= size or fs.countBaseFlags ~= flags
        or fs.countBaseName ~= ns.GetStatDisplayLabel(data) or fs.countBaseOld ~= data.old or fs.countBaseNew ~= data.new
        or fs.countBaseUnit ~= data.unit or fs.countBaseTracking ~= tracking or fs.countBaseThreshold ~= threshold then
        local digits = math.max(#ns.FormatStatInteger(math.abs(data.old)), #ns.FormatStatInteger(math.abs(data.new)))
        local width = 0
        for digit = 0, 9 do
            local value = tonumber(string.rep(tostring(digit), digits)) or 0
            width = math.max(width, MeasureStatText(fs, BuildStatLineText(data, tracking, nil, true, value)))
            if math.min(data.old, data.new) < 0 then
                width = math.max(width, MeasureStatText(fs, BuildStatLineText(data, tracking, nil, true, -value)))
            end
        end
        if threshold and math.min(data.old, data.new) < threshold and math.max(data.old, data.new) >= threshold then
            width = math.max(width, MeasureStatText(fs, BuildStatLineText(data, tracking, nil, true, threshold - 1)))
        end
        if threshold and math.max(math.abs(data.old),math.abs(data.new)) >= 1100000
            and math.min(math.abs(data.old),math.abs(data.new)) < 1000000000 then
            local millions = math.min(999, math.max(1, math.floor(math.max(math.abs(data.old),math.abs(data.new))/1000000)))
            for digit=0,9 do
                width=math.max(width,MeasureStatText(fs,BuildStatLineText(data,tracking,nil,true,millions*1000000+digit*111000)))
            end
        end
        fs.countBaseUnit = data.unit
        fs.countBaseThreshold = threshold
        fs.countBasePath, fs.countBaseSize, fs.countBaseFlags = path, size, flags
        fs.countBaseName, fs.countBaseOld, fs.countBaseNew = ns.GetStatDisplayLabel(data), data.old, data.new
        fs.countBaseTracking, fs.countBaseWidth = tracking, width
    end
    return fs.countBaseWidth
end

local function StatTextWidth(fs, data, tracking)
    if data.gainOnly then return MeasureStatText(fs, BuildStatLineText(data)) end
    if ns.db and ns.db.equalStatWidths then local _,width=render.StatWordMetrics(fs,data);return math.max(width,fs.statWordTarget or 0) end
    for i=1,5 do
        if render.StatPartFontSize(fs,i) ~= select(2,fs:GetFont()) then local _, width = render.StatWordMetrics(fs,data); return width end
    end
    local counting = ns.db and ns.db.emphasizeStatGains
    local width = counting and CountingBaseWidth(fs, data, tracking)
        or MeasureStatText(fs, BuildStatLineText(data, tracking, nil, counting))
    return width + (counting and GainCounterWidth(fs, data.new - data.old, data) or 0)
end

-- Include the complete reserved count range and a small horizontal inset.
MeasureStatContentWidth = function()
    if ns.db and ns.db.equalStatWidths then render.UpdateStatWordTargets() end
    local width = 0
    for _, fs in ipairs(content.statLinePool) do
        if fs.statData then
            local tracking = ns.db and ns.db.equalStatWidths and fs.statTracking or 0
            width = math.max(width, StatTextWidth(fs, fs.statData, tracking))
        end
    end
    return math.ceil(width) + 16
end

-- Compact mode fits the stat text to its existing width; regular mode keeps
-- the normal font and widens the panel instead. This runs only on layout/style
-- refresh, never on the animation tick, so counting cannot resize its own row.
FitStatFont = function(availableWidth, compact)
    local changed = false
    local function SetSize(size)
        for _, fs in ipairs(content.statLinePool) do
            for _, text in ipairs({ fs, fs.gainCounter }) do
                if text then
                    local path, current, flags = text:GetFont()
                    local targetSize = text == fs.gainCounter and size * ns.GetThemeFontSize("statDelta",20) / ns.GetThemeFontSize("stats",20) or size
                    local needsSize = current ~= targetSize
                    for _, glow in ipairs(text.glows) do
                        local _, glowSize = glow:GetFont()
                        if glowSize ~= targetSize then needsSize = true; break end
                    end
                    if path and needsSize then
                        ApplyToTextLayers(text, "SetFont", path, targetSize, flags or "")
                        changed = true
                    end
                end
            end
        end
    end
    local parts = { tostring(ns.GetThemeFontSize("stats",20)) }
    for _,role in ipairs(UI_METRICS.statFontRoles) do parts[#parts+1] = tostring(ns.GetThemeFontSize(role,20)) end
    parts[#parts+1] = table.concat({ tostring(availableWidth), tostring(compact), tostring(ns.db and ns.db.emphasizeStatGains),
        tostring(ns.db and ns.db.equalStatWidths), tostring(ns.GetTextScale("statTextScale")), tostring(ns.GetStatAbbreviationThreshold()), ns.GetLocale() }, ":")
    for _, fs in ipairs(content.statLinePool) do
        if fs.statData then
            local path, _, flags = fs:GetFont()
            local d = fs.statData
            parts[#parts + 1] = table.concat({ tostring(path), tostring(flags), tostring(ns.GetStatDisplayLabel(d)), tostring(d.unit), tostring(d.old), tostring(d.new), tostring(d.gainOnly), tostring(fs.statTracking) }, "\031")
        end
    end
    local key = table.concat(parts, "\030")
    if key == render.fitKey then SetSize(render.fitSize); return changed end
    -- Keep the smaller compact presentation for the whole popup so finishing
    -- a count never changes its font or frame width mid-display.
    local baseSize = ns.GetThemeFontSize("stats", compact and ns.db and ns.db.emphasizeStatGains and 19 or 20) * ns.GetTextScale("statTextScale")
    local fittedSize = baseSize
    SetSize(baseSize)
    if compact then
        local width = MeasureStatContentWidth()
        if width > availableWidth then
            local size = math.max(1, math.floor(baseSize * (availableWidth - 16) / math.max(1, width - 16) * 10) / 10)
            fittedSize = size
            SetSize(size)
            -- Recheck actual font metrics, including the fixed suffix padding.
            while size > 1 and MeasureStatContentWidth() > availableWidth do
                size = math.max(1, size - 0.5)
                SetSize(size)
                fittedSize = size
            end
        end
    end
    render.fitKey, render.fitSize = key, fittedSize
    return changed
end

local function UpdateStatTracking(statChanges)
    if not ns.db or ns.db.equalStatWidths ~= true then
        for i = 1, #statChanges do
            local fs = content.statLinePool[i]
            if fs then fs.statTracking = 0 end
        end
        return
    end

    render.UpdateStatWordTargets(statChanges)
end

function ns.RefreshStatTextLayout()
    local changes = {}
    for _, fs in ipairs(content.statLinePool or {}) do
        if fs.statData then changes[#changes + 1] = fs.statData end
    end
    UpdateStatTracking(changes)
    for _, fs in ipairs(content.statLinePool or {}) do ApplyStatLineText(fs) end
end

function render.StatColor(text, r, g, b)
    if text.statR ~= r or text.statG ~= g or text.statB ~= b or text.statColorGlows ~= #text.glows then
        ApplyToTextLayers(text, "SetTextColor", r, g, b)
        text.statR, text.statG, text.statB, text.statColorGlows = r, g, b, #text.glows
    end
end

function render.ApplyStatWords(fs, amount, counting)
    -- Keep the original row for existing timing/measurement consumers. Only
    -- these pooled word layers render; their shared parent supplies the fade.
    local d = fs.statData
    local ownWidths, natural = render.StatWordMetrics(fs,d)
    local widths=fs.statWordColumns or ownWidths
    local target = fs.statWordTarget or natural
    local key = fs.statWordMetricKey .. "\030" .. tostring(target) .. "\030" .. tostring(fs:GetWidth()) .. "\030" .. (fs.statWordColumnKey or "")
    if not fs.statWords then
        fs.statWords = {}
        for i=1,4 do
            local word = NewText(fs.slideFrame,"GameFontHighlight",2)
            word.gluStatText,word.slideFrame = true,fs.slideFrame
            word.gluThemeFontRole = UI_METRICS.statFontRoles[i]
            word:SetWordWrap(false);word:SetJustifyH("LEFT")
            RegisterGlowFont(word,20,"")
            fs.statWords[i] = word
        end
    end
    local path,size,flags = fs:GetFont()
    local fontChanged = false
    for i, word in ipairs(fs.statWords) do
        local wordPath,wordSize,wordFlags = word:GetFont()
        if wordPath ~= path or wordSize ~= render.StatPartFontSize(fs, i) or (wordFlags or "") ~= (flags or "") then fontChanged = true end
    end
    if select(2, fs.gainCounter:GetFont()) ~= render.StatPartFontSize(fs, 5) then fontChanged = true end
    if fontChanged then fs.statWordLayoutKey = nil end
    if fs.statWordLayoutKey ~= key then
        local sum=0;for _,width in ipairs(widths) do sum=sum+width end
        local spacing = math.max(0,(target-sum)/(#widths-1))
        local x=(fs:GetWidth()-target+(not IsHorizontalLayout() and fs.statWordTrailing or 0))/2
        for i=1,#widths do
            local word=i==5 and fs.gainCounter or fs.statWords[i]
            -- A page can change its text/columns while keeping the same font
            -- and row height. Avoid resetting all eight glow layers needlessly.
            if fontChanged then ApplyToTextLayers(word,"SetFont",path,render.StatPartFontSize(fs, i),flags or "") end
            if word:GetWidth() ~= widths[i] then ApplyToTextLayers(word,"SetWidth",widths[i]) end
            local height = fs:GetHeight()
            if word:GetHeight() ~= height then ApplyToTextLayers(word,"SetHeight",height) end
            word.gluFixedStatHeight=true
            word:ClearAllPoints();word:SetPoint("TOPLEFT",fs.slideFrame,"TOPLEFT",x,0)
            x=x+widths[i]+spacing
        end
        ApplyToTextLayers(fs.gainCounter,"SetJustifyH","LEFT")
        fs.statWordLayoutKey=key
    end
    local values={ns.GetStatDisplayLabel(d)..":",ns.FormatStatTotal(d.old, d),"->",ns.FormatStatTotal(counting and d.old+amount or d.new, d)}
    local label=ActiveColor("statLabel")
    local r,g,b=StatGainColor(counting and fs.gainFlash or 0, d)
    for i,word in ipairs(fs.statWords) do
        if word.wordText~=values[i] then ApplyToTextLayers(word,"SetText",values[i]);word.wordText=values[i] end
        if ns.db.showTextShadow~=false then EnsureGlowLayers(word) end
        if not word:IsShown() then ApplyToTextLayers(word,"SetShown",true) end
        if i<3 then render.StatColor(word,label[1],label[2],label[3]) else render.StatColor(word,r,g,b) end
    end
    fs.wordLayoutActive=true
    render.Alpha(fs,0)
    for _,glow in ipairs(fs.glows) do render.Alpha(glow,0) end
end

ApplyStatLineText = function(fs)
    local d = fs.statData
    local totals = d and not d.gainOnly and d
    local wordMode = totals and render.UseStatWords()
    if not wordMode and fs.wordLayoutActive then
        fs.wordLayoutActive=false;fs.statWordLayoutKey=nil
        fs.layoutWidth,fs.counterBaseWidth,fs.renderedGainText=nil,nil,nil
        render.Alpha(fs,1)
        for _,glow in ipairs(fs.glows) do render.Alpha(glow,CurrentShadowAlpha(fs)) end
        for _,word in ipairs(fs.statWords or {}) do ApplyToTextLayers(word,"Hide") end
        ApplyToTextLayers(fs.gainCounter,"SetJustifyH","LEFT")
    end
    local counting = totals and ns.db and ns.db.emphasizeStatGains
    local tracking = ns.db and ns.db.equalStatWidths and fs.statTracking or 0
    local amount = totals and (fs.displayGain == nil and d.new - d.old or fs.displayGain)
    local displayedValue = counting and d.old + amount or nil
    local cache = fs.statTextCache
    if not cache then cache = {}; fs.statTextCache = cache end
    local labelColor, gainColor = ColorOf("statLabel"), ColorOf("statNew")
    local name, old, new = d and ns.GetStatDisplayLabel(d), d and d.old, d and d.new
    local flash = counting and fs.gainFlash or 0
    local threshold = ns.GetStatAbbreviationThreshold()
    if fs.renderedStatText == nil or cache.name ~= name or cache.old ~= old or cache.new ~= new
        or cache.gainOnly ~= (d and d.gainOnly)
        or cache.tracking ~= tracking or cache.counting ~= counting or cache.value ~= displayedValue
        or cache.flash ~= flash or cache.plain ~= fs.plainText or cache.threshold ~= threshold
        or cache.lr ~= labelColor[1] or cache.lg ~= labelColor[2] or cache.lb ~= labelColor[3]
        or cache.gr ~= gainColor[1] or cache.gg ~= gainColor[2] or cache.gb ~= gainColor[3] then
        local text = d and BuildStatLineText(d, tracking, flash, counting, displayedValue)
            or (fs.plainText or "")
        if text ~= fs.renderedStatText then
            ApplyToTextLayers(fs, "SetText", text)
            fs.renderedStatText = text
        end
        cache.name, cache.old, cache.new = name, old, new
        cache.gainOnly = d and d.gainOnly
        cache.tracking, cache.counting, cache.value = tracking, counting, displayedValue
        cache.flash, cache.plain = flash, fs.plainText
        cache.threshold = threshold
        cache.lr, cache.lg, cache.lb = labelColor[1], labelColor[2], labelColor[3]
        cache.gr, cache.gg, cache.gb = gainColor[1], gainColor[2], gainColor[3]
    end
    if fs.slideFrame and fs.slideFrame.modernShade then
        fs.slideFrame.modernShade:SetShown(ns.db and ns.GetEffectiveBackgroundMode() == "MODERN")
    end
    local label = ActiveColor("statLabel")
    render.StatColor(fs, label[1], label[2], label[3])
    local path, size, flags = fs:GetFont()
    local geometryChanged = fs.layoutName ~= (d and ns.GetStatDisplayLabel(d)) or fs.layoutOld ~= (d and d.old)
        or fs.layoutNew ~= (d and d.new) or fs.layoutTracking ~= tracking or fs.layoutCounting ~= counting
        or fs.layoutPath ~= path or fs.layoutSize ~= size or fs.layoutFlags ~= flags
        or fs.layoutWidth ~= fs:GetWidth() or fs.layoutThreshold ~= threshold
    local offset = fs.statTextOffset or 0
    if fs.countingLayout ~= (counting == true) then
        ApplyToTextLayers(fs, "SetJustifyH", counting and "LEFT" or "CENTER")
        fs.countingLayout = counting == true
    end
    if counting then
        local target = d.new - d.old
        if geometryChanged then
          local width = GainCounterWidth(fs, target, d)
          local baseWidth = CountingBaseWidth(fs, d, tracking)
          offset = (fs:GetWidth() - baseWidth - (IsHorizontalLayout() and width or MeasureStatText(fs, ns.FormatStatGain(target, d)))) / 2
          if fs.counterBaseWidth ~= baseWidth or fs.counterWidth ~= width then
            fs.gainCounter:ClearAllPoints()
            fs.gainCounter:SetPoint("LEFT", fs, "LEFT", baseWidth, 0)
            ApplyToTextLayers(fs.gainCounter, "SetWidth", width)
            fs.counterBaseWidth, fs.counterWidth = baseWidth, width
          end
        end
        if fs.renderedGainText == nil or fs.renderedGainAmount ~= amount then
            local counterText = ns.FormatStatGain(amount, d)
            if counterText ~= fs.renderedGainText then
                ApplyToTextLayers(fs.gainCounter, "SetText", counterText)
                fs.renderedGainText = counterText
            end
            fs.renderedGainAmount = amount
        end
        local r, g, b = StatGainColor(fs.gainFlash, d)
        render.StatColor(fs.gainCounter, r, g, b)
    end
    if not counting then offset = 0 end
    if fs.gainCounter and fs.gainCounter:IsShown() ~= (counting == true) then ApplyToTextLayers(fs.gainCounter, "SetShown", counting == true) end
    if geometryChanged then
        fs.layoutName, fs.layoutOld, fs.layoutNew = d and ns.GetStatDisplayLabel(d), d and d.old, d and d.new
        fs.layoutTracking, fs.layoutCounting = tracking, counting
        fs.layoutThreshold = threshold
        fs.layoutPath, fs.layoutSize, fs.layoutFlags, fs.layoutWidth = path, size, flags, fs:GetWidth()
        SyncTextGeometry(fs)
        if fs.gainCounter then SyncTextGeometry(fs.gainCounter) end
    end
    if fs.statTextOffset ~= offset then
        fs:ClearAllPoints()
        fs:SetPoint("TOP", fs.slideFrame, "TOP", offset, 0)
        fs.statTextOffset = offset
    end
    if wordMode then render.ApplyStatWords(fs,amount,counting) end
end

-- Repeat the overlapping count-completion flashes using the same row offsets.
-- Reuse the existing text/glow layers so no clipping bar or glyph copies appear.
local function UpdateStatHighlights(cycleTime, enabled, age)
    local count = 0
    for _, fs in ipairs(content.statLinePool) do
        local visible = fs.statData and fs:IsShown()
        local value = 0
        if visible and fs.countFinishAt and entranceTimeline.statFlashStart then
            count = count + 1
            local offset = fs.countFinishAt - entranceTimeline.statFlashStart
            local phase = (cycleTime - offset) / 0.40
            if enabled and cycleTime >= 0 and phase >= 0 and phase < 1 then
                value = 0.80 * math.sin(math.pi * phase)
            end
        end
        -- One completion flash per nonzero count, before the repeating sequence.
        local finishAge = visible and fs.countFinishAt and age and age - fs.countFinishAt
        if enabled and not activeLineAnims[fs] and finishAge and finishAge >= 0 and finishAge < 0.40 then
            value = math.max(value, 0.80 * math.sin(math.pi * finishAge / 0.40))
        end
        if value ~= (fs.gainFlash or 0) then
            fs.gainFlash = value
            ApplyStatLineText(fs)
        end
    end
    return enabled and count > 0
end

local function ClearStatHighlights()
    UpdateStatHighlights(-1, false)
end

-- A single visible-only driver handles the slow starburst and brief highlights.
-- Texture/animation objects are reused on subsequent previews and level-ups.
local effectDriver = CreateFrame("Frame", nil, frame)
local effectAge = 0
local fadeFinished = 0
local portraitStage = "waiting"
local starburstStartedAt = 0
local PORTRAIT_PULSE_GAP = 0.025
local STAR_GROW_DURATION = 0.75
local STAR_SETTLE_DURATION = 0.30
local SHIMMER_DELAY = 0.50
local SHIMMER_INTERVAL = 3.0
local abilityShimmerPeriod = 5.0

-- Bounded reusable pools share the existing visible-only driver. No particle engine
-- or timers are needed, and previews reuse these same texture objects.
content.portraitSparks, content.starburstMotes, content.backgroundEmbers, content.edgeGlows = {}, {}, {}, {}
content.weatherParticles = { distant = {} }
ns.InstallPopupWeather(render, content, bg, content.weatherParticles, ThemeContentInset)
render.abilityPools = { content.abilityIconPool, content.petAbilityIconPool }
render.portraitMotePools = { content.portraitSparks, content.starburstMotes }
render.particlePools = { content.portraitSparks, content.starburstMotes, content.backgroundEmbers }
render.smallEffectPools = { content.portraitSparks, content.starburstMotes, content.backgroundEmbers, content.edgeGlows }
content.edgeLayer = CreateFrame("Frame", nil, frame)
content.edgeLayer:SetAllPoints(frame)
content.edgeLayer:SetFrameLevel(frame:GetFrameLevel() + 4)
content.edgeLayer:SetAlpha(0.30)
function render.EnsureEdgeGlows()
    if #content.edgeGlows > 0 then return end
    for _, side in ipairs({ "LEFT", "RIGHT", "TOP", "BOTTOM" }) do
        for layer = 1, 3 do
            local texture = NewSparkTexture(content.edgeLayer)
            texture:SetTexture("Interface\\Buttons\\WHITE8X8")
            texture.side, texture.softness = side, layer
            texture:SetPoint("CENTER", frame, side, 0, 0)
            content.edgeGlows[#content.edgeGlows + 1] = texture
        end
    end
end

local function EnsureParticlePool(pool, parent, count, layer, corners)
    while #pool < count do
        local texture = NewSparkTexture(parent, layer)
        if corners then
            local corner = ({ "TOPLEFT", "BOTTOMRIGHT", "TOPRIGHT", "BOTTOMLEFT" })[(#pool % 4) + 1]
            texture:SetPoint("CENTER", parent, corner, corner:find("LEFT") and 1 or -1,
                corner:find("TOP") and -1 or 1)
        end
        pool[#pool + 1] = texture
    end
end

local function HideSmallEffects()
    for _, pool in ipairs(render.smallEffectPools) do
        for _, texture in ipairs(pool) do
            texture:Hide()
            if pool == content.portraitSparks or pool == content.starburstMotes then
                texture.cycleStartedAt = texture.releaseDelay
            end
        end
    end
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do
            for _, texture in ipairs(icon.cornerSparkles) do texture:Hide() end
            icon.ambientSparkle:Hide()
        end
    end
end

render.particleSettings = {}
for i = 1, #ns.PARTICLE_SETTINGS do render.particleSettings[i] = {} end

function render.RefreshParticleSettings()
    local db = ns.db or {}
    local milestone = content.isMilestone and db.milestoneAnimations ~= false and ns.DecorativeAnimationsEnabled()
    local maxLevel = content.isMaxLevel and db.maxLevelCelebration ~= false and ns.DecorativeAnimationsEnabled()
    render.backgroundMoteSpeed = maxLevel and 2 or 1
    render.milestoneScale = milestone and 1.25 or 1
    render.milestonePortraitScale = milestone and 1.10 or 1
    render.milestoneStarburstScale = render.milestoneScale * (milestone and 0.8 or 1) * render.milestonePortraitScale
    for i, spec in ipairs(ns.PARTICLE_SETTINGS) do
        local settings = render.particleSettings[i]
        local count = ns.GetParticleValue(spec, "count")
        settings.count = milestone and math.min(spec.maxCount, math.ceil(count * (i == 1 and 3 or i == 3 and 1.5 or 2))) or count
        settings.size = ns.GetParticleValue(spec, "size") / 100 * render.milestoneScale
        settings.opacity = math.min(1, ns.GetParticleValue(spec, "opacity") / 100 * (i == 3 and 1 or render.milestoneScale))
        if maxLevel and i == 3 then
            settings.count = math.min(spec.maxCount, math.ceil(count * 3))
        end
        if db.gentleEffects then settings.count = math.ceil(settings.count / 2) end
        settings.opacity = settings.opacity * ns.GetEffectIntensity()
    end
    -- The foreground ember pool keeps the user's opacity; only depth motes brighten.
    render.backgroundMoteOpacity = math.min(1, render.particleSettings[3].opacity * (maxLevel and 1.8 or 1))
    render.starburstOpacity = ns.GetParticleValue(ns.EFFECT_OPACITY_SETTINGS[1], "opacity") / 100 * render.milestoneScale * render.milestonePortraitScale
    render.starburstOpacity = math.min(1, render.starburstOpacity) * ns.GetEffectIntensity()
    render.pulseOpacity = ns.GetParticleValue(ns.EFFECT_OPACITY_SETTINGS[2], "opacity") / 100 * render.milestoneScale * render.milestonePortraitScale
    render.pulseOpacity = math.min(1, render.pulseOpacity) * ns.GetEffectIntensity()
    render.edgeOpacity = ns.GetParticleValue(ns.EFFECT_OPACITY_SETTINGS[3], "opacity") / 100 * render.milestoneScale
    render.edgeOpacity = math.min(1, render.edgeOpacity) * ns.GetEffectIntensity()
    render.fireworkSize = ns.GetParticleValue(ns.FIREWORK_SETTINGS, "size") / 100
    render.fireworkOpacity = ns.GetParticleValue(ns.FIREWORK_SETTINGS, "opacity") / 100 * ns.GetEffectIntensity()
end

local function PositionContainedMote(texture, radius, distance, eased, width, height, centerX, centerY)
    local inset = math.min((texture.renderSize or texture.moteSize or 5) * 0.75 + 2, width / 2, height / 2)
    if not centerX or not centerY then texture:Hide(); return end
    local origin, heading = texture.originAngle, texture.driftAngle
    local x = math.max(inset, math.min(width - inset, centerX + math.cos(origin) * radius))
    local y = math.max(inset, math.min(height - inset, centerY + math.sin(origin) * radius))
    -- Clamp the endpoints rather than the animated position: no premature
    -- hard stop at an edge. Both endpoints include room for the rotated mote.
    local endX = math.max(inset, math.min(width - inset, x + math.cos(heading) * distance))
    local endY = math.min(y, math.max(inset, math.min(height - inset, y + math.sin(heading) * distance)))
    render.ParticlePoint(texture, frame, "BOTTOMLEFT", x + (endX - x) * eased, y + (endY - y) * eased)
end

local function RandomMoteSize(base)
    return base * 1.10 * (0.90 + math.random() * 0.20)
end

local function RollPortraitMote(texture, contained)
    texture.driftDuration = 2.4 + math.random() * 1.2
    texture.driftDistance = 16 + math.random() * 26
    texture.originRadius = 14 + math.random() * 24
    texture.originAngle = math.random() * 2 * math.pi
    texture.driftAngle = math.random() * 2 * math.pi
    texture.moteSize = RandomMoteSize(4 + math.random() * 2.5)
    if contained then
        texture.originAngle = math.pi + math.random() * math.pi
        texture.driftAngle = math.pi + math.random() * math.pi
    end
end

local function RollBackgroundEmber(texture, index)
    texture.opacityVariation = math.random() * .20 - .10
    texture.emberSpeed = 0.50 + math.random() * 0.50
    texture.emberSpeedMultiplier = render.backgroundMoteSpeed or 1
    texture.emberDuration = (5.5 + ((index - 1) % 8 + 1) * 0.41) / (texture.emberSpeed * 0.85 * texture.emberSpeedMultiplier)
    texture.moteSize = RandomMoteSize((4 + index % 3) * 1.15)
    texture.wanderPhase = math.random() * 2 * math.pi
    texture.wanderRate = 0.65 + math.random() * 0.50
    texture.wanderWidth = 3 + math.random() * 6
end

local function RefreshAbilityEffectSchedule()
    local db = ns.db or {}
    local count = db.highlightNewAbilities and render.particleSettings[4].count or 0
    local burst = count > 0 and ((count - 1) * 0.22 + 0.42) or 0
    local spacing = math.max(0.90, burst) + 0.35
    local newAbilityCount = 0
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do
            icon.sparkleDelay = 0
            if icon:IsShown() and icon.isNewAbility == true and not render.IsSkillConcealed(icon) then
                icon.sparkleDelay = newAbilityCount * spacing
                newAbilityCount = newAbilityCount + 1
            end
        end
    end
    abilityShimmerPeriod = math.max(5.0, newAbilityCount * spacing)
    content.abilityEffectSpacing, content.abilityEffectPeriod = spacing, abilityShimmerPeriod
end

function render.AbilityReadyAt(icon)
    local ready = entranceTimeline and entranceTimeline.abilityEffectsStart or fadeFinished
    return math.max(ready or 0, icon.entranceEnd or 0)
end

local function AbilityShimmerTime(icon)
    local age = effectAge - render.AbilityReadyAt(icon) - SHIMMER_DELAY - (icon.sparkleDelay or 0)
    return age >= 0 and age % abilityShimmerPeriod or -1, math.floor(age / abilityShimmerPeriod)
end

-- Skip idle bursts on the existing clock. Refresh/start clear these deadlines.
function render.NextAbilityWake(icon, duration)
    local age = effectAge - render.AbilityReadyAt(icon) - SHIMMER_DELAY - (icon.sparkleDelay or 0)
    if age < 0 then return effectAge - age end
    if age % abilityShimmerPeriod < duration then return effectAge end
    return effectAge + abilityShimmerPeriod - age % abilityShimmerPeriod
end

-- Ambient twinkles use one reusable texture per icon. Flash bursts add the
-- configured corner sparkles without interrupting an ambient twinkle.
function render.PositionSparkle(icon, texture)
    local corner = math.random(4)
    local left, top = corner == 1 or corner == 4, corner <= 2
    render.ParticlePoint(texture, icon, "CENTER",
        (left and -1 or 1) * icon:GetWidth() * (0.30 + math.random() * 0.18),
        (top and 1 or -1) * icon:GetHeight() * (0.30 + math.random() * 0.18))
end

function render.UpdateAmbientSparkles()
    if render.ambientWake and effectAge < render.ambientWake then return render.ambientActive end
    render.ambientWake, render.ambientActive = math.huge, false
    local settings = render.particleSettings[4]
    local enabled = ns.db.highlightNewAbilities and settings.count > 0
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do
            local texture = icon.ambientSparkle
            if enabled and icon:IsShown() and icon.effectVisible ~= false and icon.isNewAbility == true and not render.IsSkillConcealed(icon) then
                if not texture.sparkleStart then
                    texture.sparkleStart = render.AbilityReadyAt(icon) + SHIMMER_DELAY + 0.25 + math.random() * 0.60
                    texture.positioned = false
                end
                local age = effectAge - texture.sparkleStart
                if age >= 0.42 then
                    texture.sparkleStart = effectAge + (0.30 + math.random() * 0.90) / render.milestoneScale
                    texture.positioned = false
                    age = -1
                end
                render.Shown(texture, age >= 0)
                if age >= 0 then
                    if not texture.positioned then
                        render.PositionSparkle(icon, texture)
                        texture.positioned = true
                    end
                    local phase = age / 0.42
                    local shine = math.sin(math.pi * phase)
                    local size = (6 + 8 * shine) * settings.size
                    render.ParticleSize(texture, size, size)
                    texture:SetAlpha(settings.opacity * 0.70 * shine ^ 2)
                    texture:SetRotation(phase * math.pi / 2)
                    render.ambientWake = effectAge
                else
                    render.ambientWake = math.min(render.ambientWake, texture.sparkleStart)
                end
                render.ambientActive = true
            else
                render.Shown(texture, false)
                texture.sparkleStart = nil
            end
        end
    end
    return render.ambientActive
end

function render.UpdateIdleMoteSound(visible)
    if visible and render.idleMoteSoundInterval then
        if not render.nextIdleMoteSoundAt or effectAge >= render.nextIdleMoteSoundAt then
            render.nextIdleMoteSoundAt = effectAge + render.idleMoteSoundInterval
            ns.PlayAnimationSound("idleMotes")
        end
    elseif render.nextIdleMoteSoundAt then
        ns.StopAnimationSound("idleMotes")
        render.nextIdleMoteSoundAt = nil
    end
end

local function UpdateSmallEffects(cycleTime, moving)
    local db = ns.db or {}
    if not moving or not frame:IsShown() then
        render.UpdateIdleMoteSound(false)
        HideSmallEffects()
        return false
    end
    local active = false
    local width, height = frame:GetWidth(), frame:GetHeight()
    local portraitScale = PortraitIconSize() / PLAYER_PORTRAIT_SIZE
    local centerX, centerY
    local motesEnabled = db.portraitSparks and db.portraitAnimation and IsPlayerPortrait()
    if motesEnabled and portraitStage == "starburst" then
        local x, y = content.classRing:GetCenter()
        local left, bottom = frame:GetLeft(), frame:GetBottom()
        if x and y and left and bottom then centerX, centerY = x - left, y - bottom end
    end
    local starAge = portraitStage == "starburst" and (effectAge - starburstStartedAt) or -1
    local releaseAge = starAge - (STAR_GROW_DURATION + STAR_SETTLE_DURATION) / (2 * Speed())
    for groupIndex, pool in ipairs(render.portraitMotePools) do
      local settings = render.particleSettings[groupIndex]
      local count = settings.count
      for index, texture in ipairs(pool) do
        local slotEnabled = motesEnabled and index <= count
        if not slotEnabled or portraitStage ~= "starburst" then
            texture.cycleStartedAt = texture.releaseDelay
        end
        local moteAge = releaseAge - (texture.cycleStartedAt or texture.releaseDelay or 0)
        local duration = texture.driftDuration or 3
        if slotEnabled and portraitStage == "starburst" and moteAge >= duration then
            -- Recycle the invisible, expired slot. A fresh path starts at zero
            -- alpha without exceeding the configured portrait particle counts.
            RollPortraitMote(texture, pool == content.starburstMotes)
            texture.cycleStartedAt = releaseAge
            moteAge, duration = 0, texture.driftDuration
        end
        local visible = slotEnabled and portraitStage == "starburst" and moteAge >= 0 and moteAge < duration
        render.Shown(texture, visible == true)
        if visible then
            local t = moteAge / duration
            local eased = 1 - (1 - t) ^ 3
            local scale = portraitScale
            local distance = (texture.driftDistance or 24) * scale
            local radius = (texture.originRadius or 20) * scale
            local origin = texture.originAngle or 0
            local heading = texture.driftAngle or 0
            local size = (texture.moteSize or 5) * settings.size
            if pool == content.portraitSparks and IsHorizontalLayout() then
                local ringScale = ns.HasPortraitRingArtwork() and PortraitRingScale() or 1
                radius = PortraitRingSize() * ringScale * 0.52 + size * 0.5 + radius * 0.25
                distance = distance * 1.7
            end
            texture.renderSize = size
            render.ParticleSize(texture, size, size)
            if pool == content.starburstMotes then
                PositionContainedMote(texture, radius, distance, eased, width, height, centerX, centerY)
            else
                render.ParticlePoint(texture, content.classRing, "CENTER",
                    math.cos(origin) * radius + math.cos(heading) * distance * eased,
                    math.sin(origin) * radius + math.sin(heading) * distance * eased)
            end
            texture:SetRotation(heading + 0.25 * eased)
            -- Velocity and opacity both decay with (1-t)^2, reaching zero
            -- together. Briefly soften the initial appearance as each is born.
            texture:SetAlpha(settings.opacity * math.min(1, t / 0.12) * (1 - t) ^ 2)
        end
        if motesEnabled and count > 0 then active = true end
      end
    end

    local ambientAge = effectAge - fadeFinished
    local backgroundEmbersEnabled = db.backgroundEmbers and not content.weatherTest
    if render.idleMoteSoundInterval then
        local settings = render.particleSettings
        local portraitMotes, portraitTrail, backgroundMotes = settings[1], settings[2], settings[3]
        local visible = motesEnabled and releaseAge > 0 and (portraitMotes.count > 0 and portraitMotes.opacity > 0
            or portraitTrail.count > 0 and portraitTrail.opacity > 0)
        render.UpdateIdleMoteSound(visible or (backgroundEmbersEnabled and ambientAge > 0
            and backgroundMotes.count > 0 and backgroundMotes.opacity > 0))
    end
    for i, texture in ipairs(content.backgroundEmbers) do
        local settings = render.particleSettings[3]
        local visible = backgroundEmbersEnabled and i <= settings.count and ambientAge >= 0
        render.Shown(texture, visible == true)
        if visible then
            if texture.emberCycle == nil or texture.emberSpeedMultiplier ~= render.backgroundMoteSpeed then
                RollBackgroundEmber(texture, i)
                texture.emberCycle = 0
                texture.emberStartedAt = -((i * 0.71) % texture.emberDuration)
            end
            if ambientAge - texture.emberStartedAt >= texture.emberDuration then
                RollBackgroundEmber(texture, i)
                texture.emberCycle = texture.emberCycle + 1
                texture.emberStartedAt = ambientAge
            end
            local t = math.max(0, math.min(1, (ambientAge - texture.emberStartedAt) / texture.emberDuration))
            -- Start at 50–100% of the old rise speed and finish 30% slower.
            -- The longer lifetime still lets every ember reach the top.
            local progress = (t - 0.15 * t * t) / 0.85
            local x = ((i * 0.61803398875) % 1 - 0.5) * math.max(1, width - 40)
            local size = texture.moteSize * settings.size
            render.ParticleSize(texture, size, size)
            local phase = texture.wanderPhase
            local drift = texture.wanderWidth * math.sin(phase + progress * math.pi * 2 * texture.wanderRate)
                + 2 * math.sin(phase * 1.7 + progress * math.pi * 3)
            local limit = math.max(0, width / 2 - size * 0.75 - 2)
            render.ParticlePoint(texture, content, "BOTTOM", math.max(-limit, math.min(limit, x + drift)),
                18 + progress * math.max(1, height - 36))
            texture:SetRotation(progress * math.pi)
            texture:SetAlpha((settings.opacity > 0 and math.max(0, math.min(1, settings.opacity + texture.opacityVariation)) or 0) * math.sin(math.pi * t) ^ 2 * math.min(1, ambientAge / 0.30))
        end
    end
    if backgroundEmbersEnabled and render.particleSettings[3].count > 0 then active = true end

    local edgeAge = effectAge
    local edgeEnabled = db.frameEdgeGlow and ns.GetEffectiveBackgroundMode() ~= "MODERN"
    local edgeVisible = edgeEnabled and edgeAge >= 0 and edgeAge < 1.25
    for _, texture in ipairs(content.edgeGlows) do
        render.Shown(texture, edgeVisible == true)
        if edgeVisible then
            local thickness = texture.softness == 1 and 1 or (texture.softness == 2 and 3 or 7)
            local strength = texture.softness == 1 and 0.70 or (texture.softness == 2 and 0.22 or 0.08)
            local vertical = texture.side == "LEFT" or texture.side == "RIGHT"
            render.ParticleSize(texture, vertical and thickness or width, vertical and math.max(1, height - 14) or thickness)
            texture:SetAlpha(strength * math.sin(math.pi * edgeAge / 1.25) ^ 0.7)
        end
    end
    if edgeEnabled and edgeAge < 1.25 then active = true end

    if not render.sparkleWake or effectAge >= render.sparkleWake then
        render.sparkleWake, render.sparkleActive = math.huge, false
        local sparkleCount = render.particleSettings[4].count
        local burst = sparkleCount > 0 and (sparkleCount - 1) * 0.22 + 0.42 or 0
        for _, pool in ipairs(render.abilityPools) do
            for _, icon in ipairs(pool) do
                local enabled = db.highlightNewAbilities and icon:IsShown() and icon.effectVisible ~= false and icon.isNewAbility == true and not render.IsSkillConcealed(icon)
                local sparkleTime, sparkleCycle = AbilityShimmerTime(icon)
                for i, texture in ipairs(icon.cornerSparkles) do
                    local settings = render.particleSettings[4]
                    local phase = (sparkleTime - (i - 1) * 0.22) / 0.42
                    local visible = enabled and i <= settings.count and sparkleTime >= 0 and phase >= 0 and phase < 1
                    render.Shown(texture, visible == true)
                    if visible then
                        if texture.sparkleCycle ~= sparkleCycle then
                            texture.sparkleCycle = sparkleCycle
                            render.PositionSparkle(icon, texture)
                        end
                        local shine = math.sin(math.pi * phase)
                        local size = (6 + 8 * shine) * settings.size
                        render.ParticleSize(texture, size, size)
                        texture:SetAlpha(settings.opacity * shine ^ 2)
                        texture:SetRotation(phase * math.pi / 2)
                    end
                end
                if enabled and sparkleCount > 0 then
                    render.sparkleActive = true
                    render.sparkleWake = math.min(render.sparkleWake, render.NextAbilityWake(icon, burst))
                end
            end
        end
    end
    if render.sparkleActive then active = true end
    if render.UpdateAmbientSparkles() then active = true end
    return active
end

-- Ordinary and milestone labels share a base; only max level adds a size boost.
function render.RefreshLevelTextSize()
    local text = content.levelText
    local path, size, flags = text:GetFont()
    local base = size
    for _, entry in ipairs(content.fontElements) do
        if entry.fs == text then base = entry.size; break end
    end
    local target = ns.GetThemeFontSize("level", base) * ns.GetTextScale("headingTextScale")
        * (content.isMaxLevel and UI_METRICS.maxLevelTextScale or 1)
    local fitHeading = content.levelRangeStart or ns.GetTextScale("headingTextScale") ~= 1 or ns.GetThemeFontSize("level", base) ~= base
    if fitHeading then
        ApplyToTextLayers(text, "SetFont", path, target, flags)
        local available = IsHorizontalLayout() and PortraitColumnWidth() - 12 or FRAME_WIDTH - 40
        local width = text:GetStringWidth()
        if width > available then target = math.max(8, target * available / width) end
    end
    local changed = size ~= target
    if changed or fitHeading then ApplyToTextLayers(text, "SetFont", path, target, flags) end
    return changed
end

-- Milestone accents are allocated once and share the popup's existing clock.
function render.EnsureMilestoneAccents()
    if content.milestoneAccents then return end
    local accents = { rings = {}, burst = {}, trails = {}, gleams = {}, statEmitters = {} }
    content.milestoneAccents = accents
    for i = 1, 3 do
        if i == 1 then
            local ring = NewSparkTexture(content)
            ring:SetTexture("Interface\\AddOns\\GnomeLevelUp\\Textures\\Backgrounds\\circle-frame.tga")
            ring:SetPoint("CENTER", content.classRing, "CENTER")
            accents.rings[i] = ring
        end
        -- Clip a duplicate of the actual glyphs, never a solid rectangular bar.
        local clip = CreateFrame("Frame", nil, content)
        clip:SetClipsChildren(true)
        clip:SetFrameLevel(content:GetFrameLevel() + 3)
        clip:Hide()
        clip.text = clip:CreateFontString(nil, "OVERLAY")
        clip.text:SetPoint("CENTER", content.levelText, "CENTER")
        clip.text:SetJustifyH("CENTER")
        accents.gleams[i] = clip
    end
    accents.burstFrame = CreateFrame("Frame", nil, content)
    accents.burstFrame:SetAllPoints(content)
    accents.burstFrame:SetFrameLevel(math.max(content:GetFrameLevel(), bg:GetFrameLevel()) + 3)
    accents.burstFrame:SetClipsChildren(true)
    for _, divider in ipairs({ content.statsHeaderDivider, content.statsBottomDivider,
        content.timeBottomDivider, content.abilitiesDivider, content.petDivider,
        content.petHeaderDivider, content.weaponDivider }) do
        local trail = { divider = divider, textures = {} }
        for i = 1, 6 do trail.textures[i] = NewSparkTexture(divider) end
        accents.trails[#accents.trails + 1] = trail
    end
    for _, line in ipairs(bg.modernAccents) do
        local trail = { divider = line, isAccent = true, textures = {} }
        for i = 1, 6 do trail.textures[i] = NewSparkTexture(bg) end
        accents.trails[#accents.trails + 1] = trail
    end
end

function render.HideMilestoneAccents()
    local accents = content.milestoneAccents
    if not accents or render.milestoneAccentsHidden then return end
    render.milestoneAccentsHidden = true
    for _, ring in ipairs(accents.rings) do ring:Hide() end
    for _, clip in ipairs(accents.gleams) do clip:Hide() end
    for _, texture in ipairs(accents.burst) do texture:Hide() end
    if accents.surge then
        for _, texture in ipairs(accents.surge) do texture:Hide() end
    end
    for _, trail in ipairs(accents.trails) do
        for _, texture in ipairs(trail.textures) do texture:Hide() end
    end
end

-- Roll once per celebration, keeping positions steady while particles travel.
function render.RollStatFireworks()
    local accents = content.milestoneAccents
    if not accents then return end
    local rows = accents.statEmitters
    for i = #rows, 2, -1 do
        local j = math.random(i)
        rows[i], rows[j] = rows[j], rows[i]
    end
    accents.burstOrigins, accents.burstScales, accents.burstHeights = {}, {}, {}
    for i = 1, #rows do
        accents.burstOrigins[i] = (i % 2 == 1 and -1 or 1) * math.random()
        accents.burstScales[i] = 0.65 + math.random() * 0.90
        accents.burstHeights[i] = 0.75 + math.random() * 0.50
    end
end

function render.RefreshMilestoneAccents()
    local db = ns.db or {}
    if not content.isMilestone or db.milestoneAnimations == false or not ns.DecorativeAnimationsEnabled() then
        render.HideMilestoneAccents()
        return
    end
    render.EnsureMilestoneAccents()
    local accents, color = content.milestoneAccents, ActiveColor("animatedElements")
    accents.burstFrame:SetFrameLevel(math.max(content:GetFrameLevel(), bg:GetFrameLevel()) + 3)
    local visible, changed = 0, false
    for _, row in ipairs(content.statLinePool) do
        if row:IsShown() then
            visible = visible + 1
            local found = false
            for _, emitter in ipairs(accents.statEmitters) do if emitter == row then found = true; break end end
            if not found then changed = true end
        end
    end
    if changed or visible ~= #accents.statEmitters then
        for i = #accents.statEmitters, 1, -1 do accents.statEmitters[i] = nil end
        for _, row in ipairs(content.statLinePool) do
            if row:IsShown() then accents.statEmitters[#accents.statEmitters + 1] = row end
        end
        render.RollStatFireworks()
    end
    -- Choose up to four of the shuffled stat rows for this celebration.
    accents.burstCount = math.min(4, #accents.statEmitters)
    EnsureParticlePool(accents.burst, accents.burstFrame, accents.burstCount * 16)

    for _, ring in ipairs(accents.rings) do ring:SetVertexColor(color[1], color[2], color[3]) end
    local font, size, flags = content.levelText:GetFont()
    for _, clip in ipairs(accents.gleams) do
        clip.text:SetFont(font, size, flags)
        clip.text:SetText(content.levelText:GetText())
        clip.text:SetTextColor(0.90 + color[1] * 0.10, 0.90 + color[2] * 0.10, 0.90 + color[3] * 0.10)
    end
    accents.gleamWidth = math.max(1, content.levelText:GetStringWidth())
    accents.gleamHeight = math.max(1, content.levelText:GetStringHeight()) + 6
    for _, trail in ipairs(accents.trails) do
        for _, texture in ipairs(trail.textures) do texture:SetVertexColor(color[1], color[2], color[3]) end
    end
    for _, texture in ipairs(accents.burst) do texture:SetVertexColor(color[1], color[2], color[3]) end
end

function render.UpdateMilestoneAccents()
    local db, plan, accents = ns.db or {}, entranceTimeline, content.milestoneAccents
    if not content.isMilestone or db.milestoneAnimations == false or not ns.DecorativeAnimationsEnabled()
        or not plan or not accents or not frame:IsShown() then
        render.HideMilestoneAccents()
        return false
    end
    render.milestoneAccentsHidden = false
    local speed = Speed()
    local active = render.UpdateMilestoneRingSparks(accents, speed)
    local portraitFinish = plan.portrait.finish
    local shockwaves = db.portraitAnimation and ns.GetEffectivePortraitMode() ~= "none" and IsPlayerPortrait()
    for i, ring in ipairs(accents.rings) do
        local t = (effectAge - portraitFinish - (PORTRAIT_PULSE_GAP + (i - 1) * 0.17) / speed) / (0.90 / speed)
        local shown = shockwaves and t >= 0 and t < 1
        render.Shown(ring, shown == true)
        if shown then
            local size = PortraitRingSize() * (1 + 1.7 * (1 - (1 - t) ^ 3)) * render.milestonePortraitScale
            render.Size(ring, size, size)
            ring:SetAlpha(render.pulseOpacity * 0.65 * math.min(1, t / 0.08) * (1 - t) ^ 2)
        end
        if shockwaves and t < 1 then active = true end
    end
    local gleamAge = effectAge - portraitFinish - 0.12 / speed
    -- Repeat start-to-start every 3 seconds, including at slow animation speeds.
    local gleam = gleamAge >= 0 and (gleamAge % 3) / math.min(1.25, 0.85 / speed) or -1
    local width, height = accents.gleamWidth, accents.gleamHeight
    local band = math.max(5, math.min(16, width * 0.11))
    for i, clip in ipairs(accents.gleams) do
        local shown = gleam >= 0 and gleam < 1
        render.Shown(clip, shown)
        if shown then
            local x = -width / 2 - band * 2 + (width + band * 4) * gleam + (i - 2) * band
            render.Size(clip, band, height)
            clip:ClearAllPoints()
            clip:SetPoint("CENTER", content.levelText, "CENTER", x, 0)
            clip:SetAlpha((i == 2 and 0.85 or 0.70) * math.sin(math.pi * gleam) * ns.GetEffectIntensity())
        end
    end
    active = true -- The recurring text gleam keeps this visible-only driver awake.
    -- Each pair branches from the centre of its divider after that section lands.
    for index, trail in ipairs(accents.trails) do
        local stage = trail.isAccent and plan.background or index == 1 and plan.statsHeader or index == 2 and plan.statsBottom
            or index == 3 and plan.levelTime or index == 4 and plan.abilitiesHeader
            or (index == 5 or index == 6) and plan.petHeader or plan.weapon
        local enabled = db.dividerReveal and stage and trail.divider:IsShown()
        local t = stage and (effectAge - stage.finish - 0.04 / speed) / (1.0 / speed) or 1
        local track = trail.isAccent and trail.divider or trail.divider.texture
        local half = math.max(0, track:GetWidth() / 2 - 12)
        for i, texture in ipairs(trail.textures) do
            local tail = (i - 1) % 3
            local position = t - tail * 0.055
            local shown = enabled and position >= 0 and position < 1
            render.Shown(texture, shown == true)
            if shown then
                local direction = i <= 3 and -1 or 1
                render.ParticlePoint(texture, trail.divider, "CENTER", direction * half * position, 0)
                render.ParticleSize(texture, 22 - tail * 4, 10 - tail * 2)
                texture:SetAlpha((0.9 - tail * 0.22) * math.sin(math.pi * position) * ns.GetEffectIntensity())
            end
        end
        if enabled and t < 1.12 then active = true end
    end
    -- Visit the shuffled stat rows one at a time, alternating left/right origins.
    local emitters = accents.burstCount or 0
    -- Leave the foreground impact sparks their full lifetime before fireworks.
    local burstStart = plan.statCountFinish + (db.emphasizeStatGains and .73 or .08) / speed
    accents.burstStart = burstStart
    local burstAge = effectAge - burstStart
    local budget = math.max(0.10, plan.finish + (tonumber(db.duration) or 7) - burstStart - 0.20)
    local slot = math.min(0.50 / speed, budget / math.max(1, emitters))
    local duration = slot * 0.90
    accents.burstSlot, accents.burstDuration = slot, duration
    local burstEnabled = db.emphasizeStatGains and plan.statFlashStart ~= nil
    local count = math.min(16, render.particleSettings[3].count)
    local opacity = render.particleSettings[3].opacity
    local alpha = opacity > 0 and math.min(1, (opacity * render.milestoneScale * 1.7 + 0.15) * 1.10) * render.fireworkOpacity or 0
    for i, texture in ipairs(accents.burst) do
        local ordinal = math.floor((i - 1) / 16) + 1
        local particle = (i - 1) % 16
        local row = ordinal <= emitters and accents.statEmitters[ordinal]
        local burstTime = (burstAge - (ordinal - 1) * slot) / duration
        local shown = burstEnabled and row and particle < count and burstTime >= 0 and burstTime < 1
        render.Shown(texture, shown == true)
        if shown and row then
            if particle == 0 and ordinal > (render.lastStatFireworkSound or 0) then
                render.lastStatFireworkSound = ordinal
                if alpha > 0 then ns.PlayAnimationSound("fireworks") end
            end
            local angle = texture.burstAngle or i * 2 * math.pi / 16
            local distance = (texture.burstDistance or 90) * (1 - (1 - burstTime) ^ 3)
            local size = math.min(36, (texture.burstSize or 7) * render.particleSettings[3].size * 1.25 * accents.burstScales[ordinal]) * render.fireworkSize
            local origin = accents.burstOrigins[ordinal] * math.max(0, row:GetWidth() / 2 - size / 2)
            render.ParticleSize(texture, size, size)
            render.ParticlePoint(texture, row, "CENTER", origin + math.cos(angle) * distance, math.sin(angle) * distance * accents.burstHeights[ordinal])
            texture:SetAlpha(math.min(1, alpha * (texture.burstOpacity or 1)) * math.min(1, burstTime / 0.06) * (1 - burstTime) ^ 1.4)
            texture:SetRotation(angle + burstTime)
        end
    end
    if burstEnabled and emitters > 0 and count > 0 and burstAge < emitters * slot then active = true end
    return active
end

local UpdateVisualEffects
function render.PortraitGlintDuration()
    return content.isMaxLevel and ns.db and ns.db.maxLevelCelebration ~= false and .75 or 1.1
end

function render.PortraitGlintFinish()
    local db = ns.db or {}
    if not entranceTimeline or not db.portraitRingGlint or ns.GetEffectivePortraitMode() == "none"
        or not ns.DecorativeAnimationsEnabled() then return 0 end
    return entranceTimeline.portrait.finish + (.08 + render.PortraitGlintDuration() * 1.08) / Speed()
end

function render.HideMaxCelebration()
    local effects = content.maxLevelEffects
    if not effects or effects.hidden then return end
    effects.hidden = true
    effects.frame:Hide()
    for _, pool in ipairs(effects.pools) do for _, texture in ipairs(pool) do texture:Hide() end end
end

function render.MaxClassTint(texture)
    local _, class = UnitClass("player")
    local color = ns.CLASS_COLORS[class] or { 1, 0.82, 0.2 }
    local r, g, b = color[1], color[2], color[3]
    local hi, lo = math.max(r, g, b), math.min(r, g, b)
    local delta, hue = hi - lo, 0
    if delta > 0 then
        if hi == r then hue = ((g - b) / delta) % 6
        elseif hi == g then hue = (b - r) / delta + 2
        else hue = (r - g) / delta + 4 end
        hue = hue / 6
    end
    local saturation = hi > 0 and delta / hi or 0
    if saturation < .08 then
        hue, saturation = .50 + math.random() * .16, .08 + math.random() * .18
    else
        hue = (hue + (math.random() - .5) * .12) % 1
        saturation = math.min(1, saturation * (.75 + math.random() * .3))
    end
    local value = .78 + math.random() * .22
    local function channel(offset)
        local k = (offset + hue * 6) % 6
        return value * (1 - saturation * math.max(0, math.min(k, 4 - k, 1)))
    end
    texture.maxR, texture.maxG, texture.maxB = channel(5), channel(3), channel(1)
    texture:SetVertexColor(texture.maxR, texture.maxG, texture.maxB)
end

function render.PreparePortraitRingSparks(pool, periodScale)
    local _, class = UnitClass("player")
    local colour = ns.CLASS_COLORS[class] or { 1, .82, .2 }
    for i, texture in ipairs(pool) do
        texture:SetVertexColor(colour[1], colour[2], colour[3])
        if i % 2 == 1 then
            texture.surgePeriod = (.8 + math.random() * .6) * periodScale
            texture.surgeDuration = .24 + math.random() * .14
            texture.surgeOffset = math.random() * texture.surgePeriod
            texture.surgeCycle = nil
        end
    end
end

function render.PortraitRingSparkAge(speed)
    if not (render.ringSurgeStartedAt and IsPlayerPortrait() and ns.db.portraitAnimation) then return -1 end
    return (effectAge - render.ringSurgeStartedAt - .2) * speed
end

function render.UpdatePortraitRingSparks(pool, age)
    if age < 0 then
        for _, texture in ipairs(pool) do render.Shown(texture, false) end
        return false
    end
    local ring = ns.HasPortraitRingArtwork() and content.classRingGraphic or content.classRing
    local contentScale = content:GetScale()
    local ringRadius = ring:GetWidth() * .5 * contentScale
    for i, texture in ipairs(pool) do
        -- Each flash stays at the same spot for its whole life.
        local head = pool[i % 2 == 1 and i or i - 1]
        local beat = (age + head.surgeOffset) / head.surgePeriod
        local cycle, phase = math.floor(beat), (beat % 1) * head.surgePeriod
        local shown = phase < head.surgeDuration
        if shown and head.surgeCycle ~= cycle then
            head.surgeCycle = cycle
            head.surgeAngle = math.random() * math.pi * 2
            head.surgeSize = .5 + math.random() * 1.25
        end
        render.Shown(texture, shown)
        if shown then
            local angle = head.surgeAngle
            local branch = i % 2 == 0 and 1 or -1
            local distance = ringRadius + branch
            local pulse = math.sin(math.pi * phase / head.surgeDuration)
            render.ParticlePoint(texture, ring, "CENTER", math.cos(angle) * distance, math.sin(angle) * distance)
            local scale = contentScale * head.surgeSize
            render.ParticleSize(texture, (16 + 20 * pulse) * scale, 6 * scale)
            texture:SetRotation(angle + branch * .5)
            texture:SetAlpha(pulse * ns.GetEffectIntensity())
        end
    end
    return true
end

function render.UpdateMilestoneRingSparks(accents, speed)
    local age = render.PortraitRingSparkAge(speed)
    if content.isMaxLevel or age < 0 then
        if accents.surge then render.UpdatePortraitRingSparks(accents.surge, -1) end
        return false
    end
    if not accents.surge then
        local layer = CreateFrame("Frame", nil, frame)
        layer:SetAllPoints(frame)
        layer:SetFrameLevel(frame:GetFrameLevel() + 12)
        accents.surge = {}
        EnsureParticlePool(accents.surge, layer, 2)
    end
    if not accents.surgePrepared then
        render.PreparePortraitRingSparks(accents.surge, 1.25)
        accents.surgePrepared = true
    end
    return render.UpdatePortraitRingSparks(accents.surge, age)
end

function render.PrepareMaxCelebration()
    local effects = content.maxLevelEffects
    if not effects then
        effects = { fireworks = {}, sparks = {}, surge = {}, origins = {} }
        effects.frame = CreateFrame("Frame", nil, frame)
        effects.frame:SetAllPoints(frame)
        effects.frame:SetClipsChildren(false)
        effects.frame:SetFrameLevel(frame:GetFrameLevel() + 12)
        effects.pools = { effects.fireworks, effects.sparks, effects.surge }
        content.maxLevelEffects = effects
        EnsureParticlePool(effects.fireworks, effects.frame, 240)
        EnsureParticlePool(effects.sparks, effects.frame, 24)
        EnsureParticlePool(effects.surge, effects.frame, 16)
    end
    if effects.prepared then return effects end
    effects.prepared, effects.fireworksFinished, effects.fireworkSoundPlayed = true, false, false
    for i = 1, 8 do effects.origins[i] = (i % 2 == 0 and .28 or -.28) + (math.random() - .5) * .12 end
    for i, texture in ipairs(effects.fireworks) do
        if i % 2 == 1 then
            texture.distance, texture.spread, texture.bend = 110 + math.random() * 115, (math.random() - .5) * 200, (math.random() - .5) * 95
            texture.maxSize = 11 + math.random() * 9
            render.MaxClassTint(texture)
        else
            local head = effects.fireworks[i - 1]
            texture.distance, texture.spread, texture.bend, texture.maxSize = head.distance, head.spread, head.bend, head.maxSize
            texture:SetVertexColor(head.maxR, head.maxG, head.maxB)
        end
    end
    for i, texture in ipairs(effects.sparks) do
        texture.maxAngle = (i - 1) * math.pi * 2 / 24 + math.random() * .15
        texture.maxDistance, texture.maxDuration = 35 + math.random() * 60, 1.1 + math.random() * .7
        render.MaxClassTint(texture)
    end
    render.PreparePortraitRingSparks(effects.surge, 1)
    return effects
end

function render.UpdateMaxCelebration()
    local db, plan = ns.db or {}, entranceTimeline
    if not content.isMaxLevel or db.maxLevelCelebration == false or db.reducedMotion
        or db.backgroundAnimations == false or not plan or not frame:IsShown() then
        render.HideMaxCelebration()
        return false
    end
    local effects = render.PrepareMaxCelebration()
    effects.hidden = false
    effects.frame:Show()
    local speed, active = Speed(), false
    local age = (effectAge - plan.finish) * speed
    local fireworkSpan = math.max(.35, math.min(3, (tonumber(db.duration) or 7) * speed - .15))
    local fireworkAge = age * 3 / fireworkSpan
    if not effects.fireworksFinished then
        if fireworkAge > 3 then
            for _, texture in ipairs(effects.fireworks) do texture:Hide() end
            effects.fireworksFinished = true
        else
            local width, height = frame:GetWidth(), frame:GetHeight()
            for i, texture in ipairs(effects.fireworks) do
                local emitter = math.floor((i - 1) / 30)
                local t = (fireworkAge - emitter * .16) / 1.65 - (i % 2 == 0 and .055 or 0)
                local shown = t >= 0 and t < 1
                render.Shown(texture, shown)
                if shown then
                    -- The edge sequence shares one cue across all its launches.
                    if not effects.fireworkSoundPlayed then
                        effects.fireworkSoundPlayed = true
                        if render.fireworkOpacity > 0 then ns.PlayAnimationSound("fireworks") end
                    end
                    local side, origin = math.floor(emitter / 2), effects.origins[emitter + 1]
                    local nx, ny = side == 0 and -1 or side == 1 and 1 or 0, side == 2 and 1 or side == 3 and -1 or 0
                    local x, y = nx * width / 2 + (nx == 0 and origin * width or 0), ny * height / 2 + (ny == 0 and origin * height or 0)
                    local outward = texture.distance * (2 * t - t * t)
                    local curve = texture.spread * t + texture.bend * math.sin(math.pi * t)
                    x, y = x + nx * outward - ny * curve, y + ny * outward + nx * curve - 32 * t * t
                    render.ParticlePoint(texture, frame, "CENTER", x, y)
                    local size = texture.maxSize * math.max(.7, render.fireworkSize) * (i % 2 == 0 and .65 or 1) * (1 - .25 * t)
                    render.ParticleSize(texture, size, size)
                    texture:SetRotation(t * math.pi)
                    texture:SetAlpha(math.min(1, t / .05) * math.sin(math.pi * t) ^ .55 * math.min(1, render.fireworkOpacity * 1.4) * (i % 2 == 0 and .65 or 1))
                end
            end
            active = true
        end
    end
    local portrait = ns.GetEffectivePortraitMode() ~= "none"
    if render.UpdatePortraitRingSparks(effects.surge, render.PortraitRingSparkAge(speed)) then active = true end
    local radius = (PortraitRingSize() * PortraitRingScale() * .56 + 12) * content:GetScale()
    local sparkAge = (effectAge - starburstStartedAt) * speed - .12
    for i, texture in ipairs(effects.sparks) do
        local t = (sparkAge - (i - 1) * .023) / texture.maxDuration
        local shown = portrait and IsPlayerPortrait() and db.portraitAnimation and portraitStage == "starburst" and t >= 0 and t < 1
        render.Shown(texture, shown == true)
        if shown then
            local angle = texture.maxAngle + t * .65
            local distance = radius * .45 + texture.maxDistance * (2 * t - t * t)
            render.ParticlePoint(texture, content.portraitAnchor, "CENTER", math.cos(angle) * distance, math.sin(angle) * distance)
            local size = (7 + i % 4) * (1 - .5 * t)
            render.ParticleSize(texture, size, size);texture:SetAlpha(math.sin(math.pi * t) * .9 * ns.GetEffectIntensity())
            active = true
        end
    end
    return active
end

function render.StartPortraitStarburst()
    if effectAge < render.PortraitStarburstTime() then
        portraitStage = "glint"
    else
        portraitStage = "starburst"
        starburstStartedAt = effectAge
    end
end

function render.PortraitStarburstTime()
    local finish = render.PortraitGlintFinish()
    -- Begin growth .12s before the leading glint reaches the top of the ring.
    return finish > 0 and finish - (.12 + render.PortraitGlintDuration() * .08) / Speed() or 0
end

local portraitPulseGroup = content.portraitPulse:CreateAnimationGroup()
---@type Scale
local pulseScale = portraitPulseGroup:CreateAnimation("Scale")
pulseScale:SetScaleFrom(1, 1)
pulseScale:SetScaleTo(1.4, 1.4)
pulseScale:SetSmoothing("OUT")
local pulseAlpha = portraitPulseGroup:CreateAnimation("Alpha")
pulseAlpha:SetFromAlpha(0.65)
pulseAlpha:SetToAlpha(0)
portraitPulseGroup:SetScript("OnFinished", function()
    content.portraitPulse:Hide()
    if portraitStage == "pulse" then
        render.StartPortraitStarburst()
        UpdateVisualEffects()
    end
end)

local function StyleAbilityIcon(icon)
    local color = ActiveColor("abilityName")
    local _, classToken = UnitClass("player")
    local classColor = ns.CLASS_COLORS and ns.CLASS_COLORS[classToken] or WHITE_COLOR
    local effectColor = ActiveColor("animatedElements")
    icon.newAbilityGlow:SetVertexColor(effectColor[1], effectColor[2], effectColor[3])
    for _, texture in ipairs(icon.cornerSparkles) do texture:SetVertexColor(effectColor[1], effectColor[2], effectColor[3]) end
    icon.ambientSparkle:SetVertexColor(effectColor[1], effectColor[2], effectColor[3])
    local alpha = 0.9
    if ns.db and ns.db.highlightNewAbilities and icon.isNewAbility ~= nil then
        if icon.isNewAbility then
            color, alpha = classColor, 1
        else
            alpha = 0.55
        end
    end
    icon.border:SetColorTexture(color[1], color[2], color[3], alpha)
    render.StyleSkillBox(icon)
    if render.IsSkillConcealed(icon) then icon.border:SetAlpha(0) end
end

-- Optional finishing effects share the popup clock and reuse their textures.
function render.DecorationSpark(parent, layer)
    local texture = NewSparkTexture(parent, layer)
    local color = ActiveColor("animatedElements")
    texture:SetVertexColor(color[1], color[2], color[3])
    return texture
end

function render.HideDecorationEffects()
    local effects = content.decorationEffects
    if not effects then return end
    if effects.portraitShimmer then effects.portraitShimmer:Hide() end
    for _, pool in ipairs({effects.glints, effects.depth}) do
        for _, texture in ipairs(pool) do texture:Hide() end
    end
    for _, pool in pairs(effects.impacts) do for _, texture in ipairs(pool) do texture:Hide() end end
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do if icon.revealShine then icon.revealShine:Hide() end end
    end
end

function render.TintDecorationImpact(white)
    white = white * ns.GetEffectIntensity()
    local effects = content.decorationEffects
    if not effects then return end
    local color = ActiveColor("animatedElements")
    if effects.white == white and effects.red == color[1] and effects.green == color[2] and effects.blue == color[3] then return end
    effects.white, effects.red, effects.green, effects.blue = white, color[1], color[2], color[3]
    local r, g, b = color[1]+(1-color[1])*white, color[2]+(1-color[2])*white, color[3]+(1-color[3])*white
    local function Tint(texture) texture:SetVertexColor(r, g, b) end
    Tint(content.portraitPulse);Tint(content.portraitStarburst)
    for _, pool in ipairs(render.smallEffectPools) do for _, texture in ipairs(pool) do Tint(texture) end end
    for _, pool in ipairs({effects.glints, effects.depth}) do for _, texture in ipairs(pool) do Tint(texture) end end
    if effects.portraitShimmer then Tint(effects.portraitShimmer.texture) end
    for _, pool in pairs(effects.impacts) do for _, texture in ipairs(pool) do Tint(texture) end end
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do
            Tint(icon.newAbilityGlow);Tint(icon.ambientSparkle)
            for _, texture in ipairs(icon.cornerSparkles) do Tint(texture) end
            if icon.revealShine then Tint(icon.revealShine.texture) end
        end
    end
    local accents = content.milestoneAccents
    if accents then
        for _, pool in ipairs({accents.rings, accents.burst}) do for _, texture in ipairs(pool) do Tint(texture) end end
        for _, trail in ipairs(accents.trails) do for _, texture in ipairs(trail.textures) do Tint(texture) end end
    end
end

render.UpdateDecorationEffects = ns.CreatePopupDecorationUpdater({render = render, content = content, frame = frame,
    Speed = Speed, ActiveColor = ActiveColor, IsPlayerPortrait = IsPlayerPortrait,
    EnsureParticlePool = EnsureParticlePool, RollBackgroundEmber = RollBackgroundEmber,
    PortraitIconSize = PortraitIconSize, PORTRAIT_PULSE_GAP = PORTRAIT_PULSE_GAP, CIRCLE_MASK = CIRCLE_MASK,
    GetState = function() return entranceTimeline, effectAge, portraitStage, starburstStartedAt, fadeFinished end})

function render.CancelClosing()
    local closing = render.closing
    if not closing then return end
    render.closing=nil
    ns.SetClosingClickThrough(false)
    for texture,alpha in pairs(closing.textures) do texture:SetAlpha(alpha) end
    if frame.fadeOutGroup:IsPlaying() then frame.fadeOutGroup:Stop() end
    if entranceTimeline then render.ApplyClosingEntrance(entranceTimeline.finish) end
    render.sectionComplete = nil
    frame:SetScale(ns.GetPopupScale());frame:SetAlpha(1)
    if content.playerModel and ns.db and ns.GetEffectivePortraitMode() == "player3d" then
        if content.playerModel.portraitLoaded then content.playerModel:SetModelAlpha(1) end
        if frame:IsShown() and content.portraitArtwork:IsShown() then content.playerModel:Show() end
        UpdateModelMaskGeometry(ModelPortraitDiameter())
        render.SyncPlayerModelCamera()
    end
end

function render.FadeClosingPortrait(progress)
    local model = content.playerModel
    if not model or not model:IsShown() then return end
    if progress >= 1 then
        model:Hide()
    elseif model.portraitLoaded then
        model:SetModelAlpha(1 - progress)
    end
end

function render.ApplyClosingEntrance(age)
    render.sectionComplete = nil
    UpdateSectionEntrance(age, true)
    render.Alpha(bg, EntranceAlpha(entranceTimeline.background, age, true))
    local alpha = EntranceAlpha(entranceTimeline.portrait, age, true)
    render.Alpha(content.portraitArtwork, alpha)
    for _, fs in ipairs(content.statLinePool) do
        local motion = fs.entranceMotion
        if motion and (fs.statData or fs.plainText) then
            local t = math.max(0, math.min(1, (age - motion.delay) / motion.duration))
            if render.closing then
                t = math.max(0, math.min(1, ((motion.clockOffset and render.closing.startEffectAge or render.closing.startAge) - (motion.clockOffset or 0) - motion.delay) / motion.duration) - render.closing.age / motion.duration)
            end
            local x = ns.db.statSlideDirection == "none" and 0 or motion.startX * (1 - t)^3
            fs.slideFrame:SetPoint("TOP", motion.container, "TOP", x, motion.y)
            SetLineAlpha(fs, t * t)
        end
    end
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do
            local motion = icon.entranceMotion
            if icon:IsShown() and motion and icon.animationContainer then
                local t = motion.skip and 1 or math.max(0, math.min(1, (age - motion.delay) / motion.duration))
                if render.closing and not motion.skip then
                    t = math.max(0, math.min(1, (render.closing.startAge - motion.delay) / motion.duration) - render.closing.age / motion.duration)
                end
                icon:SetPoint("CENTER", icon.animationContainer, "CENTER", icon.animationX,
                    icon.animationY - ABILITY_POP_DISTANCE * (1 - t)^3)
                icon:SetAlpha(t * t)
            end
        end
    end
    if content.levelTimeRecord and content.levelTimeRecord:IsShown() then
        content.levelTimeRecord:SetAlpha(EntranceAlpha(entranceTimeline.levelTime, age, true))
        SetLineAlpha(content.levelTimeText, 0)
    end
end

function render.FadeClosingStatScroll(progress, sliderAlpha, trackAlpha)
    local alpha = (1 - math.min(1, progress))^2
    render.Alpha(content.statSlider, (sliderAlpha or 0) * alpha)
    render.Alpha(content.statScrollTrack, (trackAlpha or 0) * alpha)
end

function render.UpdateClosing(elapsed)
    local closing = render.closing
    if not closing then return end
    closing.age = closing.age + elapsed * closing.multiplier
    local progress = math.min(1, closing.age / (.45 / closing.speed))
    render.FadeLevelTimeline((1 - progress)^2)
    local backgroundDuration = math.max(.001, math.min(closing.startAge, entranceTimeline.background.finish)
        - entranceTimeline.background.start)
    render.FadeClosingPortrait(closing.age / (backgroundDuration * .5))
    for texture, alpha in pairs(closing.textures) do texture:SetAlpha(alpha * (1 - progress)^2) end
    render.FadeClosingStatScroll(closing.age / (.15 / closing.speed),
        closing.textures[content.statSlider], closing.textures[content.statScrollTrack])
    render.ApplyClosingEntrance(closing.startAge)
    if closing.age >= closing.duration then frame:Hide() end
end

function render.BeginClosing(multiplier)
    if not entranceTimeline or render.closing then return end
    ns.SetClosingClickThrough(true)
    if bg.entranceGroup then bg.entranceGroup:Stop() end
    ns.StopAnimationSounds()
    ns.PlayAnimationSound("fadeOut")
    local closing = { age = 0, startEffectAge = effectAge, startAge = math.min(effectAge, entranceTimeline.finish),
        speed = Speed(), multiplier = multiplier or UI_METRICS.automaticCloseSpeed, duration = UI_METRICS.modernCloseSeconds / Speed(), textures = {} }
    for _, fs in ipairs(content.statLinePool) do StopLineAnimation(fs) end
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do StopIconAnimation(icon) end
    end
    local function Capture(texture) if texture:IsShown() then closing.textures[texture]=texture:GetAlpha() end end
    Capture(content.statSlider)
    Capture(content.statScrollTrack)
    for _, viewport in ipairs({content.abilityViewport, content.petAbilityViewport}) do
        Capture(viewport.slider)
        Capture(viewport.scrollTrack)
    end
    for _, pool in ipairs(render.smallEffectPools) do
        for _, texture in ipairs(pool) do Capture(texture) end
    end
    for _, texture in ipairs(content.weatherParticles) do Capture(texture) end
    for _, texture in ipairs(content.weatherParticles.distant) do Capture(texture) end
    if content.weatherParticles.haze then Capture(content.weatherParticles.haze) end
    if content.weatherParticles.tile then Capture(content.weatherParticles.tile) end
    if content.weatherParticles.lightning then Capture(content.weatherParticles.lightning) end
    Capture(content.portraitStarburst)
    for _,pool in ipairs(render.abilityPools) do for _,icon in ipairs(pool) do
        Capture(icon.newAbilityGlow);Capture(icon.ambientSparkle)
        for _,texture in ipairs(icon.cornerSparkles) do Capture(texture) end
        if icon.revealShine then Capture(icon.revealShine) end
    end end
    local effects=content.decorationEffects
    if effects then
        if effects.portraitShimmer then Capture(effects.portraitShimmer) end
        for _,pool in ipairs({effects.glints,effects.depth}) do for _,texture in ipairs(pool) do Capture(texture) end end
        for _,pool in pairs(effects.impacts) do for _,texture in ipairs(pool) do Capture(texture) end end
    end
    local maxEffects = content.maxLevelEffects
    if maxEffects then
        for _, pool in ipairs(maxEffects.pools) do for _, texture in ipairs(pool) do Capture(texture) end end
    end
    local accents=content.milestoneAccents
    if accents then
        for _,pool in ipairs({accents.rings,accents.burst}) do for _,texture in ipairs(pool) do Capture(texture) end end
        if accents.surge then for _, texture in ipairs(accents.surge) do Capture(texture) end end
        for _,trail in ipairs(accents.trails) do for _,texture in ipairs(trail.textures) do Capture(texture) end end
    end
    portraitPulseGroup:Stop();content.portraitPulse:Hide()
    render.closing=closing
    render.ApplyClosingEntrance(closing.startAge)
    effectDriver:SetScript("OnUpdate",function(_,elapsed)
        local perf = ns.PerfStart("closing_frame")
        render.UpdateClosing(elapsed)
        ns.PerfEnd(perf)
    end)
end

local function ResetPreviewState(active)
    render.pinned = nil
    previewState.active = active == true
    previewState.timeoutPaused = false
    previewState.remainingTime = nil
    previewState.deadline = nil
    render.UpdatePinButton(false)
end

function render.StylePaceRecord()
    local record = content.levelTimeRecord
    if not record or not record:IsShown() then return end
    local path, size, flags = content.levelTimeText:GetFont()
    size = content.levelTimeBaseFontSize + (IsHorizontalLayout() and 2 or 1)
    for _, key in ipairs({"label", "prefix", "oldTime", "newTime"}) do
        ApplyToTextLayers(record[key], "SetFont", path, ns.GetThemeFontSize(record[key].gluThemeFontRole, size + (key == "label" and 3 / ns.GetTextScale("timeTextScale") or 0)) * ns.GetTextScale("timeTextScale"), key == "label" and "THICKOUTLINE" or flags or "")
    end
end

function render.AlignPaceRecord(eased)
    local record = content.levelTimeRecord
    if not record or not record:IsShown() then return end
    record.transition = eased
    local valueWidth = record.oldWidth + (record.newWidth - record.oldWidth) * eased
    local x, y = 0, 0
    if record.hasCompanion then
        local mainWidth = record.prefixWidth + 4 + valueWidth
        local companionWidth = record.companionWidth
        local companionValue
        if record.intervalComparison then
            companionValue = record.companionOldWidth + (record.companionNewWidth - record.companionOldWidth) * eased
            companionWidth = record.companionPrefixWidth + 4 + companionValue
        end
        local companionX, companionY = 0, 0
        if IsHorizontalLayout() then
            x = (companionWidth + 16) / 2 * (record.totalRun and 1 or -1)
            companionX = (mainWidth + 16) / 2 * (record.totalRun and -1 or 1)
        elseif record.totalRun then
            companionY = record.footerLineHeight
        else
            y = record.footerLineHeight
        end
        record.companion:ClearAllPoints()
        record.companion:SetPoint("BOTTOM", record, "BOTTOM", companionX, companionY)
        if record.intervalComparison then
            for _, key in ipairs({"companionPrefix", "companionOldTime", "companionNewTime"}) do record[key]:ClearAllPoints() end
            record.companionPrefix:SetPoint("BOTTOM", record, "BOTTOM", companionX - (companionValue + 4) / 2, companionY)
            local valueX = companionX + (record.companionPrefixWidth + 4) / 2
            record.companionOldTime:SetPoint("BOTTOM", record, "BOTTOM", valueX, companionY)
            record.companionNewTime:SetPoint("BOTTOM", record, "BOTTOM", valueX - 32 * (1 - eased), companionY)
        end
    end
    record.prefix:ClearAllPoints()
    record.prefix:SetPoint("BOTTOM", record, "BOTTOM", x - (valueWidth + 4) / 2, y)
    record.oldTime:ClearAllPoints()
    record.oldTime:SetPoint("BOTTOM", record, "BOTTOM", x + record.valueX, y)
    record.newTime:ClearAllPoints()
    record.newTime:SetPoint("BOTTOM", record, "BOTTOM", x + record.valueX - 32 * (1 - eased), y)
end

function render.RevealPaceRecordLabel()
    local record = content.levelTimeRecord
    if not record or not record:IsShown() then return end
    local progress = record.labelReveal or 0
    local eased = progress * progress * (3 - 2 * progress)
    record.label:ClearAllPoints()
    record.label:SetPoint("BOTTOM", record.labelClip, "BOTTOM", 0, -record.labelClip:GetHeight() * (1 - eased))
end

function render.PositionPaceRecord()
    render.StylePaceRecord()
    local record = content.levelTimeRecord
    if not record or not record:IsShown() then return end
    local widths = {}
    -- Clear old constraints before measuring: the client may report a clipped
    -- width after a font/layout change. Padding includes the heavy outline.
    for _, key in ipairs({"label", "prefix", "oldTime", "newTime"}) do
        local text = record[key]
        ApplyToTextLayers(text, "SetWordWrap", false)
        ApplyToTextLayers(text, "SetJustifyH", "CENTER")
        ApplyToTextLayers(text, "SetWidth", 0)
        ApplyToTextLayers(text, "SetHeight", 0)
        widths[key] = text:GetStringWidth()
    end
    if record.hasCompanion then
        local path, size, flags = content.levelTimeText:GetFont()
        ApplyToTextLayers(record.companion, "SetFont", path, size, flags or "")
        ApplyToTextLayers(record.companion, "SetWidth", 0)
        ApplyToTextLayers(record.companion, "SetHeight", 0)
        record.companionWidth = record.companion:GetStringWidth()
        if record.intervalComparison then
            for _, key in ipairs({"companionPrefix", "companionOldTime", "companionNewTime"}) do
                ApplyToTextLayers(record[key], "SetFont", path, size, flags or "")
                ApplyToTextLayers(record[key], "SetWidth", 0)
                ApplyToTextLayers(record[key], "SetHeight", 0)
            end
            record.companionWidth = record.companionPrefix:GetStringWidth() + 4
                + math.max(record.companionOldTime:GetStringWidth(), record.companionNewTime:GetStringWidth())
        end
        if IsHorizontalLayout() then
            local needed = widths.prefix + 4 + math.max(widths.oldTime, widths.newTime) + 16 + record.companionWidth
            local fit = math.min(1, TEXT_WIDTH / math.max(1, needed + 8))
            if fit < 1 then
                local keys = {"prefix", "oldTime", "newTime", "companion"}
                if record.intervalComparison then
                    keys[#keys+1], keys[#keys+2], keys[#keys+3] = "companionPrefix", "companionOldTime", "companionNewTime"
                end
                for _, key in ipairs(keys) do
                    local text = record[key]
                    local font, height, outline = text:GetFont()
                    ApplyToTextLayers(text, "SetFont", font, height * fit, outline or "")
                    if key == "companion" then record.companionWidth = text:GetStringWidth()
                    elseif key == "prefix" or key == "oldTime" or key == "newTime" then widths[key] = text:GetStringWidth() end
                end
            end
        end
        if record.intervalComparison then
            record.companionPrefixWidth = record.companionPrefix:GetStringWidth()
            record.companionOldWidth = record.companionOldTime:GetStringWidth()
            record.companionNewWidth = record.companionNewTime:GetStringWidth()
            record.companionWidth = record.companionPrefixWidth + 4 + math.max(record.companionOldWidth, record.companionNewWidth)
        end
        record.footerLineHeight = math.max(size + 4, (content.levelTimeNaturalHeight or 18) / (IsHorizontalLayout() and 1 or 2))
        ApplyToTextLayers(record.companion, "SetWidth", record.companionWidth + 8)
        ApplyToTextLayers(record.companion, "SetHeight", record.footerLineHeight)
        ApplyToTextLayers(record.companion, "SetJustifyH", "CENTER")
        ApplyToTextLayers(record.companion, "SetJustifyV", "BOTTOM")
        if record.intervalComparison then
            for _, key in ipairs({"companionPrefix", "companionOldTime", "companionNewTime"}) do
                ApplyToTextLayers(record[key], "SetWidth", record[key]:GetStringWidth() + 8)
                ApplyToTextLayers(record[key], "SetHeight", record.footerLineHeight)
                ApplyToTextLayers(record[key], "SetJustifyH", "CENTER")
                ApplyToTextLayers(record[key], "SetJustifyV", "BOTTOM")
            end
        end
    end
    record.prefixWidth = widths.prefix
    record.oldWidth, record.newWidth = widths.oldTime, widths.newTime
    record.valueX = (widths.prefix + 4) / 2
    for _, key in ipairs({"label", "prefix", "oldTime", "newTime"}) do
        local text = record[key]
        ApplyToTextLayers(text, "SetWidth", widths[key] + (key == "label" and 12 or 8))
        ApplyToTextLayers(text, "SetHeight", record.hasCompanion and key ~= "label" and record.footerLineHeight
            or math.max(select(2,text:GetFont()) + 10, content.levelTimeNaturalHeight or 18))
        if key ~= "label" then ApplyToTextLayers(text, "SetJustifyV", record.hasCompanion and "BOTTOM" or "MIDDLE") end
    end
    render.AlignPaceRecord(record.transition or 0)
    record.labelClip:SetSize(record.label:GetWidth(), record.label:GetHeight() + 2)
    record.labelClip:ClearAllPoints()
    record.labelClip:SetPoint("BOTTOM", record, "BOTTOM", 0,
        (content.levelTimeNaturalHeight or 18) - (IsHorizontalLayout() and 4 or 0))
    render.RevealPaceRecordLabel()
end

function render.SetPaceRecordClaim(record, index)
    if record.claimIndex == index then return false end
    record.claimIndex = index
    local claim = record.claims[index]
    record.labelGuild = claim.guild == true
    local label = ns.L(claim.guild and "New Guild Record!" or "New Best Time!")
    if claim.from then label = label .. " (" .. claim.from .. "–" .. ns.GetLevelCap() .. ")" end
    ApplyToTextLayers(record.label, "SetText", label)
    ApplyToTextLayers(record.label, "SetTextColor", claim.guild and 1 or .25,
        claim.guild and .82 or 1, claim.guild and .30 or .25)
    return true
end

function render.PreparePaceRecord(seconds, previous, guild, totalRun)
    local record = content.levelTimeRecord
    if not record then
        record = CreateFrame("Frame", nil, content)
        record:SetAllPoints(content.levelTimeText)
        record.labelClip = CreateFrame("Frame", nil, record)
        record.labelClip:SetClipsChildren(true)
        record.labelClip:EnableMouse(false)
        for _, key in ipairs({"label", "prefix", "oldTime", "newTime"}) do
            local text = NewText(key == "label" and record.labelClip or record, "GameFontHighlightSmall", 1.5)
            text.gluThemeFontRole = ({label="recordLabel",prefix="recordPrefix",oldTime="recordOld",newTime="recordNew"})[key]
            text.glowAlpha = 0.08
            ApplyToTextLayers(text, "SetWordWrap", false)
            RegisterGlowFont(text)
            record[key] = text
        end
        record.companion = NewText(record, "GameFontHighlightSmall", 1.5)
        record.companion.glowAlpha = .08
        ApplyToTextLayers(record.companion, "SetWordWrap", false)
        RegisterGlowFont(record.companion)
        for _, key in ipairs({"companionPrefix", "companionOldTime", "companionNewTime"}) do
            record[key] = NewText(record, "GameFontHighlightSmall", 1.5)
            record[key].glowAlpha = .08
            ApplyToTextLayers(record[key], "SetWordWrap", false)
            RegisterGlowFont(record[key])
        end
        content.levelTimeRecord = record
    end
    record.transition = 0
    record.labelReveal = 0
    record.totalRun = totalRun == true
    record.startAge = content.recordStartAge
    record.claimIndex, record.claims = nil, {}
    local function AddClaims(comparison, from)
        if not comparison then return end
        if comparison.personal then record.claims[#record.claims + 1] = { guild = false, from = from } end
        if comparison.guild then record.claims[#record.claims + 1] = { guild = true, from = from } end
    end
    if content.isMaxLevel then
        AddClaims(content.totalRecordComparison, 1)
        AddClaims(content.finalRecordComparison, ns.GetLevelCap() - 1)
    end
    if #record.claims == 0 then record.claims[1] = { guild = guild == true, from = totalRun and 1 or nil } end
    render.SetPaceRecordClaim(record, 1)
    ---@type GLUTimeRecordComparison|nil
    record.intervalComparison = totalRun and content.finalRecordComparison or nil
    for _, key in ipairs({"companionPrefix", "companionOldTime", "companionNewTime"}) do
        ApplyToTextLayers(record[key], "SetShown", record.intervalComparison ~= nil)
    end
    if record.intervalComparison then
        ApplyToTextLayers(record.companionPrefix, "SetText", ns.L("Time to Level: %s", ""):match("^(.-)%s*$"))
        ApplyToTextLayers(record.companionOldTime, "SetText", record.intervalComparison.previous
            and ns.FormatLevelClock(record.intervalComparison.previous) or "-")
        ApplyToTextLayers(record.companionNewTime, "SetText", ns.FormatLevelClock(record.intervalComparison.seconds))
        for _, key in ipairs({"companionPrefix", "companionNewTime"}) do
            ApplyToTextLayers(record[key], "SetTextColor", .25, 1, .25)
        end
    end
    record.hasCompanion = content.maxLevelPlayedTime ~= nil and content.currentLevelPlayedTime ~= nil
    ApplyToTextLayers(record.companion, "SetShown", record.hasCompanion and not record.intervalComparison)
    if record.hasCompanion then
        local companion = totalRun and ns.L("Time to Level: %s", ns.FormatLevelClock(content.currentLevelPlayedTime))
            or ns.L("Total played: %s", ns.FormatLevelClock(content.maxLevelPlayedTime))
        ApplyToTextLayers(record.companion, "SetText", companion)
        ApplyToTextLayers(record.companion, "SetTextColor", .25, 1, .25)
    end
    record:Show()
    ApplyToTextLayers(record.prefix, "SetText", ns.L(totalRun and "Total played: %s" or "Time to Level: %s", ""):match("^(.-)%s*$"))
    ApplyToTextLayers(record.oldTime, "SetText", previous and ns.FormatLevelClock(previous) or "-")
    ApplyToTextLayers(record.newTime, "SetText", ns.FormatLevelClock(seconds))
    local path, size, flags = content.levelTimeText:GetFont()
    size = content.levelTimeBaseFontSize + (IsHorizontalLayout() and 2 or 1)
    for _, key in ipairs({"label", "prefix", "oldTime", "newTime"}) do
        ApplyToTextLayers(record[key], "SetFont", path, ns.GetThemeFontSize(record[key].gluThemeFontRole, size + (key == "label" and 3 / ns.GetTextScale("timeTextScale") or 0)) * ns.GetTextScale("timeTextScale"), key == "label" and "THICKOUTLINE" or flags or "")
        if key == "label" then
            ApplyToTextLayers(record[key], "SetTextColor", record.labelGuild and 1 or .25,
                record.labelGuild and .82 or 1, record.labelGuild and .30 or .25)
        elseif guild then ApplyToTextLayers(record[key], "SetTextColor", .60, .85, 1)
        else ApplyToTextLayers(record[key], "SetTextColor", .25, 1, .25) end
    end
    render.PositionPaceRecord()
end

function render.UpdatePaceTransition(age, moving)
    local record = content.levelTimeRecord
    if not record or not record:IsShown() then return false end
    local stage = entranceTimeline and entranceTimeline.levelTime
    SetLineAlpha(content.levelTimeText, 0)
    record:SetAlpha(EntranceAlpha(stage, age, moving))
    local elapsed = (age - math.max(stage and stage.finish or 0, record.startAge or 0)) * Speed()
    local red = moving and math.max(0, math.min(1, elapsed / .18)) or 1
    local t = moving and math.max(0, math.min(1, (elapsed - .18) / .38)) or 1
    local eased = t * t * (3 - 2 * t)
    local expansion = moving and math.max(0, math.min(1, (elapsed - .56) / .22)) or 1
    local reveal = expansion
    expansion = expansion * expansion * (3 - 2 * expansion)
    local extra = (select(2,record.label:GetFont()) + 10 - (IsHorizontalLayout() and 4 or 0)) * expansion
    if math.abs((content.paceRowExtra or 0) - extra) > .01 then
        content.paceRowExtra = extra
        if render.ResizeTimeRow then render.ResizeTimeRow() end
    end
    local label = expansion
    record.labelReveal = reveal
    SetLineAlpha(record.prefix, 1)
    if record.hasCompanion and not record.intervalComparison then SetLineAlpha(record.companion, 1) end
    if record.intervalComparison then
        SetLineAlpha(record.companionPrefix, 1)
        SetLineAlpha(record.companionOldTime, 1 - eased)
        SetLineAlpha(record.companionNewTime, eased)
        ApplyToTextLayers(record.companionOldTime, "SetTextColor", .25 + .75 * red, 1 - .75 * red, .25)
    end
    SetLineAlpha(record.oldTime, 1 - eased)
    SetLineAlpha(record.newTime, eased)
    ApplyToTextLayers(record.oldTime, "SetTextColor", .25 + .75 * red, 1 - .75 * red, .25)
    if #record.claims > 1 then
        local cycleAge = math.max(0, elapsed - .78)
        local phase = cycleAge % UI_METRICS.recordLabelCycle
        local index = math.floor(cycleAge / UI_METRICS.recordLabelCycle) % #record.claims + 1
        local fade = math.min(1, (UI_METRICS.recordLabelCycle - phase) / UI_METRICS.recordLabelFade)
        if cycleAge >= UI_METRICS.recordLabelCycle then
            fade = math.min(fade, phase / UI_METRICS.recordLabelFade)
        end
        label = label * fade * fade * (3 - 2 * fade)
        if render.SetPaceRecordClaim(record, index) then render.PositionPaceRecord() end
    end
    SetLineAlpha(record.label, label)
    render.RevealPaceRecordLabel()
    render.AlignPaceRecord(eased)
    return (moving and label < 1) or #record.claims > 1
end

function render.UpdateLevelTime()
    content.paceRowExtra, render.timeRowOrigin = 0, nil
    local seconds, previous = tonumber(content.currentLevelPlayedTime), tonumber(content.previousFastestLevelTime)
    local guild = not content.levelRangeStart and content.guildRecordComparison
    local finalComparison = content.isMaxLevel and content.finalRecordComparison
    if not seconds and finalComparison then
        seconds = finalComparison.seconds
        content.currentLevelPlayedTime = seconds
    end
    if content.levelTimeRecord then content.levelTimeRecord:Hide() end
    SetLineAlpha(content.levelTimeText, EntranceAlpha(entranceTimeline and entranceTimeline.levelTime,
        effectAge, true))
    local maxLevel = content.isMaxLevel
    local totalComparison = maxLevel and content.totalRecordComparison
    content.maxLevelPlayedTime = maxLevel and (content.replayRecord and content.replayRecord.timeToCap
        or not content.replayRecord and ns.GetTimeToMaxLevel()) or nil
    if totalComparison then content.maxLevelPlayedTime = totalComparison.seconds end
    if maxLevel and previewState.active and not content.replayRecord and not content.maxLevelPlayedTime then
        content.maxLevelPlayedTime = 3 * 86400 + 4 * 3600 + 15 * 60
    end
    local compare = not maxLevel and (ns.db.showLevelTime or content.pacePreview) and (not previewState.active or content.pacePreview)
        and seconds and previous and seconds >= 1 and previous >= 1
    local faster = compare and seconds < previous
    local visible = (seconds or content.maxLevelPlayedTime) and (ns.db.showLevelTime or content.pacePreview)
    if visible then
        local text = seconds and (content.levelRangeStart
            and ns.L("Time for %d levels: %s", content.currentReachedLevel - content.levelRangeStart, ns.FormatLevelClock(seconds))
            or ns.L("Time to Level: %s", ns.FormatLevelClock(seconds))) or ""
        if content.maxLevelPlayedTime then
            local total = ns.L("Total played: %s", ns.FormatLevelClock(content.maxLevelPlayedTime))
            text = text ~= "" and (text .. (IsHorizontalLayout() and "   •   " or "\n") .. total) or total
        end
        ApplyToTextLayers(content.levelTimeText, "SetText", text)
        render.MeasureLevelTime()
        if totalComparison then
            render.PreparePaceRecord(totalComparison.seconds, totalComparison.previous, totalComparison.guild, true)
        elseif finalComparison then
            render.PreparePaceRecord(finalComparison.seconds, finalComparison.previous, finalComparison.guild)
        elseif guild and seconds then render.PreparePaceRecord(seconds, guild.previous, true)
        elseif faster then render.PreparePaceRecord(seconds, previous) end
    else
        ApplyToTextLayers(content.levelTimeText, "SetText", "")
    end
    ApplyToTextLayers(content.levelTimeText, "SetShown", visible and true or false)
end

function ns.RefreshLevelPaceDisplay()
    if not frame:IsShown() then return end
    render.UpdateLevelTime()
    ns.RefreshPopupLayout()
    UpdateVisualEffects()
end

function ns.RefreshGuildRecordCelebration()
    if not frame:IsShown() or content.guildRecordFixed or not content.currentReachedLevel then return end
    local comparison = ns.GetGuildLevelCelebration and ns.GetGuildLevelCelebration(content.currentReachedLevel, content.currentLevelPlayedTime)
    local total = content.isMaxLevel and ns.GetMaxLevelRecordComparison(content.currentReachedLevel) or nil
    local final = content.isMaxLevel and ns.GetFinalLevelRecordComparison(content.currentReachedLevel) or nil
    local current = content.totalRecordComparison
    local totalChanged = (total ~= nil) ~= (current ~= nil)
        or total and current and (total.guild ~= current.guild or total.personal ~= current.personal
            or total.previous ~= current.previous or total.seconds ~= current.seconds)
    current = content.finalRecordComparison
    local finalChanged = (final ~= nil) ~= (current ~= nil)
        or final and current and (final.guild ~= current.guild or final.personal ~= current.personal
            or final.previous ~= current.previous or final.seconds ~= current.seconds)
    if not totalChanged and not finalChanged and (comparison ~= nil) == (content.guildRecordComparison ~= nil) then return end
    content.guildRecordComparison = comparison
    content.totalRecordComparison = total
    content.finalRecordComparison = final
    ns.RefreshLevelPaceDisplay()
    render.QueueLevelUpScreenshot(.15)
end

function ns.ClearLevelPaceComparison()
    content.previousFastestLevelTime = nil
    content.guildRecordComparison = nil
    content.totalRecordComparison = nil
    content.finalRecordComparison = nil
    ns.RefreshLevelPaceDisplay()
end

function ns.RefreshMaxLevelCelebration()
    if ns.db.maxLevelCelebration then ns.RequestLevelPlayedTime() end
    ns.RefreshLevelPaceDisplay()
    ns.RefreshVisualEffects()
end

local function RunVisualEffects(_, elapsed)
    local perf = ns.PerfStart("visual_effects_frame", effectAge)
    -- Visible motion updates every frame; idle bursts skip their pool scans.
    effectAge = effectAge + elapsed
    if render.AdvanceStatPages then render.AdvanceStatPages(elapsed) end
    UpdateVisualEffects()
    ns.PerfEnd(perf)
end

function render.ResetMaxBackgroundTint()
    if not render.maxBackgroundTinted then return end
    render.maxBackgroundTinted, render.maxBackgroundFlash = nil, nil
    ns.ApplyBackgroundAppearance()
end


function render.UpdateMaxBackgroundTint(force)
    local db = ns.db or {}
    local maxLevel = content.isMaxLevel and db.maxLevelCelebration ~= false
    local milestone = not content.isMaxLevel and content.isMilestone and db.milestoneAnimations ~= false
    if ns.GetEffectiveBackgroundMode() ~= "MODERN" or not (maxLevel or milestone)
        or not ns.DecorativeAnimationsEnabled() or not frame:IsShown() then
        render.ResetMaxBackgroundTint()
        return false
    end
    -- The finishing spark fires after the starburst starts growing.
    local flashStart = render.ringSurgeStartedAt and math.max(render.ringSurgeStartedAt, render.PortraitGlintFinish())
    local flashAge = flashStart and (effectAge - flashStart) * Speed() or -1
    if flashAge < 0 then
        render.ResetMaxBackgroundTint()
        return false
    end
    local duration = maxLevel and .60 or .45
    if flashAge >= duration then
        if render.maxBackgroundTinted and (force or render.maxBackgroundFlash ~= 0) then
            bg.HideModernBackgroundFlash()
            local hue = db.backgroundColor or BLACK_COLOR
            bg.modern:SetVertexColor(hue[1], hue[2], hue[3], bg.appliedOpacity or db.bgOpacity or .8)
            render.maxBackgroundFlash = 0
        end
        return false
    end
    local t = flashAge / duration
    local strength = 1 - t * t * (3 - 2 * t)
    if force or render.maxBackgroundFlash ~= strength then
        local _, class = UnitClass("player")
        bg.ShowModernBackgroundFlash(ns.CLASS_COLORS[class] or WHITE_COLOR, db.backgroundColor or BLACK_COLOR,
            strength * ns.GetEffectIntensity(), bg.appliedOpacity or db.bgOpacity or .8, .6, not IsHorizontalLayout())
        render.maxBackgroundTinted, render.maxBackgroundFlash = true, strength
    end
    return true
end

ns.RefreshMaxBackgroundTint = render.UpdateMaxBackgroundTint

function render.SetVisualEffectsRunning(active)
    local callback = active and RunVisualEffects or nil
    if effectDriver:GetScript("OnUpdate") ~= callback then
        effectDriver:SetScript("OnUpdate", callback)
    end
end

function ns.WakeAbilityEffects()
    if frame:IsShown() and not render.closing and not frame.closingInputSuppressed then
        render.SetVisualEffectsRunning(true)
    end
end

UpdateVisualEffects = function()
    if render.closing or frame.closingInputSuppressed then return end
    local db = ns.db or {}
    local moving = true
    local speed = Speed()
    local sectionPerf = ns.PerfStart("section_entrance_frame", effectAge)
    local active = UpdateSectionEntrance(effectAge, moving)
    if entranceTimeline and ns.db.showLevelTimeline then
        local barFinish = entranceTimeline.background.finish
        if ns.GetEffectiveBackgroundMode() == "MODERN" then
            barFinish = entranceTimeline.background.start + UI_METRICS.dividerRevealSeconds / speed
        end
        if render.UpdateLevelTimeline(effectAge, barFinish, .30 / speed, entranceTimeline.finish) then active = true end
    end
    ns.PerfEnd(sectionPerf)
    if render.statPages then active = true end
    if render.UpdatePaceTransition(effectAge, moving) then active = true end
    if render.reducedFade then
        local t = math.max(0, math.min(1, effectAge / render.reducedFade))
        render.Alpha(frame, 1 - (1 - t) ^ 2)
        if t < 1 then active = true else render.reducedFade = nil end
    end
    local decorative = ns.DecorativeAnimationsEnabled()
    local portraitPerf = ns.PerfStart("portrait_effects_frame", effectAge)
    local portraitEnabled = decorative and not db.reducedMotion and db.portraitAnimation and ns.GetEffectivePortraitMode() ~= "none" and frame:IsShown()
    -- Keep the portrait hidden until setup and its entrance delay are complete.
    local portraitEntrance = entranceTimeline and entranceTimeline.portrait
    local ringAlpha = EntranceAlpha(portraitEntrance, effectAge, moving)
    if decorative and moving and portraitEntrance and db.portraitAnimation and IsPlayerPortrait() then
        local t = math.max(0, math.min(1, (effectAge - portraitEntrance.start) / (portraitEntrance.finish - portraitEntrance.start)))
        ringAlpha = t * t * (3 - 2 * t)
    end
    if moving and ringAlpha < 1 and ns.GetEffectivePortraitMode() ~= "none" then active = true end
    local ringSettle = 1
    if decorative and moving and portraitEntrance and db.portraitRingSettle and ns.GetEffectivePortraitMode() ~= "none" then
        local t = math.max(0, math.min(1, (effectAge - portraitEntrance.start) / (portraitEntrance.finish - portraitEntrance.start)))
        -- Keep the enlarged portrait through the dim part of its fade.
        local settle = math.max(0, math.min(1, (t - 0.35) / 0.65))
        ringSettle = 1 + 0.10 * (1 - settle * settle * (3 - 2 * settle))
    end
    local ringSize = math.max(1, PortraitRingSize())
    render.Size(content.classRing, ringSize * ringSettle, ringSize * ringSettle)
    render.Size(content.classIcon, PortraitArtworkSize() * ringSettle, PortraitArtworkSize() * ringSettle)
    if content.playerModel and ns.db and ns.GetEffectivePortraitMode() == "player3d" then
        -- Keep the 3D framebuffer and depth mask at their layout size while the ring animates.
        local diameter = ModelPortraitDiameter()
        render.Size(content.playerModel, diameter * ModelViewportRatio(), diameter * ModelViewportRatio())
        render.Size(content.modelBacking, diameter, diameter)
        UpdateModelMaskGeometry(diameter)
        render.SyncPlayerModelCamera()
    end
    render.Size(content.classRingGraphic, ringSize * PortraitRingScale() * ringSettle, ringSize * PortraitRingScale() * ringSettle)
    local ringOffsetX, ringOffsetY = PortraitRingOffset()
    local pointX, pointY = ringOffsetX * ringSettle, ringOffsetY * ringSettle
    if render.pointX ~= pointX or render.pointY ~= pointY then
        content.classRingGraphic:SetPoint("CENTER", content.portraitAnchor, "CENTER", pointX, pointY)
        render.pointX, render.pointY = pointX, pointY
    end
    local portraitVisible = not portraitPreparing and ns.GetEffectivePortraitMode() ~= "none" and ringAlpha > 0
    render.Alpha(content.portraitArtwork, ringAlpha)
    render.Shown(content.portraitArtwork, portraitVisible)
    if content.playerModel and ns.GetEffectivePortraitMode() == "player3d" then
        render.Shown(content.playerModel, portraitVisible)
    end
    if portraitEnabled and moving and portraitStage == "waiting"
        and portraitEntrance and effectAge >= portraitEntrance.finish + PORTRAIT_PULSE_GAP then
        portraitStage = "pulse"
        content.portraitPulse:Show()
        portraitPulseGroup:Play()
        if not render.portraitImpactPlayed then
            render.portraitImpactPlayed = true
            ns.PlayAnimationSound("portraitImpact")
        end
    end
    if portraitEnabled and moving and portraitStage ~= "starburst" then active = true end
    if portraitEnabled and portraitStage == "glint" and effectAge >= render.PortraitStarburstTime() then
        render.StartPortraitStarburst()
    end
    local starburst = portraitEnabled and IsPlayerPortrait()
    local starTime = effectAge - starburstStartedAt
    local growDuration = STAR_GROW_DURATION / speed
    local settleDuration = STAR_SETTLE_DURATION / speed
    local starVisible = starburst and (not moving or portraitStage == "starburst")
    if starVisible and moving and render.starburstOpacity > 0 and not render.ringSurgeStartedAt then
        render.ringSurgeStartedAt = effectAge
    end
    if starVisible and moving and render.starburstOpacity > 0 and not render.starburstSoundPlayed then
        render.starburstSoundPlayed = true
        ns.PlayAnimationSound("starburst")
    end
    if render.UpdateMaxBackgroundTint() then active = true end
    render.Shown(content.portraitStarburst, starVisible == true)
    if starburst then
        local grow = moving and (starVisible and math.max(0, math.min(1, starTime / growDuration)) or 0) or 1
        local scale = 0.18 + 0.82 * (1 - (1 - grow) ^ 3)
        local size = PortraitIconSize() * 2.2 * scale * render.milestoneStarburstScale
        render.Size(content.portraitStarburst, size, size)
        local age = starVisible and math.max(0, starTime) or 0
        local opacity = render.starburstOpacity
        local alpha = moving and opacity * (0.95 + 0.05 * math.cos(age * 2 * math.pi / 7)) or opacity
        local settle = (starTime - growDuration) / settleDuration
        if moving and starVisible and settle >= 0 and settle < 1 then
            -- Keep two short brightness dips as the starburst settles.
            alpha = alpha * (0.45 + 0.55 * math.cos(settle * 2 * math.pi) ^ 2)
        end
        content.portraitStarburst:SetRotation(moving and (age * math.pi / 60) % (2 * math.pi) or 0)
        content.portraitStarburst:SetAlpha(alpha)
        active = moving
    end
    ns.PerfEnd(portraitPerf)
    local glowPerf = ns.PerfStart("ability_glow_frame", effectAge)
    -- Stat waves follow the last count; abilities keep their own entrance clock.
    local statCountFinish = entranceTimeline and entranceTimeline.statCountFinish or fadeFinished
    local shimmerAge = effectAge - statCountFinish - 1.50
    local cycleTime = shimmerAge >= 0 and (shimmerAge % (entranceTimeline.statFlashPeriod or SHIMMER_INTERVAL)) or -1
    if not moving or not render.glowWake or effectAge >= render.glowWake then
        render.glowWake, render.glowActive = math.huge, false
        for _, pool in ipairs(render.abilityPools) do
            for _, icon in ipairs(pool) do
                local phase = AbilityShimmerTime(icon) / 0.60
                local shimmer = decorative and icon:IsShown() and icon.effectVisible ~= false and db.highlightNewAbilities and icon.isNewAbility == true and not render.IsSkillConcealed(icon) and moving
                render.Shown(icon.newAbilityGlow, shimmer and phase >= 0 and phase < 1 or false)
                if shimmer and phase >= 0 and phase < 1 then
                    icon.newAbilityGlow:SetAlpha(math.sin(math.pi * phase) ^ 0.5 * ns.GetEffectIntensity())
                end
                if shimmer then
                    render.glowActive = true
                    render.glowWake = math.min(render.glowWake, render.NextAbilityWake(icon, 0.60))
                end
            end
        end
    end
    if render.glowActive then active = true end
    ns.PerfEnd(glowPerf)
    local statPerf = ns.PerfStart("stat_highlights_frame", effectAge)
    local statsCounting = db.emphasizeStatGains and not db.reducedMotion and next(activeLineAnims) ~= nil
    if statsCounting and frame:IsShown() then active = true end
    local statEnabled = decorative and db.emphasizeStatGains and moving and frame:IsShown()
    local completionPending = effectAge < statCountFinish + 0.40
    local statIdle = not statEnabled or (not completionPending and (cycleTime < 0 or cycleTime >= (entranceTimeline.statFlashDuration or 0)))
    -- Clear once after the overlapping wave; skip quiet frames until its repeat.
    if not statIdle or not render.statIdle or render.statEnabled ~= statEnabled then
        render.statActive = UpdateStatHighlights(statsCounting and -1 or cycleTime, statEnabled, effectAge)
    end
    render.statIdle, render.statEnabled = statIdle, statEnabled
    if statEnabled and render.statActive then active = true end
    ns.PerfEnd(statPerf)
    local particlePerf = ns.PerfStart("ambient_particles_frame", effectAge)
    if UpdateSmallEffects(cycleTime, moving and decorative) then active = true end
    ns.PerfEnd(particlePerf)
    local weatherEnabled = moving and decorative and frame:IsShown()
        and (content.weatherTest or db.weatherMotes and ns.HasWeatherAPI())
    local weatherPerf = weatherEnabled and ns.PerfStart("weather_motes_frame", effectAge)
    if render.UpdateWeatherMotes(effectAge - fadeFinished, weatherEnabled) then active = true end
    ns.PerfEnd(weatherPerf)
    local milestonePerf = ns.PerfStart("milestone_accents_frame", effectAge)
    if render.UpdateMilestoneAccents() then active = true end
    ns.PerfEnd(milestonePerf)
    if render.UpdateDecorationEffects() then active = true end
    local maxPerf = content.isMaxLevel and ns.PerfStart("max_celebration_frame", effectAge)
    if render.UpdateMaxCelebration() then active = true end
    ns.PerfEnd(maxPerf)
    local record = content.levelTimeRecord
    if record and record:IsShown() and record.claims and #record.claims > 1 then active = true end
    render.SetVisualEffectsRunning(active and frame:IsShown())
end

function ns.RefreshVisualEffects()
    if render.closing or frame.fadeOutGroup and frame.fadeOutGroup:IsPlaying() then return end
    local interval = ns.GetIdleMoteSoundInterval()
    if render.idleMoteSoundInterval ~= interval then render.UpdateIdleMoteSound(false) end
    render.idleMoteSoundInterval = interval
    if not ns.DecorativeAnimationsEnabled() then ns.StopAnimationSounds(true) end
    if content.decorationEffects then
        content.decorationEffects.white = nil
        content.decorationEffects.shinesFinished, content.decorationEffects.impactsFinished = false, false
    end
    if content.playerModel and ns.db and ns.GetEffectivePortraitMode() == "player3d" then content.playerModel:SetPaused(ns.db.backgroundAnimations == false) end
    render.RefreshParticleSettings()
    local levelChanged = render.RefreshLevelTextSize()
    render.glowWake, render.sparkleWake, render.statIdle = nil, nil, nil
    render.ambientWake = nil
    render.sectionComplete = nil
    render.pointX, render.pointY = nil, nil
    local db = ns.db or {}
    if not db.reducedMotion and render.reducedFade then
        render.reducedFade = nil
        frame:SetAlpha(1)
    end
    pulseAlpha:SetFromAlpha(math.min(1, render.pulseOpacity * (IsHorizontalLayout() and 1.25 or 1)))
    content.portraitPulse:SetTexture("Interface\\AddOns\\GnomeLevelUp\\Textures\\Backgrounds\\circle-frame.tga")
    pulseScale:SetScaleTo((IsHorizontalLayout() and 2.1 or 1.4) * render.milestoneScale * render.milestonePortraitScale, (IsHorizontalLayout() and 2.1 or 1.4) * render.milestoneScale * render.milestonePortraitScale)
    pulseScale:SetDuration(0.65 / Speed())
    pulseAlpha:SetDuration(0.65 / Speed())
    content.edgeLayer:SetAlpha(render.edgeOpacity)
    RefreshAbilityEffectSchedule()
    -- Keep disabled effects empty until they are actually used. Once created,
    -- their textures stay pooled for later popups and live settings changes.
    if (frame:IsShown() or portraitPreparing) and ns.DecorativeAnimationsEnabled() then
        local portraitMotes = db.portraitSparks and db.portraitAnimation and IsPlayerPortrait()
        for i, pool in ipairs(render.particlePools) do
            if (i < 3 and portraitMotes) or (i == 3 and db.backgroundEmbers) then
                EnsureParticlePool(pool, content, render.particleSettings[i].count,
                    i == 3 and "BACKGROUND" or nil)
            end
        end
        if db.frameEdgeGlow and ns.GetEffectiveBackgroundMode() ~= "MODERN" then render.EnsureEdgeGlows() end
        if db.highlightNewAbilities then
            for _, pool in ipairs(render.abilityPools) do
                for _, icon in ipairs(pool) do
                    if icon:IsShown() and icon.isNewAbility == true and not render.IsSkillConcealed(icon) then
                        EnsureParticlePool(icon.cornerSparkles, icon, render.particleSettings[4].count, nil, true)
                    end
                end
            end
        end
    end
    local portraitColor = ActiveColor("animatedElements")
    content.portraitStarburst:SetSize(PortraitIconSize() * 2.2 * render.milestoneStarburstScale, PortraitIconSize() * 2.2 * render.milestoneStarburstScale)
    content.portraitPulse:SetSize(PortraitRingSize() * 1.1, PortraitRingSize() * 1.1)
    content.portraitStarburst:SetVertexColor(portraitColor[1], portraitColor[2], portraitColor[3])
    content.portraitPulse:SetVertexColor(portraitColor[1], portraitColor[2], portraitColor[3])
    for _, pool in ipairs(render.smallEffectPools) do
        for _, texture in ipairs(pool) do texture:SetVertexColor(portraitColor[1], portraitColor[2], portraitColor[3]) end
    end
    for _, pool in ipairs(render.portraitMotePools) do
        for i, texture in ipairs(pool) do
            if not texture.driftDuration then
                texture.releaseDelay = (i - 1) * 0.10
                texture.cycleStartedAt = texture.releaseDelay
                RollPortraitMote(texture, pool == content.starburstMotes)
            end
        end
    end
    UpdateStatSlides(nil, 0)
    if db.backgroundAnimations == false or not db.portraitAnimation or ns.GetEffectivePortraitMode() == "none" or db.reducedMotion then
        portraitPulseGroup:Stop()
        content.portraitPulse:Hide()
        portraitStage = db.reducedMotion and "starburst" or "waiting"
        starburstStartedAt = effectAge
    end
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do StyleAbilityIcon(icon) end
    end
    ns.RefreshStatTextLayout()
    render.RefreshMilestoneAccents()
    if frame:IsShown() then
        local previousWidth = FRAME_WIDTH
        ApplyPopupWidth()
        if (FRAME_WIDTH ~= previousWidth or levelChanged) and ns.RefreshPopupLayout then ns.RefreshPopupLayout() end
    end
    UpdateVisualEffects()
end

local function StartVisualEffects()
    ns.StopAnimationSounds()
    render.lastStatFireworkSound = 0
    render.nextIdleMoteSoundAt = nil
    render.idleMoteSoundInterval = ns.GetIdleMoteSoundInterval()
    render.portraitImpactPlayed, render.starburstSoundPlayed = false, false
    render.ringSurgeStartedAt = nil
    render.HideMaxCelebration()
    if content.maxLevelEffects then content.maxLevelEffects.prepared = false end
    if render.CancelHideTimer then render.CancelHideTimer() end
    render.CancelClosing()
    render.HideDecorationEffects()
    if content.decorationEffects then
        content.decorationEffects.white = nil
        content.decorationEffects.shinesFinished, content.decorationEffects.impactsFinished = false, false
        for _, texture in ipairs(content.decorationEffects.depth) do texture.depthStart = nil end
    end
    render.RefreshParticleSettings()
    render.RefreshMilestoneAccents()
    render.HideMilestoneAccents()
    if content.isMilestone then render.RollStatFireworks() end
    if content.milestoneAccents then
        content.milestoneAccents.surgePrepared = false
        for i, texture in ipairs(content.milestoneAccents.burst) do
            texture.burstAngle = ((i - 1) % 16) * 2 * math.pi / 16 + math.random() * 0.20
            texture.burstDistance = 64 + math.random() * 110
            texture.burstOpacity = 0.90 + math.random() * 0.20
            texture.burstSize = 4 + math.random() * 7
        end
    end
    render.glowWake, render.sparkleWake, render.statIdle = nil, nil, nil
    render.ambientWake = nil
    effectAge = 0
    render.ResetWeatherMotes()
    render.reducedFade = nil
    portraitStage, starburstStartedAt = "waiting", 0
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do
            for _, texture in ipairs(icon.cornerSparkles) do texture.sparkleCycle = nil end
            icon.ambientSparkle.sparkleStart = nil
        end
    end
    for _, texture in ipairs(content.backgroundEmbers) do texture.emberCycle = nil end
    -- Stagger the enabled slots. Each is recycled after fading out;
    -- parameters stay fixed throughout a lifetime and no textures are added.
    local slot = 0
    for groupIndex, pool in ipairs(render.portraitMotePools) do
      local count = render.particleSettings[groupIndex].count
      for i, texture in ipairs(pool) do
        texture.releaseDelay = slot * 0.10 + math.random() * 0.04
        texture.cycleStartedAt = texture.releaseDelay
        RollPortraitMote(texture, pool == content.starburstMotes)
        if i <= count then slot = slot + 1 end
      end
    end
    local db = ns.db or {}
    local speed = Speed()
    fadeFinished = entranceTimeline and entranceTimeline.finish or 0
    portraitPulseGroup:Stop()
    content.portraitPulse:Hide()
    pulseScale:SetDuration(0.65 / speed)
    pulseAlpha:SetDuration(0.65 / speed)
    ns.RefreshVisualEffects()
end

function render.ReleasePopupData()
    render.ResetSkillReveals()
    local wasFormPreview = ns.GetPortraitPreviewTuning() ~= nil
    render.ClearLevelTimeline()
    render.timeRowOrigin = nil
    render.statPages = nil
    content.secondaryStatChanges, content.statPageRowCount, content.statPage = nil, nil, nil
    render.UpdateStatScroll(0, true)
    content.currentLevelPlayedTime, content.previousFastestLevelTime, content.pacePreview, content.paceRowExtra = nil, nil, nil, nil
    content.guildRecordComparison, content.guildRecordFixed = nil, nil
    if content.levelTimeRecord then content.levelTimeRecord:Hide() end
    content.currentStatChanges = nil
    content.replayRecord = nil
    content.portraitLoadTest = nil
    content.weatherTest = nil
    render.ResetWeatherMotes()
    --@do-not-package@
    -- SSTEST: local screenshot presentation only.
    content.screenshotPreview = nil
    --@end-do-not-package@
    content.levelRangeStart, content.currentReachedLevel = nil, nil
    content.currentTrainerAbilities = {}
    content.currentWarlockPetAbilities = {}
    for _, fs in ipairs(content.statLinePool) do
        ReleaseStatLine(fs)
        fs.renderedStatText, fs.renderedGainText = nil, nil
        ApplyToTextLayers(fs, "SetText", "")
        if fs.gainCounter then ApplyToTextLayers(fs.gainCounter, "SetText", "") end
    end
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do StopIconAnimation(icon) end
    end
    if wasFormPreview and ns.optionsPanel and ns.optionsPanel:IsShown() and ns.RefreshOptionsPanel then ns.RefreshOptionsPanel() end
end

frame:HookScript("OnHide", function()
    if render.dragging then frame:GetScript("OnDragStop")(frame) end
    ns.StopPreviewSound()
    ResetPreviewState(false)
    ns.SetClosingClickThrough(false)
    render.ResetMaxBackgroundTint()
    ns.StopAnimationSounds(true)
    render.HideMaxCelebration()
    render.screenshotRequest = nil
    if render.CancelHideTimer then render.CancelHideTimer() end
    render.CancelClosing()
    render.HideDecorationEffects()
    render.TintDecorationImpact(0)
    HideSmallEffects()
    render.HideMilestoneAccents()
    ClearStatHighlights()
    render.ReleasePopupData()
    effectDriver:SetScript("OnUpdate", nil)
    portraitPulseGroup:Stop()
    content.portraitPulse:Hide()
    for _, pool in ipairs(render.abilityPools) do
        for _, icon in ipairs(pool) do icon.newAbilityGlow:Hide() end
    end
end)

function ns.ApplyColors()
    ns.ApplyBackgroundAppearance()
    ns.RefreshLevelTimelineColour()
    SetTextColorKey(content.title, "title")
    SetTextColorKey(content.levelText, "level")
    SetTextColorKey(content.statsHeader, "statsHeader")
    SetTextColorKey(content.spellsHeader, "abilitiesHeader")
    SetTextColorKey(content.petSpellsHeader, "abilitiesHeader")
    SetTextColorKey(content.weaponSkillsText, "statLabel")
    ns.RefreshStatTextLayout()
    local borderColor = ActiveColor("abilityName")
    for _, icon in ipairs(content.abilityIconPool) do
        icon.border:SetColorTexture(borderColor[1], borderColor[2], borderColor[3], 0.9)
    end
    for _, icon in ipairs(content.petAbilityIconPool) do
        icon.border:SetColorTexture(borderColor[1], borderColor[2], borderColor[3], 0.9)
    end
    local portraitColor = ActiveColor("portraitBorder")
    content.classRing:SetColorTexture(portraitColor[1], portraitColor[2], portraitColor[3], 1)
    ns.RefreshPortraitRing()
    if frame:IsShown() then ns.RefreshVisualEffects() end
    local dividerColor = ActiveColor("divider")
    for _, divider in ipairs({
        content.statsHeaderDivider, content.statsBottomDivider, content.timeBottomDivider,
        content.abilitiesDivider, content.petDivider, content.petHeaderDivider, content.weaponDivider,
    }) do
        SetSectionDividerColor(divider, dividerColor)
    end
end
ns.ApplyColors()

local function UpdateStatLines(statChanges, skipAnimation, deferText)
    statChanges = ns.FilterRelevantStats(statChanges)
    local pool = content.statLinePool
    local count = #statChanges
    local speed = Speed()
    local staggerBase = BASE_STAT_STAGGER_BASE / speed
    local staggerStep = BASE_STAT_STAGGER_STEP / speed
    local slideDuration = BASE_STAT_SLIDE_DURATION / speed

    if count > 0 and not deferText then UpdateStatTracking(statChanges) end

    local function LayoutStatLine(i, statChange, plainText)
        local fs = GetStatLine(i)
        fs.gainFlash, fs.displayGain = 0, nil
        fs.statData = statChange
        fs.plainText = plainText
        if deferText then
            -- The hidden replacement page gets its final font/columns before
            -- StartLineAnimation paints it. Avoid painting twice at the old size.
            StopLineAnimation(fs)
            fs.statTracking, fs.countFinishAt, fs.entranceEnd = 0, nil, 0
            return
        end
        ApplyStatLineText(fs)
        local dir = LineDirection(i)
        local y = -((i - 1) * STAT_LINE_HEIGHT)
        local delay = staggerBase + (i - 1) * staggerStep
        fs.entranceEnd = delay + slideDuration
        if skipAnimation then
            StopLineAnimation(fs)
            fs.countFinishAt, fs.entranceEnd = nil, 0
            fs.displayGain = statChange and not statChange.gainOnly and statChange.new - statChange.old or nil
            fs.slideFrame:ClearAllPoints()
            fs.slideFrame:SetPoint("TOP", content.statRows, "TOP", 0, y)
            ApplyStatLineText(fs)
            SetLineAlpha(fs, 1)
            SetLineShown(fs, true)
        else
            StartLineAnimation(fs, content.statRows, dir * (ThemeContentInset() > 0 and 24 or STAT_SLIDE_DISTANCE_X), y, delay, slideDuration)
        end
    end

    if count == 0 then
        LayoutStatLine(1, nil, ns.L("No stat changes"))
        count = 1
    else
        for i = 1, count do
            LayoutStatLine(i, statChanges[i])
        end
    end

    for i = count + 1, #pool do
        ReleaseStatLine(pool[i])
    end

    render.UpdateStatScroll(count, true)
    return content.statPageRowCount or count
end

-- Only the stat rows/header change pages; portrait, abilities and footer keep
-- their original timeline. Secondary rows scroll inside the primary page's height.
function render.AdvanceStatPages(elapsed)
    local page = render.statPages
    if not page or render.closing or frame.closingInputSuppressed then return end
    local previousAge = page.lastAge or 0
    page.lastAge = effectAge
    if page.phase == "waiting" then
        page.holdAge = page.holdAge + math.max(0, effectAge - math.max(previousAge, entranceTimeline.finish))
        if page.holdAge < page.halfDuration then return end
        page.phase, page.age = "exiting", 0
        for _, text in ipairs(content.statLinePool) do StopLineAnimation(text) end
    end
    page.age = page.age + elapsed
    if page.phase == "exiting" then
        local progress = math.min(1, page.age / (BASE_STAT_SLIDE_DURATION / Speed() * page.animationScale))
        SetLineAlpha(content.statsHeader, (1 - progress)^2)
        for index, text in ipairs(content.statLinePool) do
            if text.statData or text.plainText then
                local distance = ns.db.statSlideDirection == "none" and 0
                    or LineDirection(index) * (ThemeContentInset() > 0 and 24 or STAT_SLIDE_DISTANCE_X)
                text.slideFrame:SetPoint("TOP", content.statRows, "TOP", distance * progress^3, -(index-1)*STAT_LINE_HEIGHT)
                SetLineAlpha(text, (1 - progress)^2)
            end
        end
        if progress < 1 then return end
        local perf = ns.PerfStart("stat_page_swap", effectAge)
        content.statPage = "secondary"
        content.currentStatChanges = content.secondaryStatChanges
        ApplyToTextLayers(content.statsHeader, "SetText", ns.L("Secondary Stats"))
        render.headingFitKey = nil
        UpdateStatLines(content.currentStatChanges, true, true)
        -- The second page can be wider than the first. Fit it to the existing
        -- column instead of widening the live popup or drawing across its border.
        FitStatFont(TEXT_WIDTH, true)
        render.UpdateStatWordTargets()
        -- Keep the primary page's viewport and fit only the replacement heading.
        render.FitSectionHeadings()
        entranceTimeline.statFlashStart, entranceTimeline.statFlashFinish = nil, nil
        for index, text in ipairs(content.statLinePool) do
            if text.statData then
                local delay = (BASE_STAT_STAGGER_BASE+(index-1)*BASE_STAT_STAGGER_STEP)/Speed() * page.animationScale
                local duration = BASE_STAT_SLIDE_DURATION/Speed() * page.animationScale
                StartLineAnimation(text, content.statRows,
                    LineDirection(index) * (ThemeContentInset() > 0 and 24 or STAT_SLIDE_DISTANCE_X),
                    -(index-1)*STAT_LINE_HEIGHT, delay, duration, page.animationScale)
                text.entranceMotion.clockOffset = effectAge
                text.entranceEnd = effectAge + delay + duration
                if text.countFinishAt then
                    text.countFinishAt = effectAge + text.countFinishAt
                    entranceTimeline.statFlashStart = math.min(entranceTimeline.statFlashStart or text.countFinishAt, text.countFinishAt)
                    entranceTimeline.statFlashFinish = math.max(entranceTimeline.statFlashFinish or text.countFinishAt, text.countFinishAt)
                end
            end
        end
        entranceTimeline.statFlashDuration = entranceTimeline.statFlashStart
            and entranceTimeline.statFlashFinish - entranceTimeline.statFlashStart + .4 or 0
        entranceTimeline.statFlashPeriod = entranceTimeline.statFlashDuration + 3
        render.statIdle, render.glowWake = nil, nil
        if content.decorationEffects then content.decorationEffects.impactsFinished = false end
        page.phase, page.age = "entering", 0
        ns.PerfEnd(perf)
    end
    if page.phase == "entering" then
        local alpha = math.min(1, page.age / (.18 / Speed() * page.animationScale))^2
        SetLineAlpha(content.statsHeader, alpha)
        render.Alpha(content.statSlider, alpha)
        render.Alpha(content.statScrollTrack, alpha)
        if page.age >= (BASE_STAT_STAGGER_BASE + math.max(0,#content.currentStatChanges-1)*BASE_STAT_STAGGER_STEP + 1)/Speed() * page.animationScale then
            render.statPages = nil
        end
    end
end

function render.ReflowStatsForFont()
    UpdateStatLines(content.currentStatChanges or {}, true)
end

function ns.RefreshTextSizes()
    ns.ApplyFont(ns.db.customFontPath)
end

function ns.RefreshRetailStatOptions()
    if ns.GetCurrentFlavor() ~= "retail" or not frame:IsShown() then return end
    UpdateStatLines(content.currentStatChanges or {}, true)
    ns.RefreshPopupLayout()
end

local function BuildEntranceTimeline()
    local speed = Speed()
    local plan, cursor = {}, 0
    local function Add(key, duration)
        local stage = { start = cursor, finish = cursor + duration / speed }
        plan[key], cursor = stage, stage.finish
        return stage
    end
    Add("background", BASE_BG_FADE_DURATION)
    Add("portrait", ns.db and ns.GetEffectivePortraitMode() == "none" and 0.20 or BASE_CONTENT_FADE_DURATION)
    Add("statsHeader", 0.18)
    local statCount = 0
    for _, fs in ipairs(content.statLinePool) do if fs.statData or fs.plainText then statCount = statCount + 1 end end
    local stats = Add("stats", BASE_STAT_SLIDE_DURATION + math.max(0, statCount - 1) * BASE_STAT_STAGGER_STEP)
    local index = 0
    for _, fs in ipairs(content.statLinePool) do
        if fs.statData or fs.plainText then
            local delay = stats.start + index * BASE_STAT_STAGGER_STEP / speed
            local duration = BASE_STAT_SLIDE_DURATION / speed
            fs.entranceEnd = delay + duration
            StartLineAnimation(fs, content.statsContainer, LineDirection(index + 1) * (ThemeContentInset() > 0 and 24 or STAT_SLIDE_DISTANCE_X),
                -index * STAT_LINE_HEIGHT, delay, duration)
            index = index + 1
        end
    end
    plan.statCountFinish = stats.finish
    for _, fs in ipairs(content.statLinePool) do
        if fs.statData and fs.countFinishAt then
            plan.statCountFinish = math.max(plan.statCountFinish, fs.countFinishAt)
            plan.statFlashStart = math.min(plan.statFlashStart or fs.countFinishAt, fs.countFinishAt)
            plan.statFlashFinish = math.max(plan.statFlashFinish or fs.countFinishAt, fs.countFinishAt)
        end
    end
    plan.statFlashDuration = plan.statFlashStart and plan.statFlashFinish - plan.statFlashStart + 0.40 or 0
    plan.statFlashPeriod = plan.statFlashDuration + 3.00
    plan.statsBottom = { start = stats.finish - 0.12 / speed, finish = stats.finish }
    if content.levelTimeText:IsShown() then Add("levelTime", 0.18) end
    local trainingStart = cursor
    local showAbilities = ns.AbilitySectionVisible(content.currentTrainerAbilities)
    if showAbilities then Add("abilitiesHeader", 0.18) end
    local function AddIcons(key, pool, visibleSlots)
        local count, animatedCount = 0, 0
        for _, icon in ipairs(pool) do
            if icon:IsShown() then
                count = count + 1
                if not icon.skipEntrance then animatedCount = animatedCount + 1 end
            end
        end
        local duration = BASE_STAT_SLIDE_DURATION + math.max(0, animatedCount - 1) * BASE_STAT_STAGGER_STEP
        if key == "abilities" and not showAbilities then duration = 0 end
        local stage = Add(key, duration)
        stage.count = count
        stage.visibleSlots = visibleSlots
        stage.animatedCount = animatedCount
        stage.shimmerReady = count > 0 and stage.start
            + (BASE_STAT_SLIDE_DURATION + math.max(0, math.min(animatedCount, visibleSlots) - 1) * BASE_STAT_STAGGER_STEP) / speed
            or stage.start
        local ordinal = 0
        for _, icon in ipairs(pool) do
            if icon:IsShown() then
                local delay = stage.start + ordinal * BASE_STAT_STAGGER_STEP / speed
                icon.entranceEnd = icon.skipEntrance and stage.start or delay + BASE_STAT_SLIDE_DURATION / speed
                StartIconPop(icon, icon.animationContainer, icon.animationX, icon.animationY,
                    delay, BASE_STAT_SLIDE_DURATION / speed, icon.skipEntrance)
                if not icon.skipEntrance then ordinal = ordinal + 1 end
            end
        end
    end
    AddIcons("abilities", content.abilityIconPool, content.abilityViewport.visibleSlots)
    if content.petSpellsHeader:IsShown() then
        local abilityFinish = cursor
        cursor = trainingStart
        Add("petHeader", 0.18)
        AddIcons("petAbilities", content.petAbilityIconPool, content.petAbilityViewport.visibleSlots)
        cursor = math.max(cursor, abilityFinish)
    end
    if content.weaponSkillsText:IsShown() then Add("weapon", 0.22) end
    plan.finish = cursor
    if ns.db and ns.db.emphasizeStatGains then
        for _, fs in ipairs(content.statLinePool) do
            if fs.statData and not fs.statData.gainOnly and fs.statData.new ~= fs.statData.old then
                plan.finish = math.max(plan.finish, fs.entranceEnd + (1.0 - BASE_STAT_SLIDE_DURATION) / speed)
            end
        end
    end
    if ns.db and ns.db.backgroundAnimations ~= false and ns.db.dividerReveal then
        for _, stage in ipairs({ plan.statsHeader, plan.statsBottom }) do
            plan.finish = math.max(plan.finish, stage.start + UI_METRICS.dividerRevealSeconds / speed)
        end
        for _, key in ipairs({ "levelTime", "abilitiesHeader", "petHeader", "weapon" }) do
            if plan[key] then plan.finish = math.max(plan.finish, plan[key].start + UI_METRICS.dividerRevealSeconds / speed) end
        end
    end
    plan.abilityEffectsStart = plan.finish
    if plan.abilities.count > plan.abilities.visibleSlots
        or (plan.petAbilities and plan.petAbilities.count > plan.petAbilities.visibleSlots) then
        plan.abilityEffectsStart = math.max(plan.abilities.shimmerReady,
            plan.petAbilities and plan.petAbilities.shimmerReady or 0)
    end
    entranceTimeline, content.entranceTimeline = plan, plan
end

function render.TextHeight(fs, fallback)
    local h = fs:GetStringHeight()
    if not h or h < 1 then h = fallback end
    return h
end

-- Fit the frame to its content so empty sections do not leave excess space.
local function LayoutFrame(statCount, preservePortrait)
    local previousPortraitFit = content.portraitFit
    content.abilityViewport.restoringScroll = true
    content.petAbilityViewport.restoringScroll = true
    statCount = math.max(statCount, content.statPageRowCount or 0)
    render.MeasureLevelTime()
    local borderInset = ThemeContentInset()
    local gap = SectionGap()
    local h = SectionPadding() + PortraitRingSize() + render.PortraitLevelGap()
    h = h + render.TextHeight(content.levelText, 18)
    h = h + UI_METRICS.verticalStatsHeadingGap + render.TextHeight(content.statsHeader, 18)
    h = h + gap + SECTION_DIVIDER_HEIGHT + gap
        + statCount * STAT_LINE_HEIGHT
    h = h + gap + SECTION_DIVIDER_HEIGHT + gap
    if content.levelTimeText:IsShown() then
        h = h + 2 + content.levelTimeText:GetHeight()
        h = h + gap + SECTION_DIVIDER_HEIGHT + gap
    end
    if ns.AbilitySectionVisible(content.currentTrainerAbilities) then
        h = h + render.TextHeight(content.spellsHeader, 16)
        h = h + gap + SECTION_DIVIDER_HEIGHT + render.AbilitySectionPadding()
            + (content.abilityViewport:GetHeight() or ABILITY_ICON_SIZE)
    end
    if content.petSpellsHeader:IsShown() then
        h = h + gap + SECTION_DIVIDER_HEIGHT + gap
        h = h + render.TextHeight(content.petSpellsHeader, 16)
        h = h + gap + SECTION_DIVIDER_HEIGHT + render.AbilitySectionPadding()
            + (content.petAbilityViewport:GetHeight() or ABILITY_ICON_SIZE)
    end
    if content.weaponSkillsText:IsShown() then
        h = h + gap + SECTION_DIVIDER_HEIGHT + gap
            + math.max(18, render.TextHeight(content.weaponSkillsText, 18))
    end
    local abilitiesLast = not content.weaponSkillsText:IsShown()
        and (content.abilityViewport:IsShown() or content.petAbilityViewport:IsShown())
    h = h + (abilitiesLast and render.AbilitySectionPadding() or SectionPadding())
    content:ClearAllPoints()
    if IsHorizontalLayout() then
        --@do-not-package@
        -- SSTEST: keep weapon names below the ability columns, clear of the timer.
        if content.screenshotPreview and content.weaponSkillsText:IsShown() then
            local width = TrainingWidth(content.abilityViewport)
            if content.petSpellsHeader:IsShown() then width = width + 28 + TrainingWidth(content.petAbilityViewport) end
            ApplyToTextLayers(content.weaponSkillsText, "SetWidth", width)
            ApplyToTextLayers(content.weaponSkillsText, "SetHeight", 0)
            ApplyToTextLayers(content.weaponSkillsText, "SetHeight", render.TextHeight(content.weaponSkillsText, 18))
            SyncTextGeometry(content.weaponSkillsText)
        end
        --@end-do-not-package@
        local statsHeight = 24 + render.TextHeight(content.statsHeader, 18) + gap * 2 + SECTION_DIVIDER_HEIGHT + statCount * STAT_LINE_HEIGHT
        if content.levelTimeText:IsShown() then statsHeight = statsHeight + 2 + content.levelTimeText:GetHeight() end
        -- The stats determine panel height; dense ability grids fit inside it.
        content.portraitFit = 1
        -- The portrait is vertically centred, so reserve its full lower half,
        -- including the level label rather than only the ring artwork.
        local portraitHeight = math.max(PortraitRingSize() * PortraitRingScale() + 50,
            PortraitRingSize() + 2 * (render.PortraitLevelGap() + render.TextHeight(content.levelText, 18)))
        local naturalHeight = math.max(statsHeight + 38, portraitHeight)
        for _, viewport in ipairs({content.abilityViewport, content.petAbilityViewport}) do
            if (viewport == content.abilityViewport and content.spellsHeader:IsShown())
                or (viewport == content.petAbilityViewport and content.petSpellsHeader:IsShown()) then
                local header = viewport == content.abilityViewport and content.spellsHeader or content.petSpellsHeader
                viewport.layoutScale = 1
                viewport:SetScale(1)
                if viewport == content.petAbilityViewport then
                    ApplyToTextLayers(header, "SetWidth", TrainingWidth(viewport))
                    ApplyToTextLayers(header, "SetHeight", 0)
                    ApplyToTextLayers(header, "SetWordWrap", false)
                    ApplyToTextLayers(header, "SetJustifyH", "CENTER")
                    SyncTextGeometry(header)
                elseif ns.WrapOptionsText then
                    ns.WrapOptionsText(header, TrainingWidth(viewport), "CENTER")
                    SyncTextGeometry(header)
                end
                local modern = ns.GetEffectiveBackgroundMode() == "MODERN"
                local bottomPadding = modern and UI_METRICS.modernAbilityPadding or UI_METRICS.texturedAbilityPadding
                local reserve = 24 + render.TextHeight(header, 18) + gap + SECTION_DIVIDER_HEIGHT
                    + UI_METRICS.abilityTopGap + math.max(render.AbilitySectionPadding(), bottomPadding)
                    + (modern and 20 or 0)
                naturalHeight = math.max(naturalHeight, reserve + viewport.minimumRows * (viewport.baseCellHeight or viewport.cellHeight or AbilityCellHeight(NewAbilityIconSize())))
            end
        end
        local timelinePadding = ns.GetCurrentFlavor() == "retail" and ns.LevelTimelineEnabled()
            and UI_METRICS.horizontalTimelinePadding or 0
        local maximum = math.max(1, math.min(350, UIParent:GetHeight() - 40) / ns.GetPopupScale()
            - UI_METRICS.horizontalTopPadding - UI_METRICS.horizontalBottomPadding - timelinePadding * 2)
        local statsTop = 24 + render.TextHeight(content.statsHeader, 18) + gap * 2 + SECTION_DIVIDER_HEIGHT
        local hasTime = content.levelTimeText:IsShown()
        local blockHeight = statCount * STAT_LINE_HEIGHT
            + (hasTime and gap + content.levelTimeText:GetHeight() or 0)
        local lowerInset = 22
        local required = statsTop + blockHeight + gap * 2
        naturalHeight = math.max(naturalHeight, required + lowerInset)
        if naturalHeight > maximum and maximum > lowerInset then
            naturalHeight = math.max(naturalHeight, required / (1 - lowerInset / maximum))
        end
        ApplyPopupWidth()
        local fit = math.min(1, maximum / naturalHeight)
        local panelHeight = naturalHeight * fit
        -- Borders fit inside the same outer dimensions as Modern.
        if borderInset > 0 then
            fit = math.max(0.001, math.min(fit,
                (FRAME_WIDTH - borderInset * 2) / FRAME_WIDTH,
                (panelHeight - borderInset * 2) / naturalHeight))
        end
        PositionSections()
        local main, pet = content.abilityViewport, content.petAbilityViewport
        local hasPet = content.petSpellsHeader:IsShown()
        local bottomAbilityInset = ns.db and ns.GetEffectiveBackgroundMode() == "MODERN" and 20 / fit or 0
        local minimumAbilityPadding = ns.db and ns.GetEffectiveBackgroundMode() == "MODERN"
            and UI_METRICS.modernAbilityPadding or UI_METRICS.texturedAbilityPadding
        local abilityPadding = math.max(render.AbilitySectionPadding(), minimumAbilityPadding / fit)
        --@do-not-package@
        -- SSTEST: local screenshot presentation only.
        if content.screenshotPreview and content.weaponSkillsText:IsShown() then
            abilityPadding = abilityPadding + render.TextHeight(content.weaponSkillsText, 18) + gap * 2 + SECTION_DIVIDER_HEIGHT
        end
        --@end-do-not-package@
        local topGap = UI_METRICS.abilityTopGap / fit
        render.LayoutHorizontalAbilities(naturalHeight, bottomAbilityInset, abilityPadding, topGap, gap, hasPet)
        if not preservePortrait or previousPortraitFit ~= content.portraitFit then ns.RefreshPortraitGeometry(true) end
        content.portraitPulse:SetSize(PortraitRingSize() * 1.1, PortraitRingSize() * 1.1)
        content:SetScale(fit)
        content:SetSize(FRAME_WIDTH, naturalHeight)
        local topClearance = UI_METRICS.horizontalTopPadding + timelinePadding
        local bottomClearance = UI_METRICS.horizontalBottomPadding + timelinePadding
            + (ns.db and ns.GetEffectiveBackgroundMode() ~= "MODERN" and content.isMaxLevel
                and UI_METRICS.texturedHorizontalMaxBottomPadding or 0)
        content:SetPoint("CENTER", frame, "CENTER", 0, (bottomClearance - topClearance) / 2)
        local inset = render.LevelTimeBottomInset()
        content.statsContainer:ClearAllPoints()
        content.statsContainer:SetPoint("TOP", content.statsHeaderDivider, "BOTTOM", 0, -topGap)
        if hasTime then
            content.levelTimeText:ClearAllPoints()
            if ns.NewAbilitiesEnabled() then
                content.levelTimeText:SetPoint("BOTTOM", content, "BOTTOMLEFT",
                    24 + PortraitColumnWidth() + 18 + TEXT_WIDTH / 2, inset)
            else
                content.levelTimeText:SetPoint("BOTTOM", content, "BOTTOM", UI_METRICS.horizontalStatsOnlyOffset, inset)
            end
        end
        h = panelHeight + topClearance + bottomClearance
    else
        -- Reserve room below the last section before fitting textured content;
        -- otherwise ability icons can sit on the bottom border artwork.
        if ns.db and ns.GetEffectiveBackgroundMode() ~= "MODERN" then
            h = h + UI_METRICS.texturedVerticalBottomPadding
        end
        content.portraitFit = 1
        content:SetScale(1)
        if borderInset > 0 then
            local fit = math.max(0.001, math.min(1,
                (FRAME_WIDTH - borderInset * 2) / FRAME_WIDTH,
                (h - borderInset * 2) / h))
            content:SetScale(fit)
            content:SetSize(FRAME_WIDTH, h)
            content:SetPoint("CENTER", frame, "CENTER", 0, 0)
        else
            content:SetAllPoints(frame)
        end
        for _, viewport in ipairs({content.abilityViewport, content.petAbilityViewport}) do viewport.layoutScale=1;viewport:SetScale(1) end
        for _, header in ipairs({content.spellsHeader, content.petSpellsHeader}) do
            ApplyToTextLayers(header, "SetWidth", TEXT_WIDTH)
            ApplyToTextLayers(header, "SetHeight", 0)
            ApplyToTextLayers(header, "SetWordWrap", false)
            ApplyToTextLayers(header, "SetJustifyH", "CENTER")
            ApplyToTextLayers(header, "SetJustifyV", "MIDDLE")
        end
    end
    closeButton:ClearAllPoints()
    closeButton:SetPoint("TOPRIGHT", frame, "TOPRIGHT", -8, -8)
    frame:SetHeight(h)
    --@do-not-package@
    -- SSTEST: local screenshot presentation only.
    if content.screenshotPreview and content.weaponSkillsText:IsShown() and IsHorizontalLayout() then
        local first = content.abilityViewport
        local last = content.petSpellsHeader:IsShown() and content.petAbilityViewport or first
        content.weaponDivider:ClearAllPoints()
        content.weaponDivider:SetPoint("TOPLEFT", first, "BOTTOMLEFT", 0, -gap)
        content.weaponDivider:SetPoint("TOPRIGHT", last, "BOTTOMRIGHT", 0, -gap)
        content.weaponSkillsText:ClearAllPoints()
        content.weaponSkillsText:SetPoint("TOP", content.weaponDivider, "BOTTOM", 0, -gap)
    end
    --@end-do-not-package@
    render.PositionPaceRecord()
    render.FinishAbilityLayout()
    LayoutBackground()
end

-- Grow only the timing row; keep the current animation timeline and icon state.
function render.ResizeTimeRow()
    if IsHorizontalLayout() then
        -- Use the existing footer clearance without resizing the ability grid.
        render.MeasureLevelTime()
        PositionSections()
        render.PositionPaceRecord()
        return
    end
    if not render.timeRowOrigin then
        render.timeRowOrigin = { height = frame:GetHeight(), point = { frame:GetPoint() } }
    end
    render.MeasureLevelTime()
    PositionSections()
    local count = math.max(1, math.floor(content.statsContainer:GetHeight() / STAT_LINE_HEIGHT + .5))
    LayoutFrame(count)
    if render.dragging then return end
    -- Preserve the footer's bottom while the extra line grows upward.
    local origin = render.timeRowOrigin
    local point = origin.point
    if point[1] and point[2] and point[3] and point[4] and point[5] then
        local fraction = point[1]:find("TOP", 1, true) and 1 or point[1]:find("BOTTOM", 1, true) and 0 or .5
        frame:ClearAllPoints()
        frame:SetPoint(point[1], point[2], point[3], point[4], point[5] + (frame:GetHeight() - origin.height) * frame:GetScale() * fraction)
    end
end

-- Refresh projection after layout without asynchronously reloading the unit.
function render.RefreshPlayerModelLayout()
    local model = content.playerModel
    if not model or not ns.db or ns.GetEffectivePortraitMode() ~= "player3d" then return end
    local horizontal, scale, fit = IsHorizontalLayout(), ns.GetPopupScale(), content:GetScale()
    if model.layoutHorizontal == horizontal and model.layoutPopupScale == scale and model.layoutFit == fit then return end
    model.layoutHorizontal, model.layoutPopupScale, model.layoutFit = horizontal, scale, fit
    if modelMaskState then modelMaskState.inset, modelMaskState.scale = nil, nil end
    if model.portraitLoaded then render.TryPlayerModelCamera(model) end
end

local function RefreshPopupLayoutNow(kind)
    if not frame:IsShown() or render.closing or frame.fadeOutGroup and frame.fadeOutGroup:IsPlaying() then return end
    local contentOnly = kind == "content"
    local oldWidth, oldHeight = frame:GetWidth(), frame:GetHeight()
    local perf = ns.PerfStart("popup_layout")
    if not contentOnly then
        frame:SetScale(ns.GetPopupScale())
        ns.RefreshPortraitGeometry(true)
    end
    render.UpdateTrainerAbilityIcons(content.currentTrainerAbilities or {}, true)
    render.UpdateWarlockPetAbilityIcons(content.currentWarlockPetAbilities or {}, true)
    UpdateWeaponSkillText(content.currentWeaponSkills or {})
    ApplyPopupWidth()
    if not contentOnly then ns.RefreshVisualEffects() end
    PositionSections()
    local statCount = math.max(1, math.floor((content.statsContainer:GetHeight() or STAT_LINE_HEIGHT) / STAT_LINE_HEIGHT + 0.5))
    LayoutFrame(statCount, contentOnly)
    local resized = oldWidth ~= frame:GetWidth() or oldHeight ~= frame:GetHeight()
    if not contentOnly or resized then
        ns.PositionFrame(frame)
        render.RefreshPlayerModelLayout()
        ns.RefreshLevelTimeline()
    end
    if contentOnly then
        RefreshAbilityEffectSchedule()
        if content.decorationEffects then content.decorationEffects.shinesFinished = false end
        ns.WakeAbilityEffects()
    end
    ns.RefreshPreviewSuspension()
    ns.PerfEnd(perf)
end

ns.RefreshPopupLayoutNow = RefreshPopupLayoutNow

-- Option changes, theme changes, and cache updates can all request a layout in
-- the same frame. Defer one refresh so those requests collapse into a single
-- icon rebuild and frame measurement.
local popupRefreshQueued = false
function ns.QueuePopupRefresh(kind)
    ns.PerfCount("popup_refresh_requests")
    -- ShowLevelUpImpl reads current settings and builds everything on next open.
    if not frame:IsShown() then return end
    render.pendingPopupLayout = render.pendingPopupLayout or kind ~= "content"
    if popupRefreshQueued then
        ns.PerfCount("popup_refresh_coalesced")
        return
    end
    popupRefreshQueued = true
    local function Flush()
        popupRefreshQueued = false
        local fullLayout = render.pendingPopupLayout
        render.pendingPopupLayout = nil
        RefreshPopupLayoutNow(fullLayout and "layout" or "content")
    end
    if C_Timer and C_Timer.After then C_Timer.After(0, Flush) else Flush() end
end

function ns.RefreshPopupLayout()
    ns.QueuePopupRefresh()
end

function ns.RefreshPopupContent()
    ns.QueuePopupRefresh("content")
end

function ns.RefreshSavedBeastTrainingPopup()
    if not frame:IsShown() or not ns.db.showSavedBeastTraining then return end
    local previous = content.currentTrainerAbilities or {}
    local current = ns.BuildPopupAbilityList(previous)
    local changed = #previous ~= #current
    if not changed then
        for index, skill in ipairs(current) do
            local old = previous[index]
            if old ~= skill and (old.name ~= skill.name or old.id ~= skill.id or old.icon ~= skill.icon
                or old.trainingRank ~= skill.trainingRank or old.trainingFamily ~= skill.trainingFamily
                or old.beastTrainingKey ~= skill.beastTrainingKey or old.beastTrainingPetGUID ~= skill.beastTrainingPetGUID) then
                changed = true; break
            end
        end
    end
    if changed then ns.RefreshPopupContent() end
end


frame:SetAlpha(1)
bg:SetAlpha(0)
content:SetAlpha(0)

local bgAnim = bg:CreateAnimationGroup()
bg.entranceGroup = bgAnim
local bgFade = bgAnim:CreateAnimation("Alpha")
bgFade:SetFromAlpha(0)
bgFade:SetToAlpha(1)
bgFade:SetSmoothing("OUT")
bgAnim:SetScript("OnPlay", function() bg:SetAlpha(0) end)
bgAnim:SetScript("OnFinished", function() bg:SetAlpha(1) end)


local fadeOutGroup = frame:CreateAnimationGroup()
local fadeOut = fadeOutGroup:CreateAnimation("Alpha")
fadeOut:SetFromAlpha(1)
fadeOut:SetToAlpha(0)
fadeOut:SetDuration(0.5)
fadeOut:SetSmoothing("IN")
fadeOutGroup:SetScript("OnFinished", function() frame:Hide() end)
frame.fadeOutGroup = fadeOutGroup

function render.BeginFadeOut(multiplier)
    if frame.closingInputSuppressed then return end
    ns.SetClosingClickThrough(true)
    ns.StopAnimationSounds()
    ns.PlayAnimationSound("fadeOut")
    local duration = UI_METRICS.texturedCloseSeconds / Speed() / (multiplier or UI_METRICS.automaticCloseSpeed)
    fadeOut:SetDuration(duration)
    frame.fadeOutGroup:Play()
    local hasModel = content.playerModel and content.playerModel:IsShown()
    if hasModel or content.statSlider:IsShown() then
        local age = 0
        local sliderAlpha, trackAlpha = content.statSlider:GetAlpha(), content.statScrollTrack:GetAlpha()
        effectDriver:SetScript("OnUpdate", function(self, elapsed)
            if not frame.fadeOutGroup:IsPlaying() then self:SetScript("OnUpdate", nil); return end
            age = age + elapsed
            local progress = age / (duration * .5)
            if hasModel then render.FadeClosingPortrait(progress) end
            render.FadeClosingStatScroll(age / (duration / 3), sliderAlpha, trackAlpha)
            if age >= duration * (hasModel and .5 or 1/3) then self:SetScript("OnUpdate", nil) end
        end)
    else
        effectDriver:SetScript("OnUpdate", nil)
    end
end

local hideToken = 0

function render.CancelHideTimer()
    if render.hideTimer then render.hideTimer:Cancel(); render.hideTimer = nil end
end

function render.ArmHideTimer(delay, token, callback)
    render.CancelHideTimer()
    local function Fire()
        if token ~= hideToken then return end
        render.hideTimer = nil
        callback()
    end
    if type(C_Timer.NewTimer) == "function" then
        render.hideTimer = C_Timer.NewTimer(delay, Fire)
    else
        C_Timer.After(delay, Fire)
    end
end

local function GetPopupPauseState()
    local optionsPaused = previewState.active and ns.IsPreviewSuspensionRequested() == true
    return render.pinned or optionsPaused or render.SkillRevealPending() or render.controllerAbilityFocused == true, optionsPaused
end

function ns.HandleLevelUpScreenshotResult(saved, reason, failure)
    local request = render.screenshotSavePending
    if not request then return end
    render.screenshotSavePending = nil
    if not saved then
        print("|cffff4040GnomeLevelUp|r: " .. ns.L("Could not save the level-up screenshot."))
        ns.RecordError("screenshot", reason or "client_save_failed", request, failure)
    end
end

function render.ShouldCaptureLevelUp()
    local personal, guild = render.ScreenshotRecordTypes()
    return ns.db.screenshotEveryLevel == true or (ns.db.screenshotMilestones == true
        and ns.IsMilestoneLevel(content.currentReachedLevel, content.levelRangeStart))
        or ns.db.screenshotPersonalBests == true and personal
        or ns.db.screenshotGuildRecords == true and guild
end

function render.ScreenshotRecordTypes()
    local total = content.isMaxLevel and content.totalRecordComparison
    local final = content.isMaxLevel and content.finalRecordComparison
    local seconds, previous = tonumber(content.currentLevelPlayedTime), tonumber(content.previousFastestLevelTime)
    local personal = not content.levelRangeStart and seconds and previous and seconds >= 1 and previous >= 1 and seconds < previous
    return personal or total and total.personal == true or final and final.personal == true or false,
        not content.levelRangeStart and content.guildRecordComparison ~= nil
            or total and total.guild == true or final and final.guild == true or false
end

function render.QueueLevelUpScreenshot(delay)
    if previewState.active or render.screenshotCaptured or not render.ShouldCaptureLevelUp() then return end
    local record = content.levelTimeRecord
    if record and record:IsShown() then
        for index, claim in ipairs(record.claims or {}) do
            if claim.guild and ns.db.screenshotGuildRecords or not claim.guild and ns.db.screenshotPersonalBests then
                local start = math.max(entranceTimeline and entranceTimeline.levelTime and entranceTimeline.levelTime.finish or 0,
                    record.startAge or 0)
                delay = math.max(delay, start + (.98 + (index - 1) * UI_METRICS.recordLabelCycle) / Speed() - effectAge)
                break
            end
        end
    end
    local personal, guild = render.ScreenshotRecordTypes()
    local request = {
        source = "level_up", level = content.currentReachedLevel, fromLevel = content.levelRangeStart,
        milestone = content.isMilestone, maximum = content.isMaxLevel, delay = delay,
        personalRecord = personal, guildRecord = guild, captureAt = GetTime() + delay,
    }
    render.screenshotRequest = request
    -- A capture must still run if the visual driver stops after the entrance.
    C_Timer.After(delay, function()
        if render.screenshotRequest ~= request then return end
        render.screenshotRequest = nil
        if not render.ShouldCaptureLevelUp() or frame.closingInputSuppressed
            or not frame:IsShown() or (frame.IsVisible and not frame:IsVisible()) then return end

        render.screenshotSavePending = request
        render.screenshotCaptured = true
        local ok, accepted = xpcall(function() return Screenshot() end, ns.CaptureErrorTrace)
        if not ok or accepted == false then
            ns.HandleLevelUpScreenshotResult(false, ok and "capture_rejected" or "capture_api_failed",
                not ok and accepted or nil)
        elseif render.screenshotSavePending == request then
            C_Timer.After(5, function()
                if render.screenshotSavePending == request then render.screenshotSavePending = nil end
            end)
        end
    end)
end

local function IsHovered()
    if frame.IsMouseOver and frame:IsMouseOver() then return true end
    if render.IsTimelineSkillHovered() then return true end
    return MouseIsOver and MouseIsOver(frame) or false
end

local function TryFadeOut(token)
    if token ~= hideToken or not frame:IsShown() or GetPopupPauseState() then return end
    local capture = render.screenshotRequest
    if capture and render.ShouldCaptureLevelUp() then
        -- Both timers can be overdue on a slow frame; let the queued capture run first.
        render.ArmHideTimer(math.max(.05, capture.captureAt - GetTime() + .05), token, function() TryFadeOut(token) end)
        return
    end
    if not (ns.db and ns.db.ignoreMouseoverDelay == true) and IsHovered() then
        render.ArmHideTimer(0.15, token, function() TryFadeOut(token) end)
        return
    end
    if ns.db and ns.GetEffectiveBackgroundMode() == "MODERN" then
        render.BeginClosing()
    else
        render.BeginFadeOut()
    end
end

local function ScheduleFadeOut(delay)
    render.CancelHideTimer()
    hideToken = hideToken + 1
    local token = hideToken
    delay = math.max(0, delay or 0)
    previewState.deadline = GetTime() + delay
    local paused, optionsPaused = GetPopupPauseState()
    render.UpdatePinButton(optionsPaused)
    if paused then
        previewState.timeoutPaused = true
        previewState.remainingTime = delay
        return
    end
    previewState.timeoutPaused = false
    previewState.remainingTime = nil
    render.ArmHideTimer(delay, token, function() TryFadeOut(token) end)
end
function ns.RescheduleFadeOut(delay)
    if not render.pinned then ScheduleFadeOut(delay) end
end

-- Pinning and Options can hold the same timeout without stopping the stat pages.
function ns.RefreshPreviewSuspension()
    if not frame:IsShown() or frame.closingInputSuppressed then return end
    local paused, optionsPaused = GetPopupPauseState()
    render.UpdatePinButton(optionsPaused)
    if paused then
        if previewState.timeoutPaused then return end
        previewState.remainingTime = math.max(0, (previewState.deadline or GetTime()) - GetTime())
        previewState.timeoutPaused = true
        hideToken = hideToken + 1
        render.CancelHideTimer()
        if frame.fadeOutGroup:IsPlaying() then frame.fadeOutGroup:Stop() end
        render.CancelClosing()
        UpdateVisualEffects()
        frame:SetAlpha(1)
    elseif previewState.timeoutPaused then
        local remaining = previewState.remainingTime or 0
        ScheduleFadeOut(remaining)
        UpdateVisualEffects()
    end
end

function ns.DismissLevelUp()
    if not frame:IsShown() or render.closing then return end
    bgAnim:Stop()
    bg:SetAlpha(1)
    ResetPreviewState(false)
    hideToken = hideToken + 1
    render.CancelHideTimer()
    if ns.db and ns.GetEffectiveBackgroundMode() == "MODERN" then
        render.BeginClosing(UI_METRICS.manualCloseSpeed)
    else
        render.BeginFadeOut(UI_METRICS.manualCloseSpeed)
    end
end

function ns.CloseLevelUp()
    ResetPreviewState(false)
    hideToken = hideToken + 1
    render.CancelHideTimer()
    for _, fs in ipairs(content.statLinePool) do StopLineAnimation(fs) end
    for _, icon in ipairs(content.abilityIconPool) do StopIconAnimation(icon) end
    for _, icon in ipairs(content.petAbilityIconPool) do StopIconAnimation(icon) end
    bgAnim:Stop()
    if frame.fadeOutGroup:IsPlaying() then frame.fadeOutGroup:Stop() end
    render.ReleasePopupData()
    frame:SetAlpha(1)
    frame:Hide()
end


-- Once an exit starts, pointer movement must not restart the popup.
frame:SetScript("OnEnter", nil)


function ns.RefreshMaxLevelPlayedTime()
    if not frame:IsShown() or not content.isMaxLevel or previewState.active then return end
    content.totalRecordComparison = ns.GetMaxLevelRecordComparison(content.currentReachedLevel)
    local finalComparison = ns.GetFinalLevelRecordComparison(content.currentReachedLevel)
    content.finalRecordComparison = finalComparison
    if not content.currentLevelPlayedTime and finalComparison then
        content.currentLevelPlayedTime = finalComparison.seconds
    end
    content.recordStartAge = effectAge
    render.UpdateLevelTime()
    ns.RefreshPopupLayout()
    render.QueueLevelUpScreenshot(.15)
end

local function ShowLevelUpImpl(currentLevel, statChanges, trainerAbilities, unlearnedWeaponSkills, timePlayedThisLevel, warlockPetAbilities, milestone, previousFastest, secondaryStats, cataloguePreview)
    local db = ns.db or {}
    if db.enabled == false then return end
    trainerAbilities = ns.FilterLevelUpTrainingAbilities(trainerAbilities)

    local speed = Speed()

    content.isMilestone = milestone == true

    -- Hide the previous portrait before refreshing textures and anchors.
    portraitPreparing = true
    content.portraitArtwork:Hide()
    if content.playerModel then content.playerModel:SetAlpha(0); content.playerModel:Hide() end
    content:SetAlpha(0)
    content.currentTrainerAbilities = trainerAbilities or {}
    content.currentWarlockPetAbilities = ns.SupportsTrainerData() and warlockPetAbilities or {}
    --@do-not-package@
    -- SSTEST: local screenshot presentation only.
    if content.screenshotPreview and content.screenshotPreview.grimoires then
        content.currentWarlockPetAbilities = warlockPetAbilities or {}
    end
    --@end-do-not-package@
    ApplyPopupWidth()
    frame:SetScale(ns.GetPopupScale())
    EnsureAllTextGlows()
    ns.RefreshClassIcon()
    content.currentReachedLevel = currentLevel
    render.PrepareLevelTimeline(currentLevel, content.currentTrainerAbilities,
        previewState.active and not (content.replayRecord or cataloguePreview), content.replayRecord and content.replayRecord.timeline)
    ApplyToTextLayers(content.levelText, "SetText", content.levelRangeStart
        and ns.L("Level %d - %d", content.levelRangeStart, currentLevel) or ns.L("Level %d", currentLevel))
    render.RefreshLevelTextSize()

    render.statPages = nil
    content.statPage = "primary"
    ApplyToTextLayers(content.statsHeader, "SetText", ns.L("Stats Gained"))
    content.secondaryStatChanges = db.showSecondaryStats and ns.FilterSecondaryStatGains(secondaryStats) or nil
    if content.secondaryStatChanges and #content.secondaryStatChanges == 0 then content.secondaryStatChanges = nil end
    content.statPageRowCount = content.secondaryStatChanges and math.max(1, #ns.FilterRelevantStats(statChanges or {})) or nil
    content.currentStatChanges = statChanges or {}
    local statCount = UpdateStatLines(content.currentStatChanges)
    -- Measure the new rows before showing the frame to avoid a one-frame width jump.
    ApplyPopupWidth()

    content.currentLevelPlayedTime, content.previousFastestLevelTime = timePlayedThisLevel, previousFastest
    render.UpdateLevelTime()

    content.currentWarlockPetAbilities = warlockPetAbilities or {}
    render.UpdateTrainerAbilityIcons(trainerAbilities or {})
    render.UpdateWarlockPetAbilityIcons(warlockPetAbilities or {})
    UpdateWeaponSkillText(unlearnedWeaponSkills or {})

    PositionSections()
    LayoutFrame(statCount)
    ns.RefreshPortraitGeometry(true)
    render.RefreshPlayerModelLayout()

    BuildEntranceTimeline()
    bgFade:SetDuration(BASE_BG_FADE_DURATION / speed)

    bgAnim:Stop()
    bgAnim:Play()

    ns.PositionFrame(frame)

    frame:SetAlpha(1) -- undo any leftover fade-out alpha from a previous close
    if frame.fadeOutGroup:IsPlaying() then
        frame.fadeOutGroup:Stop()
    end
    RefreshCloseButtonLabel()
    ns.ApplyFrameLock(ns.db.lockFramePosition)
    ns.ApplyClickThrough(ns.db.clickThrough)
    -- Reset the previous popup's effect clock and portrait alpha before Show.
    local entranceDuration = entranceTimeline.finish
    StartVisualEffects()
    content:SetAlpha(1)
    frame:Show()
    portraitPreparing = false
    render.RefreshSkillRevealGlyph()
    ns.PlayAnimationSound("fadeIn")
    -- Arm cleanup before optional effects or sound can fail.
    local duration = db.duration or 7
    local lifetime = entranceDuration + (content.portraitLoadTest and math.max(duration, 3) or duration)
    render.popupLifetime = lifetime
    if content.secondaryStatChanges and #content.secondaryStatChanges > 0 then
        local split = ns.GetSecondaryStatStartPercent() / 100
        local halfDuration = (db.duration or 7) * split
        local secondaryDuration = (db.duration or 7) * (1 - split)
        local animationLength = (BASE_STAT_SLIDE_DURATION + BASE_STAT_STAGGER_BASE
            + math.max(0,#content.secondaryStatChanges-1)*BASE_STAT_STAGGER_STEP + 1)/Speed()
        render.statPages = {phase = "waiting", holdAge = 0, halfDuration = halfDuration,
            animationScale = math.min(1, math.min(halfDuration, secondaryDuration) / animationLength),
            lastAge = 0}
    end
    ScheduleFadeOut(lifetime)
    ns.RefreshLevelTimeline()
    render.QueueLevelUpScreenshot(entranceDuration + .15)
    UpdateVisualEffects()

    local soundOK, soundError = xpcall(function() ns.PlayLevelUpSound(false, previewState.active) end, ns.CaptureErrorTrace)
    if not soundOK then
        ns.RecordError("sound", "level_up_playback_failed", {
            source = previewState.active and "preview" or "level_up", level = currentLevel,
        }, soundError)
    end
end

function ns.ShowLevelUp(currentLevel, statChanges, trainerAbilities, unlearnedWeaponSkills, timePlayedThisLevel, warlockPetAbilities, isPreview, milestonePreview, previousFastest, maxLevelPreview, pacePreview, rangeStart, secondaryStats, replayRecord, portraitTest, weatherTest, cataloguePreview, guildComparison)
    ns.EnsureDatabase()
    -- Reusing a visible frame does not fire OnHide, so explicitly finish an
    -- interrupted drag before replacing its content and input state.
    if render.dragging then frame:GetScript("OnDragStop")(frame)
    else frame:StopMovingOrSizing() end
    local wasFormPreview = ns.GetPortraitPreviewTuning() ~= nil
    render.screenshotRequest = nil
    render.screenshotCaptured = false
    ns.SetClosingClickThrough(false)
    hideToken = hideToken + 1
    render.CancelHideTimer()
    if frame.fadeOutGroup:IsPlaying() then frame.fadeOutGroup:Stop() end
    render.CancelClosing()
    content.replayRecord = replayRecord
    render.ResetSkillReveals()
    content.guildRecordFixed = isPreview == true
    content.guildRecordComparison = guildComparison or replayRecord and replayRecord.guildComparison
        or not isPreview and ns.GetGuildLevelCelebration and ns.GetGuildLevelCelebration(currentLevel, timePlayedThisLevel) or nil
    content.portraitLoadTest = isPreview and portraitTest or nil
    if type(content.portraitLoadTest) == "table" and content.portraitLoadTest.druidForm and not content.portraitLoadTest.tuning then
        content.portraitLoadTest.tuning = ns.DefaultDruidPortraitSettings(content.portraitLoadTest.displayID, content.portraitLoadTest.formID)
    end
    content.weatherTest = isPreview and weatherTest or nil
    --@do-not-package@
    -- SSTEST: local screenshot presentation only.
    ---@type {kind: string, weapons: boolean, grimoires: boolean, costs: boolean}|nil
    local screenshotRequest = ns.screenshotPreviewRequest
    content.screenshotPreview = isPreview and screenshotRequest or nil
    --@end-do-not-package@
    content.totalRecordComparison = isPreview == true and type(pacePreview) == "table" and pacePreview.total
        or replayRecord and replayRecord.totalComparison
        or not isPreview and ns.GetMaxLevelRecordComparison(currentLevel) or nil
    content.finalRecordComparison = isPreview == true and type(pacePreview) == "table" and pacePreview.finalInterval
        or replayRecord and replayRecord.finalComparison
        or not isPreview and ns.GetFinalLevelRecordComparison(currentLevel) or nil
    content.recordStartAge = nil
    content.pacePreview = isPreview == true and (pacePreview == true or type(pacePreview) == "table")
    ResetPreviewState(isPreview)
    local level = tonumber(currentLevel)
    rangeStart = tonumber(rangeStart)
    content.levelRangeStart = rangeStart and level and rangeStart >= 1 and rangeStart % 1 == 0 and rangeStart < level - 1 and rangeStart or nil
    content.isMaxLevel = level ~= nil and level == ns.GetLevelCap() and (not isPreview or maxLevelPreview == true)
    -- Only level-specific previews opt into the milestone check.
    local milestone = (not isPreview or milestonePreview == true) and level and level > 0
        and (content.isMaxLevel or ns.IsMilestoneLevel(level, content.levelRangeStart))
    if isPreview and replayRecord and type(replayRecord.milestone) == "boolean" then
        milestone = replayRecord.milestone
    end
    --@do-not-package@
    -- SSTEST: local screenshot presentation only.
    if content.screenshotPreview then
        content.isMaxLevel = content.screenshotPreview.kind == "max"
        milestone = content.screenshotPreview.kind ~= "normal"
    end
    --@end-do-not-package@
    -- Save the event before optional presentation work can fail or invoke
    -- Replay. A partially displayed popup must not leave the previous level.
    local replaySnapshot
    if not isPreview then
        replaySnapshot = ns.SaveLevelUpReplay({level = currentLevel, stats = statChanges, abilities = trainerAbilities,
            weapons = unlearnedWeaponSkills, seconds = timePlayedThisLevel, pets = warlockPetAbilities,
            previousFastest = previousFastest, rangeStart = rangeStart, secondary = secondaryStats,
            guildComparison = content.guildRecordComparison, totalComparison = content.totalRecordComparison,
            finalComparison = content.finalRecordComparison,
            milestone = milestone == true, maximum = content.isMaxLevel == true})
    end
    local perf = ns.PerfStart("popup_prepare")
    local ok, err = xpcall(function()
        ShowLevelUpImpl(currentLevel, statChanges, trainerAbilities, unlearnedWeaponSkills, timePlayedThisLevel,
            warlockPetAbilities, milestone, previousFastest, secondaryStats, cataloguePreview)
        if replaySnapshot then
            replaySnapshot.timeline = ns.CopyValue(render.GetLevelTimelineReplay())
            replaySnapshot.timeToCap = content.isMaxLevel and ns.GetTimeToMaxLevel() or nil
        end
    end, ns.CaptureErrorTrace)
    ns.PerfEnd(perf)
    if (wasFormPreview or ns.GetPortraitPreviewTuning()) and ns.optionsPanel and ns.optionsPanel:IsShown() and ns.RefreshOptionsPanel then
        ns.RefreshOptionsPanel()
    end
    if not ok then
        ns.RecordError("popup", "render_failed", {
            source = isPreview and "preview" or "level_up", level = currentLevel, fromLevel = rangeStart,
            milestone = milestone, maximum = content.isMaxLevel,
        }, err)
    end
end
