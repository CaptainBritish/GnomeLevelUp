local _, ns = ...

-- Menus consume the same keyed rules as help. Blockers carry their own reason,
-- so a control cannot acquire a new prerequisite without an explanation.
local rules = {}
ns.OPTION_RULES = rules
ns.OPTION_CONTROL_KEYS = {}

local function Register(key, label, blockers)
    rules[key] = {key = key, label = label, blockers = blockers or {}}
    ns.OPTION_CONTROL_KEYS[label] = key
    return rules[key]
end
local function Block(when, message)
    return {when = when, message = message}
end
local function Requires(key, available)
    return {when = function() return not available() end, option = key, enable = true}
end
local function SuppressedBy(key, when)
    return {when = when, option = key, temporary = true}
end
local function IsClass(class)
    local _, current = UnitClass("player")
    return current == class
end
local abilities = Requires("showNewAbilities", ns.NewAbilitiesEnabled)
local trainer = Block(function() return not ns.SupportsTrainerData() end, "Trainer options are only available in WoW: Forever.")
local classic = SuppressedBy("reducedMotion", function() return ns.db.reducedMotion end)
local horizontal = {when = function() return ns.db.horizontalMode end, option = "horizontalMode"}
local clickThrough = SuppressedBy("clickThrough", function() return ns.db.clickThrough end)
local forced2D = SuppressedBy("druidForms2D", function() return ns.db.druidForms2D ~= false end)
local textured = Block(function() return ns.GetEffectiveBackgroundMode() == "MODERN" end, "Select a textured theme to use this option.")
local druid = Block(function() return not IsClass("DRUID") end, "This option is only available to Druids.")
local hunter = Block(function() return not IsClass("HUNTER") end, "This option is only available to Hunters.")
local warlock = Block(function() return not IsClass("WARLOCK") end, "This option is only available to Warlocks.")
local timeline = Requires("showLevelTimeline", ns.LevelTimelineEnabled)
local soundAPI = Block(function() return not C_Sound or type(C_Sound.PlaySound) ~= "function" end,
    "This client does not support separate sound volume controls.")
local replacement = Block(ns.UsesNativeLevelUpSound, "Choose a replacement level-up sound to use this option.")

for key, setting in pairs(ns.OPTION_SETTINGS) do Register(key, setting.label) end
local function Set(key, blockers) rules[key].blockers = blockers end
Set("abilityCostSize", {trainer, abilities, Requires("showTrainerCosts", function() return ns.db.showTrainerCosts == true end)})
Set("secondaryStatStartPercent", {Requires("showSecondaryStats", function() return ns.db.showSecondaryStats == true end)})
Set("showHunterPetSkills", {hunter, trainer, abilities})
Set("showWarlockPetSkills", {warlock, trainer, abilities})
Set("filterWarlockPetByActivePet", {warlock, trainer, abilities})
Set("showSavedBeastTraining", {hunter, trainer, abilities, Requires("showHunterPetSkills", function() return ns.db.showHunterPetSkills ~= false end)})
Set("showTrainerCosts", {trainer, abilities})
Set("showTrainerCostsInTooltips", {trainer, abilities})
Set("clickToRevealAbilities", {abilities, clickThrough})
Set("mouseoverRevealAbilities", {abilities, clickThrough})
for _, key in ipairs({"clickToRevealAbilities", "mouseoverRevealAbilities"}) do
    rules[key].extraHelp = function() return ns.L("Right-click to reveal all remaining abilities.") end
end
Set("weatherMotes", {Block(function() return not ns.HasWeatherAPI() end, "This client does not provide weather information.")})
Set("compactMode", {horizontal})
Set("gentleEffects", {classic})
Set("useThemeSounds", {Block(function()
    return ns.GetEffectiveBackgroundMode() ~= "CUSTOM" or not ns.IsThemePackKey(ns.db.backgroundTheme)
end, "Select a custom theme pack to use its sounds.")})
Set("classColourPortraitBackground", {Block(function() return ns.db.portraitMode ~= "player3d" end,
    "Select Player 3D portrait to use this option.")})
Set("druidForms2D", {druid})
Set("separateDruidPortraitSettings", {druid, forced2D})
Set("showTimelineNextUnlock", {timeline, abilities})
Set("timelineSteps", {timeline})
Set("timelineOpacity", {timeline})
Set("timelineSkillCount", {timeline, abilities})

Register("abilityFilter", "Ability filter", {abilities})
Register("useHorizontalAbilityScroll", "Use horizontal scrolling", {abilities})
Register("showPetSkills", "Show pet skills", {trainer, abilities})
Register("showWeaponSkills", "Show unlearned weapon skills", {trainer, abilities, horizontal})
Register("autoScanTrainers", "Automatically save trainer data", {Block(function() return not ns.CanCaptureTrainerData() end,
    "Bundled trainer data is already available. Enable debug mode to capture trainer data.")})
