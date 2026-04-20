# turtle

Robotic device that can break/place blocks, move, and manage a 16-slot inventory.

## Movement
All movement returns `boolean success, string? error`. Consumes fuel (except turning).

```
forward()      -- Move forward 1 block
back()         -- Move backward 1 block  
up()           -- Move up 1 block
down()         -- Move down 1 block
turnLeft()     -- Rotate 90° left (no fuel)
turnRight()    -- Rotate 90° right (no fuel)
```

## Digging & Placing
```
dig([side])       -- Break block in front. side="left"|"right" for specific tool
digUp([side])     -- Break block above
digDown([side])   -- Break block below

place([text])     -- Place selected item in front. text=sign text
placeUp([text])   -- Place above
placeDown([text]) -- Place below
```

## Inventory (16 slots)
```
select(slot)           -- Select slot 1-16
getSelectedSlot()      -- Get current slot number
getItemCount([slot])   -- Count items in slot (default: selected)
getItemSpace([slot])   -- Remaining space in slot
getItemDetail([slot, detailed]) -- Get item info table
transferTo(slot, [count])       -- Move items to another slot
compareTo(slot)        -- Compare selected slot to another
```

## Dropping & Picking Up
```
drop([count])      -- Drop items forward (into inventory or world)
dropUp([count])    -- Drop items up
dropDown([count])  -- Drop items down

suck([count])      -- Pick up items from front
suckUp([count])    -- Pick up items from above  
suckDown([count])  -- Pick up items from below
```

## Detection & Inspection
```
detect()       -- Is there a solid block in front? (boolean)
detectUp()     -- Above?
detectDown()   -- Below?

inspect()      -- Get block info in front: boolean, table|string
inspectUp()    -- Above
inspectDown()  -- Below

compare()      -- Does block in front match selected item?
compareUp()
compareDown()
```

## Combat
```
attack([side])    -- Attack entity in front
attackUp([side])
attackDown([side])
```

## Fuel
```
getFuelLevel()    -- Current fuel (number or "unlimited")
getFuelLimit()    -- Max fuel capacity
refuel([count])   -- Consume items from selected slot for fuel
```

## Equipment (upgrades on left/right sides)
```
equipLeft()       -- Equip item from selected slot to left
equipRight()      -- Equip to right
getEquippedLeft() -- Get left upgrade info (table or nil)
getEquippedRight()
```

## Crafting (requires crafty turtle)
```
craft([limit=64]) -- Craft using inventory as 3x3 grid. Slots 1-3, 5-7, 9-11.
```
