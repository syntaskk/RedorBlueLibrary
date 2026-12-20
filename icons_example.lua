-- RedorBlue Library - Optional Icon & Custom Minimize Showcase
-- Demonstrates adding icons to Window, Tabs, Sections, every component, Notifications,
-- and customizing the square minimize icon + notification duration.

local RedorBlue = loadstring(game:HttpGet("https://raw.githubusercontent.com/syntaskk/RedorBlueLibrary/main/source.lua"))()

local DEFAULT_SQUARE_ICON = "https://i.pinimg.com/1200x/19/bf/5f/19bf5f58036866f501f481be79f701a8.jpg"

local Window = RedorBlue:CreateWindow({
    Title = "RedorBlue Hub : Icons Demo",
    SubTitle = "By Syntaskk",
    Theme = "Red",
    Icon = "flame", -- optional titlebar icon
    MiniIcon = DEFAULT_SQUARE_ICON, -- optional; built-in default uses this exact URL if omitted
    MiniSize = 46, -- square minimize button size (px)
    NotifyDuration = 5, -- default toast duration in seconds
    Scale = 1,
    Resizable = true,
    CloseConfirm = {
        Enabled = true,
        Title = "Are you sure?",
        Desc = "Close the icon showcase UI?",
        YesText = "Yes, Close",
        NoText = "Cancel",
    },
})

local CombatTab = Window:MakeTab({ Title = "Combat", Icon = "swords" })
local LootTab = Window:MakeTab({ Title = "Rewards", Icon = "gem" })
local SettingsTab = Window:MakeTab({ Title = "Settings", Icon = "settings" })

-- =========================================================
-- Combat Tab (Every element has an optional Icon)
-- =========================================================
CombatTab:AddSection({ Title = "Auto Combat", Icon = "sword" })

CombatTab:AddParagraph({
    Title = "Icon Support",
    Desc = "Supports Lucide aliases (flame, shield, crown), rbxassetid:// IDs, and direct https:// image URLs.",
    Icon = "info",
})

CombatTab:AddToggle({
    Title = "Kill Aura",
    Desc = "Targets nearby enemies automatically",
    Icon = "target",
    Default = false,
    Flag = "IconKillAura",
    Callback = function(state)
        Window:Notify({
            Title = "Kill Aura",
            Content = state and "Enabled" or "Disabled",
            Type = state and "Success" or "Info",
            Icon = state and "shield-check" or "shield",
        })
    end,
})

CombatTab:AddSlider({
    Title = "Attack Range",
    Desc = "Adjust melee detection radius",
    Icon = "sliders",
    Min = 10,
    Max = 120,
    Default = 50,
    Increment = 5,
    Suffix = " studs",
    Flag = "IconRange",
    Callback = function() end,
})

CombatTab:AddDropdown({
    Title = "Target Priority",
    Desc = "Choose which enemies to focus first",
    Icon = "list",
    Options = { "Closest", "Lowest HP", "Bosses First" },
    Default = "Closest",
    Multi = false,
    Flag = "IconPriority",
    Callback = function() end,
})

CombatTab:AddTextbox({
    Title = "Whitelist Player",
    Desc = "Ignore a friend during combat",
    Icon = "user",
    Placeholder = "Username...",
    Flag = "IconWhitelist",
    Callback = function(text)
        if text ~= "" then
            Window:Notify({
                Title = "Whitelist Updated",
                Content = "Added " .. text,
                Type = "Success",
                Icon = "users",
            })
        end
    end,
})

CombatTab:AddKeybind({
    Title = "Burst Hotkey",
    Desc = "Trigger burst combo on keypress",
    Icon = "key",
    Default = Enum.KeyCode.G,
    Flag = "IconBurstKey",
    Callback = function()
        Window:Notify({
            Title = "Burst Activated",
            Content = "Combo fired!",
            Type = "Warn",
            Icon = "flame",
            Duration = 3,
        })
    end,
})

-- =========================================================
-- Rewards Tab
-- =========================================================
LootTab:AddSection({ Title = "Drops & Alerts", Icon = "crown" })

LootTab:AddButton({
    Title = "Test Success Toast",
    Desc = "Shows notification with trophy icon",
    Icon = "trophy",
    Callback = function()
        Window:Notify({
            Title = "Rare Drop!",
            Content = "Found legendary item.",
            Type = "Success",
            Icon = "award",
        })
    end,
})

LootTab:AddButton({
    Title = "Test Custom URL Toast",
    Desc = "Loads an external https:// image on the notification icon",
    Icon = "globe",
    Callback = function()
        Window:Notify({
            Title = "Custom Image Icon",
            Content = "Square icon also supports https:// URLs!",
            Type = "Info",
            Icon = DEFAULT_SQUARE_ICON,
        })
    end,
})

-- =========================================================
-- Settings Tab (Customize Square Minimize Icon & Toast Duration)
-- =========================================================
SettingsTab:AddSection({ Title = "Mini Square & Notifications", Icon = "bell" })

SettingsTab:AddSlider({
    Title = "Notification Duration",
    Desc = "Global duration in seconds for Window:Notify()",
    Icon = "bell",
    Min = 1,
    Max = 12,
    Default = 5,
    Increment = 1,
    Suffix = "s",
    Callback = function(sec)
        Window:SetNotifyDuration(sec)
    end,
})

SettingsTab:AddTextbox({
    Title = "Custom Minimize Square Icon",
    Desc = "Paste an https:// URL, rbxassetid://..., or Lucide name (e.g. crown)",
    Icon = "rocket",
    Placeholder = "https://... or crown",
    Callback = function(val, enterPressed)
        if enterPressed and val ~= "" then
            Window:SetMiniIcon(val)
            Window:Notify({
                Title = "Mini Icon Changed",
                Content = "Minimize button updated! Press '-' to check.",
                Type = "Success",
                Icon = "check-circle",
            })
        end
    end,
})

SettingsTab:AddButton({
    Title = "Reset Default Mini Icon",
    Desc = "Restores the built-in square minimize image",
    Icon = "refresh-cw",
    Callback = function()
        Window:SetMiniIcon(DEFAULT_SQUARE_ICON)
        Window:Notify({
            Title = "Mini Icon Reset",
            Content = "Restored default square image.",
            Type = "Info",
            Icon = "check",
        })
    end,
})

CombatTab:Select()
