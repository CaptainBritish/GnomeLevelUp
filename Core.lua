local ADDON_NAME, ns = ...

ns.PORTRAIT_MEMORY_WARNING = "3D Portraits may consume more memory."

ns.DEFAULT_FONT_PATH = "Fonts\\FRIZQT__.TTF"
-- A finite, exactly represented placeholder that remains plain digits on the wire.
ns.MAX_FULL_RUN_SECONDS = 999999999999

local DATABASE_SCHEMA_VERSION = 6

local defaults = {
    language = "auto",
    schemaVersion = DATABASE_SCHEMA_VERSION,
    enabled = true,
    playSound = true,
    useGLUSounds = true,
    useThemeSounds = true,
    muteNativeDing = true,
    duration = 7,       -- seconds the cinematic stays up before auto-hiding
    scale = 1.0,
    horizontalScale = 0.9,
    frameStrata = "HIGH",
    printInstructions = true,
    introShown = false,
    waitForCombatEnd = true, -- delay showing the screen until combat ends
    soundChoice = "LEVELUP",  -- key into ns.SOUND_CHOICES
    useThemeLevelUpSound = false,
    levelUpSoundCustomized = false,
    soundChannel = "Master",  -- "Master" | "SFX" | "Music" | "Ambience" | "Dialog"
    soundVolume = 1.0,         -- per-addon volume override where the client API supports it
    effectSoundVolume = .3,
    revealSoundVolume = .4,
    customSoundFile = nil,    -- file path, FileDataID or "kit:<SoundKitID>"; saved as text
    customSoundChoice = nil,
    forceFlavor = "auto", -- "auto" | "retail" | "forever"
    autoScanTrainers = true,
    monitorTrainerChanges = true,
    scanProfessionTrainers = false,
    showWeaponSkills = false,
    showTrainerCosts = false,
    showTrainerCostsInTooltips = false,
    showOnlyCurrentLevelSkills = false,
    showOnlyNewSkills = false,
    showNewAbilities = true,
    showLatestTrainingRanks = true,
    shortenRetailStatTotals = false,
    relevantRetailStatsOnly = true,
    showWarlockPetSkills = true,
    showHunterPetSkills = true,
    showSavedBeastTraining = false,
    filterWarlockPetByActivePet = true,
    showAllWarlockGrimoires = false,
    useHorizontalAbilityScroll = false,
    compactMode = false,
    horizontalMode = true,
    showLevelTime = true,
    guildTimeSync = true,
    showSecondaryStats = false,
    secondaryStatStartPercent = 50,
    statTextScale = 1,
    headingTextScale = 1,
    timeTextScale = 1,
    themeFontSizes = ns.DefaultThemeFontSizes(),
    themeFontSizeOffsets = ns.DefaultThemeFontSizes(),
    themeFontSizeOffset = 0,
    themeFontDefinition = "",
    themeFontPreferences = {},
    ignoreMouseoverDelay = false,
    ignoreMouseoverDelayUserSet = false,
    clickThrough = false,
    hideBlizzardLevelUp = true,
    showTextShadow = true,
    useClassColors = true,
    rightClickClose = true,
    lockFramePosition = false,
    abilityCostSize = 11,
    horizontalAbilityCostSize = 13,
    sectionPadding = 8,
    compactHorizontalPadding = 2,
    bgOpacity = 0.80,           -- background darkness at its peak (0-1)
    themeHuePreferences = { background = {}, frame = {}, ring = {} },
    backgroundHueOpacity = 1,   -- fill-only opacity multiplier from Background Hue
    backgroundColor = { 0.00, 0.00, 0.00 },
    frameColor = { 1.00, 1.00, 1.00 },
    portraitRingColor = { 1.00, 1.00, 1.00 },
    animSpeedMultiplier = 1.0,  -- higher = faster animations
    reducedMotion = false,       -- Classic Mode: suppress decorative flair, retain structural transitions
    gentleEffects = false,
    backgroundAnimations = true,
    milestoneAnimations = true,
    milestoneInterval = 10,
    maxLevelCelebration = true,
    screenshotMilestones = false,
    screenshotEveryLevel = false,
    screenshotPersonalBests = false,
    screenshotGuildRecords = false,
    portraitRingGlint = true,

    portraitAnimation = true,
    portraitRingSettle = true,
    dividerReveal = true,
    clickToRevealAbilities = false,
    mouseoverRevealAbilities = false,
    highlightNewAbilities = true,
    emphasizeStatGains = true,
    portraitSparks = true,
    backgroundEmbers = true,
    weatherMotes = false,
    showLevelTimeline = false,
    showTimelineNextUnlock = false,
    timelineSteps = 2,
    timelineSkillCount = 4,
    timelineOpacity = 85,
    timelineColour = { .88, .76, .52 },
    timelineClassColour = true,
    frameEdgeGlow = true,
    particlePortraitCount = 5,
    particlePortraitSize = 200,
    particlePortraitOpacity = 65,
    particleStarburstCount = 5,
    particleStarburstSize = 100,
    particleStarburstOpacity = 65,
    particleEmberCount = 20,
    particleEmberSize = 150,
    particleEmberOpacity = 40,
    particleSparkleCount = 2,
    particleSparkleSize = 200,
    particleSparkleOpacity = 90,
    starburstOpacity = 50,
    portraitPulseOpacity = 50,
    frameEdgeGlowOpacity = 33,
    fireworkSize = 60,
    fireworkOpacity = 70,
    frameInset = 0,

    statSlideDirection = "alternate", -- "alternate" | "left" | "right"
    abbreviateStatNames = false,
    equalStatWidths = true, -- space whole stat groups to match the longest row
    customFontPath = nil,       -- nil = default (Friz Quadrata)
    framePosition = { point = "CENTER", relativePoint = "CENTER", x = 0, y = 90 },
    horizontalFramePosition = { point = "TOP", relativePoint = "TOP", x = 0, y = -80 },
    minimapButtonShown = true,
    minimapTrainingCount = true,
    suspendPreview = true,
    minimapAngle = 225,
    portraitMode = "player",
    druidForms2D = true,
    playerPortraitPosition = { x = 0, y = 0 }, -- offset from the current portrait top anchor
    playerPortraitScale = 1.0,                 -- theme-controlled multiplier for the player portrait
    portraitRingEnabled = false,
    portraitRingTexture = nil,
    classColourPortraitBackground = false,
    portraitRingChoice = "NONE",
    portraitRingScale = 1.10,
    portraitModelRotation = 0,
    portraitModelX = -0.1,
    portraitModelY = -0.05,
    portraitModelZ = 0.03,
    portraitModelScale = 100,
    portraitModelMaskSize = 98,
    portraitMaskDefaultsVersion = 1,
    portraitModelViewportSize = 105,
    horizontalPortraitRingScale = 1.15,
    horizontalPortraitRingOffset = { x = 0, y = 1 },
    portraitRingOffset = { x = 0, y = 0 },
    controllerGlyphStyle = "none", -- "none" | "xbox" | "playstation" | "nintendo"
    controllerMenuFrameStrata = "HIGH",
    debugEnabled = false,
    completeTrainerReporting = false,
    collapsedSections = {},

    backgroundMode = "MODERN", -- "MODERN" or "CUSTOM"
    backgroundTheme = nil,
    backgroundChoice = "NONE",
    frameChoice = "BLACK_METAL",
    backgroundStyle = "stretch", -- "fill", "tile", or "stretch"
    backgroundFillMode = "scale", -- legacy center-texture setting
    backgroundTextureColors = {
        topLeft = { 1, 1, 1 },
        top = { 1, 1, 1 },
        topRight = { 1, 1, 1 },
        left = { 1, 1, 1 },
        center = { 1, 1, 1 },
        right = { 1, 1, 1 },
        bottomLeft = { 1, 1, 1 },
        bottom = { 1, 1, 1 },
        bottomRight = { 1, 1, 1 },
    },
    backgroundTextureTransforms = {
        topLeft = { rotation = 0, flipX = false, flipY = false },
        top = { rotation = 0, flipX = false, flipY = false },
        topRight = { rotation = 0, flipX = false, flipY = false },
        left = { rotation = 0, flipX = false, flipY = false },
        center = { rotation = 0, flipX = false, flipY = false },
        right = { rotation = 0, flipX = false, flipY = false },
        bottomLeft = { rotation = 0, flipX = false, flipY = false },
        bottom = { rotation = 0, flipX = false, flipY = false },
        bottomRight = { rotation = 0, flipX = false, flipY = false },
    },
    backgroundThemeTextureVersion = 0,

    colors = {
        title           = { 1.00, 0.82, 0.00 },
        level           = { 1.00, 0.82, 0.00 },
        statsHeader     = { 1.00, 0.82, 0.00 },
        statLabel       = { 1.00, 1.00, 1.00 },
        statNew         = { 0.18, 0.80, 0.44 },
        abilitiesHeader = { 1.00, 0.82, 0.00 },
        abilityName     = { 0.25, 0.88, 1.00 }, -- doubles as the icon border colour
        portraitBorder  = { 1.00, 0.82, 0.20 },
        animatedElements = { 1.00, 0.82, 0.20 },
        divider         = { 106 / 255, 106 / 255, 106 / 255 },
    },
}
ns.defaults = defaults

-- Debug file IDs override these cue defaults; sound kits support per-effect volume.
ns.ANIMATION_SOUND_SETTINGS = {
    { cue="portraitImpact", label="Portrait impact sound" },
    { cue="starburst", label="Starburst sound", soundKits={43936} },
    { cue="statGlint", label="Stat glint sound", key="animationSound_statImpact" },
    { cue="idleMotes", label="Idle motes sound" },
    { cue="fireworks", label="Fireworks sound", key="animationSound_maxFireworks" },
    { cue="fadeIn", label="Fade-in sound", soundKits={38326} },
    { cue="fadeOut", label="Fade-out sound", key="animationSound_closing", soundKits={39517} },
    { cue="revealNewSkill", label="Reveal new skill sound", soundKits={44321,44322,72548} },
    { cue="revealNewRank", label="Reveal new rank sound", soundKits={167127} },
}
local animationSoundKeys, animationSoundDefaults = {}, {}
for _, spec in ipairs(ns.ANIMATION_SOUND_SETTINGS) do
    spec.key = spec.key or "animationSound_" .. spec.cue
    animationSoundKeys[spec.cue] = spec.key
    defaults[spec.key] = 0
    if spec.soundKits then animationSoundDefaults[spec.cue] = spec end
end

ns.TEXT_SIZE_SETTINGS = {
    {key = "statTextScale", label = "Stat text size"},
    {key = "headingTextScale", label = "Heading text size"},
    {key = "timeTextScale", label = "Time to Level text size"},
}
function ns.GetTextScale(key)
    local value = tonumber(ns.db and ns.db[key]) or 1
    if value ~= value or value == math.huge or value == -math.huge then value = 1 end
    return math.max(.5, math.min(2, value))
end

function ns.GetThemeFontSize(role, baseSize)
    local sizes = ns.db and ns.db.themeFontSizes
    local offsets = ns.db and ns.db.themeFontSizeOffsets
    local elementOffset = 0
    while role do
        local size = type(sizes) == "table" and tonumber(sizes[role])
        if size and size == size and size >= 6 and size <= 72 then return math.max(6, size + elementOffset) end
        local delta = type(offsets) == "table" and tonumber(offsets[role]) or 0
        if delta and delta == delta then elementOffset = elementOffset + math.max(-8, math.min(16, delta)) end
        role = ns.THEME_FONT_PARENTS[role]
    end
    local offset = tonumber(ns.db and ns.db.themeFontSizeOffset) or 0
    if offset ~= offset then offset = 0 end
    return math.max(6, baseSize + math.max(-8, math.min(16, offset)) + elementOffset)
end
function ns.SetTextScale(key, value)
    ns.EnsureDatabase()
    for _, spec in ipairs(ns.TEXT_SIZE_SETTINGS) do
        if key == spec.key then
            ns.db[key] = tonumber(value) or 1
            ns.db[key] = ns.GetTextScale(key)
            if ns.RefreshTextSizes then ns.RefreshTextSizes() end
            return
        end
    end
end

function ns.GetSecondaryStatStartPercent()
    local value = tonumber(ns.db and ns.db.secondaryStatStartPercent) or 50
    if value ~= value then value = 50 end
    return math.max(25, math.min(75, value))
end

-- Use the same interval for live events, screenshots and milestone previews.
local MILESTONE_INTERVAL_CHOICES = {
    { value = 5, label = "Every 5 levels" },
    { value = 10, label = "Every 10 levels" },
    { value = 20, label = "Every 20 levels" },
}
local function IsMilestonePreset(value)
    return value == 5 or value == 10 or value == 20
end

local function IsDebugMilestoneInterval(value)
    return type(value) == "number" and value >= 1 and value <= 1000 and value % 1 == 0
end

function ns.GetMilestoneInterval()
    local override = ns.db and ns.db.debugMilestoneInterval
    if ns.IsDebugEnabled() and IsDebugMilestoneInterval(override) then return override end
    local value = ns.db and ns.db.milestoneInterval
    return IsMilestonePreset(value) and value or defaults.milestoneInterval
end

