# multishell

Manage multiple shell tabs (advanced computers only).

## Tabs
```
launch(env, program, ...)   -- Launch program in new tab, returns tab ID
getCurrent()                -- Get current tab ID
getCount()                  -- Number of tabs
setFocus(id)                -- Switch to tab
getFocus()                  -- Get focused tab ID
```

## Tab Info
```
getTitle(id)                -- Get tab title
setTitle(id, title)         -- Set tab title
```

## Example
```lua
local id = multishell.launch({}, "edit", "test.lua")
multishell.setTitle(id, "Editor")
multishell.setFocus(id)
```
