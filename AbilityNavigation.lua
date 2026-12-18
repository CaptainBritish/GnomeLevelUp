local _, ns = ...

-- Selection and tooltip ownership survive grid reflows, but never a new popup.
function ns.InstallAbilityNavigation(render, content, frame)
    local controllerStyle, controllerActive = "none", false
    local selectedIcon, selectedKey, manualSelection, tooltipDirty
    local tooltipIcon, tooltipKey, tooltipHidden
    local tooltipTimer, waitingIcon, tooltipRequest = nil, nil, 0
    local items, byKey, byIcon, navigationDirty = {}, {}, {}, true

    function render.InvalidateAbilityNavigation()
        navigationDirty, tooltipDirty = true, true
    end
    local function NavigationItems()
        if not navigationDirty then return items end
        navigationDirty = false
        for key in pairs(byKey) do byKey[key] = nil end
        for icon in pairs(byIcon) do byIcon[icon] = nil end
        local count, maxRow, maxColumn = 0, -1, -1
        for group = 1, 2 do
            local pool = group == 1 and content.abilityIconPool or content.petAbilityIconPool
            local rowOffset = group == 2 and not ns.db.horizontalMode and maxRow + 1 or 0
            local columnOffset = group == 2 and ns.db.horizontalMode and maxColumn + 1 or 0
            for i = 1, pool and pool.revealCount or 0 do
                local icon = pool[i]
                count = count + 1
                local item = items[count] or {}
                item.icon = icon
                item.row, item.column = (icon.layoutRow or 0) + rowOffset, (icon.layoutColumn or 0) + columnOffset
                items[count], byIcon[icon] = item, item
                if icon.controllerSkillKey then byKey[icon.controllerSkillKey] = byKey[icon.controllerSkillKey] or icon end
                if group == 1 then maxRow, maxColumn = math.max(maxRow, item.row), math.max(maxColumn, item.column) end
            end
        end
        for i = #items, count + 1, -1 do items[i] = nil end
        return items
    end
    local function CanNavigate()
        return controllerActive and frame:IsShown() and not frame.closingInputSuppressed
            and ns.NewAbilitiesEnabled() and not ns.IsControllerOptionsShown()
    end
    local function ScrollToSkill(icon)
        local viewport = icon.animationContainer and icon.animationContainer.viewport
        if not viewport then return end
        local slider = viewport.scrollController or viewport.slider
        local offset = viewport.verticalLayout and (icon.layoutRow or 0) * (viewport.cellHeight or 0)
            or math.max(0, (icon.animationX or 0) + icon.animationContainer:GetWidth()/2 - viewport:GetWidth()/2)
        slider:SetValue(math.min(render.AbilityScrollRange(viewport), offset))
    end
    local function HideControllerTooltip()
        if tooltipIcon then
            render.HideAbilityTooltips(tooltipIcon)
            if tooltipIcon.skillBox then render.HideAbilityTooltips(tooltipIcon.skillBox) end
        end
        tooltipIcon, tooltipKey, tooltipHidden = nil, nil, nil
    end
    function render.CancelAbilityTooltip(icon)
        if icon and waitingIcon ~= icon then return end
        tooltipRequest = tooltipRequest + 1
        if tooltipTimer then tooltipTimer:Cancel() end
        tooltipTimer, waitingIcon = nil, nil
    end
    function render.WaitForAbilityTooltip(icon)
        if waitingIcon == icon then return end
        render.CancelAbilityTooltip()
        local readyAt = icon.skillTooltipReadyAt
        if not readyAt or readyAt == math.huge or readyAt <= GetTime() then return end
        local key, generation = icon.controllerSkillKey, content.skillRevealGeneration
        local request = tooltipRequest
        waitingIcon = icon
        tooltipTimer = C_Timer.NewTimer(readyAt - GetTime(), function()
            if tooltipRequest ~= request or waitingIcon ~= icon then return end
            tooltipTimer, waitingIcon = nil, nil
            if content.skillRevealGeneration ~= generation or icon.controllerSkillKey ~= key
                or icon.skillTooltipReadyAt ~= readyAt or not frame:IsShown() or frame.closingInputSuppressed
                or not icon:IsShown() then return end
            if manualSelection and selectedIcon == icon and CanNavigate() then
                tooltipDirty = true
                render.RefreshSkillRevealGlyph()
            elseif not controllerActive and icon:IsMouseOver() then
                icon:GetScript("OnEnter")(icon)
            end
        end)
    end
    local function SetShown(region, shown)
        if region and (region:IsShown() == true) ~= shown then region:SetShown(shown) end
    end
    local function Focus(target)
        local focus = content.abilityControllerFocus
        if not focus then
            focus = CreateFrame("Frame", nil, target)
            focus:EnableMouse(false)
            local edges = {
                {"TOPLEFT", "TOPRIGHT", -2, 2, 2, 2}, {"BOTTOMLEFT", "BOTTOMRIGHT", -2, -2, 2, -2},
                {"TOPLEFT", "BOTTOMLEFT", -2, 2, -2, -2}, {"TOPRIGHT", "BOTTOMRIGHT", 2, 2, 2, -2},
            }
            for index, edge in ipairs(edges) do
                local line = focus:CreateTexture(nil, "OVERLAY")
                line:SetColorTexture(1, 1, 1, .95)
                line:SetPoint(edge[1], focus, edge[1], edge[3], edge[4])
                line:SetPoint(edge[2], focus, edge[2], edge[5], edge[6])
                if index <= 2 then line:SetHeight(2) else line:SetWidth(2) end
            end
            content.abilityControllerFocus = focus
        end
        local level = target:GetFrameLevel() + 4
        if focus.target ~= target or focus.level ~= level then
            focus.target, focus.level = target, level
            focus:SetParent(target);focus:SetFrameLevel(level)
            focus:ClearAllPoints();focus:SetAllPoints(target)
        end
        SetShown(focus, true)
    end
    local function RevealGlyph(target)
        local glyph = content.skillRevealGlyph
        if not glyph then
            glyph = CreateFrame("Frame", nil, target.skillBox)
            glyph:EnableMouse(false)
            glyph.icon = glyph:CreateTexture(nil, "ARTWORK")
            glyph.icon:SetAllPoints()
            glyph.text = glyph:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
            glyph.text:SetPoint("CENTER")
            content.skillRevealGlyph = glyph
        end
        local level = target.skillBox:GetFrameLevel() + 3
        if glyph.target ~= target or glyph.level ~= level then
            glyph.target, glyph.level = target, level
            glyph:SetParent(target.skillBox);glyph:SetFrameLevel(level)
            glyph:ClearAllPoints();glyph:SetPoint("CENTER", target.skillBox, "CENTER")
        end
        local size = math.max(16, math.min(28, target:GetWidth() * .6))
        if glyph.size ~= size then glyph.size = size;glyph:SetSize(size, size) end
        if glyph.style ~= controllerStyle then
            glyph.style = controllerStyle
            local atlas = ns.ApplyControllerGlyph(glyph.icon, "select", controllerStyle)
            glyph.icon:SetShown(atlas)
            glyph.text:SetText(controllerStyle == "playstation" and "×" or controllerStyle == "nintendo" and "B" or "A")
            glyph.text:SetShown(not atlas)
        end
        SetShown(glyph, true)
    end
    function render.RefreshSkillRevealGlyph(style, active)
        if style and style ~= controllerStyle then tooltipDirty = true end
        controllerStyle = style or controllerStyle
        if active ~= nil then controllerActive = active end
        local target
        if CanNavigate() then
            local list = NavigationItems()
            if manualSelection then target = byKey[selectedKey] or list[1] and list[1].icon
            elseif render.SkillRevealEnabled() then
                for _, item in ipairs(list) do
                    if render.IsSkillConcealed(item.icon) then target = item.icon;break end
                end
            end
        end
        local busy = target ~= nil and render.SkillRevealAnimating()
        if busy then target = selectedIcon or target end
        local changed = selectedIcon ~= target or target and selectedKey ~= target.controllerSkillKey
        if changed then HideControllerTooltip();render.CancelAbilityTooltip() end
        selectedIcon, selectedKey = target, target and target.controllerSkillKey or nil
        if target and not busy then
            if changed then ScrollToSkill(target) end
            Focus(target)
        else SetShown(content.abilityControllerFocus, false) end
        if manualSelection and target and not busy then
            if render.AbilityTooltipDelayed(target) then
                HideControllerTooltip();render.WaitForAbilityTooltip(target)
            else
                local hidden = render.IsSkillConcealed(target) and true or false
                if changed or tooltipDirty or tooltipIcon ~= target or tooltipKey ~= target.controllerSkillKey
                    or tooltipHidden ~= hidden then
                    HideControllerTooltip()
                    if hidden then
                        render.ShowHiddenSkillTooltip(target.skillBox, controllerStyle)
                    else target:GetScript("OnEnter")(target) end
                    tooltipIcon, tooltipKey, tooltipHidden = target, target.controllerSkillKey, hidden
                end
            end
        else HideControllerTooltip() end
        if not frame:IsShown() or frame.closingInputSuppressed or controllerActive and not target then
            render.CancelAbilityTooltip()
        end
        tooltipDirty = nil
        local paused = manualSelection == true and target ~= nil
        if render.controllerAbilityFocused ~= paused then
            render.controllerAbilityFocused = paused
            if frame:IsShown() and not frame.closingInputSuppressed then ns.RefreshPreviewSuspension() end
        end
        if target and not busy and controllerStyle ~= "none" and render.IsSkillConcealed(target) then RevealGlyph(target)
        else SetShown(content.skillRevealGlyph, false) end
    end
    function render.MoveControllerAbility(direction)
        if not CanNavigate() or render.SkillRevealAnimating() then return false end
        local list = NavigationItems()
        local target = list[1]
        if not target then return false end
        local current = byIcon[selectedIcon]
        local best
        if current then
            target = current
            local horizontal = direction == "left" or direction == "right"
            local sign = (direction == "left" or direction == "up") and -1 or 1
            for _, item in ipairs(list) do
                local along = horizontal and item.column - current.column or item.row - current.row
                local across = horizontal and item.row - current.row or item.column - current.column
                local score = math.abs(along) * 1000 + math.abs(across)
                if along * sign > 0 and (not best or score < best) then target, best = item, score end
            end
        end
        selectedKey, manualSelection, tooltipDirty = target.icon.controllerSkillKey, true, true
        render.RefreshSkillRevealGlyph()
        ScrollToSkill(target.icon)
        return true
    end
    function render.RevealNextSkill()
        if (controllerActive and not CanNavigate()) or render.SkillRevealAnimating() then return false end
        local icon
        if controllerActive then icon = selectedIcon else icon = render.NextConcealedSkill() end
        if icon and render.IsSkillConcealed(icon) then ScrollToSkill(icon);return render.RevealSkill(icon) end
        return false
    end
    function render.RevealAllControllerSkills()
        if not CanNavigate() then return false end
        return render.RevealAllSkills()
    end
    function render.SkillRevealFinished(icon, deferGlyph)
        tooltipDirty = true
        if not deferGlyph then render.RefreshSkillRevealGlyph() end
        if icon and not controllerActive and icon:IsMouseOver() then render.WaitForAbilityTooltip(icon) end
    end
    function render.ResetAbilityNavigation()
        render.CancelAbilityTooltip();HideControllerTooltip()
        selectedIcon, selectedKey, manualSelection, tooltipDirty = nil, nil, nil, nil
        render.controllerAbilityFocused = false
        SetShown(content.skillRevealGlyph, false);SetShown(content.abilityControllerFocus, false)
        for i = #items, 1, -1 do items[i] = nil end
        for key in pairs(byKey) do byKey[key] = nil end
        for icon in pairs(byIcon) do byIcon[icon] = nil end
        navigationDirty = true
    end
end
