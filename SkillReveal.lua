local _, ns = ...

---@class GLURevealRay: Texture
---@field directionX number
---@field directionY number

-- Reveal state belongs to one popup, keyed by skill rather than recycled grid slots.
function ns.InstallSkillReveal(render, content, frame, BoxColor)
    local revealingAll = false
    local activeReveals, revealDriver = {}, nil
    local updatingReveals, resumePending = false, false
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
        for group = 1, 2 do
            local pool = group == 1 and content.abilityIconPool or content.petAbilityIconPool
            for i = 1, pool and pool.revealCount or 0 do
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
    local function NextSkill()
        for group = 1, 2 do
            local pool = group == 1 and content.abilityIconPool or content.petAbilityIconPool
            for i = 1, pool and pool.revealCount or 0 do
                if render.IsSkillConcealed(pool[i]) then return pool[i] end
            end
        end
    end
    local function IsRevealing()
        for group = 1, 2 do
            local pool = group == 1 and content.abilityIconPool or content.petAbilityIconPool
            for i = 1, pool and pool.revealCount or 0 do
                if pool[i].skillBox and pool[i].skillBox.animating then return true end
            end
        end
        return false
    end
    render.NextConcealedSkill = NextSkill
    render.SkillRevealAnimating = IsRevealing
    local function Resume(icon)
        if revealingAll then return end
        render.SkillRevealFinished(icon, updatingReveals)
        if updatingReveals then resumePending = true;return end
        if frame:IsShown() and ns.RefreshPreviewSuspension then ns.RefreshPreviewSuspension() end
        if frame:IsShown() and ns.RefreshLevelTimeline then ns.RefreshLevelTimeline() end
    end
    local function Finish(icon, quiet)
        local box = icon.skillBox
        local completed = box.animating and not quiet and Enabled() and frame:IsShown() and not frame.closingInputSuppressed
        activeReveals[icon] = nil
        if revealDriver and not next(activeReveals) then
            revealDriver:SetScript("OnUpdate", nil);revealDriver:Hide()
        end
        box.animating = nil
        box:Hide();box:SetAlpha(1)
        Restore(icon)
        if completed then
            icon.skillTooltipReadyAt = GetTime() + .8
        end
        if not quiet then Resume(icon) end
    end
    local function UpdateReveal(icon, state, elapsed, enabled, intensity)
        local box = icon.skillBox
        local age, key = state.age, state.key
        local impressive, charge, duration = state.impressive, state.charge, state.duration
        if not frame:IsShown() or frame.closingInputSuppressed or key ~= icon.skillRevealKey or not enabled or ns.db.reducedMotion then
            Finish(icon);return
        end
        age = age + elapsed
        state.age = age
        local open = math.max(0, math.min(1, (age - charge) / .22))
        local burst = math.max(0, math.min(1, (age - charge) / (duration - charge)))
        local size = icon:GetWidth()
        if age < charge then
            box.crate:SetPoint("CENTER", box, "CENTER", math.sin(age * 75) * (impressive and 3 or 1.5), 0)
        elseif state.shaking then
            state.shaking = false;box.crate:SetPoint("CENTER", box, "CENTER")
        end
        box.crate:SetSize(size * (1 + (impressive and .12 or .05) * math.min(1, age / charge)), size)
        box.crate:SetAlpha(1 - open)
        box.back:SetAlpha(1 - open)
        box.flash:SetSize(size * (1 + burst * (impressive and 2.2 or .7)), size * (1 + burst * (impressive and 2.2 or .7)))
        box.flash:SetAlpha(age >= charge and math.sin(math.pi * burst) * (impressive and 1 or .65) * intensity or 0)
        local rotation = burst * (impressive and 1.2 or .3)
        local cosine, sine = math.cos(rotation), math.sin(rotation)
        local distance = size * burst * (impressive and 1.15 or .55)
        for i, ray in ipairs(box.rays) do
            ray:SetPoint("CENTER", box, "CENTER", (ray.directionX * cosine - ray.directionY * sine) * distance,
                (ray.directionY * cosine + ray.directionX * sine) * distance)
            ray:SetAlpha(age >= charge and (impressive or i % 2 == 0) and (1 - burst) * burst * 4 * intensity or 0)
        end
        local pop = 1 + math.sin(math.pi * open) * (impressive and .25 or .1)
        icon.icon:SetSize(size * pop, icon:GetHeight() * pop)
        icon.icon:SetAlpha(open);icon.border:SetAlpha(open);icon.costText:SetAlpha(open)
        if age >= duration then Finish(icon) end
    end
    local function UpdateReveals(_, elapsed)
        local enabled, intensity = Enabled(), ns.GetEffectIntensity()
        elapsed = elapsed * math.max(.25, tonumber(ns.db.animSpeedMultiplier) or 1)
        updatingReveals = true
        for icon, state in pairs(activeReveals) do UpdateReveal(icon, state, elapsed, enabled, intensity) end
        updatingReveals = false
        if resumePending then resumePending = false;Resume() end
    end
    local function Reveal(icon, batchTarget)
        local box = icon.skillBox
        if not Enabled() or not (revealingAll and batchTarget or render.IsSkillConcealed(icon))
            or not box or box.animating or frame.closingInputSuppressed
            or not frame:IsShown() then return false end
        content.skillRevealed = content.skillRevealed or {}
        content.skillRevealed[icon.skillRevealKey] = true
        icon.skillTooltipReadyAt = math.huge
        render.HideAbilityTooltips(icon);render.HideAbilityTooltips(box)
        box.animating = true
        if not revealingAll then render.RefreshSkillRevealGlyph() end
        if ns.db.reducedMotion or revealingAll and (not icon:IsShown() or icon.effectVisible == false) then
            Finish(icon);return true
        end
        local key = icon.skillRevealKey
        local impressive = icon.isNewAbility == true
        if not revealingAll then ns.PlayAnimationSound(impressive and "revealNewSkill" or "revealNewRank") end
        local charge, duration = impressive and .38 or .12, impressive and 1.1 or .55
        box.crate:ClearAllPoints();box.crate:SetPoint("CENTER", box, "CENTER")
        box.flash:ClearAllPoints();box.flash:SetPoint("CENTER", box, "CENTER")
        icon.icon:ClearAllPoints();icon.icon:SetPoint("CENTER", icon, "CENTER")
        for _, ray in ipairs(box.rays) do ray:SetSize(impressive and 12 or 7, impressive and 12 or 7) end
        box.flash:SetVertexColor(impressive and 1 or .55, impressive and .76 or .78, impressive and .28 or 1)
        activeReveals[icon] = {age = 0, key = key, impressive = impressive,
            charge = charge, duration = duration, shaking = true}
        if not revealDriver then
            revealDriver = CreateFrame("Frame", nil, content)
            content.skillRevealDriver = revealDriver
        end
        revealDriver:SetScript("OnUpdate", UpdateReveals)
        revealDriver:Show()
        return true
    end
    render.RevealSkill = Reveal
    function render.RevealAllSkills()
        if not Enabled() or not frame:IsShown() or frame.closingInputSuppressed then return false end
        local targets, impressive = {}, false
        -- Capture before changing shared skill keys, including duplicates in pet lists.
        for group = 1, 2 do
            local pool = group == 1 and content.abilityIconPool or content.petAbilityIconPool
            for i = 1, pool and pool.revealCount or 0 do
                local icon = pool[i]
                if render.IsSkillConcealed(icon) then
                    targets[#targets + 1] = icon
                    impressive = impressive or icon.isNewAbility == true
                end
            end
        end
        if #targets == 0 then return false end
        revealingAll = true
        for _, icon in ipairs(targets) do Reveal(icon, true) end
        revealingAll = false
        if not ns.db.reducedMotion then ns.PlayAnimationSound(impressive and "revealNewSkill" or "revealNewRank") end
        Resume()
        return true
    end
    function render.ShowHiddenSkillTooltip(owner, style)
        render.HideAbilityTooltips()
        GameTooltip:SetOwner(owner, "ANCHOR_TOP")
        GameTooltip:SetText(ns.L(style and "Unrevealed ability" or "Click to reveal this ability"))
        if style then
            local single = style == "playstation" and "×" or style == "nintendo" and "B" or "A"
            local all = style == "playstation" and "□" or style == "nintendo" and "Y" or "X"
            GameTooltip:AddLine(ns.L("%s: Reveal this ability", single), 1, 1, 1, true)
            GameTooltip:AddLine(ns.L("%s: Reveal all abilities", all), 1, 1, 1, true)
        else GameTooltip:AddLine(ns.L("Right-click to reveal all remaining abilities."), 1, 1, 1, true) end
        ns.ApplyTooltipLocaleFont(GameTooltip);GameTooltip:Show()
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
            ---@cast ray GLURevealRay
            ray.directionX, ray.directionY = math.cos(i * math.pi / 4), math.sin(i * math.pi / 4)
            ray:SetTexture("Interface\\Cooldown\\star4");ray:SetBlendMode("ADD");ray:SetVertexColor(1, .8, .35);ray:SetAlpha(0)
            box.rays[i] = ray
        end
        box:SetScript("OnClick", function(_, button)
            if button == "RightButton" then render.RevealAllSkills()
            else Reveal(icon) end
        end)
        box:SetScript("OnEnter", function(self)
            if frame.closingInputSuppressed then return end
            if render.AbilityTooltipDelayed(icon) then render.WaitForAbilityTooltip(icon);return end
            if ns.db.mouseoverRevealAbilities then Reveal(icon);return end
            render.ShowHiddenSkillTooltip(self)
        end)
        box:SetScript("OnLeave", function(self)
            render.CancelAbilityTooltip(icon)
            render.HideAbilityTooltips(self)
        end)
        box:SetScript("OnHide", function()
            if box.animating then Finish(icon) end
        end)
        icon.skillBox = box
        return box
    end
    function render.AssignSkillReveal(icon, spell)
        local key = tostring(spell.id or spell.spellID or spell.name) .. ":" .. tostring(spell.trainingRank or "")
            .. ":" .. tostring(spell.beastTrainingPetGUID or "")
        render.InvalidateAbilityNavigation()
        if icon.controllerSkillKey ~= key then render.CancelAbilityTooltip(icon) end
        icon.controllerSkillKey = key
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
        resumePending = false
        content.skillRevealGeneration = (content.skillRevealGeneration or 0) + 1
        render.ResetAbilityNavigation()
        content.skillRevealed = nil
        for _, pool in ipairs({content.abilityIconPool or {}, content.petAbilityIconPool or {}}) do
            pool.revealCount = 0
            for _, icon in ipairs(pool) do
                icon.skillRevealKey = nil
                icon.controllerSkillKey = nil
                icon.skillTooltipReadyAt = nil
                if icon.skillBox then Finish(icon, true) end
                Restore(icon)
            end
        end
    end
    function render.IsTimelineSkillConcealed(skill)
        if not Enabled() or not skill or not skill.id then return false end
        for group = 1, 2 do
            local pool = group == 1 and content.abilityIconPool or content.petAbilityIconPool
            for i = 1, pool and pool.revealCount or 0 do
                local icon = pool[i]
                if icon.spellID == skill.id and render.IsSkillConcealed(icon) then return true end
            end
        end
        return false
    end
    ns.InstallAbilityNavigation(render, content, frame)
end
