# settings

Persistent settings that survive reboots.

## Basic Operations
```
get(name, [default])        -- Get setting value
set(name, value)            -- Set value
unset(name)                 -- Remove setting
clear()                     -- Remove all settings
```

## Persistence
```
save([path])                -- Save to file (default: .settings)
load([path])                -- Load from file
```

## Defining Settings
```
define(name, options)       -- Define setting with metadata
-- Options: { default, description, type }

getDetails(name)            -- Get setting metadata
```

## Listing
```
getNames()                  -- List all defined setting names
```

## Example
```lua
settings.define("myapp.volume", {
    default = 50,
    description = "Audio volume",
    type = "number"
})

settings.set("myapp.volume", 75)
settings.save()

print(settings.get("myapp.volume"))  -- 75
```
