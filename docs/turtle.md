# turtle
Turtles are a robotic device, which can break and place blocks, attack mobs, and move about the world. They have an internal inventory of 16 slots, allowing them to store blocks they have broken or would like to place.

Movement
--------

Turtles are capable of moving through the world. As turtles are blocks themselves, they are confined to Minecraft's grid, moving a single block at a time.

`turtle.forward` and `turtle.back` move the turtle in the direction it is facing, while `turtle.up` and `turtle.down` move it up and down (as one might expect!). In order to move left or right, you first need to turn the turtle using `turtle.turnLeft`/`turtle.turnRight` and then move forward or backwards.

##### info

The name "turtle" comes from Turtle graphics, which originated from the Logo programming language. Here you'd move a turtle with various commands like "move 10" and "turn left", much like ComputerCraft's turtles!

Moving a turtle (though not turning it) consumes _fuel_. If a turtle does not have any fuel, it won't move, and the movement functions will return `false`. If your turtle isn't going anywhere, the first thing to check is if you've fuelled your turtle.

##### Handling errors

Many turtle functions can fail in various ways. For instance, a turtle cannot move forward if there's already a block there. Instead of erroring, functions which can fail either return `true` if they succeed, or `false` and some error message if they fail.

Unexpected failures can often lead to strange behaviour. It's often a good idea to check the return values of these functions, or wrap them in `assert` (for instance, use `assert(turtle.forward())` rather than `turtle.forward()`), so the program doesn't misbehave.

Turtle upgrades
---------------

While a normal turtle can move about the world and place blocks, its functionality is limited. Thankfully, turtles can be upgraded with upgrades. Turtles have two upgrade slots, one on the left and right sides. Upgrades can be equipped by crafting a turtle with the upgrade, or calling the `turtle.equipLeft`/`turtle.equipRight` functions.

By default, any diamond tool may be used as an upgrade (though more may be added with datapacks). The diamond pickaxe may be used to break blocks (with `turtle.dig`), while the sword can attack entities (`turtle.attack`). Other tools have more niche use-cases, for instance hoes can til dirt.

Some peripherals (namely speakers and Ender and Wireless modems) can also be equipped as upgrades. These are then accessible by accessing the `"left"` or `"right"` peripheral.

Recipes
-------

**Turtle**

!Turtle

**Advanced Turtle**

!Advanced Turtle

### Changes

*   **New in version 1.3**



* craft([limit=64]): native
  * Craft a recipe based on the turtle's inventory.: The builtin turtle API, without any generated helper functions.
* craft([limit=64]): forward()
  * Craft a recipe based on the turtle's inventory.: Move the turtle forward one block.
* craft([limit=64]): back()
  * Craft a recipe based on the turtle's inventory.: Move the turtle backwards one block.
* craft([limit=64]): up()
  * Craft a recipe based on the turtle's inventory.: Move the turtle up one block.
* craft([limit=64]): down()
  * Craft a recipe based on the turtle's inventory.: Move the turtle down one block.
* craft([limit=64]): turnLeft()
  * Craft a recipe based on the turtle's inventory.: Rotate the turtle 90 degrees to the left.
* craft([limit=64]): turnRight()
  * Craft a recipe based on the turtle's inventory.: Rotate the turtle 90 degrees to the right.
* craft([limit=64]): dig([side])
  * Craft a recipe based on the turtle's inventory.: Attempt to break the block in front of the turtle.
* craft([limit=64]): digUp([side])
  * Craft a recipe based on the turtle's inventory.: Attempt to break the block above the turtle.
* craft([limit=64]): digDown([side])
  * Craft a recipe based on the turtle's inventory.: Attempt to break the block below the turtle.
* craft([limit=64]): place([text])
  * Craft a recipe based on the turtle's inventory.: Place a block or item into the world in front of the turtle.
* craft([limit=64]): placeUp([text])
  * Craft a recipe based on the turtle's inventory.: Place a block or item into the world above the turtle.
* craft([limit=64]): placeDown([text])
  * Craft a recipe based on the turtle's inventory.: Place a block or item into the world below the turtle.
* craft([limit=64]): drop([count])
  * Craft a recipe based on the turtle's inventory.: Drop the currently selected stack into the inventory in front of the turtle, or as an item into the world if there is no inventory.
* craft([limit=64]): dropUp([count])
  * Craft a recipe based on the turtle's inventory.: Drop the currently selected stack into the inventory above the turtle, or as an item into the world if there is no inventory.
