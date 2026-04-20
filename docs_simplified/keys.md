# keys

Keyboard key constants for the "key" event.

## Common Keys
```
keys.enter      keys.space      keys.backspace
keys.tab        keys.escape     keys.delete

keys.up         keys.down       keys.left       keys.right
keys.home       keys.end        keys.pageUp     keys.pageDown

keys.a - keys.z                 -- Letter keys
keys.zero - keys.nine           -- Number row
keys.numPad0 - keys.numPad9     -- Numpad

keys.f1 - keys.f15              -- Function keys

keys.leftShift  keys.rightShift
keys.leftCtrl   keys.rightCtrl
keys.leftAlt    keys.rightAlt
```

## Functions
```
keys.getName(code)   -- Get key name from code: "enter", "space", etc
```

## Usage
```lua
while true do
    local event, key = os.pullEvent("key")
    if key == keys.enter then
        print("Enter pressed!")
    elseif key == keys.escape then
        break
    end
end
```
