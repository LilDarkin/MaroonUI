# MaroonUI field guide

Use this guide when building or updating a helper. The [example](Example.lua) shows a complete window.

## Choose a field

| What the player needs | Method | Options and result |
| --- | --- | --- |
| Turn a feature on or off | `AddCheckbox` | Boolean value. Use `Keybind` for a shortcut on the same row. |
| Run an action once | `AddButton` | Label the action with a verb using `Text`. The callback takes no arguments. |
| Bind a standalone action | `AddKeybind` | `Pressed` receives the key code. `Callback` receives the configured key name. |
| Adjust a bounded value | `AddSlider` | Set `Min`, `Max`, and optional `Step`. Returns a number. |
| Enter a precise number or text | `AddInput` | Use `Mode = "Number"` with optional `Min`, `Max`, `Integer`, or use `"Text"`. |
| Pick one or several items | `AddDropdown` | Use `Options`, optional `Multi` and `AllowCustom`. Returns a string, nil, or a selection array. |
| Rank items | `AddPrioritization` | The first value has highest priority. Every option appears once. |
| Read a note or live status | `AddInfo` | Give it `Text`. Update the returned row with `row:SetText(message)`. |
| Monitor stats with the menu hidden | `window:CreateDashboard` | Add a floating panel for continuously updated values. |

Register fields before calling `window:Initialize()`. Use a unique, stable `ConfigId` for the window and `Id` for each saved value. Initialization calls stateful callbacks once with restored values. Keep one-shot actions in buttons. Read values with `GetValue()` and update them with `SetValue(value)`. Pass `true` as the second argument to suppress a callback.

## Compact field help

Use a short `Name` and put instructions in `Description`. Players can hover over **!**, tap to pin help, then tap again, tap outside or press Escape to dismiss it. Long explanations scroll independently. Feature search includes the help text. Use `AddInfo` for information that should stay visible.

## Toggle and shortcut

```lua
local status = section:AddInfo({Name = "Collection", Text = "Idle"})
local collect = section:AddCheckbox({
    Id = "collect", Name = "Auto collect", Default = false,
    Description = "Collect the selected items within reach.",
    Keybind = {Id = "collectKey", Default = "H"},
    Callback = function(on) status:SetText(on and "Running" or "Paused") end,
})
```

The shorthand `Keybind = "H"` saves under the checkbox ID plus `.key`. Supply a table with an existing shortcut ID to keep prior settings. An existing `section:AddKeybind` can use `Toggle = collect` to share that checkbox row. Use one of these forms per toggle. An explicit `Pressed` replaces the built-in toggle action. Tap the key to rebind, press Escape to cancel, or press Backspace or Delete to clear it. The checkbox still works without a keyboard.

## Priority order

```lua
local order = section:AddPrioritization({
    Id = "pickupOrder", Name = "Pickup order",
    Options = {"Wood", "Metal", "Food"},
    Default = {"Metal", "Wood", "Food"},
    Description = "Move items up to collect them sooner.",
    Callback = function(items) print("First choice", items[1]) end,
})
order:Move(3, 1)
```

Tap the summary to expand, then use the up and down arrows. Each move updates the saved order. The list removes unknown entries and duplicates and appends new options in their original order. Keep option names stable. To migrate old numeric priorities, supply `LegacyIds` in the same order as `Options`. Equal ranks follow the original order. A saved list wins over legacy values.

For optional items, use a multi-select dropdown for inclusion and a priority list for order. Apply the inclusion filter when consuming the ordered array.

## Information and actions

Legacy buttons with `Text = "Info"` render as notes. A note has no default action. When the player can actually do something, add `ActionText = "Refresh"` and a `Callback` for that explicit button. Older code writing to `DescriptionLabel.Text` still works.
