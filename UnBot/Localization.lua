--[[
    UnBot localization.

    English is the default and the fallback for every locale. Simplified /
    Traditional Chinese clients (zhCN / zhTW) get the original Chinese strings.

    To add another locale: copy the L_EN block, translate the values, and add a
    branch at the bottom that selects it for the matching GetLocale() result.

    NOTE: a handful of *static* window-title labels live in the .xml files
    (text="..." attributes), which cannot read this table. Those are English
    only. Everything generated from Lua (all tooltips, messages, the strategy
    editor, command help) is fully localized here.
]]

local locale = GetLocale()

-- Font used for all Lua-created FontStrings. The Blizzard Latin font does not
-- contain CJK glyphs, so Chinese clients must keep the CJK font or text will
-- not render.
if locale == "zhCN" or locale == "zhTW" then
    UnBotFont = [[Fonts\ZYHei.ttf]]
else
    UnBotFont = [[Fonts\FRIZQT__.TTF]]
end

--==========================================================================--
--  ENGLISH (default / fallback)
--==========================================================================--
local L_EN = {}

-- Short command labels, indexed by command id (0..89).
L_EN.TITLE = {
    [0]  = "Close all windows and sub-button groups",
    [1]  = "Initialize all online bots",
    [2]  = "Initialize selected bot",
    [3]  = "Initialize all bots in party",
    [4]  = "Update random bots",
    [5]  = "Reset selected bot's talents",
    [6]  = "Selected bot: add remaining talents - tab 1",
    [7]  = "Selected bot: add remaining talents - tab 2",
    [8]  = "Selected bot: add remaining talents - tab 3",
    [9]  = "Reset whole party's bot AI",
    [10] = "Reset selected bot's AI",
    [11] = "View bot equipment window",
    [12] = "Initialize bot to your level",
    [13] = "Summon party bots to you",
    [14] = "Summon selected bot to you",
    [15] = "Make party bots follow you",
    [16] = "Make selected bot follow you",
    [17] = "Make party bots learn skills",
    [18] = "Make dead party bots release spirit",
    [19] = "Make selected bot release spirit",
    [20] = "View party bots' quest status",
    [21] = "View selected bot's quest status",
    [22] = "View party bots' current status",
    [23] = "View selected bot's current status",
    [24] = "Make party bots loot",
    [25] = "Make party bots flee",
    [26] = "Tank bots in party flee",
    [27] = "DPS bots in party flee",
    [28] = "Healer bots in party flee",
    [29] = "Melee bots in party flee",
    [30] = "Ranged bots in party flee",
    [31] = "Selected bot flee",
    [32] = "Party bots attack target",
    [33] = "Tank bots in party attack target",
    [34] = "DPS bots in party attack target",
    [35] = "Healer bots in party attack target",
    [36] = "Melee bots in party attack target",
    [37] = "Ranged bots in party attack target",
    [38] = "Bot formation - Arrow",
    [39] = "Bot formation - Defensive",
    [40] = "Bot formation - Near (dense)",
    [41] = "Bot formation - Melee",
    [42] = "Bot formation - Circle",
    [43] = "Bot formation - Line",
    [44] = "Bot formation - Queue",
    [45] = "Bot formation - Shield",
    [46] = "View bot formation",
    [47] = "Whole party stop following",
    [48] = "Selected bot auto-select target",
    [49] = "Selected bot manual-select target",
    [50] = "Druid spell DPS",
    [51] = "Druid bear form",
    [52] = "Druid cat form",
    [53] = "Druid healing mode",
    [54] = "Bot strategy editor",
    [55] = "Paladin Frost Resistance Aura",
    [56] = "Paladin Fire Resistance Aura",
    [57] = "Paladin Devotion (armor) Aura",
    [58] = "Paladin mount-speed aura",
    [59] = "Paladin Blessing of Kings",
    [60] = "Paladin Blessing of Wisdom",
    [61] = "Paladin Blessing of Might",
    [62] = "Whole party AI status",
    [63] = "Selected bot AI status",
    [64] = "View bot bags",
    [65] = "Bot drop item",
    [66] = "Bot equip item",
    [67] = "Bot sell item",
    [68] = "Bot use item",
    [69] = "Bot cast spell",
    [70] = "Whole party leave combat",
    [71] = "Disband whole party",
    [72] = "Show all WoW icons",
    [73] = "Teleport to a specified player",
    [74] = "Bring a chosen random bot online",
    [75] = "View selected bot's non-combat strategy",
    [76] = "Selected bot stop following",
    [77] = "Summon a specified-class bot",
    [78] = "Bring all friends online",
    [79] = "Invite all friends to party",
    [80] = "Ready check",
    [81] = "Bots drink to restore",
    [82] = "Party log out",
    [83] = "Party log in",
    [84] = "Naxxramas",
    [85] = "Reset action",
    [86] = "Bot log out",
    [87] = "Bot log in",
    [88] = "Add whole party as friends",
    [89] = "Bot grind (level up)",
}

