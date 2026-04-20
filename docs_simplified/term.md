# term

Terminal/screen operations for text display and input.

## Output
```
write(text)         -- Write text at cursor (no newline)
blit(text, fg, bg)  -- Write with per-character colors (hex strings)
clear()             -- Clear entire screen
clearLine()         -- Clear current line
```

## Cursor
```
setCursorPos(x, y)  -- Move cursor (1-indexed from top-left)
getCursorPos()      -- Returns x, y
setCursorBlink(on)  -- Show blinking cursor
getCursorBlink()    -- Is cursor blinking?
```

## Screen Size
```
getSize()           -- Returns width, height
```

## Colors
```
setTextColor(color)       -- Set text color (colors.white, colors.red, etc)
getTextColor()            -- Get current text color
setBackgroundColor(color) -- Set background color
getBackgroundColor()      -- Get current background color
isColor()                 -- Does terminal support colors?
```

## Scrolling
```
scroll(n)           -- Scroll screen up by n lines (negative = down)
```

## Advanced
```
redirect(target)    -- Redirect output to another terminal (monitor, window)
current()           -- Get current terminal object
native()            -- Get original terminal (bypass redirects)
```

## Color Values
```
colors.white, colors.orange, colors.magenta, colors.lightBlue,
colors.yellow, colors.lime, colors.pink, colors.gray,
colors.lightGray, colors.cyan, colors.purple, colors.blue,
colors.brown, colors.green, colors.red, colors.black
```

## Example
```lua
term.clear()
term.setCursorPos(1, 1)
term.setTextColor(colors.yellow)
term.write("Hello!")
```
