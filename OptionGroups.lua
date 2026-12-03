local _, ns = ...

-- The mouse and controller menus share source-label groups and saved collapse keys.
ns.OPTION_GROUP_HELP = "Expand or collapse this section."
local definitions = {
    appearance = { {"portrait", "Portrait"}, {"theme", "Theme and layout"},
        {"text", "Text"}, {"timeline", "Level timeline"} },
    colors = { {"textures", "Textures"}, {"text", "Text"}, {"abilities", "Abilities"}, {"effects", "Effects"} },
    animation = { {"general", "General"}, {"portrait", "Portrait"}, {"abilities", "Abilities"},
        {"background", "Background"}, {"frame", "Frame"} },
    mode = { {"general", "General"}, {"stats", "Stats Gained"}, {"controls", "Controls"}, {"screenshots", "Screenshots"} },
    trainer_data = { {"abilities", "Abilities"}, {"trainer", "Trainer Data"}, {"pets", "Show pet skills"},
        {"costs", "Costs"}, {"filters", "Filters"} },
    sound = { {"level", "Level-up sound"}, {"custom", "Custom sound"} },
    profile = { {"profiles", "Profile"}, {"language", "Language"} },
    cache_status = { {"mode", "Mode"}, {"trainer", "Trainer Data"} },
    level_history = { {"settings", "General"}, {"records", "Records"} },
    debug = { {"reports", "Reports"}, {"sound", "Sound"}, {"particles", "Particles"},
        {"portrait", "Portrait ring"}, {"textures", "Textures"}, {"history", "Level History"} },
}
local labels = {}
local function Assign(area, group, list)
    labels[area] = labels[area] or {}
    for _, label in ipairs(list) do labels[area][label] = group end
end
Assign("appearance", "portrait", {"Portrait", "Portrait ring", "Force 2D portraits in Druid forms", "Separate settings for each Druid form"})
Assign("appearance", "theme", {"Theme", "Background", "Background Fill Mode", "Frame", "Frame strata", "Font"})
Assign("appearance", "text", {"Stat text size", "Heading text size", "Time to Level text size", "Ability Cost Size"})
Assign("appearance", "timeline", {"Show level timeline", "Timeline skills per level", "Timeline opacity", "Timeline Steps", "Look ahead for timeline abilities"})
for _, spec in ipairs(ns.MODEL_SETTINGS) do Assign("appearance", "portrait", {spec.label}) end
Assign("colors", "textures", {"Background hue", "Frame hue", "Portrait ring hue", "Reset Theme Hues", "Portrait border"})
Assign("colors", "abilities", {"Abilities header", "Ability icon border"})
Assign("colors", "effects", {"Animated Elements", "Section divider", "Use class colors", "Class-coloured portrait background", "Show text shadows", "Timeline colour"})
Assign("animation", "portrait", {"Portrait pulse and starburst", "Portrait motes", "Portrait and ring settle", "Portrait ring glint"})
Assign("animation", "abilities", {"Highlight new abilities", "Emphasize stat gains", "Click to reveal abilities", "Mouseover to reveal abilities"})
Assign("animation", "background", {"Background motes", "Weather motes", "Background animations"})
Assign("animation", "frame", {"Frame edge glow", "Reveal dividers"})
Assign("mode", "stats", {"Show secondary stats", "Switch to secondary stats at", "Shorten stat totals", "Relevant stats only", "Equal-width stat text", "Abbreviate stat names"})
Assign("mode", "controls", {"Right-click to close", "Allow click-through", "Ignore mouseover delay", "Controller glyphs", "Show minimap button", "Show untrained skill count"})
Assign("mode", "screenshots", {"Screenshot milestones", "Screenshot every level", "Milestone interval"})
Assign("mode", "screenshots", {"Screenshot personal bests", "Screenshot guild records"})
Assign("animation", "general", {"Gentler effects"})
Assign("trainer_data", "trainer", {"Check trainer lists for catalogue changes", "Automatically save trainer data", "Export trainer report"})
Assign("trainer_data", "pets", {"Show Warlock pet abilities", "Filter grimoires by active pet", "Show Hunter pet abilities", "Show saved Beast Training skills", "Show pet skills"})
Assign("trainer_data", "costs", {"Show learning costs", "Show prices in tooltips"})
for _, spec in ipairs(ns.ABILITY_FILTERS) do Assign("trainer_data", "filters", {spec.label}) end
Assign("sound", "level", {"Play sound on level up", "Sound", "Sound channel", "Play sound", "Level-up sound", "Sound volume", "Use Theme Sounds", "Use GLU Sounds", "Mute Blizzard level-up sound", "Reset to Defaults"})
Assign("sound", "custom", {"Custom sound file", "Registered custom sound"})
Assign("sound", "level", {"Effect volume", "Reveal volume"})
Assign("profile", "language", {"Language", "Changes apply after reloading the UI.", "Reload UI"})
Assign("cache_status", "mode", {"Mode"})
Assign("debug", "history", {"History mode", "Fill sample times (20h)", "Clear sample history"})
Assign("debug", "portrait", {"Portrait ring scale", "Portrait ring offset X", "Portrait ring offset Y"})
for _, spec in ipairs(ns.ANIMATION_SOUND_SETTINGS) do Assign("debug", "sound", {spec.label .. " (ID)"}) end
for _, spec in ipairs(ns.PARTICLE_SETTINGS) do
    Assign("debug", "particles", {spec.countLabel, spec.sizeLabel, spec.opacityLabel})