-- Long command help, indexed by command id (0..89).
local RED_REFRESH = " (|cffbb0000When the bot's bags change for other reasons this window does not update automatically; click the refresh button to sync. The refresh and all item buttons are disabled while the bot is sitting to eat/drink or casting.|r)"
L_EN.HELP = {
    [0]  = "Close all open bot windows and every expanded sub-command button group. Right-click to close the entire action bar. Type /unbot in chat or a macro to toggle the bot action bar on and off.",
    [1]  = "Re-initialize all online bots, including their level (random within the range set on the server), gear, and skills. This will lag the server, so wait for it to finish and do not run it too often.",
    [2]  = "Based on your current level and item level, initialize the selected bot, including its level, gear, and skills.",
    [3]  = "Based on your current level and item level, initialize all bots in your party, including their level, gear, and skills.",
    [4]  = "Update random bots. When fewer bots are online than the count configured on the server, bring more online; when there are enough, log some off and bring others on.",
    [5]  = "Reset the selected bot's talents. You can then use the 'add remaining talents' commands to switch its spec. After a bot switches talents, run reset AI again (command 9 or 10) so it fights with the new spec. Requires a GM account.",
    [6]  = "Selected bot puts all remaining talent points into its 1st talent tab. If the bot switched talents, run reset AI again (command 9 or 10) so it fights with the new spec.",
    [7]  = "Selected bot puts all remaining talent points into its 2nd talent tab. If the bot switched talents, run reset AI again (command 9 or 10) so it fights with the new spec.",
    [8]  = "Selected bot puts all remaining talent points into its 3rd talent tab. If the bot switched talents, run reset AI again (command 9 or 10) so it fights with the new spec.",
    [9]  = "Reset the AI strategy of all bots in the party. Usually required after a bot switches talents so it starts fighting with the new spec.",
    [10] = "Reset the selected bot's AI strategy. Usually required after the bot switches talents so it starts fighting with the new spec.",
    [11] = "Open the bot equipment window. On each equipment slot, left-click to swap the bot's gear and right-click to unequip it. (Only works for bots in your party.)",
    [12] = "Initialize the selected bot to your own level, resetting its skills and gear to that level. To reset to a different level, type the command manually with the level number at the end.",
    [13] = "Summon (teleport) all party bots to you, including party and raid. Has no effect if you are not in a group.",
    [14] = "Summon (teleport) the selected bot to you. Has no effect if the target is invalid.",
    [15] = "Make all party bots follow you in the chosen formation, taking their roles once combat starts. This also cancels bot fleeing (interrupts the flee command).",
    [16] = "Make the selected bot follow you. Mainly used to interrupt a single bot's fleeing.",
    [17] = "Have all party bots learn the skills they can from the selected trainer NPC, including class and profession trainers. Has no effect if the wrong NPC is selected.",
    [18] = "Make all dead bots in the party release their spirit (then use summon, command 13 or 14, to resurrect them to you). Only works inside instances.",
    [19] = "Make the selected bot release its spirit if it is dead, otherwise no effect (then use summon, command 13 or 14, to resurrect it to you). Only works inside instances.",
    [20] = "View the quest status of all party bots, including how many quests are complete and how many are incomplete.",
    [21] = "View the selected bot's quest status, including how many of its quests are complete and incomplete.",
    [22] = "View the current status of all party bots, including current-level experience percentage, free bag slots, and remaining money.",
    [23] = "View the selected bot's current status, including current-level experience percentage, free bag slots, and remaining money.",
    [24] = "Make all party bots sweep nearby corpses once to loot items.",
    [25] = "Make all party bots flee, abandon combat, and run back to follow you. (Use the follow command, 15 or 16, to cancel this.)",
    [26] = "Make tank-role bots in the party flee, abandon combat, and run back to follow you. (Use the follow command, 15 or 16, to cancel this.)",
    [27] = "Make DPS-role bots in the party flee, abandon combat, and run back to follow you. (Use the follow command, 15 or 16, to cancel this.)",
    [28] = "Make healer-role bots in the party flee, abandon combat, and run back to follow you. (Use the follow command, 15 or 16, to cancel this.)",
    [29] = "Make melee bots in the party flee, abandon combat, and run back to follow you. (Use the follow command, 15 or 16, to cancel this.)",
    [30] = "Make ranged bots in the party flee, abandon combat, and run back to follow you. (Use the follow command, 15 or 16, to cancel this.)",
    [31] = "Make the selected bot flee, abandon combat, and run back to follow you. (Use the follow command, 15 or 16, to cancel this.)",
    [32] = "Make all party bots attack the selected target.",
    [33] = "Make tank-role bots in the party attack the selected target.",
    [34] = "Make DPS-role bots in the party attack the selected target.",
    [35] = "Make healer-role bots in the party attack the selected target.",
    [36] = "Make melee bots in the party attack the selected target.",
    [37] = "Make ranged bots in the party attack the selected target.",
    [38] = "Make all party bots line up in an arrow shape: tank in front, then melee DPS, then ranged DPS, with healers at the back.",
    [39] = "Make all party bots gather closely around you.",
    [40] = "Make all party bots stand around you in the default, very dense formation.",
    [41] = "Make all party bots position themselves in a melee/brawl formation.",
    [42] = "Make all party bots stand in a circle: tanks and melee in the middle, ranged and healers forming a large outer ring.",
    [43] = "Make all party bots stand in a square (phalanx) formation, like an ancient Roman battle line.",
    [44] = "Make all party bots follow you one by one: the next moves only after the previous one finishes, spreading them out.",
    [45] = "Make all party bots spread out and also follow you one by one.",
    [46] = "View the current formation of all party bots.",
    [47] = "Whole party stops moving and holds position, taking their roles only once combat starts, then holding position again afterwards.",
    [48] = "Selected bot auto-selects targets: once in combat it picks its own attack target, and the attack command has no effect on it.",
    [49] = "Selected bot uses manual targeting: in combat you pick its target and it won't auto-switch. In this mode the DPS and TANK strategies are ineffective and the attack command works on the bot.",
    [50] = "Selected druid bot uses spell DPS in combat, switching to Moonkin form if it has it.",
    [51] = "Selected druid bot uses bear / dire bear form to tank in combat.",
    [52] = "Selected druid bot uses cat form for DPS in combat.",
    [53] = "Selected druid bot stays in healing mode in combat.",
    [54] = "Open the strategy editor to configure the selected bot's combat and non-combat strategies in detail.",
    [55] = "Selected paladin bot turns on Frost Resistance Aura.",
    [56] = "Selected paladin bot turns on Fire Resistance Aura.",
    [57] = "Selected paladin bot turns on Devotion Aura (armor).",
    [58] = "Selected paladin bot turns on a mount-speed aura.",
    [59] = "Selected paladin bot casts Blessing of Kings on allies.",
    [60] = "Selected paladin bot casts Blessing of Wisdom on allies.",
    [61] = "Selected paladin bot casts Blessing of Might on allies.",
    [62] = "View the AI status of all party bots.",
    [63] = "View the selected bot's AI status.",
    [64] = "Open the item-view window listing all items in the selected bot's bags. To drop, equip, sell, or use these items, use the later commands." .. RED_REFRESH,
    [65] = "Open the drop-item window listing the selected bot's bag items. Left-click an item to make the bot drop it; right-click to hide it." .. RED_REFRESH,
    [66] = "Open the equip-item window listing the selected bot's bag items. Left-click an item to make the bot equip it; right-click to hide it." .. RED_REFRESH,
    [67] = "Open the sell-item window listing the selected bot's bag items. Left-click an item to make the bot sell it to your currently selected vendor; right-click to hide it." .. RED_REFRESH,
    [68] = "Open the use-item window listing the selected bot's bag items. Left-click an item to make the bot use it on its current target; right-click to hide it." .. RED_REFRESH,
    [69] = "Open the spell window listing the selected bot's combat and non-combat spells. Left-click a spell to make the bot cast it; right-click to hide it. Some spells need a target, so select the correct target first; spells without a target requirement don't need one." .. RED_REFRESH,
    [70] = "Make every player in the party still in combat, including yourself, leave combat. (Requires a GM account.)",
    [71] = "Make all players in the party leave, kicking the bots one by one so you don't lose the group when you leave yourself.",
    [72] = "Open a window listing every icon in the game, for viewing.",
    [73] = "Teleport to the selected player. (Requires a GM account.)",
    [74] = "Open a window showing your friends list and everyone in your guild. Left-click a bot to bring it online; right-click a player to invite it to your party.",
    [75] = "View the selected bot's non-combat strategy.",
    [76] = "Selected bot stops moving and holds position, doing its job once combat starts, then holding position again afterwards.",
    [77] = "Open the bot summon panel to summon a specified-class bot.",
    [78] = "Bring everyone on your friends list online.",
    [79] = "Invite everyone on your friends list to your party; they must be online. If the party fills up during invites it stops, auto-converts to raid, and running the command again invites the rest.",
    [80] = "Perform a ready check in the party so bots automatically restock food, drink, and ammo as needed.",
    [81] = "Make all party bots drink to restore mana.",
    [82] = "Log all party bots off.",
    [83] = "Log all party bots on.",
    [84] = "Enable the Naxxramas module on all party bots.",
    [85] = "Reset the current action of all party bots.",
    [86] = "Log the specified bot off.",
    [87] = "Log the specified bot on.",
    [88] = "Add all party bots as friends.",
    [89] = "Whole party of bots automatically attacks nearby monsters that grant experience.",
}

