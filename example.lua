-- RedorBlue Library - Complete Test Example
-- Replace the URL below with your own GitHub Raw / private loader URL when hosted.

local RedorBlue = loadstring(game:HttpGet("https://raw.githubusercontent.com/syntaskk/RedorBlueLibrary/main/source.lua"))()

local Window = RedorBlue:CreateWindow({
    Title = "RedorBlue Hub : Demo",
    SubTitle = "By Syntaskk",
    Theme = "Red", -- "Red" (default) or "Blue"
    Size = UDim2.new(0, 680, 0, 440),
    Scale = 1,
    Resizable = true,
    Transparency = 0.16,
    ToggleKey = Enum.KeyCode.RightControl,
    -- Optional sounds (supports "rbxassetid://...", numeric ID, or "https://..." .mp3/.ogg/.wav):
    -- WelcomeSound = "rbxassetid://4590662766",
    -- WelcomeSoundVolume = 0.6,
    -- NotifySound = "rbxassetid://4590657391",
    -- NotifySoundVolume = 0.5,
    CloseConfirm = {
        Enabled = true,
        Title = "Are you sure?",
        Desc = "Are you sure you want to close RedorBlue Hub?",
        YesText = "Yes, Close",
        NoText = "Cancel",
    },
    OnDestroy = function()
        print("RedorBlue UI closed cleanly!")
    end,
})

-- Tabs (Left Sidebar)
local InfoTab = Window:MakeTab({ Title = "Info", Icon = "info" })
local MainTab = Window:MakeTab({ Title = "Main", Icon = "home" })
local CombatTab = Window:MakeTab({ Title = "Combat", Icon = "swords" })
local ListsTab = Window:MakeTab({ Title = "Lists", Icon = "list" })
local SettingsTab = Window:MakeTab({ Title = "Settings", Icon = "settings" })

-- =========================================================
-- Info Tab
-- =========================================================
InfoTab:AddSection("Welcome")

local StatusCard = InfoTab:AddParagraph({
    Title = "RedorBlue Library v" .. RedorBlue.Version,
    Desc = "Press RightControl (or '-') to minimize, and 'X' to test the Are You Sure dialog.",
})

InfoTab:AddButton({
    Title = "Show Test Notification",
    Desc = "Triggers a bottom-right toast notification",
    Callback = function()
        Window:Notify({
            Title = "Hello!",
            Content = "RedorBlue Library notification works cleanly.",
            Type = "Success",
            Duration = 4,
        })
    end,
})

-- =========================================================
-- Main Tab (Toggles & Sliders)
-- =========================================================
MainTab:AddSection("Example Toggles")

local FeatureAToggle = MainTab:AddToggle({
    Title = "Auto Collect Coins",
    Desc = "Sample toggle switch with callback & flag",
    Default = false,
    Flag = "AutoCoins",
    Callback = function(state)
        print("Auto Collect Coins:", state)
    end,
})

MainTab:AddToggle({
    Title = "ESP Highlight",
    Desc = "Second sample toggle (starts enabled)",
    Default = true,
    Flag = "EspEnabled",
    Callback = function(state)
        print("ESP Highlight:", state)
    end,
})

MainTab:AddSection("Example Sliders")

MainTab:AddSlider({
    Title = "Walk Speed",
    Desc = "Adjust character movement speed",
    Min = 16,
    Max = 250,
    Default = 50,
    Increment = 2,
    Suffix = " ws",
    Flag = "WalkSpeed",
    Callback = function(value)
        print("Walk Speed set to:", value)
    end,
})

MainTab:AddSlider({
    Title = "Smoothness",
    Desc = "Decimal increment example (0.05 steps)",
    Min = 0,
    Max = 1,
    Default = 0.25,
    Increment = 0.05,
    Flag = "Smoothness",
    Callback = function(value)
        print("Smoothness:", value)
    end,
})

-- =========================================================
-- Combat Tab (Textbox & Actions)
-- =========================================================
CombatTab:AddSection("Actions & Input")

CombatTab:AddTextbox({
    Title = "Target Player",
    Desc = "Type a username and press Enter",
    Default = "",
    Placeholder = "Username...",
    ClearOnFocus = false,
    Flag = "TargetName",
    Callback = function(text, enterPressed)
        print("Target input:", text, "Enter:", enterPressed)
    end,
})

CombatTab:AddButton({
    Title = "Toggle 'Auto Collect Coins' Remotely",
    Desc = "Demonstrates Toggle:Set() from code",
    Callback = function()
        FeatureAToggle:Set(not FeatureAToggle:Get())
    end,
})

-- =========================================================
-- Lists Tab (Single & Multi Dropdowns)
-- =========================================================
ListsTab:AddSection("Single & Multi Lists")

local ModeDropdown = ListsTab:AddDropdown({
    Title = "Select Mode",
    Desc = "Single-selection list",
    Options = { "Fast", "Balanced", "Safe", "Stealth" },
    Default = "Balanced",
    Multi = false,
    Flag = "RunMode",
    Callback = function(selected)
        print("Mode selected:", selected)
    end,
})

