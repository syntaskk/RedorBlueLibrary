# RedorBlue Library

A lightweight, dark-translucent Roblox UI Library featuring live **Red** and **Blue** themes, a customizable square minimize icon, welcome & notification sound support, searchable single/multi lists, sliders, toggles, and optional icons across every component.

Designed to work cleanly across **Xeno**, **Solara**, **Delta**, **Velocity**, **Wave**, and standard Roblox executors.

---

## Preview

| Red Theme (Default) | Blue Theme |
| --- | --- |
| ![Red Theme](./assets/preview-red.jpg) | ![Blue Theme](./assets/preview-blue.jpg) |

---

## Features

- **Live Red & Blue Themes** — starts in `"Red"` by default and switches dynamically at runtime via `Window:SetTheme("Blue")`.
- **Dark Translucent Style** — clean matte glass panels (`0.16` transparency) with crisp borders and rounded cards.
- **Square Minimize Icon** — collapses into a draggable rounded square icon button (customizable with any `https://` URL, `rbxassetid://`, or Lucide icon).
- **Welcome & Notification Sounds** — play custom audio (`rbxassetid://...`, numeric ID, or `https://...`) on startup and toast notifications.
- **Optional Icons Everywhere** — add `Icon` to any Tab, Section, Toggle, Slider, Dropdown, Button, Textbox, Keybind, or Notification — or omit for a clean minimal look.
- **PC & Mobile Responsive** — auto-fits smaller viewports with live `Window:SetSize(...)`, `Window:SetScale(...)`, and bottom-right corner resizing.

---

## Quick Start

Load the library and create a window:

```lua
local RedorBlue = loadstring(game:HttpGet("https://raw.githubusercontent.com/syntaskk/RedorBlueLibrary/main/source.lua"))()

local Window = RedorBlue:CreateWindow({
    Title = "My Hub : Game Name",
    SubTitle = "By Syntaskk",
    Theme = "Red", -- "Red" (default) or "Blue"
    Size = UDim2.new(0, 680, 0, 440),
    Scale = 1,
    Resizable = true,
    Transparency = 0.16,
    ToggleKey = Enum.KeyCode.RightControl,
    -- Optional icon & sound customizations:
    -- Icon = "flame",
    -- MiniIcon = "https://...", -- defaults to built-in square image
    -- MiniSize = 46,
    -- NotifyDuration = 4,
    -- WelcomeSound = "rbxassetid://4590662766",
    -- WelcomeSoundVolume = 0.65,
    -- NotifySound = "rbxassetid://4590657391",
    -- NotifySoundVolume = 0.55,
    CloseConfirm = {
        Enabled = true,
        Title = "Are you sure?",
        Desc = "Are you sure you want to close this UI?",
        YesText = "Yes, Close",
        NoText = "Cancel",
    },
    OnDestroy = function()
        print("UI closed!")
    end,
})
```

> Load `example.lua` for a clean demo, or `icons_example.lua` for a full icon + square minimize showcase.

---

## API Reference

### 1. `RedorBlue:CreateWindow(config)`

| Option | Type | Default | Description |
| --- | --- | --- | --- |
| `Title` | `string` | `"RedorBlue Hub"` | Main window title |
| `SubTitle` | `string` | `"By Syntaskk"` | Secondary text beside title (`Author` also supported) |
| `Theme` | `string` | `"Red"` | `"Red"` or `"Blue"` |
| `Transparency` | `number` | `0.16` | Window background transparency (`0` = solid, `1` = invisible) |
| `Size` | `UDim2` | `UDim2.new(0, 680, 0, 440)` | Initial window size (auto-fits smaller / mobile screens) |
| `Scale` | `number` | `1` (`0.92` on mobile) | UI zoom multiplier (`0.6` to `1.6`) |
| `Resizable` | `boolean` | `true` | Enables bottom-right drag resize grip |
| `ToggleKey` | `Enum.KeyCode` | `Enum.KeyCode.RightControl` | Keybind to minimize/restore the window |
| `Icon` | `string` | `nil` | Optional titlebar icon (Lucide alias, `rbxassetid://`, or `https://` URL) |
| `MiniIcon` | `string` | Built-in square image | Image for the floating square minimize button (`https://`, `rbxassetid://`, or Lucide name) |
| `MiniSize` | `number` | `46` (`50` on touch) | Square size in pixels (`32` to `84`) for the minimize button |
| `NotifyDuration` | `number` | `4` | Default duration (in seconds) for `Window:Notify()` |
| `WelcomeSound` | `string \| number \| table` | `nil` | Optional sound played once when the library opens (`"rbxassetid://..."`, ID, `"https://..."` audio URL, or `{ Id, Volume, Pitch }`) |
| `WelcomeSoundVolume` | `number` | `0.65` | Volume for `WelcomeSound` (`0` to `5`) |
| `NotifySound` | `string \| number \| table` | `nil` | Default sound played on `Window:Notify()` (`"rbxassetid://..."`, ID, `"https://..."` audio URL, or `{ Id, Volume, Pitch }`) |
| `NotifySoundVolume` | `number` | `0.55` | Default volume for notification sounds (`0` to `5`) |
| `CloseConfirm` | `table` | `{ Enabled = true, ... }` | Customize `Title`, `Desc`, `YesText`, `NoText`, or set `Enabled = false` |
| `OnDestroy` | `function` | `nil` | Runs when the window is closed/destroyed |