function ns.GetMilestoneIntervalChoices()
    local interval = ns.GetMilestoneInterval()
    if IsMilestonePreset(interval) then return MILESTONE_INTERVAL_CHOICES end

    local choices = {}
    for index, choice in ipairs(MILESTONE_INTERVAL_CHOICES) do choices[index] = choice end
    choices[#choices + 1] = { value = interval, label = tostring(interval), literal = true }
    return choices
end

function ns.SetMilestoneInterval(value)
    ns.EnsureDatabase()
    if not IsMilestonePreset(value) then return false end
    ns.db.milestoneInterval = value
    ns.db.debugMilestoneInterval = nil
    return true
end
function ns.IsMilestoneLevel(level, previousLevel)
    local interval = ns.GetMilestoneInterval()
    if type(level) ~= "number" or level < 1 or level % 1 ~= 0 then return false end
    if level % interval == 0 then return true end
    return type(previousLevel) == "number" and previousLevel >= 1 and previousLevel < level
        and math.floor(level / interval) > math.floor(previousLevel / interval)
end

function ns.NormalizeScreenshotSettings(settings)
    if settings.milestoneInterval == 1 then
        if settings.screenshotMilestones == true then settings.screenshotEveryLevel = true end
        settings.milestoneInterval = defaults.milestoneInterval
    end
    if settings.screenshotEveryLevel == true then settings.screenshotMilestones = false end
end

-- Rendering and menus share these rules; callers retain their layout and pools.
function ns.SupportsTrainerData()
    return ns.GetCurrentFlavor() ~= "retail"
end
function ns.NewAbilitiesEnabled()
    return not ns.db or ns.db.showNewAbilities ~= false
end
function ns.TrainerAbilitiesEnabled()
    return ns.SupportsTrainerData() and ns.NewAbilitiesEnabled()
end
function ns.AbilitySectionVisible(abilities)
    return ns.NewAbilitiesEnabled() and (ns.SupportsTrainerData() or type(abilities) == "table" and #abilities > 0)
end
local function AbilityCostSizeKey()
    return ns.db and ns.db.horizontalMode and "horizontalAbilityCostSize" or "abilityCostSize"
end

function ns.GetAbilityCostSize()
    local key = AbilityCostSizeKey()
    local size = tonumber(ns.db and ns.db[key])
    if not size or size ~= size then size = defaults[key] end
    return math.floor(math.max(8, math.min(20, size)))
end

function ns.GetPopupAbilityCostSize(role)
    return ns.GetThemeFontSize(role or "abilityCosts", ns.GetAbilityCostSize())
end

function ns.TrainerCostsEnabled()
    return ns.TrainerAbilitiesEnabled() and ns.db ~= nil and ns.db.showTrainerCosts == true
end
function ns.WeaponTrainingAvailable()
    return ns.TrainerAbilitiesEnabled() and ns.db ~= nil and not ns.db.horizontalMode
end
function ns.TrainerCostsInTooltips()
    return ns.TrainerAbilitiesEnabled() and ns.db ~= nil and ns.db.showTrainerCostsInTooltips == true
end

ns.ABILITY_FILTERS = {
    { key = "showOnlyCurrentLevelSkills", label = "Only skills unlocked at this level", choiceLabel = "This level only" },
    { key = "showOnlyNewSkills", label = "Hide rank upgrades", trainerOnly = true },
    { key = "showLatestTrainingRanks", label = "Only show the latest spell rank", choiceLabel = "Latest rank only", trainerOnly = true },
}

local function ClearOtherAbilityFilters(settings, selectedKey)
    for _, filter in ipairs(ns.ABILITY_FILTERS) do
        if filter.key ~= selectedKey then settings[filter.key] = false end
    end
end

function ns.NormalizeAbilityFilters(settings)
    for _, filter in ipairs(ns.ABILITY_FILTERS) do
        if settings[filter.key] == true then
            ClearOtherAbilityFilters(settings, filter.key)
            return
        end
    end
end

function ns.DecorativeAnimationsEnabled()
    return not ns.db or not ns.db.reducedMotion and ns.db.backgroundAnimations ~= false
end

function ns.HasWeatherAPI()
    return C_Weather ~= nil and type(C_Weather.GetCurrentWeather) == "function"
end

function ns.NormalizeBackgroundMotes(settings)
    if settings.weatherMotes == true then settings.backgroundEmbers = false end
end

-- Shared controls keep mouse, controller and setup changes on the same path.
ns.OPTION_SETTINGS = {
    abilityCostSize = { label = "Ability Cost Size", minimum = 8, maximum = 20, step = 1,
        description = "Adjust the size of ability prices for the current layout.",
        get = ns.GetAbilityCostSize,
        set = function(value)
            ns.db[AbilityCostSizeKey()] = value
            ns.RefreshPopupLayout()
        end,
        format = function(value) return string.format(ns.L("%d pt"), value) end },
    duration = { label = "Display duration", minimum = 1, maximum = 60, step = 1,
        get = function() return tonumber(ns.db.duration) or 7 end,
        set = function(value) ns.db.duration = value end,
        format = function(value) return string.format("%ds", value) end },
    secondaryStatStartPercent = { label = "Switch to secondary stats at", minimum = 25, maximum = 75, step = 5,
        get = function() return ns.GetSecondaryStatStartPercent() end,
        set = function(value) ns.db.secondaryStatStartPercent = math.max(25, math.min(75, tonumber(value) or 50)) end,
        format = function(value) return string.format("%.0f%%", value) end },
    popupScale = { label = "Popup scale", minimum = .5, maximum = 2, step = .1,
        get = function() return ns.GetPopupScale() end,
        set = function(value) ns.SetPopupScale(value); ns.RefreshPopupLayout() end,
        format = function(value) return string.format("%.1fx", value) end },
}
for _, setting in ipairs(ns.TEXT_SIZE_SETTINGS) do
    local key = setting.key
    ns.OPTION_SETTINGS[key] = { label = setting.label, minimum = .5, maximum = 2, step = .1,
        get = function() return ns.GetTextScale(key) end,
        set = function(value) ns.SetTextScale(key, value) end,
        format = function(value) return string.format("%.0f%%", value * 100) end }
end

ns.OPTION_EXCLUSIVE_GROUPS = {
    {"clickToRevealAbilities", "mouseoverRevealAbilities"},
    {"screenshotMilestones", "screenshotEveryLevel"},
    {"backgroundEmbers", "weatherMotes"},
}
local exclusiveSettings = {}
for _, group in ipairs(ns.OPTION_EXCLUSIVE_GROUPS) do
    for _, key in ipairs(group) do exclusiveSettings[key] = group end
end

local function SharedToggle(key, label, changed, description)
    ns.OPTION_SETTINGS[key] = { label = label, description = description, exclusiveWith = exclusiveSettings[key],
        get = function()
            if key == "compactMode" and ns.db.horizontalMode then return true end
            return ns.db[key] == true
        end,
        set = function(value)
            ns.db[key] = value == true
            if ns.db[key] and exclusiveSettings[key] then
                for _, other in ipairs(exclusiveSettings[key]) do if other ~= key then ns.db[other] = false end end
            end
            if changed then changed(ns.db[key]) end
        end }
end
local function RefreshAbilityOptions()
    ns.RefreshPopupContent()
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end
function ns.GetAbilityFilterChoices()
    local choices = {{ value = "NONE", label = "No filter" }}
    for _, filter in ipairs(ns.ABILITY_FILTERS) do
        if not filter.trainerOnly or ns.SupportsTrainerData() then
            choices[#choices + 1] = { value = filter.key, label = filter.choiceLabel or filter.label }
        end
    end
    return choices
end

function ns.GetAbilityFilter()
    for _, filter in ipairs(ns.ABILITY_FILTERS) do
        if ns.db[filter.key] and (not filter.trainerOnly or ns.SupportsTrainerData()) then return filter.key end
    end
    return "NONE"
end

function ns.SetAbilityFilter(value)
    if not ns.NewAbilitiesEnabled() then return false end
    for _, choice in ipairs(ns.GetAbilityFilterChoices()) do
        if choice.value == value then
            for _, filter in ipairs(ns.ABILITY_FILTERS) do ns.db[filter.key] = filter.key == value end
            RefreshAbilityOptions()
            return true
        end
    end
    return false
end

function ns.PetTrainingOptionsAvailable(class)
    local _, playerClass = UnitClass("player")
    return playerClass == class and ns.TrainerAbilitiesEnabled()
end
for _, option in ipairs({
    { "showHunterPetSkills", "Show Hunter pet abilities" },
    { "showWarlockPetSkills", "Show Warlock pet abilities" },
    { "filterWarlockPetByActivePet", "Filter grimoires by active pet" },
}) do
    local key, label = option[1], option[2]
    SharedToggle(key, label, RefreshAbilityOptions)
end
SharedToggle("showNewAbilities", "Show new abilities", RefreshAbilityOptions)
SharedToggle("clickToRevealAbilities", "Click to reveal abilities", function()
    RefreshAbilityOptions()
    if ns.RefreshPreviewSuspension then ns.RefreshPreviewSuspension() end
end, "Hide abilities in boxes until clicked, with a bigger reveal for new skills. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled.")
SharedToggle("mouseoverRevealAbilities", "Mouseover to reveal abilities", function()
    RefreshAbilityOptions()
    if ns.RefreshPreviewSuspension then ns.RefreshPreviewSuspension() end
end, "Hide abilities in boxes and play their reveal when the mouse moves over them. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled.")
SharedToggle("showSavedBeastTraining", "Show saved Beast Training skills", RefreshAbilityOptions,
    "Experimental feature; may cause issues. Show unlearned skills from your current pet's saved Beast Training list. Open Beast Training to refresh it; saved availability may be out of date and newly available skills may be missing.")
SharedToggle("showTrainerCosts", "Show learning costs", RefreshAbilityOptions)
SharedToggle("showTrainerCostsInTooltips", "Show prices in tooltips", RefreshAbilityOptions,
    "Show full learning costs when hovering over abilities.")
SharedToggle("screenshotMilestones", "Screenshot milestones", function()
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end)
SharedToggle("screenshotEveryLevel", "Screenshot every level", function()
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end)
SharedToggle("screenshotPersonalBests", "Screenshot personal bests", nil,
    "Capture a screenshot when you beat a personal level time or full-run record. Previews and replays are excluded.")
SharedToggle("screenshotGuildRecords", "Screenshot guild records", nil,
    "Capture a screenshot when you set a guild level time or full-run record. Previews and replays are excluded.")
local function RefreshBackgroundMotes()
    ns.RefreshVisualEffects()
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end
SharedToggle("backgroundEmbers", "Background motes", RefreshBackgroundMotes)
SharedToggle("weatherMotes", "Weather motes", RefreshBackgroundMotes)
SharedToggle("horizontalMode", "Horizontal layout", function(value)
    ns.SetHorizontalMode(value); ns.RefreshPopupLayout()
end, "Arrange portrait, stats and abilities side by side.")
SharedToggle("compactMode", "Compact Layout", function() ns.RefreshPopupLayout() end,
    "Use a smaller vertical popup with less empty space.")
SharedToggle("reducedMotion", "Classic Mode", function() ns.RefreshVisualEffects() end,
    "No decorative animations, similar to earlier GLU releases.")
SharedToggle("gentleEffects", "Gentler effects", function() ns.RefreshVisualEffects() end,
    "Soften bright flashes and reduce sparkles while keeping movement and ability reveals. Your individual effect settings are preserved.")
function ns.GetEffectIntensity()
    return ns.db and ns.db.gentleEffects == true and .35 or 1
end
SharedToggle("showLevelTime", "Show time played this level", function(value)
    if value then ns.RequestLevelPlayedTime() end
    ns.RefreshLevelPaceDisplay()
end, "Show the level timer and celebrate new best times.")
SharedToggle("guildTimeSync", "Share level times with guild", function()
    if ns.RefreshGuildTimeSync then ns.RefreshGuildTimeSync() end
    if ns.RefreshLevelHistoryOptions then ns.RefreshLevelHistoryOptions() end
end, "Share completed level times with guild members using GLU and show guild records in Level History.")
SharedToggle("ignoreMouseoverDelay", "Ignore mouseover delay", function(value)
    ns.db.ignoreMouseoverDelayUserSet = true
    if value and ns.levelUpFrame and ns.levelUpFrame:IsShown() then ns.RescheduleFadeOut(0.15) end
end)
SharedToggle("clickThrough", "Allow click-through", function(value) ns.ApplyClickThrough(value);ns.RefreshPopupContent() end)
SharedToggle("rightClickClose", "Right-click to close", nil, "Close the popup by right-clicking it.")
SharedToggle("minimapTrainingCount", "Show untrained skill count", function()
    ns.RefreshMinimapTrainingCount()
end, "Show remaining class training on the minimap button. Counts above nine display as 9+.")
SharedToggle("lockFramePosition", "Lock Location", function(value) ns.ApplyFrameLock(value) end)
SharedToggle("equalStatWidths", "Equal-width stat text", function()
    ns.RefreshStatTextLayout(); ns.RefreshPopupLayout()
end)
SharedToggle("abbreviateStatNames", "Abbreviate stat names", function()
    ns.RefreshStatTextLayout(); ns.RefreshPopupLayout()
end)
SharedToggle("shortenRetailStatTotals", "Shorten stat totals", function() ns.RefreshRetailStatOptions() end,
    "Abbreviate large stat totals without changing gain counters.")
SharedToggle("relevantRetailStatsOnly", "Relevant stats only", function() ns.RefreshRetailStatOptions() end,
    "Show only stats relevant to your current class and specialization.")

SharedToggle("showSecondaryStats", "Show secondary stats", function()
    if ns.RefreshBaseline then ns.RefreshBaseline() end
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end, "Replace primary stats with secondary stats during the popup.")
SharedToggle("useThemeSounds", "Use Theme Sounds", function(value)
    if not value then ns.StopAnimationSounds() end
    if ns.levelUpFrame and ns.levelUpFrame:IsShown() then ns.RefreshVisualEffects() end
    if ns.RefreshSoundOptions then ns.RefreshSoundOptions() end
end, "Play the theme's animation sounds without changing your level-up sound.")
SharedToggle("useGLUSounds", "Use GLU Sounds", function(value)
    if not value then ns.StopAnimationSounds() end
    if ns.levelUpFrame and ns.levelUpFrame:IsShown() then ns.RefreshVisualEffects() end
    if ns.RefreshSoundOptions then ns.RefreshSoundOptions() end
end, "Play GLU's animation sounds without changing your level-up sound.")
SharedToggle("classColourPortraitBackground", "Class-coloured portrait background", function()
    ns.RefreshPortraitRing()
end, "Fill the background behind the 3D player portrait with your class colour.")
SharedToggle("druidForms2D", "Force 2D portraits in Druid forms", function()
    ns.RefreshClassIcon()
    ns.RefreshPopupLayout()
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end, "Use a 2D portrait while transformed and restore the selected portrait when leaving form.")

local function RefreshTimeline()
    if ns.RefreshLevelTimeline then ns.RefreshLevelTimeline() end
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end
function ns.SeparateDruidPortraitSettings()
    return not GnomeLevelUpCharacterDB or GnomeLevelUpCharacterDB.separateDruidPortraitSettings ~= false
end
ns.OPTION_SETTINGS.separateDruidPortraitSettings = {
    label = "Separate settings for each Druid form",
    description = "Save separate 3D portrait adjustments for each Druid form on this character. Disable forced 2D portraits to use this option.",
    get = ns.SeparateDruidPortraitSettings,
    set = function(value)
        GnomeLevelUpCharacterDB = GnomeLevelUpCharacterDB or {}
        GnomeLevelUpCharacterDB.separateDruidPortraitSettings = value == true
        ns.RefreshClassIcon()
        ns.RefreshPopupLayout()
        if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
    end,
}

SharedToggle("showLevelTimeline", "Show level timeline", function()
    if ns.db.horizontalMode then ns.RefreshPopupLayout() end
    RefreshTimeline()
end, "Show progress between levels and upcoming abilities below the popup.")
function ns.LevelTimelineEnabled()
    return ns.db.showLevelTimeline == true
end
SharedToggle("showTimelineNextUnlock", "Look ahead for timeline abilities", RefreshTimeline,
    "If the last timeline level has no abilities, show the next level with unlocks beneath it.")

function ns.GetTimelineColour()
    return (ns.db.timelineClassColour ~= false and ns.GetClassColor("level")) or ns.db.timelineColour or defaults.timelineColour
end

function ns.SetTimelineColour(colour)
    local classColour = ns.GetClassColor("level") or defaults.timelineColour
    ns.db.timelineClassColour = colour[1] == classColour[1] and colour[2] == classColour[2] and colour[3] == classColour[3]
    ns.db.timelineColour = colour
    if ns.RefreshLevelTimelineColour then ns.RefreshLevelTimelineColour() end
end
for _, option in ipairs({
    { key = "timelineSteps", label = "Timeline Steps", min = 2, max = 4, step = 1, format = "%d",
        description = "Choose how many levels are visible on the timeline." },
    { key = "timelineSkillCount", label = "Timeline skills per level", min = 0, max = 4, step = 1, format = "%d",
        description = "Set how many ability icons to show at each timeline marker." },
    { key = "timelineOpacity", label = "Timeline opacity", min = 0, max = 100, step = 5, format = "%d%%",
        description = "Adjust the opacity of the timeline below the popup." },
}) do
    local key = option.key
    ns.OPTION_SETTINGS[key] = {
        label = option.label, description = option.description,
        minimum = option.min, maximum = option.max, step = option.step,
        get = function() return math.floor(math.max(option.min, math.min(option.max, tonumber(ns.db[key]) or defaults[key]))) end,
        set = function(value)
            ns.db[key] = math.max(option.min, math.min(option.max, value))
            if key == "timelineOpacity" then
                if ns.RefreshLevelTimelineOpacity then ns.RefreshLevelTimelineOpacity() end
            else
                RefreshTimeline()
            end
        end,
        format = function(value) return string.format(option.format, value) end,
    }
end

ns.OPTION_SETTINGS_BY_LABEL = {}
for key, setting in pairs(ns.OPTION_SETTINGS) do
    setting.key = key
    ns.OPTION_SETTINGS_BY_LABEL[setting.label] = setting
end
function ns.AdjustNumericOption(key, direction)
    local setting = ns.OPTION_SETTINGS[key]
    if setting.isAvailable and not setting.isAvailable() then return end
    local value = setting.get() + direction * setting.step
    setting.set(math.max(setting.minimum, math.min(setting.maximum, value)))
end

ns.EXTRA_EFFECTS = {
    { key = "portraitRingGlint", label = "Portrait ring glint" },
}

function ns.GetSectionPadding()
    local key = ns.db and ns.db.horizontalMode and "compactHorizontalPadding" or "sectionPadding"
    return math.max(0, math.min(30, tonumber(ns.db and ns.db[key]) or defaults[key]))
end

function ns.SetSectionPadding(value)
    local key = ns.db.horizontalMode and "compactHorizontalPadding" or "sectionPadding"
    ns.db[key] = math.max(0, math.min(30, tonumber(value) or defaults[key]))
end

-- These settings travel with a custom background theme. Keeping the list in
-- one place prevents a theme from silently omitting an Appearance option.
ns.APPEARANCE_SETTING_KEYS = {
    "showLevelTimeline", "showTimelineNextUnlock", "timelineSteps", "timelineSkillCount", "timelineOpacity", "timelineColour", "timelineClassColour",
    "portraitRingGlint",
    "portraitSparks", "backgroundEmbers", "weatherMotes", "frameEdgeGlow",
    "portraitAnimation", "highlightNewAbilities", "emphasizeStatGains",
    "portraitRingSettle", "dividerReveal",
    "playerPortraitPosition", "playerPortraitScale", "portraitRingEnabled", "portraitRingTexture", "portraitRingChoice", "portraitRingScale", "portraitRingOffset", "bgOpacity", "backgroundHueOpacity", "backgroundColor", "frameColor", "portraitRingColor", "backgroundStyle", "backgroundFillMode",
    "backgroundTextureColors", "backgroundTextureTransforms", "customFontPath", "statTextScale", "headingTextScale", "timeTextScale",
    "themeFontSizes", "themeFontSizeOffsets", "themeFontSizeOffset",
    "abilityCostSize", "horizontalAbilityCostSize",
    "frameStrata", "framePosition", "lockFramePosition", "sectionPadding", "compactHorizontalPadding",
    "scale",
}

-- Keep the reset paths on the same copy-and-restore implementation. The
-- appearance subset is also reused by custom theme application.
ns.RESETTABLE_SETTING_KEYS = {
    "guildTimeSync", "minimapTrainingCount", "clickToRevealAbilities", "mouseoverRevealAbilities",
    "themeFontSizes", "themeFontSizeOffsets", "themeFontSizeOffset", "themeFontPreferences",
    "showLevelTimeline", "showTimelineNextUnlock", "timelineSteps", "timelineSkillCount", "timelineOpacity", "timelineColour", "timelineClassColour",
    "abilityCostSize", "horizontalAbilityCostSize",
    "themeHuePreferences",
    "maxLevelCelebration", "showSecondaryStats", "secondaryStatStartPercent",
    "shortenRetailStatTotals", "relevantRetailStatsOnly",
    "portraitRingGlint",
    "portraitModelRotation", "portraitModelX", "portraitModelY", "portraitModelZ", "portraitModelScale", "portraitModelMaskSize", "portraitModelViewportSize", "portraitMaskDefaultsVersion", "druidForms2D",
    "starburstOpacity", "portraitPulseOpacity", "frameEdgeGlowOpacity", "fireworkSize", "fireworkOpacity", "frameInset",
    "particlePortraitCount", "particlePortraitSize", "particlePortraitOpacity", "particleStarburstCount", "particleStarburstSize", "particleStarburstOpacity", "particleEmberCount", "particleEmberSize", "particleEmberOpacity", "particleSparkleCount", "particleSparkleSize", "particleSparkleOpacity",
    "milestoneAnimations", "milestoneInterval", "screenshotMilestones", "screenshotEveryLevel", "screenshotPersonalBests", "screenshotGuildRecords", "gentleEffects",
    "backgroundAnimations", "portraitSparks", "backgroundEmbers", "weatherMotes", "frameEdgeGlow",
    "portraitAnimation", "highlightNewAbilities", "emphasizeStatGains",
    "portraitRingSettle", "dividerReveal",
    "playSound", "useThemeSounds", "useGLUSounds", "muteNativeDing", "soundChoice", "useThemeLevelUpSound", "levelUpSoundCustomized",
    "soundChannel", "soundVolume", "effectSoundVolume", "revealSoundVolume", "customSoundFile", "customSoundChoice",
    "enabled", "duration", "scale", "horizontalScale", "autoScanTrainers", "monitorTrainerChanges", "scanProfessionTrainers", "showWeaponSkills", "showTrainerCosts", "showTrainerCostsInTooltips", "showOnlyCurrentLevelSkills", "showOnlyNewSkills", "showWarlockPetSkills", "showHunterPetSkills", "filterWarlockPetByActivePet", "showAllWarlockGrimoires", "useHorizontalAbilityScroll", "compactMode", "horizontalMode", "showLevelTime", "ignoreMouseoverDelay", "ignoreMouseoverDelayUserSet", "clickThrough", "hideBlizzardLevelUp",
    "bgOpacity", "backgroundHueOpacity", "backgroundColor", "frameColor", "portraitRingColor", "animSpeedMultiplier", "reducedMotion", "statSlideDirection", "equalStatWidths", "abbreviateStatNames", "customFontPath", "statTextScale", "headingTextScale", "timeTextScale",
    "showNewAbilities", "showSavedBeastTraining", "showLatestTrainingRanks", "waitForCombatEnd", "forceFlavor", "frameStrata", "printInstructions",
    "framePosition", "horizontalFramePosition", "lockFramePosition", "sectionPadding", "compactHorizontalPadding", "rightClickClose", "showTextShadow", "useClassColors", "minimapButtonShown", "minimapAngle", "suspendPreview", "portraitMode", "playerPortraitPosition", "playerPortraitScale", "debugEnabled",
    "collapsedSections", "backgroundMode", "backgroundTheme", "backgroundChoice", "frameChoice", "backgroundStyle", "backgroundFillMode", "backgroundTextureColors", "backgroundTextureTransforms",
    "portraitRingEnabled", "portraitRingTexture", "portraitRingChoice", "portraitRingScale", "portraitRingOffset", "horizontalPortraitRingScale", "horizontalPortraitRingOffset", "classColourPortraitBackground", "controllerGlyphStyle", "controllerMenuFrameStrata",
}

for _, spec in ipairs(ns.ANIMATION_SOUND_SETTINGS) do
    ns.RESETTABLE_SETTING_KEYS[#ns.RESETTABLE_SETTING_KEYS + 1] = spec.key
end

local function ResetSettingKeys(keys)
    if ns.EnsureDatabase then ns.EnsureDatabase() end
    for _, key in ipairs(keys or {}) do
        ns.db[key] = ns.CopyValue(defaults[key])
    end
end
ns.ResetSettingKeys = ResetSettingKeys

ns.CLASS_COLORS = {
    DEATHKNIGHT = { 196 / 255, 30 / 255, 58 / 255 },
    DEMONHUNTER = { 163 / 255, 48 / 255, 201 / 255 },
    DRUID       = { 255 / 255, 124 / 255, 10 / 255 },
    EVOKER      = { 51 / 255, 147 / 255, 127 / 255 },
    HUNTER      = { 170 / 255, 211 / 255, 114 / 255 },
    MAGE        = { 63 / 255, 199 / 255, 235 / 255 },
    MONK        = { 0, 255 / 255, 152 / 255 },
    PALADIN     = { 244 / 255, 140 / 255, 186 / 255 },
    PRIEST      = { 1, 1, 1 },
    ROGUE       = { 255 / 255, 244 / 255, 104 / 255 },
    SHAMAN      = { 99 / 255, 129 / 255, 255 / 255 },
    WARLOCK     = { 135 / 255, 136 / 255, 238 / 255 },
    WARRIOR     = { 198 / 255, 155 / 255, 109 / 255 },
}

local function PrintStartupInstructions()
    if not ns.db or ns.db.printInstructions == false or ns.db.introShown then return end
    if ns.GetCurrentFlavor() == "retail" then
        print(ns.L("Welcome to GnomeLevelUp!"))
        ns.db.introShown = true
        return
    end
    print(ns.L("Welcome to GnomeLevelUp! As of 1.4.0 you no longer need to scan trainers manually, the list is pre-populated! Please report any issues you encounter to me on GitHub or Curseforge!"))
    ns.db.introShown = true
end
ns.PrintStartupInstructions = PrintStartupInstructions

-- Copy nested settings so a reset cannot share tables with the defaults.
local function CopySetting(value)
    if type(value) ~= "table" then return value end
    local out = {}
    for key, nestedValue in pairs(value) do out[key] = CopySetting(nestedValue) end
    return out
end
ns.CopyValue = CopySetting

-- Fill in settings added after an older version was saved.
local EnsureDatabase

local function MergeMissingSettings(db, defaultsTable)
    for key, defaultValue in pairs(defaultsTable) do
        if type(defaultValue) == "table" then
            if type(db[key]) ~= "table" then db[key] = {} end
            MergeMissingSettings(db[key], defaultValue)
        elseif db[key] == nil then
            db[key] = defaultValue
        end
    end
end

local function ApplyAppearanceNow()
    if ns.ApplyBackgroundOpacity then ns.ApplyBackgroundOpacity(ns.db.bgOpacity)
    elseif ns.ApplyBackgroundAppearance then ns.ApplyBackgroundAppearance() end
    if ns.ApplyFont then ns.ApplyFont(ns.db.customFontPath) end
    if ns.ApplyFrameStrata then ns.ApplyFrameStrata(ns.db.frameStrata) end
    if ns.ApplyFrameLock then ns.ApplyFrameLock(ns.db.lockFramePosition) end
    if ns.ApplyFrameScale then ns.ApplyFrameScale(ns.db.scale) end
    if ns.PositionFrame and ns.levelUpFrame then ns.PositionFrame(ns.levelUpFrame) end
    if ns.RefreshPortraitGeometry then ns.RefreshPortraitGeometry() end
    if ns.RefreshPortraitRing then ns.RefreshPortraitRing() end
    if ns.RefreshPopupLayout then ns.RefreshPopupLayout() end
    ns.ApplyAddonState(false)
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end

-- Combine appearance changes from one click into a single render pass.
local appearanceRefreshQueued = false
local function RefreshAppearanceAfterThemeChange(selectionChanged)
    -- Only a player changing the theme should clear the override. On login
    -- a saved pack may still be registering when GLU first reads its settings.
    if selectionChanged and ns.db.useThemeLevelUpSound then
        local choice = ns.GetLevelUpSoundChoice()
        if choice ~= "THEME" then
            ns.db.useThemeLevelUpSound = false
            ns.db.soundChoice = choice
        end
    end
    if appearanceRefreshQueued then return end
    appearanceRefreshQueued = true
    local function apply()
        appearanceRefreshQueued = false
        ApplyAppearanceNow()
    end
    if C_Timer and type(C_Timer.After) == "function" then
        C_Timer.After(0.05, apply)
    else
        apply()
    end
end
ns.FlushAppearanceRefresh = function()
    if appearanceRefreshQueued then
        appearanceRefreshQueued = false
        ApplyAppearanceNow()
    end
end
-- Refresh themes and individual appearance settings through the same path.
ns.ApplyCurrentAppearance = RefreshAppearanceAfterThemeChange

-- Theme authors can change typography between releases. Refresh those authored
-- values without resetting the player's font, colours, placement or text scales.
function ns.RefreshThemeTypography()
    local theme = ns.db and ns.FindBackgroundTheme and ns.FindBackgroundTheme(ns.db.backgroundTheme)
    local appearance = theme and theme.appearance
    if not appearance then return end
    local roles, parts = {}, { tostring(ns.db.backgroundTheme), tostring(appearance.themeFontSizeOffset or 0) }
    for role in pairs(ns.THEME_FONT_ROLES) do roles[#roles + 1] = role end
    table.sort(roles)
    for _, role in ipairs(roles) do
        parts[#parts + 1] = role .. ":" .. tostring(appearance.themeFontSizes and appearance.themeFontSizes[role] or 0)
            .. ":" .. tostring(appearance.themeFontSizeOffsets and appearance.themeFontSizeOffsets[role] or 0)
    end
    local signature = table.concat(parts, "|")
    if ns.db.themeFontDefinition == signature then return end
    ns.db.themeFontSizes = CopySetting(appearance.themeFontSizes or defaults.themeFontSizes)
    ns.db.themeFontSizeOffsets = CopySetting(appearance.themeFontSizeOffsets or defaults.themeFontSizeOffsets)
    ns.db.themeFontSizeOffset = appearance.themeFontSizeOffset or 0
    ns.db.themeFontDefinition = signature
end

function ns.FindBackgroundTheme(value)
    for _, theme in ipairs(ns.CUSTOM_BACKGROUND_THEMES or {}) do
        if type(theme) == "table" and theme.value == value then return theme end
    end
end

local function SelectedCompositeTheme()
    local background = ns.db and ns.db.backgroundChoice
    local frame = ns.db and ns.db.frameChoice
    if background and background ~= "NONE" and ns.GetCompositeTheme then
        return ns.GetCompositeTheme(frame or background, background)
    end
end
ns.GetSelectedCompositeTheme = SelectedCompositeTheme

local HUE_COMPONENTS = {
    background = { color = "backgroundColor" },
    frame = { color = "frameColor" },
    ring = { color = "portraitRingColor" },
}
local function HueChoices()
    return { background = ns.db.backgroundChoice or "NONE",
        frame = ns.db.frameChoice or "BLACK_METAL", ring = ns.db.portraitRingChoice or "NONE" }
end
local function HuePreferences()
    ns.db.themeHuePreferences = ns.db.themeHuePreferences or {}
    for kind in pairs(HUE_COMPONENTS) do
        ns.db.themeHuePreferences[kind] = ns.db.themeHuePreferences[kind] or {}
    end
    return ns.db.themeHuePreferences
end
function ns.RememberThemeHues()
    local preferences = HuePreferences()
    for kind, choice in pairs(HueChoices()) do
        local spec = HUE_COMPONENTS[kind]
        local record = { color = CopySetting(ns.db[spec.color] or defaults[spec.color]) }
        if kind == "background" then record.opacity = ns.db.backgroundHueOpacity or 1 end
        preferences[kind][choice] = record
    end
end
local function LoadThemeHue(kind, choice, reset)
    local spec = HUE_COMPONENTS[kind]
    local preferences = HuePreferences()[kind]
    if reset then preferences[choice] = nil end
    local saved = preferences[choice]
    local asset = kind == "background" and ns.GetBackgroundReference(choice)
        or kind == "frame" and ns.GetFrameReference(choice)
        or kind == "ring" and ns.PORTRAIT_RING_TEXTURES[choice]
    ns.db[spec.color] = CopySetting(saved and saved.color
        or asset and asset.defaultHue or defaults[spec.color])
    if kind == "background" then ns.db.backgroundHueOpacity = saved and saved.opacity or asset and asset.defaultOpacity or 1 end
end
local function LoadSelectedThemeHues(reset)
    for kind, choice in pairs(HueChoices()) do LoadThemeHue(kind, choice, reset) end
end
function ns.ResetThemeHues()
    EnsureDatabase()
    ns.InvalidateColorPicker()
    LoadSelectedThemeHues(true)
    ns.RememberThemeHues()
    RefreshAppearanceAfterThemeChange()
end
function ns.ApplyPortraitRingChoice(value)
    EnsureDatabase()
    ns.InvalidateColorPicker()
    if not ns.PORTRAIT_RING_TEXTURES[value] then value = "NONE" end
    ns.RememberThemeHues()
    ns.db.portraitRingChoice = value
    ns.db.portraitRingTexture = ns.GetPortraitRingReference(value)
    ns.db.portraitRingEnabled = ns.db.portraitRingTexture ~= nil
    LoadThemeHue("ring", value)
    if ns.RefreshPortraitGeometry then ns.RefreshPortraitGeometry(true) end
    if ns.RefreshPortraitRing then ns.RefreshPortraitRing() end
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end

local function FontPreferenceKey()
    if ns.db.backgroundMode == "CUSTOM" and ns.db.backgroundTheme then return ns.db.backgroundTheme end
    return "MODERN"
end

local function RememberThemeFont()
    local preferences = ns.db.themeFontPreferences
    local key = FontPreferenceKey()
    if preferences[key] == nil then
        local count = 0
        for _ in pairs(preferences) do count = count + 1 end
        if count >= 128 then return end
    end
    preferences[key] = ns.db.customFontPath or false
end

local function RestoreThemeFont()
    local saved = ns.db.themeFontPreferences[FontPreferenceKey()]
    if saved ~= nil then
        if saved == false then ns.db.customFontPath = nil else ns.db.customFontPath = saved end
    end
end

function ns.SetPopupFont(path)
    EnsureDatabase()
    ns.db.customFontPath = path ~= ns.DEFAULT_FONT_PATH and path or nil
    RememberThemeFont()
    ns.ApplyFont(ns.db.customFontPath)
end

function ns.RestoreModernAppearance()
    EnsureDatabase()
    ns.InvalidateColorPicker()
    ns.RememberThemeHues()
    RememberThemeFont()
    -- Portrait artwork and placement belong to the player. Fonts are restored
    -- separately so a theme's typography cannot replace Modern's selection.
    ns.db.backgroundMode = "MODERN"
    ns.db.bgOpacity = 0.80
    ns.db.backgroundTheme = nil
    ns.db.backgroundChoice = "NONE"
    ns.db.portraitRingEnabled = false
    ns.db.portraitRingTexture = nil
    ns.db.portraitRingChoice = "NONE"
    ns.db.customFontPath = nil
    ns.db.themeFontSizes = CopySetting(defaults.themeFontSizes)
    ns.db.themeFontSizeOffsets = CopySetting(defaults.themeFontSizeOffsets)
    ns.db.themeFontSizeOffset = 0
    RestoreThemeFont()
    LoadSelectedThemeHues()
    RefreshAppearanceAfterThemeChange(true)
end

local function BackgroundDefaultStyle(choice)
    if choice == "GNOMEREGAN" then return ns.db.horizontalMode and "fill" or "stretch" end
    local background = ns.GetBackgroundReference(choice)
    return background and background.defaultStyle
end
local function ApplyBackgroundDefaultStyle(choice)
    local style = BackgroundDefaultStyle(choice)
    if style then
        ns.db.backgroundStyle = style
        ns.db.backgroundFillMode = style == "tile" and "tile" or "scale"
    end
end

function ns.ApplyBackgroundTheme(value)
    EnsureDatabase()
    ns.InvalidateColorPicker()
    if value == "MODERN" then
        ns.RestoreModernAppearance()
        return true
    end
    local theme = ns.FindBackgroundTheme(value)
    if not theme or not theme.textures or not theme.textures.center then
        ns.RestoreModernAppearance()
        return false
    end

    ns.RememberThemeHues()
    RememberThemeFont()
    -- A locked location belongs to the player, not the selected theme.
    local locationLocked = ns.db.lockFramePosition == true
    local lockedPosition = locationLocked and CopySetting(ns.db.framePosition)

    -- Reset the other Appearance settings so a partially filled theme cannot
    -- inherit stale values from another theme.
    ResetSettingKeys(ns.APPEARANCE_SETTING_KEYS)
    for _, key in ipairs(ns.APPEARANCE_SETTING_KEYS) do
        if theme.appearance and theme.appearance[key] ~= nil then
            -- false is the serializable ThemeList.lua representation of a
            -- setting whose normal value is nil, such as the default font.
            local value = theme.appearance[key]
            if value == false and defaults[key] == nil then
                ns.db[key] = nil
            else
                ns.db[key] = CopySetting(value)
            end
        end
    end
    ns.NormalizeBackgroundMotes(ns.db)
    if locationLocked then
        ns.db.lockFramePosition = true
        ns.db.framePosition = lockedPosition
    end
    ns.db.backgroundMode = "CUSTOM"
    ns.db.backgroundTheme = value
    RestoreThemeFont()
    ns.db.backgroundChoice = theme.backgroundName
    ns.db.frameChoice = theme.frameName or theme.backgroundName
    LoadSelectedThemeHues()
    ApplyBackgroundDefaultStyle(ns.db.backgroundChoice)
    RefreshAppearanceAfterThemeChange(true)
    return true
end

-- Keep the hue picker's fill alpha separate from the shared appearance opacity.
function ns.GetBackgroundFillOpacity(opacity)
    local alpha = tonumber(ns.db and ns.db.backgroundHueOpacity) or 1
    return (opacity or (ns.db and ns.db.bgOpacity) or .8) * math.max(0, math.min(1, alpha))
end

function ns.ApplyBackgroundChoice(value)
    EnsureDatabase()
    ns.InvalidateColorPicker()
    if value ~= "NONE" and ns.BACKGROUND_TEXTURES and not ns.BACKGROUND_TEXTURES[value] then
        value = "NONE"
    end
    if value == "NONE" then return ns.RestoreModernAppearance() end
    ns.RememberThemeHues()
    ns.db.backgroundChoice = value
    LoadThemeHue("background", value)
    ApplyBackgroundDefaultStyle(value)
    if value == "NONE" then
        return ns.RestoreModernAppearance()
    end
    ns.db.backgroundMode = "CUSTOM"
    ns.db.backgroundTheme = nil
    RefreshAppearanceAfterThemeChange(true)
    return true
end

function ns.ApplyFrameChoice(value)
    EnsureDatabase()
    ns.InvalidateColorPicker()
    if ns.FRAME_TEXTURES and not ns.FRAME_TEXTURES[value] then
        value = "BLACK_METAL"
    end
    ns.RememberThemeHues()
    local previousFrame = ns.FRAME_TEXTURES and ns.FRAME_TEXTURES[ns.db.frameChoice]
    local nextFrame = ns.FRAME_TEXTURES and ns.FRAME_TEXTURES[value]
    if (previousFrame and previousFrame.transforms or nextFrame and nextFrame.transforms)
        and ns.GetFrameTransforms then
        local transforms = ns.GetFrameTransforms(value)
        ns.db.backgroundTextureTransforms = ns.db.backgroundTextureTransforms or {}
        for key, transform in pairs(transforms) do
            if key ~= "center" then ns.db.backgroundTextureTransforms[key] = transform end
        end
    end
    ns.db.frameChoice = value
    LoadThemeHue("frame", value)
    if ns.db.backgroundChoice and ns.db.backgroundChoice ~= "NONE" then
        ns.db.backgroundMode = "CUSTOM"
    end
    RefreshAppearanceAfterThemeChange()
    return true
end

-- Enabled controller support alone does not imply a connected device.
function ns.GetDefaultControllerGlyphStyle()
    if C_GamePad and type(C_GamePad.GetAllDeviceIDs) == "function" then
        local ok, devices = pcall(C_GamePad.GetAllDeviceIDs)
        if ok and type(devices) == "table" then return next(devices) and "xbox" or "none" end
    end
    -- Older Forever builds only expose their current input interface mode.
    local getCVar = C_CVar and C_CVar.GetCVar or rawget(_G, "GetCVar")
    if type(getCVar) == "function" then
        local ok, style = pcall(getCVar, "InputDeviceInterfaceStyle")
        if ok and (style == "1" or style == "gamepad") then return "xbox" end
    end
    return "none"
end

local function InitDB()
    defaults.controllerGlyphStyle = ns.GetDefaultControllerGlyphStyle()
    -- Load saved settings and fill in anything that is missing.
    GnomeLevelUpDB = GnomeLevelUpDB or {}
    if next(GnomeLevelUpDB) then ns.MigrateGLUSoundPreference(GnomeLevelUpDB) end
    ns.MigratePortraitMaskDefaults(GnomeLevelUpDB)
    ns.RemoveObsoleteAnimationSounds(GnomeLevelUpDB)
    ns.MigrateLevelUpSoundPreference(GnomeLevelUpDB)
    ns.MigrateTrainerPriceSettings(GnomeLevelUpDB)
    ns.NormalizeAbilityFilters(GnomeLevelUpDB)
    ns.NormalizeAbilityRevealSettings(GnomeLevelUpDB)
    local previous = ns.MigrateSettingsBeforeDefaults(GnomeLevelUpDB)
    MergeMissingSettings(GnomeLevelUpDB, defaults)
    ns.MigrateLegacyAppearance(GnomeLevelUpDB, previous)
    -- Retire removed choices before validating them against the live registry.
    ns.RetireDustyStoneBackground(GnomeLevelUpDB)
    ns.RetireHordeBackground(GnomeLevelUpDB)
    if GnomeLevelUpDB.backgroundChoice ~= "NONE"
        and ns.BACKGROUND_TEXTURES
        and not ns.BACKGROUND_TEXTURES[GnomeLevelUpDB.backgroundChoice]
        and not ns.IsThemePackKey(GnomeLevelUpDB.backgroundChoice) then
        GnomeLevelUpDB.backgroundChoice = "NONE"
        GnomeLevelUpDB.backgroundMode = "MODERN"
        GnomeLevelUpDB.backgroundTheme = nil
    end
    if ns.FRAME_TEXTURES and not ns.FRAME_TEXTURES[GnomeLevelUpDB.frameChoice]
        and not ns.IsThemePackKey(GnomeLevelUpDB.frameChoice) then
        GnomeLevelUpDB.frameChoice = "BLACK_METAL"
    end
    if GnomeLevelUpDB.forceFlavor ~= "auto"
        and GnomeLevelUpDB.forceFlavor ~= "retail"
        and GnomeLevelUpDB.forceFlavor ~= "forever" then
        GnomeLevelUpDB.forceFlavor = "auto"
    end
    ns.MigrateLegacyLayout(GnomeLevelUpDB, previous)
    ns.db = GnomeLevelUpDB
    ns.NormalizeScreenshotSettings(ns.db)
    ns.NormalizeBackgroundMotes(ns.db)
    if not IsMilestonePreset(ns.db.milestoneInterval) then ns.db.milestoneInterval = defaults.milestoneInterval end

    ns.MigrateSavedThemeTextures(ns.db)
    ns.NormalizeTrellisSideTransforms(ns.db)
    if GnomeLevelUpDB.horizontalMode then GnomeLevelUpDB.compactMode = true end
    GnomeLevelUpDB.schemaVersion = DATABASE_SCHEMA_VERSION
    GnomeLevelUpDB.compareAccountLevelTimes = nil
end
ns.InitDB = InitDB

EnsureDatabase = function()
    if not ns.db then InitDB() end
    return ns.db
end
ns.EnsureDatabase = EnsureDatabase

function ns.SetHorizontalMode(enabled)
    EnsureDatabase()
    local wasDefault = ns.db.backgroundChoice == "GNOMEREGAN"
        and ns.db.backgroundStyle == BackgroundDefaultStyle("GNOMEREGAN")
    ns.db.horizontalMode = enabled == true
    if wasDefault then ApplyBackgroundDefaultStyle("GNOMEREGAN") end
    if ns.db.horizontalMode then ns.db.compactMode = true end
    if ns.PositionFrame and ns.levelUpFrame then ns.PositionFrame(ns.levelUpFrame) end
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end

function ns.GetPortraitRingSettingKey(setting)
    return (ns.db and ns.db.horizontalMode and "horizontalPortraitRing" or "portraitRing") .. setting
end

function ns.GetPopupScale()
    EnsureDatabase()
    return ns.db.horizontalMode and (ns.db.horizontalScale or 0.9) or (ns.db.scale or 1)
end

function ns.SetPopupScale(value)
    EnsureDatabase()
    ns.db[ns.db.horizontalMode and "horizontalScale" or "scale"] = math.max(0.5, math.min(2, value))
end

local CLASS_COLOR_KEYS = {
    "title", "level", "statsHeader", "abilitiesHeader", "abilityName", "portraitBorder", "animatedElements", "divider",
}

function ns.GetClassColor(key)
    local _, token = UnitClass("player")
    local base = ns.CLASS_COLORS and ns.CLASS_COLORS[token]
    if not base then return end
    local overrides = ns.db and ns.db.classColorOverrides and ns.db.classColorOverrides[token]
    if overrides and overrides[key] then return overrides[key] end
    if key == "divider" then return { base[1] * .8, base[2] * .8, base[3] * .8 } end
    return base
end

local function ApplyCurrentClassColors()
    for _, key in ipairs(CLASS_COLOR_KEYS) do
        local color = ns.GetClassColor(key)
        if color then ns.db.colors[key] = CopySetting(color) end
    end
end

function ns.SetOptionColor(key, color)
    EnsureDatabase()
    if ns.db.useClassColors then
        for _, classKey in ipairs(CLASS_COLOR_KEYS) do
            if key == classKey then
                local _, token = UnitClass("player")
                ns.db.classColorOverrides = ns.db.classColorOverrides or {}
                ns.db.classColorOverrides[token] = ns.db.classColorOverrides[token] or {}
                ns.db.classColorOverrides[token][key] = CopySetting(color)
                break
            end
        end
    end
    ns.db.colors[key] = CopySetting(color)
    if ns.ApplyColors then ns.ApplyColors() end
end

function ns.SyncClassColors()
    EnsureDatabase()
    if ns.db.useClassColors then
        if not ns.db.classColorBackup then
            ns.db.classColorBackup = {}
        end
        -- Include keys introduced while an older class-colour backup exists.
        for _, key in ipairs(CLASS_COLOR_KEYS) do
            if ns.db.classColorBackup[key] == nil then
                ns.db.classColorBackup[key] = CopySetting(ns.db.colors[key])
            end
        end
        ApplyCurrentClassColors()
    end
    if ns.ApplyColors then ns.ApplyColors() end
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end

function ns.InvalidateColorPicker()
    ns.colorPaletteRevision = (ns.colorPaletteRevision or 0) + 1
    if ColorPickerFrame and ColorPickerFrame:IsShown() then ColorPickerFrame:Hide() end
end

function ns.SetClassColorsEnabled(enabled)
    EnsureDatabase()
    ns.InvalidateColorPicker()
    if enabled then
        -- The controller menu updates the flag before calling this setter.
        -- A missing backup also marks the start of a fresh class-colour session.
        if not ns.db.useClassColors or not ns.db.classColorBackup then ns.db.classColorOverrides = nil end
        ns.db.useClassColors = true
        ns.SyncClassColors()
        return
    end

    ns.db.useClassColors = false
    local backup = ns.db.classColorBackup
    if backup then
        for _, key in ipairs(CLASS_COLOR_KEYS) do
            if backup[key] then ns.db.colors[key] = CopySetting(backup[key]) end
        end
    end
    ns.db.classColorBackup = nil
    if ns.ApplyColors then ns.ApplyColors() end
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
end

function ns.ResetAppearanceToDefaults()
    ns.InvalidateColorPicker()
    ResetSettingKeys(ns.APPEARANCE_SETTING_KEYS)
    ns.db.themeFontPreferences = {}
    ns.db.classColourPortraitBackground = defaults.classColourPortraitBackground
    -- Explicitly clear legacy and composed-theme selectors so old texture
    -- pieces cannot remain active after the reset.
    ns.db.backgroundMode = defaults.backgroundMode
    ns.db.backgroundTheme = defaults.backgroundTheme
    ns.db.backgroundChoice = defaults.backgroundChoice
    ns.db.frameChoice = defaults.frameChoice
    ns.db.showTextShadow = CopySetting(defaults.showTextShadow)
    ns.db.collapsedSections = CopySetting(defaults.collapsedSections)
    ns.db.colors = CopySetting(defaults.colors)
    ns.db.useClassColors = false
    ns.db.classColorBackup = nil
    ns.db.classColorOverrides = nil

    RefreshAppearanceAfterThemeChange(true)
    if ns.ApplyColors then ns.ApplyColors() end
    if ns.ApplyTextShadow then ns.ApplyTextShadow(ns.db.showTextShadow) end
end

function ns.IsDebugEnabled()
    return ns.db and ns.db.debugEnabled == true
end

-- On-demand sampling avoids periodic memory scans while configuring the addon.
function ns.PrintMemoryUsage()
    local text = ns.L("Memory: unavailable")
    if type(GetAddOnMemoryUsage) == "function" then
        if type(UpdateAddOnMemoryUsage) == "function" then pcall(UpdateAddOnMemoryUsage) end
        local ok, kilobytes = pcall(GetAddOnMemoryUsage, ADDON_NAME)
        if ok and type(kilobytes) == "number" and kilobytes >= 0 and kilobytes < math.huge then
            local amount = kilobytes >= 1024 and string.format("%.2f MB", kilobytes / 1024)
                or string.format("%.0f KB", kilobytes)
            text = ns.L("Memory: %s", amount)
        end
    end
    print("|cff3fe0ffGnomeLevelUp|r: " .. text)
end

-- Profiling is opt-in for this session, independently of debug commands.
local performanceMetrics = {}
local performanceProfiling = false

function ns.SetPerformanceProfiling(enabled) performanceProfiling = enabled == true end
function ns.IsPerformanceProfilingEnabled() return performanceProfiling end
local freePerformanceTokens = {}
local function PerformanceClock()
    if type(GetTimePreciseSec) == "function" then return GetTimePreciseSec() * 1000 end
    return (type(GetTime) == "function" and GetTime() or 0) * 1000
end

function ns.PerfStart(label, popupAge)
    if not performanceProfiling then return nil end
    local count = #freePerformanceTokens
    local token
    if count > 0 then
        token = freePerformanceTokens[count]
        freePerformanceTokens[count] = nil
    else
        token = {}
    end
    token.label, token.started, token.popupAge = label, PerformanceClock(), popupAge
    return token
end

function ns.PerfEnd(token)
    if not token or not token.label then return end
    local elapsed = math.max(0, PerformanceClock() - token.started)
    local record = performanceMetrics[token.label]
    if not record then
        record = { calls = 0, total = 0, maximum = 0, last = 0 }
        performanceMetrics[token.label] = record
    end
    record.calls = record.calls + 1
    record.total = record.total + elapsed
    if elapsed > record.maximum then
        record.maximum, record.peakAge = elapsed, token.popupAge
    end
    record.last = elapsed
    token.label, token.started, token.popupAge = nil, nil, nil
    freePerformanceTokens[#freePerformanceTokens + 1] = token
end

function ns.PerfCount(label, amount)
    if not performanceProfiling then return end
    local record = performanceMetrics[label]
    if not record then
        record = { calls = 0, total = 0, maximum = 0, last = 0 }
        performanceMetrics[label] = record
    end
    record.calls = record.calls + (tonumber(amount) or 1)
end

function ns.ResetPerformanceDiagnostics()
    performanceMetrics = {}
end

function ns.PrintPerformanceDiagnostics()
    if not performanceProfiling then
        print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Profiling is off. Use /glu perf on to record measurements."))
    end
    local labels = {}
    for label in pairs(performanceMetrics) do labels[#labels + 1] = label end
    table.sort(labels)
    print("|cff3fe0ffGnomeLevelUp|r performance diagnostics:")
    if #labels == 0 then
        print("  (no measured work yet)")
        return
    end
    for _, label in ipairs(labels) do
        local record = performanceMetrics[label]
        local average = record.calls > 0 and record.total / record.calls or 0
        print(string.format("  %-28s calls=%d avg=%.2fms max=%.2fms last=%.2fms",
            label, record.calls, average, record.maximum, record.last)
            .. (record.peakAge and string.format(" peak@=%.2fs", record.peakAge) or ""))
    end
end

function ns.IsAddonEnabled()
    return not ns.db or ns.db.enabled ~= false
end

local SHARED_SOUND_PREFIX = "LSM_SOUND_"
local SAVED_SOUND_PREFIX = "GLU_SOUND_"
local BUNDLED_SOUND_PREFIX = "GLU_BUNDLED_"
ns.customSoundDraft = {name = "", value = ""}
local function GetSoundMedia()
    return LibStub and LibStub("LibSharedMedia-3.0", true)
end

local function SharedSound(name)
    local media = GetSoundMedia()
    local sounds = media and media:HashTable("sound")
    local reference = sounds and sounds[name]
    if reference ~= "" then return reference end
end

local function SharedSoundName(choice)
    if type(choice) == "string" and choice:sub(1, #SHARED_SOUND_PREFIX) == SHARED_SOUND_PREFIX then
        return choice:sub(#SHARED_SOUND_PREFIX + 1)
    end
end

local function GetThemeSound(cue)
    if ns.GetEffectiveBackgroundMode() ~= "CUSTOM" then return nil end
    local theme = ns.GetThemeDefinition(ns.db.backgroundTheme)
    local sound = theme and theme.sounds and theme.sounds[cue]
    if sound and (sound.soundKit or SharedSound(sound.media)) then return sound end
end

local function CustomSoundReference(value)
    if type(value) ~= "string" then return end
    value = value:match("^%s*(.-)%s*$")
    if value == "" then return end
    local kind, digits = value:match("^(%a+)%s*:%s*(%d+)$")
    if kind then
        kind = kind:lower()
        if kind ~= "kit" and kind ~= "file" then return end
    elseif value:match("^%d+$") then
        digits = value
    elseif value:find(":", 1, true) or tonumber(value) then
        return
    else
        return value, false
    end
    -- A bare number always means FileDataID. Never guess between the two ID spaces.
    local id = tonumber(digits)
    if id and id >= 1 and id <= 4294967295 then return id, kind == "kit" end
end

local function CustomSoundEntry(name, value)
    if type(name) ~= "string" or type(value) ~= "string" then return end
    name, value = name:match("^%s*(.-)%s*$"), value:match("^%s*(.-)%s*$")
    if name == "" or #name > 320 or name:find("%c") or name:find("|", 1, true)
        or #value > 240 or value:find("%c") or not CustomSoundReference(value) then return end
    if #name > 80 then
        -- UTF-8 continuation bytes do not count toward the edit box's character limit.
        local _, continuationBytes = name:gsub("[\128-\191]", "")
        if #name - continuationBytes > 80 then return end
    end
    return name, value
end

local savedSoundSource, savedSoundChoices
local function GetSavedSoundChoices()
    local sounds = ns.db and ns.db.savedCustomSounds
    if savedSoundChoices and savedSoundSource == sounds then return savedSoundChoices end
    local choices = {}
    if type(sounds) == "table" then
        for name, value in pairs(sounds) do
            if CustomSoundEntry(name, value) then
                choices[#choices + 1] = {value = SAVED_SOUND_PREFIX .. name, label = name, literal = true}
            end
        end
    end
    table.sort(choices, function(a, b) return a.label < b.label end)
    if choices[1] then choices[1].separatorBefore = true end
    savedSoundSource, savedSoundChoices = sounds, choices
    return choices
end

local function SavedSound(choice)
    if type(choice) ~= "string" or choice:sub(1, #SAVED_SOUND_PREFIX) ~= SAVED_SOUND_PREFIX then return end
    local name = choice:sub(#SAVED_SOUND_PREFIX + 1)
    local sounds = ns.db and ns.db.savedCustomSounds
    local value = type(sounds) == "table" and sounds[name]
    if CustomSoundEntry(name, value) then return value, name end
end

local function BundledSound(choice, allowLegacy)
    for key, sound in pairs(ns.CUSTOM_SOUND_CHOICES or {}) do
        if type(sound) == "table" and type(sound.path) == "string" then
            local id = tostring(sound.value or key)
            if choice == BUNDLED_SOUND_PREFIX .. id or (allowLegacy and choice == id) then
                return sound.path, sound.label or id, BUNDLED_SOUND_PREFIX .. id
            end
        end
    end
end

function ns.CanSaveCustomSound(name, value)
    return CustomSoundEntry(name, value) ~= nil
end

function ns.SaveCustomSound(name, value)
    name, value = CustomSoundEntry(name, value)
    if not name then return end
    EnsureDatabase()
    -- The library belongs to the account, outside profile snapshots and appearance resets.
    if type(ns.db.savedCustomSounds) ~= "table" then ns.db.savedCustomSounds = {} end
    if ns.db.savedCustomSounds[name] ~= value then
        ns.db.savedCustomSounds[name] = value
        savedSoundChoices = nil
    end
    return SAVED_SOUND_PREFIX .. name
end

local function PlaySoundReference(reference, channel, volume, soundKit)
    if volume == 0 then return false end
    if not soundKit then return PlaySoundFile(reference, channel) end
    if C_Sound and C_Sound.PlaySound then
        local ok, success, handle = pcall(C_Sound.PlaySound, reference, channel, false, false, nil, volume)
        if ok and success ~= nil then return success, handle end
    end
    if type(PlaySound) == "function" then return PlaySound(reference, channel, false) end
end

local function PlayThemeSound(sound, channel, scale)
    if not sound then return false end
    local volume = sound.volume
    if sound.soundKit and scale ~= nil then volume = (volume or 1) * scale end
    return PlaySoundReference(sound.soundKit or SharedSound(sound.media), channel, volume, sound.soundKit ~= nil)
end

function ns.GetLevelUpSoundChoice()
    local db = ns.db or defaults
    local choice = db.soundChoice or defaults.soundChoice
    if db.useThemeLevelUpSound or (choice == defaults.soundChoice and not db.levelUpSoundCustomized) then
        if GetThemeSound("levelUp") then return "THEME" end
    end
    if db.useThemeLevelUpSound then
        local sharedName = SharedSoundName(choice)
        if sharedName then return SharedSound(sharedName) and choice or defaults.soundChoice end
        if choice == "CUSTOM" then
            local file = db.customSoundFile
            return type(file) == "string" and file ~= "" and choice or defaults.soundChoice
        end
        for _, preset in ipairs(ns.SOUND_CHOICES) do
            if preset.value == choice then return choice end
        end
        return defaults.soundChoice
    end
    return choice
end

function ns.SetLevelUpSoundChoice(choice)
    local saved = SavedSound(choice) or BundledSound(choice)
    if saved then
        ns.db.customSoundFile, ns.db.customSoundChoice = saved, choice
        choice = "CUSTOM"
    end
    if choice == "THEME" then
        if GetThemeSound("levelUp") then ns.db.useThemeLevelUpSound = true end
        return
    end
    ns.db.useThemeLevelUpSound = false
    ns.db.levelUpSoundCustomized = true
    ns.db.soundChoice = choice
    if choice ~= "CUSTOM" then ns.db.customSoundFile = nil end
end

function ns.GetSoundMenuChoice()
    local choice = ns.GetLevelUpSoundChoice()
    local saved = ns.db and ns.db.customSoundChoice
    local reference = SavedSound(saved)
    if choice == "CUSTOM" and reference and reference == ns.db.customSoundFile then return saved end
    local bundled, _, id = BundledSound(saved, true)
    if choice == "CUSTOM" and bundled and bundled == ns.db.customSoundFile then return id end
    return choice
end

function ns.GetCustomSoundName()
    if ns.GetLevelUpSoundChoice() ~= "CUSTOM" then return "" end
    local choice = ns.GetSoundMenuChoice()
    local _, name = SavedSound(choice)
    if not name then _, name = BundledSound(choice) end
    return name or ""
end

function ns.CanDeleteCustomSound()
    return SavedSound(ns.GetSoundMenuChoice()) ~= nil
end

function ns.DeleteCustomSound()
    local _, name = SavedSound(ns.GetSoundMenuChoice())
    if not name then return false end
    ns.db.savedCustomSounds[name] = nil
    savedSoundChoices = nil
    ns.db.customSoundChoice = nil
    ns.SetLevelUpSoundChoice("LEVELUP")
    return true
end

function ns.UsesNativeLevelUpSound()
    local choice = ns.GetLevelUpSoundChoice()
    if choice == "LEVELUP" then return true end
    local sharedName = SharedSoundName(choice)
    return sharedName ~= nil and not SharedSound(sharedName)
end

function ns.ApplyAddonState(updateBanner)
    EnsureDatabase()
    local active = ns.db.enabled ~= false
    if ns.RefreshGuildTimeSync then ns.RefreshGuildTimeSync() end

    -- Native Ding muting is independent from Blizzard toast visibility.
    if ns.SetGnomeLevelUpSoundMuted then
        ns.SetGnomeLevelUpSoundMuted(active and not ns.UsesNativeLevelUpSound() and ns.db.muteNativeDing ~= false)
    end

    if ns.UpdateBlizzardBannerVisibility then ns.UpdateBlizzardBannerVisibility() end
    if updateBanner == false then return end
    if not active then
        ns.CloseLevelUp()
        if ns.RestoreBlizzardBanner then ns.RestoreBlizzardBanner() end
    elseif ns.db.hideBlizzardLevelUp ~= false then
        if ns.SuppressBlizzardBanner then ns.SuppressBlizzardBanner() end
    elseif ns.RestoreBlizzardBanner then
        ns.RestoreBlizzardBanner()
    end
end

function ns.SetAddonEnabled(enabled)
    EnsureDatabase()
    ns.db.enabled = enabled ~= false
    ns.ApplyAddonState(true)
end

function ns.ResetDebugSettings()
    EnsureDatabase()
    if not ns.IsDebugEnabled() then return false end
    ns.InvalidateColorPicker()
    if ns.StopAnimationSounds then ns.StopAnimationSounds(true) end
    local keys = { "showAllWarlockGrimoires", "completeTrainerReporting", "useThemeSounds",
        "portraitRingScale", "horizontalPortraitRingScale", "portraitRingOffset", "horizontalPortraitRingOffset",
        "backgroundTextureColors", "backgroundTextureTransforms" }
    for _, spec in ipairs(ns.MODEL_SETTINGS) do keys[#keys + 1] = spec.key end
    for _, spec in ipairs(ns.ANIMATION_SOUND_SETTINGS) do keys[#keys + 1] = spec.key end
    for _, spec in ipairs(ns.PARTICLE_SETTINGS) do
        keys[#keys + 1], keys[#keys + 2], keys[#keys + 3] = spec.count, spec.size, spec.opacity
    end
    keys[#keys + 1], keys[#keys + 2], keys[#keys + 3] = ns.FIREWORK_SETTINGS.size, ns.FIREWORK_SETTINGS.opacity, ns.FRAME_INSET_SETTING.value
    for _, spec in ipairs(ns.EFFECT_OPACITY_SETTINGS) do keys[#keys + 1] = spec.opacity end
    local theme = ns.FindBackgroundTheme(ns.db.backgroundTheme)
    local appearance = theme and theme.appearance or {}
    for _, key in ipairs(keys) do
        local value = appearance[key]
        if value == nil then value = defaults[key] end
        ns.db[key] = CopySetting(value)
    end
    if GnomeLevelUpCharacterDB then GnomeLevelUpCharacterDB.portraitModelTuning = nil end
    ns.db.debugMilestoneInterval, ns.previewStatRange = nil, nil
    if ns.SetPerformanceProfiling then ns.SetPerformanceProfiling(false) end
    if ns.SetLevelHistorySamples then ns.SetLevelHistorySamples(false) end
    if ns.ResetHistoryDebugMode then ns.ResetHistoryDebugMode() end
    if ns.ResetDebugPreviewSettings then ns.ResetDebugPreviewSettings() end
    if ns.ApplyPlayerModelSettings then ns.ApplyPlayerModelSettings() end
    if ns.RefreshVisualEffects then ns.RefreshVisualEffects() end
    ns.ApplyCurrentAppearance()
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
    return true
end

function ns.ResetOptionsToDefaults()
    if GnomeLevelUpCharacterDB then GnomeLevelUpCharacterDB.portraitModelTuning = nil end
    ns.db.debugMilestoneInterval = nil
    -- Restore the settings page to the default values.
    ns.InvalidateColorPicker()
    ResetSettingKeys(ns.RESETTABLE_SETTING_KEYS)
    ns.db.colors = CopySetting(defaults.colors)
    ns.db.classColorBackup = nil
    ns.db.classColorOverrides = nil
    ns.ApplyBackgroundOpacity(ns.db.bgOpacity)
    ns.ApplyFont(ns.db.customFontPath)
    ns.ApplyColors()
    ns.ApplyFrameStrata(ns.db.frameStrata)
    if ns.ApplyFrameLock then ns.ApplyFrameLock(ns.db.lockFramePosition) end
    if ns.ApplyClickThrough then ns.ApplyClickThrough(ns.db.clickThrough) end
    if ns.ApplyTextShadow then ns.ApplyTextShadow(ns.db.showTextShadow) end
    ns.ApplyAddonState(true)
    ns.SetMinimapButtonShown(ns.db.minimapButtonShown)
    ns.RefreshClassIcon()
    ns.PositionFrame(ns.levelUpFrame)
    ns.RefreshBlizzardSuppression()
    ns.QueueOptionsRefresh()
end

-- Tab resets only touch controls from that page. Saved media, profiles, trainer
-- scans, records and the popup's position are never part of these resets.
local tabResetKeys = {
    appearance = {"portraitMode", "portraitRingEnabled", "portraitRingTexture", "portraitRingChoice",
        "druidForms2D", "backgroundMode", "backgroundTheme", "backgroundChoice", "frameChoice",
        "backgroundStyle", "backgroundFillMode", "frameStrata", "customFontPath", "themeFontSizes",
        "themeFontSizeOffsets", "themeFontSizeOffset", "themeFontPreferences", "themeFontDefinition",
        "statTextScale", "headingTextScale", "timeTextScale", "abilityCostSize", "horizontalAbilityCostSize",
        "duration", "scale", "horizontalScale", "sectionPadding", "compactHorizontalPadding", "bgOpacity",
        "horizontalMode", "compactMode", "lockFramePosition", "showLevelTimeline", "timelineSteps",
        "timelineOpacity", "timelineSkillCount", "showTimelineNextUnlock"},
    colors = {"colors", "backgroundColor", "backgroundHueOpacity", "frameColor", "portraitRingColor",
        "themeHuePreferences", "useClassColors", "showTextShadow", "classColourPortraitBackground",
        "timelineColour", "timelineClassColour"},
    animation = {"reducedMotion", "gentleEffects", "milestoneAnimations", "maxLevelCelebration",
        "portraitAnimation", "highlightNewAbilities", "emphasizeStatGains", "clickToRevealAbilities",
        "mouseoverRevealAbilities", "portraitSparks", "backgroundEmbers", "weatherMotes", "portraitRingSettle",
        "frameEdgeGlow", "dividerReveal", "portraitRingGlint", "animSpeedMultiplier", "statSlideDirection"},
    mode = {"screenshotMilestones", "screenshotEveryLevel", "screenshotPersonalBests", "screenshotGuildRecords",
        "shortenRetailStatTotals", "relevantRetailStatsOnly", "equalStatWidths", "abbreviateStatNames",
        "hideBlizzardLevelUp", "rightClickClose", "showSecondaryStats", "secondaryStatStartPercent",
        "minimapButtonShown", "minimapTrainingCount", "waitForCombatEnd", "ignoreMouseoverDelay",
        "ignoreMouseoverDelayUserSet", "clickThrough", "debugEnabled", "enabled", "controllerGlyphStyle", "milestoneInterval"},
    trainer_data = {"showNewAbilities", "useHorizontalAbilityScroll", "monitorTrainerChanges", "autoScanTrainers",
        "showTrainerCosts", "showTrainerCostsInTooltips", "showWarlockPetSkills", "showHunterPetSkills",
        "showSavedBeastTraining", "showWeaponSkills", "filterWarlockPetByActivePet",
        "showOnlyCurrentLevelSkills", "showOnlyNewSkills", "showLatestTrainingRanks"},
    sound = {"playSound", "muteNativeDing", "useThemeSounds", "useGLUSounds", "soundChoice",
        "useThemeLevelUpSound", "levelUpSoundCustomized", "soundChannel", "soundVolume",
        "effectSoundVolume", "revealSoundVolume", "customSoundFile", "customSoundChoice"},
    level_history = {"showLevelTime", "guildTimeSync"},
    cache_status = {"forceFlavor"},
}

function ns.CanResetOptionsTab(key)
    return tabResetKeys[key] ~= nil or key == "debug" and ns.IsDebugEnabled()
end

function ns.ResetOptionsTab(key)
    if key == "debug" then return ns.ResetDebugSettings() end
    local keys = tabResetKeys[key]
    if not keys then return false end
    if key == "appearance" or key == "colors" then ns.InvalidateColorPicker() end
    ResetSettingKeys(keys)
    if key == "appearance" then
        for _, spec in ipairs(ns.MODEL_SETTINGS) do ns.db[spec.key] = CopySetting(defaults[spec.key]) end
        if GnomeLevelUpCharacterDB then
            GnomeLevelUpCharacterDB.portraitModelTuning = nil
            GnomeLevelUpCharacterDB.separateDruidPortraitSettings = nil
        end
        ns.RefreshClassIcon()
        ns.ApplyCurrentAppearance()
    elseif key == "colors" then
        ns.db.classColorBackup, ns.db.classColorOverrides = nil, nil
        ns.SyncClassColors()
        ns.ApplyTextShadow(ns.db.showTextShadow)
    elseif key == "animation" then
        ns.RefreshVisualEffects()
        ns.RefreshMaxLevelCelebration()
        ns.RefreshPopupContent()
        ns.RefreshPreviewSuspension()
    elseif key == "mode" then
        ns.ApplyClickThrough(ns.db.clickThrough)
        ns.ApplyAddonState(true)
        ns.SetMinimapButtonShown(ns.db.minimapButtonShown)
        ns.RefreshMinimapTrainingCount()
        ns.RefreshControllerGlyph()
        ns.RefreshPopupLayout()
        ns.RefreshPreviewSuspension()
    elseif key == "trainer_data" then
        ns.RefreshPopupContent()
        ns.RefreshMinimapTrainingCount()
        ns.RefreshPreviewSuspension()
    elseif key == "sound" then
        if ns.StopAnimationSounds then ns.StopAnimationSounds(true) end
        ns.SoundSelectionChanged()
    elseif key == "level_history" then
        ns.RequestLevelPlayedTime()
        ns.RefreshLevelPaceDisplay()
        if ns.RefreshGuildTimeSync then ns.RefreshGuildTimeSync() end
        if ns.RefreshLevelHistoryOptions then ns.RefreshLevelHistoryOptions() end
    elseif key == "cache_status" then
        if ns.InvalidateTrainerIndex then ns.InvalidateTrainerIndex() end
        if ns.RefreshBlizzardSuppression then ns.RefreshBlizzardSuppression() end
        ns.ApplyAddonState(false)
        ns.RefreshPopupContent()
        ns.RefreshMinimapTrainingCount()
    end
    if ns.db.collapsedSections then
        for group in pairs(ns.db.collapsedSections) do
            if group:sub(1, #key + 1) == key .. ":" then ns.db.collapsedSections[group] = nil end
        end
    end
    if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
    return true
end


ns.SOUND_CHOICES = {
    { value = "LEVELUP", label = "Level Up (default)", fileID = 6696263, retailFileID = 567431 },
    { value = "MANDOKIR", label = "Bloodlord Mandokir",     fileID = 554922 },
    { value = "GRATS_MON", label = "Grats, mon!",            fileID = 552911 },
    { value = "QUEST",   label = "Quest Complete",      id = (SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE) or 878 },
    { value = "READY",   label = "Ready Check",         id = (SOUNDKIT and SOUNDKIT.READY_CHECK) or 8960 },
    { value = "AUCTION", label = "Auction Window Open", id = (SOUNDKIT and SOUNDKIT.AUCTION_WINDOW_OPEN) or 5274 },
    { value = "ALARM",   label = "Alarm Clock",         id = (SOUNDKIT and SOUNDKIT.ALARM_CLOCK_WARNING_3) or 18871 },
}

local bundledSoundSource, bundledSoundChoices, bundledSoundSnapshot
local sharedSoundSource, sharedSoundChoices
local soundMediaObserver = {}

-- SoundList is loaded before the menu, but packs may append or edit entries
-- later. Compare the small source table without rebuilding its sorted choices.
local function GetBundledSoundChoices()
    local sounds = ns.CUSTOM_SOUND_CHOICES or {}
    local unchanged, count = bundledSoundSource == sounds and bundledSoundChoices ~= nil, 0
    for key, sound in pairs(sounds) do
        if type(sound) == "table" and type(sound.path) == "string" then
            count = count + 1
            local previous = bundledSoundSnapshot and bundledSoundSnapshot[key]
            if not previous or previous.value ~= tostring(sound.value or key)
                or previous.label ~= (sound.label or tostring(sound.value or key))
                or previous.path ~= sound.path then unchanged = false end
        end
    end
    if unchanged and count == #bundledSoundChoices then return bundledSoundChoices end
    local choices, snapshot = {}, {}
    for key, sound in pairs(sounds) do
        if type(sound) == "table" and type(sound.path) == "string" then
            local id = tostring(sound.value or key)
            snapshot[key] = {value = id, label = sound.label or id, path = sound.path}
            choices[#choices + 1] = {value = BUNDLED_SOUND_PREFIX .. id, label = sound.label or id, literal = true}
        end
    end
    table.sort(choices, function(a, b) return a.label < b.label end)
    bundledSoundSource, bundledSoundChoices, bundledSoundSnapshot = sounds, choices, snapshot
    return choices
end

local function GetSharedSoundChoices()
    local media = GetSoundMedia()
    if sharedSoundSource ~= media then
        if sharedSoundSource and sharedSoundSource.UnregisterCallback then
            sharedSoundSource.UnregisterCallback(soundMediaObserver, "LibSharedMedia_Registered")
        end
        sharedSoundSource, sharedSoundChoices = media, nil
        if media and media.RegisterCallback then
            media.RegisterCallback(soundMediaObserver, "LibSharedMedia_Registered", function(_, kind)
                if kind == "sound" then sharedSoundChoices = nil end
            end)
        end
    end
    if sharedSoundChoices then return sharedSoundChoices end
    local choices = {}
    local sounds = media and media:HashTable("sound")
    for _, name in ipairs(media and media:List("sound") or {}) do
        if sounds and sounds[name] and sounds[name] ~= "" then
            choices[#choices + 1] = {value = SHARED_SOUND_PREFIX .. name, label = name, literal = true}
        end
    end
    -- A provider without registration callbacks must continue to be read live.
    if media and media.RegisterCallback then sharedSoundChoices = choices end
    return choices
end

function ns.GetSoundChoices()
    local choices = {}
    for _, choice in ipairs(ns.SOUND_CHOICES) do choices[#choices + 1] = choice end
    for _, choice in ipairs(GetBundledSoundChoices()) do choices[#choices + 1] = choice end
    if GetThemeSound("levelUp") then choices[#choices + 1] = {value = "THEME", label = "Theme sound"} end
    for _, choice in ipairs(GetSharedSoundChoices()) do choices[#choices + 1] = choice end
    for _, choice in ipairs(GetSavedSoundChoices()) do choices[#choices + 1] = choice end
    return choices
end

ns.SOUND_CHANNELS = {
    { value = "Master",   label = "Master" },
    { value = "SFX",      label = "Sound Effects" },
    { value = "Music",    label = "Music" },
    { value = "Ambience", label = "Ambience" },
    { value = "Dialog",   label = "Dialog" },
}

ns.MODE_CHOICES = {
    { value = "auto",    label = "Auto Detect" },
    { value = "retail",  label = "Retail" },
    { value = "forever", label = "WoW: Forever" },
}

-- Bounded numeric tuning shared by the options fields and visible-only effects.
ns.PARTICLE_SETTINGS = {
    { group = "portrait", countLabel = "Portrait mote count", sizeLabel = "Portrait mote size (%)", opacityLabel = "Portrait mote opacity (%)",
        count = "particlePortraitCount", size = "particlePortraitSize", opacity = "particlePortraitOpacity", maxCount = 30 },
    { group = "starburst", countLabel = "Starburst mote count", sizeLabel = "Starburst mote size (%)", opacityLabel = "Starburst mote opacity (%)",
        count = "particleStarburstCount", size = "particleStarburstSize", opacity = "particleStarburstOpacity", maxCount = 30 },
    { group = "ember", countLabel = "Background ember count", sizeLabel = "Background ember size (%)", opacityLabel = "Background ember opacity (%)",
        count = "particleEmberCount", size = "particleEmberSize", opacity = "particleEmberOpacity", maxCount = 200 },
    { group = "sparkle", countLabel = "Ability sparkle count", sizeLabel = "Ability sparkle size (%)", opacityLabel = "Ability sparkle opacity (%)",
        count = "particleSparkleCount", size = "particleSparkleSize", opacity = "particleSparkleOpacity", maxCount = 8 },
}
ns.FRAME_INSET_SETTING = {
    value = "frameInset", valueLabel = "Frame inset (px)", min = 0, max = 100, layout = true,
}
ns.FIREWORK_SETTINGS = {
    size = "fireworkSize", sizeLabel = "Firework size (%)",
    opacity = "fireworkOpacity", opacityLabel = "Firework opacity (%)",
}
ns.EFFECT_OPACITY_SETTINGS = {
    { opacity = "starburstOpacity", opacityLabel = "Starburst opacity (%)", precision = 10 },
    { opacity = "portraitPulseOpacity", opacityLabel = "Portrait pulse opacity (%)", precision = 10 },
    { opacity = "frameEdgeGlowOpacity", opacityLabel = "Frame edge glow opacity (%)", precision = 10 },
}
function ns.GetParticleValue(spec, kind)
    local key = spec[kind]
    local value = tonumber(ns.db and ns.db[key])
    if not value or value ~= value then value = ns.defaults[key] end
    local minimum = spec.min or (kind == "size" and 25 or 0)
    local maximum = spec.max or (kind == "count" and spec.maxCount or (kind == "size" and 400 or 100))
    local precision = spec.precision or 1
    local rounded = math.floor(math.max(minimum, math.min(maximum, value)) * precision + 0.5)
    return spec.precision and rounded / precision or rounded
end

-- Portrait calibration from the worksheet and in-game tuning (22 October 2026).
-- Values: depth, horizontal, vertical, scale %, mask %, viewport %, rotation degrees.
local portraitModelPresets = {
    Human = {
        [2] = { -0.08, 0.08, -0.02, 100, 98, 105, 0 },
        [3] = { -0.06, 0.06, 0, 100, 98, 105, -10 },
    },
    Dwarf = {
        [2] = { -0.12, 0.09, -0.06, 100, 98, 105, 6 },
        [3] = { -0.13, 0.07, -0.03, 100, 98, 105, 0 },
    },
    NightElf = {
        [2] = { -0.06, 0.12, -0.01, 100, 98, 105, 0 },
        [3] = { -0.08, 0.05, 0, 100, 98, 105, 1 },
    },
    Gnome = {
        [2] = { -0.06, 0.1, -0.03, 100, 98, 105, 0 },
        [3] = { -0.04, 0.12, -0.07, 100, 98, 105, -6 },
    },
    Orc = {
        [2] = { -0.31, 0.16, 0.01, 100, 98, 105, 0 },
        [3] = { -0.08, 0.14, -0.05, 100, 98, 105, -6 },
    },
    Scourge = {
        [2] = { -0.03, 0.05, 0, 100, 98, 105, 0 },
        [3] = { -0.23, 0.06, 0.04, 100, 98, 105, 7 },
    },
    Tauren = {
        [2] = { -0.37, 0.41, -0.07, 100, 98, 105, -4 },
        [3] = { -0.13, 0.23, -0.01, 100, 98, 105, -3 },
    },
    Troll = {
        [2] = { -0.05, 0.23, 0.06, 100, 98, 105, -10 },
        [3] = { -0.08, 0.19, 0, 100, 98, 105, -15 },
    },
    Skyborne = {
        [2] = { -0.1, 0.04, 0.03, 100, 98, 105, 9 },
        [3] = { -0.02, -0.02, 0, 100, 98, 105, -3 },
    },

    -- Retail presets are independent so each race can be calibrated separately.
    Haranir = {
        [2] = { -0.06, 0.12, -0.01, 100, 98, 105, 0 },
        [3] = { -0.08, 0.05, 0, 100, 98, 105, 1 },
    },
    Nightborne = {
        [2] = { -0.06, 0.12, -0.01, 100, 98, 105, 0 },
        [3] = { -0.08, 0.05, 0, 100, 98, 105, 1 },
    },
    DarkIronDwarf = {
        [2] = { -0.12, 0.09, -0.06, 100, 98, 105, 6 },
        [3] = { -0.13, 0.07, -0.03, 100, 98, 105, 0 },
    },
    EarthenDwarf = {
        [2] = { -0.12, 0.09, -0.06, 100, 98, 105, 6 },
        [3] = { -0.13, 0.07, -0.03, 100, 98, 105, 0 },
    },
    Mechagnome = {
        [2] = { -0.06, 0.1, -0.03, 100, 98, 105, 0 },
        [3] = { -0.04, 0.1, -0.08, 100, 98, 105, -6 },
    },
    BloodElf = {
        [2] = { -0.1, 0.04, 0.03, 100, 98, 105, 9 },
        [3] = { -0.02, -0.02, 0, 100, 98, 105, -3 },
    },
    VoidElf = {
        [2] = { -0.1, 0.04, 0.03, 100, 98, 105, 9 },
        [3] = { -0.02, -0.02, 0, 100, 98, 105, -3 },
    },
    HighmountainTauren = {
        [2] = { -0.37, 0.41, -0.07, 100, 98, 105, -4 },
        [3] = { -0.13, 0.23, -0.01, 100, 98, 105, -3 },
    },
    MagharOrc = {
        [2] = { -0.31, 0.16, 0.01, 100, 98, 105, 0 },
        [3] = { -0.08, 0.14, -0.05, 100, 98, 105, -6 },
    },
    ZandalariTroll = {
        [2] = { -0.05, 0.23, 0.06, 100, 98, 105, -10 },
        [3] = { -0.08, 0.19, 0, 100, 98, 105, -15 },
    },
    Goblin = {
        [2] = { -0.02, 0.06, 0.04, 100, 98, 105, -6 },
        [3] = { -0.05, 0.17, -0.03, 100, 98, 105, -4 },
    },
    Vulpera = {
        [2] = { -0.08, 0.13, 0.02, 100, 98, 105, 0 },
        [3] = { -0.04, 0.09, 0.01, 100, 98, 105, 0 },
    },
    Draenei = {
        [2] = { -0.26, 0.24, -0.01, 100, 98, 105, 1 },
        [3] = { 0.04, 0.01, -0.01, 100, 98, 105, 0 },
    },
    Worgen = {
        [2] = { -0.21, 0.1, 0, 100, 98, 105, 5 },
        [3] = { -0.18, 0.07, -0.08, 100, 98, 105, 4 },
    },
    Pandaren = {
        [2] = { -0.13, 0.19, -0.01, 100, 98, 105, -3 },
        [3] = { -0.08, 0.02, 0, 100, 98, 105, 6 },
    },
    LightforgedDraenei = {
        [2] = { -0.26, 0.24, -0.01, 100, 98, 105, 1 },
        [3] = { 0.04, 0.01, -0.01, 100, 98, 105, 0 },
    },
    KulTiran = {
        [2] = { -0.22, 0.17, 0, 100, 98, 105, 0 },
        [3] = { 0, 0, 0, 100, 98, 105, 0 },
    },
    Dracthyr = {
        [2] = { 0, 0, 0, 100, 98, 105, 0 },
        [3] = { 0, 0, 0, 100, 98, 105, 0 },
    },
    -- Humanoid forms have their own presets and saved portrait adjustments.
    WorgenHuman = {
        [2] = { -0.08, 0.08, -0.02, 100, 98, 105, 0 },
        [3] = { -0.06, 0.06, 0, 100, 98, 105, -10 },
    },
    DracthyrVisage = {
        [2] = { -0.16, 0.08, 0, 100, 98, 105, 0 },
        [3] = { -0.16, 0.08, 0, 100, 98, 105, 0 },
    },
}
local portraitModelIndexes = {
    portraitModelX = 1, portraitModelY = 2, portraitModelZ = 3,
    portraitModelScale = 4, portraitModelMaskSize = 5,
    portraitModelViewportSize = 6, portraitModelRotation = 7,
}
local portraitRaceIDs = { [1] = "Human", [2] = "Orc", [3] = "Dwarf",
    [4] = "NightElf", [5] = "Scourge", [6] = "Tauren", [7] = "Gnome", [8] = "Troll",
    [9] = "Goblin", [10] = "BloodElf", [11] = "Draenei", [22] = "Worgen",
    [24] = "Pandaren", [25] = "Pandaren", [26] = "Pandaren",
    [27] = "Nightborne", [28] = "HighmountainTauren", [29] = "VoidElf",
    [30] = "LightforgedDraenei", [31] = "ZandalariTroll", [32] = "KulTiran",
    [34] = "DarkIronDwarf", [35] = "Vulpera", [36] = "MagharOrc", [37] = "Mechagnome",
    [52] = "Dracthyr", [70] = "Dracthyr", [84] = "EarthenDwarf", [85] = "EarthenDwarf",
    [86] = "Haranir",
}
local portraitRaceAliases = { Harronir = "Haranir", Earthen = "EarthenDwarf" }
local portraitIdentityReady, portraitIdentity, portraitPreset
local portraitDruidForm = false
local portraitDruidDisplayID, portraitDruidFormID, portraitDruidFormSlot, portraitFormIdentity

local druidPortraitZero = { portraitModelRotation = 0, portraitModelX = 0, portraitModelY = 0, portraitModelZ = 0 }
local druidTreePortrait = { portraitModelRotation = 0, portraitModelX = -.26, portraitModelY = .1, portraitModelZ = .05 }
local druidPortraitDisplays = {
    [145380] = { portraitModelRotation = 0, portraitModelX = -.1, portraitModelY = -.15, portraitModelZ = 0 }, -- Night Elf cat
    [145381] = { portraitModelRotation = 0, portraitModelX = -.1, portraitModelY = -.15, portraitModelZ = 0 }, -- Tauren cat
    [144330] = druidPortraitZero, -- Skyborne cat
    [144331] = { portraitModelRotation = 0, portraitModelX = -.4, portraitModelY = -.6, portraitModelZ = -.1 }, -- Skyborne bear
    [147880] = { portraitModelRotation = 0, portraitModelX = -.3, portraitModelY = .55, portraitModelZ = 0 }, -- Tauren bear
    [147881] = { portraitModelRotation = 0, portraitModelX = -.22, portraitModelY = .29, portraitModelZ = 0 }, -- Night Elf bear
    [864] = druidTreePortrait,
}
-- Retail's default appearances have separate display IDs. Do not extend these
-- aliases to other barber-shop colors or collected forms.
druidPortraitDisplays[29406] = druidPortraitDisplays[145380] -- Night Elf cat
druidPortraitDisplays[892] = druidPortraitDisplays[145380] -- Native Night Elf cat
druidPortraitDisplays[8571] = druidPortraitDisplays[145381] -- Tauren cat
druidPortraitDisplays[29417] = druidPortraitDisplays[147881] -- Night Elf bear
druidPortraitDisplays[2281] = druidPortraitDisplays[147881] -- Native Night Elf bear
druidPortraitDisplays[2289] = druidPortraitDisplays[147880] -- Tauren bear

function ns.GetDruidPortraitTuning(displayID, formID)
    if formID == 2 then return druidTreePortrait end -- Every Tree of Life appearance.
    return druidPortraitDisplays[displayID] or druidPortraitZero
end

function ns.DefaultDruidPortraitSettings(displayID, formID)
    local tuning = ns.CopyValue(ns.GetDruidPortraitTuning(displayID, formID))
    tuning.portraitModelScale = defaults.portraitModelScale
    tuning.portraitModelMaskSize = defaults.portraitModelMaskSize
    tuning.portraitModelViewportSize = defaults.portraitModelViewportSize
    return tuning
end

function ns.ReadPlayerDisplayID()
    if not C_PlayerInfo or type(C_PlayerInfo.GetDisplayID) ~= "function" then return end
    local ok, displayID = pcall(C_PlayerInfo.GetDisplayID)
    if not ok or issecretvalue and issecretvalue(displayID) then return end
    if type(displayID) == "number" and displayID > 0 and displayID < math.huge then return displayID end
end

function ns.GetLiveDruidPortraitDisplayID(nativeOnly)
    if not portraitDruidForm then return end
    return ns.ReadPlayerDisplayID() or not nativeOnly and portraitDruidDisplayID or nil
end

function ns.RefreshDruidPortraitDefaults()
    GnomeLevelUpCharacterDB = type(GnomeLevelUpCharacterDB) == "table" and GnomeLevelUpCharacterDB or {}
    local db = GnomeLevelUpCharacterDB
    local version = tonumber(db.druidPortraitDefaultsVersion) or 0
    if version >= 2 then return end
    local tuning = db.portraitModelTuning
    if type(tuning) == "table" then
        for identity in pairs(tuning) do
            if type(identity) == "string" and identity:match("^Druid:") then
                if version < 1 then tuning[identity] = nil
                else
                    local displayID = tonumber(identity:match("^Druid:retail:[^:]+:[^:]+:[^:]+:(%d+)$"))
                    local saved = tuning[identity]
                    if (displayID == 29406 or displayID == 892 or displayID == 8571 or displayID == 29417 or displayID == 2281 or displayID == 2289) and type(saved) == "table" then
                        saved.portraitModelX, saved.portraitModelY, saved.portraitModelZ, saved.portraitModelRotation = nil, nil, nil, nil
                    end
                end
            end
        end
    end
    -- Defaults are resolved by appearance; later user adjustments remain saved.
    db.druidPortraitDefaultsVersion = 2
end

function ns.RefreshPlayerModelIdentity(displayID)
    ns.RefreshDruidPortraitDefaults()
    local character = GnomeLevelUpCharacterDB
    if (tonumber(character.portraitMaskDefaultsVersion) or 0) < 1 then
        for _, tuning in pairs(type(character.portraitModelTuning) == "table" and character.portraitModelTuning or {}) do
            if type(tuning) == "table" then tuning.portraitModelMaskSize = defaults.portraitModelMaskSize end
        end
        character.portraitMaskDefaultsVersion = 1
    end
    local previousForm = portraitDruidForm
    local previousDisplay, previousFormID = portraitDruidDisplayID, portraitDruidFormID
    local previousSlot, previousFormIdentity = portraitDruidFormSlot, portraitFormIdentity
    local _, classToken = UnitClass("player")
    portraitDruidFormSlot = classToken == "DRUID" and type(GetShapeshiftForm) == "function" and (GetShapeshiftForm() or 0) or 0
    portraitDruidForm = portraitDruidFormSlot > 0
    portraitDruidFormID = portraitDruidForm and GetShapeshiftFormID and GetShapeshiftFormID() or nil
    -- The player API is authoritative. A reused portrait may still report its
    -- previous display while a new model is loading.
    if portraitDruidForm then displayID = ns.ReadPlayerDisplayID() or displayID end
    if not portraitDruidForm or portraitDruidFormID ~= previousFormID or portraitDruidFormSlot ~= previousSlot or portraitDruidForm ~= previousForm then portraitDruidDisplayID = nil end
    if portraitDruidForm and type(displayID) == "number" and displayID > 0 then portraitDruidDisplayID = displayID end
    local name, token, raceID
    if UnitRace then name, token, raceID = UnitRace("player") end
    local sex = UnitSex and UnitSex("player")
    token = portraitRaceAliases[token] or token
    name = portraitRaceAliases[name] or name
    -- Prefer the client token, including custom races, before standard race IDs.
    local race = portraitModelPresets[token] and token
        or (portraitModelPresets[name] and name) or portraitRaceIDs[raceID]
    if (race == "Worgen" or race == "Dracthyr") and C_PlayerInfo
        and type(C_PlayerInfo.GetAlternateFormInfo) == "function" then
        local ok, hasAlternateForm, inAlternateForm = pcall(C_PlayerInfo.GetAlternateFormInfo)
        if ok and hasAlternateForm and inAlternateForm then
            race = race == "Worgen" and "WorgenHuman" or "DracthyrVisage"
        end
    end
    local previousIdentity = portraitIdentity
    portraitPreset = race and portraitModelPresets[race][sex]
    portraitIdentity = portraitPreset and (race .. ":" .. sex) or nil
    portraitFormIdentity = portraitDruidForm and table.concat({"Druid", ns.GetClientFlavor(),
        tostring(token or raceID or "unknown"), tostring(sex), tostring(portraitDruidFormID or portraitDruidFormSlot),
        tostring(portraitDruidDisplayID or "unknown")}, ":") or nil
    portraitIdentityReady = true
    return portraitIdentity ~= previousIdentity or portraitDruidForm ~= previousForm
        or portraitDruidDisplayID ~= previousDisplay or portraitDruidFormID ~= previousFormID
        or portraitFormIdentity ~= previousFormIdentity
end

local function PlayerModelTuning()
    GnomeLevelUpCharacterDB = GnomeLevelUpCharacterDB or {}
    local all = GnomeLevelUpCharacterDB.portraitModelTuning
    if type(all) ~= "table" then all = {};GnomeLevelUpCharacterDB.portraitModelTuning = all end
    local separate = portraitDruidForm and ns.SeparateDruidPortraitSettings()
    local identity = portraitIdentity or "Default"
    if separate then
        local form = portraitDruidFormID or portraitDruidFormSlot
        if form == 8 then form = 5 end -- Bear and Dire Bear share a calibration.
        identity = "DruidForm:" .. ns.GetClientFlavor() .. ":" .. tostring(form)
        if not all[identity] and type(all[portraitFormIdentity]) == "table" then
            all[identity] = ns.CopyValue(all[portraitFormIdentity])
        end
    elseif identity == "Default" and type(all[identity]) ~= "table" then
        -- Capture fallback values once so profile switches cannot change tuning.
        all[identity] = {}
        for key in pairs(portraitModelIndexes) do all[identity][key] = tonumber(ns.db and ns.db[key]) or ns.defaults[key] end
    end
    return all, identity, separate
end

function ns.GetPlayerModelSetting(key)
    if not portraitIdentityReady then ns.RefreshPlayerModelIdentity() end
    local preview = ns.GetPortraitPreviewTuning and ns.GetPortraitPreviewTuning()
    if preview and portraitModelIndexes[key] and preview[key] ~= nil then return preview[key] end
    if portraitModelIndexes[key] then
        local all, identity, separate = PlayerModelTuning()
        local tuning = all[identity]
        local value = type(tuning) == "table" and tonumber(tuning[key])
        if value and value == value and value ~= math.huge and value ~= -math.huge then return value end
        if separate then
            local preset = ns.GetDruidPortraitTuning(portraitDruidDisplayID, portraitDruidFormID)
            return preset[key] ~= nil and preset[key] or ns.defaults[key]
        end
        return portraitPreset and portraitPreset[portraitModelIndexes[key]] or ns.defaults[key]
    end
    return tonumber(ns.db and ns.db[key]) or ns.defaults[key]
end

function ns.GetEffectivePortraitMode()
    local mode = ns.db and ns.db.portraitMode or "class"
    if mode == "player3d" and ns.db.druidForms2D ~= false and portraitDruidForm
        and not (ns.GetPortraitPreviewTuning and ns.GetPortraitPreviewTuning()) then return "player" end
    return mode
end

function ns.GetDruidPortraitState()
    ns.RefreshPlayerModelIdentity()
    return { active = portraitDruidForm, displayID = portraitDruidDisplayID,
        formID = portraitDruidFormID, formSlot = portraitDruidFormSlot, identity = portraitFormIdentity }
end

-- Classic form displays are available without requiring a Druid character.
ns.PORTRAIT_FORM_PREVIEWS = {
    cat = {29406, 8571}, bear = {29417, 2289}, moonkin = {15374, 15375},
    travel = {632, 632}, aquatic = {2428, 2428}, tree = {864, 864},
}
-- Forever 1.60.1.70959: default customization choices, including their skins.
-- ChrCustomizationChoice -> ChrCustomizationElement -> ChrCustomizationDisplayInfo.
ns.FOREVER_PORTRAIT_FORM_PREVIEWS = {
    nightelf = { cat = 145380, bear = 147881, moonkin = 145269, travel = 145290, aquatic = 148716, tree = 864 },
    tauren = { cat = 145381, bear = 147880, moonkin = 145275, travel = 145290, aquatic = 148716, tree = 864 },
    skyborne = { cat = 144330, bear = 144331, moonkin = 144900, travel = 145284, aquatic = 148716, tree = 864 },
}

function ns.SetPlayerModelSetting(key, value)
    if not portraitModelIndexes[key] then return end
    local preview = ns.GetPortraitPreviewTuning and ns.GetPortraitPreviewTuning()
    if preview then preview[key] = value; return end
    ns.RefreshPlayerModelIdentity()
    local all, identity = PlayerModelTuning()
    if type(all[identity]) ~= "table" then all[identity] = {} end
    all[identity][key] = value
end

function ns.ModelSettingsAvailable()
    return ns.GetEffectivePortraitMode() == "player3d"
end

ns.MODEL_SETTINGS = {
    { key = "portraitModelRotation", label = "3D model rotation (degrees)", min = -180, max = 180 },
    { key = "portraitModelX", label = "3D model depth", min = -5, max = 5, step = .01 },
    { key = "portraitModelY", label = "3D model horizontal position", min = -5, max = 5, step = .01 },
    { key = "portraitModelZ", label = "3D model vertical position", min = -5, max = 5, step = .01 },
    { key = "portraitModelScale", label = "3D model scale (%)", min = 25, max = 300 },
    { key = "portraitModelMaskSize", label = "3D mask size (%)", min = 25, max = 300 },
    { key = "portraitModelViewportSize", label = "3D viewport size (%)", min = 25, max = 300 },
}

ns.PORTRAIT_CHOICES = {
    { value = "none", label = "None" },
    { value = "class",  label = "Class icon" },
    { value = "player", label = "Player portrait" },
    { value = "player3d", label = "Player 3D portrait" },
}


ns.STRATA_CHOICES = {
    { value = "BACKGROUND",          label = "Background" },
    { value = "LOW",                 label = "Low" },
    { value = "MEDIUM",              label = "Medium" },
    { value = "HIGH",                label = "High" },
    { value = "DIALOG",              label = "Dialog" },
    { value = "FULLSCREEN",          label = "Fullscreen" },
    { value = "FULLSCREEN_DIALOG",   label = "Fullscreen Dialog" },
    { value = "TOOLTIP",             label = "Tooltip (highest)" },
}

ns.BACKGROUND_MODE_CHOICES = {
    { value = "MODERN", label = "Modern" },
    { value = "CUSTOM", label = "Custom" },
}

ns.BACKGROUND_FILL_CHOICES = {
    { value = "fill",    label = "Fill" },
    { value = "tile",    label = "Tile" },
    { value = "stretch", label = "Stretch" },
}

ns.BACKGROUND_ROTATION_CHOICES = {
    { value = 0, label = "0°" },
    { value = 90, label = "90°" },
    { value = 180, label = "180°" },
    { value = 270, label = "270°" },
}

local function SoundVolume()
    local value = tonumber(ns.db and ns.db.soundVolume) or 1.0
    return math.max(0, math.min(1, value))
end

function ns.CanAdjustSoundVolume()
    if ns.UsesNativeLevelUpSound()
        or not C_Sound or type(C_Sound.PlaySound) ~= "function" then return false end
    local selected = ns.GetLevelUpSoundChoice()
    if selected == "THEME" then
        local sound = GetThemeSound("levelUp")
        return sound ~= nil and sound.soundKit ~= nil and sound.volume ~= 0
    end
    if ns.db.customSoundFile and ns.db.customSoundFile ~= "" then
        local _, soundKit = CustomSoundReference(ns.db.customSoundFile)
        return soundKit == true
    end
    for _, choice in ipairs(ns.SOUND_CHOICES) do
        if choice.value == selected then
            return choice.id ~= nil and not choice.fileID
                and not (choice.retailFileID and ns.GetCurrentFlavor() == "retail")
        end
    end
    return false
end

function ns.SoundSelectionChanged()
    ns.StopPreviewSound()
    ns.ApplyAddonState(false)
    if ns.RefreshSoundOptions then ns.RefreshSoundOptions() end
end

local function SoundFileID(choice)
    if choice.retailFileID and ns.GetCurrentFlavor() == "retail" then return choice.retailFileID end
    return choice.fileID
end

local previewSoundHandle, nativePreviewSoundHandle
function ns.StopPreviewSound()
    if previewSoundHandle and type(StopSound) == "function" then pcall(StopSound, previewSoundHandle) end
    if nativePreviewSoundHandle and nativePreviewSoundHandle ~= previewSoundHandle and type(StopSound) == "function" then
        pcall(StopSound, nativePreviewSoundHandle)
    end
    previewSoundHandle, nativePreviewSoundHandle = nil, nil
end

local function PlayNativePreviewSound()
    ns.SetGnomeLevelUpSoundMuted(false)
    local success, handle = PlaySoundReference(ns.GetNativeLevelUpSoundFileID(), "SFX")
    if success then nativePreviewSoundHandle = handle end
end

function ns.PlayLevelUpSound(force, isLevelUpPreview)
    -- Real level-ups get their native ding from Blizzard. Previews have no event
    -- to trigger it, so reproduce it only when the native sound is unmuted.
    local db = ns.db or {}
    if force or isLevelUpPreview or ns.UsesNativeLevelUpSound() then ns.StopPreviewSound() end
    if ns.UsesNativeLevelUpSound() then
        if ns.SetGnomeLevelUpSoundMuted then ns.SetGnomeLevelUpSoundMuted(false) end
        if isLevelUpPreview then PlayNativePreviewSound() end
        return
    end
    if isLevelUpPreview and db.muteNativeDing == false then PlayNativePreviewSound() end
    if db.playSound == false and not force then return end
    if ns.CanAdjustSoundVolume() and SoundVolume() == 0 then return end

    local function PlaySelectedSound()
        local channel = db.soundChannel or "Master"
        local wanted = ns.GetLevelUpSoundChoice()
        if wanted == "THEME" then return PlayThemeSound(GetThemeSound("levelUp"), channel, SoundVolume()) end
        local sharedName = SharedSoundName(wanted)
        local sharedReference = sharedName and SharedSound(sharedName)
        if sharedReference then
            local ok, success, handle = pcall(PlaySoundReference, sharedReference, channel)
            if ok and success then return success, handle end
        elseif db.customSoundFile and db.customSoundFile ~= "" then
            local reference, soundKit = CustomSoundReference(db.customSoundFile)
            if reference then
                local ok, success, handle = pcall(PlaySoundReference, reference, channel,
                    soundKit and ns.CanAdjustSoundVolume() and SoundVolume() or nil, soundKit)
                if ok and success then return success, handle end
            end
        end

        for _, choice in ipairs(ns.SOUND_CHOICES) do
            if choice.value == wanted then
                local ok, success, handle
                local fileID = SoundFileID(choice)
                if fileID then ok, success, handle = pcall(PlaySoundReference, fileID, channel)
                elseif choice.id then
                    ok, success, handle = pcall(PlaySoundReference, choice.id, channel,
                        ns.CanAdjustSoundVolume() and SoundVolume() or nil, true)
                elseif choice.path then ok, success, handle = pcall(PlaySoundReference, choice.path, channel) end
                if ok and success then return success, handle end
            end
        end
        local defaultChoice = ns.SOUND_CHOICES[1]
        local defaultFileID = SoundFileID(defaultChoice)
        if defaultFileID then return PlaySoundReference(defaultFileID, channel)
        elseif defaultChoice.id then
            return PlaySoundReference(defaultChoice.id, channel, ns.CanAdjustSoundVolume() and SoundVolume() or nil, true)
        end
    end

    local success, handle = PlaySelectedSound()
    if (force or isLevelUpPreview) and success then previewSoundHandle = handle end
end


local animationSoundHandles = {}
local fireworkSoundHandles = {}
local animationSoundLists = {}
function ns.NormalizeAnimationSoundIDs(value)
    if type(value) == "number" then
        if value == value and value >= 0 and value <= 2147483647 and value % 1 == 0 then return value, {value} end
        return
    end
    if type(value) ~= "string" or #value > 1024 then return end
    local ids, text = {}, {}
    for part in (value .. ","):gmatch("(.-),") do
        local digits = part:match("^%s*(%d+)%s*$")
        local id = digits and tonumber(digits)
        if not id or id > 2147483647 then return end
        ids[#ids + 1], text[#text + 1] = id, tostring(id)
    end
    if #ids == 1 then return ids[1], ids end
    for _, id in ipairs(ids) do if id == 0 then return end end
    return table.concat(text, ", "), ids
end

local function AnimationSounds(cue)
    local key = animationSoundKeys[cue]
    local source = ns.db and ns.db[key]
    local cached = animationSoundLists[cue]
    if not cached or cached.source ~= source then
        local value, ids = ns.NormalizeAnimationSoundIDs(source)
        cached = {source = source, value = value or defaults[key] or 0, ids = ids or {0}}
        animationSoundLists[cue] = cached
    end
    return cached
end

function ns.GetAnimationSoundID(cue)
    return AnimationSounds(cue).ids[1]
end

function ns.GetAnimationSoundValue(cue)
    return AnimationSounds(cue).value
end

function ns.SetAnimationSoundID(cue, value)
    local key = animationSoundKeys[cue]
    value = ns.NormalizeAnimationSoundIDs(value)
    if defaults[key] == nil or value == nil then return false end
    ns.StopAnimationSound(cue)
    ns.db[key] = value
    if ns.RefreshSoundOptions then ns.RefreshSoundOptions() end
    return true
end

function ns.StopAnimationSound(cue)
    local handle = animationSoundHandles[cue]
    if handle and type(StopSound) == "function" then pcall(StopSound, handle) end
    animationSoundHandles[cue] = nil
    if cue == "fireworks" then
        for index, fireworkHandle in ipairs(fireworkSoundHandles) do
            if type(StopSound) == "function" then pcall(StopSound, fireworkHandle) end
            fireworkSoundHandles[index] = nil
        end
    end
end

function ns.StopAnimationSounds(keepFadeOut)
    for cue in pairs(animationSoundHandles) do
        if cue ~= "fadeOut" or not keepFadeOut then ns.StopAnimationSound(cue) end
    end
    ns.StopAnimationSound("fireworks")
end

-- Classic Mode is an override; saved per-effect choices resume when it is off.
ns.CLASSIC_FLAIR_SETTINGS = {
    milestoneAnimations = "Milestone Animations", maxLevelCelebration = "Max Level Celebration",
    portraitAnimation = "Portrait pulse and starburst", portraitRingGlint = "Portrait ring glint",
    portraitRingSettle = "Portrait and ring settle", highlightNewAbilities = "Highlight new abilities",
    emphasizeStatGains = "Emphasize stat gains", portraitSparks = "Portrait motes",
    backgroundEmbers = "Background motes", weatherMotes = "Weather motes", frameEdgeGlow = "Frame edge glow",
    dividerReveal = "Reveal dividers", backgroundAnimations = "Background animations",
}
for _, spec in ipairs(ns.EXTRA_EFFECTS) do ns.CLASSIC_FLAIR_SETTINGS[spec.key] = spec.label end

local function GetThemeAnimationSound(cue)
    if ns.db and ns.db.useThemeSounds ~= false then return GetThemeSound(cue) end
end

ns.ANIMATION_VOLUME_SETTINGS = {
    {key="effectSoundVolume", label="Effect volume", cue="starburst"},
    {key="revealSoundVolume", label="Reveal volume", cue="revealNewSkill", isVisible=function()
        return ns.db and (ns.db.clickToRevealAbilities == true or ns.db.mouseoverRevealAbilities == true)
    end},
}
local function AnimationVolumeKey(cue)
    return (cue == "revealNewSkill" or cue == "revealNewRank") and "revealSoundVolume" or "effectSoundVolume"
end
function ns.GetAnimationSoundVolume(cue)
    local key = AnimationVolumeKey(cue)
    return math.max(0, math.min(1, tonumber(ns.db and ns.db[key]) or defaults[key]))
end
-- Playback, previews and slider availability must agree on the selected source.
local function ResolveAnimationSound(cue)
    if not ns.db then return end
    if ns.db.useGLUSounds then
        local override = AnimationSounds(cue)
        if override.ids[1] > 0 then return "override", override.ids end
    end
    local themeSound = GetThemeAnimationSound(cue)
    if themeSound then return "theme", themeSound end
    if ns.db.useGLUSounds and animationSoundDefaults[cue] then return "builtin", animationSoundDefaults[cue] end
end

local function IsAdjustableAnimationSound(kind, sound)
    return sound ~= nil and (kind == "builtin" or kind == "theme" and sound.soundKit ~= nil and sound.volume ~= 0)
end

function ns.GetAnimationSoundVolumeState(cue)
    local group = AnimationVolumeKey(cue)
    local kits, files = false, false
    for _, spec in ipairs(ns.ANIMATION_SOUND_SETTINGS) do
        if AnimationVolumeKey(spec.cue) == group then
            local kind, sound = ResolveAnimationSound(spec.cue)
            if sound then
                if IsAdjustableAnimationSound(kind, sound) then kits = true
                elseif kind == "override" or kind == "theme" and sound.volume ~= 0 then files = true end
            end
        end
    end
    if not kits then return false, files and "files" or "off" end
    if not C_Sound or type(C_Sound.PlaySound) ~= "function" then return false, "client" end
    return true, files and "mixed" or nil
end

function ns.CanAdjustAnimationSoundVolume(cue)
    return (ns.GetAnimationSoundVolumeState(cue))
end
function ns.GetAnimationSoundVolumeLabel(cue)
    local enabled, state = ns.GetAnimationSoundVolumeState(cue)
    if enabled then return string.format("%d%%", math.floor(ns.GetAnimationSoundVolume(cue) * 100 + .5)) end
    return ns.L(state == "off" and "Off" or "Uses game volume")
end

function ns.SetAnimationSoundVolume(cue, value)
    local key = AnimationVolumeKey(cue)
    ns.db[key] = math.max(0, math.min(1, tonumber(value) or defaults[key]))
end

function ns.GetIdleMoteSoundInterval()
    local kind, sound = ResolveAnimationSound("idleMotes")
    if not sound then return end
    if kind == "override" then return 2 end
    if kind == "theme" and sound.volume ~= 0 then return sound.loopSeconds end
end

local function PlaySelectedAnimationSound(cue)
    local kind, sound = ResolveAnimationSound(cue)
    if not sound then return false end
    local channel = ns.db.soundChannel or "Master"
    if kind == "override" then
        return PlaySoundReference(sound[#sound > 1 and math.random(#sound) or 1], channel)
    elseif kind == "theme" then
        return PlayThemeSound(sound, channel, ns.GetAnimationSoundVolume(cue))
    elseif kind == "builtin" then
        local kits = sound.soundKits
        return PlaySoundReference(kits[#kits > 1 and math.random(#kits) or 1], channel, ns.GetAnimationSoundVolume(cue), true)
    end
end

function ns.PreviewAnimationSoundVolume(cue)
    if not ns.CanAdjustAnimationSoundVolume(cue) then return end
    local selected = cue
    local kind, sound = ResolveAnimationSound(cue)
    -- A mixed group previews a source the slider can actually adjust.
    if not IsAdjustableAnimationSound(kind, sound) then
        for _, spec in ipairs(ns.ANIMATION_SOUND_SETTINGS) do
            if AnimationVolumeKey(spec.cue) == AnimationVolumeKey(cue) then
                kind, sound = ResolveAnimationSound(spec.cue)
                if IsAdjustableAnimationSound(kind, sound) then selected = spec.cue; break end
            end
        end
    end
    ns.StopAnimationSound(selected)
    local ok, success, handle = pcall(PlaySelectedAnimationSound, selected)
    if ok and success then animationSoundHandles[selected] = handle end
end

function ns.PlayAnimationSound(cue)
    if not ns.db or ns.db.enabled == false then return end
    if cue ~= "fadeIn" and cue ~= "fadeOut" and not ns.DecorativeAnimationsEnabled() then return end
    if cue ~= "fireworks" then ns.StopAnimationSound(cue) end
    local ok, success, handle = pcall(PlaySelectedAnimationSound, cue)
    if not ok or not success then return end
    if cue == "fireworks" then fireworkSoundHandles[#fireworkSoundHandles + 1] = handle
    else animationSoundHandles[cue] = handle end
end

local function AddPreviewEntries(target, source, limit)
    for _, entry in ipairs(source or {}) do
        if #target >= limit then break end
        local copy = {}
        for key, value in pairs(entry) do copy[key] = value end
        target[#target + 1] = copy
    end
end

local function SetPreviewIcons(abilities)
    local query = C_Spell and C_Spell.GetSpellTexture or rawget(_G, "GetSpellTexture")
    local texture
    if type(query) == "function" then
        local ok, result = pcall(query, 11362) -- Teleport to Gnomeregan.
        if ok then texture = result end
    end
    for _, ability in ipairs(abilities) do
        ability.icon = texture or "Interface\\Icons\\INV_Misc_QuestionMark"
    end
end

local function BuildPreviewAbilityExamples()
    local previewCost = 1337 * 10000
    local abilities = {
        { id = 11362, name = "Teleport to Gnomeregan", cost = previewCost, trainingRank = 1, isNewAbility = true, preview = true },
        { id = 432423, name = "Gnomeregan Smash", cost = previewCost, trainingRank = 2, isNewAbility = false, preview = true },
        { id = 1459, name = "Arcane Intellect", cost = previewCost, trainingRank = 1, isNewAbility = true, preview = true },
    }
    if ns.GetCurrentFlavor() == "retail" then
        abilities[1].id, abilities[2].id = 463715, 463551
        abilities[3].id = 463707
        for _, ability in ipairs(abilities) do
            ability.trainingRank, ability.isNewAbility = nil, true
            local name
            if C_Spell and type(C_Spell.GetSpellName) == "function" then
                local ok, value = pcall(C_Spell.GetSpellName, ability.id)
                if ok then name = value end
            end
            if not name and C_Spell and type(C_Spell.GetSpellInfo) == "function" then
                local ok, info = pcall(C_Spell.GetSpellInfo, ability.id)
                if ok and info then name = info.name end
            end
            ability.name = name or ("Spell " .. ability.id)
        end
    end
    return abilities
end

local function BuildDebugAbilityPreview(currentLevel, limit)
    if limit == 0 then return {} end
    local previewCost = 1337 * 10000
    local abilities = BuildPreviewAbilityExamples()
    for i = #abilities, limit + 1, -1 do abilities[i] = nil end
    local availableAbilities = {}
    local flavor = ns.GetCurrentFlavor and ns.GetCurrentFlavor() or "forever"
    if flavor == "retail" and ns.GetRetailUnlearnedSpells then
        availableAbilities = ns.GetRetailUnlearnedSpells(currentLevel) or {}
    elseif ns.GetAllTrainableUpToLevel then
        availableAbilities = ns.GetAllTrainableUpToLevel(currentLevel) or {}
    end
    AddPreviewEntries(abilities, availableAbilities, limit)
    for _, ability in ipairs(abilities) do
        ability.cost = previewCost
    end
    local placeholder = 1
    while #abilities < limit do
        abilities[#abilities + 1] = {
            name = string.format("Test Ability %02d", placeholder),
            icon = "Interface\\Icons\\INV_Misc_QuestionMark",
            cost = previewCost,
            preview = true,
            isNewAbility = flavor == "retail" or nil,
        }
        placeholder = placeholder + 1
    end
    return abilities
end

local function BuildDebugGrimoirePreview(limit)
    local previewCost = 1337 * 10000
    local grimoires = {}
    for _, grimoire in ipairs(ns.WarlockPetGrimoires or {}) do
        if #grimoires >= limit then break end
        local name = grimoire.spellName
        if grimoire.rank then name = name .. " (Rank " .. grimoire.rank .. ")" end
        grimoires[#grimoires + 1] = {
            name = name,
            icon = grimoire.icon,
            cost = previewCost,
            itemID = grimoire.itemID,
            kind = "warlockPet",
            trainingRank = grimoire.rank,
            isNewAbility = grimoire.rank == nil or grimoire.rank == 1,
            preview = true,
        }
    end
    for _, grimoire in ipairs(grimoires) do
        grimoire.cost = previewCost
    end
    local placeholder = 1
    while #grimoires < limit do
        grimoires[#grimoires + 1] = {
            name = string.format("Test Grimoire %02d", placeholder),
            icon = 133738,
            cost = previewCost,
            preview = true,
        }
        placeholder = placeholder + 1
    end
    return grimoires
end

function ns.GetLevelCap()
    if ns.GetCurrentFlavor() == "forever" then return 60 end
    for _, name in ipairs({ "GetMaxLevelForPlayerExpansion", "GetMaxPlayerLevel" }) do
        local query = rawget(_G, name)
        if type(query) == "function" then
            local ok, level = pcall(query)
            if ok and type(level) == "number" and level > 0 and level < math.huge then return math.floor(level) end
        end
    end
    return nil
end

local function BuildPreviewStatChanges(maxLevelPreview)
    local previewStats = {
        { name = STRENGTH or "Strength", old = 20, new = 23 },
        { name = STAMINA or "Stamina", old = 22, new = 27 },
        { name = INTELLECT or "Intellect", old = 15, new = 17 },
        { name = _G["AGILITY"] or "Agility", old = 18, new = 19 },
        { name = _G["SPIRIT"] or "Spirit", old = 16, new = 18 },
        { name = _G["HEALTH"] or "Health", old = 200, new = 217, kind = "health" },
    }
    if ns.PlayerUsesMana() then
        previewStats[#previewStats+1] = { name = _G["MANA"] or "Mana", old = 150, new = 170, kind = "mana" }
    end
    if maxLevelPreview then
        previewStats = ns.BuildMaxLevelPreviewStats()
    elseif ns.previewStatRange then
        -- Use the no-argument RNG: integer bounds can overflow on Lua 5.1.
        local function RandomTotal(low, high)
            if high <= low then return high end
            local span = high - low
            return low + math.min(span, math.floor(math.random() * (span + 1)))
        end
        for index, stat in ipairs(previewStats) do
            if index == 1 then -- Strength is the exact reference row.
                stat.old, stat.new = ns.previewStatRange.old, ns.previewStatRange.new
            else
                stat.old = RandomTotal(1, ns.previewStatRange.old)
                stat.new = RandomTotal(math.max(1, stat.old), ns.previewStatRange.new)
            end
        end
    end
    return previewStats
end

function ns.PreviewLevelUp(debugSkills, milestoneLevel, maxLevelPreview, abilityCount, paceScenario, rangeStart, portraitTest, weatherTest, previewLevel, recordScope)
    EnsureDatabase()
    local currentLevel = maxLevelPreview and ns.GetLevelCap() or milestoneLevel or previewLevel or UnitLevel("player")
    local forever = ns.GetCurrentFlavor() == "forever"

    local trainerAbilities = {}
    if previewLevel then
        if ns.NewAbilitiesEnabled() then
            trainerAbilities = forever and ns.GetTrainerAbilitiesForLevel(currentLevel)
                or ns.GetRetailTimelineSpells(currentLevel, currentLevel)
        end
    elseif debugSkills or abilityCount then
        trainerAbilities = BuildDebugAbilityPreview(currentLevel, abilityCount or 15)
    else
        -- Trainer data may be empty before the first visit.
        trainerAbilities = BuildPreviewAbilityExamples()
    end

    local unlearnedWeaponSkills = abilityCount == 0 and {} or ns.GetUnlearnedWeaponSkills(currentLevel)
    local _, classToken = UnitClass("player")
    local warlockPetAbilities = {}
    if previewLevel then
        if forever and ns.GetUnlearnedWarlockPetAbilities then
            warlockPetAbilities = ns.GetUnlearnedWarlockPetAbilities(currentLevel)
        end
    elseif forever and debugSkills and abilityCount ~= 0 then
        warlockPetAbilities = BuildDebugGrimoirePreview(15)
    elseif forever and classToken == "WARLOCK" and abilityCount ~= 0 then
        warlockPetAbilities[1] = {
            name = "Firebolt (Rank 2)",
            icon = 133738,
            cost = 1337 * 10000,
            itemID = 16302,
            kind = "warlockPet",
            trainingRank = 2,
            isNewAbility = false,
            preview = true,
        }
    end
    if not previewLevel then SetPreviewIcons(trainerAbilities) end
    if ns.SuppressBlizzardBanner then ns.SuppressBlizzardBanner() end
    local previewStats = BuildPreviewStatChanges(maxLevelPreview)
    local seconds = (not previewLevel or maxLevelPreview) and ns.GetCurrentLevelPlayedTime
        and ns.GetCurrentLevelPlayedTime() or nil
    if maxLevelPreview and not seconds then seconds = 110 end
    local previous
    if paceScenario then
        seconds = 110
        previous = paceScenario == "slower" and 90 or (paceScenario == "best" or paceScenario == "guild") and 140 or nil
    end
    local recordPreview
    if paceScenario == "totalpersonal" or paceScenario == "totalguild" or paceScenario == "totalboth" then
        local total = ns.GetTimeToMaxLevel() or (3 * 86400 + 4 * 3600 + 15 * 60)
        recordPreview = {}
        if recordScope ~= "level" then
            recordPreview.total = { seconds = total, previous = total + 3600,
                guild = paceScenario ~= "totalpersonal", personal = paceScenario ~= "totalguild" }
        end
        if recordScope == "level" or recordScope == "all" then
            recordPreview.finalInterval = { seconds = 110, previous = 140,
                guild = paceScenario ~= "totalpersonal", personal = paceScenario ~= "totalguild" }
        end
    end
    local secondaryStats = ns.db.showSecondaryStats and ns.BuildSecondaryPreviewStats() or nil
    if secondaryStats and #secondaryStats > 1 and (debugSkills or milestoneLevel or maxLevelPreview
        or abilityCount or paceScenario or portraitTest or weatherTest or previewLevel) then
        local count = math.random(1, #secondaryStats)
        while #secondaryStats > count do table.remove(secondaryStats, math.random(1, #secondaryStats)) end
    end
    ns.ShowLevelUp(currentLevel, previewStats, trainerAbilities, unlearnedWeaponSkills, seconds, warlockPetAbilities,
        true, milestoneLevel ~= nil or maxLevelPreview == true or previewLevel ~= nil,
        previous, maxLevelPreview, recordPreview or paceScenario ~= nil,
        rangeStart, secondaryStats, nil, portraitTest, weatherTest, previewLevel ~= nil,
        paceScenario == "guild" and { previous = 140, seconds = 110 } or nil)
    if ns.QueueBlizzardSuppression then ns.QueueBlizzardSuppression() end
end


local frame = CreateFrame("Frame")
ns.eventFrame = frame

-- Wait until the loading screen has released the UI before opening setup.
-- A newer world/loading event supersedes an older queued check.
local setupCheckToken = 0
local setupLoading = true

local function QueueFirstTimeSetup()
    setupCheckToken = setupCheckToken + 1
    if ns.db and ns.db.firstTimeSetupCompleted then return end
    local token = setupCheckToken
    local function check()
        if token ~= setupCheckToken or setupLoading then return end
        if ns.ShowFirstTimeSetupIfNeeded then ns.ShowFirstTimeSetupIfNeeded() end
    end
    if C_Timer and C_Timer.After then C_Timer.After(1, check) else check() end
end

frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("LOADING_SCREEN_ENABLED")
frame:RegisterEvent("LOADING_SCREEN_DISABLED")
frame:RegisterEvent("PLAYER_LEVEL_UP")
frame:RegisterEvent("SCREENSHOT_SUCCEEDED")
frame:RegisterEvent("SCREENSHOT_FAILED")

frame:SetScript("OnEvent", function(self, event, ...)
    if event == "ADDON_LOADED" then
        local loadedAddon = ...
        if loadedAddon == ADDON_NAME then
            InitDB()
            if ns.InitializeProfiles then ns.InitializeProfiles() end
            ns.SetLocale(ns.db.language)
            if ns.RefreshLocalizedPopupText then ns.RefreshLocalizedPopupText() end
            if ns.InitializeOptions then ns.InitializeOptions() end
            ns.ApplyAddonState(true)
            if ns.MergeSavedTrainerData then
                ns.MergeSavedTrainerData()
            end
            PrintStartupInstructions()
            if ns.ApplyBackgroundOpacity then
                ns.ApplyBackgroundOpacity(ns.db.bgOpacity)
            end
            if ns.ApplyFont then
                ns.ApplyFont(ns.db.customFontPath)
            end
            if ns.SyncClassColors then
                ns.SyncClassColors()
            elseif ns.ApplyColors then
                ns.ApplyColors()
            end
            if ns.ApplyFrameStrata then
                ns.ApplyFrameStrata(ns.db.frameStrata)
            end
            if ns.ApplyFrameLock then ns.ApplyFrameLock(ns.db.lockFramePosition) end
            if ns.ApplyClickThrough then ns.ApplyClickThrough(ns.db.clickThrough) end
        end
    elseif event == "PLAYER_LOGIN" then
        EnsureDatabase()
        QueueFirstTimeSetup()
        ns.ApplyAddonState(false)
        if ns.SyncClassColors then ns.SyncClassColors() elseif ns.ApplyColors then ns.ApplyColors() end
        if ns.RefreshBaseline then
            ns.RefreshBaseline()
        end
        if ns.GetTrainerCatalogIndex and #ns.GetTrainerCatalogIndex() > 0
            and ns.MarkKnownTrainerSkills and ns.SnapshotSpellBook then
            ns.MarkKnownTrainerSkills(ns.SnapshotSpellBook())
        end
    elseif event == "LOADING_SCREEN_ENABLED" then
        setupLoading = true
        setupCheckToken = setupCheckToken + 1
    elseif event == "LOADING_SCREEN_DISABLED" then
        setupLoading = false
        QueueFirstTimeSetup()
    elseif event == "PLAYER_REGEN_ENABLED" then
        QueueFirstTimeSetup()
    elseif event == "PLAYER_ENTERING_WORLD" then
        QueueFirstTimeSetup()
        ns.ApplyAddonState(false)
        if ns.SyncClassColors then ns.SyncClassColors() elseif ns.ApplyColors then ns.ApplyColors() end
    elseif event == "PLAYER_LEVEL_UP" then
        if ns.HandleLevelUp then
            ns.HandleLevelUp(...)
        end
    elseif event == "SCREENSHOT_SUCCEEDED" or event == "SCREENSHOT_FAILED" then
        if ns.HandleLevelUpScreenshotResult then ns.HandleLevelUpScreenshotResult(event == "SCREENSHOT_SUCCEEDED") end
    end
end)


local function PrintSettingStatus(label, enabled)
    print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L(label) .. ": " .. ns.L(enabled and "On" or "Off"))
end

SLASH_GNOMELEVELUP1 = "/glu"
SlashCmdList["GNOMELEVELUP"] = function(msg)
    EnsureDatabase()
    msg = (msg or ""):lower()
    msg = msg:match("^%s*(.-)%s*$") -- trim

    if msg == "firsttime" then
        if ns.OpenFirstTimeSetup then ns.OpenFirstTimeSetup() end
    elseif msg == "controlleroptions" then
        if ns.ToggleControllerOptions then ns.ToggleControllerOptions(true, true) end
    elseif msg == "debugskills" then
        ns.PreviewLevelUp(true)
    elseif msg == "testlevels" or msg:match("^testlevels%s") then
        if not ns.IsDebugEnabled() then
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Enable debug commands") .. ": /glu debug on")
            return
        end
        local fromText, toText, countText = msg:match("^testlevels%s+(%d+)%s+(%d+)%s*(%d*)$")
        local from, to, count = tonumber(fromText), tonumber(toText), tonumber(countText) or 3
        local cap = ns.GetLevelCap() or 90
        if from and to and from >= 1 and to >= from + 2 and to <= cap and count >= 1 and count <= 30 then
            ns.PreviewLevelUp(false, to, to == cap, count, nil, from)
        else
            print("|cff3fe0ffGnomeLevelUp|r: /glu testlevels <from> <to> [1-30]")
        end
    elseif msg == "debugtime" or msg:match("^debugtime%s") then
        if not ns.IsDebugEnabled() then
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Enable debug commands") .. ": /glu debug on")
            return
        end
        local scenario = msg:match("^debugtime%s+(%a+)$")
        if scenario == "new" or scenario == "slower" or scenario == "best" or scenario == "guild" then
            ns.PreviewLevelUp(false, nil, nil, 3, scenario)
        else
            print("|cff3fe0ffGnomeLevelUp|r: /glu debugtime <new|slower|best|guild>")
        end
    elseif msg == "debugportrait" or msg:match("^debugportrait%s") then
        local scenario, variant = msg:match("^debugportrait%s+(%a+)%s*(%a*)$")
        if variant == "" then variant = nil end
        local form = ns.PORTRAIT_FORM_PREVIEWS[scenario]
        if not ns.IsDebugEnabled() then
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Enable debug commands") .. ": /glu debug on")
        elseif scenario == "info" and not variant then
            ns.PrintPortraitDiagnostics()
        elseif variant and (not form or not ns.FOREVER_PORTRAIT_FORM_PREVIEWS[variant])
            or not form and scenario ~= "delay" and scenario ~= "fail" and scenario ~= "unmasked" then
            print("|cff3fe0ffGnomeLevelUp|r: /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren]")
        elseif ns.db.portraitMode ~= "player3d" then
            print("|cff3fe0ffGnomeLevelUp|r: /glu debugportrait <delay|fail|unmasked> (" .. ns.L("Portrait") .. ": " .. ns.L("Player 3D portrait") .. ")")
        else
            if form then
                local faction = UnitFactionGroup and UnitFactionGroup("player")
                local _, race = UnitRace("player")
                variant = variant or (race == "Skyborne" and "skyborne" or race == "NightElf" and "nightelf"
                    or race == "Tauren" and "tauren" or faction == "Horde" and "tauren" or "nightelf")
                if variant == "skyborne" and ns.GetCurrentFlavor() ~= "forever" then
                    print("|cff3fe0ffGnomeLevelUp|r: Skyborne portrait previews require WoW Forever.")
                    return
                end
                local displayID = ns.GetCurrentFlavor() == "forever" and ns.FOREVER_PORTRAIT_FORM_PREVIEWS[variant][scenario]
                    or form[variant == "tauren" and 2 or 1]
                scenario = { displayID = displayID, druidForm = true }
            end
            ns.PreviewLevelUp(false, nil, nil, 3, nil, nil, scenario)
        end
    elseif msg == "debugweather" or msg:match("^debugweather%s") then
        if not ns.IsDebugEnabled() then
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Enable debug commands") .. ": /glu debug on")
            return
        end
        local kind, intensity = msg:match("^debugweather%s+([0-4])%s+(%S+)$")
        intensity = tonumber(intensity)
        if not kind or not intensity or not (intensity >= 0 and intensity <= 1) then
            print("|cff3fe0ffGnomeLevelUp|r: /glu debugweather <0-4> <0-1>")
        else
            ns.PreviewLevelUp(false, nil, nil, 3, nil, nil, nil, { type = tonumber(kind), intensity = intensity })
        end
    elseif msg == "debugmilestone" or msg:match("^debugmilestone%s") then
        if not ns.IsDebugEnabled() then
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Enable debug commands") .. ": /glu debug on")
            return
        end
        local interval = tonumber(msg:match("^debugmilestone%s+(%d+)$"))
        if msg == "debugmilestone reset" then
            ns.db.debugMilestoneInterval = nil
        elseif IsDebugMilestoneInterval(interval) then
            ns.db.debugMilestoneInterval = interval
        else
            print("|cff3fe0ffGnomeLevelUp|r: /glu debugmilestone <1-1000> or /glu debugmilestone reset")
            return
        end
        if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
        print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Milestone interval") .. ": " .. ns.GetMilestoneInterval())
    elseif msg == "debugstats" or msg:match("^debugstats%s") then
        if not ns.IsDebugEnabled() then
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Enable debug commands") .. ": /glu debug on")
            return
        end
        local oldText, newText = msg:match("^debugstats%s+(%d+)%s+(%d+)$")
        local old, new = tonumber(oldText), tonumber(newText)
        if msg == "debugstats reset" then
            ns.previewStatRange = nil
            ns.PreviewLevelUp()
        elseif old and new and old >= 0 and new >= old and new <= 9007199254740991 then
            ns.previewStatRange = { old = old, new = new }
            ns.PreviewLevelUp()
        else
            print("|cff3fe0ffGnomeLevelUp|r: /glu debugstats <old total> <new total> or /glu debugstats reset (0–9007199254740991).")
        end
    elseif msg == "resettimers" then
        ns.ResetLevelTimers()
        print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Recorded level timers and best times reset for this character."))
    elseif msg == "test" or msg:match("^test%s") then
        local count = msg == "test" and 3 or tonumber(msg:match("^test%s+count%s+(%d+)$"))
        local levelText, record, recordScope = msg:match("^test%s+(%d+)%s*(%a*)%s*(%a*)$")
        local level = tonumber(levelText)
        if record == "" then record = nil end
        if recordScope == "" then recordScope = nil end
        local cap = level and ns.GetLevelCap()
        if record then
            if not ns.IsDebugEnabled() then
                print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Enable debug commands") .. ": /glu debug on")
                return
            end
            if level ~= cap or (record ~= "personal" and record ~= "best" and record ~= "guild" and record ~= "both")
                or recordScope and recordScope ~= "level" and recordScope ~= "all" then
                print("|cff3fe0ffGnomeLevelUp|r: /glu test <max level> <personal|guild|both> [level|all]")
                return
            end
        end
        if count and count >= 1 and count <= 30 then
            ns.PreviewLevelUp(false, nil, nil, count)
        elseif level and level >= 1 and level <= (cap or 1000) then
            local maxLevelPreview = level == cap
            if maxLevelPreview then ns.RequestLevelPlayedTime() end
            local scenario = record and (record == "guild" and "totalguild" or record == "both" and "totalboth" or "totalpersonal") or nil
            ns.PreviewLevelUp(false, nil, maxLevelPreview, nil, scenario, nil, nil, nil, level, recordScope)
        else
            print("|cff3fe0ffGnomeLevelUp|r: /glu test [level] | /glu test count <1-30>")
        end
    elseif msg == "sound" then
        ns.db.playSound = not ns.db.playSound
        ns.SoundSelectionChanged()
        PrintSettingStatus("Play sound on level up", ns.db.playSound)
    elseif msg:match("^duration") then
        local n = tonumber(msg:match("(%d+)"))
        if n then
            ns.db.duration = math.max(1, math.min(60, n))
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Duration set to %ds.", ns.db.duration))
        else
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Current duration is %ds. Use /glu duration <seconds>.", ns.db.duration or 7))
        end
    elseif msg:match("^flavor") or msg:match("^mode") then
        local choice = msg:match("%s+(%a+)")
        if choice == "retail" or choice == "forever" or choice == "auto" then
            ns.db.forceFlavor = choice
            if ns.InvalidateTrainerIndex then ns.InvalidateTrainerIndex() end
            ns.ApplyAddonState(false)
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Mode set to %s (currently resolves to \"%s\").", choice, ns.GetCurrentFlavor()))
        else
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Current mode is \"%s\" (resolves to \"%s\"). Use /glu mode <retail|forever|auto>.",
                ns.db.forceFlavor or "auto", ns.GetCurrentFlavor()))
        end
    elseif msg == "scan" then
        ns.db.autoScanTrainers = not ns.db.autoScanTrainers
        PrintSettingStatus("Automatically save trainer data", ns.db.autoScanTrainers)
    elseif msg:match("^scanprof") then
        ns.db.scanProfessionTrainers = not ns.db.scanProfessionTrainers
        if ns.InvalidateTrainerIndex then ns.InvalidateTrainerIndex() end
        PrintSettingStatus("Include profession trainers", ns.db.scanProfessionTrainers)
    elseif msg == "trainerreport" then
        if ns.OpenTrainerReport then ns.OpenTrainerReport() end
    elseif msg == "trainerreport clear" then
        if ns.ClearTrainerReports then ns.ClearTrainerReports() end
        print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Trainer reports cleared."))
    elseif msg == "cleartraining" then
        if ns.ClearScannedTrainerData then
            ns.ClearScannedTrainerData()
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Cleared all scanned trainer data. Visit a trainer again to re-scan it."))
        end
    elseif msg:match("^bgtest") then
        local fileName = msg:match("^bgtest%s+(.+)$")
        if ns.SetOptionsWatermarkTest then
            ns.SetOptionsWatermarkTest(fileName)
        end
    elseif msg == "debug" or msg:match("^debug%s+") then
        local value = msg:match("^debug%s+(%a+)$")
        if value == "on" then
            ns.db.debugEnabled = true
        elseif value == "off" then
            ns.db.debugEnabled = false
        else
            ns.db.debugEnabled = not ns.db.debugEnabled
        end
        if ns.QueueOptionsRefresh then ns.QueueOptionsRefresh() end
        PrintSettingStatus("Enable debug commands", ns.db.debugEnabled)
    elseif msg == "memory" then
        ns.PrintMemoryUsage()
    elseif msg == "debugreport" then
        ns.OpenDebugReport()
    elseif msg == "perf on" or msg == "performance on" or msg == "perf off" or msg == "performance off" then
        ns.SetPerformanceProfiling(msg:match(" on$") ~= nil)
        print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L(ns.IsPerformanceProfilingEnabled()
            and "Performance profiling enabled." or "Performance profiling disabled."))
    elseif msg == "perf reset" or msg == "performance reset" then
        if ns.ResetPerformanceDiagnostics then ns.ResetPerformanceDiagnostics() end
        print("|cff3fe0ffGnomeLevelUp|r: performance counters reset")
    elseif msg == "perf" or msg == "performance" then
        if ns.PrintPerformanceDiagnostics then ns.PrintPerformanceDiagnostics() end
    elseif msg == "dumptraining" then
        if not ns.IsDebugEnabled() then
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Enable debug commands") .. ": /glu debug on")
        elseif ns.DumpTrainerData then
            ns.DumpTrainerData()
        end
    elseif msg == "dumpskills" then
        if ns.DumpWeaponSkills then ns.DumpWeaponSkills() end
    elseif msg == "testtrainer" then
        if not ns.IsDebugEnabled() then
            print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Enable debug commands") .. ": /glu debug on")
        elseif ns.TestTrainerList then
            ns.TestTrainerList()
        end
    elseif msg == "combat" then
        ns.db.waitForCombatEnd = not ns.db.waitForCombatEnd
        PrintSettingStatus("Don't show until combat ends", ns.db.waitForCombatEnd)
    elseif msg == "options" or msg == "config" then
        if ns.ToggleOptions then
            ns.ToggleOptions()
        end
    else
        print("|cff3fe0ffGnomeLevelUp|r: " .. ns.L("Commands:"))
        print(ns.L("  /glu test [level] - preview a level-up, with milestone or max-level effects when applicable"))
        print(ns.L("  /glu test count <1-30> - preview a chosen number of sample abilities"))
        print(ns.L("  /glu test <max level> <personal|guild|both> [level|all] - preview full-run/final-level records (debug mode)"))
        print(ns.L("  /glu testlevels <from> <to> [1-30] - preview combined level gains (debug mode)"))
        print(ns.L("  /glu options       - open the settings page (also under Options > AddOns)"))
        print(ns.L("  /glu sound         - toggle the level-up sound"))
        print(ns.L("  /glu duration N    - set how long the screen stays up (seconds)"))
        print(ns.L("  /glu mode <x>      - use retail/forever training data, or auto-detect"))
        print(ns.L("  /glu scan          - toggle auto-saving trainer data when you visit a trainer"))
        print(ns.L("  /glu scanprof      - toggle including profession trainers in that scan"))
        print(ns.L("  /glu trainerreport - export observed trainer catalogue changes"))
        print(ns.L("  /glu trainerreport clear - clear saved change reports"))
        print(ns.L("  /glu cleartraining - wipe all scanned trainer data (fixes old bad/duplicate entries)"))
        print(ns.L("  /glu debug [on|off] - enable or disable debug commands (off by default)"))
        print(ns.L("  /glu dumptraining - print cached skills and learned status"))
        print(ns.L("  /glu dumpskills    - print Skills-tab, equipped, and trainable weapon data"))
        print(ns.L("  /glu testtrainer   - print the current unlearned skill list"))
        print(ns.L("  /glu debugtime <new|slower|best|guild> - preview personal or guild time records (debug mode)"))
        print(ns.L("  /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren] - test 3D portraits and Druid forms (debug mode)"))
        print(ns.L("  /glu debugstats <old> <new> | reset - exact Strength totals, randomized remaining stats (debug mode)"))
        print(ns.L("  /glu debugmilestone <1-1000> | reset - save a custom milestone interval (active in debug mode)"))
        print(ns.L("  /glu debugweather <0-4> <0-1> - preview rain (1), snow (2), sandstorm (3), or no effect (0 and 4) in debug mode"))
        print(ns.L("  /glu resettimers - clear this character's recorded level timers and best times"))
        print(ns.L("  /glu memory        - print current addon memory usage"))
        print(ns.L("  /glu debugreport   - open a copyable report of recent addon errors"))
        print(ns.L("  /glu perf on|off   - start or stop performance profiling (off after reload)"))
        print(ns.L("  /glu perf          - print recorded performance diagnostics"))
        print(ns.L("  /glu perf reset    - clear performance counters"))
        print(ns.L("  /glu combat        - toggle waiting for combat to end before showing"))
    end
end
