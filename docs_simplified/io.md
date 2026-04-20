# io

Standard Lua file I/O (alternative to fs).

## File Operations
```
io.open(path, [mode])    -- Open file, returns handle
                         -- mode: "r", "w", "a", "r+", "w+"
io.close([file])         -- Close file (or default)
io.flush()               -- Flush output
```

## Handle Methods
```
file:read(format)        -- Read: "*l"=line, "*a"=all, "*n"=number, n=bytes
file:write(...)          -- Write strings
file:lines()             -- Iterator for lines
file:seek([whence, offset])  -- Seek position
file:close()             -- Close file
```

## Default I/O
```
io.input([file])         -- Set/get default input
io.output([file])        -- Set/get default output
io.read(...)             -- Read from default input
io.write(...)            -- Write to default output
io.lines([path])         -- Line iterator (opens file if path given)
```

## Standard Streams
```
io.stdin                 -- Standard input
io.stdout                -- Standard output
io.stderr                -- Standard error
```

## Example
```lua
local file = io.open("test.txt", "w")
file:write("Hello World!\n")
file:close()

for line in io.lines("test.txt") do
    print(line)
end
```
