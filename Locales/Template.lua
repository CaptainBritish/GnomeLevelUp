-- GnomeLevelUp translation template: every UI string, in English.
--
-- This file is NOT loaded by the addon. To start a translation:
--   1. Copy it to Locales\<code>.lua, for example Locales\plPL.lua.
--   2. Replace every "xxXX" below with the WoW locale code.
--   3. Translate the text on the RIGHT of each "=" only. The text in [brackets]
--      is the lookup key and must stay exactly as it is.
--   4. Keep %s, %d, %02d and other format arguments, and \n line breaks,
--      in the same order. Leave slash commands such as /glu untranslated.
--   5. For a brand-new language, also add it to ENABLED_LOCALES and
--      LANGUAGE_NAMES in Locals.lua, and list the file in GnomeLevelUp.toc
--      between Locals.lua and Locales\Init.lua.
-- A missing line falls back to English. See LOCALIZATION.md for conventions.
--
-- When adding a UI string, add it here as well as to every language file.

local _, ns = ...
local RegisterLocaleBuilder = ns.RegisterLocaleBuilder

RegisterLocaleBuilder("enUS", function() return {
    ["Reset tab"] = "Reset tab",
    ["Reset All"] = "Reset All",
    ["Reset %s"] = "Reset %s",
    ["This tab has no settings to reset."] = "This tab has no settings to reset.",
    ["Search"] = "Search",
    ["Reset this tab"] = "Reset this tab",
    ["No matching options."] = "No matching options.",
    ["Clear the search to reset a tab."] = "Clear the search to reset a tab.",
    ["Restore this tab's defaults. Saved sounds, profiles, trainer data and recorded times are kept."] = "Restore this tab's defaults. Saved sounds, profiles, trainer data and recorded times are kept.",
    ["%s (recommended for gamepad)"] = "%s (recommended for gamepad)",
    ["%s hue"] = "%s hue",
    ["%s rotation"] = "%s rotation",
    ["A to clear"] = "A to clear",
    ["A to play"] = "A to play",
    ["A to preview"] = "A to preview",
    ["A to print"] = "A to print",
    ["A to reset"] = "A to reset",
    ["A trainer rescan is required."] = "A trainer rescan is required.",
    ["Abilities"] = "Abilities",
    ["Abilities header"] = "Abilities header",
    ["Ability icon border"] = "Ability icon border",
    ["Adjust"] = "Adjust",
    ["Alarm Clock"] = "Alarm Clock",
    ["Alliance"] = "Alliance",
    ["Alliance ring"] = "Alliance ring",
    ["Allow click-through"] = "Allow click-through",
    ["Alternate"] = "Alternate",
    ["Ambience"] = "Ambience",
    ["Animation"] = "Animation",
    ["Animation speed"] = "Animation speed",
    ["Appearance"] = "Appearance",
    ["Auction Window Open"] = "Auction Window Open",
    ["Auto (below preview)"] = "Auto (below preview)",
    ["Auto Detect"] = "Auto Detect",
    ["Automatically save trainer data"] = "Automatically save trainer data",
    ["Background"] = "Background",
    ["Background hue"] = "Background hue",
    ["Background opacity"] = "Background opacity",
    ["Background texture"] = "Background texture",
    ["Black Metal"] = "Black Metal",
    ["Bloodlord Mandokir"] = "Bloodlord Mandokir",
    ["Bottom edge"] = "Bottom edge",
    ["Bottom-left corner"] = "Bottom-left corner",
    ["Bottom-right corner"] = "Bottom-right corner",
    ["by %s"] = "by %s",
    ["Cache Status"] = "Cache Status",
    ["Cache status unavailable."] = "Cache status unavailable.",
    ["Center"] = "Center",
    ["Changes apply after reloading the UI."] = "Changes apply after reloading the UI.",
    ["Class icon"] = "Class icon",
    ["Clear trainer cache"] = "Clear trainer cache",
    ["Click to open options"] = "Click to open options",
    ["Close"] = "Close",
    ["Colors"] = "Colours",
    ["Compact Layout"] = "Compact Layout",
    ["Controller glyphs"] = "Controller glyphs",
    ["Controller menu frame strata"] = "Controller menu frame strata",
    ["Copper ring"] = "Copper ring",
    ["Custom"] = "Custom",
    ["Custom sound"] = "Custom sound",
    ["Custom sound file"] = "Custom sound file",
    ["Debug"] = "Debug",
    ["Default font"] = "Default font",
    ["Dialog"] = "Dialog",
    ["Display duration"] = "Display duration",
    ["Don't show until combat ends"] = "Don't show until combat ends",
    ["Drag to move"] = "Drag to move",
    ["Enable addon"] = "Enable addon",
    ["Enable debug commands"] = "Enable debug commands",
    ["Equal-width stat text"] = "Equal-width stat text",
    ["Fill"] = "Fill",
    ["Filter grimoires by active pet"] = "Filter grimoires by active pet",
    ["Flavor: %s\nClass: %s\nCached abilities: %d\nLast trainer: %s\nLast scan: %s\nSchema: %d%s"] = "Flavor: %s\nClass: %s\nCached abilities: %d\nLast trainer: %s\nLast scan: %s\nSchema: %d%s",
    ["Flip H"] = "Flip H",
    ["Flip V"] = "Flip V",
    ["Font"] = "Font",
    ["Frame"] = "Frame",
    ["Frame hue"] = "Frame hue",
    ["Frame strata"] = "Frame strata",
    ["Fullscreen"] = "Fullscreen",
    ["Fullscreen Dialog"] = "Fullscreen Dialog",
    ["GnomeLevelUp - Controller options"] = "GnomeLevelUp - Controller options",
    ["Gnomeregan"] = "Gnomeregan",
    ["Hide Blizzard level-up toast"] = "Hide Blizzard level-up toast",
    ["High"] = "High",
    ["Horde"] = "Horde",
    ["Horde ring"] = "Horde ring",
    ["Ignore mouseover delay"] = "Ignore mouseover delay",
    ["Improved value"] = "Improved value",
    ["Include profession trainers"] = "Include profession trainers",
    ["Language"] = "Language",
    ["Left"] = "Left",
    ["Left edge"] = "Left edge",
    ["Level %d"] = "Level %d",
    ["Level Up (default)"] = "Level Up (default)",
    ["Level number"] = "Level number",
    ["Lock Location"] = "Lock Location",
    ["Low"] = "Low",
    ["Master"] = "Master",
    ["Medium"] = "Medium",
    ["Mode"] = "Mode",
    ["Modern"] = "Modern",
    ["Move"] = "Move",
    ["Music"] = "Music",
    ["Mute Blizzard level-up sound"] = "Mute Blizzard level-up sound",
    ["Never"] = "Never",
    ["New trainer entries saved: %d (%s)."] = "New trainer entries saved: %d (%s).",
    ["No new skills this level"] = "No new skills this level",
    ["No portrait ring"] = "No portrait ring",
    ["No stat changes"] = "No stat changes",
    ["No trainer data for this class.\nVisit your class trainer."] = "No trainer data for this class.\nVisit your class trainer.",
    ["No unlearned skills available"] = "No unlearned skills available",
    ["None"] = "None",
    ["Off"] = "Off",
    ["On"] = "On",
    ["Hide rank upgrades"] = "Hide rank upgrades",
    ["Show new abilities"] = "Show new abilities",
    ["Show abilities, spell ranks, and training unlocks in the level-up popup and timeline."] = "Show abilities, spell ranks, and training unlocks in the level-up popup and timeline.",
    ["Only show the latest spell rank"] = "Only show the latest spell rank",
    ["When several ranks of a spell are available, show only the highest unlearned rank."] = "When several ranks of a spell are available, show only the highest unlearned rank.",
    ["Only skills unlocked at this level"] = "Only skills unlocked at this level",
    ["Open Controller Options"] = "Open Controller Options",
    ["Place your custom sound somewhere in your WoW directory, then input the location below. For example %s, then hit the %s button and restart WoW.\n\nCustom sounds must be in %s or %s format. Do not place it in your Addons folder or it may be deleted by the Curse Client."] = "Place your custom sound somewhere in your WoW directory, then input the location below. For example %s, then hit the %s button and restart WoW.\n\nCustom sounds must be in %s or %s format. Do not place it in your Addons folder or it may be deleted by the Curse Client.",
    ["Play sound"] = "Play sound",
    ["Play sound on level up"] = "Play sound on level up",
    ["Player portrait"] = "Player portrait",
    ["Popup scale"] = "Popup scale",
    ["Portrait"] = "Portrait",
    ["Portrait border"] = "Portrait border",
    ["Portrait ring"] = "Portrait ring",
    ["Portrait ring hue"] = "Portrait ring hue",
    ["Portrait ring offset X"] = "Portrait ring offset X",
    ["Portrait ring offset Y"] = "Portrait ring offset Y",
    ["Portrait ring scale"] = "Portrait ring scale",
    ["Preview Level-Up"] = "Preview Level-Up",
    ["Print performance report"] = "Print performance report",
    ["Quest Complete"] = "Quest Complete",
    ["Ready Check"] = "Ready Check",
    ["Reduced motion"] = "Reduced motion",
    ["Refresh Cache Status"] = "Refresh Cache Status",
    ["Reload UI"] = "Reload UI",
    ["Reset Appearance"] = "Reset Appearance",
    ["Reset all options"] = "Reset all options",
    ["Reset performance data"] = "Reset performance data",
    ["Reset to Defaults"] = "Reset to Defaults",
    ["Right"] = "Right",
    ["Right edge"] = "Right edge",
    ["Right-click to close"] = "Right-click to close",
    ["Right-click to toggle the addon"] = "Right-click to toggle the addon",
    ["Section divider"] = "Section divider",
    ["Section padding"] = "Section padding",
    ["Select"] = "Select",
    ["Show Hunter pet abilities"] = "Show Hunter pet abilities",
    ["Show Warlock pet abilities"] = "Show Warlock pet abilities",
    ["Show all available grimoires"] = "Show all available grimoires",
    ["Show learning costs"] = "Show learning costs",
    ["Show minimap button"] = "Show minimap button",
    ["Show text shadows"] = "Show text shadows",
    ["Show time played this level"] = "Show time played this level",
    ["Show unlearned weapon skills"] = "Show unlearned weapon skills",
    ["Skipped %d future skills without a readable required level."] = "Skipped %d future skills without a readable required level.",
    ["Slide direction"] = "Slide direction",
    ["Some options are not available in the controller menu."] = "Some options are not available in the controller menu.",
    ["Sound"] = "Sound",
    ["Sound Effects"] = "Sound Effects",
    ["Sound channel"] = "Sound channel",
    ["Sound volume"] = "Sound volume",
    ["Stat name / old value"] = "Stat name / old value",
    ["Stats Gained"] = "Stats Gained",
    ["Stats header"] = "Stats header",
    ["Steel ring"] = "Steel ring",
    ["Stretch"] = "Stretch",
    ["Suspend Preview"] = "Suspend Preview",
    ["Tabs"] = "Tabs",
    ["Text"] = "Text",
    ["Textures"] = "Textures",
    ["The level-up screen failed to display (see above). Please report this error."] = "The level-up screen failed to display (see above). Please report this error.",
    ["Theme"] = "Theme",
    ["Tile"] = "Tile",
    ["Time to level: %dh %02dm"] = "Time to level: %dh %02dm",
    ["Time to level: %dm %02ds"] = "Time to level: %dm %02ds",
    ["Time to level: %ds"] = "Time to level: %ds",
    ["Title"] = "Title",
    ["Tooltip (highest)"] = "Tooltip (highest)",
    ["Top edge"] = "Top edge",
    ["Top-left corner"] = "Top-left corner",
    ["Top-right corner"] = "Top-right corner",
    ["Trainer Data"] = "Trainer Data",
    ["Trainer data was updated. Visit your class trainer once to rescan skills and costs."] = "Trainer data was updated. Visit your class trainer once to rescan skills and costs.",
    ["Use class colors"] = "Use class colours",
    ["Use horizontal scrolling"] = "Use horizontal scrolling",
    ["Version %s"] = "Version %s",
    ["Grimoires"] = "Grimoires",
    ["Weapon skills: %s"] = "Weapon skills: %s",
    ["Wood Panel"] = "Wood Panel",
    ["addon %s"] = "addon %s",
    ["error:"] = "error:",
    ["this trainer"] = "this trainer",
    ["unknown"] = "unknown",

    -- Register the startup message before selecting the initial language.
    -- Core applies the saved choice at ADDON_LOADED.
    ["Welcome to GnomeLevelUp! As of 1.4.0 you no longer need to scan trainers manually, the list is pre-populated! Please report any issues you encounter to me on GitHub or Curseforge!"] = "Welcome to GnomeLevelUp! As of 1.4.0 you no longer need to scan trainers manually, the list is pre-populated! Please report any issues you encounter to me on GitHub or Curseforge!",

    -- Trainer-change monitoring and report export.
    ["Check trainer lists for catalogue changes"] = "Check trainer lists for catalogue changes",
    ["Export trainer report"] = "Export trainer report",
    ["No trainer catalogue differences have been recorded."] = "No trainer catalogue differences have been recorded.",
    ["After /reload or logout, send the saved file to the addon author on GitHub or Curseforge. It includes your GnomeLevelUp settings. Alternatively, copy the report-only JSON below."] = "After /reload or logout, send the saved file to the addon author on GitHub or Curseforge. It includes your GnomeLevelUp settings. Alternatively, copy the report-only JSON below.",
    ["A change in the trainer data has been detected, please type /glu trainerreport and submit the file to me!"] = "A change in the trainer data has been detected, please type /glu trainerreport and submit the file to me!",
    ["Report options: type %s to open the export window and copy report-only JSON."] = "Report options: type %s to open the export window and copy report-only JSON.",
    ["Trainer reports cleared."] = "Trainer reports cleared.",
    ["Saved report file after /reload or logout (inside your current WoW client folder): %s"] = "Saved report file after /reload or logout (inside your current WoW client folder): %s",
    ["Report file: %s"] = "Report file: %s",

    -- Level-up visual effects and ability classification.
    ["Portrait pulse and starburst"] = "Portrait pulse and starburst",
    ["Highlight new abilities"] = "Highlight new abilities",
    ["Emphasize stat gains"] = "Emphasize stat gains",
    ["New ability"] = "New ability",
    ["Current rank"] = "Current rank",
    ["Rank upgrade"] = "Rank upgrade",

    -- Optional texture effects, shared by both Animation menus.
    ["Portrait sparks"] = "Portrait sparks",
    ["Background embers"] = "Background embers",
    ["Frame edge glow"] = "Frame edge glow",

    -- Debug-only particle tuning. Counts, size and peak opacity are independent.
    ["Portrait mote count"] = "Portrait mote count",
    ["Portrait mote size (%)"] = "Portrait mote size (%)",
    ["Portrait mote opacity (%)"] = "Portrait mote opacity (%)",
    ["Starburst mote count"] = "Starburst mote count",
    ["Starburst mote size (%)"] = "Starburst mote size (%)",
    ["Starburst mote opacity (%)"] = "Starburst mote opacity (%)",
    ["Background ember count"] = "Background ember count",
    ["Background ember size (%)"] = "Background ember size (%)",
    ["Background ember opacity (%)"] = "Background ember opacity (%)",
    ["Ability sparkle count"] = "Ability sparkle count",
    ["Ability sparkle size (%)"] = "Ability sparkle size (%)",
    ["Ability sparkle opacity (%)"] = "Ability sparkle opacity (%)",

    -- Portrait settle, fixed-position stat counters and centre-out dividers.
    ["Portrait and ring settle"] = "Portrait and ring settle",
    ["Reveal dividers"] = "Reveal dividers",
    ["Animated Elements"] = "Animated Elements",
    ["Starburst opacity (%)"] = "Starburst opacity (%)",
    ["Portrait pulse opacity (%)"] = "Portrait pulse opacity (%)",
    ["Frame edge glow opacity (%)"] = "Frame edge glow opacity (%)",
    ["Copy"] = "Copy",
    ["Press Ctrl+C to copy. The field clears afterward."] = "Press Ctrl+C to copy. The field clears afterward.",

    -- Profile controls and sharing messages.
    ["Profile"] = "Profile",
    ["Save per Character"] = "Save per Character",
    ["Profile name"] = "Profile name",
    ["Create profile"] = "Create profile",
    ["Import / export"] = "Import / export",
    ["Import profile"] = "Import profile",
    ["Export profile"] = "Export profile",
    ["Changes are saved automatically."] = "Changes are saved automatically.",
    ["Profile created."] = "Profile created.",
    ["Profile imported."] = "Profile imported.",
    ["Invalid profile string or profile name."] = "Invalid profile string or profile name.",
    ["Enter a unique profile name (up to 80 characters)."] = "Enter a unique profile name (up to 80 characters).",
    ["Imported profile"] = "Imported profile",
    ["Press Ctrl+C to copy."] = "Press Ctrl+C to copy.",

    -- Profile-sharing window.
    ["Profile name (optional)"] = "Profile name (optional)",
    ["Invalid profile string."] = "Invalid profile string.",
    ["Invalid profile settings."] = "Invalid profile settings.",

    -- Profile management.
    ["Rename profile"] = "Rename profile",
    ["Delete profile"] = "Delete profile",
    ["Profile renamed."] = "Profile renamed.",
    ["Profile deleted."] = "Profile deleted.",
    ["Default profile cannot be renamed or deleted."] = "Default profile cannot be renamed or deleted.",
    ["Profile not found."] = "Profile not found.",
    ["Profile limit reached (50)."] = "Profile limit reached (50).",
    ["Delete profile \"%s\"?"] = "Delete profile \"%s\"?",
    ["Cancel"] = "Cancel",
    ["Manage profiles"] = "Manage profiles",

    -- First-run setup.
    ["GLU First Time Setup"] = "GLU First Time Setup",
    ["Finish setup"] = "Finish setup",
    ["Change these choices anytime in Options."] = "Change these choices anytime in Options.",

    -- Setup shortcuts for pet training and motion.
    ["Show pet skills"] = "Show pet skills",
    ["Enable animations"] = "Enable animations",

    -- Setup heading.
    ["Welcome to GnomeLevelUp!"] = "Welcome to GnomeLevelUp!",

    -- Decorative effects master switch.
    ["Background animations"] = "Background animations",

    -- Popup orientation, independent of Compact Layout.
    ["Horizontal layout"] = "Horizontal layout",
    ["Player 3D portrait"] = "Player 3D portrait",
    ["3D model rotation (degrees)"] = "3D model rotation (degrees)",
    ["3D model depth"] = "3D model depth",
    ["3D model horizontal position"] = "3D model horizontal position",
    ["3D model vertical position"] = "3D model vertical position",
    ["3D model scale (%)"] = "3D model scale (%)",
    ["3D mask size (%)"] = "3D mask size (%)",
    ["3D viewport size (%)"] = "3D viewport size (%)",
    ["Milestone Animations"] = "Milestone Animations",

    -- Milestone firework debug tuning.
    ["Firework size (%)"] = "Firework size (%)",
    ["Firework opacity (%)"] = "Firework opacity (%)",

    -- Non-Modern content inset debug control.
    ["Frame inset (px)"] = "Frame inset (px)",

    -- Optional popup finishing effects.
    ["Portrait ring glint"] = "Portrait ring glint",
    ["Closing animation"] = "Closing animation",
    ["Screenshot milestones"] = "Screenshot milestones",
    ["Portrait motes"] = "Portrait motes",
    ["Background motes"] = "Background motes",
    ["3D Portraits may consume more memory."] = "3D Portraits may consume more memory.",

    -- Retail stat preferences and abbreviated number units.
    ["Shorten stat totals"] = "Shorten stat totals",
    ["Relevant stats only"] = "Relevant stats only",
    ["%sk"] = "%sk",
    ["%sm"] = "%sm",
    ["%sb"] = "%sb",

    -- Sound choices without an independent volume override.
    ["Uses game volume"] = "Uses game volume",

    -- Personal-best level time comparison.
    ["Show faster leveling times"] = "Show faster leveling times",
    ["Fastest level: %s"] = "Fastest level: %s",
    ["%dh %02dm %02ds"] = "%dh %02dm %02ds",
    ["%dm %02ds"] = "%dm %02ds",
    ["%ds"] = "%ds",

    -- Max-level celebration and custom animation audio.
    ["Max Level Celebration"] = "Max Level Celebration",
    ["Total played: %s"] = "Total played: %s",
    ["Time to max level: %s"] = "Time to max level: %s",
    ["%dd %02dh %02dm %02ds"] = "%dd %02dh %02dm %02ds",
    ["Portrait impact sound"] = "Portrait impact sound",
    ["Starburst sound"] = "Starburst sound",

    -- Level-time clock and record replacement.
    ["Time to Level: %s"] = "Time to Level: %s",
    ["New fastest time!:"] = "New fastest time!:",
    ["New fastest time!: %s"] = "New fastest time!: %s",
    ["Glint finishing spark"] = "Glint finishing spark",
    ["Portrait shine"] = "Portrait shine",
    ["Ring surges"] = "Ring surges",
    ["Max-level portrait sparks"] = "Max-level portrait sparks",
    ["New Best Time!"] = "New Best Time!",
    ["Fastest Time: %s"] = "Fastest Time: %s",
    ["Abbreviate stat names"] = "Abbreviate stat names",
    ["%sM %sk"] = "%sM %sk",
    ["Recorded level timers and best times reset for this character."] = "Recorded level timers and best times reset for this character.",

    -- Classic Mode and first-time setup descriptions.
    ["Classic Mode"] = "Classic Mode",
    ["Choose the language used by GLU."] = "Choose the language used by GLU.",
    ["Choose the popup background and frame style."] = "Choose the popup background and frame style.",
    ["Arrange portrait, stats and abilities side by side."] = "Arrange portrait, stats and abilities side by side.",
    ["Choose the artwork shown in the portrait ring."] = "Choose the artwork shown in the portrait ring.",
    ["Show the level timer and celebrate new best times."] = "Show the level timer and celebrate new best times.",
    ["Use a smaller vertical popup with less empty space."] = "Use a smaller vertical popup with less empty space.",
    ["Show Hunter pet skills and Warlock pet training."] = "Show Hunter pet skills and Warlock pet training.",
    ["No decorative animations, similar to earlier GLU releases."] = "No decorative animations, similar to earlier GLU releases.",
    ["Close the popup by right-clicking it."] = "Close the popup by right-clicking it.",
    ["Allow the popup to close while the pointer is over it."] = "Allow the popup to close while the pointer is over it.",
    ["Use your class colour for popup accents and text."] = "Use your class colour for popup accents and text.",
    ["Choose the controller button symbols shown in hints."] = "Choose the controller button symbols shown in hints.",
    ["Show weapon training available to your character."] = "Show weapon training available to your character.",
    ["Show the money required to learn abilities."] = "Show the money required to learn abilities.",
    ["Abbreviate large stat totals without changing gain counters."] = "Abbreviate large stat totals without changing gain counters.",
    ["Show only stats relevant to your current class and specialization."] = "Show only stats relevant to your current class and specialization.",

    -- Independent typography and combined level-up summaries.
    ["Stat text size"] = "Stat text size",
    ["Heading text size"] = "Heading text size",
    ["Time to Level text size"] = "Time to Level text size",
    ["Level %d - %d"] = "Level %d - %d",
    ["Time for %d levels: %s"] = "Time for %d levels: %s",

    -- Optional secondary-stat page. Values come from the selected client flavour.
    ["Show secondary stats"] = "Show secondary stats",
    ["Secondary Stats"] = "Secondary Stats",
    ["Replace primary stats with secondary stats halfway through the popup."] = "Replace primary stats with secondary stats halfway through the popup.",
    ["Crit. Strike"] = "Crit. Strike",
    ["Haste"] = "Haste",
    ["Mastery"] = "Mastery",
    ["Versatility"] = "Versatility",
    ["Hit Chance"] = "Hit Chance",
    ["Expertise"] = "Expertise",
    ["Attack Power"] = "Attack Power",
    ["Ranged Attack Power"] = "Ranged Attack Power",
    ["Spell Power"] = "Spell Power",
    ["Healing Power"] = "Healing Power",
    ["Armor"] = "Armor",
    ["Defense"] = "Defense",
    ["Dodge"] = "Dodge",
    ["Parry"] = "Parry",
    ["Block"] = "Block",
    ["Armor Penetration"] = "Armor Penetration",
    ["Mana per 5 sec"] = "Mana per 5 sec",

    -- Shared descriptions for controller and standard Options.
    ["Choose the artwork around the portrait."] = "Choose the artwork around the portrait.",
    ["Choose artwork for textured themes."] = "Choose artwork for textured themes.",
    ["Stretch or tile the background artwork."] = "Stretch or tile the background artwork.",
    ["Adjust how dark the background appears."] = "Adjust how dark the background appears.",
    ["Seconds the popup stays visible after its entrance."] = "Seconds the popup stays visible after its entrance.",
    ["Resize the whole popup in the current layout."] = "Resize the whole popup in the current layout.",
    ["Resize this text while keeping long lines inside the frame."] = "Resize this text while keeping long lines inside the frame.",
    ["Prevent dragging the popup to a new position."] = "Prevent dragging the popup to a new position.",
    ["Show a test popup without changing level history."] = "Show a test popup without changing level history.",
    ["Restore default appearance settings."] = "Restore default appearance settings.",
    ["Enable or disable the GLU level-up popup."] = "Enable or disable the GLU level-up popup.",
    ["Hide Blizzard's visual level-up notification."] = "Hide Blizzard's visual level-up notification.",
    ["Delay the popup until combat ends."] = "Delay the popup until combat ends.",
    ["Show the GLU shortcut on the minimap."] = "Show the GLU shortcut on the minimap.",
    ["Let clicks pass through the popup to the game."] = "Let clicks pass through the popup to the game.",
    ["Choose how high this window sits above other interface elements."] = "Choose how high this window sits above other interface elements.",
    ["Align stat labels, totals, arrows and gains in shared columns."] = "Align stat labels, totals, arrows and gains in shared columns.",
    ["Use short stat labels, including secondary stats."] = "Use short stat labels, including secondary stats.",
    ["Take a screenshot when a real level-up matches the selected milestone interval."] = "Take a screenshot when a real level-up matches the selected milestone interval.",
    ["Save available training information when visiting trainers."] = "Save available training information when visiting trainers.",
    ["Include profession training in trainer scans."] = "Include profession training in trainer scans.",
    ["Show unlocks from the gained level instead of earlier levels."] = "Show unlocks from the gained level instead of earlier levels.",
    ["Hide rank upgrades and show only new abilities."] = "Hide rank upgrades and show only new abilities.",
    ["Include training abilities for your character's pet."] = "Include training abilities for your character's pet.",
    ["Show grimoires for your currently summoned pet."] = "Show grimoires for your currently summoned pet.",
    ["Scroll long ability lists sideways instead of adding more rows."] = "Scroll long ability lists sideways instead of adding more rows.",
    ["Play the selected replacement sound on level-up."] = "Play the selected replacement sound on level-up.",
    ["Silence Blizzard's ding when using a replacement sound."] = "Silence Blizzard's ding when using a replacement sound.",
    ["Choose a level-up sound; Default keeps Blizzard audio unchanged."] = "Choose a level-up sound; Default keeps Blizzard audio unchanged.",
    ["Choose which game audio channel plays GLU sounds."] = "Choose which game audio channel plays GLU sounds.",
    ["Adjust GLU sound volume where the client supports it."] = "Adjust GLU sound volume where the client supports it.",
    ["Preview the selected sound."] = "Preview the selected sound.",
    ["Add celebration effects when crossing a ten-level milestone."] = "Add celebration effects when crossing a ten-level milestone.",
    ["Add celebration effects when reaching the level cap."] = "Add celebration effects when reaching the level cap.",
    ["Play the portrait pulse and starburst during the entrance."] = "Play the portrait pulse and starburst during the entrance.",
    ["Make newly learned ability icons shine."] = "Make newly learned ability icons shine.",
    ["Animate stat totals and highlight their changes."] = "Animate stat totals and highlight their changes.",
    ["Show decorative particles around the portrait."] = "Show decorative particles around the portrait.",
    ["Show drifting particles behind the popup content."] = "Show drifting particles behind the popup content.",
    ["Animate a glow around textured frame edges."] = "Animate a glow around textured frame edges.",
    ["Let the portrait ring settle into place during the entrance."] = "Let the portrait ring settle into place during the entrance.",
    ["Animate the section divider lines."] = "Animate the section divider lines.",
    ["Sweep a bright glint around the portrait ring."] = "Sweep a bright glint around the portrait ring.",
    ["Choose the direction stat rows slide in from."] = "Choose the direction stat rows slide in from.",
    ["Change animation speed without changing display duration."] = "Change animation speed without changing display duration.",
    ["Add shadows and glow behind popup text."] = "Add shadows and glow behind popup text.",
    ["Use a separate selected profile for this character."] = "Use a separate selected profile for this character.",
    ["Choose the settings profile to use."] = "Choose the settings profile to use.",
    ["Remove scanned trainer data; bundled trainer lists remain."] = "Remove scanned trainer data; bundled trainer lists remain.",
    ["Restore default addon settings."] = "Restore default addon settings.",
    ["Open controls to create, rename or delete profiles."] = "Open controls to create, rename or delete profiles.",
    ["Reload the interface to apply pending changes."] = "Reload the interface to apply pending changes.",
    ["Share settings by copying a profile code."] = "Share settings by copying a profile code.",
    ["Choose the font used by popup text."] = "Choose the font used by popup text.",
    ["Pause a test popup's timeout only while Options is open."] = "Pause a test popup's timeout only while Options is open.",

    -- Minimap preview shortcut.
    ["Middle-click: Preview Level-Up"] = "Middle-click: Preview Level-Up",

    -- Version 1.5.2 timing and replay controls.
    ["Switch to secondary stats at"] = "Switch to secondary stats at",
    ["Choose the percentage of display time spent on primary stats."] = "Choose the percentage of display time spent on primary stats.",
    ["Replace primary stats with secondary stats during the popup."] = "Replace primary stats with secondary stats during the popup.",
    ["Right-click: Replay last level-up"] = "Right-click: Replay last level-up",
    ["No recorded level-up to replay yet."] = "No recorded level-up to replay yet.",

    -- Complete main-menu help and expanded animation descriptions.
    ["Adjust the space between popup sections."] = "Adjust the space between popup sections.",
    ["Compare trainer services with the bundled catalogue and offer a report when they differ."] = "Compare trainer services with the bundled catalogue and offer a report when they differ.",
    ["Open saved trainer differences and instructions for exporting a report."] = "Open saved trainer differences and instructions for exporting a report.",
    ["Include available Warlock grimoires for every demon instead of only the active pet."] = "Include available Warlock grimoires for every demon instead of only the active pet.",
    ["Enter an audio path, kit:888 for a SoundKit ID, or file:569593 (or just 569593) for a FileDataID. For your own OGG or MP3, store it in Interface, such as Interface\\MySounds\\ding.ogg, and restart WoW. Theme addons and addons using LibSharedMedia can also provide sounds."] = "Enter an audio path, kit:888 for a SoundKit ID, or file:569593 (or just 569593) for a FileDataID. For your own OGG or MP3, store it in Interface, such as Interface\\MySounds\\ding.ogg, and restart WoW. Theme addons and addons using LibSharedMedia can also provide sounds.",
    ["Show advanced tuning controls, test commands and performance counters."] = "Show advanced tuning controls, test commands and performance counters.",
    ["Print measured addon timings in chat. Debug mode must be enabled to collect them."] = "Print measured addon timings in chat. Debug mode must be enabled to collect them.",
    ["Clear performance counters before measuring another popup."] = "Clear performance counters before measuring another popup.",
    ["Choose automatic client detection or force Retail or Forever rules."] = "Choose automatic client detection or force Retail or Forever rules.",
    ["Update the displayed trainer-cache information."] = "Update the displayed trainer-cache information.",
    ["Enter a name to create a profile or rename the current one."] = "Enter a name to create a profile or rename the current one.",
    ["Save the current options as a new profile with the entered name."] = "Save the current options as a new profile with the entered name.",
    ["Rename the selected profile. The Default profile cannot be renamed."] = "Rename the selected profile. The Default profile cannot be renamed.",
    ["Delete the selected profile after confirmation. The Default profile cannot be deleted."] = "Delete the selected profile after confirmation. The Default profile cannot be deleted.",
    ["Restore all options to their defaults; recorded level times and trainer reports remain."] = "Restore all options to their defaults; recorded level times and trainer reports remain.",
    ["Move the 3D portrait closer to or farther from the camera."] = "Move the 3D portrait closer to or farther from the camera.",
    ["Move the 3D portrait left or right inside its viewport."] = "Move the 3D portrait left or right inside its viewport.",
    ["Move the 3D portrait up or down inside its viewport."] = "Move the 3D portrait up or down inside its viewport.",
    ["Turn the 3D portrait around its vertical axis."] = "Turn the 3D portrait around its vertical axis.",
    ["Change the size of the 3D character model."] = "Change the size of the 3D character model.",
    ["Change the circular mask that clips the 3D portrait."] = "Change the circular mask that clips the 3D portrait.",
    ["Change the 3D rendering area around the portrait."] = "Change the 3D rendering area around the portrait.",
    ["Resize the ring artwork without resizing the portrait."] = "Resize the ring artwork without resizing the portrait.",
    ["Move the ring artwork left or right."] = "Move the ring artwork left or right.",
    ["Move the ring artwork up or down."] = "Move the ring artwork up or down.",
    ["Adjust the empty inset between textured borders and popup content."] = "Adjust the empty inset between textured borders and popup content.",
    ["Mirror this frame piece horizontally."] = "Mirror this frame piece horizontally.",
    ["Mirror this frame piece vertically."] = "Mirror this frame piece vertically.",
    ["Change the colour of the named popup element. Class colours may override accent colours."] = "Change the colour of the named popup element. Class colours may override accent colours.",
    ["Tint this individual frame piece."] = "Tint this individual frame piece.",
    ["Rotate this individual frame piece."] = "Rotate this individual frame piece.",
    ["Set the number of particles for this effect. Zero hides them."] = "Set the number of particles for this effect. Zero hides them.",
    ["Resize this effect's particles as a percentage of their normal size."] = "Resize this effect's particles as a percentage of their normal size.",
    ["Set how opaque this effect's particles appear. Zero makes them invisible."] = "Set how opaque this effect's particles appear. Zero makes them invisible.",
    ["Set the opacity of the named animation. Zero makes it invisible."] = "Set the opacity of the named animation. Zero makes it invisible.",
    ["Play a sound when this animation fires. Enter a WoW sound file ID; 0 silences this cue."] = "Play a sound when this animation fires. Enter a WoW sound file ID; 0 silences this cue.",
    ["Celebrate each ten-level milestone with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair."] = "Celebrate each ten-level milestone with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair.",
    ["At the level cap, add curved class-coloured fireworks, portrait-ring sparks and stronger background motes. Classic Mode disables these effects."] = "At the level cap, add curved class-coloured fireworks, portrait-ring sparks and stronger background motes. Classic Mode disables these effects.",
    ["Pulse the portrait ring, then reveal a growing starburst behind the portrait. Milestones and max level also add a repeating portrait shine."] = "Pulse the portrait ring, then reveal a growing starburst behind the portrait. Milestones and max level also add a repeating portrait shine.",
    ["Add a reveal shine, glow and twinkling sparks to newly learned ability icons. Rank upgrades remain unhighlighted."] = "Add a reveal shine, glow and twinkling sparks to newly learned ability icons. Rank upgrades remain unhighlighted.",
    ["Count stat totals up from their old values, then flash the changed numbers. Milestones also add sparks when counting finishes."] = "Count stat totals up from their old values, then flash the changed numbers. Milestones also add sparks when counting finishes.",
    ["Release small drifting lights around the portrait after its starburst. Requires Portrait pulse and starburst."] = "Release small drifting lights around the portrait after its starburst. Requires Portrait pulse and starburst.",
    ["Show rising particles behind the popup. Milestones and max level increase their density; max level also speeds them up."] = "Show rising particles behind the popup. Milestones and max level increase their density; max level also speeds them up.",
    ["Sweep a fading glow along textured frame edges during the opening. This effect is unavailable with Modern."] = "Sweep a fading glow along textured frame edges during the opening. This effect is unavailable with Modern.",
    ["Start the portrait slightly enlarged, then ease it back to normal size. Milestones also add a brief anticipation flash."] = "Start the portrait slightly enlarged, then ease it back to normal size. Milestones also add a brief anticipation flash.",
    ["Expand the section divider lines as each section enters. Classic Mode keeps the text transitions but disables this decorative reveal."] = "Expand the section divider lines as each section enters. Classic Mode keeps the text transitions but disables this decorative reveal.",
    ["Sweep a bright spark around the portrait ring, ending in a larger fading flare. Max level enlarges and flickers the finishing spark."] = "Sweep a bright spark around the portrait ring, ending in a larger fading flare. Max level enlarges and flickers the finishing spark.",

    -- Trellis theme and independent frame selector.
    ["Trellis"] = "Trellis",

    -- Flat background selector.
    ["Solid Colour"] = "Solid Colour",

    -- Background colour/alpha picker help.
    ["Choose the background colour and transparency. Solid Colour uses this colour directly."] = "Choose the background colour and transparency. Solid Colour uses this colour directly.",

    -- Marine background selector.
    ["Coral"] = "Coral",

    -- Scratched stone background selector.
    ["Scratched Stone"] = "Scratched Stone",

    -- Independent asset hue preferences and selected-theme reset.
    ["Reset Theme Hues"] = "Reset Theme Hues",
    ["Restore the selected background, frame and portrait ring to their default hues. Other saved hue preferences are kept."] = "Restore the selected background, frame and portrait ring to their default hues. Other saved hue preferences are kept.",

    -- Atlas background and fill mode label.
    ["Background Fill Mode"] = "Background Fill Mode",

    -- Describe the distinct fill behaviours.
    ["Choose Fill to preserve proportions and crop excess, Stretch to resize to the frame, or Tile to repeat the artwork."] = "Choose Fill to preserve proportions and crop excess, Stretch to resize to the frame, or Tile to repeat the artwork.",

    -- Background-only names; faction theme/frame names remain unchanged.
    ["Alliance Brick"] = "Alliance Brick",

    -- Debug-only Options memory readout.
    ["Memory: %s"] = "Memory: %s",
    ["Memory: unavailable"] = "Memory: unavailable",

    -- Profiling is independent of debug commands and disabled after reload.
    ["Performance profiling enabled."] = "Performance profiling enabled.",
    ["Performance profiling disabled."] = "Performance profiling disabled.",
    ["Profiling is off. Use /glu perf on to record measurements."] = "Profiling is off. Use /glu perf on to record measurements.",

    -- Profiling command help retains literal slash commands.
    ["  /glu perf on|off   - start or stop performance profiling (off after reload)"] = "  /glu perf on|off   - start or stop performance profiling (off after reload)",
    ["  /glu perf          - print recorded performance diagnostics"] = "  /glu perf          - print recorded performance diagnostics",

    -- Level history, account comparisons and temporary debug samples.
    ["Level History"] = "Level History",
    ["Compare account-wide bests"] = "Compare account-wide bests",
    ["Compare new level times with your fastest recorded level across characters in the same game mode."] = "Compare new level times with your fastest recorded level across characters in the same game mode.",
    ["Character"] = "Character",
    ["Choose a character whose recorded level times you want to view."] = "Choose a character whose recorded level times you want to view.",
    ["History mode"] = "History mode",
    ["View Retail or Forever history. Records are kept separate."] = "View Retail or Forever history. Records are kept separate.",
    ["Reset this character's times"] = "Reset this character's times",
    ["Clear this character's recorded times and bests in both game modes. Other characters are kept."] = "Clear this character's recorded times and bests in both game modes. Other characters are kept.",
    ["Fill sample times (20h)"] = "Fill sample times (20h)",
    ["Fill every level with temporary 20-hour times. New records replace the samples; existing history is not overwritten."] = "Fill every level with temporary 20-hour times. New records replace the samples; existing history is not overwritten.",
    ["Clear sample history"] = "Clear sample history",
    ["Remove the temporary sample times and show real records again."] = "Remove the temporary sample times and show real records again.",
    ["Only characters with recorded level times are listed. Missing levels are shown as a dash."] = "Only characters with recorded level times are listed. Missing levels are shown as a dash.",
    ["Sample history (not saved)"] = "Sample history (not saved)",
    ["Recorded: %d / %d"] = "Recorded: %d / %d",
    ["Total: %s"] = "Total: %s",
    ["Recorded time"] = "Recorded time",
    ["Personal best"] = "Personal best",
    ["Account best"] = "Account best",
    ["Review recorded level times and your best times across characters. Hover a row to see which character set the personal best."] = "Review recorded level times and your best times across characters. Hover a row to see which character set the personal best.",

    -- Configurable milestone intervals.
    ["Milestone interval"] = "Milestone interval",
    ["Every 5 levels"] = "Every 5 levels",
    ["Every 10 levels"] = "Every 10 levels",
    ["Every 20 levels"] = "Every 20 levels",
    ["Choose how often milestone animations and screenshots trigger. Max-level animations use their own toggle."] = "Choose how often milestone animations and screenshots trigger. Max-level animations use their own toggle.",
    ["Add celebration effects at the selected milestone interval."] = "Add celebration effects at the selected milestone interval.",
    ["Celebrate the selected milestone interval with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair."] = "Celebrate the selected milestone interval with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair.",

    -- Recovery instructions for popup, audio and profile-sharing failures.
    ["Could not prepare the level-up popup. Try /reload. If it happens again, report this error: %s"] = "Could not prepare the level-up popup. Try /reload. If it happens again, report this error: %s",
    ["Could not play the selected sound. Choose another sound in Options > Sound. Details: %s"] = "Could not play the selected sound. Choose another sound in Options > Sound. Details: %s",
    ["The level-up popup could not be shown. Try /reload. If it happens again, report the error above."] = "The level-up popup could not be shown. Try /reload. If it happens again, report the error above.",
    ["Paste the complete GLU profile export, then try again."] = "Paste the complete GLU profile export, then try again.",
    ["Export the profile again from an up-to-date GLU installation."] = "Export the profile again from an up-to-date GLU installation.",
    ["Ability Cost Size"] = "Ability Cost Size",
    ["Adjust the size of ability prices for the current layout."] = "Adjust the size of ability prices for the current layout.",
    ["Learning cost: %s"] = "Learning cost: %s",
    ["%d abilities"] = "%d abilities",
    ["Show a test popup without changing level history. Right-click to choose the number of abilities."] = "Show a test popup without changing level history. Right-click to choose the number of abilities.",
    ["Show prices in tooltips"] = "Show prices in tooltips",
    ["Show full learning costs when hovering over abilities."] = "Show full learning costs when hovering over abilities.",
    ["Special Thanks"] = "Special Thanks",
    ["Stat capture failed: Expected stat changes were still missing after retrying."] = "Stat capture failed: Expected stat changes were still missing after retrying.",
    ["3D Portrait render failed: The player model did not load in time."] = "3D Portrait render failed: The player model did not load in time.",
    ["3D Portrait render failed: Could not assign the player model."] = "3D Portrait render failed: Could not assign the player model.",
    ["Theme sound"] = "Theme sound",
    ["Idle motes sound"] = "Idle motes sound",
    ["Fireworks sound"] = "Fireworks sound",
    ["Fade-in sound"] = "Fade-in sound",
    ["Fade-out sound"] = "Fade-out sound",
    ["Enter a WoW sound file ID to override this cue. Enter 0 to clear the override."] = "Enter a WoW sound file ID to override this cue. Enter 0 to clear the override.",
    ["Use Theme Sounds"] = "Use Theme Sounds",
    ["Play the theme's animation sounds without changing your level-up sound."] = "Play the theme's animation sounds without changing your level-up sound.",
    ["Class-coloured portrait background"] = "Class-coloured portrait background",
    ["Fill the background behind the 3D player portrait with your class colour."] = "Fill the background behind the 3D player portrait with your class colour.",
    ["Stat glint sound"] = "Stat glint sound",
    ["Screenshot every level"] = "Screenshot every level",
    ["Take a screenshot after every real level-up."] = "Take a screenshot after every real level-up.",
    ["Could not save the level-up screenshot."] = "Could not save the level-up screenshot.",

    -- Core stat names and shared option values.
    ["Strength"] = "Strength",
    ["Agility"] = "Agility",
    ["Stamina"] = "Stamina",
    ["Intellect"] = "Intellect",
    ["Spirit"] = "Spirit",
    ["Level"] = "Level",
    ["Health"] = "Health",
    ["Mana"] = "Mana",
    ["Default"] = "Default",
    ["%d pt"] = "%d pt",
    ["Rage"] = "Rage",
    ["Energy"] = "Energy",
    ["Focus"] = "Focus",
    ["Runic Power"] = "Runic Power",
    ["Power"] = "Power",

    -- Debug reports stay available to players with debug mode off.
    ["%s error has occurred, please type /glu debugreport and send the information to me!"] = "%s error has occurred, please type /glu debugreport and send the information to me!",
    ["Debug report"] = "Debug report",
    ["No GnomeLevelUp errors have been recorded."] = "No GnomeLevelUp errors have been recorded.",
    ["Stat capture"] = "Stat capture",
    ["3D portrait rendering"] = "3D portrait rendering",
    ["Level-up popup"] = "Level-up popup",
    ["Screenshot"] = "Screenshot",

    -- Complete trainer price reporting and clearing saved reports.
    ["Complete trainer reporting"] = "Complete trainer reporting",
    ["Record every readable class trainer price while debug mode is enabled. Export the offered prices with /glu trainerreport."] = "Record every readable class trainer price while debug mode is enabled. Export the offered prices with /glu trainerreport.",
    ["Clear all"] = "Clear all",
    ["Weather motes"] = "Weather motes",
    ["Match the current weather behind the popup. Replaces Background motes and adds low haze in heavy rain, snow or sandstorms."] = "Match the current weather behind the popup. Replaces Background motes and adds low haze in heavy rain, snow or sandstorms.",
    ["Show level timeline"] = "Show level timeline",
    ["Timeline skills per level"] = "Timeline skills per level",
    ["Pin level-up popup"] = "Pin level-up popup",
    ["Unpin level-up popup"] = "Unpin level-up popup",
    ["Preview paused by Options."] = "Preview paused by Options.",
    ["Look ahead for timeline abilities"] = "Look ahead for timeline abilities",
    ["Timeline Steps"] = "Timeline Steps",
    ["Timeline opacity"] = "Timeline opacity",
    ["Timeline colour"] = "Timeline colour",
    ["Use class colour for timeline"] = "Use class colour for timeline",
    ["Show progress between levels and upcoming abilities below the popup."] = "Show progress between levels and upcoming abilities below the popup.",
    ["Set how many ability icons to show at each timeline marker."] = "Set how many ability icons to show at each timeline marker.",
    ["If the last timeline level has no abilities, show the next level with unlocks beneath it."] = "If the last timeline level has no abilities, show the next level with unlocks beneath it.",
    ["Choose how many levels are visible on the timeline."] = "Choose how many levels are visible on the timeline.",
    ["Adjust the opacity of the timeline below the popup."] = "Adjust the opacity of the timeline below the popup.",
    ["Choose a custom colour for the timeline."] = "Choose a custom colour for the timeline.",
    ["Use your class colour for the timeline."] = "Use your class colour for the timeline.",
} end)