* craft([limit=64]): dropDown([count])
  * Craft a recipe based on the turtle's inventory.: Drop the currently selected stack into the inventory below the turtle, or as an item into the world if there is no inventory.
* craft([limit=64]): select(slot)
  * Craft a recipe based on the turtle's inventory.: Change the currently selected slot.
* craft([limit=64]): getItemCount([slot])
  * Craft a recipe based on the turtle's inventory.: Get the number of items in the given slot.
* craft([limit=64]): getItemSpace([slot])
  * Craft a recipe based on the turtle's inventory.: Get the remaining number of items which may be stored in this stack.
* craft([limit=64]): detect()
  * Craft a recipe based on the turtle's inventory.: Check if there is a solid block in front of the turtle.
* craft([limit=64]): detectUp()
  * Craft a recipe based on the turtle's inventory.: Check if there is a solid block above the turtle.
* craft([limit=64]): detectDown()
  * Craft a recipe based on the turtle's inventory.: Check if there is a solid block below the turtle.
* craft([limit=64]): compare()
  * Craft a recipe based on the turtle's inventory.: Check if the block in front of the turtle is equal to the item in the currently selected slot.
* craft([limit=64]): compareUp()
  * Craft a recipe based on the turtle's inventory.: Check if the block above the turtle is equal to the item in the currently selected slot.
* craft([limit=64]): compareDown()
  * Craft a recipe based on the turtle's inventory.: Check if the block below the turtle is equal to the item in the currently selected slot.
* craft([limit=64]): attack([side])
  * Craft a recipe based on the turtle's inventory.: Attack the entity in front of the turtle.
* craft([limit=64]): attackUp([side])
  * Craft a recipe based on the turtle's inventory.: Attack the entity above the turtle.
* craft([limit=64]): attackDown([side])
  * Craft a recipe based on the turtle's inventory.: Attack the entity below the turtle.
* craft([limit=64]): suck([count])
  * Craft a recipe based on the turtle's inventory.: Suck an item from the inventory in front of the turtle, or from an item floating in the world.
* craft([limit=64]): suckUp([count])
  * Craft a recipe based on the turtle's inventory.: Suck an item from the inventory above the turtle, or from an item floating in the world.
* craft([limit=64]): suckDown([count])
  * Craft a recipe based on the turtle's inventory.: Suck an item from the inventory below the turtle, or from an item floating in the world.
* craft([limit=64]): getFuelLevel()
  * Craft a recipe based on the turtle's inventory.: Get the maximum amount of fuel this turtle currently holds.
* craft([limit=64]): refuel([count])
  * Craft a recipe based on the turtle's inventory.: Refuel this turtle.
* craft([limit=64]): compareTo(slot)
  * Craft a recipe based on the turtle's inventory.: Compare the item in the currently selected slot to the item in another slot.
* craft([limit=64]): transferTo(slot [, count])
  * Craft a recipe based on the turtle's inventory.: Move an item from the selected slot to another one.
* craft([limit=64]): getSelectedSlot()
  * Craft a recipe based on the turtle's inventory.: Get the currently selected slot.
* craft([limit=64]): getFuelLimit()
  * Craft a recipe based on the turtle's inventory.: Get the maximum amount of fuel this turtle can hold.
* craft([limit=64]): equipLeft()
  * Craft a recipe based on the turtle's inventory.: Equip (or unequip) an item on the left side of this turtle.
* craft([limit=64]): equipRight()
  * Craft a recipe based on the turtle's inventory.: Equip (or unequip) an item on the right side of this turtle.
* craft([limit=64]): getEquippedLeft()
  * Craft a recipe based on the turtle's inventory.: Get the upgrade currently equipped on the left of the turtle.
* craft([limit=64]): getEquippedRight()
  * Craft a recipe based on the turtle's inventory.: Get the upgrade currently equipped on the right of the turtle.
* craft([limit=64]): inspect()
  * Craft a recipe based on the turtle's inventory.: Get information about the block in front of the turtle.
* craft([limit=64]): inspectUp()
  * Craft a recipe based on the turtle's inventory.: Get information about the block above the turtle.
* craft([limit=64]): inspectDown()
  * Craft a recipe based on the turtle's inventory.: Get information about the block below the turtle.
* craft([limit=64]): getItemDetail([slot [, detailed]])
  * Craft a recipe based on the turtle's inventory.: Get information about the items in the given slot.


