# help

Access help documentation for ComputerCraft programs.

## Functions
```
path()                   -- Get help search path
setPath(path)            -- Set search path
lookup(topic)            -- Find help file for topic, returns path or nil
topics()                 -- List all available topics
completeTopic(prefix)    -- Tab-complete topic names
```

## Example
```lua
local topics = help.topics()
for _, topic in ipairs(topics) do
    print(topic)
end

local path = help.lookup("turtle")
if path then
    local file = fs.open(path, "r")
    print(file.readAll())
    file.close()
end
```
