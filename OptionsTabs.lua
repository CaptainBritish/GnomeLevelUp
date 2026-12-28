local ADDON_NAME, ns = ...

-- Tabs filter the existing measured cells; controls and their saved values are
-- never rebuilt when switching pages. The strip wraps for narrow/localized UI.
local function CommitFocusedInputs(layout)
    for _, row in pairs(layout.rows) do
        for _, cell in ipairs(row) do
            if not cell.skip then
                for _, widget in ipairs(cell.widgets) do
                    if widget.HasFocus and widget:HasFocus() and widget.ClearFocus then widget:ClearFocus() end
                end
            end
        end
    end
end

function ns.CreateOptionsTabs(panel, chrome, scroll, layout)
    local tabs = { selected = "appearance", scrollPositions = {}, buttons = {}, query = "", searchWords = {} }
    local definitions = {
        {"appearance", "Appearance"}, {"colors", "Colors"}, {"animation", "Animation"},
        {"mode", "Mode"}, {"trainer_data", "Trainer Data"}, {"sound", "Sound"},
        {"profile", "Profile"}, {"cache_status", "Cache Status"}, {"debug", "Debug"},
        {"level_history", "Level History"},
    }
    panel.gluOptionsTabs = tabs
    local search = CreateFrame("EditBox", nil, chrome, "InputBoxTemplate")
    search:SetAutoFocus(false)
    search:SetMaxLetters(120)
    search:SetHeight(24)
    tabs.searchBox = search
    local placeholder = search:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    placeholder:SetText(ns.L("Search"))
    placeholder:SetTextColor(.5, .5, .5)
    placeholder:SetJustifyH("LEFT")
    placeholder:SetHeight(18)
    placeholder:SetPoint("LEFT", search, "LEFT", 0, 0)
    placeholder:SetPoint("RIGHT", search, "RIGHT", -4, 0)
    placeholder:SetShown(search:GetText() == "")
    tabs.searchPlaceholder = placeholder
    function tabs:Reset(all)
        if not all and self.query ~= "" then return end
        CommitFocusedInputs(layout)
        if all then ns.ResetOptionsToDefaults() else ns.ResetOptionsTab(self.selected) end
    end
    function tabs:GetLabel(key)
        if key == "trainer_data" and ns.GetCurrentFlavor() == "retail" then return ns.L("Abilities") end
        for _, spec in ipairs(definitions) do if spec[1] == key then return ns.L(spec[2]) end end
        return key
    end
    local empty = layout.parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    empty:SetText(ns.L("No matching options."))
    empty:SetPoint("TOPLEFT", layout.parent, "TOPLEFT", 16, -8)
    empty:Hide()
    tabs.emptyText = empty
    layout.searchResults = function(count) empty:SetShown(tabs.query ~= "" and count == 0) end
    layout.searchTitle = function(group)
        local title = group.area
        for _, spec in ipairs(definitions) do if spec[1] == group.area then title = spec[2];break end end
        if group.area == "trainer_data" and ns.GetCurrentFlavor() == "retail" then title = "Abilities" end
        return ns.L(title) .. " / " .. ns.L(group.title)
    end
    function tabs:Matches(cell)
        if self.query == "" then return true end
        local label = cell.optionLabel or cell.label and cell.label:GetText()
            or cell.control and cell.control.GetText and cell.control:GetText() or ""
        local description, source = ns.GetOptionDescription(label)
        local locale, group = ns.GetLocale(), cell.subsection and cell.subsection.title
        -- Keep one text entry per control, independent of how many queries are
        -- typed. Locale, label and help changes replace it on the next match.
        local cached = cell.searchCache
        if not cached or cached.locale ~= locale or cached.label ~= label or cached.source ~= source
            or cached.description ~= description or cached.group ~= group then
            cached = {locale = locale, label = label, source = source, description = description, group = group,
                text = table.concat({label, source or "", source and ns.L(source) or "",
                    description and ns.L(description) or "", group and ns.L(group) or ""}, " "):lower()}
            cell.searchCache = cached
        end
        for _, word in ipairs(self.searchWords) do
            if not cached.text:find(word, 1, true) then return false end
        end
        return true
    end
    layout.matchesSearch = function(cell) return tabs:Matches(cell) end
    layout.filterCell = function(cell)
        local key = cell.debugOnly and "debug" or cell.section and cell.section.key
        if tabs.query ~= "" then return cell.subsectionHeader or tabs:Matches(cell) end
        return key == tabs.selected
    end
    function tabs:SetSearch(value)
        local query = (value or ""):match("^%s*(.-)%s*$"):lower()
        if self.query == query then return end
        if self.query == "" and scroll then self.scrollPositions[self.selected] = scroll:GetVerticalScroll() end
        CommitFocusedInputs(layout)
        if GameTooltip then GameTooltip:Hide() end
        if type(CloseDropDownMenus) == "function" then CloseDropDownMenus() end
        self.query, layout.searching = query, query ~= ""
        self.searchWords = {}
        for word in query:gmatch("%S+") do self.searchWords[#self.searchWords + 1] = word end
        if self.onSelect then self.onSelect() else layout:Reflow() end
        if scroll then scroll:SetVerticalScroll(query ~= "" and 0 or self.scrollPositions[self.selected] or 0) end
    end
    search:SetScript("OnTextChanged", function(self)
        placeholder:SetShown(self:GetText() == "")
        tabs:SetSearch(self:GetText())
    end)
    search:SetScript("OnEscapePressed", function(self)
        if self:GetText() ~= "" then self:SetText("") else self:ClearFocus() end
    end)
    search:SetScript("OnEnterPressed", function(self) self:ClearFocus() end)
    function tabs:Select(key)
        if key == "debug" and not ns.IsDebugEnabled() then return false end
        local found = false
        for _, definition in ipairs(definitions) do if definition[1] == key then found = true end end
        if not found then return false end
        if self.query ~= "" then search:SetText("") end
        local changed = self.selected ~= key
        if changed then
            if scroll then self.scrollPositions[self.selected] = scroll:GetVerticalScroll() end
            -- Commit text edits before their controls become hidden.
            CommitFocusedInputs(layout)
            if GameTooltip then GameTooltip:Hide() end
            if type(CloseDropDownMenus) == "function" then CloseDropDownMenus() end
            self.selected = key
        end
        if key == "level_history" and ns.RefreshLevelHistoryOptions then ns.RefreshLevelHistoryOptions() end
        if self.onSelect then self.onSelect() else layout:Reflow() end
        if scroll and changed then
            local maximum = math.max(0, layout.parent:GetHeight() - scroll:GetHeight())
            scroll:SetVerticalScroll(math.min(maximum, self.scrollPositions[key] or 0))
        end
        return true
    end
    for _, definition in ipairs(definitions) do
        local key, label = definition[1], definition[2]
        local button = CreateFrame("Button", nil, chrome, "UIPanelButtonTemplate")
        button:EnableMouse(true)
        button:RegisterForClicks("LeftButtonUp")
        button:SetText(ns.L(label));button.gluTabKey = key
        local selected = button:CreateTexture(nil, "OVERLAY")
        selected:SetColorTexture(1, .82, .2, .9)
        selected:SetHeight(2)
        selected:SetPoint("BOTTOMLEFT", button, "BOTTOMLEFT", 5, 2)
        selected:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -5, 2)
        button.gluSelectionLine = selected
        button:SetScript("OnClick", function() tabs:Select(key) end)
        tabs.buttons[#tabs.buttons + 1] = button
    end
    function tabs:Layout(width, top, logo)
        if self.selected == "debug" and not ns.IsDebugEnabled() then self.selected = "mode" end
        search:ClearAllPoints()
        local searchWidth = logo and (width + 32 - logo:GetWidth()) / 2 - 34 or 0
        if searchWidth >= 80 then
            search:SetPoint("TOPLEFT", chrome, "TOPLEFT", 22, -10)
            search:SetPoint("TOPRIGHT", logo, "TOPLEFT", -12, -2)
        else
            -- Narrow settings windows cannot fit a field beside the logo.
            search:SetPoint("TOPLEFT", chrome, "TOPLEFT", 22, -top)
            search:SetPoint("TOPRIGHT", chrome, "TOPRIGHT", -16, -top)
            top = top + 32
        end
        placeholder:SetText(ns.L("Search"))
        ns.ApplyLocaleFont(placeholder)
        ns.ApplyLocaleFont(search)
        if self.resetButton then
            self.resetButton:SetText(ns.L("Reset %s", self:GetLabel(self.selected)))
            self.resetButton:SetEnabled(self.query == "" and ns.CanResetOptionsTab(self.selected))
        end
        local visible = {}
        for index, button in ipairs(self.buttons) do
            local key, label = definitions[index][1], definitions[index][2]
            local shown = key ~= "debug" or ns.IsDebugEnabled()
            button:SetShown(shown)
            if shown then
                if key == "trainer_data" and ns.GetCurrentFlavor() == "retail" then label = "Abilities" end
                button:SetText(ns.L(label));visible[#visible + 1] = button
            end
        end
        local columns = math.max(1, math.floor((width + 6) / 112))
        columns = math.min(columns, #visible)
        local cellWidth = (width - (columns - 1) * 6) / columns
        local cursor = top
        for first = 1, #visible, columns do
            local height = 26
            for column = 0, columns - 1 do
                local button = visible[first + column]
                if button then height = math.max(height, ns.WrapOptionsText(button:GetFontString(), cellWidth - 14, "CENTER") + 10) end
            end
            for column = 0, columns - 1 do
                local button = visible[first + column]
                if button then
                    button:SetSize(cellWidth, height);button:ClearAllPoints()
                    local slot = button.gluTabKey == "level_history" and columns - 1 or column
                    button:SetPoint("TOPLEFT", chrome, "TOPLEFT", 16 + slot * (cellWidth + 6), -cursor)
                    button:GetFontString():SetTextColor(button.gluTabKey == self.selected and 1 or .8,
                        button.gluTabKey == self.selected and .82 or .8, button.gluTabKey == self.selected and .2 or .8)
                    button.gluSelectionLine:SetShown(button.gluTabKey == self.selected)
                end
            end
            cursor = cursor + height + 6
        end
        return cursor
    end
    return tabs
end