RegisterLocaleBuilder("enUS", function() return { ["Saved Beast Training"] = "Saved Beast Training", ["Last refreshed: %s"] = "Last refreshed: %s", ["Last refreshed: unknown"] = "Last refreshed: unknown", ["Open Beast Training to refresh this list."] = "Open Beast Training to refresh this list." } end)

RegisterLocaleBuilder("enUS", function() return {
    ["General"] = "General",
    ["Layout"] = "Layout",
    ["3D portrait controls"] = "3D portrait controls",
    ["Level timeline"] = "Level timeline",
    ["Effects"] = "Effects",
    ["Controls"] = "Controls",
    ["Screenshots"] = "Screenshots",
    ["Costs"] = "Costs",
    ["Filters"] = "Filters",
    ["Particles"] = "Particles",
    ["Reports"] = "Reports",
    ["Records"] = "Records",
    ["Expand or collapse this section."] = "Expand or collapse this section.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Separate settings for each Druid form"] = "Separate settings for each Druid form",
    ["Save separate 3D portrait adjustments for each Druid form on this character. Disable forced 2D portraits to use this option."] = "Save separate 3D portrait adjustments for each Druid form on this character. Disable forced 2D portraits to use this option.",
} end)

RegisterLocaleBuilder("enUS", function() return { ["%d skills left to train"] = "%d skills left to train" } end)

