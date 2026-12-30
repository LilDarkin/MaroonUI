local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/LilDarkin/MaroonUI/main/MaroonUI.lua"))()

local running = true
local window = Library:CreateWindow({
    Title = "Maroon UI",
    ConfigId = "maroon-demo",
    ToggleKey = Enum.KeyCode.RightShift,
    OnUnload = function()
        running = false
        print("Maroon UI unloaded; stop your script's tasks here.")
    end,
})

local main = window:CreateTab({Name = "Main"})
local choices = main:CreateSection({Name = "Selections"})
local single = choices:AddDropdown({
    Id = "rarity", Name = "Single selection", Description = "Choose one rarity.",
    Options = {"Common", "Rare", "Epic", "Legendary"}, Default = "Rare",
    Callback = function(value) print("Rarity:", value) end,
})
choices:AddDropdown({
    Id = "targets", Name = "Multiple selections", Description = "Select any number of targets.",
    Multi = true, Options = {"Enemies", "Bosses", "Resources"}, Default = {"Enemies", "Bosses"},
    Callback = function(values) print("Targets:", table.concat(values, ", ")) end,
})
choices:AddDropdown({
    Id = "custom", Name = "Add custom options", Description = "Type a name, then press Add / select.",
    Multi = true, AllowCustom = true, Options = {"Alpha", "Beta"}, Default = {},
    Callback = function(values) print("Custom:", table.concat(values, ", ")) end,
})
choices:AddDropdown({
    Id = "profile", Name = "Custom single selection", AllowCustom = true,
    Options = {"Default", "Farming"}, Default = "Default",
    Callback = function(value) print("Profile:", value) end,
})

local actions = main:CreateSection({Name = "Actions & values"})
actions:AddCheckbox({Id = "enabled", Name = "Enable feature", Default = false,
    Keybind = "F", Description = "Tap the key to rebind. Backspace clears it.",
    Callback = function(value) print("Enabled:", value) end})
local nextItem = actions:AddInfo({Name = "Next item", Text = "Waiting for priorities"})
actions:AddPrioritization({Id = "order", Name = "Pickup order",
    Options = {"Wood", "Metal", "Food"}, Description = "Move the most important item to the top.",
    Callback = function(order) nextItem:SetText(order[1]) end})
actions:AddSlider({Id = "speed", Name = "Speed", Min = 0, Max = 100, Step = 0.5, Default = 25,
    Description = "Drag the handle or enter a value directly.",
    Callback = function(value) print("Speed:", value) end})
actions:AddInput({Id = "name", Name = "Display name", Mode = "Text", Default = "Player",
    Callback = function(value) print("Name:", value) end})
actions:AddInput({Id = "limit", Name = "Item limit", Mode = "Number", Integer = true,
    Min = 1, Max = 999, Default = 10, Callback = function(value) print("Limit:", value) end})
actions:AddButton({Name = "Print current rarity", Text = "Run action",
    Callback = function() print("Selected rarity:", single:GetValue(), "Running:", running) end})

local extra = window:CreateTab({Name = "Advanced"})
extra:CreateSection({Name = "More controls", Collapsed = true}):AddCheckbox({
    Id = "notifications", Name = "Notifications", Default = true,
    Description = "Search finds this even while its section is collapsed.",
    Callback = function(value) print("Notifications:", value) end,
})

window:Initialize()
-- Save window somewhere owned by your script if you need window:Destroy() later.
