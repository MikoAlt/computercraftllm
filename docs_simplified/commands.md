# commands

Execute Minecraft commands (Command Computers only, creative mode).

## Execution
```
exec(command)              -- Run command, returns success, output
execAsync(command)         -- Non-blocking, fires "task_complete" event
```

## Block Information
```
getBlockPosition()         -- Returns x, y, z of command computer
getBlockInfo(x, y, z)      -- Get block data at position
getBlockInfos(x1,y1,z1, x2,y2,z2)  -- Get blocks in region
```

## Listing
```
list()                     -- List available commands
```

## Example
```lua
local success, output = commands.exec("say Hello World!")
if success then
    print("Command executed")
else
    print("Failed: " .. table.concat(output, "\n"))
end

commands.exec("setblock ~ ~1 ~ minecraft:diamond_block")
```

## Notes
- Only works on Command Computers (creative mode item)
- Has server-level permissions