RegisterLocaleBuilder("enUS", function() return {
    ["Show untrained skill count"] = "Show untrained skill count",
    ["Show remaining class training on the minimap button. Counts above nine display as 9+."] = "Show remaining class training on the minimap button. Counts above nine display as 9+.",
} end)

RegisterLocaleBuilder("enUS", function() return { ["Theme and layout"] = "Theme and layout" } end)

RegisterLocaleBuilder("enUS", function() return {
    ["Click to reveal abilities"] = "Click to reveal abilities",
    ["Click to reveal this ability"] = "Click to reveal this ability",
    ["Hide abilities in boxes until clicked, with a bigger reveal for new skills. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled."] = "Hide abilities in boxes until clicked, with a bigger reveal for new skills. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Mouseover to reveal abilities"] = "Mouseover to reveal abilities",
    ["Hide abilities in boxes and play their reveal when the mouse moves over them. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled."] = "Hide abilities in boxes and play their reveal when the mouse moves over them. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Reveal new skill sound"] = "Reveal new skill sound",
    ["Reveal new rank sound"] = "Reveal new rank sound",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Enter one or more WoW sound file IDs, separated by commas. A random sound plays each time. Enter 0 to clear the override."] = "Enter one or more WoW sound file IDs, separated by commas. A random sound plays each time. Enter 0 to clear the override.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Use GLU Sounds"] = "Use GLU Sounds",
    ["Play GLU's animation sounds without changing your level-up sound."] = "Play GLU's animation sounds without changing your level-up sound.",
} end)

