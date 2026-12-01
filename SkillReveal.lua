local _, ns = ...

-- Reveal state belongs to one popup, keyed by skill rather than recycled grid slots.
function ns.InstallSkillReveal(render, content, frame, BoxColor)
    local function Enabled()
        return ns.db and (ns.db.clickToRevealAbilities == true or ns.db.mouseoverRevealAbilities == true)
            and ns.NewAbilitiesEnabled() and not ns.db.clickThrough
    end
    local function Restore(icon)
        icon.icon:ClearAllPoints();icon.icon:SetAllPoints(icon)
        icon.icon:SetAlpha(1);icon.border:SetAlpha(1);icon.costText:SetAlpha(1)
    end
    local function Pending()
        if not Enabled() then return false end
        for _, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
            for i = 1, pool.revealCount or 0 do
                local icon = pool[i]
                if icon and icon.skillRevealKey and (not content.skillRevealed or not content.skillRevealed[icon.skillRevealKey]
                    or icon.skillBox and icon.skillBox.animating) then return true end
            end
        end
        return false
    end
    render.SkillRevealPending = Pending
    render.SkillRevealEnabled = Enabled
    function render.StyleSkillBox(icon)
        local box = icon.skillBox
        if not box then return end
        local color = BoxColor()
        box.crate:SetVertexColor(color[1], color[2], color[3])
        box.back:SetColorTexture(color[1], color[2], color[3], 1)
    end
    function render.IsSkillConcealed(icon)
        return Enabled() and icon.skillRevealKey and not (content.skillRevealed and content.skillRevealed[icon.skillRevealKey])
    end
    function render.AbilityTooltipDelayed(icon)
        return Enabled() and icon.skillTooltipReadyAt ~= nil and GetTime() < icon.skillTooltipReadyAt
    end
    local controllerStyle, controllerActive = "none", false
    local selectedIcon, selectedKey, manualSelection, tooltipDirty
    local tooltipIcon, tooltipState
    local function ScrollToSkill(icon)
        local viewport = icon.animationContainer and icon.animationContainer.viewport
        if not viewport then return end
        local slider = viewport.scrollController or viewport.slider
        local offset = viewport.verticalLayout and (icon.layoutRow or 0) * (viewport.cellHeight or 0)
            or math.max(0, (icon.animationX or 0) + icon.animationContainer:GetWidth()/2 - viewport:GetWidth()/2)
        slider:SetValue(math.min(render.AbilityScrollRange(viewport), offset))
    end
    local function NextSkill()
        for _, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
            for i = 1, pool.revealCount or 0 do
                if render.IsSkillConcealed(pool[i]) then return pool[i] end
            end
        end
    end
    local function FindSelected()
        local first
        for _, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
            for i = 1, pool.revealCount or 0 do
                local icon = pool[i]
                first = first or icon
                if selectedKey and icon.controllerSkillKey == selectedKey then return icon end
            end
        end
        return manualSelection and first or nil
    end
    local function IsRevealing()
        for _, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
            for i = 1, pool.revealCount or 0 do
                if pool[i].skillBox and pool[i].skillBox.animating then return true end
            end
        end
        return false
    end
    local function HideControllerTooltip()
        if tooltipIcon then
            render.HideAbilityTooltips(tooltipIcon)
            if tooltipIcon.skillBox then render.HideAbilityTooltips(tooltipIcon.skillBox) end
        end
        tooltipIcon, tooltipState = nil, nil
    end
    local function CanNavigate()
        return controllerActive and frame:IsShown() and not frame.closingInputSuppressed
            and ns.NewAbilitiesEnabled() and not ns.IsControllerOptionsShown()
    end
    function render.RefreshSkillRevealGlyph(style, active)
        controllerStyle = style or controllerStyle
        if active ~= nil then controllerActive = active end
        local target = CanNavigate() and (manualSelection and FindSelected() or Enabled() and NextSkill()) or nil
        local busy = target ~= nil and IsRevealing()
        if busy and target then target = selectedIcon or target end
        local changed = selectedIcon ~= target or target and selectedKey ~= target.controllerSkillKey
        if changed then HideControllerTooltip() end
        selectedIcon, selectedKey = target, target and target.controllerSkillKey or nil
        content.controllerAbilityTarget = target
        if content.skillRevealGlyph then content.skillRevealGlyph:Hide() end
        if content.abilityControllerFocus then content.abilityControllerFocus:Hide() end
        if target and not busy then
            if changed then ScrollToSkill(target) end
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
            focus:SetParent(target);focus:SetFrameLevel(target:GetFrameLevel() + 4)
            focus:ClearAllPoints();focus:SetAllPoints(target);focus:Show()
        end
        if manualSelection and target and not busy and not render.AbilityTooltipDelayed(target) then
            local hidden = render.IsSkillConcealed(target)
            local state = target.controllerSkillKey .. (hidden and ":hidden" or ":revealed")
            if changed or tooltipDirty or tooltipState ~= state then
                HideControllerTooltip()
                if hidden then
                    GameTooltip:SetOwner(target.skillBox, "ANCHOR_TOP")
                    GameTooltip:SetText(ns.L("Unrevealed ability"))
                    ns.ApplyTooltipLocaleFont(GameTooltip);GameTooltip:Show()
                else
                    target:GetScript("OnEnter")(target)
                end
                tooltipIcon, tooltipState = target, state
            end
        else
            HideControllerTooltip()
        end
        tooltipDirty = nil
        local paused = manualSelection == true and target ~= nil
        if render.controllerAbilityFocused ~= paused then
            render.controllerAbilityFocused = paused
            if frame:IsShown() and not frame.closingInputSuppressed then ns.RefreshPreviewSuspension() end
        end
        if not target or busy or controllerStyle == "none" or not render.IsSkillConcealed(target) then return end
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
        glyph:SetParent(target.skillBox)
        glyph:SetFrameLevel(target.skillBox:GetFrameLevel() + 3)
        glyph:ClearAllPoints();glyph:SetPoint("CENTER", target.skillBox, "CENTER")
        local size = math.max(16, math.min(28, target:GetWidth() * .6))
        glyph:SetSize(size, size)
        if glyph.style ~= controllerStyle then
            glyph.style = controllerStyle
            local atlas = ns.ApplyControllerGlyph(glyph.icon, "select", controllerStyle)
            glyph.icon:SetShown(atlas)
            glyph.text:SetText(controllerStyle == "playstation" and "×" or controllerStyle == "nintendo" and "B" or "A")
            glyph.text:SetShown(not atlas)
        end
        glyph:Show()
    end
    function render.MoveControllerAbility(direction)
        if not CanNavigate() or IsRevealing() then return false end
        local items, maxRow, maxColumn = {}, -1, -1
        for group, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
            local rowOffset = group == 2 and not ns.db.horizontalMode and maxRow + 1 or 0
            local columnOffset = group == 2 and ns.db.horizontalMode and maxColumn + 1 or 0
            for i = 1, pool.revealCount or 0 do
                local icon = pool[i]
                local row, column = (icon.layoutRow or 0) + rowOffset, (icon.layoutColumn or 0) + columnOffset
                items[#items + 1] = {icon=icon, row=row, column=column}
                if group == 1 then maxRow, maxColumn = math.max(maxRow, row), math.max(maxColumn, column) end
            end
        end
        local target = items[1]
        if not target then return false end
        local current
        for _, item in ipairs(items) do if item.icon == selectedIcon then current = item;break end end
        local best
        if current then
            target = current
            local horizontal = direction == "left" or direction == "right"
            local sign = (direction == "left" or direction == "up") and -1 or 1
            for _, item in ipairs(items) do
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
    local function Resume()
        tooltipDirty = true
        render.RefreshSkillRevealGlyph()
        if frame:IsShown() and ns.RefreshPreviewSuspension then ns.RefreshPreviewSuspension() end
        if frame:IsShown() and ns.RefreshLevelTimeline then ns.RefreshLevelTimeline() end
    end
    local function Finish(icon, quiet)
        local box = icon.skillBox
        local completed = box.animating and not quiet and Enabled() and frame:IsShown() and not frame.closingInputSuppressed
        box.animating = nil;box:SetScript("OnUpdate", nil)
        box:Hide();box:SetAlpha(1)
        Restore(icon)
        if completed then
            local readyAt, key, generation = GetTime() + .8, icon.skillRevealKey, content.skillRevealGeneration
            icon.skillTooltipReadyAt = readyAt
            C_Timer.After(.8, function()
                if content.skillRevealGeneration ~= generation or icon.skillRevealKey ~= key
                    or icon.skillTooltipReadyAt ~= readyAt or not frame:IsShown() or frame.closingInputSuppressed
                    or not icon:IsShown() then return end
                if manualSelection and selectedIcon == icon then
                    tooltipDirty = true
                    render.RefreshSkillRevealGlyph()
                elseif not controllerActive and icon:IsMouseOver() then
                    icon:GetScript("OnEnter")(icon)
                end
            end)
        end
        if not quiet then Resume() end
    end
    local function Reveal(icon)
        local box = icon.skillBox
        if not render.IsSkillConcealed(icon) or box.animating or frame.closingInputSuppressed
            or not frame:IsShown() then return false end
        content.skillRevealed = content.skillRevealed or {}
        content.skillRevealed[icon.skillRevealKey] = true
        icon.skillTooltipReadyAt = math.huge
        render.HideAbilityTooltips(icon);render.HideAbilityTooltips(box)
        box.animating = true
        render.RefreshSkillRevealGlyph()
        if ns.db.reducedMotion then Finish(icon);return true end
        local age, key = 0, icon.skillRevealKey
        local impressive = icon.isNewAbility == true
        ns.PlayAnimationSound(impressive and "revealNewSkill" or "revealNewRank")
        local charge, duration = impressive and .38 or .12, impressive and 1.1 or .55
        box.duration, box.impressive = duration, impressive
        box.flash:SetVertexColor(impressive and 1 or .55, impressive and .76 or .78, impressive and .28 or 1)
        box:SetScript("OnUpdate", function(_, elapsed)
            if not frame:IsShown() or frame.closingInputSuppressed or key ~= icon.skillRevealKey or not Enabled() or ns.db.reducedMotion then
                Finish(icon);return
            end
            age = age + elapsed * math.max(.25, tonumber(ns.db.animSpeedMultiplier) or 1)
            local open = math.max(0, math.min(1, (age - charge) / .22))
            local burst = math.max(0, math.min(1, (age - charge) / (duration - charge)))
            local size = icon:GetWidth()
            box.crate:ClearAllPoints()
            box.crate:SetPoint("CENTER", box, "CENTER", age < charge and math.sin(age * 75) * (impressive and 3 or 1.5) or 0, 0)
            box.crate:SetSize(size * (1 + (impressive and .12 or .05) * math.min(1, age / charge)), size)
            box.crate:SetAlpha(1 - open)
            box.back:SetAlpha(1 - open)
            box.flash:ClearAllPoints();box.flash:SetPoint("CENTER", box, "CENTER")
            box.flash:SetSize(size * (1 + burst * (impressive and 2.2 or .7)), size * (1 + burst * (impressive and 2.2 or .7)))
            box.flash:SetAlpha(age >= charge and math.sin(math.pi * burst) * (impressive and 1 or .65) or 0)
            for i, ray in ipairs(box.rays) do
                local angle = i * math.pi / 4 + burst * (impressive and 1.2 or .3)
                local distance = size * burst * (impressive and 1.15 or .55)
                ray:ClearAllPoints();ray:SetPoint("CENTER", box, "CENTER", math.cos(angle) * distance, math.sin(angle) * distance)
                ray:SetSize(impressive and 12 or 7, impressive and 12 or 7)
                ray:SetAlpha(age >= charge and (impressive or i % 2 == 0) and (1 - burst) * burst * 4 or 0)
            end
            icon.icon:ClearAllPoints();icon.icon:SetPoint("CENTER", icon, "CENTER")
            local pop = 1 + math.sin(math.pi * open) * (impressive and .25 or .1)
            icon.icon:SetSize(size * pop, icon:GetHeight() * pop)
            icon.icon:SetAlpha(open);icon.border:SetAlpha(open);icon.costText:SetAlpha(open)
            if age >= duration then Finish(icon) end
        end)
        return true
    end
    render.RevealSkill = Reveal
    function render.RevealNextSkill()
        if (controllerActive and not CanNavigate()) or IsRevealing() then return false end
        local icon
        if controllerActive then icon = selectedIcon else icon = NextSkill() end
        if icon and render.IsSkillConcealed(icon) then ScrollToSkill(icon);return Reveal(icon) end
        return false
    end
    local function Box(icon)
        if icon.skillBox then return icon.skillBox end
        local box = CreateFrame("Button", nil, icon)
        box:SetAllPoints(icon);box:SetFrameLevel(icon:GetFrameLevel() + 2)
        box:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        box:EnableMouseWheel(true)
        box:SetScript("OnMouseWheel", function(_, delta) icon:GetScript("OnMouseWheel")(icon, delta) end)
        box.back = box:CreateTexture(nil, "BACKGROUND")
        box.back:SetAllPoints();box.back:SetColorTexture(.07, .04, .1, 1)
        box.crate = box:CreateTexture(nil, "ARTWORK")
        box.crate:SetAllPoints();box.crate:SetTexture("Interface\\Icons\\INV_Misc_TreasureChest01")
        box.crate:SetDesaturated(true)
        box.flash = box:CreateTexture(nil, "OVERLAY")
        box.flash:SetTexture("Interface\\Cooldown\\star4");box.flash:SetBlendMode("ADD");box.flash:SetAlpha(0)
        box.rays = {}
        for i = 1, 8 do
            local ray = box:CreateTexture(nil, "OVERLAY")
            ray:SetTexture("Interface\\Cooldown\\star4");ray:SetBlendMode("ADD");ray:SetVertexColor(1, .8, .35);ray:SetAlpha(0)
            box.rays[i] = ray
        end
        box:SetScript("OnClick", function(_, button)
            if button == "RightButton" then
                if ns.db.rightClickClose then ns.DismissLevelUp() end
            else Reveal(icon) end
        end)
        box:SetScript("OnEnter", function(self)
            if frame.closingInputSuppressed then return end
            if render.AbilityTooltipDelayed(icon) then return end
            if ns.db.mouseoverRevealAbilities then Reveal(icon);return end
            render.HideAbilityTooltips()
            GameTooltip:SetOwner(self, "ANCHOR_TOP");GameTooltip:SetText(ns.L("Click to reveal this ability"))
            ns.ApplyTooltipLocaleFont(GameTooltip);GameTooltip:Show()
        end)
        box:SetScript("OnLeave", render.HideAbilityTooltips)
        box:SetScript("OnHide", function()
            if box.animating then Finish(icon) end
        end)
        icon.skillBox = box
        return box
    end
    function render.AssignSkillReveal(icon, spell)
        local key = tostring(spell.id or spell.spellID or spell.name) .. ":" .. tostring(spell.trainingRank or "")
            .. ":" .. tostring(spell.beastTrainingPetGUID or "")
        icon.controllerSkillKey = key
        if selectedKey == key then tooltipDirty = true end
        if icon.skillRevealKey ~= key then icon.skillTooltipReadyAt = nil end
        if not Enabled() then
            icon.skillRevealKey = nil
            if icon.skillBox then Finish(icon, true) end
            return
        end
        if icon.skillRevealKey ~= key and icon.skillBox then Finish(icon, true) end
        icon.skillRevealKey = key
        if render.IsSkillConcealed(icon) then
            local box = Box(icon)
            render.StyleSkillBox(icon)
            box.back:SetAlpha(1);box.crate:SetAlpha(1);box.crate:ClearAllPoints();box.crate:SetAllPoints(box)
            box.flash:SetAlpha(0);for _, ray in ipairs(box.rays) do ray:SetAlpha(0) end
            box:Show();icon.icon:SetAlpha(0);icon.border:SetAlpha(0);icon.costText:SetAlpha(0)
            icon.newAbilityGlow:Hide();icon.ambientSparkle:Hide()
            if icon.revealShine then icon.revealShine:Hide() end
            for _, ray in ipairs(icon.cornerSparkles) do ray:Hide() end
        elseif not icon.skillBox or not icon.skillBox.animating then
            if icon.skillBox then icon.skillBox:Hide() end
            Restore(icon)
        end
    end
    function render.ResetSkillReveals()
        content.skillRevealGeneration = (content.skillRevealGeneration or 0) + 1
        HideControllerTooltip()
        selectedIcon, selectedKey, manualSelection, tooltipDirty = nil, nil, nil, nil
        content.controllerAbilityTarget, render.controllerAbilityFocused = nil, false
        if content.skillRevealGlyph then content.skillRevealGlyph:Hide() end
        if content.abilityControllerFocus then content.abilityControllerFocus:Hide() end
        content.skillRevealed = nil
        for _, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
            pool.revealCount = 0
            for _, icon in ipairs(pool) do
                icon.skillRevealKey = nil
                icon.controllerSkillKey = nil
                icon.skillTooltipReadyAt = nil
                if icon.skillBox then icon.skillBox.animating = nil;icon.skillBox:SetScript("OnUpdate", nil);icon.skillBox:Hide() end
                Restore(icon)
            end
        end
    end
    function render.IsTimelineSkillConcealed(skill)
        if not Enabled() or not skill or not skill.id then return false end
        for _, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
            for i = 1, pool.revealCount or 0 do
                local icon = pool[i]
                if icon.spellID == skill.id and render.IsSkillConcealed(icon) then return true end
            end
        end
        return false
    end
end