-- Combat strategies: { command, name, description }. The command is the literal
-- token sent to the bot module and must NOT be translated.
L_EN.STRAT_CO = {
    [1]  = {"grind",         "Free Roam",              "When the bot has no target in combat, it looks for targets within view and attacks."},
    [2]  = {"attack weak",   "Free Attack",            "The bot freely chooses targets to attack in combat."},
    [3]  = {"attack force",  "Passive Attack",         "The bot won't choose targets in combat; you must manually assign the attack target."},
    [4]  = {"tank",          "Tank Single",            "The bot tanks only one mob at a time, moving to the next after it dies."},
    [5]  = {"tank aoe",      "Tank Multiple",          "The bot tanks every mob in the fight."},
    [6]  = {"tank assist",   "Tank Assist",            "The bot assists by attacking the current target of the party's tank."},
    [7]  = {"dps",           "Single-Target DPS",      "The bot focuses one mob at a time, moving to the next after it dies."},
    [8]  = {"dps aoe",       "AoE DPS",                "When there are many mobs, the bot uses AoE skills."},
    [9]  = {"dps assist",    "DPS Assist",             "The bot assists in damaging the party's mobs."},
    [10] = {"dps debuff",    "Damage Buff (DoT)",      "The bot applies damage-over-time debuffs to the target in combat."},
    [11] = {"heal",          "Heal Allies",            "The bot heals injured allies in combat instead of doing DPS."},
    [12] = {"aoe",           "Area Attack",            "The bot uses area-damage skills in combat."},
    [13] = {"flee",          "Keep Distance",          "When its current target reaches melee range, the bot tries to run away."},
    [14] = {"fire",          "Fire Spells",            "The bot uses fire spells on the target. (Mage bots)"},
    [15] = {"fire aoe",      "Fire AoE",               "When there are many mobs, the bot uses fire AoE spells. (Mage bots)"},
    [16] = {"frost",         "Frost Spells",           "The bot uses frost spells on the target. (Mage bots)"},
    [17] = {"frost aoe",     "Frost AoE",              "When there are many mobs, the bot uses frost AoE spells. (Mage bots)"},
    [18] = {"arcane",        "Arcane Spells",          "The bot uses arcane spells on the target. (Mage bots)"},
    [19] = {"threat",        "Threat Control",         "The bot plays conservatively to avoid pulling aggro (overthreat)."},
    [20] = {"conserve mana", "Conserve Mana",          "The bot conserves its mana in combat, lowering its damage output."},
    [21] = {"shadow",        "Shadow Spells",          "The bot uses shadow spells on the target. (Warlock and Priest bots)"},
    [22] = {"shadow aoe",    "Shadow AoE",             "When there are many mobs, the bot uses shadow AoE spells. (Warlock and Priest bots)"},
    [23] = {"shadow debuff", "Shadow Damage Buff",     "The bot applies shadow DoT debuffs to the target. (Warlock and Priest bots)"},
    [24] = {"melee",         "Melee Combat",           "The bot stays in melee range to attack. (Shaman bots)"},
    [25] = {"melee aoe",     "Melee AoE",              "The bot melees for area damage. (Shaman bots)"},
    [26] = {"rshadow",       "Shadow Resistance Aura", "The bot enables Shadow Resistance Aura in combat. (Paladin bots)"},
    [27] = {"rfrost",        "Frost Resistance Aura",  "The bot enables Frost Resistance Aura in combat. (Paladin bots)"},
    [28] = {"rfire",         "Fire Resistance Aura",   "The bot enables Fire Resistance Aura in combat. (Paladin bots)"},
    [29] = {"barmor",        "Devotion (Armor) Aura",  "The bot enables Devotion Aura in combat. (Paladin bots)"},
    [30] = {"bspeed",        "Mount Speed Aura",       "The bot enables a mount-speed aura in combat. (Paladin bots)"},
    [31] = {"rnature",       "Nature Resistance Aura", "The bot enables Nature Resistance Aura in combat. (Hunter bots)"},
    [32] = {"bhealth",       "Health Buff",            "The bot buffs itself and allies with health-boosting buffs in combat."},
    [33] = {"bmana",         "Support Buff",           "The bot buffs itself and allies with support buffs in combat."},
    [34] = {"bdps",          "Offensive Buff",         "The bot buffs itself and allies with offensive buffs in combat."},
    [35] = {"bear",          "Bear / Dire Bear Form",  "The bot shapeshifts into bear form for DPS. (Druid bots)"},
    [36] = {"cat",           "Cat Form",               "The bot shapeshifts into cat form for DPS. (Druid bots)"},
    [37] = {"cat aoe",       "Cat AoE",                "The bot shapeshifts into cat form for area DPS. (Druid bots)"},
    [38] = {"caster",        "Ranged Spell DPS",       "The bot uses ranged spells for DPS. (Druid and Shaman bots)"},
    [39] = {"caster aoe",    "Ranged AoE Spells",      "When there are many mobs, the bot uses ranged AoE spells. (Druid and Shaman bots)"},
    [40] = {"caster debuff", "Ranged Damage Buff",     "The bot applies ranged DoT debuffs to the target. (Druid and Shaman bots)"},
    [41] = {"totems",        "Totems",                 "The bot places totems around itself in combat. (Shaman bots)"},
    [42] = {"loot",          "Loot",                   "The bot loots nearby corpses during combat."},
    [43] = {"naxx",          "Naxxramas",              "The bot's behavior targets the Naxxramas raid. (Only effective inside Naxxramas.)"},
}

-- Non-combat strategies: { command, name, description }.
L_EN.STRAT_NC = {
    [1]  = {"grind",        "Free Roam",      "Out of combat, the bot looks for targets within view and attacks."},
    [2]  = {"move random",  "Wander",         "Out of combat, the bot wanders around when idle."},
    [3]  = {"attack weak",  "Free Attack",    "Out of combat, the bot freely chooses a target the moment combat begins."},
    [4]  = {"attack force", "Passive Attack", "Out of combat, the bot won't attack at all; you must manually assign the target."},
    [5]  = {"bhealth",      "Health Buff",    "Out of combat, the bot buffs itself and allies with health-boosting buffs."},
    [6]  = {"bmana",        "Support Buff",   "Out of combat, the bot buffs itself and allies with support buffs."},
    [7]  = {"bdps",         "Offensive Buff", "Out of combat, the bot buffs itself and allies with offensive buffs."},
    [8]  = {"emote",        "Emote",          "Out of combat, the bot occasionally performs emotes when idle."},
    [9]  = {"food",         "Rest",           "After leaving combat, the bot drinks and eats as needed."},
    [10] = {"loot",         "Loot",           "After leaving combat, the bot loots nearby corpses."},
    [11] = {"stay",         "Stay",           "Out of combat, the bot stands still in place."},
    [12] = {"follow",       "Follow",         "Out of combat, the bot follows the player."},
    [13] = {"quest",        "Quest",          "Out of combat, the bot accepts and turns in quests at the NPC the player is interacting with."},
    [14] = {"naxx",         "Naxxramas",      "The bot's behavior targets the Naxxramas raid. (Only effective inside Naxxramas.)"},
}

-- Command target-type description (used by command tooltips).
L_EN.TARGET_TYPE = {
    [1] = "No target required",
    [2] = "Requires a friendly target",
    [3] = "Requires a hostile target",
    [4] = "Targets the whole party automatically",
}

-- Shared tooltip fragments.
L_EN.TT = {
    TARGET_TYPE   = "Target type:",
    CMD_SENT      = "Command sent:",
    CMD_ID        = "Bot command ID:",
    LCLICK_RUN    = "Left-click: run command",
    RCLICK_GROUP  = "Right-click: toggle pop-out button group",
    RCLICK_APPLY  = "Right-click: apply to quick button",
    RCLICK_CLOSE  = "Right-click: close the main action bar",
}

