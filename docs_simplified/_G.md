# _G (Globals)

Global functions available everywhere without requiring a module.

## Output
```
print(...)              -- Print with newline
write(text)             -- Write without newline
printError(...)         -- Print in red (error color)
```

## Input
```
read([replace], [history], [complete], [default])
-- Read line from user
-- replace: char to show instead (for passwords)
-- history: table of previous inputs
-- complete: function for tab completion
-- default: initial text
```

## Timing
```
sleep(seconds)          -- Pause execution
```

## Type Checking
```
type(value)             -- Returns type string
tonumber(value)         -- Convert to number
tostring(value)         -- Convert to string
```

## Tables
```
pairs(table)            -- Iterate key-value pairs
ipairs(table)           -- Iterate array indices
next(table, [key])      -- Get next key-value
unpack(table)           -- Expand table to multiple values (table.unpack in Lua 5.2+)
```

## Loading Code
```
loadfile(path, [mode], [env])    -- Load file as function
dofile(path)                      -- Run file immediately
load(code, [name], [mode], [env]) -- Load string as function
loadstring(code, [name])          -- Deprecated, use load
```

## Error Handling
```
error(message, [level])           -- Throw error
assert(value, [message])          -- Error if value is false/nil
pcall(func, ...)                  -- Protected call, returns ok, result/error
xpcall(func, handler, ...)        -- Protected call with error handler
```
