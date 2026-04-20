# window

Create virtual terminal windows on a parent terminal.

## Creating Windows
```
window.create(parent, x, y, width, height, [visible])
-- Create window on parent terminal (term.current() or monitor)
-- Returns window object with all term methods

win = window.create(term.current(), 1, 1, 20, 10)
```

## Window Methods (same as term plus:)
```
win.setVisible(visible)     -- Show/hide window
win.isVisible()             -- Is window visible?
win.redraw()                -- Force redraw
win.restoreCursor()         -- Restore cursor to window's position
win.reposition(x, y, [w, h], [parent])  -- Move/resize
win.getPosition()           -- Returns x, y
win.getSize()               -- Returns width, height
win.getLine(y)              -- Get line content as text, fg, bg
```

## Inherited term Methods
All windows have term methods: write, clear, setCursorPos, setTextColor, etc.

## Example
```lua
local win = window.create(term.current(), 5, 5, 15, 5, true)
win.setBackgroundColor(colors.blue)
win.clear()
win.setCursorPos(1, 1)
win.write("Hello!")
```