-- One-off chat / info messages.
L_EN.MSG = {
    NO_TARGET        = "You don't currently have a target.",
    NEED_PLAYER_BOT  = "You need to select a player bot as the target.",
    NOT_IN_PARTY     = "The selected target is not in your party.",
    NOT_LEADER       = "You are not currently the party leader.",
    NO_FRIENDS       = "You don't currently have any friends.",
    NO_VENDOR_TARGET = "You don't currently have a vendor NPC targeted.",
    CLOSE_BAR        = "Closed the bot action bar. Type /unbot in chat to reopen it.",
    WIN_INIT_FAIL    = "Window initialization failed: ",      -- ..reason
    INIT_START       = "Initializing the bot controller...",
    INIT_DONE        = "The bot controller has finished initializing.",
    CMD_NOT_FOUND    = "Command no. %s not found.",            -- string.format
    COMBATSTOP_RAID  = "Raid member %s left combat.",          -- string.format
    COMBATSTOP_PARTY = "Party member %s left combat.",         -- string.format
    OPEN_ONLINE_FAIL = "Failed to open the Online window.",
    ALREADY_IN_PARTY = "%s is already in your party.",         -- string.format
    EQUIP_THIS_ITEM  = "Left-click: have %s equip this item.", -- string.format
}

-- Strategy editor UI.
L_EN.UI = {
    STRAT_EDITOR_SUFFIX = " Strategy Editor",        -- name .. this
    COMBAT_STRAT        = "Combat Strategy",
    NONCOMBAT_STRAT     = "Non-Combat Strategy",
    ACTIVE              = " Active",
    INACTIVE            = " Inactive",
    STRAT_NOTE          = "Some strategies don't work for certain classes; even if activated they'll be rejected by the bot, and some strategies are mutually exclusive.",
    CMD_SENT            = " Command sent:",
    CLICK_DEACTIVATE    = " Click: deactivate this strategy",
    CLICK_ACTIVATE      = " Click: activate this strategy",
}

-- Bag / item / spell windows.
L_EN.BAGS = {
    -- bag-type button labels
    TAB_VIEW   = "View",
    TAB_EQUIP  = "Equip",
    TAB_DROP   = "Drop",
    TAB_SELL   = "Sell",
    TAB_USE    = "Use",
    -- window header action phrases (leading space matches original layout)
    WIN_ICONS  = " All Icons",
    WIN_VIEW   = " View Items",
    WIN_DROP   = " Drop Items",
    WIN_EQUIP  = " Equip Items",
    WIN_SELL   = " Sell Items",
    WIN_USE    = " Use Items",
    WIN_SPELLS = " Cast Spells",
    -- buttons / labels
    REFRESH    = "Refresh",
    PAGE       = "Page %s / %s",          -- string.format
    QTY_OWNED  = "Quantity owned:",
    SPELL_ID   = "Spell ID:",
    INDEX      = "Index:",
    -- spell cost / cast tooltip
    COST_MANA     = "Costs %s mana",
    COST_RAGE     = "Costs %s rage",
    COST_ENERGY   = "Costs %s energy",
    COST_RESOURCE = "Costs %s resource",
    SELF_CAST     = "Self-cast",
    RANGE_YD      = "%s yd range",
    INSTANT_CAST  = "Instant cast",
    SEC_CAST      = "%s sec cast",
    -- right-click hide hints
    HIDE_ITEM  = "Right-click: hide this item",
    HIDE_SPELL = "Right-click: hide this spell",
    HIDE_ICON  = "Right-click: hide this icon",
    -- left-click do hint: "Left-click: have <bot> <action>"
    LCLICK_DO  = "Left-click: have %s%s",
    NEED_QUERY_ITEM = "This item hasn't appeared in your bags. The server must be queried; click the refresh button at the bottom to show it again.",
}

-- Quest reward popup.
L_EN.QR = {
    TITLE_SUFFIX  = " |cffcccc00Quest Reward|r",   -- name .. this
    LABEL_MISSING = "Quest reward panel label %s not found; failed to set player name %s.", -- format(labelName, name)
    NEED_QUERY    = "This item hasn't appeared on your client yet. Wait a moment for the server query, then hover over it again.",
    PICK          = "Left-click: have %s choose this quest reward.",  -- string.format
}

-- NPC bot summon panel.
L_EN.NPC = {
    TITLE           = "Summon NPC bot by class",
    SUMMON_DESC_PRE = "Summon a bot. This bot is a ",     -- .. class
    SELECT_SELF_NPC = "Before using this command, select yourself or an NPC bot.",
    SUMMON          = "Summon %s Bot",                    -- string.format(class)
    WARRIOR = "Warrior",
    MAGE    = "Mage",
    ROGUE   = "Rogue",
    DRUID   = "Druid",
    HUNTER  = "Hunter",
    SHAMAN  = "Shaman",
    PRIEST  = "Priest",
    WARLOCK = "Warlock",
    PALADIN = "Paladin",
    DK      = "Death Knight",
    DISBAND_T = "Disband NPC bots",
    DISBAND_D = "Disband the selected NPC bot. Select yourself to disband all NPC bots.",
    RESET_T   = "Reset NPC bots",
    RESET_D   = "Reset the selected NPC bot. Select yourself to reset all NPC bots.",
    STAY_T    = "NPC bots stay",
    STAY_D    = "Make all NPC bots stay in place.",
    FOLLOW_T  = "NPC bots follow",
    FOLLOW_D  = "Make all NPC bots follow you.",
    REVIVE_T  = "NPC bots revive",
    REVIVE_D  = "After everyone leaves combat, revive dead NPC bots in the party.",
}

-- Online panel.
L_EN.ONLINE = {
    MEMBER_FMT = "|cffcc00cc%s|r    |cffffcc00Level %d|r",   -- string.format(name, level)
}

-- Equipment inventory overlay (Inspect frame).
L_EN.EQUIP = {
    HELP_TEXT = "On equipment slots: left-click to swap gear, right-click to unequip.",
}

-- Key bindings.
L_EN.BIND = {
    HEADER = "|cff0000ffBot Control Action Bar|r",
    CMD    = "Bot command hotkey %d",     -- string.format(n)
    CLOSE  = "Bot window close hotkey",
}

--==========================================================================--
--  SIMPLIFIED / TRADITIONAL CHINESE (original strings)
--==========================================================================--
local L_CN = {}