end
for _, spec in ipairs({ns.FIREWORK_SETTINGS, ns.FRAME_INSET_SETTING}) do
    for _, key in ipairs({"sizeLabel", "opacityLabel", "valueLabel"}) do
        if spec[key] then Assign("debug", "particles", {spec[key]}) end
    end
end
for _, spec in ipairs(ns.EFFECT_OPACITY_SETTINGS) do Assign("debug", "particles", {spec.opacityLabel}) end

local function Area(key) return key == "trainer" and "trainer_data" or key end
local parents = {}

function ns.IsOptionGroupHidden(key)
    local parent = parents[key]
    return parent and (ns.IsOptionGroupCollapsed(parent) or ns.IsOptionGroupHidden(parent)) or false
end

local function Definition(area, label, kind)
    area = Area(area)
    local list = definitions[area]
    if not list then return end
    local group = labels[area] and labels[area][label]
    if not group then
        if area == "appearance" then group = "theme"
        elseif area == "colors" then group = "text"
        elseif area == "trainer_data" then group = "abilities"
        elseif area == "sound" then group = "custom"
        elseif area == "profile" then group = "profiles"
        elseif area == "cache_status" then group = "trainer"
        elseif area == "level_history" then group = kind == "history" and "records" or "settings"
        elseif area == "debug" then
            group = "reports"
            if label and (label:find(" hue", 1, true) or label:find(" rotation", 1, true)
                or label:find("Flip ", 1, true)) then group = "textures" end
        else group = "general" end
    end
    for index, spec in ipairs(list) do
        if spec[1] == group then return area .. ":" .. group, spec[2], index end
    end
end

function ns.IsOptionGroupCollapsed(key)
    local saved = ns.db and ns.db.collapsedSections
    return type(saved) == "table" and saved[key] == true
end

function ns.ToggleOptionGroup(key)
    ns.db.collapsedSections = type(ns.db.collapsedSections) == "table" and ns.db.collapsedSections or {}
    ns.db.collapsedSections[key] = not ns.IsOptionGroupCollapsed(key) or nil
end

