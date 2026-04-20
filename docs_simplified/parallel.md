# parallel

Run multiple functions concurrently using coroutines.

## Functions
```
waitForAny(func1, func2, ...)  -- Run all, stop when ANY finishes
waitForAll(func1, func2, ...)  -- Run all, wait until ALL finish
```

## Example
```lua
local function moveForward()
    for i = 1, 10 do
        turtle.forward()
    end
end

local function checkFuel()
    while true do
        if turtle.getFuelLevel() < 10 then
            print("Low fuel!")
            return
        end
        sleep(1)
    end
end

-- Stop if either finishes
parallel.waitForAny(moveForward, checkFuel)
```

## Notes
- Functions run cooperatively (yield on events/sleep)
- Not truly parallel - switches between functions on yield
- Useful for handling multiple tasks or timeouts