L_CN.TITLE = {
    [0]  = "关闭所有窗口和子按钮组",
    [1]  = "初始化全体在线机器人",
    [2]  = "初始化选定的机器人",
    [3]  = "初始化队伍中所有机器人",
    [4]  = "更新随机机器人",
    [5]  = "选定机器人重置天赋",
    [6]  = "选定机器人加剩余天赋-1",
    [7]  = "选定机器人加剩余天赋-2",
    [8]  = "选定机器人加剩余天赋-3",
    [9]  = "重置全队机器人AI",
    [10] = "重置选择机器人AI",
    [11] = "查看机器人装备界面",
    [12] = "初始化机器人到你自己的等级",
    [13] = "传送队中机器人到你的身边来",
    [14] = "传送选择机器人到你的身边来",
    [15] = "让队中机器人跟随自己移动",
    [16] = "选择机器人跟随自己移动",
    [17] = "让队中机器人学习技能",
    [18] = "让队中死亡的机器人释放灵魂",
    [19] = "让选择的机器人释放灵魂",
    [20] = "查看队中机器人任务状态",
    [21] = "查看选择机器人任务状态",
    [22] = "查看队中机器人当前状态",
    [23] = "查看选择机器人当前状态",
    [24] = "让队中机器人拾取道具",
    [25] = "让队中机器人逃跑",
    [26] = "队中tank职业机器人逃跑",
    [27] = "队中dps职业机器人逃跑",
    [28] = "队中治疗职业机器人逃跑",
    [29] = "队中近战机器人逃跑",
    [30] = "队中远程机器人逃跑",
    [31] = "选择的机器人逃跑",
    [32] = "队中机器人攻击目标",
    [33] = "队中tank职业机器人攻击目标",
    [34] = "队中dps职业机器人攻击目标",
    [35] = "队中治疗职业机器人攻击目标",
    [36] = "队中近战机器人攻击目标",
    [37] = "队中远程机器人攻击目标",
    [38] = "机器人队形-箭头型",
    [39] = "机器人队形-防御型",
    [40] = "机器人队形-密集",
    [41] = "机器人队形-混战",
    [42] = "机器人队形-圆形",
    [43] = "机器人队形-排列成行",
    [44] = "机器人队形-排队",
    [45] = "机器人队形-散列",
    [46] = "查看队中机器人队形",
    [47] = "全队停止跟随",
    [48] = "选择机器人自动选择目标",
    [49] = "选择机器人手动选择目标",
    [50] = "德鲁伊法术dps",
    [51] = "德鲁伊熊形态",
    [52] = "德鲁伊猎豹形态",
    [53] = "德鲁伊治疗模式",
    [54] = "机器人策略编辑器",
    [55] = "圣骑士冰抗光环",
    [56] = "圣骑士火抗光环",
    [57] = "圣骑士护甲光环",
    [58] = "圣骑士坐骑光环",
    [59] = "圣骑士王者祝福",
    [60] = "圣骑士智慧祝福",
    [61] = "圣骑士力量祝福",
    [62] = "全队AI状态",
    [63] = "选择机器人AI状态",
    [64] = "查看机器人背包",
    [65] = "机器人丢弃道具",
    [66] = "机器人装备道具",
    [67] = "机器人卖出道具",
    [68] = "机器人使用道具",
    [69] = "机器人施放技能",
    [70] = "全队脱离战斗",
    [71] = "全队解散",
    [72] = "魔兽世界所有图标展示",
    [73] = "传送到指定的玩家面前",
    [74] = "选择随机机器人上线",
    [75] = "查看选择机器人的非战斗策略",
    [76] = "选择机器人停止跟随",
    [77] = "召唤指定职业机器人",
    [78] = "让好友全部上线",
    [79] = "邀请全部好友加入队伍",
    [80] = "就位确认",
    [81] = "机器人喝水恢复",
    [82] = "队伍下线",
    [83] = "队伍上线",
    [84] = "纳克萨玛斯",
    [85] = "重置动作",
    [86] = "机器人下线",
    [87] = "机器人上线",
    [88] = "添加全队好友",
    [89] = "机器人练级",
}

