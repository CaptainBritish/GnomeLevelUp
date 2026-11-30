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
    local controllerStyle, selectedIcon = "none", nil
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
    function render.RefreshSkillRevealGlyph(style)
        controllerStyle = style or controllerStyle
        local target = controllerStyle ~= "none" and frame:IsShown() and not frame.closingInputSuppressed
            and Enabled() and NextSkill() or nil
        -- Finish the current reveal before scrolling its animation out of view.
        if target then
            for _, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
                for i = 1, pool.revealCount or 0 do
                    if pool[i].skillBox and pool[i].skillBox.animating then target = nil;break end
                end
                if not target then break end
            end
        end
        if not target then
            selectedIcon = nil
            if content.skillRevealGlyph then content.skillRevealGlyph:Hide() end
            return
        end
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
        if selectedIcon ~= target then
            glyph:SetParent(target.skillBox)
            glyph:SetFrameLevel(target.skillBox:GetFrameLevel() + 1)
            glyph:ClearAllPoints();glyph:SetPoint("CENTER", target.skillBox, "CENTER")
            ScrollToSkill(target)
        end
        selectedIcon = target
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
    local function Resume()
        render.RefreshSkillRevealGlyph()
        if frame:IsShown() and ns.RefreshPreviewSuspension then ns.RefreshPreviewSuspension() end
        if frame:IsShown() and ns.RefreshLevelTimeline then ns.RefreshLevelTimeline() end
    end
    local function Finish(icon, quiet)
        local box = icon.skillBox
        box.animating = nil;box:SetScript("OnUpdate", nil)
        box:Hide();box:SetAlpha(1)
        Restore(icon)
        if not quiet then Resume() end
    end
    local function Reveal(icon)
        local box = icon.skillBox
        if not render.IsSkillConcealed(icon) or box.animating or frame.closingInputSuppressed
            or not frame:IsShown() then return false end
        content.skillRevealed = content.skillRevealed or {}
        content.skillRevealed[icon.skillRevealKey] = true
        render.HideAbilityTooltips()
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
        local icon
        if controllerStyle ~= "none" then icon = selectedIcon else icon = NextSkill() end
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
        if not Enabled() then
            icon.skillRevealKey = nil
            if icon.skillBox then Finish(icon, true) end
            return
        end
        local key = tostring(spell.id or spell.spellID or spell.name) .. ":" .. tostring(spell.trainingRank or "")
            .. ":" .. tostring(spell.beastTrainingPetGUID or "")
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
        selectedIcon = nil
        if content.skillRevealGlyph then content.skillRevealGlyph:Hide() end
        content.skillRevealed = nil
        for _, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
            pool.revealCount = 0
            for _, icon in ipairs(pool) do
                icon.skillRevealKey = nil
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
