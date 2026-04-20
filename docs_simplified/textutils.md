# textutils

Text formatting, serialization, and display utilities.

## Serialization (Lua tables <-> strings)
```
serialize(table, [opts])     -- Convert table to string
unserialize(string)          -- Parse string back to table
serializeJSON(table, [opts]) -- Convert to JSON string
unserializeJSON(string)      -- Parse JSON to table
```

## Display
```
slowPrint(text, [rate])      -- Print text character by character
slowWrite(text, [rate])      -- Write slowly without newline
pagedPrint(text, [lines])    -- Print with "Press key to continue"
pagedTabulate(...)           -- Tabulate with paging
tabulate(...)                -- Print columns aligned
```

## Formatting
```
formatTime(time, [24hr])     -- Format time: "10:30 AM" or "10:30"
```

## URL Encoding
```
urlEncode(string)            -- Encode for URLs (%20 for spaces, etc)
```

## Completion Helpers
```
complete(partial, candidates, [options])  -- Tab completion helper
```

## Example
```lua
local data = { name = "Test", count = 42 }
local str = textutils.serialize(data)
print(str)  -- { name = "Test", count = 42 }

local json = textutils.serializeJSON(data)
print(json)  -- {"name":"Test","count":42}
```