local RED_REFRESH_CN = "(|cffbb0000机器人的背包因为其它原因发生变化的时候，这个窗口不会同步变化，需要手动点击刷新按钮才能同步，机器人在坐地板吃喝和施法过程中刷新按钮和所有道具按钮无效|r)"
L_CN.HELP = {
    [0]  = "关闭所有打开的机器人窗口和所有展开的子命令按钮组，鼠标右键可以关闭整个动作条，可以在聊天栏或者宏里输入/unbot来回切换机器人动作条的显示和关闭。",
    [1]  = "重新初始化全体在线机器人，包括它们的等级(后台设置的等级范围间随机)、装备、技能，执行后会卡服务器，需要等待，不可频繁执行。",
    [2]  = "根据当前角色等级和装等，初始化选定的机器人，包括它的等级、装备、技能",
    [3]  = "根据当前角色等级和装等，初始化队伍中所有机器人，包括它的等级、装备、技能",
    [4]  = "更新随机机器人，在线机器人不够后台设置的数量时，补充机器人上线。数量足够时下线一部分再上线一部分。",
    [5]  = "选定机器人重置天赋，然后可以用机器人加剩余天赋的命令，实现让机器人切换天赋。如果机器人切换了天赋，则需要再执行一次reset ai来让机器人工作在新的天赋里(9或10号命令)。需要你是GM帐号才有效。",
    [6]  = "选定机器人，让它将剩余天赋点全部加到其第1个类型页的天赋上去。如果机器人切换了天赋，则需要再执行一次reset ai来让机器人工作在新的天赋里(9或10号命令reset ai)。",
    [7]  = "选定机器人，让它将剩余天赋点全部加到其第2个类型页的天赋上去。如果机器人切换了天赋，则需要再执行一次reset ai来让机器人工作在新的天赋里(9或10号命令reset ai)。",
    [8]  = "选定机器人，让它将剩余天赋点全部加到其第3个类型页的天赋上去。如果机器人切换了天赋，则需要再执行一次reset ai来让机器人工作在新的天赋里(9或10号命令reset ai)。",
    [9]  = "重置队伍中所有机器人的AI策略，机器人切换了天赋以后通常都需要执行这个命令，让机器人开始用新的天赋战斗。",
    [10] = "重置选择的机器人的AI策略，机器人切换了天赋以后通常都需要执行这个命令，让机器人开始用新的天赋战斗。",
    [11] = "打开机器人装备界面，在每个装备槽位上，鼠标左键单击更换机器人的装备，鼠标右键单击卸下机器人的装备。(只对队伍中的机器人有效)",
    [12] = "初始化选择目标机器人到你自己的等级，重置其技能、装备到这个等级，如果希望重置到其它等级，需要手动输入命令，最后带等级数字。",
    [13] = "传送队中机器人到你的身边来，包括小队和团队全体机器人，如果没有在队伍里，则无效。",
    [14] = "传送选择的机器人到你的身边来，如果选择的目标不正确则无效。",
    [15] = "让队伍里全部机器人按照指定的阵形跟随自己移动，进入战斗后各司其职。同时可以终止机器人逃跑(打断flee命令)。",
    [16] = "让选择机器人跟随自己移动，主要针对希望打断单个机器人的逃跑。",
    [17] = "让全队的机器人在选择的训练师npc处学习它可以学习的技能，包括职业训练师和专业训练师，没有选择正确的npc则无效。",
    [18] = "让队伍中死亡的所有机器人释放灵魂（然后可以用summon-传送命令让机器人复活到你身边，13或14号命令summon），该命令只适用于副本中。",
    [19] = "让选择的机器人释放灵魂，如果它已经死亡的话，否则无效。（然后可以用summon-传送命令让机器人复活到你身边，13或14号命令summon），该命令只适用于副本中。",
    [20] = "查看队伍中所有机器人的任务状态，包括有多少任务是完成状态，多少任务是未完成状态。",
    [21] = "查看选择的机器人的任务状态，包括它有多少任务是完成状态，多少任务是未完成状态。",
    [22] = "查看队伍中所有机器人的当前状态，包括：当前等级已经有百分之多少的经验，剩余背包格子数量，剩余钱数量。",
    [23] = "查看选择的机器人的当前状态，包括：当前等级已经有百分之多少的经验，剩余背包格子数量，剩余钱数量。",
    [24] = "让队伍中所有机器人，主动扫荡一次周围的尸体拾取道具",
    [25] = "让队伍中的所有机器人逃跑，放弃战斗，并跑向你自己的位置跟随你。(可以用follow跟随命令取消这个效果，15或16号命令follow)",
    [26] = "让队伍中的tank职业的机器人逃跑，放弃战斗，并跑向你自己的位置跟随你。(可以用follow跟随命令取消这个效果，15或16号命令follow)",
    [27] = "让队伍中的dps职业的机器人逃跑，放弃战斗，并跑向你自己的位置跟随你。(可以用follow跟随命令取消这个效果，15或16号命令follow)",
    [28] = "让队伍中的治疗职业的机器人逃跑，放弃战斗，并跑向你自己的位置跟随你。(可以用follow跟随命令取消这个效果，15或16号命令follow)",
    [29] = "让队伍中的近战职业的机器人逃跑，放弃战斗，并跑向你自己的位置跟随你。(可以用follow跟随命令取消这个效果，15或16号命令follow)",
    [30] = "让队伍中的远程职业的机器人逃跑，放弃战斗，并跑向你自己的位置跟随你。(可以用follow跟随命令取消这个效果，15或16号命令follow)",
    [31] = "让选择的机器人逃跑，放弃战斗，并跑向你自己的位置跟随你。(可以用follow跟随命令取消这个效果，15或16号命令follow)",
    [32] = "让队伍中的所有机器人攻击选择的目标。",
    [33] = "让队伍中的tank职业的机器人攻击选择的目标。",
    [34] = "让队伍中的dps职业的机器人攻击选择的目标。",
    [35] = "让队伍中的治疗职业的机器人攻击选择的目标。",
    [36] = "让队伍中的近战职业的机器人攻击选择的目标。",
    [37] = "让队伍中的远程职业的机器人攻击选择的目标。",
    [38] = "让队伍中的所有机器人，按照一个箭头的形状站位，tank站最前，近战dps其次，远程dps再次，治疗最后排。",
    [39] = "让队伍中的所有机器人，集中在自己身边站位。",
    [40] = "让队伍中的所有机器人，按照默认的方式站立在你的周围，非常密集的站位。",
    [41] = "让队伍中的所有机器人，按照混战的模式进行站位。",
    [42] = "让队伍中的所有机器人，按照一个圆形的形状站位，tank和近战在中间，远程和治疗在外围围成一个大的圈站位。",
    [43] = "让队伍中的所有机器人，按照一个方阵的形状站位，就像古罗马战场方阵一样。",
    [44] = "让队伍中的所有机器人，一个一个的跟随你移动，第1个移动结束后，第2个才开始移动，分散站位。",
    [45] = "让队伍中的所有机器人，分散开站位，并且也是一个一个跟随你移动。",
    [46] = "查看队伍中的所有机器人的当前队形。",
    [47] = "全队停止移动，原地站位，进入战斗后才各司其职，退出战斗后继续原地站位。",
    [48] = "选择机器人自动选择目标，一旦进入战斗后，机器人自动选择攻击目标，attack命令对机器人无效。",
    [49] = "选择机器人手动选择目标，进入战斗后，机器人由玩家手动选择攻击指定目标，不会自动切换，也就是说这种作战模式下DPS和TANK的策略无效，attack命令对机器人有效",
    [50] = "选择的德鲁伊机器人战斗中使用法术dps，如果有枭兽形态就使用。",
    [51] = "选择的德鲁伊机器人战斗中使用熊或巨熊形态拉怪。",
    [52] = "选择的德鲁伊机器人战斗中使用猎豹形态dps。",
    [53] = "选择的德鲁伊机器人战斗中处于治疗模式。",
    [54] = "打开策略编辑器窗口，对选择的机器人进行战斗中和非战斗策略的详细设置。",
    [55] = "选择的圣骑士机器人开启冰霜抗性光环。",
    [56] = "选择的圣骑士机器人开启火焰抗性光环。",
    [57] = "选择的圣骑士机器人开启护甲防御光环。",
    [58] = "选择的圣骑士机器人开启坐骑速度光环。",
    [59] = "选择的圣骑士机器人使用王者祝福给队友buff。",
    [60] = "选择的圣骑士机器人使用智慧祝福给队友buff。",
    [61] = "选择的圣骑士机器人使用力量祝福给队友buff。",
    [62] = "查看队伍中的所有机器人的AI状态。",
    [63] = "查看选择的机器人的AI状态。",
    [64] = "打开查看道具窗口，列出选择的机器人当前背包里的所有道具供你查看，如果需要丢弃、装备或使用这些道具，请用后面的命令。" .. RED_REFRESH_CN,
    [65] = "打开丢弃道具窗口，列出选择的机器人当前背包里的所有道具供你查看，左键点击某道具让机器人丢弃它，右键点击某道具隐藏这个道具。" .. RED_REFRESH_CN,
    [66] = "打开装备道具窗口，列出选择的机器人当前背包里的所有道具供你查看，左键点击某道具让机器人装备它，右键点击某道具隐藏这个道具。" .. RED_REFRESH_CN,
    [67] = "打开卖出道具窗口，列出选择的机器人当前背包里的所有道具供你查看，左键点击某道具让机器人卖出它到你当前选择的商人，右键点击某道具隐藏这个道具。" .. RED_REFRESH_CN,
    [68] = "打开使用道具窗口，列出选择的机器人当前背包里的所有道具供你查看，左键点击某道具让机器人对它的当前目标使用这个道具，右键点击某道具隐藏这个道具。" .. RED_REFRESH_CN,
    [69] = "打开技能窗口，列出选择的机器人拥有的战斗技能和非战斗技能，可以在窗口中左键点击技能让机器人施放，右键点击技能隐藏这个技能，施放的技能可能有目标需求，点击前需要选择正确的目标，不需要目标的技能就不能选择目标。" .. RED_REFRESH_CN,
    [70] = "让队伍里所有处于战斗状态中的玩家，包括你自己在内，全部脱离战斗状态。(需要你是GM帐号才有效。)",
    [71] = "让队伍中的所有玩家离队，可以让机器人逐个退队，避免你自己离队后组不上这些机器人。",
    [72] = "打开窗口，列出魔兽世界游戏里所有的图标，以供观赏。",
    [73] = "传送到选定的人物面前。(需要你是GM帐号才有效。)",
    [74] = "打开窗口，显示你的好友列表和所在工会里的全部玩家，可以鼠标左键点击某个机器人让它上线，鼠标右键点击某个玩家邀请它加入队伍。",
    [75] = "查看选择机器人的非战斗策略",
    [76] = "选择机器人停止移动，原地站位，进入战斗后该干什么就干什么，退出战斗后继续原地站位。",
    [77] = "打开机器人召唤面板，召唤指定指定职业机器人。",
    [78] = "让你的好友名单中的所有人上线。",
    [79] = "邀请你的好友名单中的所有人加入你的队伍，他们必须在线。如果邀请过程中小队成员满，会停止邀请，自动转换团队，再次执行该命令就可以邀请其余玩家了。",
    [80] = "执行一次队伍里的就位确认，让机器人根据情况自动补充吃喝和弹药箭矢。",
    [81] = "让队伍中所有机器人喝水恢复魔法。",
    [82] = "让队伍中所有机器人下线。",
    [83] = "让队伍中所有机器人上线。",
    [84] = "队伍中所有机器人启用纳克萨玛斯模块。",
    [85] = "重置队伍中所有机器人的当前动作。",
    [86] = "让指定机器人下线。",
    [87] = "让指定机器人上线。",
    [88] = "添加全队机器人为好友。",
    [89] = "全队机器人自动攻击附近能够提升经验值的怪物。",
}

