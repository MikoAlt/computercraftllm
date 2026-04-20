# fs

File system operations for reading, writing, and managing files/directories.

## File Operations
```
open(path, mode)  -- Open file. Returns handle or nil, error
                  -- mode: "r"=read, "w"=write, "a"=append
                  -- Add "b" for binary: "rb", "wb", "ab"
                  -- "r+"=read/write, "w+"=read/write (erases)

exists(path)      -- Does path exist? (boolean)
isDir(path)       -- Is it a directory? (boolean)
isReadOnly(path)  -- Is it read-only? (boolean)
getSize(path)     -- File size in bytes
delete(path)      -- Delete file or directory (recursive)
```

## File Handle Methods (from open())
```
-- Read handle:
handle.read([count])    -- Read bytes (number or string)
handle.readLine([withNewline]) -- Read line
handle.readAll()        -- Read entire file
handle.close()          -- Close file

-- Write handle:
handle.write(text)      -- Write string
handle.writeLine(text)  -- Write line with newline
handle.flush()          -- Save without closing
handle.close()          -- Close file

-- Both:
handle.seek([whence, offset]) -- Seek position. whence="set"|"cur"|"end"
```

## Directory Operations
```
list(path)        -- List files in directory (table of names)
makeDir(path)     -- Create directory (and parents)
move(src, dest)   -- Move file/directory
copy(src, dest)   -- Copy file/directory
```

## Path Utilities
```
combine(path, ...)  -- Join path parts: combine("rom", "programs") -> "rom/programs"
getName(path)       -- Get filename: getName("rom/startup.lua") -> "startup.lua"
getDir(path)        -- Get parent: getDir("rom/startup.lua") -> "rom"
```

## Drive Info
```
getDrive(path)     -- Which drive? "hdd", "rom", "disk", etc.
getFreeSpace(path) -- Free bytes on drive
getCapacity(path)  -- Total capacity
isDriveRoot(path)  -- Is this a mount point?
```

## Search
```
find(pattern)      -- Find files with wildcards. "*"=any chars, "?"=single char
                   -- find("rom/*.lua") returns table of matching paths
```

## Attributes
```
attributes(path)   -- Get file info table:
                   -- { size, isDir, isReadOnly, created, modified }
```