**Window Methods:**
- `Window:SetTheme("Red" | "Blue")` — switches between clean Red and Blue accents on neutral matte dark surfaces.
- `Window:SetSize(width, height)` or `Window:SetSize(UDim2.fromOffset(w, h))` — resizes the window cleanly (clamped to screen bounds).
- `Window:GetSize()` — returns current `UDim2` window size.
- `Window:SetScale(scale)` / `Window:GetScale()` — adjusts UI zoom (`0.6`–`1.6`) for PC or Mobile.
- `Window:SetMiniIcon(icon)` — updates the floating square minimize icon live (`https://` URL, `rbxassetid://`, or Lucide name).
- `Window:SetNotifyDuration(seconds)` — updates the default notification stay time (`0.5`s to `60`s).
- `Window:SetNotifySound(sound, volume)` — updates the default notification sound (`"rbxassetid://..."`, ID, `"https://..."` URL, table, or `false`/`nil` to mute).
- `Window:PlaySound(sound, volume)` — plays any custom sound once cleanly.
- `Window:Center()` — smoothly re-centers the window on screen.
- `Window:Minimize(true | false | nil)` — minimizes to the square icon button, restores, or toggles visibility.
- `Window:SetToggleKey(Enum.KeyCode.Insert)` — updates the minimize keybind.
- `Window:Notify({ Title, Content, Type, Duration, Icon, Sound, SoundVolume })` — `Type`: `"Info"`, `"Success"`, `"Warn"`, `"Error"`; `Duration`, `Icon`, `Sound` (`false` to mute one toast) are optional.
- `Window:OnDestroy(fn)` — sets/replaces destroy callback.
- `Window:Destroy()` — immediately destroys the UI without confirmation.

---

### 2. Tabs & Optional Icons

Every component accepts an optional `Icon` field (`Lucide name`, `"rbxassetid://..."`, or `"https://..."` image URL cached automatically via `getcustomasset` when supported by the executor). Omit `Icon` to keep the clean default look.

```lua
local MainTab = Window:MakeTab({
    Title = "Farm",
    Icon = "home", -- optional
})

MainTab:Select() -- programmatically switch to this tab
```

**Built-in Icon Names:**
`alert-triangle`, `anchor`, `apple`, `award`, `bar-chart-2` (`stats`), `bell`, `box`, `bug`, `check`, `check-circle`, `cherry` (`fruit`), `chevron-down`, `chevron-right`, `code`, `compass` (`teleport`), `copy`, `cpu`, `crown`, `database`, `eye` (`visual`), `flame`, `folder`, `gamepad-2`, `gem`, `gift`, `globe`, `hash`, `heart`, `home` (`farm`), `info` (`discord`), `key`, `layers`, `list`, `lock`, `map`, `minus`, `moon`, `music`, `package`, `palmtree` (`islands`), `play`, `power`, `refresh-cw`, `rocket`, `save`, `search`, `send`, `server`, `settings` (`misc`), `shield`, `shield-check`, `shopping-cart` (`shop`), `skull`, `sliders`, `star`, `sun`, `sword`, `swords` (`quests`), `target`, `terminal`, `trash-2`, `trophy`, `unlock`, `user`, `users`, `volume-2`, `wand`, `waves` (`sea`), `wrench`, `x`, `x-circle`.

---

### 3. Sections: `Tab:AddSection(title | config)`

```lua
local FarmSection = MainTab:AddSection("Farm Controls")
-- or with icon:
-- local FarmSection = MainTab:AddSection({ Title = "Farm Controls", Icon = "sword" })

FarmSection:Set("Updated Section Name")
```