[](#v:craft)craft(\[limit=64\])
Source

Craft a recipe based on the turtle's inventory. The turtle's inventory should set up like a crafting grid. For instance, to craft sticks, slots 1 and 5 should contain planks. _All_ other slots should be empty, including those outside the crafting "grid".

`turtle.craft(0)` can be used to check whether the turtle contains a valid recipe, without actually crafting it.

### Parameters

1.  limit? `number` = `64` The maximum number of crafting steps to run.

### Returns

1.  true If crafting succeeds.

#### Or

1.  false If crafting fails.
2.  `string` A string describing why crafting failed.

### Throws

*   When limit is less than 0 or greater than 64.
    

### Changes

*   **New in version 1.4**

[](#v:native)nativeSource

##### Deprecated

Historically this table behaved differently to the main turtle API, but this is no longer the case. You should not need to use it.

The builtin turtle API, without any generated helper functions.

[](#v:forward)forward()
Source

Move the turtle forward one block.

### Returns

1.  `boolean` Whether the turtle could successfully move.
2.  `string` | nil The reason the turtle could not move.

[](#v:back)back()
Source

Move the turtle backwards one block.

### Returns

1.  `boolean` Whether the turtle could successfully move.
2.  `string` | nil The reason the turtle could not move.

[](#v:up)up()
Source

Move the turtle up one block.

### Returns

1.  `boolean` Whether the turtle could successfully move.
2.  `string` | nil The reason the turtle could not move.

[](#v:down)down()
Source

Move the turtle down one block.

### Returns

1.  `boolean` Whether the turtle could successfully move.
2.  `string` | nil The reason the turtle could not move.

[](#v:turnLeft)turnLeft()
Source

Rotate the turtle 90 degrees to the left.

### Returns

1.  `boolean` Whether the turtle could successfully turn.
2.  `string` | nil The reason the turtle could not turn.

[](#v:turnRight)turnRight()
Source

Rotate the turtle 90 degrees to the right.

### Returns

1.  `boolean` Whether the turtle could successfully turn.
2.  `string` | nil The reason the turtle could not turn.

[](#v:dig)dig(\[side\])
Source

Attempt to break the block in front of the turtle.

This requires a turtle tool capable of breaking the block. Diamond pickaxes (mining turtles) can break any vanilla block, but other tools (such as axes) are more limited.

### Parameters

1.  side? `string` The specific tool to use. Should be "left" or "right".

### Returns

1.  `boolean` Whether a block was broken.
2.  `string` | nil The reason no block was broken.

### Changes

*   **Changed in version 1.6:** Added optional side argument.

[](#v:digUp)digUp(\[side\])
Source

Attempt to break the block above the turtle. See `dig` for full details.

### Parameters

1.  side? `string` The specific tool to use.

### Returns

1.  `boolean` Whether a block was broken.
2.  `string` | nil The reason no block was broken.

### Changes

*   **Changed in version 1.6:** Added optional side argument.

[](#v:digDown)digDown(\[side\])
Source

Attempt to break the block below the turtle. See `dig` for full details.

### Parameters

1.  side? `string` The specific tool to use.

### Returns

1.  `boolean` Whether a block was broken.
2.  `string` | nil The reason no block was broken.

### Changes

*   **Changed in version 1.6:** Added optional side argument.

[](#v:place)place(\[text\])
Source

Place a block or item into the world in front of the turtle.

"Placing" an item allows it to interact with blocks and entities in front of the turtle. For instance, buckets can pick up and place down fluids, and wheat can be used to breed cows. However, you cannot use `place` to perform arbitrary block interactions, such as clicking buttons or flipping levers.

### Parameters

1.  text? `string` When placing a sign, set its contents to this text.

### Returns

1.  `boolean` Whether the block could be placed.
2.  `string` | nil The reason the block was not placed.

### Changes

*   **New in version 1.4**

[](#v:placeUp)placeUp(\[text\])
Source

Place a block or item into the world above the turtle.

### Parameters

1.  text? `string` When placing a sign, set its contents to this text.

### Returns

1.  `boolean` Whether the block could be placed.
2.  `string` | nil The reason the block was not placed.

### See also

*   **`place`** For more information about placing items.

### Changes

*   **New in version 1.4**

[](#v:placeDown)placeDown(\[text\])
Source

Place a block or item into the world below the turtle.

### Parameters

1.  text? `string` When placing a sign, set its contents to this text.

### Returns

1.  `boolean` Whether the block could be placed.
2.  `string` | nil The reason the block was not placed.

### See also

*   **`place`** For more information about placing items.

### Changes

*   **New in version 1.4**

[](#v:drop)drop(\[count\])
Source

Drop the currently selected stack into the inventory in front of the turtle, or as an item into the world if there is no inventory.

### Parameters

1.  count? `number` The number of items to drop. If not given, the entire stack will be dropped.

### Returns

1.  `boolean` Whether items were dropped.
2.  `string` | nil The reason the no items were dropped.

### Throws

*   If dropping an invalid number of items.
    

### See also

*   **`select`**

### Changes

*   **New in version 1.31**

[](#v:dropUp)dropUp(\[count\])
Source

Drop the currently selected stack into the inventory above the turtle, or as an item into the world if there is no inventory.

### Parameters

1.  count? `number` The number of items to drop. If not given, the entire stack will be dropped.

### Returns

1.  `boolean` Whether items were dropped.
2.  `string` | nil The reason the no items were dropped.

### Throws

*   If dropping an invalid number of items.
    

### See also

*   **`select`**

### Changes

*   **New in version 1.4**

[](#v:dropDown)dropDown(\[count\])
Source

Drop the currently selected stack into the inventory below the turtle, or as an item into the world if there is no inventory.

### Parameters

1.  count? `number` The number of items to drop. If not given, the entire stack will be dropped.

### Returns

1.  `boolean` Whether items were dropped.
2.  `string` | nil The reason the no items were dropped.

### Throws

*   If dropping an invalid number of items.
    

### See also

*   **`select`**

### Changes

*   **New in version 1.4**

[](#v:select)select(slot)
Source

Change the currently selected slot.

The selected slot is determines what slot actions like `drop` or `getItemCount` act on.

### Parameters

1.  slot `number` The slot to select.

### Returns

1.  true When the slot has been selected.

### Throws

*   If the slot is out of range.
    

### See also

*   **`getSelectedSlot`**

[](#v:getItemCount)getItemCount(\[slot\])
Source

Get the number of items in the given slot.

### Parameters

1.  slot? `number` The slot we wish to check. Defaults to the selected slot.

### Returns

1.  `number` The number of items in this slot.

### Throws

*   If the slot is out of range.
    

[](#v:getItemSpace)getItemSpace(\[slot\])
Source

Get the remaining number of items which may be stored in this stack.

For instance, if a slot contains 13 blocks of dirt, it has room for another 51.

### Parameters

1.  slot? `number` The slot we wish to check. Defaults to the selected slot.

### Returns

1.  `number` The space left in this slot.

### Throws

*   If the slot is out of range.
    

[](#v:detect)detect()
Source

Check if there is a solid block in front of the turtle. In this case, solid refers to any non-air or liquid block.

### Returns

1.  `boolean` If there is a solid block in front.

[](#v:detectUp)detectUp()
Source

Check if there is a solid block above the turtle. In this case, solid refers to any non-air or liquid block.

### Returns

1.  `boolean` If there is a solid block above.

[](#v:detectDown)detectDown()
Source

Check if there is a solid block below the turtle. In this case, solid refers to any non-air or liquid block.

### Returns

1.  `boolean` If there is a solid block below.

[](#v:compare)compare()
Source

Check if the block in front of the turtle is equal to the item in the currently selected slot.

### Returns

1.  `boolean` If the block and item are equal.

### Changes

*   **New in version 1.31**

[](#v:compareUp)compareUp()
Source

Check if the block above the turtle is equal to the item in the currently selected slot.

### Returns

1.  `boolean` If the block and item are equal.

### Changes

*   **New in version 1.31**

[](#v:compareDown)compareDown()
Source

Check if the block below the turtle is equal to the item in the currently selected slot.

### Returns

1.  `boolean` If the block and item are equal.

### Changes

*   **New in version 1.31**

[](#v:attack)attack(\[side\])
Source

Attack the entity in front of the turtle.

### Parameters

1.  side? `string` The specific tool to use.

### Returns

1.  `boolean` Whether an entity was attacked.
2.  `string` | nil The reason nothing was attacked.

### Changes

*   **New in version 1.4**
*   **Changed in version 1.6:** Added optional side argument.

[](#v:attackUp)attackUp(\[side\])
Source

Attack the entity above the turtle.

### Parameters

1.  side? `string` The specific tool to use.

### Returns

1.  `boolean` Whether an entity was attacked.
2.  `string` | nil The reason nothing was attacked.

### Changes

*   **New in version 1.4**
*   **Changed in version 1.6:** Added optional side argument.

[](#v:attackDown)attackDown(\[side\])
Source

Attack the entity below the turtle.

### Parameters

1.  side? `string` The specific tool to use.

### Returns

1.  `boolean` Whether an entity was attacked.
2.  `string` | nil The reason nothing was attacked.

### Changes

*   **New in version 1.4**
*   **Changed in version 1.6:** Added optional side argument.

[](#v:suck)suck(\[count\])
Source

Suck an item from the inventory in front of the turtle, or from an item floating in the world.

This will pull items into the first acceptable slot, starting at the currently selected one.

### Parameters

1.  count? `number` The number of items to suck. If not given, up to a stack of items will be picked up.

### Returns

1.  `boolean` Whether items were picked up.
2.  `string` | nil The reason the no items were picked up.

### Throws

*   If given an invalid number of items.
    

### Changes

*   **New in version 1.4**
*   **Changed in version 1.6:** Added an optional limit argument.

[](#v:suckUp)suckUp(\[count\])
Source

Suck an item from the inventory above the turtle, or from an item floating in the world.

### Parameters

1.  count? `number` The number of items to suck. If not given, up to a stack of items will be picked up.

### Returns

1.  `boolean` Whether items were picked up.
2.  `string` | nil The reason the no items were picked up.

### Throws

*   If given an invalid number of items.
    

### Changes

*   **New in version 1.4**
*   **Changed in version 1.6:** Added an optional limit argument.

[](#v:suckDown)suckDown(\[count\])
Source

Suck an item from the inventory below the turtle, or from an item floating in the world.

### Parameters

1.  count? `number` The number of items to suck. If not given, up to a stack of items will be picked up.

### Returns

1.  `boolean` Whether items were picked up.
2.  `string` | nil The reason the no items were picked up.

### Throws

*   If given an invalid number of items.
    

### Changes

*   **New in version 1.4**
*   **Changed in version 1.6:** Added an optional limit argument.

[](#v:getFuelLevel)getFuelLevel()
Source

Get the maximum amount of fuel this turtle currently holds.

### Returns

1.  `number` The current amount of fuel a turtle this turtle has.

#### Or

1.  "unlimited" If turtles do not consume fuel when moving.

### See also

*   **`getFuelLimit`**
*   **`refuel`**

### Changes

*   **New in version 1.4**

[](#v:refuel)refuel(\[count\])
Source

Refuel this turtle.

While most actions a turtle can perform (such as digging or placing blocks) are free, moving consumes fuel from the turtle's internal buffer. If a turtle has no fuel, it will not move.

`refuel` refuels the turtle, consuming fuel items (such as coal or lava buckets) from the currently selected slot and converting them into energy. This finishes once the turtle is fully refuelled or all items have been consumed.

### Parameters

1.  count? `number` The maximum number of items to consume. One can pass `0` to check if an item is combustable or not.

### Returns

1.  true If the turtle was refuelled.

#### Or

1.  false If the turtle was not refuelled.
2.  `string` The reason the turtle was not refuelled.

### Throws

*   If the refuel count is out of range.
    

### Usage

*   Refuel a turtle from the currently selected slot.
    
    ```
local level = turtle.getFuelLevel()
if level == "unlimited" then error("Turtle does not need fuel", 0) end

local ok, err = turtle.refuel()
if ok then
  local new_level = turtle.getFuelLevel()
  print(("Refuelled %d, current level is %d"):format(new_level - level, new_level))
else
  printError(err)
end
```

    
*   Check if the current item is a valid fuel source.
    
    ```
local is_fuel, reason = turtle.refuel(0)
if not is_fuel then printError(reason) end
```

    

### See also

*   **`getFuelLevel`**
*   **`getFuelLimit`**

### Changes

*   **New in version 1.4**

[](#v:compareTo)compareTo(slot)
Source

Compare the item in the currently selected slot to the item in another slot.

### Parameters

1.  slot `number` The slot to compare to.

### Returns

1.  `boolean` If the two items are equal.

### Throws

*   If the slot is out of range.
    

### Changes

*   **New in version 1.4**

[](#v:transferTo)transferTo(slot \[, count\])
Source

Move an item from the selected slot to another one.

### Parameters

1.  slot `number` The slot to move this item to.
2.  count? `number` The maximum number of items to move.

### Returns

1.  `boolean` If some items were successfully moved.

### Throws

*   If the slot is out of range.
    
*   If the number of items is out of range.
    

### Changes

*   **New in version 1.45**

[](#v:getSelectedSlot)getSelectedSlot()
Source

Get the currently selected slot.

### Returns

1.  `number` The current slot.

### See also

*   **`select`**

### Changes

*   **New in version 1.6**

[](#v:getFuelLimit)getFuelLimit()
Source

Get the maximum amount of fuel this turtle can hold.

By default, normal turtles have a limit of 20,000 and advanced turtles of 100,000.

### Returns

1.  `number` The maximum amount of fuel a turtle can hold.

#### Or

1.  "unlimited" If turtles do not consume fuel when moving.

### See also

*   **`getFuelLevel`**
*   **`refuel`**

### Changes

*   **New in version 1.6**

[](#v:equipLeft)equipLeft()
Source

Equip (or unequip) an item on the left side of this turtle.

This finds the item in the currently selected slot and attempts to equip it to the left side of the turtle. The previous upgrade is removed and placed into the turtle's inventory. If there is no item in the slot, the previous upgrade is removed, but no new one is equipped.

### Returns

1.  true If the item was equipped.

#### Or

1.  false If we could not equip the item.
2.  `string` The reason equipping this item failed.

### See also

*   **`equipRight`**
*   **`getEquippedLeft`**

### Changes

*   **New in version 1.6**

[](#v:equipRight)equipRight()
Source

Equip (or unequip) an item on the right side of this turtle.

This finds the item in the currently selected slot and attempts to equip it to the right side of the turtle. The previous upgrade is removed and placed into the turtle's inventory. If there is no item in the slot, the previous upgrade is removed, but no new one is equipped.

### Returns

1.  true If the item was equipped.

#### Or

1.  false If we could not equip the item.
2.  `string` The reason equipping this item failed.

### See also

*   **`equipLeft`**
*   **`getEquippedRight`**

### Changes

*   **New in version 1.6**

[](#v:getEquippedLeft)getEquippedLeft()
Source

Get the upgrade currently equipped on the left of the turtle.

This returns information about the currently equipped item.

### Returns

1.  `table` | nil Information about the currently equipped item, or `nil` if no upgrade is equipped.

### See also

*   **`equipLeft`**
*   **`Item details`**

### Changes

*   **New in version 1.116.0**

[](#v:getEquippedRight)getEquippedRight()
Source

Get the upgrade currently equipped on the right of the turtle.

This returns information about the currently equipped item.

### Returns

1.  `table` | nil Information about the currently equipped item, or `nil` if no upgrade is equipped.

### See also

*   **`equipRight`**
*   **`Item details`**

### Changes

*   **New in version 1.116.0**

[](#v:inspect)inspect()
Source

Get information about the block in front of the turtle.

### Returns

1.  `boolean` Whether there is a block in front of the turtle.
2.  `table` | `string` Information about the block in front, or a message explaining that there is no block.

### Usage

### See also

*   **`Block details`**

### Changes

*   **New in version 1.64**
*   **Changed in version 1.76:** Added block state to return value.

[](#v:inspectUp)inspectUp()
Source

Get information about the block above the turtle.

### Returns

1.  `boolean` Whether there is a block above the turtle.
2.  `table` | `string` Information about the block above, or a message explaining that there is no block.

### See also

*   **`Block details`**

### Changes

*   **New in version 1.64**

[](#v:inspectDown)inspectDown()
Source

Get information about the block below the turtle.

### Returns

1.  `boolean` Whether there is a block below the turtle.
2.  `table` | `string` Information about the block below, or a message explaining that there is no block.

### See also

*   **`Block details`**

### Changes

*   **New in version 1.64**

[](#v:getItemDetail)getItemDetail(\[slot \[, detailed\]\])
Source

Get information about the items in the given slot.

### Parameters

1.  slot? `number` The slot to get information about. Defaults to the selected slot.
2.  detailed? `boolean` Whether to include "detailed" information. When `true` the method will contain much more information about the item at the cost of taking longer to run.

### Returns

1.  nil | `table` Information about the item in this slot, or `nil` if it is empty.

### Throws

*   If the slot is out of range.
    

### Usage

*   Print the current slot, assuming it contains 13 dirt.
    

### See also

*   **`Item details`**

### Changes

*   **New in version 1.64**
*   **Changed in version 1.90.0:** Added detailed parameter.