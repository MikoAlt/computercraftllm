# colors

Color constants and utilities for term, monitors, and bundled cables.

## Color Constants
```
colors.white      = 1
colors.orange     = 2
colors.magenta    = 4
colors.lightBlue  = 8
colors.yellow     = 16
colors.lime       = 32
colors.pink       = 64
colors.gray       = 128
colors.lightGray  = 256
colors.cyan       = 512
colors.purple     = 1024
colors.blue       = 2048
colors.brown      = 4096
colors.green      = 8192
colors.red        = 16384
colors.black      = 32768
```

## Combining Colors (for bundled cables)
```
colors.combine(c1, c2, ...)  -- Combine multiple colors
colors.subtract(set, c1, c2, ...)  -- Remove colors from set
colors.test(set, color)      -- Is color in set? (boolean)
```

## RGB (advanced computers only)
```
colors.packRGB(r, g, b)      -- Pack 0-1 RGB to number
colors.unpackRGB(color)      -- Unpack to r, g, b
colors.rgb8(r, g, b)         -- Pack 0-255 RGB
-- Or: colors.rgb8(0xRRGGBB)
```

## Blit Characters
```
colors.toBlit(color)         -- Convert color to blit hex char ("0"-"f")
colors.fromBlit(char)        -- Convert blit char to color value
```

## Example
```lua
term.setTextColor(colors.yellow)
term.setBackgroundColor(colors.blue)

-- Bundled cables
local active = colors.combine(colors.red, colors.green)
redstone.setBundledOutput("back", active)
```

## Note
`colours` is an alias for `colors` (British spelling).
