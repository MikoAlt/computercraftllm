# gps

GPS location system using wireless modems.

## Functions
```
locate([timeout], [debug])  -- Get position from GPS network
-- Returns: x, y, z (or nil if failed)
-- timeout: seconds to wait (default 2)
-- debug: print debug messages
```

## Requirements
- Computer needs wireless modem
- GPS host computers must be set up in the world
- Needs at least 4 GPS hosts for accurate position

## Example
```lua
local x, y, z = gps.locate()
if x then
    print("Position: " .. x .. ", " .. y .. ", " .. z)
else
    print("Could not determine position")
end
```
