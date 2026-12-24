local ADDON_NAME, ns = ...

-- Register a cheap settings shell after saved settings load. Controls and text
-- measurements are deferred until the first actual opening of this panel.
local PANEL_NAME = "GnomeLevelUp"
local panel, registeredWith

local testWatermarkPath

-- Keep each artwork's original aspect ratio while using the same display height.
local WATERMARK_DIMENSIONS = {
    ["options-watermark"] = { width = 235, height = 400 },
    ["options-watermark-h"] = { width = 287, height = 400 },
    ["options-watermark-wv"] = { width = 263, height = 450 },
    ["options-watermark-forever"] = { width = 379, height = 400 },
}
local WATERMARK_HEIGHT = 300
local OPTIONS_WATERMARK_BOTTOM = 26

local function GetWatermarkName(texturePath)
    return texturePath and texturePath:match("([^\\/]+)$")
end

local function SizeWatermark(watermark, texturePath)
    local dimensions = WATERMARK_DIMENSIONS[GetWatermarkName(texturePath)]
        or WATERMARK_DIMENSIONS["options-watermark"]
    watermark:SetSize(WATERMARK_HEIGHT * dimensions.width / dimensions.height, WATERMARK_HEIGHT)
end

local function CropOptionsWatermark(watermark, footerHeight)
    local bottom = math.max(OPTIONS_WATERMARK_BOTTOM, footerHeight)
    local visibleHeight = math.max(0, WATERMARK_HEIGHT - (bottom - OPTIONS_WATERMARK_BOTTOM))
    watermark:SetHeight(visibleHeight)
    watermark:SetTexCoord(0, 1, 0, visibleHeight / WATERMARK_HEIGHT)
    watermark:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -24, bottom)
end

local function GetSeasonalWatermark()
    local today = date("*t")

    if today.month == 10 then
        if today.day == 31 then
            return nil
        end
        return "Interface\\AddOns\\GnomeLevelUp\\Textures\\options-watermark-h"
    elseif today.month == 11 then
        return "Interface\\AddOns\\GnomeLevelUp\\Textures\\options-watermark-forever"
    elseif today.month == 12 then
        return "Interface\\AddOns\\GnomeLevelUp\\Textures\\options-watermark-wv"
    end

    return "Interface\\AddOns\\GnomeLevelUp\\Textures\\options-watermark"
end

function ns.RefreshOptionsWatermark(watermark)
    local texturePath = testWatermarkPath or GetSeasonalWatermark()
    if texturePath then
        SizeWatermark(watermark, texturePath)
        watermark:SetTexture(texturePath)
        if watermark.gluFooterHeight then CropOptionsWatermark(watermark, watermark.gluFooterHeight) end
        watermark:SetAlpha(0.40)
        watermark:Show()
    else
        watermark:Hide()
    end
end

function ns.SetOptionsWatermarkTest(fileName)
    if type(fileName) ~= "string" then return false end
    fileName = fileName:match("^%s*(.-)%s*$")
    if fileName == "" or fileName:lower() == "clear" then
        testWatermarkPath = nil
    else
        if fileName:find("[\\/]") then return false end
        fileName = fileName:gsub("%.[tT][gG][aA]$", "")
        if fileName == "" or not fileName:match("^[%w_.%-]+$") then return false end
        testWatermarkPath = "Interface\\AddOns\\GnomeLevelUp\\Textures\\" .. fileName
    end
    if panel and panel.gluWatermark then ns.RefreshOptionsWatermark(panel.gluWatermark) end
    if ns.RefreshControllerOptionsWatermark then ns.RefreshControllerOptionsWatermark() end
    return true
end

local function SetMenuItemFont(item, name, path)
    if not path then return end
    local font = _G[name] or CreateFont(name)
    if font:SetFont(path, 13, "") ~= false then item.fontObject = font end
end