function ns.GroupControllerOptions(area, entries)
    if area == "setup" then return entries end
    local groups, order = {}, {}
    for _, entry in ipairs(entries) do
        local _, source = ns.GetOptionDescription(entry.label)
        local key, title, rank = Definition(area, source or entry.label)
        if not key then return entries end
        if not groups[key] then
            groups[key] = {key = key, title = title, rank = rank, entries = {}}
            order[#order + 1] = groups[key]
        end
        local children = groups[key].entries
        children[#children + 1] = entry
    end
    table.sort(order, function(a, b) return a.rank < b.rank end)
    local result = {}
    for _, group in ipairs(order) do
        if not ns.IsOptionGroupHidden(group.key) then
            result[#result + 1] = {
                label = group.title, isOptionGroup = true, groupKey = group.key, groupParent = parents[group.key],
                get = function() return ns.IsOptionGroupCollapsed(group.key) and "[+]" or "[-]" end,
                activate = function()
                    ns.ToggleOptionGroup(group.key)
                    if ns.RefreshOptionsPanel then ns.RefreshOptionsPanel() end
                end,
            }
            if not ns.IsOptionGroupCollapsed(group.key) then
                for _, entry in ipairs(group.entries) do result[#result + 1] = entry end
            end
        end
    end
    return result
end

function ns.GroupMouseOptions(layout)
    local cells = {}
    layout.subsections = layout.subsections or {}
    for _, row in pairs(layout.rows) do
        for _, cell in ipairs(row) do
            if not cell.skip and not cell.subsectionHeader then
                cell.groupOriginalY = cell.groupOriginalY or cell.y
                cell.groupOriginalX = cell.groupOriginalX or cell.x
                cells[#cells + 1] = cell
            end
        end
    end
    table.sort(cells, function(a, b)
        if a.groupOriginalY == b.groupOriginalY then return a.groupOriginalX < b.groupOriginalX end
        return a.groupOriginalY > b.groupOriginalY
    end)
    for _, group in pairs(layout.subsections) do group.cells = {} end
    local groups, order, hidden = {}, {}, {}
    for _, cell in ipairs(cells) do
        local area = cell.debugOnly and "debug" or cell.section and cell.section.key
        if cell.kind == "header" then hidden[#hidden + 1] = cell
        elseif cell.subsectionLabel then
            cell.skip = true
            for _, widget in ipairs(cell.widgets) do widget:Hide() end
        else
            local label = cell.optionLabel or cell.label and cell.label:GetText() or cell.control and cell.control.GetText and cell.control:GetText()
            local source
            if label then local description;description, source = ns.GetOptionDescription(label) end
            local key, title, rank = Definition(area, source or label, cell.kind)
            if key then
                local group = layout.subsections[key]
                if not group then
                    group = {key = key, title = title, area = area, rank = rank, cells = {}}
                    layout.subsections[key] = group
                    local button = CreateFrame("Button", nil, layout.parent)
                    button:SetHighlightTexture("Interface\\Buttons\\UI-Listbox-Highlight", "ADD")
                    local caption = button:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                    local line = button:CreateTexture(nil, "BACKGROUND")
                    line:SetColorTexture(.55, .55, .55, .45);line:SetHeight(1)
                    line:SetPoint("BOTTOMLEFT", button, "BOTTOMLEFT", 4, 0)
                    line:SetPoint("BOTTOMRIGHT", button, "BOTTOMRIGHT", -4, 0)
                    group.header = {kind = "header", subsectionHeader = true, subsection = group,
                        section = {key = area}, debugOnly = area == "debug", columns = 1,
                        label = caption, control = button, widgets = {button, caption, line}, x = 0,
                        indent = parents[key] and 12 or 0}
                    for _, widget in ipairs(group.header.widgets) do widget.gluOptionsCell = group.header end
                    button:SetScript("OnClick", function()
                        for _, childGroup in pairs(layout.subsections) do
                            if childGroup == group or parents[childGroup.key] == key then
                                for _, child in ipairs(childGroup.cells) do
                                    for _, widget in ipairs(child.widgets) do
                                        if widget.HasFocus and widget:HasFocus() then widget:ClearFocus() end
                                    end
                                end
                            end
                        end
                        if GameTooltip then GameTooltip:Hide() end
                        ns.ToggleOptionGroup(key);layout:Reflow()
                    end)
                    button:SetScript("OnEnter", function(self) ns.ShowOptionTooltip(self, title, ns.OPTION_GROUP_HELP) end)
                    button:SetScript("OnLeave", function() if GameTooltip then GameTooltip:Hide() end end)
                end
                cell.subsection = group
                if not groups[key] then groups[key] = group;order[#order + 1] = group end
                group.cells[#group.cells + 1] = cell
            else hidden[#hidden + 1] = cell end
        end
    end
    table.sort(order, function(a, b)
        if a.area ~= b.area then return a.area < b.area end
        return a.rank < b.rank
    end)
    layout.rows = {}
    local cursor = 0
    local function Row(cell, y)
        cell.y = y;layout.rows[y] = layout.rows[y] or {}
        table.insert(layout.rows[y], cell)
    end
    for _, group in ipairs(order) do
        cursor = cursor - 1;Row(group.header, cursor)
        local index = 1
        local previous, count, columns
        while index <= #group.cells do
            local first = group.cells[index]
            local last = index
            while group.cells[last + 1] and group.cells[last + 1].groupOriginalY == first.groupOriginalY do
                last = last + 1
            end
            local size = last - index + 1
            local packed = first.kind == "checkbox" or first.kind == "dropdown" or first.kind == "color"
                or first.kind == "stepper" or first.kind == "edit" or first.kind == "button"
            local preferred = first.columns or math.max(size, packed and 2 or 1)
            -- Keep existing pairs intact; combine compatible spare rows without
            -- carrying their old column positions or extra section spacing.
            if not packed or first.kind ~= previous or preferred ~= columns or count + size > columns then
                cursor = cursor - 1;count = 0
            end
            for item = index, last do
                local cell = group.cells[item]
                count = count + 1
                cell.x, cell.column, cell.bottomGap = count, nil, nil
                Row(cell, cursor)
            end
            previous, columns, index = first.kind, preferred, last + 1
        end
    end
    for _, cell in ipairs(hidden) do cursor = cursor - 1;Row(cell, cursor) end
end
