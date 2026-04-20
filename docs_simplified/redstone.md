# redstone

Control redstone signals on all 6 sides of the computer.

## Sides
Valid sides: "top", "bottom", "left", "right", "front", "back"

## Binary Signals (on/off)
```
setOutput(side, on)   -- Set redstone output. on=true/false
getOutput(side)       -- Get current output state (boolean)
getInput(side)        -- Get input from external source (boolean)
```

## Analog Signals (0-15 strength)
```
setAnalogOutput(side, value)  -- Set signal strength 0-15
getAnalogOutput(side)         -- Get current analog output
getAnalogInput(side)          -- Get input signal strength
```

## Bundled Cables (colored wires)
```
setBundledOutput(side, colors)  -- Set active colors (combined with colors.combine)
getBundledOutput(side)          -- Get current bundled output
getBundledInput(side)           -- Get bundled input
testBundledInput(side, color)   -- Is specific color active? (boolean)
```

## Example
```lua
redstone.setOutput("back", true)           -- Turn on redstone behind
redstone.setAnalogOutput("left", 8)        -- Half-strength signal
redstone.setBundledOutput("right", colors.red + colors.blue)  -- Red and blue wires
```