local function BuildOptions()
    if panel.gluOptionsBuilt then return end

    local LEFT = 16
    local CONTROL_X = 160
    local APPEARANCE_SHIFT = 50
    local WHITE_COLOR = { 1, 1, 1 }
    local BLACK_COLOR = { 0, 0, 0 }

    local FONT_CHOICES = {
        { value = ns.DEFAULT_FONT_PATH, label = "Default font", previewFont = ns.DEFAULT_FONT_PATH },
        { value = "Fonts\\ARIALN.TTF",    label = "Arial Narrow", previewFont = "Fonts\\ARIALN.TTF" },
        { value = "Fonts\\SKURRI.TTF",    label = "Skurri", previewFont = "Fonts\\SKURRI.TTF" },
        { value = "Fonts\\MORPHEUS.TTF",  label = "Morpheus", previewFont = "Fonts\\MORPHEUS.TTF" },
    }

    -- LibSharedMedia is optional; use it when another addon has registered fonts.
    local function AddSharedMediaFonts()
        if not LibStub then return end
        local ok, media = pcall(LibStub, "LibSharedMedia-3.0", true)
        if not ok or not media or not media.List or not media.Fetch then return end
        for _, name in ipairs(media:List("font") or {}) do
            local path = media:Fetch("font", name)
            if path and path ~= "" then
                FONT_CHOICES[#FONT_CHOICES + 1] = {
                    value = path,
                    label = ns.GetThemeFontLabel(path) or name,
                    previewFont = path,
                }
            end
        end
    end
    AddSharedMediaFonts()

    -- The panel is registered with either the modern or legacy settings API below.

    local controllerOptionsButton
    local controllerLauncherOwner
    local controllerLauncherBound = false
    local refreshControllerOpenGlyph
    local lastControllerActive, lastControllerGlyphStyle
    local controllerPollElapsed = 0

    local function RefreshControllerOptionsButton()
        if not controllerOptionsButton then return end
        local active = ns.IsControllerUIActive()
        active = active == true
        local glyphStyle = ns.db and ns.db.controllerGlyphStyle
        if active ~= lastControllerActive then controllerOptionsButton:SetShown(active) end
        if active ~= lastControllerActive or glyphStyle ~= lastControllerGlyphStyle then
            if refreshControllerOpenGlyph then refreshControllerOpenGlyph(active) end
        end
        lastControllerActive, lastControllerGlyphStyle = active, glyphStyle
        if active then
            local inCombat = type(InCombatLockdown) == "function" and InCombatLockdown()
            if not inCombat and controllerLauncherOwner and type(SetOverrideBindingClick) == "function" then
                if not controllerLauncherOwner:IsShown() then controllerLauncherOwner:Show() end
                local expected = "CLICK " .. (controllerOptionsButton:GetName() or "") .. ":LeftButton"
                local current
                if type(GetBindingAction) == "function" then
                    local ok, value = pcall(GetBindingAction, "PAD1", true)
                    if ok then current = value end
                end
                if current ~= expected then
                    local ok = pcall(SetOverrideBindingClick, controllerLauncherOwner, true,
                        "PAD1", controllerOptionsButton:GetName(), "LeftButton")
                    controllerLauncherBound = ok
                end
            end
        elseif controllerLauncherBound then
            -- Retry after combat rather than losing track of a live binding.
            if type(InCombatLockdown) == "function" and InCombatLockdown() then return end
            if controllerLauncherOwner and type(ClearOverrideBindings) == "function"
                and not (type(InCombatLockdown) == "function" and InCombatLockdown()) then
                pcall(ClearOverrideBindings, controllerLauncherOwner)
            end
            if controllerLauncherOwner then controllerLauncherOwner:Hide() end
            controllerLauncherBound = false
        end
    end

    local watermark = panel:CreateTexture(nil, "BACKGROUND")
    watermark:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -24, OPTIONS_WATERMARK_BOTTOM)
    watermark:SetAlpha(0.40)
    panel.gluWatermark = watermark
    local function RefreshSeasonalWatermark() ns.RefreshOptionsWatermark(watermark) end

    RefreshSeasonalWatermark()

    local chrome = CreateFrame("Frame", nil, panel)
    chrome:SetPoint("TOPLEFT", panel, "TOPLEFT", 4, -8)
    chrome:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -28, -8)
    -- Fixed navigation must win mouse hit testing over the scroll child.
    chrome:SetFrameLevel(panel:GetFrameLevel() + 30)
    chrome:EnableMouse(true)
    panel.gluOptionsChrome = chrome

    local body, optionsScroll
    do
        local ok, scroll = pcall(CreateFrame, "ScrollFrame", "GnomeLevelUpOptionsScroll", panel, "UIPanelScrollFrameTemplate")
        if ok and scroll then
            optionsScroll = scroll
            scroll:SetPoint("TOPLEFT", panel, "TOPLEFT", 4, -8)
            scroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -28, 8)
            body = CreateFrame("Frame", nil, scroll)
            body:SetSize(560, 900)
            scroll:SetScrollChild(body)
        else
            body = panel
        end
    end

    -- Create the launcher under its final fixed header. Reparenting it later can
    -- leave it outside Forever's controller focus group.
    controllerOptionsButton = CreateFrame(
        "Button", "GnomeLevelUpControllerOptionsLauncher", chrome, "UIPanelButtonTemplate")
    controllerOptionsButton:SetSize(240, 26)
    controllerOptionsButton:SetPoint("TOPRIGHT", body, "TOPRIGHT", -8, -8)
    controllerOptionsButton:SetText(ns.L("Open Controller Options"))
    controllerOptionsButton:SetScript("OnClick", function()
        if ns.OpenControllerOptionsWhenFree then ns.OpenControllerOptionsWhenFree() end
    end)
    controllerOptionsButton:Hide()
    controllerLauncherOwner = CreateFrame("Frame", "GnomeLevelUpControllerLauncherBindings", UIParent)
    controllerLauncherOwner:Hide()

    local controllerOpenGlyph = controllerOptionsButton:CreateTexture(nil, "ARTWORK")
    controllerOpenGlyph:SetSize(24, 24)
    controllerOpenGlyph:SetPoint("RIGHT", controllerOptionsButton, "LEFT", -6, 0)
    local controllerOpenGlyphText = controllerOptionsButton:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    controllerOpenGlyphText:SetSize(24, 24)
    controllerOpenGlyphText:SetPoint("RIGHT", controllerOptionsButton, "LEFT", -6, 0)
    controllerOpenGlyphText:SetJustifyH("CENTER")
    controllerOpenGlyphText:SetJustifyV("MIDDLE")
    controllerOpenGlyphText:SetTextColor(1, 1, 1, 1)
    refreshControllerOpenGlyph = function(active)
        if not active or not ns.db or ns.db.controllerGlyphStyle == "none" then
            controllerOpenGlyph:Hide()
            controllerOpenGlyphText:Hide()
            return
        end
        local style = ns.db.controllerGlyphStyle
        local applied = ns.ApplyControllerGlyph(controllerOpenGlyph, "select", style)
        if applied then
            controllerOpenGlyphText:Hide()
            controllerOpenGlyph:Show()
        else
            controllerOpenGlyph:Hide()
            controllerOpenGlyphText:SetText(style == "playstation" and "X" or "A")
            controllerOpenGlyphText:Show()
        end
    end

    local refreshers = {}
    local y = -16
    local sections = {}
    local currentSection
    local function AddRefresher(refresh, area)
        refreshers[#refreshers + 1] = {refresh = refresh, area = area or currentSection and currentSection.key}
    end

    -- Row IDs preserve control order; measured cells handle wrapping and visibility.
    local optionLayout = ns.CreateOptionsLayout(body)
    local footer = CreateFrame("Frame", nil, panel)
    footer:SetPoint("BOTTOMLEFT", panel, "BOTTOMLEFT", 4, 0)
    footer:SetFrameLevel(panel:GetFrameLevel() + 30)
    footer:EnableMouse(true)
    do
        local separator = footer:CreateTexture(nil, "OVERLAY")
        separator:SetColorTexture(0, 0, 0, 0.5)
        separator:SetPoint("TOPLEFT", footer, "TOPLEFT")
        separator:SetPoint("TOPRIGHT", footer, "TOPRIGHT")
        separator:SetHeight(2)
    end
    local footerLayout = ns.CreateOptionsLayout(footer, 0)
    footerLayout.topPadding = function() return 12 end
    footerLayout.bottomPadding = 0
    footerLayout.columnCount = function() return 4 end
    local optionTabs = ns.CreateOptionsTabs(panel, chrome, optionsScroll, optionLayout)
    function ns.SelectOptionsTab(key) return optionTabs:Select(key) end
    local IsForeverMode = ns.SupportsTrainerData
    local trainerOnlyControls = {
        ["Check trainer lists for catalogue changes"] = true,
        ["Export trainer report"] = true,
        ["Automatically save trainer data"] = true,
        ["Show unlearned weapon skills"] = true,
        ["Show learning costs"] = true,
        ["Show Warlock pet abilities"] = true,
        ["Show Hunter pet abilities"] = true,
        ["Show saved Beast Training skills"] = true,
        ["Filter grimoires by active pet"] = true,
        ["Clear trainer cache"] = true,
        ["Refresh Cache Status"] = true,
    }
    local function LayoutCell(kind, rowY, x, label, control, widgets, debugOnly, extra)
        local cell = extra or {}
        cell.kind, cell.y, cell.x = kind, rowY, x
        cell.label, cell.control = label, control
        cell.section, cell.debugOnly = currentSection, debugOnly
        local helpLabel = cell.optionLabel or (label and label:GetText()) or (control and control.GetText and control:GetText())
        if helpLabel then
            cell.optionKey = cell.optionKey or ns.GetOptionKey(helpLabel)
            cell.isAvailable = cell.isAvailable or ns.GetOptionAvailability(cell.optionKey)
            local extras = {}
            for _, widget in ipairs(widgets) do
                local textRegion = widget == label or widget == cell.value
                    or widget.GetObjectType and widget:GetObjectType() == "FontString"
                local owner = ns.BindOptionTooltip(widget, helpLabel, textRegion)
                if owner and owner ~= widget then extras[#extras + 1] = owner end
            end
            for _, owner in ipairs(extras) do widgets[#widgets + 1] = owner end
            if kind == "dropdown" and control then
                local name = control:GetName()
                if name then
                    local button = ns.BindOptionTooltip(_G[name .. "Button"], helpLabel)
                    if button then button.gluHelpCell = cell end
                end
            end
        end
        local layout = control and control:GetParent() == footer and footerLayout or optionLayout
        if layout == footerLayout then cell.section = nil end
        return layout:Replace(widgets, cell)
    end
    local function TrackElement(element, x, rowY, debugOnly)
        if not element then return end
        local text = element:GetObjectType() == "FontString"
        return LayoutCell(text and "text" or "widget", rowY, x,
            text and element or nil, text and nil or element, { element }, debugOnly)
    end
    local function ReflowSections()
        optionLayout:Reflow()
        if not optionLayout.defer then ns.RefreshOptionTooltip() end
    end

    -- Section headers share the same vertical rhythm as the controls beneath them.
    local function AddSectionHeader(text, key)
        text = ns.L(text)
        y = y - 6
        local headerY = y
        local section = {
            key = key or text:lower():gsub("[^%w]+", "_"),
            title = text,
            headerY = headerY,
            collapsed = ns.db and ns.db.collapsedSections and ns.db.collapsedSections[key or text:lower():gsub("[^%w]+", "_")] == true,
        }
        sections[#sections + 1] = section
        currentSection = section

        local header = CreateFrame("Button", nil, body)
        header:SetSize(520, 26)
        header:SetPoint("TOPLEFT", body, "TOPLEFT", LEFT - 4, headerY + 4)
        header:SetHighlightTexture("Interface\\Buttons\\UI-Listbox-Highlight", "ADD")
        section.header = header
        TrackElement(header, LEFT - 4, headerY + 4)

        local fs = body:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        fs:SetPoint("LEFT", header, "LEFT", 4, 0)
        fs:SetText((section.collapsed and "[+] " or "[-] ") .. text)
        section.label = fs
        header:SetScript("OnClick", function()
            section.collapsed = not section.collapsed
            ns.db.collapsedSections[section.key] = section.collapsed or nil
            fs:SetText((section.collapsed and "[+] " or "[-] ") .. text)
            ReflowSections()
        end)
        LayoutCell("header", headerY, LEFT, fs, header, { header, fs })
        y = y - 30
    end

    local function AddLabel(text, rowY, x, debugOnly, debugRowY, debugRowHeight)
        text = ns.L(text)
        local fs = body:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        fs:SetPoint("TOPLEFT", body, "TOPLEFT", x or LEFT, rowY - 5)
        fs:SetWidth(140)
        fs:SetWordWrap(true)
        fs:SetText(text)
        LayoutCell("text", rowY, x or LEFT, fs, nil, { fs }, debugOnly)
        return fs
    end

    local function AddButton(text, width, x, rowY, onClick, debugOnly, debugRowY, debugRowHeight, parent)
        local body = parent or body
        local trainerOnly = trainerOnlyControls[text]
        text = ns.L(text)
        local btn = CreateFrame("Button", nil, body, "UIPanelButtonTemplate")
        btn:SetSize(width, 22)
        btn:SetText(text)
        btn:SetPoint("TOPLEFT", body, "TOPLEFT", x, rowY)
        btn:SetScript("OnClick", onClick)
        LayoutCell("button", rowY, x, nil, btn, { btn }, debugOnly, { preferredWidth = width })
        if trainerOnly then btn.gluOptionsCell.isVisible = IsForeverMode end
        return btn
    end

    local function OpenColorPicker(color, onChange, alpha)
        local r, g, b = color[1], color[2], color[3]
        local revision = ns.colorPaletteRevision
        local function apply(nr, ng, nb, na)
            if ns.colorPaletteRevision == revision then onChange(nr, ng, nb, na) end
        end
        local function swatchFunc()
            local nr, ng, nb = ColorPickerFrame:GetColorRGB()
            local na = alpha
            if alpha ~= nil then
                if ColorPickerFrame.GetColorAlpha then
                    na = ColorPickerFrame:GetColorAlpha()
                else
                    local opacitySlider = rawget(_G, "OpacitySliderFrame")
                    if opacitySlider and type(opacitySlider.GetValue) == "function" then
                        na = 1 - opacitySlider:GetValue()
                    end
                end
            end
            apply(nr, ng, nb, na)
        end
        local function cancelFunc()
            apply(r, g, b, alpha)
        end
        if ColorPickerFrame.SetupColorPickerAndShow then
            ColorPickerFrame:SetupColorPickerAndShow({
                r = r, g = g, b = b, hasOpacity = alpha ~= nil, opacity = alpha,
                opacityFunc = alpha ~= nil and swatchFunc or nil,
                swatchFunc = swatchFunc, cancelFunc = cancelFunc,
            })
        else
            ColorPickerFrame.hasOpacity = alpha ~= nil
            ColorPickerFrame.opacity = alpha ~= nil and (1 - alpha) or nil
            ColorPickerFrame.opacityFunc = alpha ~= nil and swatchFunc or nil
            ColorPickerFrame.func = swatchFunc
            ColorPickerFrame.cancelFunc = cancelFunc
            ColorPickerFrame.previousValues = { r = r, g = g, b = b }
            ColorPickerFrame:SetColorRGB(r, g, b)
            ColorPickerFrame:Hide()
            ColorPickerFrame:Show()
        end
    end

    local function AddStepper(labelText, formatValue, getValue, adjust, debugOnly, debugRowY, debugRowHeight, leftOverride, controlXOverride, rowYOverride, isAvailable)
        local rowY = rowYOverride or y
        local left = leftOverride or LEFT
        local controlX = controlXOverride or CONTROL_X
        local trackedRowY = debugRowY or rowY
        local label = AddLabel(labelText, rowY, left, debugOnly, trackedRowY, debugRowHeight)
        local valueText = body:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        valueText:SetPoint("TOPLEFT", body, "TOPLEFT", controlX + 30, rowY - 5)
        valueText:SetWidth(60)
        valueText:SetJustifyH("CENTER")
        TrackElement(valueText, controlX + 30, rowY - 5, debugOnly)
        local minus, plus
        local function refresh()
            valueText:SetText(formatValue(getValue()))
            if isAvailable then
                local enabled = isAvailable()
                minus:SetEnabled(enabled); plus:SetEnabled(enabled)
                local shade = enabled and 1 or .45
                label:SetTextColor(shade, shade, shade)
                valueText:SetTextColor(shade, shade, shade)
            end
            ReflowSections()
        end
        minus = AddButton("-", 24, controlX, rowY, function()
            adjust(-1)
            refresh()
        end, debugOnly, trackedRowY, debugRowHeight)
        plus = AddButton("+", 24, controlX + 96, rowY, function()
            adjust(1)
            refresh()
        end, debugOnly, trackedRowY, debugRowHeight)
        local cell = LayoutCell("stepper", rowY, left, label, nil, { label, valueText, minus, plus }, debugOnly,
            { value = valueText, minus = minus, plus = plus, optionLabel = labelText, isAvailable = isAvailable })
        AddRefresher(refresh, debugOnly and "debug" or nil)
        if not rowYOverride then y = y - 34 end
        return refresh, cell
    end

    local function AddNumericOption(key, left, controlX, rowY)
        local setting = ns.OPTION_SETTINGS[key]
        return AddStepper(setting.label, setting.format, setting.get,
            function(direction) ns.AdjustNumericOption(key, direction) end,
            nil, nil, nil, left, controlX, rowY, setting.isAvailable)
    end

    local dropdownCount = 0

    local function AddDropdown(labelText, choices, getCurrent, onSelect, rowYOverride, widthOverride, leftOverride, controlXOverride, debugOnly, debugRowHeight)
        dropdownCount = dropdownCount + 1
        local rowY = rowYOverride or y
        local labelX = leftOverride or LEFT
        local controlX = controlXOverride or CONTROL_X
        local label = AddLabel(labelText, rowY, labelX, debugOnly, rowY, debugRowHeight)
        local dd = CreateFrame("Frame", "GnomeLevelUpDropdown" .. dropdownCount, body, "UIDropDownMenuTemplate")
        dd:SetPoint("TOPLEFT", body, "TOPLEFT", controlX - 16, rowY + 2)
        TrackElement(dd, controlX - 16, rowY + 2, debugOnly)
        UIDropDownMenu_SetWidth(dd, widthOverride or 190)

        local function GetChoiceLabel(value)
            local menuChoices = type(choices) == "function" and choices() or choices
            for i, c in ipairs(menuChoices) do
                if c.value == value then return ns.LocalizeChoiceLabel(c), c.fontLocale end
            end
            if labelText == "Sound" and value == "CUSTOM" then return ns.L("Custom sound file") end
            if value == "NONE" then return ns.L("None") end
            return menuChoices[1] and ns.LocalizeChoiceLabel(menuChoices[1]) or ns.L("None")
        end

        local function refresh()
            local text, locale = GetChoiceLabel(getCurrent())
            local caption = dd.Text or _G[dd:GetName() .. "Text"]
            if caption then caption.gluTextLocale = locale end
            UIDropDownMenu_SetText(dd, text)
            local cell = dd.gluOptionsCell
            if cell and cell.isAvailable then
                local enabled = cell.isAvailable()
                if enabled then UIDropDownMenu_EnableDropDown(dd) else UIDropDownMenu_DisableDropDown(dd) end
                label:SetTextColor(enabled and 1 or .45, enabled and 1 or .45, enabled and 1 or .45)
            end
        end

        UIDropDownMenu_Initialize(dd, function(_, level)
            if not ns.db then return end
            local menuChoices = type(choices) == "function" and choices() or choices
            for i, c in ipairs(menuChoices) do
                if c.separatorBefore then
                    local divider = UIDropDownMenu_CreateInfo()
                    divider.disabled, divider.isTitle, divider.notCheckable = true, true, true
                    divider.isUninteractable = true
                    divider.iconOnly = true
                    divider.icon = "Interface\\Common\\UI-TooltipDivider-Transparent"
                    divider.iconInfo = {tCoordLeft = 0, tCoordRight = 1, tCoordTop = 0, tCoordBottom = 1,
                        tSizeX = 0, tSizeY = 8, tFitDropDownSizeX = true}
                    UIDropDownMenu_AddButton(divider, level)
                end
                local menuItem = UIDropDownMenu_CreateInfo()
                menuItem.text = ns.LocalizeChoiceLabel(c)
                menuItem.checked = (getCurrent() == c.value)
                local fontPath = c.previewFont and ns.GetPopupFontPath(c.previewFont)
                    or ns.GetLocaleFontPath(c.fontLocale)
                SetMenuItemFont(menuItem, dd:GetName() .. "FontChoice" .. i, fontPath)
                menuItem.func = function()
                    local available = dd.gluOptionsCell.isAvailable
                    if available and not available() then return end
                    -- Handlers that refresh their own controls can skip this second refresh.
                    if onSelect(c.value) ~= false then refresh() end
                    CloseDropDownMenus()
                    ReflowSections()
                end
                UIDropDownMenu_AddButton(menuItem, level)
            end
        end)

        LayoutCell("dropdown", rowY, labelX, label, dd, { label, dd }, debugOnly,
            { preferredWidth = widthOverride or 180, optionLabel = labelText })
        AddRefresher(refresh, debugOnly and "debug" or nil)
        if not rowYOverride then y = y - 36 end
        return refresh, dd, label
    end

    local function AddCheckbox(labelText, getValue, setValue, xOverride, rowYOverride, debugOnly, debugRowHeight, debugRowY, parent)
        local body = parent or body
        local setting = ns.OPTION_SETTINGS_BY_LABEL[labelText]
        if setting and not setting.step then getValue, setValue = setting.get, setting.set end
        local trainerOnly = trainerOnlyControls[labelText]
        local optionKey = setting and setting.key or ns.GetOptionKey(labelText)
        local isAvailable = ns.GetOptionAvailability(optionKey)
        labelText = ns.L(labelText)
        local rowY = rowYOverride or y
        local left = xOverride or LEFT
        local cb
        for _, template in ipairs({ "UICheckButtonTemplate", "InterfaceOptionsCheckButtonTemplate" }) do
            local ok, made = pcall(CreateFrame, "CheckButton", nil, body, template)
            if ok and made then cb = made break end
        end
        if not cb then
            cb = CreateFrame("CheckButton", nil, body)
            cb:SetNormalTexture("Interface\\Buttons\\UI-CheckBox-Up")
            cb:SetPushedTexture("Interface\\Buttons\\UI-CheckBox-Down")
            cb:SetHighlightTexture("Interface\\Buttons\\UI-CheckBox-Highlight", "ADD")
            cb:SetCheckedTexture("Interface\\Buttons\\UI-CheckBox-Check")
        end
        cb:SetSize(26, 26)
        cb:SetPoint("TOPLEFT", body, "TOPLEFT", left - 2, rowY + 2)
        TrackElement(cb, left - 2, rowY + 2, debugOnly)
        cb:SetScript("OnClick", function(self)
            if isAvailable and not isAvailable() then self:SetChecked(getValue() and true or false); return end
            setValue(self:GetChecked() and true or false)
            if labelText == ns.L("Classic Mode") then ns.QueueOptionsRefresh() end
            ns.RefreshOptionTooltip()
        end)
        local fs = body:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        fs:SetPoint("LEFT", cb, "RIGHT", 4, 0)
        fs:SetWidth((labelText == ns.L("Lock Location") and 118)
            or (labelText == ns.L("Compact Layout") and 138)
            or (labelText == ns.L("Suspend Preview") and 205) or 230)
        fs:SetWordWrap(true)
        fs:SetText(labelText)
        LayoutCell("checkbox", rowY, left, fs, cb, { fs, cb }, debugOnly)
        if trainerOnly then cb.gluOptionsCell.isVisible = IsForeverMode end
        AddRefresher(function()
            local allowed = not isAvailable or isAvailable()
            cb:SetChecked(getValue() and true or false)
            cb:SetEnabled(allowed)
            fs:SetTextColor(allowed and 1 or .45, allowed and 1 or .45, allowed and 1 or .45)
        end, parent == footer and "footer" or debugOnly and "debug" or nil)
        if not rowYOverride then y = y - 32 end
        return cb, fs, rowY
    end

    local function AddSettingCheckbox(key, ...)
        local setting = ns.OPTION_SETTINGS[key]
        return AddCheckbox(setting.label, setting.get, setting.set, ...)
    end

    local function AddCheckboxPair(first, second, firstX, secondX)
        local rowY = y
        local firstCheck, firstLabel = AddCheckbox(first[1], first[2], first[3], firstX or LEFT, rowY)
        local secondCheck, secondLabel = AddCheckbox(second[1], second[2], second[3], secondX or (LEFT + 270), rowY)
        y = y - 32
        return firstCheck, firstLabel, secondCheck, secondLabel
    end

    local function AddSettingCheckboxPair(firstKey, secondKey)
        local first, second = ns.OPTION_SETTINGS[firstKey], ns.OPTION_SETTINGS[secondKey]
        return AddCheckboxPair({ first.label, first.get, first.set }, { second.label, second.get, second.set })
    end

    local menuLogo = ns.CreateMenuLogo(chrome)
    panel.gluMenuLogo = menuLogo
    menuLogo:SetPoint("TOP", chrome, "TOP", 0, -8)
    local version = chrome:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    version:SetPoint("TOP", menuLogo, "BOTTOM", 0, -4)
    version:SetTextColor(0.70, 0.70, 0.70)
    local getMetadata = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
    local addonVersion = getMetadata and getMetadata(ADDON_NAME, "Version")
    if addonVersion then version:SetText(ns.L("Version %s", addonVersion)) end
    ns.ApplyLocaleFont(version)
    local byline = chrome:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    byline:SetPoint("TOP", version, "BOTTOM", 0, -2)
    byline:SetText(ns.L("by %s", "Lessá - Argent Dawn EU / Lessa Fizzlewits (WoWF EU RP-PVE)"))
    y = y - 132

    local function AddAdjustButtons(input, step, current, commit)
        local function Make(text, direction)
            local button = CreateFrame("Button", nil, input, "UIPanelButtonTemplate")
            button:SetSize(22, 24)
            button:SetText(text)
            button:SetPoint(direction < 0 and "RIGHT" or "LEFT", input,
                direction < 0 and "LEFT" or "RIGHT", direction * 4, 0)
            button:SetScript("OnClick", function()
                local value = tonumber(input:GetText()) or current()
                input:SetText(tostring(tonumber(string.format("%.4f", value + direction * step))))
                commit()
            end)
            return button
        end
        return Make("-", -1), Make("+", 1)
    end

    AddSectionHeader("Appearance", "appearance")

    local appearanceRow = y
    local _, portraitDropdown = AddDropdown("Portrait", ns.PORTRAIT_CHOICES,
        function() return ns.db.portraitMode or "class" end,
        function(value)
            ns.db.portraitMode = value
            ns.RefreshClassIcon()
            ns.RefreshPopupLayout()
            ns.QueueOptionsRefresh()
        end, appearanceRow, 140, LEFT, CONTROL_X)

    local portraitRingDropdown
    if ns.PORTRAIT_RING_CHOICES then
        portraitRingDropdown = AddDropdown("Portrait ring", ns.PORTRAIT_RING_CHOICES,
            function()
                if ns.db.portraitRingChoice and not (ns.db.portraitRingChoice == "NONE" and ns.db.portraitRingTexture) then
                    return ns.db.portraitRingChoice
                end
                for _, choice in ipairs(ns.PORTRAIT_RING_CHOICES) do
                    local reference = ns.GetPortraitRingReference(choice.value)
                    if reference and reference == ns.db.portraitRingTexture then return choice.value end
                end
                return "NONE"
            end,
            function(value)
                ns.ApplyPortraitRingChoice(value)
            end, appearanceRow, 140, LEFT + 270 + APPEARANCE_SHIFT, CONTROL_X + 220 + APPEARANCE_SHIFT)
    end
    y = appearanceRow - 36

    local druidPortraitToggle = AddSettingCheckbox("druidForms2D", LEFT, y)
    druidPortraitToggle.gluOptionsCell.isVisible = ns.OPTION_SETTINGS.druidForms2D.isAvailable
    y = y - 32
    local separateDruidToggle = AddSettingCheckbox("separateDruidPortraitSettings", LEFT, y)
    separateDruidToggle.gluOptionsCell.isVisible = ns.OPTION_SETTINGS.druidForms2D.isAvailable
    y = y - 32

    local appearanceThemeRow = y
    AddDropdown("Theme", ns.THEME_CHOICES or {},
        function()
            return ns.GetEffectiveBackgroundMode() == "MODERN" and "MODERN" or (ns.db.backgroundTheme or "MODERN")
        end,
        function(value)
            ns.ApplyBackgroundTheme(value)
        end, appearanceThemeRow, 140, LEFT, CONTROL_X)

    AddDropdown("Background", ns.BACKGROUND_TEXTURE_CHOICES or {},
        function() return ns.db.backgroundChoice or "NONE" end,
        function(value)
            ns.ApplyBackgroundChoice(value)
        end, appearanceThemeRow, 140, LEFT + 270 + APPEARANCE_SHIFT, CONTROL_X + 220 + APPEARANCE_SHIFT)
    y = appearanceThemeRow - 36

    local appearanceFrameRow = y
    AddDropdown("Background Fill Mode", ns.BACKGROUND_FILL_CHOICES,
        function()
            if ns.db.backgroundStyle == "fill" or ns.db.backgroundStyle == "tile"
                or ns.db.backgroundStyle == "stretch" then return ns.db.backgroundStyle end
            return ns.db.backgroundFillMode == "tile" and "tile" or "stretch"
        end,
        function(value)
            ns.db.backgroundStyle = value
            ns.db.backgroundFillMode = value == "tile" and "tile" or "scale"
            ns.ApplyBackgroundAppearance()
        end, appearanceFrameRow, 140, LEFT, CONTROL_X)

    AddDropdown("Frame", ns.FRAME_CHOICES or {},
        function() return ns.db.frameChoice or "BLACK_METAL" end,
        function(value)
            ns.ApplyFrameChoice(value)
        end, appearanceFrameRow, 140, LEFT + 270 + APPEARANCE_SHIFT, CONTROL_X + 220 + APPEARANCE_SHIFT)
    y = appearanceFrameRow - 36

    local function AddColorPicker(labelText, getColor, setColor, xOverride, rowYOverride, debugOnly)
        local backgroundHue = labelText == "Background hue"
        local rowY = rowYOverride or y
        local left = xOverride or LEFT
        local label = AddLabel(labelText, rowY, left, debugOnly, rowY, 34)
        local swatch = CreateFrame("Button", nil, body)
        swatch:SetSize(40, 20)
        swatch:SetPoint("TOPLEFT", body, "TOPLEFT", left + 170, rowY - 1)
        LayoutCell("color", rowY, left, label, swatch, { label, swatch }, debugOnly)
        local border = swatch:CreateTexture(nil, "BACKGROUND")
        border:SetAllPoints()
        border:SetColorTexture(0.75, 0.75, 0.75, 1)
        local fill = swatch:CreateTexture(nil, "ARTWORK")
        fill:SetPoint("TOPLEFT", 2, -2)
        fill:SetPoint("BOTTOMRIGHT", -2, 2)
        local function refresh()
            local color = getColor() or BLACK_COLOR
            fill:SetColorTexture(color[1], color[2], color[3], 1)
            local available = swatch.gluOptionsCell.isAvailable
            local enabled = not available or available()
            swatch:SetEnabled(enabled)
            swatch:SetAlpha(enabled and 1 or .45)
            label:SetTextColor(enabled and 1 or .45, enabled and 1 or .45, enabled and 1 or .45)
        end
        swatch:SetScript("OnClick", function()
            OpenColorPicker(getColor(), function(r, g, b, alpha)
                ns.EnsureDatabase()
                if backgroundHue and alpha ~= nil then ns.db.backgroundHueOpacity = math.max(0, math.min(1, alpha)) end
                setColor({ r, g, b })
                if backgroundHue or labelText == "Frame hue" or labelText == "Portrait ring hue" then
                    ns.RememberThemeHues()
                end
                fill:SetColorTexture(r, g, b, 1)
                if labelText ~= "Timeline colour" then ns.ApplyBackgroundOpacity(ns.db and ns.db.bgOpacity or 0.70) end
            end, backgroundHue and (ns.db.backgroundHueOpacity or 1) or nil)
        end)
        AddRefresher(refresh, debugOnly and "debug" or nil)
        refresh()
        if not rowYOverride then y = y - 34 end
        return swatch
    end

    AddStepper("Background opacity",
        function(v) return math.floor(v * 100 + 0.5) .. "%" end,
        function() return ns.db.bgOpacity end,
        function(dir)
            ns.db.bgOpacity = math.max(0, math.min(1, ns.db.bgOpacity + dir * 0.05))
            ns.ApplyBackgroundOpacity(ns.db.bgOpacity)
        end, nil, nil, nil, LEFT, CONTROL_X, y)

    local _, costSizeCell = AddNumericOption("abilityCostSize", LEFT, CONTROL_X, y)
    costSizeCell.isVisible = ns.TrainerCostsEnabled
    costSizeCell.columns = 2
    AddNumericOption("statTextScale", LEFT + 270 + APPEARANCE_SHIFT, CONTROL_X + 220 + APPEARANCE_SHIFT, y)
    y = y - 34

    local function AddSmallSectionLabel(text)
        local label = body:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        label:SetPoint("TOPLEFT", body, "TOPLEFT", LEFT, y)
        label:SetText(ns.L(text))
        label:SetTextColor(0.65, 0.65, 0.65)
        TrackElement(label, LEFT, y).subsectionLabel = true
        y = y - 20
    end

    local function AddColorsSection()
        AddSectionHeader("Colors", "colors")

        AddSmallSectionLabel("Textures")
        AddColorPicker("Background hue",
            function() return ns.db and ns.db.backgroundColor or BLACK_COLOR end,
            function(color)
                ns.db.backgroundColor = color
                ns.ApplyBackgroundOpacity(ns.db.bgOpacity)
            end, LEFT, y)
        AddColorPicker("Frame hue",
            function() return ns.db and ns.db.frameColor or WHITE_COLOR end,
            function(color)
                ns.db.frameColor = color
                ns.ApplyBackgroundAppearance()
            end, LEFT + 270, y)
        y = y - 34
        AddColorPicker("Portrait ring hue",
            function() return ns.db and ns.db.portraitRingColor or WHITE_COLOR end,
            function(color)
                ns.db.portraitRingColor = color
                ns.RefreshPortraitRing()
            end, LEFT, y)
        AddColorPicker("Portrait border",
            function() return ns.db and ns.db.colors and ns.db.colors.portraitBorder or WHITE_COLOR end,
            function(color)
                ns.SetOptionColor("portraitBorder", color)
            end, LEFT + 270, y)
        y = y - 38

        AddButton("Reset Theme Hues", 170, LEFT, y, function() ns.ResetThemeHues() end)
        local portraitBackgroundCheck = AddSettingCheckbox("classColourPortraitBackground", LEFT + 270, y)
        portraitBackgroundCheck.gluOptionsCell.isVisible = ns.OPTION_SETTINGS.classColourPortraitBackground.isAvailable
        y = y - 34

        AddSmallSectionLabel("Text")
        local colorToggleY = y
        AddCheckbox("Show text shadows",
            function() return ns.db.showTextShadow end,
            function(v)
                ns.db.showTextShadow = v
                ns.ApplyTextShadow(v)
            end, LEFT, colorToggleY)
        AddCheckbox("Use class colors",
            function() return ns.db.useClassColors end,
            function(v)
                ns.SetClassColorsEnabled(v)
            end, LEFT + 270, colorToggleY)
        y = y - 32

        local colorEntries = {
            { "title", "Title" }, { "level", "Level number" },
            { "statsHeader", "Stats header" }, { "statLabel", "Stat name / old value" },
            { "statNew", "Improved value" }, { "abilitiesHeader", "Abilities header" },
            { "abilityName", "Ability icon border" }, { "divider", "Section divider" },
            { "animatedElements", "Animated Elements" },
        }
        local swatches = {}
        local startY = y
        for i, colorEntry in ipairs(colorEntries) do
            local key, text = colorEntry[1], colorEntry[2]
            local col = (i - 1) % 2
            local row = math.floor((i - 1) / 2)
            local x0 = LEFT + col * 270
            local rowY = startY - row * 32
            local label = AddLabel(text, rowY, x0)
            local btn = CreateFrame("Button", nil, body)
            btn:SetSize(40, 20)
            btn:SetPoint("TOPLEFT", body, "TOPLEFT", x0 + 170, rowY - 1)
            local cell = LayoutCell("color", rowY, x0, label, btn, { label, btn })
            if key == "abilityName" or key == "abilitiesHeader" then cell.isVisible = ns.NewAbilitiesEnabled end
            local border = btn:CreateTexture(nil, "BACKGROUND")
            border:SetAllPoints()
            border:SetColorTexture(0.75, 0.75, 0.75, 1)
            local fill = btn:CreateTexture(nil, "ARTWORK")
            fill:SetPoint("TOPLEFT", 2, -2)
            fill:SetPoint("BOTTOMRIGHT", -2, 2)
            btn.fill = fill
            btn:SetScript("OnClick", function()
                OpenColorPicker(ns.db.colors[key], function(r, g, b)
                    ns.SetOptionColor(key, { r, g, b })
                    fill:SetColorTexture(r, g, b, 1)
                end)
            end)
            swatches[key] = btn
        end
        AddRefresher(function()
            for key, btn in pairs(swatches) do
                local c = ns.db.colors[key]
                btn.fill:SetColorTexture(c[1], c[2], c[3], 1)
                btn:Enable()
                btn:SetAlpha(1)
            end
        end)
        local timelineSwatch = AddColorPicker("Timeline colour", ns.GetTimelineColour, ns.SetTimelineColour,
            LEFT + 270, startY - math.floor((#colorEntries - 1) / 2) * 32)
        timelineSwatch.gluOptionsCell.isVisible = ns.LevelTimelineEnabled
        y = startY - math.ceil(#colorEntries / 2) * 32 - 40
    end

    local textureColorChoices = {
        { "topLeft", "Top-left corner" }, { "top", "Top edge" },
        { "topRight", "Top-right corner" }, { "left", "Left edge" },
        { "center", "Center" }, { "right", "Right edge" },
        { "bottomLeft", "Bottom-left corner" }, { "bottom", "Bottom edge" },
        { "bottomRight", "Bottom-right corner" },
    }
    local debugBuilders = {}
    -- Reserve ordering IDs only; measured layout adds no blank space for them.
    local function DeferDebugControls(height, build)
        local startY, section = y, currentSection
        debugBuilders[#debugBuilders + 1] = function()
            local savedY, savedSection = y, currentSection
            y, currentSection = startY, section
            build()
            y, currentSection = savedY, savedSection
        end
        y = y - height
    end
    DeferDebugControls(math.ceil(#textureColorChoices / 2) * (34 + 64), function()
        local textureSwatches = {}
        local textureTransformControls = {}
        local textureGridStartY = y
        for _, entry in ipairs(textureColorChoices) do
            local index = _
            local key, label = entry[1], entry[2]
            local column = (index - 1) % 2
            local row = math.floor((index - 1) / 2)
            local rowY = textureGridStartY - row * 34
            local x0 = LEFT + column * 270
            textureSwatches[key] = AddColorPicker(ns.L("%s hue", ns.L(label)),
                function()
                    return (ns.db.backgroundTextureColors and ns.db.backgroundTextureColors[key]) or WHITE_COLOR
                end,
                function(color)
                    ns.db.backgroundTextureColors[key] = color
                    ns.ApplyBackgroundAppearance()
                end, x0, rowY, true)
        end
        y = textureGridStartY - math.ceil(#textureColorChoices / 2) * 34

        local textureTransformStartY = y
        for _, entry in ipairs(textureColorChoices) do
            local index = _
            local key, label = entry[1], entry[2]
            local column = (index - 1) % 2
            local row = math.floor((index - 1) / 2)
            local rowY = textureTransformStartY - row * 64
            local x0 = LEFT + column * 270
            local _, rotationDropdown = AddDropdown(ns.L("%s rotation", ns.L(label)), ns.BACKGROUND_ROTATION_CHOICES,
                function()
                    local transform = ns.db.backgroundTextureTransforms[key]
                    return transform and tonumber(transform.rotation) or 0
                end,
                function(value)
                    ns.db.backgroundTextureTransforms[key].rotation = value
                    ns.ApplyBackgroundAppearance()
                end, rowY, 52, x0, x0 + 170, true, 64)
            local flipRowY = rowY - 30
            local flipH = AddCheckbox("Flip H",
                function()
                    local transform = ns.db.backgroundTextureTransforms[key]
                    return transform and transform.flipX
                end,
                function(value)
                    ns.db.backgroundTextureTransforms[key].flipX = value
                    ns.ApplyBackgroundAppearance()
                end, x0, flipRowY, true, 64, rowY)
            local flipV = AddCheckbox("Flip V",
                function()
                    local transform = ns.db.backgroundTextureTransforms[key]
                    return transform and transform.flipY
                end,
                function(value)
                    ns.db.backgroundTextureTransforms[key].flipY = value
                    ns.ApplyBackgroundAppearance()
                end, x0 + 130, flipRowY, true, 64, rowY)
            textureTransformControls[#textureTransformControls + 1] = {
                dropdown = rotationDropdown,
                flipH = flipH,
                flipV = flipV,
            }
        end
        y = textureTransformStartY - math.ceil(#textureColorChoices / 2) * 64
    end)

    local fontStrataRow = y
    AddDropdown("Frame strata", ns.STRATA_CHOICES,
        function() return ns.db.frameStrata or "HIGH" end,
        function(value)
            ns.db.frameStrata = value
            ns.ApplyFrameStrata(value)
        end, fontStrataRow, 140, LEFT, CONTROL_X)

    AddDropdown("Font", FONT_CHOICES,
        function() return ns.db.customFontPath or FONT_CHOICES[1].value end,
        function(value)
            ns.SetPopupFont(value)
        end, fontStrataRow, 140, LEFT + 270 + APPEARANCE_SHIFT, CONTROL_X + 270)
    y = fontStrataRow - 36

    local durationScaleRow = y
    AddNumericOption("duration", LEFT, CONTROL_X, durationScaleRow)
    AddNumericOption("popupScale", LEFT + 280, CONTROL_X + 230, durationScaleRow)
    y = durationScaleRow - 34
    AddStepper("Section padding",
        function(v) return string.format("%d px", math.floor(tonumber(v) or 0)) end,
        function() return ns.GetSectionPadding() end,
        function(dir)
            ns.SetSectionPadding(ns.GetSectionPadding() + dir)
            ns.RefreshPopupLayout()
        end)
    for _, setting in ipairs(ns.TEXT_SIZE_SETTINGS) do
        if setting.key ~= "statTextScale" then AddNumericOption(setting.key) end
    end

    local appearanceToggleRow = y
    local lockButton = AddSettingCheckbox("lockFramePosition", LEFT, appearanceToggleRow)
    local horizontalButton = AddSettingCheckbox("horizontalMode", LEFT + 270, appearanceToggleRow)
    y = appearanceToggleRow - 32
    local compactButton = AddSettingCheckbox("compactMode", LEFT, y)
    local timelineButton = AddSettingCheckbox("showLevelTimeline", LEFT + 270, y)
    local nextUnlockButton
    y = y - 32
    do
        local _, skillCount = AddNumericOption("timelineSkillCount", LEFT, CONTROL_X, y)
        local _, opacity = AddNumericOption("timelineOpacity", LEFT + 270, CONTROL_X + 270, y)
        skillCount.isVisible = ns.OPTION_SETTINGS.timelineSkillCount.isAvailable
        opacity.isVisible = ns.LevelTimelineEnabled
        y = y - 34
        local _, steps = AddNumericOption("timelineSteps", LEFT, CONTROL_X, y)
        steps.isVisible = ns.LevelTimelineEnabled
        nextUnlockButton = AddSettingCheckbox("showTimelineNextUnlock", LEFT + 270, y)
        nextUnlockButton.gluOptionsCell.isVisible = ns.OPTION_SETTINGS.showTimelineNextUnlock.isAvailable
        y = y - 34
    end

    local modelCells, modelLabels = {}, {}
    for index, spec in ipairs(ns.MODEL_SETTINGS) do
        local column = (index - 1) % 3 + 1
        local label = AddLabel(spec.label, y, LEFT + (column - 1) * 175)
        local input = CreateFrame("EditBox", nil, body, "InputBoxTemplate")
        input:SetSize(110, 24)
        input:SetAutoFocus(false)
        input:SetMaxLetters(8)
        local function refresh()
            if ns.ModelSettingsAvailable() then input:SetText(tostring(ns.GetPlayerModelSetting(spec.key))) end
        end
        local function commit()
            if not ns.ModelSettingsAvailable() then return end
            local value = tonumber(input:GetText())
            if value and value == value and value ~= math.huge and value ~= -math.huge then
                ns.SetPlayerModelSetting(spec.key, math.max(spec.min, math.min(spec.max, value)))
                if ns.ApplyPlayerModelSettings then ns.ApplyPlayerModelSettings() end
            end
            refresh()
        end
        input:SetScript("OnEnterPressed", function(self) commit(); self:ClearFocus() end)
        input:SetScript("OnEditFocusLost", commit)
        input:SetScript("OnEscapePressed", function(self) refresh(); self:ClearFocus() end)
        local step = spec.step or 1
        local minus, plus = AddAdjustButtons(input, step,
            function() return ns.GetPlayerModelSetting(spec.key) end, commit)
        local cell = LayoutCell("edit", y, LEFT + (column - 1) * 175, label, input, { label, input, minus, plus }, nil,
            { columns = 3, column = column, minus = minus, plus = plus, optionLabel = spec.label })
        cell.isVisible = ns.ModelSettingsAvailable
        modelCells[#modelCells + 1], modelLabels[#modelLabels + 1] = cell, spec.label
        AddRefresher(function() if not input:HasFocus() then refresh() end end)
        refresh()
        if column == 3 or index == #ns.MODEL_SETTINGS then y = y - 60 end
    end

    -- Pack the main Appearance settings independently of the optional debug rows.
    local appearanceCells = {}
    for _, cell in ipairs(modelCells) do appearanceCells[#appearanceCells + 1] = cell end
    for _, button in ipairs({druidPortraitToggle, separateDruidToggle}) do
        local cell = button.gluOptionsCell
        cell.optionLabel = button == druidPortraitToggle and "Force 2D portraits in Druid forms" or "Separate settings for each Druid form"
        appearanceCells[#appearanceCells + 1] = cell
    end
    for key, button in pairs({ lockFramePosition = lockButton, horizontalMode = horizontalButton,
        compactMode = compactButton, showLevelTimeline = timelineButton, showTimelineNextUnlock = nextUnlockButton }) do
        local cell = button.gluOptionsCell
        cell.optionLabel = ns.OPTION_SETTINGS[key].label
        appearanceCells[#appearanceCells + 1] = cell
    end
    for _, row in pairs(optionLayout.rows) do
        for _, cell in ipairs(row) do
            if not cell.skip and cell.section == currentSection and not cell.debugOnly
                and (cell.kind == "dropdown" or cell.kind == "stepper") then
                appearanceCells[#appearanceCells + 1] = cell
            end
        end
    end
    table.sort(appearanceCells, function(a, b)
        if a.y == b.y then return a.x < b.x end
        return a.y > b.y
    end)
    optionLayout:ArrangeGroups(appearanceCells, {
        { columns = 2, labels = { "Portrait", "Portrait ring" } },
        { columns = 2, labels = { "Force 2D portraits in Druid forms", "Separate settings for each Druid form" } },
        { columns = 3, labels = modelLabels },
        { columns = 3, labels = { "Theme", "Background", "Frame", "Background Fill Mode", "Frame strata", "Font" } },
        { columns = 2, labels = { "Lock Location", "Horizontal layout", "Compact Layout", "Show level timeline" } },
        { columns = 2, labels = { "Background opacity", "Display duration", "Popup scale", "Section padding", "Heading text size", "Time to Level text size" } },
        { columns = 2, labels = { "Ability Cost Size", "Stat text size" } },
        { columns = 2, labels = { "Timeline skills per level", "Timeline opacity", "Timeline Steps", "Look ahead for timeline abilities" } },
    }, appearanceRow)

    local suspendPreview = AddCheckbox("Suspend Preview",
        function() return ns.db.suspendPreview ~= false end,
        function(value)
            ns.db.suspendPreview = value
            ns.RefreshPreviewSuspension()
        end, LEFT, 0, nil, nil, nil, footer)
    local previewMenu
    local previewCounts = { 0, 3, 9, 12 }
    local function PreviewWithCount(count)
        ns.PreviewLevelUp(false, nil, nil, count)
    end
    local previewButton = AddButton("Preview Level-Up", 150, LEFT + 160, 0, function(button, mouseButton)
        if mouseButton ~= "RightButton" or not ns.NewAbilitiesEnabled() then
            ns.PreviewLevelUp()
            return
        end
        local toggleMenu = rawget(_G, "ToggleDropDownMenu")
        if type(toggleMenu) ~= "function" then
            local menuUtil = rawget(_G, "MenuUtil")
            if menuUtil and menuUtil.CreateContextMenu then
                menuUtil.CreateContextMenu(button, function(_, root)
                    for _, count in ipairs(previewCounts) do
                        root:CreateButton(ns.L("%d abilities", count), PreviewWithCount, count)
                    end
                end)
            end
            return
        end
        if not previewMenu then
            previewMenu = CreateFrame("Frame", "GnomeLevelUpPreviewPresets", footer, "UIDropDownMenuTemplate")
            UIDropDownMenu_Initialize(previewMenu, function(_, level)
                for _, count in ipairs(previewCounts) do
                    local item = UIDropDownMenu_CreateInfo()
                    item.text = ns.L("%d abilities", count)
                    SetMenuItemFont(item, "GnomeLevelUpPreviewMenuFont", ns.GetLocaleFontPath())
                    item.notCheckable = true
                    item.func = function()
                        CloseDropDownMenus()
                        PreviewWithCount(count)
                    end
                    UIDropDownMenu_AddButton(item, level)
                end
            end, "MENU")
            previewMenu:Hide()
        end
        toggleMenu(1, nil, previewMenu, button, 0, 0)
    end, nil, nil, nil, footer)
    previewButton:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    local resetAll = AddButton("Reset All", 150, LEFT + 320, 0, function()
        optionTabs:Reset(true)
    end, nil, nil, nil, footer)
    local resetTab = AddButton("Reset this tab", 190, LEFT + 480, 0, function()
        optionTabs:Reset(false)
    end, nil, nil, nil, footer)
    optionTabs.resetAllButton, optionTabs.resetButton = resetAll, resetTab
    if resetTab.SetMotionScriptsWhileDisabled then resetTab:SetMotionScriptsWhileDisabled(true) end
    resetTab:SetScript("OnEnter", function(self)
        local reason = optionTabs.query ~= "" and "Clear the search to reset a tab."
            or not ns.CanResetOptionsTab(optionTabs.selected) and "This tab has no settings to reset."
            or "Restore this tab's defaults. Saved sounds, profiles, trainer data and recorded times are kept."
        ns.ShowOptionTooltip(self, self:GetText(), reason)
    end)
    resetTab:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
    footerLayout.ready = true

    AddColorsSection()

    AddSectionHeader("Animation", "animation")

    local function EffectToggle(label, key)
        local setting = ns.OPTION_SETTINGS[key]
        if setting then return {setting.label, setting.get, setting.set} end
        return { label, function() return ns.db[key] == true end,
            function(value)
                ns.db[key] = value
                ns.RefreshVisualEffects()
            end }
    end
    local classicCheck = AddSettingCheckboxPair("reducedMotion", "gentleEffects")
    classicCheck.gluOptionsCell.bottomGap = 12

    AddCheckboxPair(EffectToggle("Milestone Animations", "milestoneAnimations"),
        EffectToggle("Portrait pulse and starburst", "portraitAnimation"))
    AddCheckbox("Max Level Celebration",
        function() return ns.db.maxLevelCelebration ~= false end,
        function(v) ns.db.maxLevelCelebration = v; ns.RefreshMaxLevelCelebration() end)
    AddCheckboxPair(EffectToggle("Highlight new abilities", "highlightNewAbilities"),
        EffectToggle("Emphasize stat gains", "emphasizeStatGains"))
    AddSettingCheckboxPair("clickToRevealAbilities", "mouseoverRevealAbilities")
    local portraitMotes = EffectToggle("Portrait motes", "portraitSparks")
    AddCheckbox(portraitMotes[1], portraitMotes[2], portraitMotes[3])
    AddSettingCheckboxPair("backgroundEmbers", "weatherMotes")
    AddCheckboxPair(EffectToggle("Portrait and ring settle", "portraitRingSettle"),
        EffectToggle("Frame edge glow", "frameEdgeGlow"))
    AddCheckboxPair(EffectToggle("Reveal dividers", "dividerReveal"),
        EffectToggle("Portrait ring glint", "portraitRingGlint"))

    local animationRow = y
    AddStepper("Animation speed",
        function(v) return string.format("%.2fx", v) end,
        function() return ns.db.animSpeedMultiplier end,
        function(dir)
            ns.db.animSpeedMultiplier = math.max(0.25, math.min(3.0, ns.db.animSpeedMultiplier + dir * 0.25))
        end, nil, nil, nil, LEFT, CONTROL_X, animationRow)

    AddDropdown("Slide direction", {
        { value = "none", label = "None" },
        { value = "left", label = "Left" },
        { value = "right", label = "Right" },
        { value = "alternate", label = "Alternate" },
    }, function() return ns.db.statSlideDirection end,
        function(value) ns.db.statSlideDirection = value end,
        animationRow, 140, LEFT + 270, CONTROL_X + 270)
    y = animationRow - 36

    AddSectionHeader("Mode", "mode")

    AddSettingCheckboxPair("screenshotMilestones", "screenshotEveryLevel")
    AddSettingCheckboxPair("screenshotPersonalBests", "screenshotGuildRecords")

    local shortStatsCheck, _, relevantStatsCheck = AddSettingCheckboxPair("shortenRetailStatTotals", "relevantRetailStatsOnly")
    shortStatsCheck.gluOptionsCell.isVisible = function() return ns.GetCurrentFlavor() == "retail" end
    relevantStatsCheck.gluOptionsCell.isVisible = shortStatsCheck.gluOptionsCell.isVisible

    AddSettingCheckboxPair("equalStatWidths", "abbreviateStatNames")

    AddCheckbox("Hide Blizzard level-up toast",
        function() return ns.db.hideBlizzardLevelUp ~= false end,
        function(v)
            ns.db.hideBlizzardLevelUp = v
            if v then
                ns.SuppressBlizzardBanner()
            else
                ns.RestoreBlizzardBanner()
            end
        end, LEFT, y)
    AddSettingCheckbox("rightClickClose", LEFT + 270, y)
    y = y - 32

    local secondaryRow = y
    AddSettingCheckbox("showSecondaryStats", LEFT, secondaryRow)
    AddNumericOption("secondaryStatStartPercent", LEFT + 270, CONTROL_X + 270, secondaryRow)
    y = secondaryRow - 34
    AddCheckbox("Show minimap button",
        function() return ns.db.minimapButtonShown end,
        function(v)
            ns.db.minimapButtonShown = v
            ns.SetMinimapButtonShown(v)
        end, LEFT, y)
    AddSettingCheckbox("minimapTrainingCount", LEFT + 270, y)
    y = y - 32
    AddCheckbox("Don't show until combat ends",
        function() return ns.db.waitForCombatEnd end,
        function(v) ns.db.waitForCombatEnd = v end, LEFT, y)
    y = y - 32

    AddSettingCheckbox("ignoreMouseoverDelay", LEFT, y)
    AddSettingCheckbox("clickThrough", LEFT + 270, y)
    y = y - 32

    AddCheckbox("Enable debug commands",
        function() return ns.db.debugEnabled end,
        function(v)
            ns.db.debugEnabled = v
            ns.QueueOptionsRefresh()
        end, LEFT, y)
    y = y - 32

    AddCheckbox("Enable addon",
        function() return ns.db.enabled end,
        function(v)
            ns.SetAddonEnabled(v)
        end, LEFT, y)
    y = y - 32

    DeferDebugControls(math.ceil(#ns.ANIMATION_SOUND_SETTINGS / 3) * 60 + 32 + #ns.PARTICLE_SETTINGS * 60 + 120 + 64 + 3 * 34 + 64, function()
        AddButton("Reset debug settings", 220, LEFT, y, function()
            -- Finish pending edits before resetting, so focus-loss callbacks
            -- cannot write an old value back over the restored defaults.
            for _, row in pairs(optionLayout.rows) do
                for _, cell in ipairs(row) do
                    if cell.debugOnly then
                        for _, widget in ipairs(cell.widgets) do
                            if widget.HasFocus and widget:HasFocus() and widget.ClearFocus then widget:ClearFocus() end
                        end
                    end
                end
            end
            ns.ResetDebugSettings()
        end, true, y, 32)
        y = y - 32
        local allGrimoiresCheck = AddCheckbox("Show all available grimoires",
            function() return ns.db.showAllWarlockGrimoires == true end,
            function(v) ns.db.showAllWarlockGrimoires = v end,
            LEFT, y, true, 32, y)
        allGrimoiresCheck.gluOptionsCell.isVisible = ns.TrainerAbilitiesEnabled
        local trainerReportCheck = AddCheckbox("Complete trainer reporting",
            function() return ns.db.completeTrainerReporting == true end,
            function(v) ns.db.completeTrainerReporting = v end,
            LEFT + 270, y, true, 32, y)
        trainerReportCheck.gluOptionsCell.isVisible = IsForeverMode
        y = y - 32

        local function AddVisualTuningField(spec, kind, rowY, column)
            local key = spec[kind]
            local label = AddLabel(spec[kind .. "Label"], rowY, LEFT + (column - 1) * 175, true)
            local input = CreateFrame("EditBox", nil, body, "InputBoxTemplate")
            input:SetSize(110, 24)
            input:SetAutoFocus(false)
            input:SetMaxLetters(8)
            local function refresh() input:SetText(tostring(ns.GetParticleValue(spec, kind))) end
            local function commit()
                local value = tonumber(input:GetText())
                if value and value == value and value ~= math.huge and value ~= -math.huge then
                    ns.db[key] = value
                    ns.db[key] = ns.GetParticleValue(spec, kind)
                    if spec.layout then ns.RefreshPopupLayout() else ns.RefreshVisualEffects() end
                end
                refresh()
            end
            input:SetScript("OnEnterPressed", function(self) commit(); self:ClearFocus() end)
            input:SetScript("OnEditFocusLost", commit)
            input:SetScript("OnEscapePressed", function(self) refresh(); self:ClearFocus() end)
            local minus, plus = AddAdjustButtons(input, 1,
                function() return ns.GetParticleValue(spec, kind) end, commit)
            local cell = LayoutCell("edit", rowY, LEFT + (column - 1) * 175, label, input, { label, input, minus, plus }, true,
                { columns = 3, column = column, minus = minus, plus = plus })
            AddRefresher(function()
                if not input:HasFocus() then refresh() end
            end, "debug")
            refresh()
            return cell
        end
        for index, spec in ipairs(ns.ANIMATION_SOUND_SETTINGS) do
            local column = (index - 1) % 3 + 1
            local label = AddLabel(ns.L(spec.label) .. " (ID)", y, LEFT + (column - 1) * 175, true)
            local input = CreateFrame("EditBox", nil, body, "InputBoxTemplate")
            input.gluAnimationSoundCue = spec.cue
            input:SetSize(110, 24)
            input:SetAutoFocus(false)
            input:SetMaxLetters(1024)
            local function refresh() input:SetText(tostring(ns.GetAnimationSoundValue(spec.cue))) end
            local function commit()
                ns.SetAnimationSoundID(spec.cue, input:GetText())
                ns.RefreshVisualEffects()
                refresh()
            end
            input:SetScript("OnEnterPressed", function(self) commit(); self:ClearFocus() end)
            input:SetScript("OnEditFocusLost", commit)
            input:SetScript("OnEscapePressed", function(self) refresh(); self:ClearFocus() end)
            LayoutCell("edit", y, LEFT + (column - 1) * 175, label, input, { label, input }, true,
                { columns = 3, column = column })
            AddRefresher(function() if not input:HasFocus() then refresh() end end, "debug")
            refresh()
            if column == 3 or index == #ns.ANIMATION_SOUND_SETTINGS then y = y - 60 end
        end
        for _, spec in ipairs(ns.PARTICLE_SETTINGS) do
            for column, kind in ipairs({ "count", "size", "opacity" }) do
                local cell = AddVisualTuningField(spec, kind, y, column)
                if spec.group == "sparkle" then cell.isVisible = ns.NewAbilitiesEnabled end
            end
            y = y - 60
        end
        AddVisualTuningField(ns.FIREWORK_SETTINGS, "size", y, 1)
        AddVisualTuningField(ns.FIREWORK_SETTINGS, "opacity", y, 2)
        AddVisualTuningField(ns.FRAME_INSET_SETTING, "value", y, 3)
        y = y - 60
        for column, spec in ipairs(ns.EFFECT_OPACITY_SETTINGS) do
            AddVisualTuningField(spec, "opacity", y, column)
        end
        y = y - 60

        AddButton("Fill sample times (20h)", 210, LEFT, y, function()
            ns.SetLevelHistorySamples(true)
            optionTabs:Select("level_history")
        end, true, y, 32)
        AddButton("Clear sample history", 180, LEFT + 230, y, function()
            ns.SetLevelHistorySamples(false)
        end, true, y, 32)
        y = y - 32

        AddButton("Print performance report", 170, LEFT, y, function()
            ns.PrintPerformanceDiagnostics()
        end, true, y, 32)
        AddButton("Reset performance data", 170, LEFT + 180, y, function()
            ns.ResetPerformanceDiagnostics()
        end, true, y, 32)
        y = y - 32

        AddStepper("Portrait ring scale",
            function(v) return string.format("%.2fx", v) end,
            function() return tonumber(ns.db[ns.GetPortraitRingSettingKey("Scale")]) or 1.0 end,
            function(dir)
                ns.db[ns.GetPortraitRingSettingKey("Scale")] = math.max(0.5, math.min(2.0,
                    (tonumber(ns.db[ns.GetPortraitRingSettingKey("Scale")]) or 1.0) + dir * 0.05))
                ns.RefreshPortraitGeometry()
            end, true, y, 34)

        AddStepper("Portrait ring offset X",
            function(v) return string.format("%+.0f", v) end,
            function()
                local offset = ns.db[ns.GetPortraitRingSettingKey("Offset")] or {}
                return tonumber(offset.x) or 0
            end,
            function(dir)
                ns.db[ns.GetPortraitRingSettingKey("Offset")] = ns.db[ns.GetPortraitRingSettingKey("Offset")] or {}
                ns.db[ns.GetPortraitRingSettingKey("Offset")].x = math.max(-50, math.min(50,
                    (tonumber(ns.db[ns.GetPortraitRingSettingKey("Offset")].x) or 0) + dir))
                ns.RefreshPortraitGeometry()
            end, true, y, 34)

        AddStepper("Portrait ring offset Y",
            function(v) return string.format("%+.0f", v) end,
            function()
                local offset = ns.db[ns.GetPortraitRingSettingKey("Offset")] or {}
                return tonumber(offset.y) or 0
            end,
            function(dir)
                ns.db[ns.GetPortraitRingSettingKey("Offset")] = ns.db[ns.GetPortraitRingSettingKey("Offset")] or {}
                ns.db[ns.GetPortraitRingSettingKey("Offset")].y = math.max(-50, math.min(50,
                    (tonumber(ns.db[ns.GetPortraitRingSettingKey("Offset")].y) or 0) + dir))
                ns.RefreshPortraitGeometry()
            end, true, y, 34)

    end)

    local modeFooterRow = y
    AddDropdown("Controller glyphs", {
        { value = "none", label = "None" },
        { value = "xbox", label = "Xbox" },
        { value = "playstation", label = "Playstation" },
        { value = "nintendo", label = "Nintendo" },
    },
        function() return ns.db.controllerGlyphStyle or "xbox" end,
        function(value)
            ns.db.controllerGlyphStyle = value
            ns.RefreshControllerGlyph()
        end, modeFooterRow, 130, LEFT, CONTROL_X)
    AddDropdown("Milestone interval", ns.GetMilestoneIntervalChoices, ns.GetMilestoneInterval, ns.SetMilestoneInterval,
        modeFooterRow, 180, LEFT + 270, CONTROL_X + 270)
    y = modeFooterRow - 36

    AddSectionHeader("Level History", "level_history")
    AddSettingCheckbox("showLevelTime", LEFT, y)
    AddSettingCheckbox("guildTimeSync", LEFT + 270, y)
    y = y - 34
    local historyFrame = CreateFrame("Frame", nil, body)
    local historyChoices, currentCharacter = ns.GetLevelHistoryCharacters()
    historyFrame.character = historyChoices[1] and historyChoices[1].value or nil
    historyFrame.flavor = ns.GetCurrentFlavor()
    function ns.ResetHistoryDebugMode() historyFrame.flavor = ns.GetCurrentFlavor() end
    local historyReset
    local function HistoryCharacterChoices()
        local choices = ns.GetLevelHistoryCharacters()
        for _, choice in ipairs(choices) do
            if choice.value == historyFrame.character then return choices end
        end
        historyFrame.character = choices[1] and choices[1].value or nil
        return choices
    end
    local refreshHistoryCharacter = AddDropdown("Character", HistoryCharacterChoices,
        function() return historyFrame.character end,
        function(value)
            historyFrame.character = value
            if historyReset then historyReset:SetEnabled(value ~= nil) end
        end, y, 220)
    AddDropdown("History mode", { { value = "retail", label = "Retail" }, { value = "forever", label = "WoW: Forever" } },
        function() return historyFrame.flavor end,
        function(value) historyFrame.flavor = value end, y, 180, LEFT + 270, CONTROL_X + 270, true)
    y = y - 36
    historyReset = AddButton("Reset this character's times", 220, LEFT, y, function()
        ns.ClearCharacterLevelTimes(historyFrame.character)
        ns.QueueOptionsRefresh()
    end)
    historyReset.gluOptionsCell.isAvailable = function() return historyFrame.character ~= nil end
    y = y - 32
    AddLabel("Only characters with recorded level times are listed. Missing levels are shown as a dash.", y, LEFT)
    y = y - 32
    LayoutCell("history", y, LEFT, nil, historyFrame, { historyFrame }, false, { optionLabel = "Level History" })
    y = y - 40
    AddRefresher(function()
        if not ns.IsDebugEnabled() then historyFrame.flavor = ns.GetCurrentFlavor() end
        historyReset:SetEnabled(historyFrame.character ~= nil)
    end)
    function ns.RefreshLevelHistoryOptions(showCurrentCharacter)
        if showCurrentCharacter then historyFrame.character = currentCharacter end
        refreshHistoryCharacter()
        historyReset:SetEnabled(historyFrame.character ~= nil)
        if optionTabs.selected == "level_history" then ReflowSections() end
    end

    AddSectionHeader("Trainer Data", "trainer_data")

    AddSettingCheckbox("showNewAbilities", LEFT, y)
    AddCheckbox("Use horizontal scrolling",
        function() return ns.db.useHorizontalAbilityScroll end,
        function(v) ns.db.useHorizontalAbilityScroll = v end, LEFT + 270, y)
    y = y - 32

    AddCheckbox("Check trainer lists for catalogue changes",
        function() return ns.db.monitorTrainerChanges ~= false end,
        function(value) ns.db.monitorTrainerChanges = value end, LEFT, y)

    AddCheckbox("Automatically save trainer data",
        function() return ns.CanCaptureTrainerData() and ns.db.autoScanTrainers end,
        function(v) ns.db.autoScanTrainers = v end, LEFT + 270, y)
    y = y - 32

    local _, _, tooltipCosts = AddSettingCheckboxPair("showTrainerCosts", "showTrainerCostsInTooltips")
    tooltipCosts.gluOptionsCell.isVisible = ns.SupportsTrainerData

    AddSettingCheckboxPair("showWarlockPetSkills", "showHunterPetSkills")

    local beastCheck = AddSettingCheckbox("showSavedBeastTraining", LEFT, y)
    beastCheck.gluOptionsCell.isVisible = function()
        local _, class = UnitClass("player")
        return ns.SupportsTrainerData() and class == "HUNTER"
    end
    y = y - 32

    AddCheckbox("Show unlearned weapon skills",
        function() return ns.db.showWeaponSkills end,
        function(v) if not ns.db.horizontalMode then ns.db.showWeaponSkills = v end end, LEFT, y)
    AddSettingCheckbox("filterWarlockPetByActivePet", LEFT + 270, y)
    y = y - 32

    AddDropdown("Ability filter", ns.GetAbilityFilterChoices,
        ns.GetAbilityFilter, ns.SetAbilityFilter)

    AddButton("Export trainer report", 180, LEFT, y, function()
        ns.OpenTrainerReport()
    end)
    y = y - 34

    AddSectionHeader("Sound", "sound")
    local soundRefreshStart = #refreshers + 1

    AddCheckboxPair({
        "Play sound on level up",
        function() return not ns.UsesNativeLevelUpSound() and ns.db.playSound end,
        function(v) ns.db.playSound = v; ns.SoundSelectionChanged() end,
    }, {
        "Mute Blizzard level-up sound",
        function() return not ns.UsesNativeLevelUpSound() and ns.db.muteNativeDing ~= false end,
        function(v)
            if ns.UsesNativeLevelUpSound() then return end
            ns.db.muteNativeDing = v
            ns.ApplyAddonState(false)
        end,
    })
    AddSettingCheckboxPair("useThemeSounds", "useGLUSounds")

    local soundRow = y
    AddDropdown("Sound", ns.GetSoundChoices,
        ns.GetSoundMenuChoice,
        function(value)
            ns.SetLevelUpSoundChoice(value)
            ns.SoundSelectionChanged()
            ns.PlayLevelUpSound(true)
            return false
        end, soundRow, 180, LEFT, CONTROL_X)

    AddDropdown("Sound channel", ns.SOUND_CHANNELS,
        function() return ns.db.soundChannel end,
        function(value) ns.db.soundChannel = value end,
        soundRow, 140, LEFT + 270, CONTROL_X + 270)
    y = soundRow - 36

    do
        local rowY, volumeCells = y, {}
        local function AddSoundVolume(spec, column)
            local cue = spec.cue
            local left, controlX = LEFT + column * 270, CONTROL_X + column * 270
            local label = AddLabel(spec.label, rowY - 5, left)
            local slider = CreateFrame("Slider", nil, body, "OptionsSliderTemplate")
            slider:SetPoint("TOPLEFT", body, "TOPLEFT", controlX, rowY - 2)
            slider:SetSize(180, 18)
            slider:SetMinMaxValues(0, 1)
            slider:SetValueStep(.05)
            slider:SetObeyStepOnDrag(true)
            local function ReadVolume()
                if cue then return ns.GetAnimationSoundVolume(cue) end
                return math.max(0, math.min(1, tonumber(ns.db.soundVolume) or 1))
            end
            slider:SetValue(ReadVolume())
            local value = body:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            value:SetPoint("LEFT", slider, "RIGHT", 10, 0)
            value:SetText(string.format("%d%%", math.floor(ReadVolume() * 100 + .5)))
            local refreshing
            slider:SetScript("OnValueChanged", function(_, amount)
                if refreshing then return end
                if cue then
                    ns.SetAnimationSoundVolume(cue, amount)
                else
                    ns.db.soundVolume = math.max(0, math.min(1, tonumber(amount) or 1))
                end
                value:SetText(string.format("%d%%", math.floor(ReadVolume() * 100 + .5)))
            end)
            slider:SetScript("OnMouseUp", function()
                if not ns.IsOptionAvailable(spec.key) then return end
                if cue then ns.PreviewAnimationSoundVolume(cue) else ns.PlayLevelUpSound(true) end
            end)
            volumeCells[#volumeCells + 1] = LayoutCell("slider", rowY, left, label, slider, {label, slider, value}, nil,
                {value = value, isVisible = spec.isVisible, columns = 3})
            AddRefresher(function()
                local enabled = ns.IsOptionAvailable(spec.key)
                refreshing = true
                slider:SetValue(ReadVolume())
                refreshing = false
                slider:SetEnabled(enabled)
                slider:SetAlpha(enabled and 1 or .45)
                local shade = enabled and 1 or .45
                label:SetTextColor(shade, shade, shade)
                value:SetTextColor(shade, shade, shade)
                if cue then
                    value:SetText(ns.GetAnimationSoundVolumeLabel(cue))
                else
                    value:SetText(enabled and string.format("%d%%", math.floor(ReadVolume() * 100 + .5))
                        or ns.L("Uses game volume"))
                end
            end)
        end
        AddSoundVolume({key = "soundVolume", label = "Sound volume"}, 0)
        for column, spec in ipairs(ns.ANIMATION_VOLUME_SETTINGS) do AddSoundVolume(spec, column) end
        AddRefresher(function()
            local columns = (ns.db.clickToRevealAbilities == true or ns.db.mouseoverRevealAbilities == true) and 3 or 2
            for _, cell in ipairs(volumeCells) do cell.columns = columns end
        end)
        y = rowY - 32
    end

    do
        local function Emphasis(value) return "|cffffd100" .. value .. "|r" end
        local instructions = AddLabel("", y)
        instructions:SetFontObject("GameFontHighlightSmall")
        instructions:SetText(ns.L("Place your custom sound somewhere in your WoW directory, then input the location below. For example %s, then hit the %s button and restart WoW.\n\nCustom sounds must be in %s or %s format. Do not place it in your Addons folder or it may be deleted by the Curse Client.",
            Emphasis("Interface/Example.ogg"), Emphasis("+"), Emphasis(".mp3"), Emphasis(".ogg")))
        LayoutCell("text", y, LEFT, instructions, nil, {instructions}, nil, {columns = 1, bottomGap = 4})
        instructions:SetWidth(520)
        y = y - math.max(40, instructions:GetStringHeight() + 16)
        local restart = AddLabel("", y)
        restart:SetFontObject("GameFontHighlightSmall")
        restart:SetText(ns.L("You %s restart World of Warcraft once your sounds have been registered.", "|cffff7777" .. ns.L("must") .. "|r"))
        LayoutCell("text", y, LEFT, restart, nil, {restart}, nil, {columns = 1, bottomGap = 8})
        restart:SetTextColor(1, .15, .15)
        -- A matching offset glyph thickens the warning across all locale fonts.
        restart:SetShadowColor(1, .15, .15, 1)
        restart:SetShadowOffset(.7, 0)
        y = y - 40
        local ids = AddLabel("", y)
        ids:SetFontObject("GameFontHighlightSmall")
        ids:SetText(ns.L("You can also use %s or %s, for example %s or %s, this does not require a restart.", Emphasis("SoundKit IDs"),
            Emphasis("File Data IDs"), Emphasis("kit:888"), Emphasis("file:569593")))
        LayoutCell("text", y, LEFT, ids, nil, {ids}, nil, {columns = 1, bottomGap = 8})
        ids:SetWidth(520)
        y = y - math.max(40, ids:GetStringHeight() + 16)
        local divider = body:CreateTexture(nil, "ARTWORK")
        divider:SetColorTexture(.55, .55, .55, .45)
        LayoutCell("divider", y, LEFT, nil, divider, {divider}, nil, {columns = 1})
        y = y - 12
    end

    do
        local rowY = y
        local function SoundField(labelText)
            local label = AddLabel(labelText, rowY)
            local ok, edit = pcall(CreateFrame, "EditBox", nil, body, "InputBoxTemplate")
            if not ok or not edit then
                edit = CreateFrame("EditBox", nil, body)
                edit:SetFontObject("GameFontHighlight")
                edit:SetTextInsets(6, 6, 0, 0)
                local backing = edit:CreateTexture(nil, "BACKGROUND")
                backing:SetAllPoints()
                backing:SetColorTexture(0, 0, 0, .6)
            end
            edit:SetSize(240, 22)
            edit:SetAutoFocus(false)
            return label, edit
        end
        local customSoundLabel, edit = SoundField("Custom sound file")
        local nameLabel, nameEdit = SoundField("Sound name")
        edit:SetMaxLetters(240)
        nameEdit:SetMaxLetters(80)
        nameEdit:SetText("")
        local refreshButtons
        local displayedSoundFile, displayedSoundChoice, displayedSoundName
        local function commit(self)
            -- A dropdown selection may already have replaced the field's saved value.
            if ns.GetSoundMenuChoice() ~= displayedSoundChoice
                or (ns.db.customSoundFile or "") ~= displayedSoundFile then return end
            local text = self:GetText():match("^%s*(.-)%s*$")
            if text == (ns.db.customSoundFile or "") then return end
            if text ~= ns.db.customSoundFile then ns.db.customSoundChoice = nil end
            ns.db.customSoundFile = text ~= "" and text or nil
            ns.SetLevelUpSoundChoice(text ~= "" and "CUSTOM" or "LEVELUP")
            ns.SoundSelectionChanged()
        end
        edit:SetScript("OnEnterPressed", function(self) commit(self); self:ClearFocus() end)
        edit:SetScript("OnEditFocusLost", commit)
        edit:SetScript("OnEscapePressed", function(self)
            self:SetText(ns.db.customSoundFile or "")
            self:ClearFocus()
        end)
        nameEdit:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
        nameEdit:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)

        local function SoundButton(text, callback)
            local button = CreateFrame("Button", nil, body, "UIPanelButtonTemplate")
            button:SetSize(24, 22)
            button:SetText(text)
            button:SetScript("OnClick", callback)
            return button
        end
        local add = SoundButton("+", function()
            if not ns.IsOptionAvailable("addCustomSound") then return end
            local choice = ns.SaveCustomSound(nameEdit:GetText(), edit:GetText())
            if not choice then return end
            ns.SetLevelUpSoundChoice(choice)
            edit:ClearFocus()
            nameEdit:ClearFocus()
            ns.SoundSelectionChanged()
            ReflowSections()
        end)
        local remove = SoundButton("-", function()
            if not ns.DeleteCustomSound() then return end
            ns.SoundSelectionChanged()
            ReflowSections()
        end)
        LayoutCell("edit", rowY, LEFT, customSoundLabel, edit, {customSoundLabel, edit}, nil,
            {optionKey = "customSoundFile", columns = 2})
        LayoutCell("edit", rowY, LEFT + 270, nameLabel, nameEdit, {nameLabel, nameEdit, add, remove}, nil,
            {optionKey = "customSoundName", columns = 2, buttons = {add, remove}})
        ns.BindOptionTooltip(add, "Add")
        add.gluHelpEntry = {optionKey = "addCustomSound"}
        ns.BindOptionTooltip(remove, "Remove saved sound")
        remove.gluHelpEntry = {optionKey = "deleteCustomSound"}

        refreshButtons = function()
            ns.customSoundDraft.name, ns.customSoundDraft.value = nameEdit:GetText(), edit:GetText()
            add:SetEnabled(ns.IsOptionAvailable("addCustomSound"))
            remove:SetEnabled(ns.IsOptionAvailable("deleteCustomSound"))
        end
        local updatingSoundFields
        local function RefreshCustomSound()
            local saved = ns.db.customSoundFile or ""
            local choice, name = ns.GetSoundMenuChoice(), ns.GetCustomSoundName()
            -- Unrelated refreshes preserve unfinished edits in either field.
            updatingSoundFields = true
            if not edit:HasFocus() or saved ~= displayedSoundFile or choice ~= displayedSoundChoice then edit:SetText(saved) end
            if (choice ~= displayedSoundChoice and choice ~= "CUSTOM")
                or (name ~= "" and name ~= displayedSoundName) then
                nameEdit:SetText(name)
            end
            displayedSoundFile, displayedSoundChoice, displayedSoundName = saved, choice, name
            updatingSoundFields = false
            refreshButtons()
        end
        AddRefresher(RefreshCustomSound)
        local function SoundTextChanged()
            if updatingSoundFields then return end
            refreshButtons()
            ns.RefreshOptionTooltip()
        end
        nameEdit:SetScript("OnTextChanged", SoundTextChanged)
        edit:SetScript("OnTextChanged", SoundTextChanged)
        y = y - 60

    end

    do
        AddButton("Play sound", 120, CONTROL_X, y, function() ns.PlayLevelUpSound(true) end)
        y = y - 36
    end

    local soundRefreshEnd = #refreshers
    function ns.RefreshSoundOptions()
        if not ns.db then return end
        -- Sound switches only change availability; layout owns visibility.
        if optionTabs.selected ~= "sound" or not panel:IsShown() then return end
        for index = soundRefreshStart, soundRefreshEnd do refreshers[index].refresh() end
        ns.RefreshOptionTooltip()
    end

    do
        AddSectionHeader("Profile", "profile")
        AddCheckbox("Save per Character", ns.GetSavePerCharacter, ns.SetSavePerCharacter)
        AddDropdown("Profile", ns.GetProfileChoices, ns.GetActiveProfileName, ns.SelectProfile)
        AddLabel("Changes are saved automatically.", y):SetWidth(520)
        y = y - 32

        local function ProfileField(label, limit)
            local fieldLabel = AddLabel(label, y)
            local edit = CreateFrame("EditBox", nil, body, "InputBoxTemplate")
            edit:SetSize(108, 24)
            edit:SetAutoFocus(false)
            edit:SetMaxLetters(limit)
            edit:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
            edit:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
            LayoutCell("edit", y, LEFT, fieldLabel, edit, { fieldLabel, edit }, nil, { widthFraction = 0.30 })
            y = y - 60
            return edit
        end
        local name = ProfileField("Profile name", 80)
        local status
        AddButton("Create profile", 160, LEFT, y, function()
            local ok, reason = ns.CreateProfile(name:GetText())
            status:SetText(ns.L(ok and "Profile created." or reason))
            if ok then name:SetText(""); name:ClearFocus() end
            ReflowSections()
        end)
        AddButton("Import / export", 180, LEFT + 170, y, ns.OpenProfileTransfer)
        y = y - 36
        local rename = AddButton("Rename profile", 160, LEFT, y, function()
            local ok, reason = ns.RenameProfile(name:GetText())
            status:SetText(ns.L(ok and "Profile renamed." or reason))
            if ok then name:SetText(""); name:ClearFocus() end
            ReflowSections()
        end)
        local delete = AddButton("Delete profile", 180, LEFT + 170, y, function()
            ns.RequestDeleteProfile(function(ok, reason)
                if ok or reason then status:SetText(ns.L(ok and "Profile deleted." or reason)) end
                ReflowSections()
            end)
        end)
        AddRefresher(function()
            local canModify = ns.IsOptionAvailable("renameProfile")
            rename:SetEnabled(canModify)
            delete:SetEnabled(canModify)
        end)
        y = y - 36
        status = AddLabel("", y)
        status:SetWidth(520)
        y = y - 36
        -- Static labels use the selected language after /reload.
        AddDropdown("Language", ns.GetLanguageChoices(), function() return ns.GetLanguageSelection(ns.db.language) end,
            function(value) ns.db.language = value end)
        AddLabel("Changes apply after reloading the UI.", y):SetWidth(520)
        y = y - 32
        AddButton("Reload UI", 150, LEFT, y, function() ReloadUI() end)
        y = y - 40
        function ns.ScrollToProfileOptions()
            ns.SelectOptionsTab("profile")
        end
    end

    AddSectionHeader("Cache Status", "cache_status")

    AddDropdown("Mode", ns.MODE_CHOICES,
        function() return ns.db.forceFlavor or "auto" end,
        function(value)
            ns.db.forceFlavor = value
            ns.InvalidateTrainerIndex()
            ns.ApplyAddonState(false)
            ns.QueueOptionsRefresh()
        end)

    local cacheStatusText = body:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    cacheStatusText:SetPoint("TOPLEFT", body, "TOPLEFT", LEFT, y - 4)
    local cacheStatusCell = TrackElement(cacheStatusText, LEFT, y - 4)
    cacheStatusCell.isVisible = IsForeverMode
    cacheStatusText:SetWidth(410)
    cacheStatusText:SetJustifyH("LEFT")
    cacheStatusText:SetWordWrap(true)

    local function RefreshCacheStatus()
        if not cacheStatusText then return end
        local status = ns.GetTrainerCacheStatus()
        if not status then
            cacheStatusText:SetText(ns.L("Cache status unavailable."))
            return
        end
        local lastScan = status.lastScanAt and date("%Y-%m-%d %H:%M", status.lastScanAt) or ns.L("Never")
        local rescan = status.rescanRequired and "\n" .. ns.L("A trainer rescan is required.") or ""
        local statusText = ns.L(
            "Flavor: %s\nClass: %s\nCached abilities: %d\nLast trainer: %s\nLast scan: %s\nSchema: %d%s",
            status.flavor or ns.L("unknown"), status.classToken or ns.L("unknown"), status.count or 0,
            status.npcName or ns.L("None"), lastScan, status.schemaVersion or 0, rescan)
        cacheStatusText:SetText(statusText)
    end
    AddRefresher(RefreshCacheStatus)
    RefreshCacheStatus()
    y = y - 88

    AddButton("Clear trainer cache", 160, LEFT, y, function()
        ns.ClearScannedTrainerData()
        RefreshCacheStatus()
        ReflowSections()
        print("|cff3fe0ffGnomeLevelUp|r: cleared all scanned trainer data. Visit a trainer again to re-scan it.")
    end)
    AddButton("Refresh Cache Status", 160, LEFT + 170, y, function() RefreshCacheStatus(); ReflowSections() end)
    y = y - 36

    local contributorsTitle = body:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    contributorsTitle:SetText(ns.L("Special Thanks"))
    TrackElement(contributorsTitle, LEFT, y)
    y = y - 26
    local contributors = body:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    contributors:SetText("Shadowhand, Alyssa, Molly, Rena, 3Zeah, Sindarina, Bun, Buildábear, Afleyna, Gwen")
    TrackElement(contributors, LEFT, y)
    y = y - 32

    optionLayout.topPadding = function(width)
        chrome:SetFrameLevel(panel:GetFrameLevel() + 30)
        local logoWidth = math.min(240, math.max(80, width - 24))
        local logoHeight = logoWidth / ns.MENU_LOGO_ASPECT
        menuLogo:SetSize(logoWidth, logoHeight)
        ns.WrapOptionsText(byline, math.max(40, width - 32), "CENTER")
        local headerBottom = 8 + logoHeight + 4 + version:GetStringHeight() + 2 + byline:GetStringHeight() + 16
        local caption = controllerOptionsButton:GetFontString()
        local launcherWidth = math.min(240, math.max(80, width - 40))
        controllerOptionsButton:SetWidth(launcherWidth)
        local launcherHeight = caption and ns.WrapOptionsText(caption, launcherWidth - 20) + 12 or 26
        controllerOptionsButton:SetHeight(math.max(26, launcherHeight))
        controllerOptionsButton:ClearAllPoints()
        controllerOptionsButton:SetPoint("TOP", chrome, "TOP", 0, -headerBottom)
        local tabTop = headerBottom + (controllerOptionsButton:IsShown() and math.max(26, launcherHeight) + 12 or 0)
        local headerHeight = optionTabs:Layout(width, tabTop, menuLogo) + 4
        chrome:SetHeight(headerHeight)
        footer:SetFrameLevel(panel:GetFrameLevel() + 30)
        footer:SetWidth(width + 32)
        footerLayout:Reflow()
        watermark.gluFooterHeight = footer:GetHeight()
        CropOptionsWatermark(watermark, watermark.gluFooterHeight)
        if optionsScroll then
            optionsScroll:ClearAllPoints()
            optionsScroll:SetPoint("TOPLEFT", panel, "TOPLEFT", 4, -(headerHeight + 8))
            optionsScroll:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", -28, footer:GetHeight())
        end
        return 8
    end
    optionLayout.onReflow = function()
        if optionsScroll then
            optionsScroll:UpdateScrollChildRect()
            local maximum = math.max(0, body:GetHeight() - optionsScroll:GetHeight())
            optionsScroll:SetVerticalScroll(math.min(optionsScroll:GetVerticalScroll(), maximum))
        end
    end
    ns.GroupMouseOptions(optionLayout)
    panel.gluOptionGroups = optionLayout.subsections
    optionLayout.ready = true
    local function RefreshOptionsWidth()
        local width = optionsScroll and optionsScroll:GetWidth() or panel:GetWidth()
        if width and width > 0 and body ~= panel then body:SetWidth(math.max(160, width)) end
        ReflowSections()
    end
    if optionsScroll then optionsScroll:HookScript("OnSizeChanged", RefreshOptionsWidth) end
    body:HookScript("OnSizeChanged", function() if not optionLayout.running then ReflowSections() end end)
    RefreshOptionsWidth()

    local refreshQueued, refreshGeneration, refreshing = false, 0, false
    function ns.RefreshOptionsPanel()
        if not ns.db then return end
        if refreshing then return end
        refreshGeneration = refreshGeneration + 1
        refreshQueued = false
        refreshing = true
        if optionTabs.selected == "debug" and not ns.IsDebugEnabled() then optionTabs.selected = "mode" end
        for _, section in ipairs(sections) do
            section.collapsed = ns.db.collapsedSections and ns.db.collapsedSections[section.key] == true
            local title = section.title
            if ns.GetCurrentFlavor() == "retail" then
                if section.key == "trainer_data" then title = "Abilities" end
                if section.key == "cache_status" then title = "Mode" end
            end
            section.label:SetText((section.collapsed and "[+] " or "[-] ") .. ns.L(title))
        end
        optionLayout.defer = true
        if ns.IsDebugEnabled() and debugBuilders then
            for _, build in ipairs(debugBuilders) do build() end
            debugBuilders = nil
            panel.gluDebugOptionsBuilt = true
            ns.GroupMouseOptions(optionLayout)
        end
        for _, entry in ipairs(refreshers) do
            if entry.area == "footer" or entry.area == optionTabs.selected or optionTabs.query ~= "" then entry.refresh() end
        end
        optionLayout.defer = false
        RefreshOptionsWidth()
        refreshing = false
    end
    -- Setting changes in one frame share a refresh. Opening a tab flushes it
    -- immediately, and hidden tabs read the latest settings when selected.
    function ns.QueueOptionsRefresh()
        if refreshQueued or not panel:IsShown() then return end
        refreshQueued = true
        local generation = refreshGeneration
        local function Flush()
            if generation ~= refreshGeneration then return end
            refreshQueued = false
            if panel:IsShown() then ns.RefreshOptionsPanel() end
        end
        if C_Timer and C_Timer.After then C_Timer.After(0, Flush) else Flush() end
    end
    optionTabs.onSelect = ns.RefreshOptionsPanel

    function ns.IsPreviewSuspensionRequested()
        return ns.db and ns.db.suspendPreview ~= false
            and ((panel.IsVisible and panel:IsVisible() or not panel.IsVisible and panel:IsShown()) or (ns.IsControllerOptionsShown and ns.IsControllerOptionsShown()))
    end

    local function RefreshModelFields()
        ns.RefreshPlayerModelIdentity()
        for _, cell in ipairs(modelCells) do
            if cell.control:HasFocus() then
                -- Replace pending text before focus loss can commit it to a new form.
                for _, spec in ipairs(ns.MODEL_SETTINGS) do
                    if cell.optionLabel == spec.label then cell.control:SetText(tostring(ns.GetPlayerModelSetting(spec.key)));break end
                end
                cell.control:ClearFocus()
            end
        end
    end
    panel:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
    panel:RegisterUnitEvent("UNIT_MODEL_CHANGED", "player")
    panel:SetScript("OnEvent", function()
        local _, class = UnitClass("player")
        if class ~= "DRUID" or not panel:IsShown() then return end
        RefreshModelFields()
        ns.RefreshOptionsPanel()
    end)
    panel:SetScript("OnShow", function()
        RefreshModelFields()
        controllerPollElapsed = 0
        lastControllerActive, lastControllerGlyphStyle = nil, nil
        RefreshControllerOptionsButton()
        RefreshSeasonalWatermark()
        ns.RefreshOptionsPanel()
        if optionTabs.selected == "level_history" then ns.RefreshLevelHistoryOptions() end
        ns.RefreshPreviewSuspension()
    end)
    panel:SetScript("OnHide", function()
        ns.RefreshPreviewSuspension()
        if controllerLauncherOwner and controllerLauncherBound
            and type(ClearOverrideBindings) == "function"
            and not (type(InCombatLockdown) == "function" and InCombatLockdown()) then
            pcall(ClearOverrideBindings, controllerLauncherOwner)
        end
        if controllerLauncherOwner then controllerLauncherOwner:Hide() end
        controllerLauncherBound = false
    end)
    panel:SetScript("OnUpdate", function(_, elapsed)
        controllerPollElapsed = controllerPollElapsed + (elapsed or 0)
        if controllerPollElapsed < 0.20 then return end
        controllerPollElapsed = 0
        RefreshControllerOptionsButton()
        if lastControllerActive ~= panel.gluChromeController then
            panel.gluChromeController = lastControllerActive
            ReflowSections()
        end
    end)

    panel.OnCommit = function() end
    panel.OnDefault = function() ns.ResetOptionsToDefaults() end
    panel.OnRefresh = function() ns.RefreshOptionsPanel() end
    panel.okay = function() end
    panel.cancel = function() end
    panel.default = function() ns.ResetOptionsToDefaults() end
    panel.refresh = function() ns.RefreshOptionsPanel() end

    panel.gluOptionsBuilt = true
end

function ns.OpenProfileOptions()
    ns.ToggleOptions(true)
    BuildOptions()
    ns.ScrollToProfileOptions()
end

-- Refreshes caused by other settings changes should not create the controls.
ns.RefreshOptionsPanel = function() end
ns.QueueOptionsRefresh = function() end
ns.RefreshSoundOptions = function() end
function ns.IsPreviewSuspensionRequested()
    return ns.db and ns.db.suspendPreview ~= false
        and ((panel and (panel.IsVisible and panel:IsVisible() or not panel.IsVisible and panel:IsShown())) or (ns.IsControllerOptionsShown and ns.IsControllerOptionsShown()))
end

function ns.InitializeOptions()
    if panel then return end
    panel = CreateFrame("Frame", "GnomeLevelUpOptionsPanel", UIParent)
    panel.name = PANEL_NAME
    panel:Hide()
    ns.optionsPanel = panel
    panel:SetScript("OnShow", function(self)
        BuildOptions()
        -- BuildOptions installs the full handler; this first OnShow has already
        -- started, so explicitly run that handler once as well.
        local onShow = self:GetScript("OnShow")
        if onShow then onShow(self) end
    end)
    panel.OnCommit = function() end
    panel.OnDefault = function() ns.ResetOptionsToDefaults() end
    panel.OnRefresh = function() ns.RefreshOptionsPanel() end
    panel.okay, panel.cancel = function() end, function() end
    panel.default, panel.refresh = panel.OnDefault, panel.OnRefresh
    pcall(function()
        if Settings and Settings.RegisterCanvasLayoutCategory and Settings.RegisterAddOnCategory then
            local category = Settings.RegisterCanvasLayoutCategory(panel, PANEL_NAME)
            Settings.RegisterAddOnCategory(category)
            ns.settingsCategory = category
            registeredWith = "settings"
        elseif InterfaceOptions_AddCategory then
            InterfaceOptions_AddCategory(panel)
            registeredWith = "interface"
        end
    end)
end

local standalone
local function ToggleStandalone()
    if not standalone then
        standalone = CreateFrame("Frame", "GnomeLevelUpOptionsWindow", UIParent, "BackdropTemplate")
        standalone:Hide()
        standalone:SetSize(620, 540)
        standalone:SetPoint("CENTER")
        standalone:SetFrameStrata("DIALOG")
        standalone:SetMovable(true)
        standalone:EnableMouse(true)
        standalone:RegisterForDrag("LeftButton")
        standalone:SetScript("OnDragStart", standalone.StartMoving)
        standalone:SetScript("OnDragStop", standalone.StopMovingOrSizing)
        standalone:SetBackdrop({
            bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
            edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
            tile = true, tileSize = 32, edgeSize = 32,
            insets = { left = 11, right = 12, top = 12, bottom = 11 },
        })
        local close = CreateFrame("Button", nil, standalone, "UIPanelCloseButton")
        close:SetPoint("TOPRIGHT", -2, -2)
        panel:SetParent(standalone)
        panel:ClearAllPoints()
        panel:SetPoint("TOPLEFT", standalone, "TOPLEFT", 14, -30)
        panel:SetPoint("BOTTOMRIGHT", standalone, "BOTTOMRIGHT", -14, 14)
        panel:Show()
    end
    standalone:SetShown(not standalone:IsShown())
end

function ns.ToggleOptions(forceKeyboard)
    ns.InitializeOptions()
    ns.EnsureDatabase()
    local controllerActive = ns.IsControllerUIActive()
    -- Read both CVar surfaces here as well. On Forever the slash command can
    -- run during the same frame that the native UI switches input styles, so
    -- one API may briefly report the previous value.
    if not controllerActive and type(GetCVar) == "function" then
        local ok, style = pcall(GetCVar, "InputDeviceInterfaceStyle")
        controllerActive = ok and (style == "1" or style == "gamepad")
    end
    if not controllerActive and C_CVar and type(C_CVar.GetCVar) == "function" then
        local ok, style = pcall(C_CVar.GetCVar, "InputDeviceInterfaceStyle")
        controllerActive = ok and (style == "1" or style == "gamepad")
    end
    if controllerActive and not forceKeyboard and ns.ToggleControllerOptions then
        -- The controller page is the primary options page in this mode. Open
        -- it directly so the first /glu options command is sufficient.
        ns.ToggleControllerOptions(true)
        return
    end
    -- Forever's native gamepad settings teardown can taint Blizzard's protected
    -- binding cleanup. Keep this addon panel out of that transition.
    if registeredWith == "settings" and Settings.OpenToCategory then
        local category = ns.settingsCategory
        local id = category.GetID and category:GetID() or category.ID
        Settings.OpenToCategory(id)
    elseif registeredWith == "interface" then
        local InterfaceOptionsFrame_OpenToCategory = _G["InterfaceOptionsFrame_OpenToCategory"]
        if type(InterfaceOptionsFrame_OpenToCategory) == "function" then
            InterfaceOptionsFrame_OpenToCategory(panel)
            InterfaceOptionsFrame_OpenToCategory(panel)
        else
            ToggleStandalone()
        end
    else
        ToggleStandalone()
    end
end