L_CN.STRAT_CO = {
    [1]  = {"grind",         "自主活动",     "机器人在战斗中没有目标时自己在视野内寻找目标进行攻击。"},
    [2]  = {"attack weak",   "自由攻击",     "机器人在战斗中会自由选择目标攻击。"},
    [3]  = {"attack force",  "被动攻击",     "机器人在战斗中不会选择目标，必须你手动指定攻击目标。"},
    [4]  = {"tank",          "拉住单个怪",   "机器人只单独拉住一个怪，打死后再拉下一个。"},
    [5]  = {"tank aoe",      "拉住多个怪",   "机器人在战斗中的所有怪都是拉住的目标。"},
    [6]  = {"tank assist",   "坦克协助",     "机器人协助攻击队伍中的坦克角色的当前目标。"},
    [7]  = {"dps",           "单体DPS",      "机器人只单独输出一个怪，打死后再输出下一个怪。"},
    [8]  = {"dps aoe",       "群体AOE",      "机器人在战斗中的怪比较多时，会使用AOE技能输出。"},
    [9]  = {"dps assist",    "DPS协助",      "机器人协助输出队伍中的怪。"},
    [10] = {"dps debuff",    "伤害性BUFF",   "机器人在战斗中会给目标施放持续性伤害BUFF。"},
    [11] = {"heal",          "治疗队友",     "机器人在战斗中会给受伤的队友进行治疗，不再进行DPS输出。"},
    [12] = {"aoe",           "群体攻击",     "机器人在战斗中会使用群体伤害性技能。"},
    [13] = {"flee",          "拉开距离",     "机器人在战斗中被它当前目标近身时，会尝试跑开距离。"},
    [14] = {"fire",          "火焰法术",     "机器人在战斗中使用火焰法术对目标进行输出。(针对法师机器人)"},
    [15] = {"fire aoe",      "火焰AOE",      "机器人在战斗中的怪比较多时，会使用火焰AOE法术输出。(针对法师机器人)"},
    [16] = {"frost",         "冰霜法术",     "机器人在战斗中使用冰霜法术对目标进行输出。(针对法师机器人)"},
    [17] = {"frost aoe",     "冰霜AOE",      "机器人在战斗中的怪比较多时，会使用冰霜AOE法术输出。(针对法师机器人)"},
    [18] = {"arcane",        "奥术法术",     "机器人在战斗中使用奥术法术对目标进行输出。(针对法师机器人)"},
    [19] = {"threat",        "仇恨控制",     "机器人在战斗中会保守输出，防止OT。"},
    [20] = {"conserve mana", "能量控制",     "机器人在战斗中会节约使用自己的法力，降低输出能力。"},
    [21] = {"shadow",        "暗影法术",     "机器人在战斗中使用暗影法术对目标进行输出。(针对术士和牧师机器人)"},
    [22] = {"shadow aoe",    "暗影AOE",      "机器人在战斗中的怪比较多时，会使用暗影AOE法术输出。(针对术士和牧师机器人)"},
    [23] = {"shadow debuff", "暗影伤害BUFF", "机器人在战斗中会给目标施放暗影持续性伤害BUFF。(针对术士和牧师机器人)"},
    [24] = {"melee",         "近身战斗",     "机器人在战斗中始终靠近目标进行攻击。(针对萨满机器人)"},
    [25] = {"melee aoe",     "近身群体攻击", "机器人在战斗中靠近目标进行群体攻击。(针对萨满机器人)"},
    [26] = {"rshadow",       "暗影抗性光环", "机器人在战斗中开启暗影抗性光环。(针对圣骑士机器人)"},
    [27] = {"rfrost",        "冰霜抗性光环", "机器人在战斗中开启冰霜抗性光环。(针对圣骑士机器人)"},
    [28] = {"rfire",         "火焰抗性光环", "机器人在战斗中开启火焰抗性光环。(针对圣骑士机器人)"},
    [29] = {"barmor",        "护甲防御光环", "机器人在战斗中开启护甲防御光环。(针对圣骑士机器人)"},
    [30] = {"bspeed",        "坐骑速度光环", "机器人在战斗中开启坐骑速度光环。(针对圣骑士机器人)"},
    [31] = {"rnature",       "自然抗性光环", "机器人在战斗中开启自然抗性光环。(针对猎人机器人)"},
    [32] = {"bhealth",       "生命BUFF",     "机器人在战斗中为自己和队友上提高生命的BUFF。"},
    [33] = {"bmana",         "辅助性BUFF",   "机器人在战斗中为自己和队友上辅助性的BUFF。"},
    [34] = {"bdps",          "进攻性BUFF",   "机器人在战斗中为自己和队友上进攻性的BUFF。"},
    [35] = {"bear",          "熊和巨熊形态", "机器人在战斗中变身为熊进行DPS输出。(针对德鲁伊机器人)"},
    [36] = {"cat",           "猎豹形态",     "机器人在战斗中变身为猎豹进行DPS输出。(针对德鲁伊机器人)"},
    [37] = {"cat aoe",       "猎豹群体攻击", "机器人在战斗中变身为猎豹进行群体输出。(针对德鲁伊机器人)"},
    [38] = {"caster",        "远程法术输出", "机器人在战斗中使用远程法术进行输出。(针对德鲁伊和萨满机器人)"},
    [39] = {"caster aoe",    "远程群体法术", "机器人在战斗中的怪比较多时，使用远程AOE法术进行输出。(针对德鲁伊和萨满机器人)"},
    [40] = {"caster debuff", "远程伤害BUFF", "机器人在战斗中会给目标施放远程持续性伤害BUFF。(针对德鲁伊和萨满机器人)"},
    [41] = {"totems",        "图腾",         "机器人在战斗中会放置一些图腾在身边。(针对萨满机器人)"},
    [42] = {"loot",          "拾取",         "机器人在战斗中会拾取周围尸体掉落。"},
    [43] = {"naxx",          "纳克萨玛斯",   "机器人的行为将针对纳克萨玛斯副本。（只在纳克萨玛斯副本中有效）"},
}

L_CN.STRAT_NC = {
    [1]  = {"grind",        "自主活动", "非战斗时，机器人在视野内寻找目标进行攻击。"},
    [2]  = {"move random",  "胡乱移动", "非战斗时，机器人无聊了会胡乱跑动。"},
    [3]  = {"attack weak",  "自由攻击", "非战斗时，机器人在进入战斗瞬间自由选择目标攻击。"},
    [4]  = {"attack force", "被动攻击", "非战斗时，机器人不会进行任何攻击，必须你手动指定攻击目标。"},
    [5]  = {"bhealth",      "生命BUFF", "非战斗时，机器人会给自己和队友上提高生命的BUFF。"},
    [6]  = {"bmana",        "辅助性BUFF", "非战斗时，机器人会给自己和队友上辅助性BUFF。"},
    [7]  = {"bdps",         "进攻性BUFF", "非战斗时，机器人会给自己和队友上进攻性BUFF。"},
    [8]  = {"emote",        "表情",     "非战斗时，机器人无聊时会不定时做一些表情动作。"},
    [9]  = {"food",         "休息",     "脱离战斗后，机器人根据情况给自己喝水和吃面包。"},
    [10] = {"loot",         "拾取",     "脱离战斗后，机器人会拾取周围尸体掉落。"},
    [11] = {"stay",         "停留",     "非战斗时，机器人原地站立不动。"},
    [12] = {"follow",       "跟随",     "非战斗时，机器人跟随玩家移动。"},
    [13] = {"quest",        "任务",     "非战斗时，机器人会对玩家当前交互的NPC进行接受和完成任务。"},
    [14] = {"naxx",         "纳克萨玛斯", "机器人的行为将针对纳克萨玛斯副本。（只在纳克萨玛斯副本中有效）"},
}