RegisterLocaleBuilder("enUS", function() return { ["Unrevealed ability"] = "Unrevealed ability" } end)

RegisterLocaleBuilder("enUS", function() return {
    ["Effect volume"] = "Effect volume",
    ["Reveal volume"] = "Reveal volume",
    ["Adjust GLU's built-in effects. Custom files and theme sounds use their own volume."] = "Adjust GLU's built-in effects. Custom files and theme sounds use their own volume.",
    ["Adjust GLU's built-in ability reveal sounds. Custom files and theme sounds use their own volume."] = "Adjust GLU's built-in ability reveal sounds. Custom files and theme sounds use their own volume.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Gentler effects"] = "Gentler effects",
    ["Screenshot personal bests"] = "Screenshot personal bests",
    ["Screenshot guild records"] = "Screenshot guild records",
    ["Soften bright flashes and reduce sparkles while keeping movement and ability reveals. Your individual effect settings are preserved."] = "Soften bright flashes and reduce sparkles while keeping movement and ability reveals. Your individual effect settings are preserved.",
    ["Capture a screenshot when you beat a personal level time or full-run record. Previews and replays are excluded."] = "Capture a screenshot when you beat a personal level time or full-run record. Previews and replays are excluded.",
    ["Capture a screenshot when you set a guild level time or full-run record. Previews and replays are excluded."] = "Capture a screenshot when you set a guild level time or full-run record. Previews and replays are excluded.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Delete"] = "Delete",
    ["Delete this record for all online users."] = "Delete this record for all online users.",
    ["Direct"] = "Direct",
    ["Experimental feature; may cause issues. Show unlearned skills from your current pet's saved Beast Training list. Open Beast Training to refresh it; saved availability may be out of date and newly available skills may be missing."] = "Experimental feature; may cause issues. Show unlearned skills from your current pet's saved Beast Training list. Open Beast Training to refresh it; saved availability may be out of date and newly available skills may be missing.",
    ["Force 2D portraits in Druid forms"] = "Force 2D portraits in Druid forms",
    ["Guild record"] = "Guild record",
    ["Local"] = "Local",
    ["New Guild Record!"] = "New Guild Record!",
    ["Received at: %s"] = "Received at: %s",
    ["Received from: %s"] = "Received from: %s",
    ["Record source: %s"] = "Record source: %s",
    ["Relayed"] = "Relayed",
    ["Reset debug settings"] = "Reset debug settings",
    ["Restore Debug tuning, including saved portrait adjustments, particles, sound overrides and texture adjustments. Recorded times and reports are kept. Debug mode stays enabled."] = "Restore Debug tuning, including saved portrait adjustments, particles, sound overrides and texture adjustments. Recorded times and reports are kept. Debug mode stays enabled.",
    ["Share completed level times with guild members using GLU and show guild records in Level History."] = "Share completed level times with guild members using GLU and show guild records in Level History.",
    ["Share level times with guild"] = "Share level times with guild",
    ["Show saved Beast Training skills"] = "Show saved Beast Training skills",
    ["Unknown"] = "Unknown",
    ["Use a 2D portrait while transformed and restore the selected portrait when leaving form."] = "Use a 2D portrait while transformed and restore the selected portrait when leaving form.",
    ["Warning: You are about to remove this record for everyone online right now. This is not reversable."] = "Warning: You are about to remove this record for everyone online right now. This is not reversable.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["  /glu test [level] - preview a level-up, with milestone or max-level effects when applicable"] = "  /glu test [level] - preview a level-up, with milestone or max-level effects when applicable",
    ["  /glu test count <1-30> - preview a chosen number of sample abilities"] = "  /glu test count <1-30> - preview a chosen number of sample abilities",
    ["  /glu test <max level> <personal|guild|both> [level|all] - preview full-run/final-level records (debug mode)"] = "  /glu test <max level> <personal|guild|both> [level|all] - preview full-run/final-level records (debug mode)",
    ["  /glu testlevels <from> <to> [1-30] - preview combined level gains (debug mode)"] = "  /glu testlevels <from> <to> [1-30] - preview combined level gains (debug mode)",
    ["  /glu options       - open the settings page (also under Options > AddOns)"] = "  /glu options       - open the settings page (also under Options > AddOns)",
    ["  /glu sound         - toggle the level-up sound"] = "  /glu sound         - toggle the level-up sound",
    ["  /glu duration N    - set how long the screen stays up (seconds)"] = "  /glu duration N    - set how long the screen stays up (seconds)",
    ["  /glu mode <x>      - use retail/forever training data, or auto-detect"] = "  /glu mode <x>      - use retail/forever training data, or auto-detect",
    ["  /glu scan          - toggle auto-saving trainer data when you visit a trainer"] = "  /glu scan          - toggle auto-saving trainer data when you visit a trainer",
    ["  /glu scanprof      - toggle including profession trainers in that scan"] = "  /glu scanprof      - toggle including profession trainers in that scan",
    ["  /glu trainerreport - export observed trainer catalogue changes"] = "  /glu trainerreport - export observed trainer catalogue changes",
    ["  /glu trainerreport clear - clear saved change reports"] = "  /glu trainerreport clear - clear saved change reports",
    ["  /glu cleartraining - wipe all scanned trainer data (fixes old bad/duplicate entries)"] = "  /glu cleartraining - wipe all scanned trainer data (fixes old bad/duplicate entries)",
    ["  /glu debug [on|off] - enable or disable debug commands (off by default)"] = "  /glu debug [on|off] - enable or disable debug commands (off by default)",
    ["  /glu dumptraining - print cached skills and learned status"] = "  /glu dumptraining - print cached skills and learned status",
    ["  /glu dumpskills    - print Skills-tab, equipped, and trainable weapon data"] = "  /glu dumpskills    - print Skills-tab, equipped, and trainable weapon data",
    ["  /glu testtrainer   - print the current unlearned skill list"] = "  /glu testtrainer   - print the current unlearned skill list",
    ["  /glu debugtime <new|slower|best|guild> - preview personal or guild time records (debug mode)"] = "  /glu debugtime <new|slower|best|guild> - preview personal or guild time records (debug mode)",
    ["  /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren] - test 3D portraits and Druid forms (debug mode)"] = "  /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren] - test 3D portraits and Druid forms (debug mode)",
    ["  /glu debugstats <old> <new> | reset - exact Strength totals, randomized remaining stats (debug mode)"] = "  /glu debugstats <old> <new> | reset - exact Strength totals, randomized remaining stats (debug mode)",
    ["  /glu debugmilestone <1-1000> | reset - save a custom milestone interval (active in debug mode)"] = "  /glu debugmilestone <1-1000> | reset - save a custom milestone interval (active in debug mode)",
    ["  /glu debugweather <0-4> <0-1> - preview rain (1), snow (2), sandstorm (3), or no effect (0 and 4) in debug mode"] = "  /glu debugweather <0-4> <0-1> - preview rain (1), snow (2), sandstorm (3), or no effect (0 and 4) in debug mode",
    ["  /glu resettimers - clear this character's recorded level timers and best times"] = "  /glu resettimers - clear this character's recorded level timers and best times",
    ["  /glu memory        - print current addon memory usage"] = "  /glu memory        - print current addon memory usage",
    ["  /glu debugreport   - open a copyable report of recent addon errors"] = "  /glu debugreport   - open a copyable report of recent addon errors",
    ["  /glu perf reset    - clear performance counters"] = "  /glu perf reset    - clear performance counters",
    ["  /glu combat        - toggle waiting for combat to end before showing"] = "  /glu combat        - toggle waiting for combat to end before showing",
    ["Duration set to %ds."] = "Duration set to %ds.",
    ["Current duration is %ds. Use /glu duration <seconds>."] = "Current duration is %ds. Use /glu duration <seconds>.",
    ["Mode set to %s (currently resolves to \"%s\")."] = "Mode set to %s (currently resolves to \"%s\").",
    ["Current mode is \"%s\" (resolves to \"%s\"). Use /glu mode <retail|forever|auto>."] = "Current mode is \"%s\" (resolves to \"%s\"). Use /glu mode <retail|forever|auto>.",
    ["Cleared all scanned trainer data. Visit a trainer again to re-scan it."] = "Cleared all scanned trainer data. Visit a trainer again to re-scan it.",
    ["Commands:"] = "Commands:",
} end)

