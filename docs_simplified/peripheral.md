# peripheral

Find and interact with peripherals (monitors, modems, drives, etc).

## Finding Peripherals
```
getNames()              -- List all connected peripheral names
isPresent(name)         -- Is peripheral connected?
getType(name)           -- Get type: "monitor", "modem", "drive", etc
hasType(name, type)     -- Check if peripheral has specific type
getMethods(name)        -- List available methods
```

## Wrapping (preferred method)
```
wrap(name)              -- Get peripheral object to call methods directly
                        -- Example: monitor = peripheral.wrap("top")
                        --          monitor.write("Hello")

find(type, [filter])    -- Find all peripherals of type, returns wrapped objects
                        -- Example: mon = peripheral.find("monitor")
```

## Direct Calls
```
call(name, method, ...) -- Call peripheral method without wrapping
                        -- peripheral.call("top", "write", "Hello")
```

## Common Peripheral Types
- `monitor` - External display
- `modem` - Wireless/wired networking
- `drive` - Disk drive  
- `printer` - Print pages
- `speaker` - Play sounds
- `command` - Command block (creative only)

## Example
```lua
local mon = peripheral.find("monitor")
if mon then
    mon.clear()
    mon.setCursorPos(1, 1)
    mon.write("Hello World!")
end
```