---

### 4. Toggles: `Tab:AddToggle(config)`

```lua
local AutoFarm = MainTab:AddToggle({
    Title = "Auto Farm",
    Desc = "Automatically farms nearby targets",
    Icon = "target", -- optional
    Default = false,
    Flag = "AutoFarmFlag",
    Callback = function(state)
        print("Auto Farm:", state)
    end,
})

AutoFarm:Set(true)         -- sets state and fires Callback
AutoFarm:Set(false, true)  -- silent = true (updates UI without firing Callback)
local current = AutoFarm:Get()
```

---

### 5. Sliders: `Tab:AddSlider(config)`

```lua
local SpeedSlider = MainTab:AddSlider({
    Title = "Walk Speed",
    Desc = "Adjust movement speed",
    Icon = "sliders", -- optional
    Min = 16,
    Max = 250,
    Default = 50,
    Increment = 1,
    Suffix = " ws",
    Flag = "SpeedFlag",
    Callback = function(value)
        print("Speed:", value)
    end,
})

SpeedSlider:Set(100)
local speed = SpeedSlider:Get()
```

---

### 6. Dropdowns / Lists: `Tab:AddDropdown(config)`

Supports **single selection** and **multi-selection** with optional live **search**.

**Single Select:**
```lua
local ModeList = MainTab:AddDropdown({
    Title = "Select Mode",
    Desc = "Choose one mode",
    Icon = "list", -- optional
    Options = { "Fast", "Balanced", "Safe" },
    Default = "Balanced",
    Multi = false,
    Flag = "ModeFlag",
    Callback = function(selected)
        print("Mode:", selected)
    end,
})
```

**Multi Select with Search:**
```lua
local FruitList = MainTab:AddDropdown({
    Title = "Select Items",
    Desc = "Pick multiple options",
    Icon = "cherry", -- optional
    Options = { "Apple", "Banana", "Cherry", "Dragon" },
    Default = { "Apple", "Cherry" },
    Multi = true,
    Search = true,
    Flag = "ItemsFlag",
    Callback = function(selectedTable)
        print("Selected:", table.concat(selectedTable, ", "))
    end,
})

-- Methods
FruitList:Set({ "Banana" })                  -- updates selection & triggers Callback
FruitList:Set({ "Banana" }, true)            -- silent update
FruitList:Refresh({ "New1", "New2" }, false) -- replace options (keepSelection = false)
local active = FruitList:Get()
```

---

### 7. Buttons, Textboxes, Keybinds, Dividers & Paragraphs

```lua
MainTab:AddButton({
    Title = "Run Action",
    Desc = "Executes a one-shot callback",
    Icon = "play", -- optional
    Callback = function()
        Window:Notify({
            Title = "Done",
            Content = "Action executed!",
            Type = "Success",
            Icon = "check-circle", -- optional
            Duration = 5,          -- optional override
        })
    end,
})

MainTab:AddKeybind({
    Title = "Action Hotkey",
    Desc = "Press a key to bind (Backspace/Esc clears)",
    Icon = "key", -- optional
    Default = Enum.KeyCode.F,
    Flag = "ActionKey",
    Callback = function(key)
        print("Key pressed:", key.Name)
    end,
    ChangedCallback = function(newKey)
        print("Keybind changed:", newKey and newKey.Name or "None")
    end,
})

MainTab:AddDivider()

local TargetInput = MainTab:AddTextbox({
    Title = "Target Name",
    Desc = "Press Enter or click away to apply",
    Icon = "user", -- optional
    Default = "",
    Placeholder = "Enter username...",
    ClearOnFocus = false,
    Flag = "TargetFlag",
    Callback = function(text, enterPressed)
        print("Input:", text, enterPressed)
    end,
})

local InfoBox = MainTab:AddParagraph({
    Title = "Status",
    Desc = "Ready to run.",
    Icon = "info", -- optional
})
InfoBox:SetTitle("Updated Status")
InfoBox:SetDesc("Running smoothly.")
```

---

## Full Examples

- [`example.lua`](./example.lua) — Clean default showcase (no icon clutter on elements) covering tabs, toggles, sliders, single/multi lists, notifications, theme/size/scale controls, and close confirmation.
- [`icons_example.lua`](./icons_example.lua) — Full icon & square minimize showcase demonstrating optional icons across every component, `SetMiniIcon(...)`, and `SetNotifyDuration(...)`.