RegisterLocaleBuilder("enUS", function() return {
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Adjust GLU's built-in effects. The slider previews a GLU sound. Custom files and theme sounds use their own volume."] = "Adjust GLU's built-in effects. The slider previews a GLU sound. Custom files and theme sounds use their own volume.",
    ["Adjust GLU's built-in ability reveal sounds. The slider previews a GLU sound. Custom files and theme sounds use their own volume."] = "Adjust GLU's built-in ability reveal sounds. The slider previews a GLU sound. Custom files and theme sounds use their own volume.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Enable \"%s\" to use this option."] = "Enable \"%s\" to use this option.",
    ["Disable \"%s\" to use this option."] = "Disable \"%s\" to use this option.",
    ["This option is only available to Hunters."] = "This option is only available to Hunters.",
    ["This option is only available to Warlocks."] = "This option is only available to Warlocks.",
    ["This option is only available to Druids."] = "This option is only available to Druids.",
    ["Trainer options are only available in WoW: Forever."] = "Trainer options are only available in WoW: Forever.",
    ["Select a textured theme to use this option."] = "Select a textured theme to use this option.",
    ["Select a custom theme pack to use its sounds."] = "Select a custom theme pack to use its sounds.",
    ["Select a portrait ring to change its hue."] = "Select a portrait ring to change its hue.",
    ["Select \"No portrait ring\" to change the portrait border colour."] = "Select \"No portrait ring\" to change the portrait border colour.",
    ["This client does not provide weather information."] = "This client does not provide weather information.",
    ["Bundled trainer data is already available. Enable debug mode to capture trainer data."] = "Bundled trainer data is already available. Enable debug mode to capture trainer data.",
    ["Choose a replacement level-up sound to use this option."] = "Choose a replacement level-up sound to use this option.",
    ["This client does not support separate sound volume controls."] = "This client does not support separate sound volume controls.",
    ["The selected sound uses game or theme volume and cannot be adjusted here."] = "The selected sound uses game or theme volume and cannot be adjusted here.",
    ["Select a profile other than Default to rename or delete it."] = "Select a profile other than Default to rename or delete it.",
    ["Select a character with recorded level times first."] = "Select a character with recorded level times first.",
    ["Select Player 3D portrait to use this option."] = "Select Player 3D portrait to use this option.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Enabling this turns off \"%s\"."] = "Enabling this turns off \"%s\".",
    ["Enabling this turns off \"%s\" and \"%s\"."] = "Enabling this turns off \"%s\" and \"%s\".",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Ability filter"] = "Ability filter",
    ["No filter"] = "No filter",
    ["This level only"] = "This level only",
    ["Latest rank only"] = "Latest rank only",
    ["Choose one filter for the abilities shown in the popup."] = "Choose one filter for the abilities shown in the popup.",
    ["Show all available abilities without a level or rank filter."] = "Show all available abilities without a level or rank filter.",
    ["Temporarily disabled by \"%s\". Your saved setting returns when it is turned off."] = "Temporarily disabled by \"%s\". Your saved setting returns when it is turned off.",
    ["Using a 2D portrait while in Druid form. Your 3D portrait selection and adjustments are kept."] = "Using a 2D portrait while in Druid form. Your 3D portrait selection and adjustments are kept.",
    ["%s (temporarily overridden)"] = "%s (temporarily overridden)",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Adjust supported GLU and theme effects. Previews use the active sound source; audio files use game volume."] = "Adjust supported GLU and theme effects. Previews use the active sound source; audio files use game volume.",
    ["Adjust supported GLU and theme ability reveal sounds. Previews use the active sound source; audio files use game volume."] = "Adjust supported GLU and theme ability reveal sounds. Previews use the active sound source; audio files use game volume.",
    ["The selected sounds are audio files and use the game's volume settings."] = "The selected sounds are audio files and use the game's volume settings.",
    ["Enable \"Use GLU Sounds\" or \"Use Theme Sounds\" to use this option."] = "Enable \"Use GLU Sounds\" or \"Use Theme Sounds\" to use this option.",
    ["No sounds are enabled for this group."] = "No sounds are enabled for this group.",
    ["Only some selected sounds support volume adjustment. Audio files keep using game volume."] = "Only some selected sounds support volume adjustment. Audio files keep using game volume.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Right-click to reveal all remaining abilities."] = "Right-click to reveal all remaining abilities.",
    ["%s: Reveal this ability"] = "%s: Reveal this ability",
    ["%s: Reveal all abilities"] = "%s: Reveal all abilities",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Sound name"] = "Sound name",
    ["Add"] = "Add",
    ["Enter a name for this sound, then press +."] = "Enter a name for this sound, then press +.",
    ["Save this sound in the Sound dropdown for all characters. Reuse a name to update its sound."] = "Save this sound in the Sound dropdown for all characters. Reuse a name to update its sound.",
    ["Enter a sound name and a valid audio path, SoundKit ID or FileDataID first."] = "Enter a sound name and a valid audio path, SoundKit ID or FileDataID first.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["Remove saved sound"] = "Remove saved sound",
    ["Remove the selected user-added sound from the dropdown. The audio file is kept."] = "Remove the selected user-added sound from the dropdown. The audio file is kept.",
    ["Select a user-added sound to remove it from the list."] = "Select a user-added sound to remove it from the list.",
    ["You %s restart World of Warcraft once your sounds have been registered."] = "You %s restart World of Warcraft once your sounds have been registered.",
} end)

RegisterLocaleBuilder("enUS", function() return {
    ["You can also use %s or %s, for example %s or %s, this does not require a restart."] = "You can also use %s or %s, for example %s or %s, this does not require a restart.",
    ["must"] = "must",
} end)