local ItemsDropdown = ListsTab:AddDropdown({
    Title = "Allowed Items (Multi)",
    Desc = "Searchable multi-selection list",
    Options = { "Apple", "Banana", "Cherry", "Dragon", "Emerald", "Gold", "Ruby", "Sapphire" },
    Default = { "Apple", "Cherry" },
    Multi = true,
    Search = true,
    Flag = "AllowedItems",
    Callback = function(selectedList)
        print("Multi list updated:", table.concat(selectedList, ", "))
    end,
})

ListsTab:AddButton({
    Title = "Refresh Single List Options",
    Desc = "Replaces options in 'Select Mode'",
    Callback = function()
        ModeDropdown:Refresh({ "Turbo", "Normal", "AFK" }, false)
        Window:Notify({
            Title = "Refreshed",
            Content = "Mode list updated!",
            Type = "Info",
            Duration = 3,
        })
    end,
})

ListsTab:AddButton({
    Title = "Reset Multi Selection",
    Desc = "Sets Allowed Items back to Apple only",
    Callback = function()
        ItemsDropdown:Set({ "Apple" })
    end,
})

-- =========================================================
-- Settings Tab (Theme, Size & Scale Controls)
-- =========================================================
SettingsTab:AddSection("Appearance & Size")

SettingsTab:AddDropdown({
    Title = "Accent Theme",
    Desc = "Switch live between Red and Blue",
    Options = { "Red", "Blue" },
    Default = "Red",
    Multi = false,
    Callback = function(themeName)
        Window:SetTheme(themeName)
        StatusCard:SetDesc("Current theme: " .. themeName .. " | Press X to test close confirmation.")
    end,
})

local SIZE_PRESETS = {
    ["Compact (540x360)"] = { 540, 360 },
    ["Default (680x440)"] = { 680, 440 },
    ["Large (780x500)"] = { 780, 500 },
    ["Extra Large (860x560)"] = { 860, 560 },
}

SettingsTab:AddDropdown({
    Title = "Window Size",
    Desc = "Resize window cleanly (also draggable from bottom-right corner)",
    Options = { "Compact (540x360)", "Default (680x440)", "Large (780x500)", "Extra Large (860x560)" },
    Default = "Default (680x440)",
    Multi = false,
    Callback = function(presetName)
        local dims = SIZE_PRESETS[presetName]
        if dims then
            Window:SetSize(dims[1], dims[2])
        end
    end,
})

SettingsTab:AddSlider({
    Title = "UI Scale",
    Desc = "Adjust overall UI zoom for PC or Mobile",
    Min = 0.75,
    Max = 1.35,
    Default = 1.0,
    Increment = 0.05,
    Suffix = "x",
    Flag = "UIScale",
    Callback = function(scaleVal)
        Window:SetScale(scaleVal)
    end,
})

SettingsTab:AddSlider({
    Title = "Notification Duration",
    Desc = "Default stay time (seconds) for toast notifications",
    Min = 1,
    Max = 12,
    Default = 4,
    Increment = 1,
    Suffix = "s",
    Flag = "NotifyDurationFlag",
    Callback = function(sec)
        Window:SetNotifyDuration(sec)
    end,
})

SettingsTab:AddTextbox({
    Title = "Notification Sound",
    Desc = "Paste rbxassetid://..., numeric ID, or https://... (.mp3/.ogg) — empty to mute",
    Placeholder = "rbxassetid://... or ID",
    Flag = "NotifySoundFlag",
    Callback = function(val, enterPressed)
        if enterPressed then
            if val == "" then
                Window:SetNotifySound(nil)
                Window:Notify({ Title = "Notify Sound", Content = "Notification sound muted.", Type = "Info" })
            else
                Window:SetNotifySound(val, 0.6)
                Window:Notify({ Title = "Notify Sound", Content = "Sound updated!", Type = "Success" })
            end
        end
    end,
})

SettingsTab:AddDivider()

SettingsTab:AddKeybind({
    Title = "Toggle UI Keybind",
    Desc = "Press a key to change the minimize keybind",
    Default = Enum.KeyCode.RightControl,
    Flag = "ToggleKey",
    ChangedCallback = function(newKey)
        if newKey then
            Window:SetToggleKey(newKey)
            Window:Notify({ Title = "Keybind Updated", Content = "Toggle key set to " .. newKey.Name, Type = "Info", Duration = 3 })
        end
    end,
})

SettingsTab:AddButton({
    Title = "Center Window",
    Desc = "Smoothly re-centers the UI on your screen",
    Callback = function()
        Window:Center()
    end,
})

SettingsTab:AddButton({
    Title = "Print All Flags",
    Desc = "Logs all current Flag values to F9 console",
    Callback = function()
        for k, v in pairs(RedorBlue.Flags) do
            if type(v) == "table" then
                print("Flag", k, "=", table.concat(v, ", "))
            else
                print("Flag", k, "=", tostring(v))
            end
        end
    end,
})

MainTab:Select()