L_CN.TARGET_TYPE = {
    [1] = "不需要选择目标",
    [2] = "需要选择友方目标",
    [3] = "需要选择敌对目标",
    [4] = "以队伍全体作为目标",
}

L_CN.TT = {
    TARGET_TYPE  = "目标类型：",
    CMD_SENT     = "执行命令：",
    CMD_ID       = "机器人命令ID：",
    LCLICK_RUN   = "鼠标左键单击：执行命令",
    RCLICK_GROUP = "鼠标右键单击：切换弹出按钮组",
    RCLICK_APPLY = "鼠标右键单击：应用到快捷按钮",
    RCLICK_CLOSE = "鼠标右键单击：关闭主动作条",
}

L_CN.MSG = {
    NO_TARGET        = "你当前没有选择目标。",
    NEED_PLAYER_BOT  = "需要选择一个玩家机器人作为目标。",
    NOT_IN_PARTY     = "选择目标不在你的队伍中。",
    NOT_LEADER       = "你当前不是队伍领袖。",
    NO_FRIENDS       = "你当前没有好友。",
    NO_VENDOR_TARGET = "你当前没有选择商人NPC目标。",
    CLOSE_BAR        = "关闭机器人动作条，聊天栏输入/unbot重新打开动作条。",
    WIN_INIT_FAIL    = "窗口初始化失败：",
    INIT_START       = "开始初始化机器人控制器",
    INIT_DONE        = "机器人控制器已经初始化完成",
    CMD_NOT_FOUND    = "没有找到 %s 号命令。",
    COMBATSTOP_RAID  = "团队中的 %s 脱离战斗",
    COMBATSTOP_PARTY = "小队中的 %s 脱离战斗",
    OPEN_ONLINE_FAIL = "打开Online窗口失败。",
    ALREADY_IN_PARTY = "%s已经在你的队伍中了。",
    EQUIP_THIS_ITEM  = "鼠标左键单击：让 %s 装备这个道具。",
}

L_CN.UI = {
    STRAT_EDITOR_SUFFIX = "策略编辑器",
    COMBAT_STRAT        = "战斗策略",
    NONCOMBAT_STRAT     = "非战斗策略",
    ACTIVE              = " 已激活",
    INACTIVE            = " 未激活",
    STRAT_NOTE          = "有些策略对某些职业无效，即使激活了这些策略，也会被机器人拒绝掉，并且某些策略是相互排斥的。",
    CMD_SENT            = " 执行命令：",
    CLICK_DEACTIVATE    = " 鼠标单击：取消该策略",
    CLICK_ACTIVATE      = " 鼠标单击：激活该策略",
}

L_CN.BAGS = {
    TAB_VIEW   = "查看",
    TAB_EQUIP  = "装备",
    TAB_DROP   = "丢弃",
    TAB_SELL   = "卖出",
    TAB_USE    = "使用",
    WIN_ICONS  = " 所有图标展示",
    WIN_VIEW   = " 查看道具",
    WIN_DROP   = " 丢弃道具",
    WIN_EQUIP  = " 装备道具",
    WIN_SELL   = " 卖出道具",
    WIN_USE    = " 使用道具",
    WIN_SPELLS = " 施放技能",
    REFRESH    = "刷新",
    PAGE       = "第 %s - %s 页",
    QTY_OWNED  = "拥有数量：",
    SPELL_ID   = "法术ID：",
    INDEX      = "索引顺序：",
    COST_MANA     = "消耗%s法力",
    COST_RAGE     = "消耗%s怒气",
    COST_ENERGY   = "消耗%s能量",
    COST_RESOURCE = "消耗%s资源",
    SELF_CAST     = "自我施法",
    RANGE_YD      = "%s码距离",
    INSTANT_CAST  = "立即施法",
    SEC_CAST      = "%s秒施法",
    HIDE_ITEM  = "鼠标右键单击：隐藏此道具",
    HIDE_SPELL = "鼠标右键单击：隐藏此技能",
    HIDE_ICON  = "鼠标右键单击：隐藏此图标",
    LCLICK_DO  = "鼠标左键单击：让 %s %s",
    NEED_QUERY_ITEM = "该道具没有在你的背包出现过，需要查询服务器，请点击界面下方的刷新按钮重新显示",
}

L_CN.QR = {
    TITLE_SUFFIX  = " |cffcccc00完成任务选择奖励|r",
    LABEL_MISSING = "完成任务奖励面板Label %s 未找到，设置玩家名失败 %s",
    NEED_QUERY    = "该道具没有在你的客户端出现过，需要等待片刻查询服务器后再次将鼠标移动到这个道具上。",
    PICK          = "鼠标左键单击：让 %s 选择这个任务奖励",
}

L_CN.NPC = {
    TITLE           = "机器人指定职业上线",
    SUMMON_DESC_PRE = "召唤一个机器人，这个机器人是一个",
    SELECT_SELF_NPC = "使用命令前需要先选择自己或者是某个NPC机器人。",
    SUMMON          = "召唤%sBOT",
    WARRIOR = "战士",
    MAGE    = "法师",
    ROGUE   = "盗贼",
    DRUID   = "德鲁伊",
    HUNTER  = "猎人",
    SHAMAN  = "萨满",
    PRIEST  = "牧师",
    WARLOCK = "术士",
    PALADIN = "圣骑士",
    DK      = "死亡骑士",
    DISBAND_T = "解散NPC机器人",
    DISBAND_D = "解散选择的NPC机器人。选择你自己将解散所有NPC机器人。",
    RESET_T   = "重置NPC机器人",
    RESET_D   = "重置所选定的NPC机器人，选定自己将重置所有NPC机器人。",
    STAY_T    = "NPC机器人停留",
    STAY_D    = "让全队NPC机器人停留在原地不动。",
    FOLLOW_T  = "NPC机器人跟随",
    FOLLOW_D  = "让全队NPC机器人跟随你移动。",
    REVIVE_T  = "NPC机器人复活",
    REVIVE_D  = "在全体脱离战斗后，复活队伍中死亡的NPC机器人。",
}

L_CN.ONLINE = {
    MEMBER_FMT = "|cffcc00cc%s|r    |cffffcc00%d 级|r",
}

L_CN.EQUIP = {
    HELP_TEXT = "在装备槽中:鼠标左键点击更换装备,鼠标右键点击卸下装备",
}

L_CN.BIND = {
    HEADER = "|cff0000ff机器人控制动作条|r",
    CMD    = "机器人命令快捷键%d",
    CLOSE  = "机器人窗口关闭快捷键",
}

--==========================================================================--
--  Locale selection. English is the default for every non-Chinese client.
--==========================================================================--
if locale == "zhCN" or locale == "zhTW" then
    UnBotL = L_CN
else
    UnBotL = L_EN
end