Register("playSound", "Play sound on level up", {replacement})
Register("muteNativeDing", "Mute Blizzard level-up sound", {replacement})
Register("backgroundChoice", "Background", {textured})
Register("frameChoice", "Frame", {textured})
Register("backgroundStyle", "Background Fill Mode", {textured})
Register("portraitRingColor", "Portrait ring hue", {Block(function()
    return not ns.db.portraitRingChoice or ns.db.portraitRingChoice == "NONE"
end, "Select a portrait ring to change its hue.")})
Register("portraitBorder", "Portrait border", {Block(function()
    return ns.db.portraitRingChoice and ns.db.portraitRingChoice ~= "NONE"
end, 'Select "No portrait ring" to change the portrait border colour.')})
Register("customSoundFile", "Custom sound file")
Register("customSoundName", "Sound name")
Register("addCustomSound", "Add", {Block(function()
    return not ns.CanSaveCustomSound(ns.customSoundDraft.name, ns.customSoundDraft.value)
end, "Enter a sound name and a valid audio path, SoundKit ID or FileDataID first.")})
Register("deleteCustomSound", "Remove saved sound", {Block(function()
    return not ns.CanDeleteCustomSound()
end, "Select a user-added sound to remove it from the list.")})
Register("customSoundGroup", "Custom sound")
Register("soundVolume", "Sound volume", {replacement, soundAPI, Block(function() return not ns.CanAdjustSoundVolume() end,
    "The selected sound uses game or theme volume and cannot be adjusted here.")})
for _, spec in ipairs(ns.ANIMATION_VOLUME_SETTINGS) do
    local cue = spec.cue
    local rule = Register(spec.key, spec.label, {
        Block(function() return not ns.CanAdjustAnimationSoundVolume(cue) end, function()
            local _, state = ns.GetAnimationSoundVolumeState(cue)
            if state == "files" then return ns.L("The selected sounds are audio files and use the game's volume settings.") end
            if state == "client" then return ns.L(soundAPI.message) end
            if not ns.db.useGLUSounds and not ns.db.useThemeSounds then
                return ns.L('Enable "Use GLU Sounds" or "Use Theme Sounds" to use this option.')
            end
            return ns.L("No sounds are enabled for this group.")
        end)
    })
    rule.extraHelp = function()
        local _, state = ns.GetAnimationSoundVolumeState(cue)
        if state == "mixed" then
            return ns.L("Only some selected sounds support volume adjustment. Audio files keep using game volume.")
        end
    end
end
local defaultProfile = Block(function() return ns.GetActiveProfileName() == "Default" end,
    "Select a profile other than Default to rename or delete it.")
Register("renameProfile", "Rename profile", {defaultProfile})
Register("deleteProfile", "Delete profile", {defaultProfile})
Register("resetCharacterTimes", "Reset this character's times").contextReason = "Select a character with recorded level times first."
Register("portraitMode", "Portrait").override = function()
    if ns.db.portraitMode == "player3d" and ns.GetEffectivePortraitMode() ~= "player3d" then
        return ns.L("Using a 2D portrait while in Druid form. Your 3D portrait selection and adjustments are kept.")
    end
end
for _, spec in ipairs(ns.MODEL_SETTINGS) do
    Register(spec.key, spec.label, {
        SuppressedBy("druidForms2D", function()
            return ns.db.portraitMode == "player3d" and not ns.ModelSettingsAvailable() and ns.db.druidForms2D ~= false
        end),
        Block(function() return not ns.ModelSettingsAvailable() end, "Select Player 3D portrait to use this option.")
    })
end
for key, label in pairs(ns.CLASSIC_FLAIR_SETTINGS) do
    local rule = rules[key] or Register(key, label)
    table.insert(rule.blockers, 1, classic)
end
table.insert(rules.highlightNewAbilities.blockers, abilities)
table.insert(rules.frameEdgeGlow.blockers, textured)

local function FirstBlocker(key)
    local rule = rules[key]
    if rule then
        for _, blocker in ipairs(rule.blockers) do if blocker.when() then return blocker end end
    end
end
for key, rule in pairs(rules) do
    local optionKey = key
    rule.isAvailable = function() return FirstBlocker(optionKey) == nil end
    local setting = ns.OPTION_SETTINGS[key]
    if setting then setting.isAvailable = rule.isAvailable end
end

function ns.GetOptionAvailability(key)
    local rule = rules[key]
    return rule and rule.isAvailable
end
function ns.IsOptionAvailable(key)
    local rule = rules[key]
    return not rule or rule.isAvailable()
end
function ns.GetOptionRuleReason(key)
    local blocker = FirstBlocker(key)
    if not blocker then
        local rule = rules[key]
        return rule and rule.contextReason and ns.L(rule.contextReason)
    end
    if blocker.option then
        local label = rules[blocker.option].label
        return ns.L(blocker.enable and 'Enable "%s" to use this option.' or 'Disable "%s" to use this option.', ns.L(label))
    end
    return type(blocker.message) == "function" and blocker.message() or ns.L(blocker.message)
end
function ns.GetOptionRuleOverride(key)
    local rule = rules[key]
    if not rule then return end
    if rule.override then return rule.override() end
    local blocker = FirstBlocker(key)
    if not blocker or not blocker.temporary then return end
    local setting = ns.OPTION_SETTINGS[key]
    local saved
    if setting then saved = setting.get() else saved = ns.db[key] end
    if saved == true then
        return ns.L('Temporarily disabled by "%s". Your saved setting returns when it is turned off.', ns.L(rules[blocker.option].label)), true
    end
end
