# paintutils

Drawing utilities for pixel graphics.

## Drawing
```
drawPixel(x, y, [color])              -- Draw single pixel
drawLine(x1, y1, x2, y2, [color])     -- Draw line
drawBox(x1, y1, x2, y2, [color])      -- Draw box outline
drawFilledBox(x1, y1, x2, y2, [color])-- Draw filled box
```

## Images (NFP format)
```
loadImage(path)           -- Load image file, returns table
drawImage(image, x, y)    -- Draw loaded image at position
```

## Image Format
NFP (Native Paint Format) files are created by the `paint` program.
Each line is a row, using color characters 0-9a-f.

## Example
```lua
term.clear()
paintutils.drawFilledBox(1, 1, 10, 10, colors.blue)
paintutils.drawBox(1, 1, 10, 10, colors.white)
paintutils.drawLine(1, 1, 10, 10, colors.red)
```
