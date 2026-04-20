# os

Operating system functions for events, timers, and system control.

## Events
```
pullEvent([filter])       -- Wait for event, returns event name + data
pullEventRaw([filter])    -- Same but includes "terminate" event
queueEvent(name, ...)     -- Queue custom event
```

## Timers & Sleep
```
sleep(seconds)            -- Pause execution
startTimer(seconds)       -- Start timer, returns ID. Fires "timer" event
cancelTimer(id)           -- Cancel timer
setAlarm(time)            -- Set alarm at in-game time (0-24). Fires "alarm" event
cancelAlarm(id)           -- Cancel alarm
```

## Time
```
clock()                   -- Seconds since computer started
time([locale])            -- In-game time (0-24). locale="ingame"|"utc"|"local"
day([locale])             -- In-game day number
epoch([locale])           -- Milliseconds since epoch
date([format, time])      -- Format time string
```

## Computer Info
```
getComputerID()           -- This computer's unique ID
getComputerLabel()        -- Computer's label (or nil)
setComputerLabel(label)   -- Set label (nil to clear)
computerID()              -- Alias for getComputerID
computerLabel()           -- Alias for getComputerLabel
```

## System Control
```
shutdown()                -- Turn off computer
reboot()                  -- Restart computer
```

## Running Programs
```
run(env, path, ...)       -- Run program with environment
loadAPI(path)             -- Load API (deprecated, use require)
unloadAPI(name)           -- Unload API
```

## Common Events
```
"key", keycode, held      -- Key pressed
"key_up", keycode         -- Key released
"char", character         -- Character typed
"mouse_click", btn, x, y  -- Mouse clicked
"timer", id               -- Timer fired
"redstone"                -- Redstone input changed
"terminate"               -- Ctrl+T pressed
```
