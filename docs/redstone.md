# redstone

Control redstone signals on all 6 sides of the computer.

## Sides
Valid sides: `"top"`, `"bottom"`, `"left"`, `"right"`, `"front"`, `"back"`

## Binary Output (on/off)
```
setOutput(side, on)   -- Set redstone output. on=true/false
getOutput(side)       -- Get current output state (boolean)
getInput(side)        -- Get input signal (boolean, true if power > 0)
```

## Analog Output (0-15 signal strength)
```
setAnalogOutput(side, strength)  -- Set signal strength 0-15
getAnalogOutput(side)            -- Get output strength
getAnalogInput(side)             -- Get input strength (0-15)
```

## Bundled Cables (multiple colors in one cable)
Uses color bitmasks from `colors` API.

```
setBundledOutput(side, colors)   -- Set which colors are on (bitmask)
getBundledOutput(side)           -- Get output bitmask
getBundledInput(side)            -- Get input bitmask
testBundledInput(side, color)    -- Is specific color on? (boolean)
```

### Bundled Cable Example
```lua
-- Turn on red and blue
redstone.setBundledOutput("back", colors.red + colors.blue)

-- Check if white is on
if redstone.testBundledInput("back", colors.white) then
    print("White signal detected")
end
```

## Aliases
`rs` is an alias for `redstone`:
```lua
rs.setOutput("left", true)  -- Same as redstone.setOutput
```